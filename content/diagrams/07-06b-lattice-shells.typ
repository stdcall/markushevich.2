#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, sum-point, times-point,
)

// All grid nodes, shell boundaries and projections use one affine basis.
// The four outer corners and the origin have no separate circular marker.
#let period-lattice-shells() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let base-x = (9.8, 1.65)
  let base-y = (1.8, 9.5)
  let lattice(k, l) = sum-point(times-point(base-x, k), times-point(base-y, l))
  assert(base-x.at(0) * base-y.at(1) - base-x.at(1) * base-y.at(0) > 0)
  for k in range(-3, 4) {
    line(lattice(k, -3), lattice(k, 3), stroke: 0.3pt)
    line(lattice(-3, k), lattice(3, k), stroke: 0.3pt)
  }
  for j in range(1, 4) {
    line(
      lattice(-j, -j),
      lattice(j, -j),
      lattice(j, j),
      lattice(-j, j),
      close: true,
      stroke: 0.65pt,
    )
  }
  for k in range(-2, 3) {
    // Heads sit inside the outgoing segments; they do not mark outer nodes.
    for side in (-1, 1) {
      line(
        lattice(side * 2, k),
        lattice(side * 2.68, k),
        stroke: 0.35pt,
        mark: filled-end,
      )
      line(
        lattice(k, side * 2),
        lattice(k, side * 2.68),
        stroke: 0.35pt,
        mark: filled-end,
      )
    }
  }
  for k in range(-3, 4) {
    for l in range(-3, 4) {
      let shell = calc.max(calc.abs(k), calc.abs(l))
      if shell > 0 and not (calc.abs(k) == 3 and calc.abs(l) == 3) {
        circle(lattice(k, l), radius: 0.37, fill: black, stroke: none)
      }
    }
  }
  line((-39.5, 0), (39.5, 0), stroke: 0.4pt, mark: filled-end)
  line((0, -37), (0, 37), stroke: 0.4pt, mark: filled-end)
  content((39.2, -1), $x$, anchor: "north-west")
  content((-1, 37.1), $y$, anchor: "south-east")
  content((-0.8, -0.8), $0$, anchor: "north-east")
  content(lattice(0.64, 0.52), $1$, anchor: "center")
  content(lattice(1.62, 1.6), $2$, anchor: "center")
  content(lattice(2.61, 2.58), $3$, anchor: "center")
})
