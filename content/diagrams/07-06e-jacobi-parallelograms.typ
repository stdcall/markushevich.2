#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": diagram-style, sum-point, times-point

// The three lattices share omega2=omega1+omega3. Their divisor classes,
// side vectors and all marker positions are derived from this basis.
#let jacobi-period-parallelograms() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let zero = (0, 0)
  let w1 = (6, 1.5)
  let w3 = (4, 4)
  let w2 = sum-point(w1, w3)
  assert(w1.at(0) * w3.at(1) - w1.at(1) * w3.at(0) > 0)
  let lattice(a, b) = sum-point(times-point(w1, a), times-point(w3, b))
  let panels = (
    (
      origin: (0, 0),
      sides: (times-point(w1, 4), times-point(w3, 2)),
      zeros: (zero, times-point(w1, 2)),
      poles: (w3, lattice(2, 1)),
      labels: (
        (zero, $0$, (-0.8, -0.5), "north-east"),
        (times-point(w1, 2), $2 omega_1$, (0.3, -1.1), "north"),
        (times-point(w1, 4), $4 omega_1$, (0.4, -1.1), "north-west"),
        (times-point(w3, 2), $2 omega_3$, (-0.3, 1.1), "south-east"),
      ),
    ),
    (
      origin: (36, 0),
      sides: (times-point(w1, 4), times-point(w2, 2)),
      zeros: (w1, times-point(w1, 3)),
      poles: (lattice(2, 1), lattice(4, 1)),
      labels: (
        (zero, $0$, (-0.8, -0.5), "north-east"),
        (w1, $omega_1$, (0, -1.1), "north"),
        (times-point(w1, 3), $3 omega_1$, (0, -1.1), "north"),
        (times-point(w1, 4), $4 omega_1$, (0.5, -1.1), "north-west"),
        (times-point(w2, 2), $2 omega_2$, (-0.4, 1.1), "south-east"),
      ),
    ),
    (
      origin: (83, 0),
      sides: (times-point(w1, 2), times-point(w3, 4)),
      zeros: (lattice(1, 1), lattice(1, 3)),
      poles: (w3, times-point(w3, 3)),
      labels: (
        (zero, $0$, (-0.8, -0.5), "north-east"),
        (w1, $omega_1$, (0, -1.1), "north"),
        (times-point(w1, 2), $2 omega_1$, (0.5, -1.1), "north-west"),
        (w3, $omega_3$, (-0.7, 0.5), "south-east"),
        (times-point(w3, 3), $3 omega_3$, (-0.7, 0.5), "south-east"),
        (times-point(w3, 4), $4 omega_3$, (-0.5, 1.1), "south-east"),
      ),
    ),
  )
  assert(panels.map(p => p.labels.len()).sum() == 15)
  assert(panels.map(p => p.zeros.len()).sum() == 6)
  assert(panels.map(p => p.poles.len()).sum() == 6)
  for panel in panels {
    let at(p) = sum-point(panel.origin, p)
    let (a, b) = panel.sides
    let opposite = sum-point(a, b)
    line(at(a), at(opposite), at(b), stroke: (
      thickness: 0.4pt,
      dash: "dashed",
    ))
    // Keep each full side continuous. An interior arrow tip is drawn
    // separately, so mark placement cannot shorten its supporting side.
    for side in (a, b) {
      line(at(zero), at(side), stroke: 0.7pt)
      mark(
        at(times-point(side, 0.90)),
        at(side),
        symbol: "stealth",
        fill: black,
        scale: 0.65,
      )
    }
    for p in panel.zeros {
      circle(at(p), radius: 0.5, fill: white, stroke: 0.5pt)
    }
    for p in panel.poles {
      line(
        at(sum-point(p, (-0.43, -0.43))),
        at(sum-point(p, (0.43, 0.43))),
        stroke: 0.5pt,
      )
      line(
        at(sum-point(p, (-0.43, 0.43))),
        at(sum-point(p, (0.43, -0.43))),
        stroke: 0.5pt,
      )
    }
    for (p, name, offset, anchor) in panel.labels {
      content(at(sum-point(p, offset)), name, anchor: anchor)
    }
  }
})
