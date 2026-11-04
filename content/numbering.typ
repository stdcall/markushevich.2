// Chapters, sections and points use the native hierarchical counter.
#let heading-number(..numbers) = {
  let n = numbers.pos()
  if n.len() == 1 {
    "Глава " + numbering("I", n.first())
  } else if n.len() == 2 {
    "§ " + str(n.at(1)) + "."
  } else {
    str(n.at(1)) + "." + str(n.at(2)) + "."
  }
}

#let formula-number(n) = context {
  let place = counter(heading).get()
  "(" + place.slice(1, 3).map(str).join(".") + ":" + str(n) + ")"
}

// A separate article retains its own series across source-file boundaries.
#let appendix-section-counter = counter("appendix-section")
#let appendix-point-counter = counter("appendix-point")
#let appendix-note-counter = counter("appendix-author-note")
#let appendix-mode = state("appendix-mode", false)
#let appendix-equation-tag = metadata((kind: "appendix-equation"))
#let appendix-equations = math.equation.where(
  supplement: appendix-equation-tag,
)
#let appendix-theorems = figure.where(kind: "appendix-theorem")
#let appendix-named-theorems = figure.where(kind: "appendix-named-theorem")
#let appendix-theorem-family = counter("appendix-theorem-family")
#let appendix-family-state = state("appendix-theorem-family", none)
#let appendix-note-reference-tag = metadata("appendix-note-reference")
#let appendix-named-number(family, case, cases) = {
  let roman = numbering("I", family)
  if cases {
    let subscripts = "₀₁₂₃₄₅₆₇₈₉".clusters()
    roman + str(case).clusters().map(c => subscripts.at(int(c))).join()
  } else { roman }
}
#let appendix-theorem-number(element) = {
  let group = appendix-family-state.at(element.location())
  assert(group != none and group.family == element.supplement.value.family)
  appendix-named-number(
    appendix-theorem-family.at(element.location()).first(),
    counter(appendix-named-theorems).at(element.location()).first(),
    group.cases,
  )
}

#let list-number(pattern, n) = if type(pattern) == dictionary {
  if pattern.kind == "property-variant" {
    let base = list-number(pattern.base, n)
    let ending = base.slice(-1)
    base.slice(0, -1) + "′" * pattern.primes + ending
  } else {
    assert(pattern.kind == "axiom")
    let subscripts = "₀₁₂₃₄₅₆₇₈₉".clusters()
    (
      pattern.group
        + str(n)
          .clusters()
          .map(
            it => subscripts.at(int(it)),
          )
          .join()
        + "."
    )
  }
} else if pattern == "а)" {
  "абвгдежзиклмнопрстуфхцчшщэюя".clusters().at(n - 1) + ")"
} else { numbering(pattern, n).replace("'", "′") }
