#import "../utils/header.typ": running-header, page-footer
#import "../utils/numbering.typ": appendix-number
#import "../utils/metrics.typ": typography

// Each front section ends on a recto/verso pair without counting blank versos.
#let front-break(config, end) = {
  pagebreak(to: if config.twoside { "odd" } else { none }, weak: true)
  if config.twoside {
    context {
      let last = query(end).first().location().page()
      let skipped = here().page() - last - 1
      counter(page).update(n => n - skipped)
    }
  }
}

#let frontmatter(config, body) = {
  pagebreak(to: if config.twoside { "odd" } else { none }, weak: true)
  // Native odd-page breaks settle before page-number corrections are evaluated.
  let visible(body) = context {
    let heads = query(heading.where(level: 1)).filter(h => (
      h.location().page() <= here().page()
    ))
    if heads.len() > 0 {
      let ends = query(
        selector(metadata.where(value: "uestc-front-end")).after(
          heads.last().location(),
        ),
      )
      if ends.len() == 0 or here().page() <= ends.first().location().page() {
        body
      }
    }
  }
  set page(
    numbering: "I",
    header: visible(running-header(config, front: true)),
    footer: visible(page-footer(config)),
  )
  counter(page).update(1)
  body
  pagebreak(weak: true)
}

#let mainmatter(config, body) = {
  pagebreak(to: if config.twoside { "odd" } else { none }, weak: true)
  set page(
    numbering: "1",
    header: running-header(config),
    footer: page-footer(config),
  )
  counter(page).update(1)
  counter(heading).update(0)
  body
  pagebreak(weak: true)
}

#let appendix(config, body) = {
  counter(heading).update(0)
  set heading(numbering: appendix-number, supplement: [附录])
  set text(
    size: if config.doctype == "bachelor" {
      12 * typography(config).unit
    } else { 10.5pt },
  )
  body
}
