#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": diagram-style, filled-end

// Original half-periods are a−bi and a+bi. A diagonal display scale
// preserves their symmetric rhombus and all exact lattice incidences.
#let rhombic-period-cell(data) = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let a = data.rhombic.a
  let b = data.rhombic.b
  let display(x, y) = (12 * x, 5 * y)
  let lower = display(2 * a, -2 * b)
  let upper = display(2 * a, 2 * b)
  let right = display(4 * a, 0)
  let top-left = display(0, 4 * b)
  let top-right = display(4 * a, 4 * b)
  let guides = (thickness: 0.4pt, dash: "dashed")
  line((0, 0), lower, right, upper, close: true, stroke: 0.7pt)
  line(lower, upper, stroke: 0.35pt)
  line(top-left, top-right, right, stroke: guides)
  line(top-left, upper, top-right, stroke: guides)
  line((-5, 0), (56, 0), stroke: 0.4pt, mark: filled-end)
  line((0, -8), (0, 45), stroke: 0.4pt, mark: filled-end)
  for p in ((0, 0), right, top-left, top-right) {
    circle(p, radius: 0.48, fill: white, stroke: 0.45pt)
  }
  content((56, -0.8), $x$, anchor: "north-west")
  content((-0.8, 45), $y$, anchor: "south-east")
  content((-0.8, -0.8), $0$, anchor: "north-east")
  content((-1.2, top-left.at(1)), $4 b i$, anchor: "east")
  content((right.at(0), -1.5), $4 a$, anchor: "north")
  content((upper.at(0), upper.at(1) + 6.5), $2 a+2 b i$, anchor: "south")
  content((lower.at(0), lower.at(1) - 1.2), $2 a-2 b i$, anchor: "north")
})

#let rhombic-real-section(data, figure-number) = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let e2 = data.rhombic.critical_values.at(1).at(0)
  let x-scale = if figure-number == 52 { 11 } else { 12 }
  let y-scale = if figure-number == 52 { 5 / e2 } else { 8 / e2 }
  let x-max = if figure-number == 52 { 8.9 } else { 6.8 }
  let y-min = if figure-number == 52 { -5 } else { -52 }
  let y-max = if figure-number == 52 { 50 } else { 19 }
  let guides = (thickness: 0.35pt, dash: "dashed")
  for branch in data.graph_samples.at(str(figure-number)) {
    line(
      ..branch.map(p => (x-scale * p.at(0), y-scale * p.at(1))),
      stroke: 0.7pt,
    )
  }
  if figure-number == 52 {
    for t in (4, 8) {
      line(
        (x-scale * t, 0),
        (x-scale * t, data.caps.at("52") * y-scale),
        stroke: guides,
      )
    }
    line((2 * x-scale, 0), (2 * x-scale, y-scale * e2), stroke: guides)
    content((2 * x-scale + 1, y-scale * e2 / 2), $e_2$, anchor: "west")
  } else {
    for t in (2, 6) {
      line(
        (x-scale * t, 0),
        (x-scale * t, -data.caps.at("53") * y-scale),
        stroke: guides,
      )
    }
    line((4 * x-scale, 0), (4 * x-scale, y-scale * e2), stroke: guides)
    content((4 * x-scale + 1.2, 1.8), $e_2$, anchor: "west")
  }
  line((-6, 0), (x-scale * x-max, 0), stroke: 0.4pt, mark: filled-end)
  line((0, y-min), (0, y-max), stroke: 0.4pt, mark: filled-end)
  content(
    (-1, y-max + 0.3),
    if figure-number == 52 { $℘(x)$ } else {
      $℘(2 a+i y)$
    },
    anchor: "south-east",
  )
  content(
    (x-scale * x-max, -1),
    if figure-number == 52 { $x$ } else { $y$ },
    anchor: "north-west",
  )
  content((-0.8, -1), $0$, anchor: "north-east")
  let last = if figure-number == 52 { 8 } else { 6 }
  for t in range(2, last + 1, step: 2) {
    let left-of-pole = figure-number == 53 and t in (2, 6)
    content(
      (x-scale * t - if left-of-pole { 1.2 } else { 0 }, -1.3),
      if figure-number == 52 { $#t a$ } else { $#t b$ },
      anchor: if left-of-pole { "north-east" } else { "north" },
    )
  }
})
