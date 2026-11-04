#import "@preview/cetz:0.5.2"
#import "05-03a-boundary-lemmas.typ": filled-end

#let weierstrass-modulus-relief(data) = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  let a = data.normalization.alpha
  let b = data.normalization.beta
  let p(x, y, u) = (
    data.projection.x_scale * x + data.projection.y_x_scale * y,
    data.projection.y_vertical_scale * y + data.projection.height_scale * u,
  )
  for kind in (
    "wall-hatch",
    "cap-hatch",
    "phase",
    "modulus",
    "real-phase",
    "silhouette",
  ) {
    let thickness = if kind == "wall-hatch" or kind == "cap-hatch" {
      0.24pt
    } else if kind == "silhouette" { 0.6pt } else if kind == "modulus" {
      0.4pt
    } else { 0.33pt }
    for group in data.groups.filter(g => g.kind == kind) {
      for path in group.paths {
        if path.len() > 1 {
          line(..path.map(v => (v.at(0), v.at(1))), stroke: thickness)
        }
      }
    }
  }
  line(p(-1.2 * a, 0, 0), p(1.45 * a, 0, 0), stroke: 0.5pt, mark: filled-end)
  for x in (-1.14 * a, -1.04 * a) {
    line(p(x - 0.06 * a, 0, 0), p(x, 0, 0), stroke: 0.5pt, mark: filled-end)
  }
  line(p(0, -0.6 * b, 0), p(0, 0, 0), stroke: 0.5pt)
  for y in (-0.5 * b, -0.32 * b) {
    line(p(0, y - 0.12 * b, 0), p(0, y, 0), stroke: 0.5pt, mark: filled-end)
  }
  for path in data.back_axis {
    line(..path.map(v => (v.at(0), v.at(1))), stroke: 0.5pt, mark: filled-end)
  }
  line(
    p(0, 0, data.cap),
    p(0, 0, data.cap + 0.8),
    stroke: 0.5pt,
    mark: filled-end,
  )
  content((p(-a, 0, 0).at(0), -0.5), $-omega_1$, anchor: "north")
  content((2, -1), $0$, anchor: "north-west")
  content((p(a, 0, 0).at(0), -0.5), $omega_1$, anchor: "north")
  content(
    (p(2 * a, b, 0).at(0) - 1, p(2 * a, b, 0).at(1) - 2),
    $2 omega_1$,
    anchor: "north-east",
  )
  content(
    (p(2 * a, b, 0).at(0) + 1, p(2 * a, b, 0).at(1)),
    $omega_3$,
    anchor: "west",
  )
  content(
    (p(2 * a, 2 * b, 0).at(0) + 1, p(2 * a, 2 * b, 0).at(1)),
    $2 omega_3$,
    anchor: "west",
  )
  content(
    (p(2 * a, 3 * b, 0).at(0) + 1, p(2 * a, 3 * b, 0).at(1)),
    $3 omega_3$,
    anchor: "west",
  )
  content((p(1.45 * a, 0, 0).at(0) + 1, 0), $x$, anchor: "west")
  content(
    (data.back_axis_tip.at(0) + 1, data.back_axis_tip.at(1) + 1),
    $u_2$,
    angle: 59.5deg,
    anchor: "south-west",
  )
  content(
    (
      p(-a, 2 * b, data.normalization.e.at(0)).at(0) - 2,
      p(-a, 2 * b, data.normalization.e.at(0)).at(1) + 2,
    ),
    $e_1$,
    anchor: "south-east",
  )
  content((43.5, 7.4), $e_2$, anchor: "center")
  content(
    (
      p(2 * a, 3 * b, calc.abs(data.normalization.e.at(2))).at(0) + 1,
      p(2 * a, 3 * b, calc.abs(data.normalization.e.at(2))).at(1),
    ),
    $e_3$,
    anchor: "west",
  )

  content(
    (20, 2.4),
    $ -90 degree $,
    angle: 0deg,
    anchor: "center",
    frame: "rect",
    fill: white,
    stroke: none,
    padding: 0.1,
  )
  content(
    (3.0, 53.0),
    $ minus.plus 180 degree $,
    angle: 80deg,
    anchor: "center",
  )
  content(
    (28.0, 37.5),
    $ plus.minus 90 degree $,
    angle: -30deg,
    anchor: "center",
  )
  content(
    (-10.0, 60.0),
    $ plus.minus 180 degree $,
    angle: 0.0deg,
    anchor: "center",
  )
  content((33.5, 6.0), $ minus.plus 0 degree $, angle: 60deg, anchor: "center")
  content(
    (32.97060185185185, 15.029398148148148),
    $ plus.minus 0 degree $,
    angle: 0deg,
    anchor: "center",
  )
  content(
    (39.5, 15.206481481481482),
    $ minus.plus 0 degree $,
    angle: -10deg,
    anchor: "center",
  )
  content((51.5, 34.5), $ -90 degree $, angle: 0deg, anchor: "center")
  content(
    (57.0, 42.0),
    $ plus.minus 180 degree $,
    angle: 80deg,
    anchor: "center",
  )
  content(
    (32.5, 38.5),
    $ minus.plus 180 degree $,
    angle: -30deg,
    anchor: "center",
  )
  content((42.5, 36.0), $ plus.minus 0 degree $, angle: 40deg, anchor: "center")
  content((34.0, 23.9), $ minus.plus 0 degree $, angle: 2deg, anchor: "center")
  content(
    (77.3, 40.0),
    $ minus.plus 180 degree $,
    angle: 0deg,
    anchor: "center",
  )
  content((49.5, 37.5), $ minus.plus 0 degree $, angle: 0deg, anchor: "center")
  content((15.0, 58.0), $ 4 $, angle: 10deg, anchor: "center")
  content((18.0, 48.5), $ 3 $, angle: 10deg, anchor: "center")
  content((19.0, 39.0), $ 2 $, angle: 20deg, anchor: "center")
  content((21.0, 29.5), $ 1","0 $, angle: -60deg, anchor: "center")
  content(
    (28.270601851851854, 25.84699074074074),
    $ 0","6 $,
    angle: 38deg,
    anchor: "center",
  )
  content(
    (34.97060185185185, 19.264814814814816),
    $ 0","2 $,
    angle: -68deg,
    anchor: "center",
  )
  content((38, 8.1), $ 0","1 $, angle: -40deg, anchor: "center")
  content((65.5, 57.5), $ 4 $, angle: 0deg, anchor: "center")
  content((65.0, 48.0), $ 3 $, angle: 10deg, anchor: "center")
  content((64.0, 38.5), $ 2 $, angle: 0deg, anchor: "center")
  content((62.35, 27.5), $ 1","0 $, angle: 70deg, anchor: "center")
  content((61.0, 20.0), $ 0","6 $, angle: -10deg, anchor: "center")
  content((38.5, 38.5), $ 0","1 $, angle: -30deg, anchor: "center")
  let negative-real = p(..data.annotation_anchors.negative_real)
  let negative-imaginary = p(..data.annotation_anchors.negative_imaginary)
  line(
    (-4.6, 60),
    (5.3, 60),
    (negative-real.at(0) - 0.3, negative-real.at(1)),
    stroke: 0.22pt,
  )
  line(
    (negative-imaginary.at(0), 4.1),
    (negative-imaginary.at(0), negative-imaginary.at(1) - 0.3),
    stroke: 0.22pt,
  )
})
