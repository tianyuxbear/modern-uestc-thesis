#import "metrics.typ": typography

// Load bytes here so the style path stays relative to the library.
#let bibliography-style(style) = if style == "uestc" {
  read("uestc.csl", encoding: none)
} else { style }

#let references(config, body) = {
  let metrics = typography(config)
  let baseline = if config.doctype == "bachelor" { metrics.caption } else {
    20pt
  }
  set text(
    size: 10.5 * metrics.unit,
    top-edge: baseline - metrics.bottom,
    bottom-edge: -metrics.bottom,
  )
  set par(first-line-indent: 0pt, leading: 0pt, spacing: 0pt)
  body
}
