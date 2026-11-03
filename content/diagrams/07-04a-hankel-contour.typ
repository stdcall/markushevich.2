#import "@preview/cetz:0.5.2"

#let polar(radius, angle) = (
  radius * calc.cos(angle),
  radius * calc.sin(angle),
)
#let circle-arc(radius, first, last, steps: 80) = range(steps + 1).map(
  k => polar(radius, first + (last - first) * k / steps),
)

#let hankel-contour() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  set-style(
    stroke: 0.55pt,
    mark: (fill: black, scale: 0.68, stroke: 0.45pt),
  )
  let outer-radius = 21
  let inner-radius = 9
  let opening = 140deg
  circle((0, 0), radius: outer-radius, stroke: 0.9pt)
  circle((0, 0), radius: inner-radius, stroke: 0.9pt)
  line((-33, 0), (0, 0), stroke: 0.75pt)
  line((0, 0), (30, 0), stroke: (dash: "dashed"), mark: (end: "stealth"))
  for side in (-1, 1) {
    let angle = side * opening
    line(polar(35, angle), polar(inner-radius, angle), stroke: 0.85pt)
  }
  line((-16, 0.8), (-11, 0.8), mark: (start: "stealth"))
  line((-16, -0.8), (-11, -0.8), mark: (end: "stealth"))
  line(
    ..circle-arc(outer-radius - 1.2, 174deg, opening + 6deg),
    mark: (end: "stealth"),
  )
  line(
    ..circle-arc(outer-radius - 1.2, -opening - 6deg, -174deg),
    mark: (end: "stealth"),
  )
  line(polar(18, opening), polar(12, opening), mark: (end: "stealth"))
  line(polar(12, -opening), polar(18, -opening), mark: (end: "stealth"))
  line(
    ..circle-arc(inner-radius + 0.8, opening + 5deg, 173deg),
    mark: (end: "stealth"),
  )
  line(
    ..circle-arc(inner-radius + 0.8, -173deg, -opening - 5deg),
    mark: (end: "stealth"),
  )
  line((0, 0), polar(inner-radius, 45deg), mark: (end: "stealth"))
  line(
    polar(inner-radius, opening),
    (0, 0),
    stroke: (dash: "dashed"),
  )
  line(
    (0, 0),
    polar(outer-radius, -40deg),
    stroke: (dash: "dashed"),
    mark: (end: "stealth"),
  )
  line(
    ..circle-arc(inner-radius + 1.5, 2deg, opening - 2deg),
    mark: (start: "stealth", end: "stealth"),
  )
  content((0, -0.7), $O$, anchor: "north-east")
  content(polar(6.5, 52deg), $epsilon$, anchor: "east")
  content(polar(15, -35deg), $R$, anchor: "south-west")
  content(polar(12.5, 62deg), $alpha$)
  content(polar(17, opening - 12deg), $Gamma''_R$, anchor: "south")
  content(polar(17, -opening + 12deg), $Gamma'_R$, anchor: "north")
  content(polar(23, 158deg), $C''_R$, anchor: "east")
  content(polar(23, -158deg), $C'_R$, anchor: "east")
})
