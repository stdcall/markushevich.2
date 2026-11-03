#import "@preview/cetz:0.5.2"

#let plus-vector = cetz.vector.add
#let times-vector = cetz.vector.scale
#let project-vector(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1)
#let polar-point(r, a) = (r * calc.cos(a), r * calc.sin(a))
#let disk-polygon(c, r) = range(161).map(k => plus-vector(c, polar-point(
  r,
  360deg * k / 160,
)))

// Parallel hatching is intersected with a polygon by the even-odd rule.
// The polygon itself is obtained from the defining curves.
#let hatch-region(points, angle, pitch: 0.9) = {
  import cetz.draw: line
  let direction = polar-point(1, angle)
  let normal = (-direction.at(1), direction.at(0))
  let offsets = points.map(p => project-vector(p, normal))
  let first = int(calc.floor(calc.min(..offsets) / pitch))
  let last = int(calc.ceil(calc.max(..offsets) / pitch))
  for j in range(first, last + 1) {
    let level = j * pitch
    let crossings = ()
    for k in range(points.len()) {
      let a = points.at(k)
      let b = points.at(calc.rem(k + 1, points.len()))
      let da = project-vector(a, normal) - level
      let db = project-vector(b, normal) - level
      if (da <= 0 and db > 0) or (db <= 0 and da > 0) {
        let fraction = da / (da - db)
        let p = range(2).map(i => a.at(i) + fraction * (b.at(i) - a.at(i)))
        crossings.push(project-vector(p, direction))
      }
    }
    crossings = crossings.sorted()
    for k in range(0, crossings.len() - 1, step: 2) {
      line(
        plus-vector(times-vector(normal, level), times-vector(
          direction,
          crossings.at(k),
        )),
        plus-vector(times-vector(normal, level), times-vector(
          direction,
          crossings.at(k + 1),
        )),
        stroke: 0.22pt,
      )
    }
  }
}

#let domain-style() = {
  cetz.draw.set-style(
    stroke: 0.6pt,
    content: (
      padding: 0.8,
      wrap: body => box(fill: white, inset: 0.3mm, text(
        top-edge: "bounds",
        bottom-edge: "bounds",
        body,
      )),
    ),
  )
}

#let caratheodory-spiral() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  domain-style()
  // G lies between two clockwise logarithmic spirals approaching r=R.
  // The shift beta<2pi leaves a connected channel to infinity between
  // consecutive turns. The limiting disk is a third complementary region.
  let inner-radius = 13
  let amplitude = 15
  let decay = 0.16
  let beta = calc.pi
  let initial-angle = 30deg
  let radius(t) = inner-radius + amplitude * calc.exp(-decay * t)
  let spiral(t, shift: 0) = polar-point(
    radius(t + shift),
    initial-angle - t * 1rad,
  )
  let terminal = 2 * calc.pi + (initial-angle + 45deg) / 1rad
  let outer = range(301).map(j => spiral(terminal * j / 300))
  let inner = range(301).map(j => spiral(terminal * j / 300, shift: beta))
  let midpoint-radius = (radius(0) + radius(beta)) / 2
  let cap-radius = (radius(0) - radius(beta)) / 2
  let cap-center = polar-point(midpoint-radius, initial-angle)
  let cap = range(41).map(j => plus-vector(cap-center, polar-point(
    cap-radius,
    initial-angle + 180deg - j * 180deg / 40,
  )))
  let strip = (..outer, ..inner.rev(), ..cap)
  let window = ((-29, -26), (31, -26), (31, 27), (-29, 27))
  hatch-region(window, 90deg, pitch: 0.85)
  // The inward part of the unbounded component is unhatched.
  // This fill mask does not introduce an additional boundary.
  let first-turn = range(241).map(j => spiral(2 * calc.pi * j / 240))
  line((0, 0), ..first-turn, close: true, fill: white, stroke: none)
  let disk = disk-polygon((0, 0), inner-radius)
  line(..disk, close: true, fill: white, stroke: none)
  hatch-region(disk, 0deg)
  line(..disk, close: true)
  line(..strip, close: true, fill: white, stroke: none)
  hatch-region(strip, 0deg)
  hatch-region(strip, 90deg)
  line(..strip, close: true)
  let center(t) = polar-point(
    (radius(t) + radius(t + beta)) / 2,
    initial-angle - t * 1rad,
  )
  line(center(terminal - 0.14), center(terminal + 0.21), mark: (
    end: "stealth",
    fill: black,
    length: 3.8mm,
    width: 3.2mm,
    inset: 0.8mm,
  ))
  content(plus-vector(cap-center, (0.2, -1.8)), $G$)
  content((-3, 25), $G_infinity$)
})

#let non-caratheodory-domains() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  domain-style()
  let radius = 12
  let panel-half = 18
  for (j, center) in ((0, (-23, 0)), (1, (23, 0))) {
    let window = (
      (-panel-half, -16),
      (panel-half, -16),
      (panel-half, 17),
      (-panel-half, 17),
    ).map(p => plus-vector(p, center))
    hatch-region(window, if j == 0 { 45deg } else { -45deg })
    let outer = disk-polygon(center, radius)
    line(..outer, close: true, fill: white, stroke: none)
    hatch-region(outer, 45deg, pitch: 0.8)
    hatch-region(outer, -45deg, pitch: 0.8)
    line(..outer, close: true)
    if j == 0 {
      line(center, plus-vector(center, (radius, 0)))
      content(plus-vector(center, (-4, 1.5)), $G$)
    } else {
      let inner-radius = radius * 0.63
      let inner-center = plus-vector(center, (radius - inner-radius, 0))
      let inner = disk-polygon(inner-center, inner-radius)
      line(..inner, close: true, fill: white, stroke: none)
      hatch-region(inner, 0deg)
      line(..inner, close: true)
      content(plus-vector(center, (-4.0, 5.5)), $G$)
    }
    content(plus-vector(center, (-1, 19)), $G_infinity$)
  }
})
