# modern-uestc-thesis

电子科技大学学位论文 Typst 模板，支持本科、学术硕士/博士、专业硕士/博士，
提供盲审与双面打印模式。

> 社区维护，未经学校官方认证。

![论文预览](thumbnail.png)

## 快速开始

安装 [Typst](https://github.com/typst/typst#installation) **0.15.0+** 和[所需字体](#字体)。
无需 LaTeX 或额外的 Typst 包。

```sh
git clone https://github.com/tianyuxbear/modern-uestc-thesis.git
cd modern-uestc-thesis
typst compile --root . template/thesis.typ
```

以上命令在仓库根目录运行，输出文件为 `template/thesis.pdf`。
`--root .` 允许论文导入仓库中的 `lib.typ` 和素材。

将 `compile` 替换为 `watch`，即可在保存修改后自动重新编译。

写作时只需编辑：

- `template/thesis.typ`：论文配置、个人信息和正文。
- `template/ref.bib`：参考文献。
- `template/figures/`：插图。

## 配置

在 `template/thesis.typ` 开头的 `documentclass(...)` 中配置论文类型、模式和个人信息。
以下两表中的选项也可在编译时通过 `--input key=value` 覆盖。

| 论文类型 | `doctype` | `degree` |
| --- | --- | --- |
| 本科 | `bachelor` | `academic` |
| 学术硕士 | `master` | `academic` |
| 学术博士 | `doctor` | `academic` |
| 专业硕士 | `master` | `professional` |
| 专业博士 | `doctor` | `professional` |

| 选项 | 示例默认值 | 用途 |
| --- | --- | --- |
| `anonymous` | `false` | 盲审 |
| `twoside` | `false` | 双面打印 |
| `font-set` | `standard` | 统一字体；`preview` 使用开源替代字体预览 |
| `bibliography-style` | `uestc` | 按学校规范调整的 GB/T 7714—2015 顺序编码样式，也可选 Typst 内置样式 |

例如，生成专业博士盲审稿：

```sh
typst compile --root . --input doctype=doctor --input degree=professional --input anonymous=true template/thesis.typ
```

### 论文信息

在 `info` 中填写题目、作者、学院、导师和日期：

- **本科及学术学位**：用 `major` / `major-en` 填写中英文专业名称。
- **专业学位**：用 `degree-category` / `degree-category-en` 填写中英文学位类别。
- **专业领域**：在 `field` 中填写，留空时隐藏。
- **题目**：自动换行，也可用 `\n` 手动断行。
- **日期**：接受字符串或 `datetime`。
- **密级**：`secrecy` 为非 `"公开"` 的值时，在外封面显示。

合作导师填写于 `co-supervisors`，最多两位：

```typst
co-supervisors: (
  (name: "王五", title: "副教授", unit: "电子科技大学", city: "成都", en: "Assoc. Prof. Wu Wang"),
),
```

### 字体

默认 `font-set: "standard"`，Windows、macOS 和 Linux 均使用以下字体：

| 用途 | 字体角色 | 字体 |
| --- | --- | --- |
| 中文正文 | `song` | SimSun（宋体） |
| 中文标题 | `hei` | SimHei（黑体） |
| 楷体 | `kai` | KaiTi（楷体） |
| 研究生封面题名 | `cover` | STZhongsong（华文中宋） |
| 英文与数字 | `latin` | Times New Roman |
| 代码中的西文 | `mono` | Consolas |
| 数学 | `math` | New Computer Modern Math（Typst 自带） |

请在本机安装字体，或通过 `--font-path` 指定字体文件所在目录：

```sh
typst compile --root . --font-path /path/to/fonts template/thesis.typ
```

跨平台复现排版时，应使用相同版本的字体文件。仓库不分发上述商业字体，请自行合法取得。
若编译提示 `unknown font family`，请先补齐字体。
代码中的中文使用 `song` 字体。

#### 预览与自定义

缺少指定字体时，可安装以下开源字体并选择 `preview`：

| 用途 | 预览字体 |
| --- | --- |
| 中文正文、楷体与封面题名 | Noto Serif CJK SC |
| 中文标题 | Noto Sans CJK SC |
| 英文与数字 | Liberation Serif |
| 代码 | DejaVu Sans Mono |

```sh
typst compile --root . --input font-set=preview template/thesis.typ
```

CI 使用此模式生成预览，字形与分页可能不同于正式稿。正式提交应使用 `standard` 并补齐字体。

需要自定义时，可在 `documentclass(...)` 中设置
`fonts: (song: "Source Han Serif SC", hei: "Source Han Sans SC")` 覆盖相应角色。

### 盲审

`anonymous: true` 将封面和扉页替换为匿名封面，并省略声明、致谢、成果页及 PDF 作者信息。
用 `#(thesis.identity)[...]` 包裹个人信息，盲审时会替换为“（匿名评审中隐去）”。
正文、引用和图片中的身份信息仍需自行检查。

### 页码与打印

- **页码**：摘要、目录等前置部分使用大写罗马数字，正文从阿拉伯数字 1 开始。
- **页眉**：正文按逻辑页码交替显示，奇数页为章名，偶数页为学校与学位名称。

默认生成电子版，不插入空白背页。设置 `twoside: true` 后，按双面打印安排分页：

- 封面、扉页和声明页的背面留白。
- 摘要及各类目录分别从新纸的正面开始。
- 空白背页不显示页眉、页码，也不计入罗马页码。
- 正文从右页开始。后续各章另起一页，不强制从右页开始。

## 写作

初次使用 Typst 可阅读 [面向 Word 用户的 Typst 快速入门向导](https://typst-doc-cn.github.io/guide/word.html)。

### 文档结构

在 [template/thesis.typ](template/thesis.typ) 中配置 `documentclass(...)`，得到 `thesis` 接口。
用 `#show: thesis.doc` 应用全文样式，再组织封面、前置部分和正文：

```typst
#show: thesis.doc
#(thesis.cover)()
#(thesis.declaration)()

#(thesis.frontmatter)[
  #(thesis.abstract)(keywords: ("关键词一", "关键词二", "关键词三"))[中文摘要。]
  #(thesis.abstract-en)(keywords: ("Keyword One", "Keyword Two", "Keyword Three"))[English abstract.]
  #(thesis.contents)()
]

#(thesis.mainmatter)[
  = 绪论
  正文内容。

  #(thesis.acknowledgements)[致谢内容。]
  #(thesis.bibliography)(bibliography("ref.bib"))
]
```

按需添加以下内容：

- **图表目录**：在 `frontmatter` 中调用 `#(thesis.figure-list)()`、`#(thesis.table-list)()`。
- **附录**：用 `thesis.appendix` 包裹附录内容。
- **成果**：用 `thesis.achievements` 包裹学位期间的成果。
- **声明页**：研究生默认生成，本科可用 `#(thesis.declaration)(enabled: true)` 启用。正式提交时需按学校要求签署。

主目录不收录摘要、图目录等前置部分。

摘要关键词逐项填入 `keywords`，模板自动用中文分号 `；` 或英文分号加空格 `; ` 分隔。

### 图表与交叉引用

```typst
#(thesis.figure)(
  image("figures/workflow.svg", width: 90%),
  caption: [论文生成流程], caption-en: [Thesis workflow], label: <fig:workflow>,
)
见 @fig:workflow。

$ E = m c^2 $ <eq:energy>
见 @eq:energy。
```

- **中文题注**：通过 `caption` 设置，不需要时可省略。
- **英文题注**：通过 `caption-en` 添加，与中文题注共用编号。
- **表格**：用 `thesis.table` 包裹表格，`thesis.three-line-table` 绘制三线表。
- **编号**：图表和公式按章编号，附录使用字母前缀。
- **脚注**：逐页重新编号。
- **引用**：用 `label:` 标记图表，再以 `@标签` 引用。
- **页码引用**：用 `#ref(<fig:workflow>, form: "page")` 引用目标所在页。

在 `thesis.figure` 或 `thesis.table` 中用 `placement` 控制位置：

- `none`（默认）：按源码顺序排版，当前页放不下时整体移至下一页，可能留下空白。
- `auto`：允许浮动到页顶或页底，让后续正文继续填充当前页，适合较大的图表。

图表与题注保持同页。需要保持图表与跨页代码的先后顺序时，保留默认的 `placement: none`。

### 参考文献

在 `ref.bib` 中以 BibTeX 格式录入文献，为每个条目设置唯一的**文献键**。
正文使用 `@文献键` 引用，模板自动生成引用编号。例如：

```bib
@article{shannon1948,
  author = {Shannon, Claude E.},
  title = {A mathematical theory of communication},
  journal = {The Bell System Technical Journal},
  year = {1948},
  langid = {english},
}
```

上例的文献键为 `shannon1948`，正文中写 `@shannon1948` 即可引用该文献。

用 `#(thesis.bibliography)(bibliography("ref.bib"))` 生成文献表，默认只收录已引用的条目。
`ref.bib` 的路径相对 `thesis.typ` 解析。

#### 字段填写

- **作者**：英文姓名按“姓, 名”录入，如 `Shannon, Claude E.`。多位作者之间用 `and` 分隔。
- **题名**：用 `{Typst}`、`{IEEE}` 等写法保护专有名词与缩写的大小写。
- **网页**：使用 `@online` 类型，在 `url` 中填写网址，在 `urldate` 中填写引用日期（如 `2026-11-17`）。

#### 语言字段（可选）

`langid` 是 BibLaTeX 的语言字段。英文条目推荐填写 `langid = {english}`，启用以下大小写规则：

- **题名**：句首大写，如 `A study of RISC-V simulation`。
- **期刊名**：标题式大写，如 `Journal of Computer Science`。

不填写时，保留 `.bib` 中录入的大小写。若录入时已规范，可省略该字段。
“等 / et al.”按条目内容自动识别，不依赖 `langid`。

#### 文献表样式

默认采用按学校规范调整的 GB/T 7714—2015 顺序编码样式：

- 英文作者的姓氏首字母大写，名字缩写不加点，如 `Shannon C E`。
- 作者超过三位时，列出前三位，后接“等”（中文）或 `et al.`（英文）。
- 初版图书不显示版次。

期刊、会议和图书默认按纸本文献著录。若引用在线版本，同时填写 `url` 和 `urldate`：

| 文献类型 | 默认标识 | 在线版本标识 |
| --- | --- | --- |
| 期刊 | `[J]` | `[J/OL]` |
| 会议 | `[C]` | `[C/OL]` |
| 图书 | `[M]` | `[M/OL]` |

- **网页**：使用 `[EB/OL]` 标识，其中 `EB` 表示电子公告，`OL` 表示在线资源。
- **网址与日期**：在线文献显示网址和引用日期。
- **DOI**：在线文献填写 `doi` 时会显示 DOI。如果网址已包含同一个 DOI，就不再重复列出。
  例如，`url = {https://doi.org/10.1234/example}` 和 `doi = {10.1234/example}` 只输出前者。

### 代码

用 `thesis.listing` 为代码添加题注、行号和边框：

````typst
#(thesis.listing)(caption: [代码示例], label: <code:example>)[
  ```c
  int main(void) { return 0; }
  ```
]
````

- 代码按章编号，跨页时题注与末尾代码保持同页。
- 设置 `numbers: false` 隐藏行号。
- 用 `size: 9pt` 调整代码和行号字号，题注字号不变。

### 外文资料

本科外文资料使用以下接口，均接受内容块：

- `thesis.translation-original`：生成原文标题页，原文页面不设页眉、页脚和页边距。
- `thesis.translation`：生成译文标题，小节从 `==` 开始，小节、图表和公式独立编号。

原文页面可用 `image("figures/original.pdf", width: 100%, height: 100%, fit: "contain")` 整页放置。

### 版式依据

- **研究生**：依据学校撰写规范和四类封面、扉页样例，正文采用小四号字、固定 20 磅行距。
- **本科**：参考 `thesisuestc` 的字号与间距。

替换字体可能改变字形与分页，提交前请核对排版结果。

## 目录结构

```text
lib.typ          模板入口
typst.toml       包元数据
layouts/         文档与分页布局
pages/           封面、摘要、目录等页面
utils/           字体、编号与通用绘制工具
assets/          校徽与书法校名
template/        论文示例与用户内容
```

## 参考

- 研究生：[**电子科技大学研究生学位论文撰写规范（2022年1月修订）**](https://gr.uestc.edu.cn/xiazai/114/3917)。
- 本科论文格式参考：[thesisuestc](https://github.com/bdebye/thesisuestc)。

## 致谢

感谢 [modern-nju-thesis](https://github.com/nju-lug/modern-nju-thesis) 和
[modern-sjtu-thesis](https://github.com/sjtug/modern-sjtu-thesis) 提供的模板架构参考。

## 许可

- **代码**：采用 [MIT 许可](LICENSE)。
- **引用样式**：[uestc.csl](utils/uestc.csl) 改编自 [SJTU 的 GB/T 7714 样式](https://github.com/sjtug/modern-sjtu-thesis/blob/main/utils/shanghai-jiao-tong-university.csl)，
  保留原作者署名，沿用 [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) 许可。
- **校徽与书法校名**：权利归相关权利人所有，不适用 MIT，详见 [素材许可](assets/README.md)。
