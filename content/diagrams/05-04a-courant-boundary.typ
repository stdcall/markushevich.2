#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": (
  diagram-style, filled-end, filled-heads, interval-roots, polar-point,
  sum-point, times-point, turn-point,
)

#let complex-product(a, b) = (
  a.at(0) * b.at(0) - a.at(1) * b.at(1),
  a.at(0) * b.at(1) + a.at(1) * b.at(0),
)
#let complex-power(z, n) = {
  let result = (1, 0)
  for j in range(n) { result = complex-product(result, z) }
  result
}
#let norm(p) = calc.sqrt(p.at(0) * p.at(0) + p.at(1) * p.at(1))
#let difference(a, b) = sum-point(a, times-point(b, -1))

#let courant-boundary-equicontinuity() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  diagram-style()
  // Re F'(v)>0 in the disk follows from |F'(v)-1|<=0.475<1.
  // The two displayed domains and every mapped arc use this same F.
  let domain-map(v) = sum-point(
    sum-point(v, times-point(complex-power(v, 2), -0.20)),
    times-point(complex-power(v, 5), 0.015),
  )
  assert(2 * 0.20 + 5 * 0.015 < 1)
  let inner-radius = 0.94
  let end-radius = 0.92
  let end-angle = 28deg
  let center-point = domain-map((inner-radius, 0))
  let end-left = polar-point(end-radius, end-angle)
  let end-right = polar-point(end-radius, -end-angle)
  let mapped-left = domain-map(end-left)
  let mapped-right = domain-map(end-right)
  let inner-distance = 0.34
  let middle-distance = 0.45
  let outer-distance = 0.58
  let small-radius = 0.18
  let sigma-radius = 0.15
  assert(end-radius < inner-radius and inner-radius < 1)
  assert(norm(difference(mapped-left, center-point)) < inner-distance)
  assert(norm(difference(mapped-right, center-point)) < inner-distance)
  assert(inner-distance < middle-distance and middle-distance < outer-distance)
  assert(outer-distance + small-radius < norm(center-point))
  assert(
    range(361).all(j => {
      norm(domain-map(polar-point(sigma-radius, j * 1deg))) < small-radius
    }),
  )
  let scale-size = 35
  let top-view(p) = times-point(turn-point(p, 90deg), scale-size)
  let lower-center = (0, -74)
  let lower-radius = 14
  let lower-view(p) = sum-point(
    lower-center,
    times-point(turn-point(p, 40deg), lower-radius),
  )
  let radial-left(t) = domain-map(polar-point(t, end-angle))
  let radial-right(t) = domain-map(polar-point(t, -end-angle))
  let roots-for-radius(path, distance, from: 0, to: end-radius) = {
    interval-roots(t => {
      norm(difference(path(from + t * (to - from)), center-point)) - distance
    }).map(t => from + t * (to - from))
  }
  let small-start(path) = (
    sigma-radius
      + (end-radius - sigma-radius)
        * interval-roots(t => {
          (
            norm(path(sigma-radius + t * (end-radius - sigma-radius)))
              - small-radius
          )
        }).first()
  )
  let start-left = small-start(radial-left)
  let start-right = small-start(radial-right)
  let middle-left = radial-left(
    roots-for-radius(radial-left, middle-distance).first(),
  )
  let middle-right = radial-right(
    roots-for-radius(radial-right, middle-distance).first(),
  )
  let angle-left = calc.atan2(
    middle-left.at(0) - center-point.at(0),
    middle-left.at(1) - center-point.at(1),
  )
  let angle-right = calc.atan2(
    middle-right.at(0) - center-point.at(0),
    middle-right.at(1) - center-point.at(1),
  )
  let arc-angle-a = if angle-left < 0deg { angle-left + 360deg } else {
    angle-left
  }
  let arc-angle-b = if angle-right < 0deg { angle-right + 360deg } else {
    angle-right
  }
  let chosen-arc(t) = sum-point(center-point, polar-point(
    middle-distance,
    arc-angle-a + t * (arc-angle-b - arc-angle-a),
  ))
  assert(norm(difference(chosen-arc(0), middle-left)) < 0.000001)
  assert(norm(difference(chosen-arc(1), middle-right)) < 0.000001)

  let fine-dash = (dash: "dashed", thickness: 0.4pt)
  for radius-size in (1, inner-radius) {
    line(
      ..range(501).map(j => {
        top-view(domain-map(polar-point(radius-size, j * 360deg / 500)))
      }),
      close: true,
    )
  }
  for radius-size in (inner-distance, middle-distance, outer-distance) {
    line(
      ..range(251).map(j => {
        top-view(sum-point(center-point, polar-point(
          radius-size,
          80deg + j * 200deg / 250,
        )))
      }),
      stroke: fine-dash,
    )
  }
  circle(top-view((0, 0)), radius: small-radius * scale-size, stroke: fine-dash)
  for (path, start) in (
    (radial-left, start-left),
    (radial-right, start-right),
  ) {
    line(
      ..range(251).map(j => {
        top-view(path(start + j * (end-radius - start) / 250))
      }),
      stroke: 0.85pt,
    )
    line(top-view((0, 0)), top-view(path(start)), stroke: 0.55pt)
  }
  // F of the chord is exactly f^{-1} of the chord for G=F(0.94 D).
  let joining-arc(t) = domain-map(sum-point(
    times-point(end-left, 1 - t),
    times-point(end-right, t),
  ))
  assert(
    range(101).all(j => {
      norm(difference(joining-arc(j / 100), center-point)) < inner-distance
    }),
  )
  line(..range(151).map(j => top-view(joining-arc(j / 150))), stroke: 0.85pt)
  let small-angle-left = calc.atan2(
    radial-left(start-left).at(0),
    radial-left(start-left).at(1),
  )
  let small-angle-right = calc.atan2(
    radial-right(start-right).at(0),
    radial-right(start-right).at(1),
  )
  line(
    ..range(81).map(j => top-view(polar-point(
      small-radius,
      small-angle-left + j * (small-angle-right - small-angle-left) / 80,
    ))),
    stroke: 0.85pt,
  )
  line(
    ..range(151).map(j => top-view(chosen-arc(j / 150))),
    stroke: 0.85pt,
    mark: filled-heads,
  )

  // Three dimensional radii and exactly the native five filled heads.
  for (radius-size, angle-size, label) in (
    (middle-distance, 80deg, $rho$),
    (outer-distance, -130deg, $R$),
    (inner-distance, -50deg, $rho_k$),
  ) {
    let tip = sum-point(center-point, polar-point(radius-size, angle-size))
    line(
      top-view(center-point),
      top-view(tip),
      stroke: fine-dash,
      mark: filled-end,
    )
    content(
      top-view(sum-point(center-point, polar-point(
        radius-size
          * if label == $rho_k$ { 0.75 } else if label == $R$ {
            0.90
          } else { 0.67 },
        angle-size,
      ))),
      label,
      anchor: if label == $R$ { "south-west" } else if label == $rho_k$ {
        "south-east"
      } else { "south" },
      padding: if label == $rho_k$ { 1.2 } else { 0.8 },
    )
  }
  content(top-view(center-point), $zeta$, anchor: "south-east", padding: 3)
  content(top-view(mapped-left), $z'_k$, anchor: "north-west", padding: 2)
  content(top-view(mapped-right), $z''_k$, anchor: "south-west", padding: 3)
  content(
    top-view(joining-arc(0.5)),
    $tilde(lambda)_k$,
    anchor: "south",
    padding: 5,
  )
  content(top-view(radial-left(0.43)), $tilde(gamma)'_k$, anchor: "east")
  content(top-view(radial-right(0.43)), $tilde(gamma)''_k$, anchor: "west")
  content(
    top-view(chosen-arc(0.5)),
    $Lambda_(k,rho)$,
    anchor: "south",
    padding: 5,
  )
  content(top-view((0.60, -0.12)), $tilde(D)_k$)
  content(top-view((0, 0)), $z_0$, anchor: "north")
  content(top-view(polar-point(small-radius, -70deg)), $s$, anchor: "north")
  content(
    top-view(polar-point(small-radius, 0deg)),
    $tilde(s)_k$,
    anchor: "north",
  )
  content(top-view(domain-map((-0.6, 0))), $G$)
  content(
    top-view(domain-map(polar-point(0.975, 148deg))),
    $G_(n_k)$,
    anchor: "east",
  )
  content(top-view(sum-point(center-point, (-0.30, 0.65))), $lr((z))$)

  circle(lower-center, radius: lower-radius)
  circle(lower-center, radius: lower-radius * sigma-radius, stroke: fine-dash)
  for (angle-size, label, end-label, delta-label) in (
    (end-angle, $w'$, $w'_k$, $delta'_k$),
    (-end-angle, $w''$, $w''_k$, $delta''_k$),
  ) {
    line(
      lower-center,
      lower-view(polar-point(sigma-radius, angle-size)),
      stroke: fine-dash,
    )
    line(lower-view(polar-point(sigma-radius, angle-size)), lower-view(
      polar-point(end-radius, angle-size),
    ))
    let boundary-point = lower-view(polar-point(1, angle-size))
    circle(boundary-point, radius: 0.35, fill: white)
    content(boundary-point, label, anchor: "south-west")
    content(
      lower-view(polar-point(end-radius, angle-size)),
      end-label,
      anchor: if angle-size > 0deg { "east" } else { "north-east" },
    )
    content(
      lower-view(polar-point(
        if angle-size > 0deg { 0.5 } else { 0.65 },
        angle-size,
      )),
      delta-label,
      anchor: if angle-size > 0deg { "east" } else { "south" },
    )
  }
  content(lower-center, $O$, anchor: "east", padding: 3)
  content(
    lower-view(polar-point(sigma-radius, -80deg)),
    $sigma$,
    anchor: "north-west",
  )
  content(sum-point(lower-center, (-lower-radius, lower-radius + 1)), $lr((w))$)
})
