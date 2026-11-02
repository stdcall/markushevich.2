#import "@preview/cetz:0.5.2"

#let plus(a, b) = a.zip(b).map(((x, y)) => x + y)
#let minus(a, b) = a.zip(b).map(((x, y)) => x - y)
#let times(a, k) = a.map(x => x * k)
#let norm(p) = calc.sqrt(p.map(x => x * x).sum())
#let polar(r, a) = (r * calc.cos(a), r * calc.sin(a))
#let sample(f, a, b, n: 240) = range(n + 1).map(i => f(a + (b - a) * i / n))
#let centroid(polygon) = {
  let area = 0
  let result = (0, 0)
  for i in range(polygon.len()) {
    let a = polygon.at(i)
    let b = polygon.at(calc.rem(i + 1, polygon.len()))
    let cross = a.at(0) * b.at(1) - a.at(1) * b.at(0)
    area += cross
    result = plus(result, times(plus(a, b), cross))
  }
  times(result, 1 / (3 * area))
}
#let picture-style() = cetz.draw.set-style(
  stroke: 0.5pt,
  content: (
    padding: 1,
    wrap: text.with(top-edge: "bounds", bottom-edge: "bounds"),
  ),
  mark: (fill: black, scale: 0.65, transform-shape: false),
)

#let hatch(polygon) = {
  import cetz.draw: line
  let projected(p) = p.at(0) - p.at(1)
  let low = calc.floor(calc.min(..polygon.map(projected)))
  let high = calc.ceil(calc.max(..polygon.map(projected)))
  for intercept in range(low, high + 1) {
    let hits = ()
    for i in range(polygon.len()) {
      let a = polygon.at(i)
      let b = polygon.at(calc.rem(i + 1, polygon.len()))
      let ua = projected(a)
      let ub = projected(b)
      if (
        (ua <= intercept and intercept < ub)
          or (ub <= intercept and intercept < ua)
      ) {
        hits.push(plus(a, times(minus(b, a), (intercept - ua) / (ub - ua))))
      }
    }
    hits = hits.sorted(key: p => p.at(0) + p.at(1))
    assert(calc.rem(hits.len(), 2) == 0)
    for i in range(0, hits.len(), step: 2) {
      line(hits.at(i), hits.at(i + 1), stroke: 0.2pt)
    }
  }
}

