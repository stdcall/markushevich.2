#import "@preview/cetz:0.5.2"
#let model = json("/assets/diagrams/08-05b-painleve-geometry.json")
#let diagram-canvas(body) = text(size: 11pt, cetz.canvas(length: 1mm, body))
#let add(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
#let mul(a, s) = (s * a.at(0), s * a.at(1))
#let polar(r, a) = (r * calc.cos(a), r * calc.sin(a))
#let samples(r, a, b, origin: (0, 0)) = range(181).map(j => {
  add(origin, polar(r, a + (b - a) * j / 180))
})
#let head(a, b, open: false, size: 1.5) = {
  import cetz.draw: *
  let v = (b.at(0) - a.at(0), b.at(1) - a.at(1))
  let norm = calc.sqrt(v.at(0) * v.at(0) + v.at(1) * v.at(1))
  let u = mul(v, 1 / norm)
  let at(back, side) = (
    b.at(0) - back * u.at(0) - side * u.at(1),
    b.at(1) - back * u.at(1) + side * u.at(0),
  )
  if open {
    line(a, b, stroke: 0.45pt)
    line(at(size, 0.48 * size), b, at(size, -0.48 * size), stroke: 0.45pt)
  } else {
    line(a, at(0.65 * size, 0), stroke: 0.45pt)
    line(
      b,
      at(size, 0.42 * size),
      at(0.63 * size, 0),
      at(size, -0.42 * size),
      close: true,
      fill: black,
      stroke: none,
    )
  }
}
#let end-head(point, direction, open: false, size: 1.5) = {
  import cetz.draw: *
  let norm = calc.sqrt(
    direction.at(0) * direction.at(0) + direction.at(1) * direction.at(1),
  )
  let u = mul(direction, 1 / norm)
  let at(back, side) = (
    point.at(0) - back * u.at(0) - side * u.at(1),
    point.at(1) - back * u.at(1) + side * u.at(0),
  )
  if open {
    line(at(size, 0.48 * size), point, at(size, -0.48 * size), stroke: 0.45pt)
  } else {
    line(
      point,
      at(size, 0.42 * size),
      at(0.63 * size, 0),
      at(size, -0.42 * size),
      close: true,
      fill: black,
      stroke: none,
    )
  }
}
#let double-dimension(a, b, size: 1.2, shaft: 0.4pt) = {
  import cetz.draw: *
  line(a, b, stroke: shaft)
  end-head(a, (a.at(0) - b.at(0), a.at(1) - b.at(1)), size: size)
  end-head(b, (b.at(0) - a.at(0), b.at(1) - a.at(1)), size: size)
}
#let star(point) = {
  import cetz.draw: *
  for angle in (0deg, 60deg, 120deg) {
    line(
      add(point, polar(0.72, angle)),
      add(point, polar(-0.72, angle)),
      stroke: 0.5pt,
    )
  }
}
#let ring(point) = {
  import cetz.draw: *
  circle(point, radius: 0.55, fill: white, stroke: 0.45pt)
}

#let painleve-logarithmic-domains() = diagram-canvas({
  import cetz.draw: *
  let f = model.figure73
  let left(p) = add((26, 30), mul(p, 20))
  let right(p) = add((76, 30), mul(p, 22))
  line(..f.source_circle.map(left), stroke: 0.65pt)
  line(left((1 / f.beta, -1.25)), left((1 / f.beta, 1.25)), stroke: 0.5pt)
  head(left((-1.18, 0)), left((1.36, 0)))
  head(left((0, -1.18)), left((0, 1.25)))
  ring(left((1, 0)))
  ring(left((f.rho, 0)))
  content(left((0.02, 1.36)), $(tau)$, anchor: "south")
  content(left((0.55, 0.65)), $D$)
  content(left((-0.08, -0.12)), $0$, anchor: "north-east")
  content(left((0.86, 0.23)), $1$, anchor: "south")
  content(left((1.02, -0.65)), $rho$, anchor: "north")
  line(left((1.04, -0.49)), left((f.rho, -0.045)), stroke: 0.25pt)
  line(left((1 / f.beta, -0.04)), left((1.43, -0.25)), stroke: 0.25pt)
  content(left((1.45, -0.28)), $beta^(-1)$, anchor: "west")
  for sign in (-1, 1) {
    line(
      right((-0.42, sign * f.strip)),
      right((1.46, sign * f.strip)),
      stroke: 0.5pt,
    )
  }
  let d = f.drect
  line(
    right((d.at(0), d.at(1))),
    right((d.at(2), d.at(1))),
    right((d.at(2), d.at(3))),
    right((d.at(0), d.at(3))),
    close: true,
    stroke: 0.55pt,
  )
  line(..f.image.map(right), stroke: 0.7pt)
  head(right((-0.47, 0)), right((1.55, 0)))
  head(right((0, -0.98)), right((0, 1.13)), open: true)
  for point in ((0, 0), (1, 0), (0, f.strip)) { ring(right(point)) }
  content(right((0.04, 1.22)), $(t)$, anchor: "south")
  content(right((0.04, f.strip + 0.09)), $pi / 2 alpha i$, anchor: "south-west")
  content(
    right((0.04, -f.strip - 0.10)),
    $-pi / 2 alpha i$,
    anchor: "north-west",
  )
  content(right((-0.04, -0.12)), $0$, anchor: "north-east")
  content(right((1, -0.12)), $1$, anchor: "north")
  content(right((0.67, 0.18)), $g_alpha$)
  content(right((1.18, 0.68)), $d_alpha$)
})

