#import "@preview/cetz:0.5.2"

// Meridian and generating interval from cylindrical three-dimensional data.
#let surface-construction(mobius: false) = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  let major-radius = 32
  let minor-radius = if mobius { 3.5 } else { 9 }
  let azimuth = 40deg
  let meridian-angle = if mobius { azimuth / 2 } else { 75deg }
  // Separate schematic vertical scales preserve the cylindrical incidence data.
  let vertical-scale = if mobius { 9 } else { 1 }
  let project(x, y, z) = (x + 0.58 * y, 0.73 * y + vertical-scale * z)
  let radial(distance) = project(
    distance * calc.cos(azimuth),
    distance * calc.sin(azimuth),
    0,
  )
  let center = radial(major-radius)
  let meridian(distance, angle) = {
    let dr = distance * calc.cos(angle)
    let dz = distance * calc.sin(angle)
    let offset = project(dr * calc.cos(azimuth), dr * calc.sin(azimuth), dz)
    (center.at(0) + offset.at(0), center.at(1) + offset.at(1))
  }
  let interpolate(a, b, t) = (
    a.at(0) + t * (b.at(0) - a.at(0)),
    a.at(1) + t * (b.at(1) - a.at(1)),
  )
  let arrow-head(tip, toward, open: false, size: 1.15) = {
    let dx = tip.at(0) - toward.at(0)
    let dy = tip.at(1) - toward.at(1)
    let norm = calc.sqrt(dx * dx + dy * dy)
    let at(back, side) = (
      tip.at(0) - size * back * dx / norm - size * side * dy / norm,
      tip.at(1) - size * back * dy / norm + size * side * dx / norm,
    )
    if open {
      line(at(1, 0.35), tip, at(1, -0.35), stroke: 0.4pt)
    } else {
      line(
        tip,
        at(1, 0.35),
        at(0.67, 0),
        at(1, -0.35),
        close: true,
        fill: black,
        stroke: none,
      )
    }
  }
  let axis(a, b) = {
    line(a, b, stroke: 0.45pt)
    arrow-head(b, a)
  }
  let angle-arc(points, upper-open: false) = {
    line(..points, stroke: 0.38pt)
    arrow-head(points.first(), points.at(1), size: 0.8)
    arrow-head(points.last(), points.at(-2), open: upper-open, size: 0.8)
  }
  let brace(a, b, offset: 1) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let norm = calc.sqrt(dx * dx + dy * dy)
    let at(t, depth) = {
      let p = interpolate(a, b, t)
      (p.at(0) - depth * dy / norm, p.at(1) + depth * dx / norm)
    }
    let p = at(0, offset)
    let q = at(1, offset)
    let middle = at(0.5, offset + 0.8)
    bezier(
      p,
      at(0.48, offset),
      at(0.03, offset + 0.9),
      at(0.42, offset - 0.2),
      stroke: 0.3pt,
    )
    bezier(at(0.48, offset), middle, at(0.5, offset), middle, stroke: 0.3pt)
    bezier(middle, at(0.52, offset), middle, at(0.5, offset), stroke: 0.3pt)
    bezier(
      at(0.52, offset),
      q,
      at(0.58, offset - 0.2),
      at(0.97, offset + 0.9),
      stroke: 0.3pt,
    )
  }
  axis((-2.8, 0), (54, 0))
  axis((0, -5), (0, 40))
  axis((0, 0), project(0, 35, 0))
  line((0, 0), center, stroke: 0.65pt)
  if not mobius {
    let circle-points = range(181).map(j => meridian(
      minor-radius,
      2 * calc.pi * j / 180 * 1rad,
    ))
    line(..circle-points, close: true, stroke: 0.8pt)
  }
  let endpoint = meridian(minor-radius, meridian-angle)
  let opposite = meridian(-minor-radius, meridian-angle)
  line(if mobius { opposite } else { center }, endpoint, stroke: 0.75pt)
  line(center, meridian(minor-radius, 0deg), stroke: (
    thickness: 0.4pt,
    dash: "dashed",
  ))
  let theta-points = range(25).map(j => project(
    7 * calc.cos(azimuth * j / 24),
    7 * calc.sin(azimuth * j / 24),
    0,
  ))
  angle-arc(theta-points, upper-open: mobius)
  let phi-radius = if mobius { 1.25 } else { 4.3 }
  let phi-points = range(33).map(j => meridian(
    phi-radius,
    meridian-angle * j / 32,
  ))
  angle-arc(phi-points)
  brace((0, 0), center, offset: 1.1)
  brace(center, endpoint, offset: 0.7)
  let r-middle = interpolate(center, endpoint, 0.5)
  let point = if mobius { interpolate(center, endpoint, 0.55) } else {
    endpoint
  }
  if mobius { circle(point, radius: 0.4, fill: black, stroke: none) }
  content((-0.7, -0.5), $O$, anchor: "north-east")
  content((54.3, -0.4), $xi$, anchor: "north")
  content((-0.7, 40), $zeta$, anchor: "east")
  let eta-tip = project(0, 35, 0)
  content((eta-tip.at(0) + 0.8, eta-tip.at(1)), $eta$, anchor: "west")
  let r-label = interpolate((0, 0), center, 0.53)
  content((r-label.at(0), r-label.at(1) + 3), $R$, anchor: "south")
  content((r-middle.at(0) - 2, r-middle.at(1)), $r$, anchor: "east")
  if mobius {
    content((point.at(0) + 1, point.at(1) + 0.5), $P$, anchor: "west")
  } else {
    content((point.at(0) + 1, point.at(1) + 1.8), $P$, anchor: "south")
  }
  content((12, 2.3), $theta$, anchor: "west")
  let phi-label = meridian(phi-radius, meridian-angle * 0.6)
  content((phi-label.at(0) + 1.6, phi-label.at(1) + 1), $phi$, anchor: "west")
})

#let torus-meridian() = surface-construction()
#let mobius-generator() = surface-construction(mobius: true)
