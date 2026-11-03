#import "@preview/cetz:0.5.2"

#let add(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
#let times(t, p) = (t * p.at(0), t * p.at(1))

#let shifted-period-contour() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  let origin = (0, 0)
  let a = (55, 0)
  let b = (20, 27)
  let opposite = add(a, b)
  let shift = times(-0.22, opposite)
  let translated = (origin, a, opposite, b).map(p => add(p, shift))

  line(origin, opposite, stroke: (
    paint: black,
    thickness: 0.45pt,
    dash: "dashed",
  ))
  line(origin, a, opposite, b, origin, stroke: 0.7pt)
  line(..translated, translated.first(), stroke: 0.7pt)

  let poles = (
    origin,
    a,
    opposite,
    b,
    times(0.62, a),
    add(b, times(0.62, a)),
    times(0.5, b),
    add(a, times(0.5, b)),
    add(times(0.24, a), times(0.56, b)),
    add(times(0.63, a), times(0.25, b)),
  )
  for p in poles {
    circle(p, radius: 0.65, fill: black, stroke: none)
  }

  content((-1, -1), $0$, anchor: "north-east")
  content(add(a, (0, -2)), $2 omega_1$, anchor: "north")
  content(add(opposite, (1, 1)), $2 omega_2$, anchor: "south-west")
  content(add(b, (-1, 1)), $2 omega_3$, anchor: "south-east")
  content(add(shift, (0, -1)), $z_0$, anchor: "north")
  content(add(add(shift, a), (0, -1)), $z_0+2 omega_1$, anchor: "north")
  content(
    add(add(shift, opposite), (-1, 1)),
    $z_0+2 omega_2$,
    anchor: "south-east",
  )
  content(add(add(shift, b), (-1, 1)), $z_0+2 omega_3$, anchor: "south-east")
  content(add(times(0.5, b), (1, -1)), $Gamma$, anchor: "north-west")
  content(add(add(shift, times(0.5, b)), (1.5, 0)), $Gamma'$, anchor: "west")
})
