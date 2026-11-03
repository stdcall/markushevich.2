#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, sum-point, times-point,
)

// The lattice, both parallelograms, and all four marked points use one
// affine basis. No dashed side is an arrow: only the name's leader is.
#let period-lattice-reduction() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let w1 = (16, 4.55)
  let w2 = (6.5, 17)
  let lattice(s, t) = sum-point(times-point(w1, s), times-point(w2, t))
  let m1 = 1
  let m2 = 2
  let a = lattice(m1, m2)
  let residual = lattice(0.34, 0.43)
  let test-period = sum-point(a, residual)
  let label-angle = calc.atan(w1.at(1) / w1.at(0))
  assert(w1.at(0) * w2.at(1) - w1.at(1) * w2.at(0) > 0)
  for j in (0, 1) {
    assert(
      calc.abs(
        sum-point(test-period, times-point(a, -1)).at(j) - residual.at(j),
      )
        < 1e-10,
    )
  }
  for j in range(-1, 4) {
    let right = if j == 3 { 3.8 } else { 4.2 }
    line(lattice(-1.25, j), lattice(right, j), stroke: 0.35pt)
  }
  for k in range(-1, 5) {
    // Finite illustrative grid segments stop before the corner names.
    // Their ends are not additional lattice points or arrowheads.
    let upper = (0.25, 1.8, 3.0, 3.0, 1.8, 1.8).at(k + 1)
    line(lattice(k, -1.12), lattice(k, upper), stroke: 0.35pt)
  }
  line((-13, 0), (72, 0), stroke: 0.45pt, mark: filled-end)
  line((0, -15.6), (0, 55.9), stroke: 0.45pt, mark: filled-end)
  line((0, 0), a, test-period, residual, (0, 0), stroke: (
    thickness: 0.65pt,
    dash: "dashed",
  ))
  line(
    (-1.5, 3.2),
    times-point(residual, 0.58),
    stroke: 0.3pt,
    mark: filled-end,
  )
  for p in (a, test-period, residual) {
    circle(p, radius: 0.52, fill: white, stroke: 0.45pt)
  }
  circle((0, 0), radius: 0.55, fill: black, stroke: none)
  content((-0.9, -0.9), $0$, anchor: "north-east")
  content(sum-point(w1, (4, 5.7)), $omega_1$, anchor: "west")
  content(sum-point(w2, (1.6, 2)), $omega_2$, anchor: "south-west")
  content(
    sum-point(sum-point(w1, w2), (2.5, 2)),
    $omega_1+omega_2$,
    angle: label-angle,
    anchor: "south-west",
  )
  content(lattice(0.29, 0.55), $Delta$, anchor: "east")
  content(
    sum-point(a, (0, 1.5)),
    $m_1 omega_1+m_2 omega_2$,
    angle: label-angle,
    anchor: "south-east",
  )
  content(
    sum-point(sum-point(a, w1), (3, 2)),
    $(m_1+1)omega_1+m_2 omega_2$,
    angle: label-angle,
    anchor: "south-west",
  )
  content(
    sum-point(sum-point(a, w2), (0, 1.2)),
    $m_1 omega_1+(m_2+1)omega_2$,
    angle: label-angle,
    anchor: "south-east",
  )
  content(
    sum-point(sum-point(a, sum-point(w1, w2)), (-10.5, 1.8)),
    $(m_1+1)omega_1+(m_2+1)omega_2$,
    angle: label-angle,
    anchor: "south-west",
  )
  content(lattice(m1 + 0.52, m2 + 0.65), $Delta_(m_1,m_2)$, anchor: "center")
  content(sum-point(test-period, (1.4, 0)), $Omega$, anchor: "west")
  content((-0.8, 3.5), $Omega-(m_1 omega_1+m_2 omega_2)$, anchor: "east")
})
