#import "@preview/cetz:0.5.2"

// These are folded gluing diagrams, not a metric graph of a complex
// function. Each half-plane is truncated for display. The bank relation
// is the defining data; its drawing uses the same ruled-fold template.
#let power-banks(sheet-count) = (
  negative: range(sheet-count).map(k => (2 * k + 1, 2 * k + 2)),
  positive: range(sheet-count).map(k => (
    2 * k + 2,
    2 * calc.rem(k + 1, sheet-count) + 1,
  )),
)
#let logarithm-banks(first, last) = (
  negative: range(first, last + 1)
    .filter(j => calc.rem(j, 2) != 0)
    .map(j => (j, j + 1)),
  positive: range(first, last)
    .filter(j => calc.rem(j, 2) == 0)
    .map(j => (j, j + 1)),
)
#let display-offset(k) = (3.2 * k, -5 * k)
#let plus(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))

// A ruled fold joins an upper half-plane to its prescribed lower bank.
// Cubic smooth-step separates the banks only in the displayed centre;
// all endpoint coordinates are computed from the paired sheet offsets.
#let fold-point(t, k-upper, k-lower, side) = {
  let q = (1 - t) / 2
  let blend = q * q * (3 - 2 * q)
  let first = display-offset(k-upper)
  let last = display-offset(k-lower)
  let offset = (
    (1 - blend) * first.at(0) + blend * last.at(0),
    (1 - blend) * first.at(1) + blend * last.at(1),
  )
  plus((side * 21 + 12 * t + 2.5 * calc.sin(180deg * t), 23 * t), offset)
}
#let folded-bank(k-upper, k-lower, side) = range(101).map(
  n => fold-point(1 - 2 * n / 100, k-upper, k-lower, side),
)

#let sheet-display(upper-numbers, lower-numbers, cyclic: false) = cetz.canvas(
  length: 1mm,
  {
    import cetz.draw: *
    set-style(stroke: 0.65pt)
    let count = upper-numbers.len()
    assert(count == lower-numbers.len())
    // Far sides of the half-planes: three/four interior rear sides are
    // hidden, not broken visible contours.
    for k in range(count) {
      let offset = display-offset(k)
      line(
        plus((-9, 23), offset),
        plus((33, 23), offset),
        stroke: if k == 0 { 0.65pt } else {
          (dash: "dashed", thickness: 0.5pt)
        },
      )
      line(plus((-33, -23), offset), plus((9, -23), offset))
      line(
        ..folded-bank(k, k, -1),
        stroke: if k == 0 { 0.65pt } else {
          (dash: "dashed", thickness: 0.5pt)
        },
      )
      content(
        plus((34.5, 23), offset),
        $delta_(#upper-numbers.at(k))$,
        anchor: "west",
      )
      content(
        plus((-34, -23), offset),
        $delta_(#lower-numbers.at(k))$,
        anchor: "east",
      )
    }
    // The positive bank of even j meets the upper bank j+1. In the
    // finite power model only, the last bank returns to the first.
    let folds = range(count - 1).map(k => (k + 1, k))
    if cyclic { folds += ((0, count - 1),) }
    for pair in folds { line(..folded-bank(..pair, 1)) }
    if not cyclic {
      line(plus((33, 23), display-offset(0)), fold-point(0.12, 0, 0, 1))
      line(fold-point(-0.12, count - 1, count - 1, 1), plus(
        (9, -23),
        display-offset(count - 1),
      ))
    }
    if cyclic {
      // Ruled hatch fibres between consecutive folded banks. These
      // describe the displayed joining strip, not extra sheet edges.
      for n in range(1, 46) {
        let t = 1 - 2 * n / 46
        line(
          fold-point(t, 0, count - 1, 1),
          fold-point(t, count - 1, count - 2, 1),
          stroke: 0.25pt,
        )
      }
      for k in range(count - 1) {
        let a = plus((-33, -23), display-offset(k))
        for n in range(1, 39) {
          let u = n * 1.15 / 39
          let t-first = calc.max(0, (u - 1) / 0.15)
          let t-last = calc.min(1, u / 0.15)
          let fibre(t) = plus(a, (42 * (u - 0.15 * t) + 3.2 * t, -5 * t))
          line(fibre(t-first), fibre(t-last), stroke: 0.25pt)
        }
      }
      content((-17, -0.2), $-$, anchor: "east")
      content((-13, -6.5), $-$, anchor: "east")
      content((18, 2.5), $+$, anchor: "east")
      content((15, -6.5), $+$, anchor: "east")
    }
    let origin-projection = (0, -1.2)
    line(origin-projection, (19, -1.2), stroke: (
      dash: "dashed",
      thickness: 0.4pt,
    ))
    content((if cyclic { 2 } else { 5 }, -4.5), $0$, anchor: "west")
    if not cyclic {
      circle(origin-projection, radius: 0.5, fill: black, stroke: none)
    }
  },
)

#let power-root-surface() = {
  let banks = power-banks(4)
  assert(banks.negative == ((1, 2), (3, 4), (5, 6), (7, 8)))
  assert(banks.positive == ((2, 3), (4, 5), (6, 7), (8, 1)))
  sheet-display((1, 3, 5, 7), (2, 4, 6, 8), cyclic: true)
}
#let logarithm-surface() = {
  let banks = logarithm-banks(-3, 6)
  assert(banks.negative == ((-3, -2), (-1, 0), (1, 2), (3, 4), (5, 6)))
  assert(banks.positive == ((-2, -1), (0, 1), (2, 3), (4, 5)))
  sheet-display((-3, -1, 1, 3, 5), (-2, 0, 2, 4, 6))
}
