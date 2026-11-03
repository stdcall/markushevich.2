#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, sum-point, times-point,
)

// A schematic period subgroup on one line. Omega is the hypothetical
// intervening period used in the contradiction, not a further generator.
#let collinear-periods() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let w = (12.3, 3.6)
  let step-count = 3
  let test-period = times-point(w, step-count + 0.36)
  let given = times-point(w, 5)
  assert(step-count < step-count + 0.36 and step-count + 0.36 < step-count + 1)
  line((-14, 0), (78, 0), stroke: 0.4pt, mark: filled-end)
  line((0, -10), (0, 27), stroke: 0.4pt, mark: filled-end)
  line(times-point(w, -1.5), times-point(w, 5.8), stroke: 0.8pt)
  for p in (
    times-point(w, -1),
    (0, 0),
    w,
    times-point(w, step-count),
    test-period,
    times-point(w, step-count + 1),
    given,
  ) {
    circle(p, radius: 0.38, fill: black, stroke: none)
  }
  content((-0.7, 0.6), $0$, anchor: "south-east")
  content(sum-point(times-point(w, -1), (0, -1)), $-omega_1$, anchor: "north")
  content(sum-point(w, (0, -5)), $omega_1$, anchor: "north")
  content(
    sum-point(times-point(w, step-count), (-1, -1)),
    $n omega_1$,
    anchor: "north",
  )
  content(sum-point(test-period, (0, 1.1)), $Omega$, anchor: "south")
  content(
    sum-point(times-point(w, step-count + 1), (1, -2.5)),
    $(n+1)omega_1$,
    anchor: "north",
  )
  content(sum-point(given, (0, -1)), $omega'$, anchor: "north")
  content(sum-point(times-point(w, 5.6), (0, 1)), $L$, anchor: "south")
})