#let painleve-notch-domain() = diagram-canvas({
  import cetz.draw: *
  let f = model.figure74
  let angle = model.theta * 1rad
  let main(p) = add((48, 96), mul(p, 2.4))
  let detail(p) = add((38, 40), mul(p, 25))
  for segment in f.hatch {
    line(..segment.map(main), stroke: 0.22pt)
  }
  line(..f.outer.map(main), stroke: 0.65pt)
  line(..f.notch.map(main), stroke: 0.65pt)
  line(..f.upper.map(main), stroke: 0.65pt)
  line(..f.lower.map(main), stroke: 0.65pt)
  head(main((-model.H - 0.3, 0)), main((model.H + 1.4, 0)))
  head(main((0, -model.H - 0.2)), main((0, model.H + 1.2)))
  for sign in (-1, 1) {
    line(
      main(polar(model.H, sign * angle)),
      main(polar(model.H + 2.0, sign * angle)),
      stroke: (paint: black, thickness: 0.35pt, dash: "dashed"),
    )
  }
  let angular-radius = model.H + 1.0
  line(..samples(angular-radius, -angle, angle).map(main), stroke: (
    paint: black,
    thickness: 0.35pt,
    dash: "dashed",
  ))
  for sign in (-1, 1) {
    let endpoint = main(polar(angular-radius, sign * angle))
    end-head(endpoint, polar(1, sign * angle + sign * 90deg), size: 1.15)
  }
  let offset = polar(0.38, angle - 90deg)
  double-dimension(main(offset), main(add(model.Wplus, offset)))
  content(main((0.6, model.H + 1.4)), $(w)$, anchor: "south-west")
  // The domain name is outside the hatch, with a headless identifying leader.
  content(main((-8.1, model.H + 1.5)), $G_n$, anchor: "south")
  line(main((-8.1, model.H + 0.9)), main((-6.0, 8.0)), stroke: 0.25pt)
  content(main((13.4, 8.4)), $H_n$)
  line(main((13.0, 8.0)), main(add(polar(12.4, angle), offset)), stroke: 0.25pt)
  content(main((model.H + 5.0, 0.6)), $2theta_n$, anchor: "south")
  // Enlarged detail uses the same Euclidean data and a uniform scale.
  for segment in f.detail_hatch {
    line(..segment.map(detail), stroke: 0.22pt)
  }
  line(..f.detail_notch.map(detail), stroke: 0.65pt)
  let upper-x = 0.85 / calc.tan(angle)
  line(detail(model.Aplus), detail((upper-x, 0.85)), stroke: 0.65pt)
  line(..f.detail_lower.map(detail), stroke: 0.65pt)
  line(detail((-0.2, 0)), detail((2.1, 0)), stroke: 0.4pt)
  line(detail((0, -1.5)), detail((0, 0.85)), stroke: 0.4pt)
  double-dimension(
    detail((1, 0)),
    detail(model.Aplus),
    size: 1.15,
    shaft: (paint: black, thickness: 0.4pt, dash: "dashed"),
  )
  star(detail(model.w0))
  content(detail((-0.40, -0.10)), $0$, anchor: "east")
  line(detail((-0.32, -0.10)), detail((-0.02, -0.02)), stroke: 0.25pt)
  content(detail((1.02, -0.10)), $1$, anchor: "north")
  content(detail((2.28, -1.20)), $w_0$, anchor: "west")
  line(detail((2.22, -1.20)), detail((1.64, -1.20)), stroke: 0.25pt)
  content(detail((1.32, 0.35)), $2pi H_n^(-1)$, anchor: "west")
  line(detail((1.27, 0.35)), detail((0.89, 0.20)), stroke: 0.25pt)
  content((58, 0), [Увеличенный фрагмент], anchor: "north")
})

