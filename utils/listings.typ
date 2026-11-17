#import "metrics.typ": typography
#import "style.typ": mixed-font

#let listing(config, fonts, body, caption: none, label: none, numbers: true) = {
  let unit = typography(config).unit
  let size = 10.5 * unit
  let baseline = 12.6 * 1.391 * unit
  show figure: set block(breakable: true)
  show raw.where(block: true): set block(
    inset: 0pt,
    fill: none,
    above: 0pt,
    below: 0pt,
  )
  show raw.where(block: true): it => {
    set align(left)
    set text(
      font: mixed-font(fonts, latin: "mono"),
      size: size,
      top-edge: baseline - 0.2 * size,
      bottom-edge: -0.2 * size,
    )
    set par(first-line-indent: 0pt, leading: 0pt, spacing: 0pt, justify: false)
    // Keep each source line and its number together, even when wrapped.
    let rows = it.lines.map(line => block(
      width: 100%,
      above: 0pt,
      below: 0pt,
      inset: 0pt,
      stroke: none,
      fill: none,
      breakable: false,
    )[
      #if numbers {
        place(
          left,
          dx: -24 * unit,
          box(
            width: 16 * unit,
            align(
              right,
              text(size: 9 * unit, fill: luma(40%), str(line.number)),
            ),
          ),
        )
      }
      #if line.text == "" { box(height: baseline) } else { line.body }
    ])
    block(
      width: 100%,
      fill: none,
      stroke: 0.4 * unit,
      inset: (x: 3 * unit, y: 3 * unit),
      above: 0pt,
      below: 0pt,
      breakable: true,
      grid(columns: (1fr,), row-gutter: 0pt, ..rows),
    )
  }
  // Flush earlier floats before the listing spans pages.
  place.flush()
  let result = figure(
    body,
    kind: raw,
    placement: none,
    supplement: [代码],
    caption: caption,
  )
  if label == none { result } else { [#result#label] }
}
