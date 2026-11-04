#import "@preview/cetz:0.5.2": canvas, draw

#let add(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
#let sub(a, b) = (a.at(0) - b.at(0), a.at(1) - b.at(1))
#let mul(a, c) = (a.at(0) * c, a.at(1) * c)
#let norm(a) = calc.sqrt(a.at(0) * a.at(0) + a.at(1) * a.at(1))
#let dot(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1)
#let normal(a) = mul((-a.at(1), a.at(0)), 1 / norm(a))
#let mix(a, b, s) = add(mul(a, 1 - s), mul(b, s))
#let cross-marker(p) = {
  draw.line(add(p, (-.55, -.55)), add(p, (.55, .55)), stroke: .55pt)
  draw.line(add(p, (-.55, .55)), add(p, (.55, -.55)), stroke: .55pt)
}
#let open-marker(p) = draw.circle(p, radius: .6, stroke: .5pt, fill: white)

// A nodal cubic supplies one genuine loop and two distinct endpoints.
// Each circle covers the parameter interval between adjacent midpoints.
#let path(t) = (26 * t * (t * t - 1) + 8 * (t * t - 1), 22 * (t * t - 1))
#let tangent(t) = (26 * (3 * t * t - 1) + 16 * t, 44 * t)
#let nodes = (
  -1.3,
  -1.17,
  -1.04,
  -.9,
  -.65,
  -.35,
  0,
  .35,
  .65,
  .9,
  1.02,
  1.12,
  1.22,
  1.33,
  1.45,
)
#let cuts = (
  (nodes.first(),)
    + range(nodes.len() - 1).map(
      j => (nodes.at(j) + nodes.at(j + 1)) / 2,
    )
    + (nodes.last(),)
)
#let derivative-bound(a, b) = {
  let vertex = -16 / 156
  let x = calc.max(calc.abs(tangent(a).at(0)), calc.abs(tangent(b).at(0)), if a
    <= vertex
    and vertex <= b { calc.abs(tangent(vertex).at(0)) } else { 0 })
  let y = 44 * calc.max(calc.abs(a), calc.abs(b))
  calc.sqrt(x * x + y * y)
}
#let disks = (
  nodes
    .enumerate()
    .map(((j, t)) => (
      center: path(t),
      radius: 1.08
        * derivative-bound(cuts.at(j), cuts.at(j + 1))
        * calc.max(t - cuts.at(j), cuts.at(j + 1) - t),
    ))
)
#let transitions = (
  cuts
    .enumerate()
    .map(((j, t)) => {
      let p = path(t)
      if j == 0 or j == cuts.len() - 1 { p } else {
        let left = disks.at(j - 1)
        let right = disks.at(j)
        let margin = calc.min(
          left.radius - norm(sub(p, left.center)),
          right.radius - norm(sub(p, right.center)),
        )
        assert(margin > 0)
        add(p, mul(normal(tangent(t)), .75 * margin))
      }
    })
)

#let curve-cover() = canvas(length: 1mm, {
  import draw: circle, content
  draw.set-style(content: (padding: 0))
  for disk in disks {
    circle(disk.center, radius: disk.radius, stroke: .45pt)
  }
  let a = nodes.first()
  let b = nodes.last()
  draw.bezier(
    path(a),
    path(b),
    add(path(a), mul(tangent(a), (b - a) / 3)),
    sub(path(b), mul(tangent(b), (b - a) / 3)),
    stroke: .9pt,
  )
  for j in range(disks.len()) {
    // All three controls belong to this convex disk; the whole arc does.
    let disk = disks.at(j)
    assert(norm(sub(transitions.at(j), disk.center)) < disk.radius)
    assert(norm(sub(transitions.at(j + 1), disk.center)) < disk.radius)
    draw.bezier(
      transitions.at(j),
      transitions.at(j + 1),
      add(disk.center, mul(normal(tangent(nodes.at(j))), .22 * disk.radius)),
      stroke: (paint: black, thickness: .5pt, dash: "dashed"),
    )
  }
  for p in transitions { cross-marker(p) }
  content(add(path(a), (-3.3, -1)), $z_0$)
  content(add(path(b), (3.5, 1)), $z'$)
  content(add(path(-1.23), (0, -5.5)), $L$)
  content(add(path(a), (1, 4)), $L'$)
})

// Centers and radii define a genuine six-disk cover of the segment.
#let segment-nodes = (0, 12, 23, 33, 43, 60)
#let segment-radii = (10, 12, 7, 9, 6, 18)
#let segment-point(t) = (t, .42 * t)
#let segment-cover() = canvas(length: 1mm, {
  draw.set-style(content: (padding: 0))
  for (j, t) in segment-nodes.enumerate() {
    draw.circle(segment-point(t), radius: segment-radii.at(j), stroke: .5pt)
  }
  let start = segment-point(segment-nodes.first())
  let end = segment-point(segment-nodes.last())
  let near = add(end, (-2.5, 2.6))
  draw.circle(
    end,
    radius: 6,
    stroke: (paint: black, thickness: .45pt, dash: "dashed"),
  )
  draw.line(start, end, stroke: .9pt)
  draw.line(
    start,
    near,
    stroke: (paint: black, thickness: .45pt, dash: "dashed"),
  )
  draw.line(near, end, stroke: .45pt)
  for p in (start, end, near) { open-marker(p) }
  draw.content(add(start, (-3.5, -.8)), $z_0$)
  draw.content(add(end, (3.4, 0)), $z'$)
  draw.content(add(near, (-.8, 5)), $zeta$)
})

// Polar defining data keep every radial section an interval from the origin.
// Repeated angles are radial boundary portions, not gaps or extra branches.
#let radial-knots = (
  (0, 33),
  (30, 35),
  (55, 24),
  (55, 45),
  (80, 43),
  (110, 42),
  (145, 41),
  (175, 37),
  (175, 20),
  (205, 26),
  (245, 28),
  (285, 30),
  (330, 19),
  (330, 35),
  (360, 33),
)
#let polar(angle, radius) = (
  .78 * radius * calc.cos(angle * 1deg),
  .78 * radius * calc.sin(angle * 1deg),
)
#let star-boundary = {
  let points = ()
  for j in range(radial-knots.len() - 1) {
    let (a, r) = radial-knots.at(j)
    let (b, s) = radial-knots.at(j + 1)
    if a == b { points.push(polar(a, r)) } else {
      for k in range(24) {
        let u = k / 24
        let v = u * u * (3 - 2 * u)
        points.push(polar(a + (b - a) * u, r * (1 - v) + s * v))
      }
    }
  }
  points.push(polar(360, radial-knots.last().at(1)))
  points
}
#let straight-star() = canvas(length: 1mm, {
  draw.set-style(content: (padding: 0))
  draw.line(..star-boundary, close: true, stroke: .9pt)
  for (angle, radius) in ((55, 24), (175, 20), (330, 19)) {
    draw.line(
      (0, 0),
      polar(angle, radius),
      stroke: (paint: black, thickness: .45pt, dash: "dashed"),
    )
  }
  draw.circle((0, 0), radius: .6, stroke: none, fill: black)
  draw.content((3.3, 1), $z_0$)
  draw.content((-7, 14), $S_(e_0)$)
})
