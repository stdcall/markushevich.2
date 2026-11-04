#import "@preview/cetz:0.5.2": canvas, draw

#let theta-a = 180deg - calc.asin(2 / 7)
#let theta-c = -135deg
#let ellipse(t) = (1.5 * calc.cos(t), -.3 + 1.05 * calc.sin(t))
#let a = ellipse(theta-a)
#let b = (0, 0)
#let c = ellipse(theta-c)
#let p = (-.2, -.35)
#let q = (-.9, -.65)
#let reflect-y(p) = (p.at(0), -p.at(1))
#let bezier(t) = (
  3 * (1 - t) * (1 - t) * t * p.at(0)
    + 3 * (1 - t) * t * t * q.at(0)
    + t * t * t * c.at(0),
  3 * (1 - t) * (1 - t) * t * p.at(1)
    + 3 * (1 - t) * t * t * q.at(1)
    + t * t * t * c.at(1),
)
#let sum-coordinate(p) = p.at(0) + p.at(1)

// Intersections with x+y=s use the same ellipse, cubic and straight edge.
#let left-intersections(s) = {
  let points = ()
  if a.at(0) < s and s < 0 { points.push((s, 0)) }
  if sum-coordinate(c) < s and s < 0 {
    let lo = 0
    let hi = 1
    for _ in range(52) {
      let mid = (lo + hi) / 2
      if sum-coordinate(bezier(mid)) > s { lo = mid } else { hi = mid }
    }
    points.push(bezier((lo + hi) / 2))
  }
  let radius = calc.sqrt(1.5 * 1.5 + 1.05 * 1.05)
  let value = (s + .3) / radius
  if calc.abs(value) < 1 {
    let phase = calc.atan2(1.5, 1.05)
    let spread = calc.acos(value)
    for t in (phase + spread, phase - spread) {
      for turn in (-360deg, 0deg, 360deg) {
        let angle = t + turn
        if theta-c < angle and angle < theta-a {
          points.push(ellipse(angle))
        }
      }
    }
  }
  points.sorted(key: p => p.at(0))
}

#let polygon = (
  (0, 0),
  (1.8, 0),
  (1.8, 1.2),
  (.87, .65),
  (.84, 1.2),
  (.63, .65),
  (.51, 1.2),
  (0, 1.2),
)
#let right(p) = (4.25 + p.at(0), p.at(1) - .6)
#let right-reflection(p) = right((-p.at(0), p.at(1)))
#let polygon-intersections(s) = {
  let points = ()
  for j in range(polygon.len()) {
    let p = polygon.at(j)
    let q = polygon.at(calc.rem(j + 1, polygon.len()))
    let u = sum-coordinate(p)
    let v = sum-coordinate(q)
    if calc.min(u, v) < s and s < calc.max(u, v) {
      let t = (s - u) / (v - u)
      points.push((
        p.at(0) * (1 - t) + q.at(0) * t,
        p.at(1) * (1 - t) + q.at(1) * t,
      ))
    }
  }
  points.sorted(key: p => p.at(0))
}

#let reflection-domains() = canvas(length: 13mm, {
  draw.set-style(content: (padding: 0))
  for j in range(-8, 6) {
    let points = left-intersections(.17 + .32 * j)
    assert(calc.rem(points.len(), 2) == 0)
    for k in range(0, points.len(), step: 2) {
      draw.line(points.at(k), points.at(k + 1), stroke: .25pt)
    }
  }
  let dashed = (paint: black, thickness: .5pt, dash: "dashed")
  draw.bezier(b, reflect-y(c), reflect-y(p), reflect-y(q), stroke: dashed)
  draw.arc(
    reflect-y(c),
    start: -theta-c,
    stop: -theta-a,
    radius: (1.5, 1.05),
    stroke: dashed,
  )
  draw.line(a, b, stroke: .7pt)
  draw.bezier(b, c, p, q, stroke: .7pt)
  draw.arc(c, start: theta-c, stop: theta-a, radius: (1.5, 1.05), stroke: .7pt)
  for j in range(-1, 7) {
    let points = polygon-intersections(.45 + .6 * j)
    assert(calc.rem(points.len(), 2) == 0)
    for k in range(0, points.len(), step: 2) {
      draw.line(right(points.at(k)), right(points.at(k + 1)), stroke: .25pt)
    }
  }
  // The coincident vertical edge belongs to the solid boundary only once.
  draw.line(..polygon.map(right-reflection), stroke: dashed)
  draw.line(..polygon.map(right), close: true, stroke: .7pt)
  draw.arc(
    right((0, .25)),
    start: -90deg,
    stop: 90deg,
    radius: .35,
    stroke: .5pt,
  )
  draw.content((.5, 1.1), $G^*$)
  draw.content((-.7, -.16), $gamma$)
  draw.content((.15, -1.53), $d=G$)
  draw.content((1.55, -.8), $delta$)
  draw.content((-1.05, -1.65), [а)])
  draw.content(right((-1.3, .35)), $G^*$)
  draw.content(right((-.18, .6)), $gamma$)
  draw.content(right((.15, .6)), $d$)
  draw.content(right((.48, .87)), $delta$)
  draw.content(right((1.45, .5)), $G$)
  draw.content(right((0, -.35)), [б)])
})
