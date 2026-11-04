#import "@preview/cetz:0.5.2": canvas, draw

#let geometry = json("/assets/diagrams/08-07b-infinite-polygon-geometry.json")
#let xy(p) = (p.at(0), p.at(1))
#let paint-paths(data) = {
  for path in data.paths {
    let style = if path.role == "hatch" {
      (stroke: .27pt)
    } else if path.role == "head" or path.role == "dot" {
      (stroke: none, fill: black)
    } else if path.role == "ring" {
      (stroke: .45pt, fill: white)
    } else if path.role == "guide" or path.role == "dashed-shaft" {
      (stroke: (paint: black, thickness: .4pt, dash: (2.6pt, 1.7pt)))
    } else if path.role == "tick" {
      (stroke: .35pt)
    } else if path.role == "shaft" {
      (stroke: .55pt)
    } else { (stroke: .7pt) }
    draw.line(..path.points.map(xy), close: path.closed, ..style)
  }
}
#let field(id, position, body, anchor: "center") = draw.content(
  position,
  [#metadata((kind: "component-glyph", id: id, ast: repr(body)))#body],
  anchor: anchor,
  padding: 0,
)
#let at(data, name) = xy(data.anchors.at(name))
#let panel-caption(id, position, body, width: 49mm) = field(
  id,
  position,
  block(width: width, align(center, text(style: "italic", body))),
  anchor: "north",
)

#let extended-polygon-examples() = {
  set text(size: 11pt)
  let data = geometry.figures.at("78")
  canvas(length: 1mm, {
    draw.set-style(content: (padding: 0))
    paint-paths(data)
    field("78-a-I", at(data, "a-I"), [_I_])
    field("78-b-II", at(data, "b-II"), [_II_])
    field("78-b-I", at(data, "b-I"), [_I_])
    field("78-g-II", at(data, "g-II"), [_II_])
    field("78-g-III", at(data, "g-III"), [_III_])
    field("78-g-I", at(data, "g-I"), [_I_])
    for (key, body) in (
      ("d-III", [_III_]),
      ("d-IV", [_IV_]),
      ("d-II", [_II_]),
      ("d-I", [_I_]),
      ("e-II", [_II_]),
      ("e-III", [_III_]),
      ("e-IV", [_IV_]),
      ("e-I", [_I_]),
    ) { field("78-" + key, at(data, key), body) }
    panel-caption("78-a-caption", (21.5, -7), [а) $n=1$ полуплоскость])
    panel-caption("78-b-caption", (21.5, -51), [б) $n=2$ плоскость с разрезом])
    panel-caption("78-v-caption", (21.5, -111), [в) $n=2$ полоса])
    panel-caption("78-g-caption", (82.5, -7), [г) $n=3$ полуполоса])
    panel-caption("78-d-caption", (82.5, -51), [
      д) $n=4$ плоскость с двумя параллельными разрезами
    ])
    panel-caption("78-e-caption", (82.5, -111), [
      е) $n=4$ плоскость с двумя параллельными разрезами
    ])
  })
}

#let parallel-infinity-map(full: false) = {
  set text(size: 11pt)
  let number = if full { "80" } else { "79" }
  let data = geometry.figures.at(number)
  canvas(length: 1mm, {
    draw.set-style(content: (padding: 0))
    paint-paths(data)
    field(number + "-zeta", at(data, "zeta"), $lr((zeta))$)
    field(number + "-upper", at(data, "upper"), $-1+pi i$)
    if full {
      field("80-lower", at(data, "lower"), $-1-pi i$)
    } else {
      field("79-xi", at(data, "xi"), $xi$, anchor: "north-west")
    }
    field(number + "-uprime", at(data, "uprime"), $lr((t'))$)
    field(number + "-dimension", at(data, "dimension"), if full { $2pi$ } else {
      $pi$
    })
    field(number + "-t", at(data, "t"), $lr((t))$)
    field(number + "-O", at(data, "O"), $O$)
    field(number + "-a", at(data, "a"), [а)])
    field(number + "-b", at(data, "b"), [б)])
    field(number + "-c", at(data, "c"), [в)])
  })
}
#let parallel-infinity-semi-strip-map() = parallel-infinity-map()
#let parallel-infinity-full-strip-map() = parallel-infinity-map(full: true)

#let radial-star-disk-map() = {
  set text(size: 11pt)
  let data = geometry.figures.at("81")
  canvas(length: 1mm, {
    draw.set-style(content: (padding: 0))
    paint-paths(data)
    for j in range(5) {
      field("81-B" + str(j), at(data, "B" + str(j)), $B$)
    }
    for (key, body) in (
      ("A", $A$),
      ("C", $C$),
      ("D", $D$),
      ("O", $O$),
      ("z", $lr((z))$),
      ("angle", $pi/(2n)$),
      ("zeta", $lr((zeta))$),
      ("Bprime", $B'$),
      ("Aprime", $A'$),
      ("Oprime1", $O'_1$),
      ("Cprime", $C'$),
      ("Oprime2", $O'_2$),
      ("Dprime", $D'$),
    ) { field("81-" + key, at(data, key), body) }
  })
}
