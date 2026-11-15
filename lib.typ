#import "utils/config.typ": configure
#import "utils/style.typ": resolve-fonts, zihao
#import "utils/figures.typ": thesis-figure, thesis-table, three-line-table
#import "utils/bibliography.typ": references
#import "layouts/document.typ": document-layout
#import "layouts/matter.typ": frontmatter, mainmatter, appendix
#import "layouts/cover.typ": cover-page
#import "layouts/anonymous.typ": anonymous-cover
#import "pages/cover-zh.typ": chinese-cover
#import "pages/title-zh.typ": chinese-title
#import "pages/title-en.typ": english-title
#import "pages/declaration.typ": declaration
#import "pages/abstract.typ": abstract-page
#import "pages/contents.typ": contents, figure-list, table-list

// Bind settings once; all page functions share this configuration.
#let documentclass(
  doctype: "master",
  degree: "academic",
  anonymous: false,
  twoside: false,
  font-set: "auto",
  fonts: (:),
  info: (:),
  bibliography-style: "uestc",
) = {
  let config = configure(doctype, degree, anonymous, twoside, info)
  let fonts = resolve-fonts(font-set, fonts)
  (
    doc: body => document-layout(config, fonts, bibliography-style, body),
    cover: () => {
      if anonymous {
        cover-page(config, anonymous-cover(config))
      } else {
        cover-page(config, chinese-cover(config, fonts))
        if doctype != "bachelor" {
          cover-page(config, chinese-title(config, fonts))
          cover-page(config, english-title(config, fonts))
        }
      }
    },
    declaration: (enabled: doctype != "bachelor") => if enabled
      and not anonymous {
      cover-page(config, declaration())
    },
    frontmatter: body => frontmatter(config, body),
    mainmatter: body => mainmatter(config, body),
    abstract: (body, keywords: ()) => abstract-page(
      config,
      body,
      keywords: keywords,
    ),
    abstract-en: (body, keywords: ()) => abstract-page(
      config,
      body,
      keywords: keywords,
      english: true,
    ),
    contents: contents.with(config),
    figure-list: figure-list.with(config),
    table-list: table-list.with(config),
    figure: thesis-figure,
    table: thesis-table,
    three-line-table: (..args) => three-line-table(doctype: doctype, ..args),
    bibliography: body => {
      heading(level: 1, numbering: none, supplement: [参考文献])[参考文献]
      references(config, body)
    },
    appendix: appendix.with(config),
    acknowledgements: body => if not anonymous {
      heading(level: 1, numbering: none)[致　谢]
      body
    },
    achievements: body => if not anonymous {
      heading(
        level: 1,
        numbering: none,
      )[攻读#(config.labels.name)学位期间取得的成果]
      body
    },
    identity: (body, replacement: [（匿名评审中隐去）]) => if anonymous {
      replacement
    } else { body },
    zihao: zihao,
  )
}
