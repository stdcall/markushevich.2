#import "@preview/cetz:0.5.2": canvas, draw

#let add(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1))
#let mul(a, s) = (a.at(0) * s, a.at(1) * s)
#let sub(a, b) = add(a, mul(b, -1))
#let norm(a) = calc.sqrt(a.at(0) * a.at(0) + a.at(1) * a.at(1))
#let mix(a, b, t) = add(mul(a, 1 - t), mul(b, t))
#let curved(a, b, bow, t) = {
  let d = sub(b, a)
  add(mix(a, b, t), mul((-d.at(1), d.at(0)), 4 * bow * t * (1 - t)))
}
#let edge(a, b, bow) = (a: a, b: b, bow: bow)
#let reverse(e) = edge(e.b, e.a, -e.bow)
#let samples(e, start: 0, end: 1, steps: 48) = range(steps + 1).map(
  j => curved(e.a, e.b, e.bow, start + (end - start) * j / steps),
)
#let outline(edges) = edges.fold((), (points, e) => (
  points + samples(e).slice(0, -1)
))
#let center(edges) = {
  let points = outline(edges)
  let area = 0
  let result = (0, 0)
  for i in range(points.len()) {
    let p = points.at(i)
    let q = points.at(calc.rem(i + 1, points.len()))
    let cross = p.at(0) * q.at(1) - q.at(0) * p.at(1)
    area += cross
    result = add(result, mul(add(p, q), cross))
  }
  mul(result, 1 / (3 * area))
}
#let styled() = draw.set-style(
  stroke: 0.5pt,
  content: (
    padding: 0.7,
    wrap: text.with(top-edge: "bounds", bottom-edge: "bounds"),
  ),
)

#let hatch(edges, label-at, label-width: 7) = {
  let points = outline(edges)
  let constants = points.map(p => p.at(1) - p.at(0))
  let step = 2.3
  for j in range(
    calc.floor(calc.min(..constants) / step),
    calc.ceil(calc.max(..constants) / step) + 1,
  ) {
    let c = j * step
    let intersections = ()
    for i in range(points.len()) {
      let p = points.at(i)
      let q = points.at(calc.rem(i + 1, points.len()))
      let a = p.at(1) - p.at(0) - c
      let b = q.at(1) - q.at(0) - c
      if (a <= 0 and b > 0) or (a > 0 and b <= 0) {
        intersections.push(mix(p, q, a / (a - b)).at(0))
      }
    }
    intersections = intersections.sorted()
    for pair in intersections.chunks(2) {
      if pair.len() == 2 {
        let (a, b) = pair
        // Only conventional hatch strokes leave a small clear label cell.
        let lo = calc.max(
          label-at.at(0) - label-width / 2,
          label-at.at(1) - 2.3 - c,
        )
        let hi = calc.min(
          label-at.at(0) + label-width / 2,
          label-at.at(1) + 2.3 - c,
        )
        if lo < hi and lo < b and hi > a {
          if a < lo { draw.line((a, a + c), (lo, lo + c), stroke: 0.23pt) }
          if hi < b { draw.line((hi, hi + c), (b, b + c), stroke: 0.23pt) }
        } else { draw.line((a, a + c), (b, b + c), stroke: 0.23pt) }
      }
    }
  }
}
#let draw-edge(e, dashed: false) = draw.line(
  ..samples(e),
  stroke: if dashed { (paint: black, thickness: 0.5pt, dash: "dashed") } else {
    0.7pt
  },
)
#let direction(e, inside, id, open: false) = {
  let middle = curved(e.a, e.b, e.bow, .5)
  let inward = sub(inside, middle)
  let shift = mul(inward, 1.5 / norm(inward))
  draw.line(
    ..samples(e, start: .30, end: .66, steps: 16).map(p => add(p, shift)),
    mark: (
      end: if open { "straight" } else { "stealth" },
      fill: if open { none } else { black },
      scale: .65,
    ),
    name: id,
  )
}
#let region(
  edges,
  label,
  dashed: (),
  arrows: (),
  reserve: 7,
  label-at: none,
) = {
  let c = if label-at == none { center(edges) } else { label-at }
  hatch(edges, c, label-width: reserve)
  for (i, e) in edges.enumerate() { draw-edge(e, dashed: i in dashed) }
  for (e, id, open) in arrows { direction(e, c, id, open: open) }
  draw.content(c, label)
}
#let triangle-data() = {
  let a = (0, 0)
  let b = (12, 24)
  let c = (27, 21)
  let d = (43, 19)
  let q = (28, 0)
  let e = (48, 48)
  let ac = edge(a, c, -.12)
  let cb = edge(c, b, -.10)
  let ba = edge(b, a, .15)
  let cq = edge(c, q, .25)
  let qd = edge(q, d, -.12)
  let dc = edge(d, c, -.12)
  let bd = edge(b, d, .55)
  let de = edge(d, e, -.20)
  let eb = edge(e, b, -.20)
  (
    a: a,
    b: b,
    c: c,
    d: d,
    q: q,
    e: e,
    ac: ac,
    cb: cb,
    ba: ba,
    cq: cq,
    qd: qd,
    dc: dc,
    bd: bd,
    de: de,
    eb: eb,
  )
}

