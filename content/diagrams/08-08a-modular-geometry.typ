#import "@preview/cetz:0.5.2"

#let data = json("../../assets/diagrams/08-08a-modular-geometry.json")
#let names = (
  A: $A$,
  B: $B$,
  C: $C$,
  D: $D$,
  E: $E$,
  F: $F$,
  K: $K$,
  L: $L$,
  M: $M$,
  N: $N$,
  O: $O$,
  P: $P$,
  I: $italic("I")$,
  II: $italic("II")$,
  III: $italic("III")$,
  "plane-z": $(z)$,
  "plane-w": $(w)$,
  "0": $0$,
  "1": $1$,
  Aprime: $A'$,
  Bprime: $B'$,
  Cprime: $C'$,
  sigma: $sigma$,
  tau: $tau$,
)

#let style() = {
  cetz.draw.set-style(
    stroke: 0.45pt,
    content: (
      padding: 0,
      wrap: text.with(top-edge: "bounds", bottom-edge: "bounds"),
    ),
  )
}

#let filled-head(start, end, both: false) = {
  import cetz.draw: *
  let delta = (end.at(0) - start.at(0), end.at(1) - start.at(1))
  let norm = calc.sqrt(delta.at(0) * delta.at(0) + delta.at(1) * delta.at(1))
  let direction = (delta.at(0) / norm, delta.at(1) / norm)
  let back(origin, amount, side) = (
    origin.at(0) - amount * direction.at(0) - side * direction.at(1),
    origin.at(1) - amount * direction.at(1) + side * direction.at(0),
  )
  line(if both { back(start, -1.2, 0) } else { start }, back(end, 1.2, 0))
  line(
    end,
    back(end, 1.8, 0.65),
    back(end, 1.2, 0),
    back(end, 1.8, -0.65),
    close: true,
    fill: black,
    stroke: none,
  )
  if both {
    line(
      start,
      back(start, -1.8, 0.65),
      back(start, -1.2, 0),
      back(start, -1.8, -0.65),
      close: true,
      fill: black,
      stroke: none,
    )
  }
}

#let labels(fields) = {
  for field in fields {
    cetz.draw.content(field.at("at"), names.at(field.key), anchor: field.anchor)
  }
}

#let modular-disk-tiles() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  style()
  let model = data.at("82")
  for segment in model.hatch { line(..segment, stroke: 0.22pt) }
  circle(model.circle.at(0), radius: model.circle.at(1))
  for curve in model.curves { line(..curve.points) }
  filled-head(..model.axis, both: true)
  for point in model.dots {
    circle(point, radius: 0.52, fill: black, stroke: none)
  }
  labels(model.labels)
})

#let modular-limiting-gap() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  style()
  let model = data.at("83")
  circle(model.circle.at(0), radius: model.circle.at(1))
  for curve in model.curves {
    line(..curve.points, stroke: if curve.dashed { (dash: "dashed") } else {
      0.45pt
    })
  }
  labels(model.labels)
})

#let modular-half-plane-tiles() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  style()
  let model = data.at("84")
  for segment in model.hatch { line(..segment, stroke: 0.22pt) }
  for curve in model.curves { line(..curve.points) }
  for wall in model.verticals {
    filled-head((wall.at(0), wall.at(1)), (wall.at(0), wall.at(2)))
  }
  filled-head(..model.axis)
  labels(model.labels)
})
