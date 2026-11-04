"""Article counters and author notes survive section and page changes."""

import json
from pathlib import Path
import tempfile
import unittest

import pymupdf

from test_layout import typst


class AppendixTests(unittest.TestCase):
    def test_statement_points_share_theorem_lines_and_targets(self):
        fixture = "checks/fixtures/appendix-statement-point.typ"
        records = json.loads(typst("eval", '''{
          import "/content/main-defs.typ": object-location
          (points: (<pt:appendix-first-statement>,
            <pt:appendix-note-statement>).map(target => {
              let it = query(target).first()
              (native: it.func() == heading,
                position: object-location(it).position())
            }),
            notes: query(footnote.entry).map(it => (
              anchor: it.note.location().page(), entry: it.location().page(),
            )))
        }''', "--in", fixture, "--format", "json"))
        self.assertTrue(all(row["native"] for row in records["points"]))
        self.assertEqual(len(records["notes"]), 1)
        self.assertEqual(records["notes"][0]["anchor"],
                         records["notes"][0]["entry"])
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "statement-points.pdf"
            typst("compile", fixture, str(output))
            document = pymupdf.open(output)
            for n, row in enumerate(records["points"], 1):
                position = row["position"]
                page = document[position["page"] - 1]
                title = page.search_for(f"Теорема {n}")
                self.assertEqual(len(title), 1)
                numbers = page.search_for(f"{1 if n == 1 else 3}.")
                same_line = [r for r in numbers
                             if abs(r.y0 - title[0].y0) < 0.1
                             and r.x1 < title[0].x0]
                self.assertEqual(len(same_line), 1)
                self.assertAlmostEqual(
                    float(position["x"].removesuffix("pt")),
                    same_line[0].x0, delta=0.1)
                self.assertLess(abs(
                    float(position["y"].removesuffix("pt")) -
                    same_line[0].y0), 14)

    def test_article_series_and_native_targets(self):
        fixture = "checks/fixtures/appendix.typ"
        data = json.loads(typst("eval", '''{
          import "/content/main-defs.typ": equation-number, object-location
          import "/content/numbering.typ": (
            appendix-section-counter, appendix-point-counter,
          )
          let points = (<pt:fixture-first>, <pt:fixture-second>,
            <pt:fixture-third>).map(target => {
            let it = query(target).first()
            assert(it.func() == heading)
            (appendix-section-counter.at(object-location(it)).first(),
              appendix-point-counter.at(object-location(it)).first())
          })
          let equations = (<eq:fixture-main>, <eq:fixture-first>,
            <eq:fixture-second>, <eq:fixture-third>).map(target => {
            let it = query(target).first()
            assert(it.func() == math.equation)
            equation-number(it)
          })
          let article = query(<app:fixture-article>).first()
          let notes = query(footnote.entry).map(it => (
            marker: numbering(it.note.numbering,
              ..counter(footnote).at(it.note.location())),
            anchor: it.note.location().page(), entry: it.location().page(),
          ))
          (points: points, equations: equations, notes: notes,
            article-page: object-location(article).page(),
            main-counter: counter(heading).at(article.location()))
        }''', "--in", fixture, "--format", "json"))
        self.assertEqual(data["points"], [[1, 1], [1, 2], [2, 1]])
        self.assertEqual(data["equations"], ["(1.1:1)", "(1)", "(2)", "(3)"])
        self.assertEqual(data["main-counter"], [1, 1, 1])
        self.assertEqual(data["article-page"], 2)
        self.assertEqual([n["marker"] for n in data["notes"]],
                         ["1)", "*1)", "2)", "3)"])
        self.assertTrue(all(n["anchor"] == n["entry"] for n in data["notes"]))
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "article.pdf"
            typst("compile", fixture, str(output))
            document = pymupdf.open(output)
            text = "\n".join(page.get_text() for page in document)
            for phrase in ("Первый абзац", "Второй пункт", "Первый пункт второго",
                           "Первая авторская сноска", "Вторая авторская сноска",
                           "Третья авторская сноска", "Теорема 1"):
                self.assertEqual(text.count(phrase), 1)
            self.assertTrue(document[2].search_for("I.1, I.2, II.1"))

    def test_context_author_notes_stay_on_their_marker_pages(self):
        fixture = "checks/fixtures/appendix-notes.typ"
        data = json.loads(typst("eval", '''query(footnote.entry).map(it => (
          marker: numbering(it.note.numbering,
            ..counter(footnote).at(it.note.location())),
          anchor: it.note.location().page(), entry: it.location().page(),
        ))''', "--in", fixture, "--format", "json"))
        self.assertEqual([n["marker"] for n in data],
                         ["1)", "2)", "3)", "4)", "5)", "6)"])
        self.assertTrue(all(n["anchor"] == n["entry"] for n in data))

    def test_definition_reference_uses_its_article_point_and_note_marker(self):
        fixture = "checks/fixtures/appendix-definition-references.typ"
        records = json.loads(typst("eval", '''{
          let note = query(<def:fixture-note>).first()
          let later = query(<pt:definition-three>).first()
          (contexts: query(<appendix-definition-context>).map(it => it.value),
            note: note.location().position(),
            later: later.location().position())
        }''', "--in", fixture, "--format", "json"))
        self.assertEqual(len(records["contexts"]), 1)
        self.assertEqual(records["contexts"][0]["section"], 2)
        self.assertEqual(records["contexts"][0]["point"], 2)
        self.assertEqual(records["note"]["page"], records["later"]["page"])
        self.assertGreater(float(records["note"]["y"].removesuffix("pt")),
                           float(records["later"]["y"].removesuffix("pt")))
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "references.pdf"
            typst("compile", fixture, str(output))
            document = pymupdf.open(output)
            text = "\n".join(page.get_text() for page in document)
            self.assertIn("Ссылки: I.1; II.3; II.2; тождество.", text)