#let excised-boundary() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  picture-style()
  let contacts = (63deg, 158deg, 257deg)
  let radius(a) = {
    let degrees = a / 1deg
    let ellipse = (
      1
        / calc.sqrt(
          calc.pow(calc.cos(a) / 34, 2) + calc.pow(calc.sin(a) / 19, 2),
        )
    )
    (
      ellipse
        + 15 * calc.exp(-calc.pow((degrees - 180) / 13, 2))
        - 8 * calc.exp(-calc.pow((degrees - 217) / 17, 2))
    )
  }
  let boundary(a) = {
    let u = (a / 1deg - 205) / 20
    let fold = if calc.abs(u) < 1 { calc.exp(1 - 1 / (1 - u * u)) } else { 0 }
    let angle = a - 45deg * fold
    polar(radius(a), angle)
  }
  let parameters = (sample(a => a, 0deg, 360deg, n: 600) + contacts).sorted()
  let gamma-polygon = parameters.map(boundary)
  let inside(p) = {
    let count = 0
    for i in range(gamma-polygon.len() - 1) {
      let a = gamma-polygon.at(i)
      let b = gamma-polygon.at(i + 1)
      if ((a.at(1) > p.at(1)) != (b.at(1) > p.at(1))) {
        let x = (
          a.at(0)
            + (b.at(0) - a.at(0)) * (p.at(1) - a.at(1)) / (b.at(1) - a.at(1))
        )
        if p.at(0) < x { count += 1 }
      }
    }
    calc.rem(count, 2) == 1
  }
  let cap-radius = 8.1
  let centers = contacts.map(boundary)
  let contact-angles = centers.map(p => {
    let a = calc.atan2(p.at(0), p.at(1))
    if a < 0deg { a += 360deg }
    a
  })
  let outer(a) = {
    let s = contact-angles.map(t => calc.sin((a - t) / 2))
    let lobe = 1 + 5 * calc.exp(-calc.pow((a / 1deg - 158) / 18, 2))
    let gap = 65 * calc.abs(s.at(0) * s.at(1)) * calc.pow(s.at(2), 2) * lobe
    polar(radius(a) + gap, a)
  }
  assert(gamma-polygon.all(p => {
    let a = calc.atan2(p.at(0), p.at(1))
    if a < 0deg { a += 360deg }
    norm(p) <= norm(outer(a)) + 0.00001
  }))
  assert(contact-angles
    .enumerate()
    .all(((i, a)) => norm(minus(outer(a), centers.at(i))) < 0.0001))
  assert(
    range(3).all(i => range(i + 1, 3).all(j => (
      norm(minus(centers.at(i), centers.at(j))) > 2 * cap-radius
    ))),
  )
  let caps = ()
  for (index, angle) in contacts.enumerate() {
    let center = centers.at(index)
    let distance(a) = norm(minus(boundary(a), center)) - cap-radius
    let grid = sample(a => a, angle - 65deg, angle + 65deg, n: 520)
    let roots = ()
    for i in range(grid.len() - 1) {
      let low = grid.at(i)
      let high = grid.at(i + 1)
      if distance(low) * distance(high) < 0 {
        for _ in range(35) {
          let mid = (low + high) / 2
          if distance(low) * distance(mid) <= 0 { high = mid } else {
            low = mid
          }
        }
        roots.push((low + high) / 2)
      }
    }
    assert(roots.len() >= 2)
    let a = roots.first()
    let b = roots.last()
    let start = minus(boundary(b), center)
    let end = minus(boundary(a), center)
    let start-angle = calc.atan2(start.at(0), start.at(1))
    let end-angle = calc.atan2(end.at(0), end.at(1))
    let delta = end-angle - start-angle
    if delta < 0deg { delta += 360deg }
    let circle-point(t) = plus(center, polar(cap-radius, t))
    if not inside(circle-point(start-angle + delta / 2)) { delta -= 360deg }
    assert(
      range(1, 100).all(i => inside(circle-point(
        start-angle + delta * i / 100,
      ))),
      message: repr((index, roots, start-angle, delta)),
    )
    let cut = sample(t => circle-point(start-angle + delta * t), 0, 1, n: 120)
    let original = sample(boundary, a, b, n: 180)
    let polygon = original + cut
    hatch(polygon)
    caps.push((
      center: center,
      original: original,
      cut: cut,
      centroid: centroid(polygon),
      middle: circle-point(start-angle + delta / 2),
      a: a,
      b: b,
    ))
  }
  let outer-angles = (
    sample(a => a, 0deg, 360deg, n: 600) + contact-angles
  ).sorted()
  line(..outer-angles.map(outer), close: true)
  line(..gamma-polygon, close: true, stroke: 0.7pt)
  for (index, cap) in caps.enumerate() {
    circle(cap.center, radius: cap-radius)
    line(..cap.cut, stroke: 0.85pt)
    let label = ([$g_(1,rho)$], [$g_(k,rho)$], [$g_(m,rho)$]).at(index)
    let sigma-label = (
      [$sigma_(1,rho)$],
      [$sigma_(k,rho)$],
      [$sigma_(m,rho)$],
    ).at(index)
    let gamma-label = (
      [$gamma_(1,rho)$],
      [$gamma_(k,rho)$],
      [$gamma_(m,rho)$],
    ).at(index)
    let zeta-label = ([$zeta_1$], [$zeta_k$], [$zeta_m$]).at(index)
    let inward = times(minus(cap.middle, cap.center), 0.5)
    content(
      if index == 1 { cap.centroid } else { plus(cap.center, inward) },
      label,
    )
    content(
      cap.middle,
      sigma-label,
      anchor: ("north-west", "west", "south").at(index),
    )
    if index == 1 {
      let farthest = cap
        .original
        .sorted(key: p => norm(minus(p, cap.center)))
        .last()
      content(farthest, gamma-label, anchor: "north")
    } else {
      let target = boundary(if index == 0 {
        cap.a + (cap.b - cap.a) * 0.2
      } else { cap.a + (cap.b - cap.a) * 0.35 })
      let label-point = plus(target, if index == 0 { (5, 4) } else { (-11, 4) })
      content(label-point, gamma-label, anchor: "south")
      line(label-point, target, mark: (end: ">"))
    }
    circle(cap.center, radius: 0.38, fill: white)
    content(
      cap.center,
      zeta-label,
      anchor: ("south", "south", "north").at(index),
    )
  }
  let z0 = (0, -1)
  assert(inside(z0) and centers.all(p => norm(minus(p, z0)) > cap-radius))
  circle(z0, radius: 0.38, fill: white)
  content(z0, $z_0$, anchor: "west")
  content((10, -3), $g_rho$)
  content(boundary(326deg), $gamma$, anchor: "north")
  content(times(plus(boundary(8deg), outer(8deg)), 0.5), $G$)
})

#let infinite-boundary-image() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  picture-style()
  let radius = 16
  let endpoint = 20
  let w = (-4, 11)
  let a = (endpoint, 0)
  let b = (-endpoint - 7, 0)
  let curve(t) = {
    let angle = 180deg * t - 60deg * calc.sin(360deg * t)
    let r = endpoint + 7 * t + 8 * calc.pow(calc.sin(360deg * t), 2)
    polar(r, angle)
  }
  assert(norm(w) < radius and radius < endpoint)
  assert(range(1001).all(i => norm(curve(i / 1000)) >= endpoint - 0.00001))
  circle((0, 0), radius: radius)
  line((-37, 0), (37, 0))
  line((-37, 0), b, stroke: 1pt)
  line(a, (37, 0), stroke: 1pt)
  line((-37, 0), (-34, 0), stroke: 1pt, mark: (end: ">"))
  line((34, 0), (37, 0), stroke: 1pt, mark: (end: ">"))
  line(..sample(curve, 0, 1, n: 400), stroke: 0.7pt)
  line(b, w, a, stroke: (dash: "dashed"))
  cetz.angle.angle(
    w,
    b,
    a,
    label: $theta.alt'_rho pi$,
    radius: 5,
    label-radius: 7.5,
    mark: (end: ">"),
  )
  for p in (w, (0, 0)) { circle(p, radius: 0.38, fill: white) }
  content(w, $w'$, anchor: "south-west")
  content((0, 0), $0$, anchor: "north")
  content(a, $a_rho$, anchor: "north-east")
  content(b, $b_rho$, anchor: "north-west")
  content((-33, 0), $Gamma_(0,rho)$, anchor: "north")
  content((29, 0), $Gamma_(0,rho)$, anchor: "north")
  content(curve(0.39), $Sigma_(0,rho)$, anchor: "south")
  content(polar(radius * 1.32, 150deg), $U_0$, anchor: "east")
})