#let internal-map-extension-cases() = canvas(length: .80mm, {
  import draw: *
  styled()
  let t = triangle-data()
  let old = (t.ac, t.cb, t.ba)
  group({
    translate((0, 58))
    let d = (-3, 48)
    let cd = edge(t.c, d, -.12)
    let db = edge(d, t.b, .03)
    let new = (reverse(t.cb), cd, db)
    let c = center(new)
    region(
      old,
      $delta_k$,
      dashed: (1,),
      arrows: ((t.cb, "a04", true), (t.ba, "a05", false), (t.ac, "a06", false)),
    )
    draw-edge(cd, dashed: true)
    draw-edge(db, dashed: true)
    direction(cd, c, "a01", open: true)
    direction(db, c, "a02")
    direction(reverse(t.cb), c, "a03")
    content(add(c, (2, -2)), $delta_(n+1)$)
    content((34, 18), [а)])
  })
  group({
    translate((63, 58))
    let p = (47, 24)
    let q = (49, 7)
    let r = (62, 22)
    let cp = edge(t.c, p, .40)
    let pb = edge(p, t.b, -.55)
    let pq = edge(p, q, .20)
    let qr = edge(q, r, -.12)
    let rp = edge(r, p, -.18)
    let new = (reverse(t.cb), cp, pb)
    let c = center(new)
    region(
      old,
      $delta_k$,
      dashed: (1,),
      arrows: (
        (t.cb, "b04", false),
        (t.ba, "b05", false),
        (t.ac, "b06", false),
      ),
    )
    region(
      (pq, qr, rp),
      $delta_l$,
      arrows: ((rp, "b07", false), (pq, "b08", false), (qr, "b09", false)),
    )
    draw-edge(cp, dashed: true)
    draw-edge(pb, dashed: true)
    direction(pb, c, "b01")
    direction(reverse(t.cb), c, "b02")
    direction(cp, c, "b03")
    content(c, $delta_(n+1)$)
    content((37, 12), [б)])
  })
  group({
    let new = (reverse(t.cb), reverse(t.dc), reverse(t.bd))
    let c = center(new)
    region(
      old,
      $delta_k$,
      dashed: (1,),
      arrows: (
        (t.cb, "v04", false),
        (t.ba, "v05", false),
        (t.ac, "v06", false),
      ),
    )
    region(
      (t.cq, t.qd, t.dc),
      $delta_l$,
      dashed: (2,),
      arrows: (
        (t.dc, "v07", false),
        (t.cq, "v08", false),
        (t.qd, "v09", false),
      ),
    )
    draw-edge(t.bd, dashed: true)
    direction(reverse(t.bd), c, "v01", open: true)
    direction(reverse(t.cb), c, "v02")
    direction(reverse(t.dc), c, "v03")
    content(c, $delta_(n+1)$)
    content((24, -3), [в)], anchor: "north")
  })
  group({
    translate((63, 0))
    let new = (reverse(t.cb), reverse(t.dc), reverse(t.bd))
    let c = center(new)
    region(
      old,
      $delta_k$,
      dashed: (1,),
      arrows: (
        (t.cb, "g07", false),
        (t.ba, "g08", false),
        (t.ac, "g09", false),
      ),
    )
    region(
      (t.cq, t.qd, t.dc),
      $delta_l$,
      dashed: (2,),
      arrows: (
        (t.dc, "g10", false),
        (t.cq, "g11", false),
        (t.qd, "g12", false),
      ),
    )
    region(
      (t.bd, t.de, t.eb),
      $delta_m$,
      dashed: (0,),
      arrows: ((t.eb, "g01", true), (t.bd, "g02", false), (t.de, "g03", false)),
      label-at: (36, 41),
    )
    direction(reverse(t.bd), c, "g04")
    direction(reverse(t.cb), c, "g05")
    direction(reverse(t.dc), c, "g06")
    content(c, $delta_(n+1)$)
    content((24, -3), [г)], anchor: "north")
  })
})

#let nonorientable-extension-obstructions() = canvas(length: .80mm, {
  import draw: *
  styled()
  let a = (0, 0)
  let b = (12, 20)
  let c = (31, 11)
  let p = (49, 26)
  let q = (43, 8)
  let ac = edge(a, c, -.13)
  let cb = edge(c, b, -.12)
  let ba = edge(b, a, .15)
  let cp = edge(c, p, .12)
  let pq = edge(p, q, .15)
  let qc = edge(q, c, -.10)
  region((ac, cb, ba), $delta_k$, dashed: (1,))
  region((cp, pq, qc), $delta_l$, dashed: (2,))
  group({
    translate((63, 0))
    let t = triangle-data()
    region((t.ac, t.cb, t.ba), $delta_k$, dashed: (1,))
    region((t.cq, t.qd, t.dc), $delta_l$, dashed: (2,))
    let cusp = (31, 30)
    let inner = (edge(t.b, cusp, .20), edge(cusp, t.d, .25))
    region(inner + (t.de, t.eb), $delta_m$, dashed: (2, 3), label-at: (34, 42))
  })
})
