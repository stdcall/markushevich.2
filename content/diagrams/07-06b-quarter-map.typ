#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, polygon-hatching,
)

// A quarter of the same rectangular period cell used by the real sections.
#let rectangular-quarter-map(data) = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let cell-x = 31
  let cell-y = 25
  let mid-x = cell-x / 2
  let mid-y = cell-y / 2
  polygon-hatching(
    ((0, 0), (mid-x, 0), (mid-x, mid-y), (0, mid-y)),
    angle: 45deg,
    step: 0.9,
  )
  line(
    (0, 0),
    (cell-x, 0),
    (cell-x, cell-y),
    (0, cell-y),
    close: true,
    stroke: 0.6pt,
  )
  line((0, mid-y), (mid-x, mid-y), (mid-x, 0), stroke: 0.6pt)
  line((mid-x, cell-y), (mid-x, mid-y), (cell-x, mid-y), stroke: (
    thickness: 0.4pt,
    dash: "dashed",
  ))
  line((-5, 0), (38, 0), stroke: 0.4pt, mark: filled-end)
  line((0, -5), (0, 36), stroke: 0.4pt, mark: filled-end)
  content((38, -0.8), $x$, anchor: "north-west")
  content((-0.8, 36), $y$, anchor: "south-east")
  content((-0.7, -0.7), $0$, anchor: "north-east")
  content((mid-x, -1.3), $alpha$, anchor: "north")
  content((cell-x, -1.3), $2 alpha$, anchor: "north")
  content((-1.3, mid-y), $beta i$, anchor: "east")
  content((-1.3, cell-y), $2 beta i$, anchor: "east")

  let origin = 81
  let unit = 34
  let left = origin - 21
  let right = origin + 23
  polygon-hatching(
    ((left, 0), (right, 0), (right, -11), (left, -11)),
    angle: 45deg,
    step: 0.9,
  )
  line((left - 1, 0), (right + 1, 0), stroke: 0.4pt, mark: filled-end)
  line((origin, -15), (origin, 36), stroke: 0.4pt, mark: filled-end)
  content((right + 1, -0.8), $u$, anchor: "north-west")
  content((origin - 0.8, 36), $v$, anchor: "south-east")
  // These four small white frames lie strictly below the real axis and
  // its open rings: they cover hatching only, never a real boundary.
  content(
    (origin - 0.7, -2.0),
    $0$,
    anchor: "north-east",
    frame: "rect",
    fill: white,
    stroke: none,
    padding: 0.2,
  )
  for (j, value) in data.rectangular.e.enumerate() {
    let x = origin + unit * value
    let index = j + 1
    circle((x, 0), radius: 0.5, fill: white, stroke: 0.45pt)
    content(
      (x, -2.0),
      $e_index$,
      anchor: "north",
      frame: "rect",
      fill: white,
      stroke: none,
      padding: 0.2,
    )
  }
})
