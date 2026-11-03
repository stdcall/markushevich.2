#import "@preview/cetz:0.5.2"

#let style() = cetz.draw.set-style(
  stroke: 0.5pt,
  content: (
    padding: 0.7,
    wrap: text.with(top-edge: "bounds", bottom-edge: "bounds"),
  ),
)

#let bridge-domains() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  style()
  let left-width = 20
  let right-width = 18
  let left-height = 32
  let right-height = 20
  let gap = 26
  let height = 6.5
  let right = left-width + gap
  line(
    (0, 0),
    (0, left-height),
    (left-width, left-height),
    (left-width, height),
    (right, height),
    (right, right-height),
    (right + right-width, right-height),
    (right + right-width, 0),
    close: true,
  )
  for x in (left-width, right) {
    line((x, 0), (x, height), stroke: (dash: "dashed"))
  }
  let dimension-height = height + 2.5
  let center = left-width + gap / 2
  line((left-width, dimension-height), (center - 1.5, dimension-height))
  line((center + 1.5, dimension-height), (right, dimension-height))
  for (x, direction) in ((left-width + 1.2, 1), (right - 1.2, -1)) {
    line(
      (x + direction * 1.2, dimension-height + 0.45),
      (x, dimension-height),
      (x + direction * 1.2, dimension-height - 0.45),
      (x + direction * 0.8, dimension-height),
      close: true,
      fill: black,
      stroke: none,
    )
  }
  content((center, dimension-height), $l$)
  let dimension-x = left-width + gap * 0.14
  line((dimension-x, 0), (dimension-x, height / 2 - 1.2))
  line((dimension-x, height / 2 + 1.2), (dimension-x, height))
  for (y, direction) in ((0.4, 1), (height - 0.4, -1)) {
    line(
      (dimension-x - 0.4, y + direction * 1),
      (dimension-x, y),
      (dimension-x + 0.4, y + direction * 1),
      (dimension-x, y + direction * 0.65),
      close: true,
      fill: black,
      stroke: none,
    )
  }
  content((dimension-x, height / 2), $h_n$)
  content((left-width / 2, left-height * 0.57), $D'=G_(z'_0)$)
  content((right + right-width / 2, right-height * 0.6), $D''=G_(z''_0)$)
  content((center, height / 2), $delta_n$)
  content((center + 6, 0), $G_n$, anchor: "north")
  let left-point = (left-width * 0.16, left-height * 0.12)
  let right-point = (right + right-width * 0.79, right-height * 0.19)
  content(left-point, $ast$, padding: 0)
  content(left-point, $z'_0$, anchor: "west")
  content(right-point, $ast$, padding: 0)
  content(right-point, $z''_0$, anchor: "east")
})

#let alternating-domains() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  style()
  let width = 27
  let height = 27
  let overlap = 5
  let second = width - overlap
  let right = second + width
  // The intersection is clipped algebraically to its rectangle.
  for offset in range(-height, overlap, step: 1) {
    let start-y = calc.max(0, -offset)
    let end-y = calc.min(height, overlap - offset)
    if start-y < end-y {
      line(
        (second + offset + start-y, start-y),
        (second + offset + end-y, end-y),
        stroke: 0.2pt,
      )
    }
  }
  line((0, 0), (right, 0), (right, height), (0, height), close: true)
  for x in (second, width) { line((x, 0), (x, height)) }
  content((second / 2, height * 0.67), $D'=G_(2m-1)$)
  content(((width + right) / 2, height * 0.67), $D''=G_(2m)$)
  content(((second + width) / 2, height * 0.61), $delta$)
  let base = ((second + width) / 2, height * 0.43)
  circle(base, radius: 0.38, fill: white)
  content(base, $z_0$, anchor: "north")
})

#let exhaustion-domains() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  style()
  // Homothetic star-shaped domains: every closure lies in the next domain.
  let radial(a) = 1 + 0.12 * calc.sin(3 * a) + 0.10 * calc.cos(2 * a)
  let boundary(a, scale) = {
    let r = radial(a) * scale
    let x = 30 * r * calc.cos(a)
    let y = 15 * r * calc.sin(a)
    (x + 0.27 * y, y + 0.12 * x)
  }
  let levels = (0.28, 0.53, 0.95, 1.3)
  assert(levels.windows(2).all(pair => pair.first() < pair.last()))
  for scale in levels {
    line(..range(361).map(i => boundary(i * 1deg, scale)), close: true)
  }
  let base = (-5, 0)
  content(base, $ast$, padding: 0)
  content(base, $z_0$, anchor: "west")
  content(boundary(30deg, 0.10), $G_1$)
  content(boundary(35deg, 0.405), $G_n$)
  content(boundary(270deg, 0.74), $G_(n+1)$)
  content(boundary(0deg, 1.125), $G_(z_0)$)
})
