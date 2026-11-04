"""Semantic theorem groups, repeated author calls and new equation series."""

import json
from pathlib import Path
import tempfile
import unittest

import pymupdf

from test_layout import typst


FIXTURE = "checks/fixtures/appendix-families.typ"
EXPRESSION = '''{
  import "/content/numbering.typ": (
    appendix-theorem-number, appendix-note-reference-tag,
  )
  import "/content/main-defs.typ": equation-number, object-location
  (theorems: query(figure.where(kind: "appendix-named-theorem")).map(it => (
    target: str(it.label), number: appendix-theorem-number(it),
    position: object-location(it).position(),
  )), notes: query(footnote.entry).map(it => (
    marker: numbering(it.note.numbering,
      ..counter(footnote).at(it.note.location())),
    anchor: it.note.location().page(), entry: it.location().page(),
  )), repeats: query(footnote).filter(it => type(it.body) == label).map(it => {
    let original = query(it.body).first()
    (target: str(it.body), marker: numbering(original.numbering,
      ..counter(footnote).at(original.location())),
      page: it.location().page())
  }), equations: (<eq:family-old-first>, <eq:family-old-second>,
    <eq:family-new-first>, <eq:family-new-second>, <eq:family-new-prime>,
    <eq:family-new-third>).map(target => equation-number(query(target).first())),
    narrative: query(ref).filter(it =>
      it.supplement == appendix-note-reference-tag).map(it => (
        source: it.location().position(),
        entry: query(footnote.entry).find(entry =>
          entry.note.location() == it.element.location()).location().position(),
      )),
    points: (<pt:family-first>, <pt:family-evaluation>).map(target =>
      object-location(query(target).first()).position()),
  )
}'''


class AppendixFamilyTests(unittest.TestCase):
    def snapshot(self, *inputs):
        return json.loads(typst("eval", EXPRESSION, "--in", FIXTURE,
                                "--format", "json", *inputs))

    def test_full_article_series_repeated_notes_and_prime(self):
        data = self.snapshot()
        self.assertEqual([r["number"] for r in data["theorems"]], [
            "I", "II₁", "II₂", "II₃", "II₄", "III₁", "III₂",
            "IV₁", "IV₂", "IV₃", "V₁", "V₂", "VI₁", "VI₂",
            "VII", "VIII", "IX", "X",
        ])
        self.assertEqual(data["equations"], [
            "(1)", "(2)", "(1)", "(2)", "(2′)", "(3)",
        ])
        self.assertEqual([n["marker"] for n in data["notes"]],
                         ["1)", "2)", "*1)", "3)", "4)"])
        self.assertTrue(all(n["anchor"] == n["entry"]
                            for n in data["notes"]))
        self.assertEqual(len(data["repeats"]), 3)
        self.assertEqual({r["marker"] for r in data["repeats"]}, {"3)"})
        self.assertEqual({r["target"] for r in data["repeats"]},
                         {"note:family-third"})
        self.assertGreater(data["repeats"][-1]["page"],
                           data["notes"][-2]["entry"])
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "families.pdf"
            typst("compile", FIXTURE, str(path))
            doc = pymupdf.open(path)
            text = "\n".join(p.get_text() for p in doc)
            self.assertEqual(len(data["narrative"]), 2)
            number = lambda x: float(str(x).removesuffix("pt"))
            for reference in data["narrative"]:
                source, entry = reference["source"], reference["entry"]
                point = pymupdf.Point(number(source["x"]), number(source["y"]))
                links = doc[source["page"] - 1].get_links()
                self.assertTrue(any(
                    link["kind"] == pymupdf.LINK_GOTO
                    and link["page"] == entry["page"] - 1
                    and abs(link["to"].x - number(entry["x"])) < 0.04
                    and abs(link["to"].y - number(entry["y"]) + 10) < 0.04
                    and (pymupdf.Rect(link["from"]) +
                         (-0.04, -0.04, 0.04, 0.04)).contains(point)
                    and link.get("zoom", 0) == 0
                    for link in links))
            self.assertEqual(text.count("Третье единственное тело."), 1)
            self.assertIn("сноска 1), затем сноска 3).", text)
            self.assertIn("Ссылки: I; II₁; II₄; III₁; VI₂; VII; VIII; IX; X;",
                          text)
            for pos, title in zip(data["points"], ["Теорема I.",
                                                   "Теорема II₁."]):
                page = doc[pos["page"] - 1]
                titles = page.search_for(title)
                self.assertEqual(len(titles), 1)
                numbers = page.search_for("1.")
                self.assertTrue(any(abs(r.y0 - titles[0].y0) < 0.1
                                    and r.x1 < titles[0].x0 for r in numbers))

    def test_insertions_shift_their_real_counter_and_keep_other_series(self):
        base = self.snapshot()
        extra = self.snapshot("--input", "appendix-insert-case=true")
        values = {r["target"]: r["number"] for r in extra["theorems"]}
        self.assertEqual(values["thm:family-evaluation-first"], "II₂")
        self.assertEqual(values["thm:family-evaluation-fourth"], "II₅")
        self.assertEqual(values["thm:family-fixed-first"], "III₁")
        self.assertEqual(extra["equations"], base["equations"])
        new_family = self.snapshot("--input", "appendix-insert-family=true")
        values = {r["target"]: r["number"] for r in new_family["theorems"]}
        self.assertEqual(values["thm:family-duality"], "II")
        self.assertEqual(values["thm:family-evaluation-first"], "III₁")
        self.assertEqual(values["thm:family-faber"], "XI")
        self.assertEqual(new_family["equations"], base["equations"])
