#import "numbering.typ": (
  appendix-equation-tag, appendix-equations, appendix-family-state,
  appendix-mode, appendix-named-number, appendix-named-theorems,
  appendix-note-counter, appendix-note-reference-tag, appendix-point-counter,
  appendix-section-counter, appendix-theorem-family, appendix-theorems,
)
#import "main-defs.typ": reference-target

// Literal source labels follow the returned native objects.
#let appendix-start(title) = heading(
  level: 1,
  numbering: none,
  supplement: metadata((kind: "appendix-article")),
  title,
)

#let appendix-section(reset-equations: false) = heading(
  level: 2,
  numbering: none,
  outlined: false,
  supplement: metadata((
    kind: "appendix-section",
    reset-equations: reset-equations,
  )),
  context numbering("I", appendix-section-counter.get().first()),
)

#let appendix-point(statement: false) = heading(
  level: 3,
  numbering: none,
  outlined: false,
  supplement: metadata((kind: "appendix-point", statement: statement)),
  [],
)

// Keep this a native equation so that page-flow and note rules can inspect it.
#let appendix-eq(body) = math.equation(
  block: true,
  numbering: _ => context {
    "(" + str(counter(appendix-equations).get().first()) + ")"
  },
  supplement: appendix-equation-tag,
  number-align: right + horizon,
  if body.func() == math.equation { body.body } else { body },
)

// Start a semantic theorem family. Roman and case numbers remain counters.
#let appendix-family(family, cases: false) = {
  assert(type(family) == str and family != "")
  appendix-theorem-family.step()
  counter(appendix-named-theorems).update(0)
  appendix-family-state.update((family: family, cases: cases))
}

#let appendix-theorem(body, name: none, family: none) = {
  if family == none {
    figure(
      kind: "appendix-theorem",
      supplement: [Теорема],
      numbering: "1",
      caption: name,
      body,
    )
  } else {
    assert(type(family) == str and family != "")
    figure(
      kind: "appendix-named-theorem",
      supplement: metadata((family: family)),
      numbering: n => context appendix-named-number(
        appendix-theorem-family.get().first(),
        n,
        appendix-family-state.get().cases,
      ),
      caption: name,
      body,
    )
  }
}

// Narrative note references and repeated superscript calls remain distinct.
#let appendix-note-ref(body) = {
  set ref(supplement: appendix-note-reference-tag)
  body
}
#let appendix-note-repeat(body) = {
  let target = reference-target(body)
  assert(type(target) == label)
  metadata("appendix-author-note")
  context {
    let notes = query(target)
    if notes.len() == 1 {
      let note = notes.first()
      assert(note.func() == footnote)
      footnote(numbering: note.numbering, target)
    }
  }
}

#let appendix-definition-labels(body) = {
  if type(body) != content { return () }
  let targets = ()
  if body.has("label") and str(body.label).starts-with("def:") {
    targets.push(body.label)
  }
  if body.has("children") {
    for child in body.children { targets += appendix-definition-labels(child) }
  } else if body.has("child") {
    targets += appendix-definition-labels(body.child)
  } else if body.has("body") {
    targets += appendix-definition-labels(body.body)
  }
  targets
}

#let appendix-note(body) = footnote(numbering: "1)", body)
