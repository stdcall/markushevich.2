#import "@preview/cetz:0.5.2"

#let arithmetic-geometric-mean(first, second) = {
  let a = first
  let b = second
  for _ in range(16) {
    let next = (a + b) / 2
    b = calc.sqrt(a * b)
    a = next
  }
  a
}

#let theta-values(angle, nome, terms: 16) = {
  let values = (0.0, 0.0, 1.0, 1.0)
  for n in range(terms) {
    let coefficient = 2 * calc.pow(nome, calc.pow(n + 0.5, 2))
    let argument = (2 * n + 1) * angle
    values.at(0) += calc.pow(-1, n) * coefficient * calc.sin(argument)
    values.at(1) += coefficient * calc.cos(argument)
  }
  for n in range(1, terms + 1) {
    let coefficient = 2 * calc.pow(nome, n * n)
    values.at(2) += coefficient * calc.cos(2 * n * angle)
    values.at(3) += calc.pow(-1, n) * coefficient * calc.cos(2 * n * angle)
  }
  values
}

// One real elliptic modulus for all three theta quotients.
#let jacobi-real-graphs() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  let modulus = 0.8
  let complementary = calc.sqrt(1 - modulus * modulus)
  let complete = calc.pi / (2 * arithmetic-geometric-mean(1, complementary))
  let complete-prime = calc.pi / (2 * arithmetic-geometric-mean(1, modulus))
  let nome = calc.exp(-calc.pi * complete-prime / complete)
  let constants = theta-values(0deg, nome)
  let functions(x) = {
    // The book's theta argument is v=x/(2K); its series contain pi*v.
    let values = theta-values(180deg * x / (2 * complete), nome)
    (
      constants.at(2) / constants.at(1) * values.at(0) / values.at(3),
      constants.at(3) / constants.at(1) * values.at(1) / values.at(3),
      constants.at(3) / constants.at(2) * values.at(2) / values.at(3),
    )
  }
  let quarter-width = 21
  let unit-height = 11
  let position(x, y) = (quarter-width * x / complete, unit-height * y)
  let axis-head(a, b) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let norm = calc.sqrt(dx * dx + dy * dy)
    let direction = (dx / norm, dy / norm)
    let at(distance, side) = (
      b.at(0) - distance * direction.at(0) - side * direction.at(1),
      b.at(1) - distance * direction.at(1) + side * direction.at(0),
    )
    line(a, at(1.05, 0), stroke: 0.5pt)
    line(
      b,
      at(1.9, 0.65),
      at(1.25, 0),
      at(1.9, -0.65),
      close: true,
      fill: black,
      stroke: none,
    )
  }
  line(position(0, 1), position(4.12 * complete, 1), stroke: 0.3pt)
  line(position(0, -1), position(4.12 * complete, -1), stroke: 0.3pt)
  axis-head(position(-0.18 * complete, 0), position(4.40 * complete, 0))
  axis-head(position(0, -1.42), position(0, 1.65))
  // Sampling includes every real quarter period, including all extrema.
  let samples = range(641).map(j => {
    let x = 4 * complete * j / 640
    (x, functions(x))
  })
  for family in range(3) {
    line(
      ..samples.map(p => position(p.at(0), p.at(1).at(family))),
      stroke: 0.75pt,
    )
  }
  content((-0.8, -0.7), $0$, anchor: "north-east")
  content((4.40 * quarter-width, -0.7), $x$, anchor: "north")
  for (j, label, offset) in (
    (1, $K$, -1.6),
    (2, $2K$, -1.6),
    (3, $3K$, 1.6),
    (4, $4K$, 1.6),
  ) {
    content((j * quarter-width + offset, -1.6), label, anchor: "north")
  }
  content(position(1.48 * complete, 0.20), $op("sn") x$)
  content(position(1.10 * complete, -0.60), $op("cn") x$)
  content(position(2.25 * complete, 0.55), $op("dn") x$)
})
