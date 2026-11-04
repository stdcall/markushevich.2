#import "@preview/cetz:0.5.2"

// Each curve is an interval on one genuine circle. The bottom pair has
// disjoint omitted arcs, hence two connected components of intersection.
#let polar(radius, angle) = (
  radius * calc.cos(angle),
  radius * calc.sin(angle),
)
#let shifted(point, offset) = (
  point.at(0) + offset.at(0),
  point.at(1) + offset.at(1),
)
#let interval(radius, start, end, offset) = range(121).map(k => {
  shifted(polar(radius, start + (end - start) * k / 120), offset)
})

#let analytic-common-arcs() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  set-style(stroke: 0.65pt)
  let radius-size = 11
  let cases = (
    (offset: (0, 57), first: (90deg, 180deg), second: (90deg, 180deg)),
    (offset: (0, 29), first: (105deg, 200deg), second: (45deg, 145deg)),
    (offset: (0, 0), first: (80deg, 225deg), second: (200deg, 470deg)),
  )
  for (case-index, case-data) in cases.enumerate() {
    line(..interval(radius-size, ..case-data.first, case-data.offset))
    line(..interval(radius-size, ..case-data.second, case-data.offset))
    for angle-value in case-data.first {
      let point-position = shifted(
        polar(radius-size, angle-value),
        case-data.offset,
      )
      circle(point-position, radius: 0.65, fill: white, stroke: 0.5pt)
      if case-index != 0 {
        circle(point-position, radius: 0.28, fill: black, stroke: none)
      }
    }
    for angle-value in case-data.second {
      let point-position = shifted(
        polar(radius-size, angle-value),
        case-data.offset,
      )
      for sign-value in (-1, 1) {
        line(
          shifted(point-position, (-0.8, -sign-value * 0.8)),
          shifted(point-position, (0.8, sign-value * 0.8)),
          stroke: 0.55pt,
        )
      }
    }
  }
  content((-8, 62), $L_1$, anchor: "west")
  content((-12.5, 63), $L_2$, anchor: "east")
  content((-9, 28), $L_1$, anchor: "west")
  content((4, 40), $L_2$, anchor: "south")
  content((-10, 1), $L_1$, anchor: "west")
  content((12.5, 0), $L_2$, anchor: "west")
})
