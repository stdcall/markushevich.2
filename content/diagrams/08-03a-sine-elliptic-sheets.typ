#import "@preview/cetz:0.5.2"

// Analytic clipping of parallel fibres to a rectangle. No white frame
// or label-shaped erasure is used anywhere in these two diagrams.
#let hatch-rectangle(x0, x1, y0, y1, spacing: 1.6, holes: ()) = {
  for n in range(
    calc.floor((y0 - x1) / spacing),
    calc.ceil((y1 - x0) / spacing) + 1,
  ) {
    let intercept = n * spacing
    let left = calc.max(x0, y0 - intercept)
    let right = calc.min(x1, y1 - intercept)
    if left < right {
      let intervals = ((left, right),)
      for hole in holes {
        let low = calc.max(hole.at(0), hole.at(1) - intercept)
        let high = calc.min(hole.at(2), hole.at(3) - intercept)
        if low < high {
          let refined = ()
          for interval in intervals {
            if interval.at(1) <= low or interval.at(0) >= high {
              refined.push(interval)
            } else {
              if interval.at(0) < low { refined.push((interval.at(0), low)) }
              if interval.at(1) > high { refined.push((high, interval.at(1))) }
            }
          }
          intervals = refined
        }
      }
      for interval in intervals {
        cetz.draw.line(
          (interval.at(0), interval.at(0) + intercept),
          (interval.at(1), interval.at(1) + intercept),
          stroke: 0.25pt,
        )
      }
    }
  }
}
#let add(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))

#let sine-strips() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  set-style(stroke: 0.6pt, mark: (fill: black, scale: 0.68, stroke: 0.4pt))
  let strip-width = 10
  let height-size = 22
  for j in range(-1, 3) {
    let left = (j - 1.5) * strip-width
    let right = left + strip-width
    if calc.rem(j, 2) != 0 {
      hatch-rectangle(left, right, 0, height-size)
    } else { hatch-rectangle(left, right, -height-size, 0) }
    line((left, -height-size), (left, height-size))
    content(
      ((j - 1) * strip-width, height-size + 4),
      $Delta'_(#j)$,
      anchor: "south",
    )
    content(
      ((j - 1) * strip-width, -height-size - 2),
      $Delta''_(#j)$,
      anchor: "north",
    )
  }
  line((15, -height-size), (15, height-size))
  line((-28, 0), (24, 0), mark: (end: "stealth"))
  line((0, -height-size - 1), (0, height-size + 2), mark: (end: "stealth"))
  // These circles surround the actual critical points w=±π/2.
  for sign-value in (-1, 1) {
    circle((sign-value * strip-width / 2, 0), radius: 3.7)
  }
  content((24, -1), $u$, anchor: "north")
  content((-1, height-size + 10), $v$, anchor: "south-east")
  content((-1, -4.5), $0$, anchor: "north-east")
  content((22, height-size + 3), $(w)$, anchor: "south")
  content((-4, -height-size - 9), [а)], anchor: "north")
})

// The three visible upper/lower pairs are the images of Δ′j,Δ″j.
// This finite display is cut from the infinite sine gluing. The central
// bank pairs have equal j; exterior banks exchange neighboring j.
#let sine-bank-model = (
  central: (
    ("prime", 1, "double", 1),
    ("double", 0, "prime", 0),
    ("double", 2, "prime", 2),
  ),
  negative: (("prime", 1, "prime", 0), ("double", 0, "double", 1)),
  positive: (("prime", 1, "prime", 2), ("double", 2, "double", 1)),
)

#let sine-lift-path(critical-sign, first, last) = range(121).map(n => {
  let angle-value = first + (last - first) * n / 120
  // Same source-circle radius as 68a: 3.7 display mm / (10 mm per π).
  let circle-radius = 3.7 * calc.pi / 10
  let source-real = (
    critical-sign * 90deg + circle-radius * calc.cos(angle-value) * 1rad
  )
  let source-imag = circle-radius * calc.sin(angle-value)
  let image-real = calc.sin(source-real) * calc.cosh(source-imag)
  let image-imag = calc.cos(source-real) * calc.sinh(source-imag)
  // Monotone horizontal compactification of the z-plane, with local
  // sheet separation from Im(w-a),Re(w-a). This is a cut-sheet diagram,
  // not a globally metric 3D projection of the abstract surface.
  (
    30 * image-real / (1 + calc.abs(image-real))
      - 2.5
      + 4 * calc.sin(angle-value),
    8 * image-imag + 3 * calc.cos(angle-value),
  )
})

#let sine-surface() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  set-style(stroke: 0.65pt)
  for k in range(3) {
    let left = -24 + 3 * k
    let right = 12 + 3 * k
    let roof = 28 - 4 * k
    let floor-height = 32 - 6 * k
    if k < 2 {
      hatch-rectangle(left, right, roof - 4, roof)
      hatch-rectangle(left, left + 3, 0, roof - 4)
    } else { hatch-rectangle(left, right, 0, roof) }
    line((left, 0), (left, roof), (right, roof), (right, 8))
    line(
      (left, -8),
      (left, -floor-height),
      (right, -floor-height),
      (right, -8),
      stroke: if k == 0 { (dash: "dashed", thickness: 0.5pt) } else { 0.65pt },
    )
    // Smooth folds stand for the central [-1,1] bank identification.
    for side in (-1, 1) {
      let x = if side < 0 { left } else { right }
      let fold = range(61).map(n => {
        let t = 1 - 2 * n / 60
        (x + side * 2.2 * calc.sin(180deg * t), 8 * t)
      })
      line(..fold)
    }
  }
  // One circuit of each source circle lifts to one closed curve on S;
  // its projection winds twice around the corresponding ±1. Hidden
  // portions alone are dashed; there are no inferred direction heads.
  for sign-value in (-1, 1) {
    line(..sine-lift-path(sign-value, 0deg, 180deg))
    line(..sine-lift-path(sign-value, 180deg, 360deg), stroke: (
      dash: "dashed",
      thickness: 0.5pt,
    ))
  }
  content((13.5, 29), $delta'_1$, anchor: "south-west")
  content((16.5, 25), $delta''_0$, anchor: "south-west")
  content((19.5, 21), $delta''_2$, anchor: "south-west")
  content((-11, -33), $delta''_1$, anchor: "north")
  content((-11, -27), $delta'_0$, anchor: "north")
  content((-11, -21), $delta'_2$, anchor: "north")
  content((-16.5, -12), $-1$, anchor: "west")
  content((22, -2), $1$, anchor: "west")
  content((0, -41), [б)], anchor: "north")
})