#let painleve-inverted-domain() = diagram-canvas({
  import cetz.draw: *
  let f = model.figure75
  let angle = model.theta * 1rad
  let main(p) = add((15, 95), mul(p, 43))
  let detail(p) = add((40, 20), mul(p, 200))
  for segment in f.hatch {
    line(..segment.map(main), stroke: 0.22pt)
  }
  for points in (f.left, f.right, f.upper, f.lower) {
    line(..points.map(main), stroke: 0.65pt)
  }
  line(main((-0.145, 0)), main((2.1, 0)), stroke: 0.45pt)
  end-head(main((-0.145, 0)), (-1, 0))
  head(main((0, -0.83)), main((0, 0.94)))
  // The right real-axis end is flat: there is no head there.
  line(
    main((model.S.at(0), model.h)),
    main((model.U.at(0), model.h)),
    main((model.U.at(0), -model.h)),
    main((model.S.at(0), -model.h)),
    close: true,
    stroke: 0.45pt,
  )
  for sign in (-1, 1) {
    line(main((-0.14, sign * model.h)), main((2.0, sign * model.h)), stroke: (
      paint: black,
      thickness: 0.3pt,
      dash: "dashed",
    ))
  }
  line(main((1, -0.06)), main(model.V), stroke: (
    paint: black,
    thickness: 0.3pt,
    dash: "dashed",
  ))
  line(main((model.Q, 0)), main(model.V), stroke: (
    paint: black,
    thickness: 0.3pt,
    dash: "dashed",
  ))
  end-head(main(model.V), (-model.s, model.c), open: true, size: 1.25)
  let big-radius = 0.50
  line(..samples(big-radius, -angle, angle).map(main), stroke: (
    paint: black,
    thickness: 0.35pt,
    dash: "dashed",
  ))
  for sign in (-1, 1) {
    end-head(
      main(polar(big-radius, sign * angle)),
      polar(1, sign * angle + sign * 90deg),
      size: 1.15,
    )
  }
  let small-radius = 0.14
  line(
    ..samples(small-radius, -90deg, -90deg + angle, origin: model.V).map(main),
    stroke: 0.35pt,
  )
  end-head(main(add(model.V, polar(small-radius, -90deg))), (-1, 0), size: 0.9)
  end-head(
    main(add(model.V, polar(small-radius, -90deg + angle))),
    polar(1, angle),
    size: 0.9,
  )
  ring(main((1, 0)))
  ring(main((model.Q, 0)))
  star(main(model.t0))
  content(main((0.05, 1.0)), $(t)$, anchor: "south")
  content(main((0.35, 0.91)), $B_n$, anchor: "south")
  line(main((0.35, 0.85)), main((0.25, 0.70)), stroke: 0.25pt)
  content(main((0.75, 0.91)), $t_0$, anchor: "south")
  line(main((0.72, 0.85)), main((0.42, 0.33)), stroke: 0.25pt)
  content(main((1.15, 0.91)), $V$, anchor: "south")
  line(main((1.13, 0.85)), main((1.01, model.V.at(1) + 0.02)), stroke: 0.25pt)
  content(main((2.18, 0.20)), $U$, anchor: "west")
  line(main((2.12, 0.18)), main(model.U), stroke: 0.25pt)
  content(main((1.39, 0.12)), $Q$)
  content(main((1.0, -0.13)), $1$, anchor: "north")
  content(main((1.06, 0.31)), $theta_n$)
  content(main((0.32, -0.10)), $2theta_n$)
  // Enlarged left detail shows the true small circle and the thin rectangle.
  for segment in f.detail_hatch {
    line(..segment.map(detail), stroke: 0.22pt)
  }
  line(..f.left.map(detail), stroke: 0.65pt)
  line(..f.detail_upper.map(detail), stroke: 0.65pt)
  line(..f.detail_lower.map(detail), stroke: 0.65pt)
  line(
    detail((model.S.at(0), model.h)),
    detail((0.22, model.h)),
    stroke: 0.45pt,
  )
  line(
    detail((model.S.at(0), -model.h)),
    detail((0.22, -model.h)),
    stroke: 0.45pt,
  )
  line(detail((model.S.at(0), -model.h)), detail(model.S), stroke: 0.45pt)
  line(detail((-0.12, 0)), detail((0.22, 0)), stroke: 0.4pt)
  line(detail((0, -0.11)), detail((0, 0.11)), stroke: 0.4pt)
  for sign in (-1, 1) {
    line(
      detail((-0.12, sign * model.h)),
      detail((0.22, sign * model.h)),
      stroke: (paint: black, thickness: 0.3pt, dash: "dashed"),
    )
  }
  ring(detail((0, 0)))
  content(detail((-0.02, -0.018)), $0$, anchor: "north-east")
  content(detail((0.13, 0.018)), $d_n$)
  content(detail((-0.10, 0.13)), $S$, anchor: "south")
  line(detail((-0.095, 0.105)), detail(model.S), stroke: 0.25pt)
  content(detail((0.12, 0.13)), $cal(T)$, anchor: "south")
  line(detail((0.105, 0.105)), detail(model.T), stroke: 0.25pt)
  content((48, -12), [Увеличенный фрагмент у нуля], anchor: "north")
})
