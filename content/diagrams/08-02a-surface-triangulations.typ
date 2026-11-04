#import "@preview/cetz:0.5.2": canvas, draw

#let diagram-style() = draw.set-style(
  stroke: 0.45pt,
  content: (
    padding: 1.1,
    wrap: text.with(top-edge: "bounds", bottom-edge: "bounds"),
  ),
)
#let filled-head = (end: "stealth", fill: black, scale: 0.7)

#let sphere-triangulation() = canvas(length: 1mm, {
  import draw: *
  diagram-style()
  let radius = 17
  let reach = radius + 6
  let vertices = ((radius, 0), (0, radius), (-radius, 0), (0, -radius))
  line((-reach, 0), (reach, 0), mark: filled-head)
  line((0, -reach), (0, reach), mark: filled-head)
  line(..vertices, close: true, stroke: 0.8pt)
  for (label, position) in (
    ($1$, (radius / 3, radius / 3)),
    ($2$, (-radius / 3, radius / 3)),
    ($3$, (-radius / 3, -radius / 3)),
    ($4$, (radius / 3, -radius / 3)),
    ($5$, (radius * 0.73, radius * 0.73)),
    ($6$, (-radius * 0.73, radius * 0.73)),
    ($7$, (-radius * 0.73, -radius * 0.73)),
    ($8$, (radius * 0.73, -radius * 0.73)),
  ) { content(position, label) }
})

#let torus-triangulation() = canvas(length: 1mm, {
  import draw: *
  diagram-style()
  let step = (18, 12)
  let at(i, j) = (i * step.at(0), j * step.at(1))
  for i in range(4) { line(at(i, 0), at(i, 3)) }
  for j in range(4) { line(at(0, j), at(3, j)) }
  for row in range(3) {
    let j = 2 - row
    for i in range(3) {
      line(at(i, j), at(i + 1, j + 1))
      let odd = 6 * row + 2 * i + 1
      content(at(i + 1 / 3, j + 2 / 3), $#{ odd }$)
      content(at(i + 2 / 3, j + 1 / 3), $#{ odd + 1 }$)
    }
  }
  for (i, label) in ($A$, $B$, $C$, $A$).enumerate() {
    content(at(i, 3), label, anchor: "south")
    content(at(i, 0), label, anchor: "north")
  }
  for (j, label) in ((2, $D$), (1, $E$)) {
    content(at(0, j), label, anchor: "east")
    content(at(3, j), label, anchor: "west")
  }
})

#let mobius-triangulation() = canvas(length: 1mm, {
  import draw: *
  diagram-style()
  let width = 96
  let central = 6.5
  let band = 6
  let half-height = central + 4 * band
  let column = width / 3
  let levels = range(4).map(n => central + band * n)
  let all-levels = (
    (-half-height,) + levels.rev().map(y => -y) + levels + (half-height,)
  )
  let at(i, y) = (i * column, y)
  for i in range(4) { line(at(i, -half-height), at(i, half-height)) }
  for y in all-levels { line(at(0, y), at(3, y)) }
  for pair in all-levels.windows(2) {
    let (lower, upper) = pair
    for i in range(3) { line(at(i, lower), at(i + 1, upper)) }
  }
  // Beyond n=3 the family is half-height-band*2^(3-n), tending to the excluded
  // limits.
  for (n, y) in levels.enumerate() {
    content(at(0, y), $A_#n$, anchor: "east")
    content(at(0, -y), $B_#n$, anchor: "east")
    content(at(3, -y), $A_#n$, anchor: "west")
    content(at(3, y), $B_#n$, anchor: "west")
  }
  let triangles = (
    (1, 1, true),
    (2, 0, false),
    (3, 0, true),
    (4, 2, false),
    (5, 2, true),
    (6, 1, false),
  )
  let tri(i, upper) = if upper {
    (at(i, -central), at(i + 1, central), at(i, central))
  } else { (at(i, -central), at(i + 1, -central), at(i + 1, central)) }
  let arrow(a, b, center, double: false, inset: 1.35) = {
    let interpolate(t) = (
      a.at(0) * (1 - t) + b.at(0) * t,
      a.at(1) * (1 - t) + b.at(1) * t,
    )
    let toward = (
      center.at(0) - interpolate(.5).at(0),
      center.at(1) - interpolate(.5).at(1),
    )
    let norm = calc.sqrt(
      toward.at(0) * toward.at(0) + toward.at(1) * toward.at(1),
    )
    let shift = (inset * toward.at(0) / norm, inset * toward.at(1) / norm)
    let shifted(t) = (
      interpolate(t).at(0) + shift.at(0),
      interpolate(t).at(1) + shift.at(1),
    )
    line(shifted(.23), shifted(.73), mark: filled-head)
    if double { line(shifted(.23), shifted(.57), mark: filled-head) }
  }
  for (number, i, upper) in triangles {
    let points = tri(i, upper)
    let center = (
      points.map(p => p.at(0)).sum() / 3,
      points.map(p => p.at(1)).sum() / 3,
    )
    content(center, $#{ number }$)
    let clockwise = number in (4, 5)
    let directed = if clockwise { points.rev() } else { points }
    for j in range(3) {
      arrow(directed.at(j), directed.at(calc.rem(j + 1, 3)), center)
    }
    if number == 6 {
      let reversed = directed.rev()
      for j in range(3) {
        arrow(
          reversed.at(j),
          reversed.at(calc.rem(j + 1, 3)),
          center,
          double: true,
          inset: 2.7,
        )
      }
    }
  }
})
