#import "@preview/cetz:0.5.2": canvas, draw

// Finite representatives of the defining sine curve and Takagi graph.
#let singular-boundary(concave: false) = canvas(length: 1mm, {
  let data = json("/assets/diagrams/08-06a-singular-boundary.json")
  draw.set-style(
    stroke: 0.5pt,
    content: (
      padding: 0,
      wrap: text.with(top-edge: "bounds", bottom-edge: "bounds"),
    ),
  )
  for segment in data.hatches {
    draw.line(..segment, stroke: 0.23pt)
  }
  draw.arc(
    data.circle.start,
    start: data.circle.angle_start * 1rad,
    stop: data.circle.angle_stop * 1rad,
    radius: data.circle.radius,
  )
  draw.line(data.points.B, data.points.C)
  draw.line(..data.curve)
  draw.arc(
    data.crosscut.start,
    start: 0deg,
    stop: -180deg,
    radius: data.crosscut.radius,
  )
  draw.line(..data.dgraph)
  draw.line(data.points.K, data.points.M, data.points.N, data.points.L)
  draw.line(..data.leader, stroke: 0.25pt)
  let head = data.head
  draw.line(head.stem_start, head.tip, stroke: 0.4pt)
  let left = (
    head.tip.at(0) - head.width / 2,
    head.tip.at(1) + head.length,
  )
  let right = (
    head.tip.at(0) + head.width / 2,
    head.tip.at(1) + head.length,
  )
  if concave {
    draw.line(
      head.tip,
      left,
      (head.tip.at(0), head.tip.at(1) + 0.67 * head.length),
      right,
      close: true,
      stroke: none,
      fill: black,
    )
  } else {
    draw.line(head.tip, left, right, close: true, stroke: none, fill: black)
  }
  for name in ("B", "zeta", "C", "K", "L") {
    draw.circle(data.points.at(name), radius: 0.38, fill: black, stroke: none)
  }
  let texts = (
    "z-plane": $(z)$,
    A: $A$,
    B: $B$,
    C: $C$,
    G: $G$,
    g: $g$,
    zeta: $zeta$,
    "w-plane": $(w)$,
    D: $D$,
    K: $K$,
    L: $L$,
    M: $M$,
    N: $N$,
  )
  for label in data.labels {
    draw.content(label.point, texts.at(label.id), anchor: label.anchor)
  }
})