#let arcsine-riemann-surface() = grid(
  columns: (auto, auto),
  gutter: 3mm,
  align: horizon,
  sine-strips(), sine-surface(),
)

#let elliptic-lattice() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  set-style(stroke: 0.55pt, mark: (fill: black, scale: 0.68, stroke: 0.4pt))
  let step-size = 6.3
  for x-index in range(-3, 3) {
    for y-index in range(-3, 4) {
      if calc.rem(x-index + y-index, 2) == 0 {
        hatch-rectangle(
          x-index * step-size,
          (x-index + 1) * step-size,
          y-index * step-size,
          (y-index + 1) * step-size,
          spacing: 1.4,
        )
      }
    }
  }
  for k in range(-3, 4) {
    line(
      (k * step-size, -3 * step-size - 1),
      (k * step-size, 4 * step-size + 1),
    )
  }
  for k in range(-3, 5) {
    line(
      (-3 * step-size - 1, k * step-size),
      (3 * step-size + 1, k * step-size),
    )
  }
  line((-3 * step-size - 2, 0), (3 * step-size + 5, 0), mark: (end: "stealth"))
  line((0, -3 * step-size - 2), (0, 4 * step-size + 6), mark: (end: "stealth"))
  content((3 * step-size + 5, -1), $u$, anchor: "north")
  content((-1, 4 * step-size + 6), $v$, anchor: "east")
})

// Values e3<e2<e1 and four intervals of the real projective line.
// The foreground lower half-plane is joined along interval j to upper
// copy j. Six endpoint identifications leave 15−6=9 distinct vertices.
#let elliptic-bank-model = (
  branch-order: ("e3", "e2", "e1"),
  intervals: ((none, "e3"), ("e3", "e2"), ("e2", "e1"), ("e1", none)),
  independent-finite-vertices: 9,
)

#let elliptic-inverse-surface() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  set-style(stroke: 0.6pt)
  let real-coordinates = (-18, -9, 0, 9, 18)
  let levels = (
    (0, 0, 24, 24, 24),
    (8, 0, 0, 10, 16),
    (16, 10, 0, 0, 8),
    (24, 24, 10, 0, 0),
  )
  for (k, row) in levels.enumerate() {
    let bank = real-coordinates.zip(row)
    for j in range(4) {
      line(bank.at(j), bank.at(j + 1), stroke: if j == k { 0.65pt } else {
        (dash: "dashed", thickness: 0.5pt)
      })
    }
    let roof-height = 58 - 4 * k
    line(
      bank.first(),
      (-18 + 3, roof-height),
      (18 + 3, roof-height),
      bank.last(),
      stroke: if k == 0 { 0.65pt } else { (dash: "dashed", thickness: 0.5pt) },
    )
    content(add(bank.first(), (-1.4, 0)), $-infinity$, anchor: "east")
    content(add(bank.last(), (1.4, 0)), $+infinity$, anchor: "west")
  }
  // Only hatch fibres are clipped away from the three foreground name
  // fields. Real bank paths and open point markers are never erased.
  let label-holes = (-9, 0, 9).map(x => (x - 3, -6.3, x + 3, -1))
  hatch-rectangle(-18, 18, -20, 0, spacing: 1.7, holes: label-holes)
  line((-18, 0), (-18, -20), (18, -20), (18, 0))
  line((-18, 0), (18, 0))
  let vertices = (
    (index: 3, point: (-9, 0), delta: (0, -1.3), anchor: "north"),
    (index: 2, point: (0, 0), delta: (0, -1.3), anchor: "north"),
    (index: 1, point: (9, 0), delta: (0, -1.3), anchor: "north"),
    (index: 3, point: (-9, 10), delta: (0, 1.5), anchor: "south-west"),
    (index: 2, point: (0, 10), delta: (2, 1.5), anchor: "south-west"),
    (index: 1, point: (9, 10), delta: (0, 5), anchor: "south"),
    (index: 3, point: (-9, 24), delta: (0, 1.5), anchor: "south"),
    (index: 2, point: (0, 24), delta: (0, 1.5), anchor: "south"),
    (index: 1, point: (9, 24), delta: (0, 1.5), anchor: "south"),
  )
  for item in vertices {
    circle(item.point, radius: 0.55, fill: white, stroke: 0.45pt)
    content(add(item.point, item.delta), $e_(#item.index)$, anchor: item.anchor)
  }
})

#let elliptic-riemann-surface() = grid(
  columns: (auto, auto),
  gutter: 3mm,
  align: horizon,
  elliptic-lattice(), elliptic-inverse-surface(),
)
