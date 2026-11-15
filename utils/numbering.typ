#let chapter-number(..nums) = {
  let nums = nums.pos()
  if nums.len() == 1 { "第" + numbering("一", nums.first()) + "章" } else {
    nums.map(str).join(".")
  }
}

#let appendix-number(..nums) = {
  let nums = nums.pos()
  if nums.len() == 1 { "附录 " + numbering("A", nums.first()) } else {
    numbering("A", nums.first()) + "." + nums.slice(1).map(str).join(".")
  }
}

// Derive local numbering from document order without resetting native counters.
#let object-number(element, appendix-style: "A") = context {
  let loc = element.location()
  let chapters = query(
    selector(heading.where(level: 1)).before(loc),
  ).filter(h => h.numbering != none)
  let chapter = if chapters.len() > 0 { chapters.last() } else { none }
  let prefix = if chapter == none { "0" } else {
    let n = counter(heading).at(chapter.location()).first()
    if chapter.supplement == [附录] { numbering(appendix-style, n) } else {
      str(n)
    }
  }
  let sel = if element.func() == figure {
    figure.where(kind: element.kind)
  } else { math.equation.where(block: true) }
  let within = if chapter == none { selector(sel) } else {
    selector(sel).after(chapter.location())
  }
  let items = query(within.before(loc, inclusive: true)).filter(e => (
    e.numbering != none
  ))
  prefix + "-" + str(items.len())
}

#let numbered-objects(config, body) = {
  let local-number = object-number.with(
    appendix-style: if config.doctype == "bachelor" { "a" } else { "A" },
  )
  // Locate the original element when numbering a forward reference or outline.
  let resolve(kind, n) = context {
    let items = query(figure.where(kind: kind)).filter(e => (
      e.numbering != none and e.counter.at(e.location()).first() == n
    ))
    local-number(items.first())
  }
  set figure(numbering: n => resolve(image, n), supplement: [图])
  show figure.where(kind: table): set figure(
    numbering: n => resolve(table, n),
    supplement: [表],
  )
  set math.equation(
    numbering: n => context {
      let items = query(math.equation.where(block: true)).filter(e => (
        e.numbering != none
          and counter(math.equation).at(e.location()).first() == n
      ))
      [(#local-number(items.first()))]
    },
    supplement: [式],
  )
  // Leave page references to Typst; only object references need chapter numbers.
  show ref.where(form: "normal"): it => {
    let target = it.element
    if (
      target != none
        and target.func() in (figure, math.equation)
        and target.numbering != none
    ) {
      let supplement = if it.supplement == auto { target.supplement } else {
        it.supplement
      }
      if type(supplement) == function { supplement = supplement(target) }
      let prefix = if supplement == none or supplement == [] { [] } else {
        [#supplement#h(0.25em)]
      }
      let number = local-number(target)
      link(
        it.target,
        [#prefix#if target.func() == math.equation { [(#number)] } else {
            number
          }],
      )
    } else if (
      target != none and target.func() == heading and it.supplement == auto
    ) {
      link(
        it.target,
        if target.numbering == none { target.body } else {
          numbering(target.numbering, ..counter(heading).at(target.location()))
        },
      )
    } else { it }
  }
  body
}
