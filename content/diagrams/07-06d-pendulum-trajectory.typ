#import "@preview/cetz:0.5.2"

// l=g=1, h=47/50, C^2=3663/5000; phi(0)=pi/2.
// One orthographic camera: azimuth 90 degrees, elevation 2 degrees.
#let pendulum-trajectory() = cetz.canvas(length: 1mm, {
  import cetz.draw: *
  let upper-root = 61 / 50
  let upper-turn = 1 / 10
  let lower-turn = -17 / 20
  let area = calc.sqrt(3663 / 5000)
  let middle = (upper-turn + lower-turn) / 2
  let amplitude = (upper-turn - lower-turn) / 2
  let elevation = 2deg
  let radius = 25
  let steps-per-period = 4096
  let increment = 2 * calc.pi / steps-per-period
  let height(theta) = middle - amplitude * calc.cos(theta * 1rad)
  let phase-rate(theta) = {
    let u = height(theta)
    area / ((1 - u * u) * calc.sqrt(2 * (upper-root - u)))
  }
  let phase-step(theta, delta) = (
    delta
      / 6
      * (
        phase-rate(theta)
          + 4 * phase-rate(theta + delta / 2)
          + phase-rate(theta + delta)
      )
  )
  let advance = 0
  for j in range(steps-per-period) {
    advance += phase-step(j * increment, increment)
  }
  let point(theta, phase) = {
    let u = height(theta)
    let radial = calc.sqrt(1 - u * u)
    let y = radial * calc.sin(phase * 1rad)
    (
      radial * calc.cos(phase * 1rad),
      u * calc.cos(elevation) - y * calc.sin(elevation),
      y * calc.cos(elevation) + u * calc.sin(elevation),
    )
  }
  let screen(p) = (radius * p.at(0), radius * p.at(1))
  // theta=-pi…6pi corresponds to t/T=-1/2…3.
  let rows = ()
  let phase = calc.pi / 2 - advance / 2
  for j in range(int(7 * steps-per-period / 2) + 1) {
    let theta = (j - steps-per-period / 2) * increment
    rows.push((theta, phase, point(theta, phase)))
    phase += phase-step(theta, increment)
  }
  let runs = ()
  let current = ()
  for (a, b) in rows.windows(2) {
    let front-a = a.at(2).at(2) >= 0
    let front-b = b.at(2).at(2) >= 0
    if front-a and current.len() == 0 { current.push(screen(a.at(2))) }
    if front-a == front-b {
      if front-b { current.push(screen(b.at(2))) }
    } else {
      let left = 0.0
      let right = 1.0
      for _ in range(45) {
        let fraction = (left + right) / 2
        let theta = a.at(0) + fraction * (b.at(0) - a.at(0))
        let p = point(theta, a.at(1) + phase-step(a.at(0), theta - a.at(0)))
        if (p.at(2) >= 0) == front-a { left = fraction } else {
          right = fraction
        }
      }
      let theta = a.at(0) + (left + right) / 2 * (b.at(0) - a.at(0))
      let boundary = screen(point(
        theta,
        a.at(1) + phase-step(a.at(0), theta - a.at(0)),
      ))
      current.push(boundary)
      if front-a {
        runs.push(current)
        current = ()
      } else {
        current.push(screen(b.at(2)))
      }
    }
  }
  if current.len() > 0 { runs.push(current) }
  assert(runs.len() == 3)

  circle((0, 0), radius: radius, stroke: 0.5pt)
  for u in (upper-turn, lower-turn) {
    let radial = calc.sqrt(1 - u * u)
    let start = calc.asin(-u * calc.tan(elevation) / radial)
    let end = 180deg - start
    line(
      ..range(513).map(j => {
        let angle = start + (end - start) * j / 512
        (
          radius * radial * calc.cos(angle),
          radius
            * (
              u * calc.cos(elevation)
                - radial * calc.sin(angle) * calc.sin(elevation)
            ),
        )
      }),
      stroke: 0.5pt,
    )
  }
  for points in runs { line(..points, stroke: 1pt) }
})
