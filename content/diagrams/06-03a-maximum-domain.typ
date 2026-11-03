#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, filled-heads, polar-point, sum-point,
)

#let two-constants-domain() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  let radius = 31
  let first-angle = 170deg
  let second-angle = 80deg
  let upper-angle = 115deg
  let lower-angle = 235deg
  let first = polar-point(radius, first-angle)
  let second = polar-point(radius, second-angle)
  let upper = polar-point(radius, upper-angle)
  let lower = polar-point(radius, lower-angle)
  let beta-angle = (first-angle - second-angle) / 2
  let alpha-angle = 180deg - beta-angle
  assert(0deg < beta-angle and beta-angle < 180deg)
  assert(alpha-angle + beta-angle == 180deg)
  assert(second-angle < upper-angle and upper-angle < first-angle)
  assert(first-angle < lower-angle and lower-angle < second-angle + 360deg)

  circle((0, 0), radius: radius)
  line(first, second)
  line(upper, first, mark: filled-end)
  line(lower, first, mark: filled-end)
  line(upper, second, mark: filled-end)
  line(lower, second)
  line((0, 0), first, stroke: (dash: "dashed"), mark: filled-end)
  line((0, 0), second, stroke: (dash: "dashed"))

  cetz.angle.angle(
    (0, 0),
    second,
    first,
    radius: 4.6,
    label-radius: 8.5,
    name: "central-minor",
    mark: filled-heads,
  )
  content("central-minor.label", $2beta$, anchor: "east")
  cetz.angle.angle(
    (0, 0),
    first,
    second,
    radius: 6.2,
    label-radius: 9.4,
    label: $2alpha$,
    mark: filled-heads,
  )
  cetz.angle.angle(
    lower,
    second,
    first,
    radius: 8,
    label-radius: 10.8,
    label: $beta$,
    mark: filled-heads,
  )
  cetz.angle.angle(
    upper,
    first,
    second,
    direction: "far",
    radius: 5.1,
    label-radius: 8.5,
    label: $2pi-alpha=pi+beta$,
    mark: filled-end,
  )

  circle((0, 0), radius: 0.35, fill: black, stroke: none)
  content((1.8, 0), $0$, anchor: "west")
  content(polar-point(radius + 1.2, first-angle), $zeta_1$, anchor: "east")
  content(polar-point(radius + 1.2, second-angle), $zeta_2$, anchor: "west")
  content(sum-point(upper, (0, 1.5)), $z$, anchor: "south")
  content(sum-point(lower, (0, -1.1)), $z$, anchor: "north")
  content(polar-point(radius + 2, -28deg), $sigma$, anchor: "west")
  content(polar-point(radius + 1.5, 136deg), $Sigma$, anchor: "east")
})
