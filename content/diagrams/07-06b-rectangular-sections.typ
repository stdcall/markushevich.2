#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": diagram-style, filled-end, filled-heads

// The arrays are actual wp samples generated from one k=.8 lattice.
// Only the display's abscissa/ordinate scales differ between panels.
#let rectangular-real-section(data, figure-number) = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let e-values = data.rectangular.e
  let e1 = e-values.at(0)
  let e2 = e-values.at(1)
  let e3 = e-values.at(2)
  let x-scale = ("47": 15, "48": 15.5, "49": 19, "50": 20).at(
    str(figure-number),
  )
  let y-scale = (
    "47": 5 / e1,
    "48": 12 / e1,
    "49": 8 / calc.abs(e3),
    "50": 8 / calc.abs(e3),
  ).at(str(figure-number))
  let x-max = ("47": 6.5, "48": 5.5, "49": 4.65, "50": 4.6).at(
    str(figure-number),
  )
  let y-min = ("47": -5, "48": -5, "49": -19, "50": -38).at(str(figure-number))
  let y-max = ("47": 54, "48": 36, "49": 31, "50": 13).at(str(figure-number))
  let guides = (thickness: 0.35pt, dash: "dashed")
  let section = data.graph_samples.at(str(figure-number))
  for branch in section {
    line(
      ..branch.map(p => (x-scale * p.at(0), y-scale * p.at(1))),
      stroke: 0.7pt,
    )
  }
  if figure-number == 47 {
    for t in (2, 4, 6) {
      line(
        (x-scale * t, 0),
        (x-scale * t, data.caps.at("47") * y-scale),
        stroke: guides,
      )
    }
    line(
      (x-scale, 0),
      (x-scale, y-scale * e1),
      stroke: 0.35pt,
      mark: filled-heads,
    )
    content((x-scale - 1.2, y-scale * e1 / 2), $e_1$, anchor: "east")
  } else if figure-number == 48 {
    line((-4.5, y-scale * e1), (0, y-scale * e1), stroke: guides)
    for t in (1, 5) {
      line((x-scale * t, 0), (x-scale * t, y-scale * e2), stroke: 0.35pt)
    }
    line((-4.5, 0), (-4.5, y-scale * e1), stroke: 0.35pt, mark: filled-heads)
    content((-5.7, y-scale * e1 / 2), $e_1$, anchor: "east")
    content((x-scale, y-scale * e2 + 2.3), $e_2$, anchor: "south")
  } else if figure-number == 49 {
    for t in (2, 4) {
      line((x-scale * t, 0), (x-scale * t, y-scale * e3), stroke: guides)
    }
    line((-4.5, 0), (-4.5, y-scale * e3), stroke: 0.35pt, mark: filled-heads)
    line((-4.5, y-scale * e3), (0, y-scale * e3), stroke: guides)
    content((-5.7, y-scale * e3 / 2), $e_3$, anchor: "east")
    content((x-scale, y-scale * e2 + 0.9), $e_2$, anchor: "south")
  } else {
    for t in (2, 4) {
      line(
        (x-scale * t, 0),
        (x-scale * t, -data.caps.at("50") * y-scale),
        stroke: guides,
      )
    }
    line((x-scale * 3, 0), (x-scale * 3, y-scale * e3), stroke: guides)
    line(
      (x-scale, 0),
      (x-scale, y-scale * e3),
      stroke: 0.35pt,
      mark: filled-heads,
    )
    content((x-scale + 1.2, y-scale * e3 / 2), $e_3$, anchor: "west")
  }
  line((-8.5, 0), (x-scale * x-max, 0), stroke: 0.4pt, mark: filled-end)
  line((0, y-min), (0, y-max), stroke: 0.4pt, mark: filled-end)
  let ordinate-name = if figure-number == 47 { $℘(x)$ } else if (
    figure-number == 48
  ) {
    $℘(alpha+i y)$
  } else if figure-number == 49 { $℘(x+i beta)$ } else { $℘(i y)$ }
  content((-1, y-max + 0.3), ordinate-name, anchor: "south-east")
  let abscissa-name = if figure-number in (47, 49) { $x$ } else { $y$ }
  content((x-scale * x-max, -1), abscissa-name, anchor: "north-west")
  if figure-number != 49 { content((-0.8, -1), $0$, anchor: "north-east") }
  let last = if figure-number in (47, 48) { 5 } else { 4 }
  for t in range(1, last + 1) {
    let name = if figure-number in (47, 49) {
      if t == 1 { $alpha$ } else { $#t alpha$ }
    } else { if t == 1 { $beta$ } else { $#t beta$ } }
    let offset = if (
      figure-number == 50 or (figure-number == 49 and calc.rem(t, 2) == 0)
    ) { 1.3 } else {
      -1.3
    }
    content((x-scale * t, offset), name, anchor: if offset > 0 {
      "south"
    } else { "north" })
  }
})
