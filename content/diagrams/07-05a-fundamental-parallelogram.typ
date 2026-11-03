#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, sum-point, times-point,
)

// All vertices are derived from the two basis vectors. The auxiliary
// point is hypothetical: its reflected point gives the contradiction.
#let fundamental-period-parallelogram() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let w1 = (22, 7)
  let w2 = (8, 27)
  let given = times-point(w2, 2)
  let opposite = sum-point(w1, w2)
  let test-period = sum-point(times-point(w1, 0.65), times-point(w2, 0.8))
  let reflected = sum-point(opposite, times-point(test-period, -1))
  assert(w1.at(0) * w2.at(1) - w1.at(1) * w2.at(0) > 0)
  for j in (0, 1) {
    assert(
      calc.abs(sum-point(test-period, reflected).at(j) - opposite.at(j))
        < 1e-10,
    )
  }
  line((-12, 0), (48, 0), stroke: 0.4pt, mark: filled-end)
  line((0, -10), (0, 61), stroke: 0.4pt, mark: filled-end)
  line(times-point(w1, -0.7), times-point(w1, 2.1), stroke: 0.8pt)
  line((0, 0), given, w1, stroke: 0.5pt)
  line((0, 0), w2, opposite, w1, stroke: 0.5pt)
  line(w1, w2, stroke: 0.5pt)
  line(w1, test-period, w2, reflected, w1, stroke: (
    thickness: 0.5pt,
    dash: "dashed",
  ))
  // The lower name has a thin, unheaded leader in the native image.
  line(reflected, (10, 1), (10.4, -1.2), stroke: 0.3pt)
  content((-0.8, 0.7), $0$, anchor: "south-east")
  content(sum-point(w1, (0.4, -1)), $omega_1$, anchor: "north-west")
  content(sum-point(w2, (-1, 0)), $omega_2$, anchor: "east")
  content(sum-point(given, (-0.2, 1)), $omega'_2$, anchor: "south")
  content(
    sum-point(opposite, (1, 0.6)),
    $omega_1+omega_2$,
    anchor: "south-west",
  )
  content(sum-point(test-period, (1.1, 0.8)), $omega$, anchor: "south-west")
  content((11, -1.9), $omega_1+omega_2-omega$, anchor: "north-west")
  content((5.1, 5), $D$, anchor: "south")
  content((14.5, 38), $D'$, anchor: "center")
  content((17.3, 19), $Delta$, anchor: "center")
  content(sum-point(times-point(w1, 1.9), (0, 1)), $L$, anchor: "south")
})
