// Chinese type sizes in PDF points.
#let zihao = (
  chuhao: 42pt,
  xiaochu: 36pt,
  yihao: 26pt,
  xiaoyi: 24pt,
  erhao: 22pt,
  xiaoer: 18pt,
  sanhao: 16pt,
  xiaosan: 15pt,
  sihao: 14pt,
  xiaosi: 12pt,
  wuhao: 10.5pt,
  xiaowu: 9pt,
  liuhao: 7.5pt,
  xiaoliu: 6.5pt,
  qihao: 5.5pt,
  bahao: 5pt,
)

// Explicit presets avoid warnings for missing fallback families.
#let font-presets = (
  windows: (
    song: "SimSun",
    hei: "SimHei",
    kai: "KaiTi",
    cover: "STZhongsong",
    latin: "Times New Roman",
    mono: "Consolas",
    math: "New Computer Modern Math",
  ),
  mac: (
    song: "Songti SC",
    hei: "Heiti SC",
    kai: "Kaiti SC",
    cover: "Songti SC",
    latin: "Times New Roman",
    mono: "Menlo",
    math: "New Computer Modern Math",
  ),
  linux: (
    song: "Noto Serif CJK SC",
    hei: "Noto Sans CJK SC",
    kai: "Noto Serif CJK SC",
    cover: "Noto Serif CJK SC",
    latin: "Liberation Serif",
    mono: "DejaVu Sans Mono",
    math: "New Computer Modern Math",
  ),
  "auto": (
    song: ("SimSun", "Songti SC", "Noto Serif CJK SC", "Source Han Serif SC"),
    hei: ("SimHei", "Heiti SC", "Noto Sans CJK SC", "Noto Sans SC"),
    kai: ("KaiTi", "Kaiti SC", "Noto Serif CJK SC"),
    cover: ("STZhongsong", "Songti SC", "Noto Serif CJK SC"),
    latin: ("Times New Roman", "Liberation Serif", "New Computer Modern"),
    mono: ("Consolas", "Menlo", "DejaVu Sans Mono"),
    math: "New Computer Modern Math",
  ),
)

#let font-list(value) = if type(value) == array { value } else { (value,) }
#let mixed-font(fonts, chinese: "song") = (
  font-list(fonts.latin) + font-list(fonts.at(chinese))
)

#let resolve-fonts(preset, overrides) = {
  assert(
    preset in font-presets,
    message: "font-set must be auto, windows, mac or linux",
  )
  assert(type(overrides) == dictionary, message: "fonts must be a dictionary")
  for key in overrides.keys() {
    assert(key in font-presets.at("auto"), message: "Unknown font key: " + key)
  }
  font-presets.at(preset) + overrides
}
