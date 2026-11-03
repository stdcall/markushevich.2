#import "@preview/cetz:0.5.2"

#let relief(model, reciprocal: false) = cetz.canvas(length: 1pt, {
  import cetz.draw: *
  let factor = if reciprocal { 0.88 } else { 1 }
  let display-x = model.at("display_x", default: 1)
  let matrix = model.projection
  let dot(a, b) = a.zip(b).map(((x, y)) => x * y).sum()
  let project(p) = (
    display-x * factor * dot(matrix.x, p),
    factor * dot(matrix.y, p),
  )
  let path(points, ..options) = line(..points.map(project), ..options)
  set-style(
    stroke: 0.5pt,
    mark: (fill: black, scale: 0.58, stroke: 0.4pt),
    content: (padding: 1),
  )
  let (left, right, front, back) = model.bounds
  let x-end = if reciprocal { right + 1 } else { right + 2.5 }
  let y-end = if reciprocal { 10 } else { back + 1.2 }
  path(((left - 1.2, 0, 0), (x-end, 0, 0)), mark: (end: "stealth"))
  path(((0, front - 1, 0), (0, y-end, 0)), mark: (end: "stealth"))
  for offset in (0.5, 0.95) {
    path(
      ((left - offset - 0.3, 0, 0), (left - offset, 0, 0)),
      mark: (end: "stealth"),
    )
    path(
      ((0, front - offset - 0.3, 0), (0, front - offset, 0)),
      mark: (end: "stealth"),
    )
  }
  // Fill the graph before drawing its continuous visible contour families.
  for face in model.roof {
    path(face, close: true, fill: white, stroke: none)
  }
  let hatch(polygon, angle, gap: 3) = {
    let cosine = calc.cos(angle)
    let sine = calc.sin(angle)
    let flat = polygon.map(p => {
      let (x, y) = project(p)
      (x * cosine + y * sine, -x * sine + y * cosine)
    })
    let low = calc.min(..flat.map(p => p.at(1)))
    let high = calc.max(..flat.map(p => p.at(1)))
    for k in range(int(calc.floor(low / gap)), int(calc.ceil(high / gap))) {
      let level = k * gap
      let hits = ()
      for i in range(flat.len()) {
        let a = flat.at(i)
        let b = flat.at(calc.rem(i + 1, flat.len()))
        if (
          (a.at(1) <= level and level < b.at(1))
            or (
              b.at(1) <= level and level < a.at(1)
            )
        ) {
          hits.push(
            a.at(0)
              + (b.at(0) - a.at(0))
                * (
                  level - a.at(1)
                )
                / (b.at(1) - a.at(1)),
          )
        }
      }
      hits = hits.sorted()
      for i in range(0, hits.len() - 1, step: 2) {
        let point(u) = (
          u * cosine - level * sine,
          u * sine + level * cosine,
        )
        line(point(hits.at(i)), point(hits.at(i + 1)), stroke: 0.25pt)
      }
    }
  }
  for polygon in model.cap_regions {
    path(polygon, close: true, fill: white, stroke: 0.55pt)
    hatch(
      polygon,
      if reciprocal { 45deg } else { 0deg },
      gap: if reciprocal { 3 } else { 1.2 },
    )
  }
  for row in model.magnitude {
    if row.level != 6 {
      for curve in row.lines { path(curve, stroke: 0.5pt) }
    }
  }
  for row in model.phase {
    for curve in row.lines { path(curve, stroke: 0.3pt) }
  }
  let wall(profile, ticks) = {
    let a = profile.first()
    let b = profile.last()
    let polygon = (
      (a.at(0), a.at(1), 0),
      ..profile,
      (b.at(0), b.at(1), 0),
    )
    path(polygon, close: true, fill: white, stroke: 0.55pt)
    for p in ticks {
      path(((p.at(0), p.at(1), 0), p), stroke: 0.25pt)
    }
  }
  wall(model.front, model.front_hatch)
  if reciprocal { wall(model.side, model.side_hatch) } else {
    path(model.side, stroke: 0.65pt)
  }
  if not reciprocal {
    // A separate height indicator at the real positive valley.
    path(((1.461632, 0, 0.885604), (1.461632, 0, 1.7)), mark: (end: "stealth"))
  }
  for x in range(-4, 5) {
    let p = project((x, front, 0))
    line(p, (p.at(0) + 2, p.at(1) - 3), stroke: 0.45pt)
    content((p.at(0), p.at(1) - 5), $#x$, anchor: "north")
  }
  let side = if reciprocal { right } else { left }
  let y-values = if reciprocal { (1, 2, 3, 4) } else { (-2, -1, 1, 2) }
  for y in y-values {
    let p = project((side, y, 0))
    line(p, (p.at(0) - 3, p.at(1)), stroke: 0.45pt)
    if reciprocal {
      content((p.at(0) + 5, p.at(1) - 3), $#y$, anchor: "west")
    } else {
      content((p.at(0) - 5, p.at(1)), $#y$, anchor: "east")
    }
  }
  content(project((x-end, 0, 0)), $x$, anchor: "north")
  content(project((0, y-end, 0)), $y$, anchor: "south")
  content(project((left - 0.3, front - 0.25, 0)), $Gamma$, anchor: "north-east")
  for item in model.labels {
    let p = project(item.point)
    let body = if item.kind == "magnitude" { $#item.text$ } else {
      let sign = (
        "pm": sym.plus.minus,
        "mp": sym.minus.plus,
        "+": sym.plus,
        "-": sym.minus,
      ).at(item.sign)
      $#sign #item.number degree$
    }
    content(
      (p.at(0) + item.offset.at(0), p.at(1) + item.offset.at(1)),
      body,
      angle: item.angle * 1deg,
      ..if item.at("mask", default: false) {
        (frame: "rect", fill: white, stroke: none, padding: 0.3)
      } else { (:) },
    )
  }
})

#let gamma-relief(data: none) = {
  let data = if data == none {
    json("../../assets/diagrams/07-04a-gamma-reliefs.json")
  } else { data }
  rotate(90deg, reflow: true, relief(data.surfaces.at(0)))
}

#let reciprocal-gamma-relief(data: none) = {
  let data = if data == none {
    json("../../assets/diagrams/07-04a-gamma-reliefs.json")
  } else { data }
  relief(data.surfaces.at(1), reciprocal: true)
}
