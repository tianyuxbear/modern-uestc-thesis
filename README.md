# modern-uestc-thesis

电子科技大学学位论文 Typst 模板，支持本科、学术硕士/博士、专业硕士/博士，
提供盲审与双面打印模式。

> 社区维护，未经学校官方认证。

![论文预览](thumbnail.png)

## 快速开始

安装 [Typst](https://github.com/typst/typst#installation) **0.15.0+** 和对应平台的[字体](#字体)。
无需 LaTeX 或额外的 Typst 包。

```sh
git clone https://github.com/tianyuxbear/uestc-thesis-typst.git
cd uestc-thesis-typst
typst compile --root . template/thesis.typ
```

示例默认使用 Windows 字体预设。macOS 或 Linux 用户选择对应命令：

```sh
typst compile --root . --input font-set=mac template/thesis.typ
typst compile --root . --input font-set=linux template/thesis.typ
```

将 `compile` 替换为 `watch`，即可在保存修改后自动重新编译。以上命令均在仓库根目录运行；
`--root .` 允许示例导入 `lib.typ` 和仓库内的素材，输出默认为 `template/thesis.pdf`。

写作时只需编辑：

- `template/thesis.typ`：论文配置、个人信息和正文。
- `template/ref.bib`：参考文献。
- `template/figures/`：插图。

## 配置

在 `template/thesis.typ` 开头的 `documentclass(...)` 中配置论文类型、模式和个人信息。
示例默认为学术硕士；以下两表中的选项也可在编译时通过 `--input key=value` 覆盖。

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
| `font-set` | `windows` | `windows`、`mac`、`linux` 或 `auto` |
| `bibliography-style` | `uestc` | 按学校规范调整的 GB/T 7714—2015 顺序编码样式，也可选 Typst 内置样式 |

例如，生成专业博士盲审稿：

```sh
typst compile --root . --input doctype=doctor --input degree=professional --input anonymous=true template/thesis.typ
```

在 `info` 中填写题目、作者、学院、导师和日期。本科及学术学位使用 `major` / `major-en`，
专业学位须填写 `degree-category` / `degree-category-en`；`field: ""` 可隐藏专业学位领域。
合作导师也在 `info` 中填写，最多两位：

```typst
co-supervisors: (
  (name: "王五", title: "副教授", unit: "电子科技大学", city: "成都", en: "Assoc. Prof. Wu Wang"),
),
```

题目自动换行，也可用 `\n` 手动断行。日期接受字符串或 `datetime`。
`secrecy` 填写非 `"公开"` 的值时，会在外封面显示密级。

### 字体

| 预设 | 主要字体 |
| --- | --- |
| `windows` | 宋体、黑体、楷体、华文中宋、Times New Roman、Consolas |
| `mac` | Songti SC、Heiti SC、Kaiti SC、Times New Roman、Menlo |
| `linux` | Noto Serif CJK SC、Noto Sans CJK SC、Liberation Serif、DejaVu Sans Mono |

请安装所选预设中的字体。`auto` 依次尝试各平台常见字体，可能提示部分字体缺失。
也可在 `documentclass(...)` 中通过
`fonts: (song: "Source Han Serif SC", hei: "Source Han Sans SC")` 单独覆盖字体角色。
替代字体可能改变换行。

### 盲审与打印

`anonymous: true` 将封面和扉页替换为匿名封面，并省略声明、致谢、成果页及 PDF 作者信息。
用 `#(thesis.identity)[...]` 包裹个人信息，盲审时会替换为“（匿名评审中隐去）”。
正文、引用和图片中的身份信息需自行检查。

摘要、目录等前置部分使用大写罗马页码，正文从阿拉伯数字 1 开始编号。
默认生成不含空白背页的电子版。`twoside: true` 生成可连续双面打印的版本：封面、扉页和声明背面留白；
摘要、目录、图目录和表目录各从新纸开始，空白背页不显示页眉页码，也不计入罗马页码。
正文从右页开始，各章另起一页，不强制从右页开始。

研究生正文按逻辑页码交替显示页眉：奇数页为章名，偶数页为学校与学位名称，电子版亦如此。
本科仅在双面模式下交替显示。

## 写作

初次使用 Typst 可阅读 [面向 Word 用户的 Typst 快速入门向导](https://typst-doc-cn.github.io/guide/word.html)。

[template/thesis.typ](template/thesis.typ) 是一份以论文形式编排的使用指南，按配置、结构、正文写作、
图表公式、文献引用和提交检查展开，附录提供编号示例与接口速查。可对照源文件与生成的 PDF 阅读。
调用模板函数时使用 `#(thesis.cover)()` 或 `#(thesis.mainmatter)[...]`。
非盲审模式下，研究生默认生成声明页；本科需要时使用 `#(thesis.declaration)(enabled: true)`。

```typst
#(thesis.figure)(
  image("figures/workflow.svg", width: 90%),
  caption: [流程图], caption-en: [Workflow], label: <fig:workflow>,
)
见 @fig:workflow。

$ E = m c^2 $ <eq:energy>
见 @eq:energy。

文献引用示例：@shannon1948。
#(thesis.bibliography)(bibliography("ref.bib"))
```

省略 `caption-en` 即为中文单语标题；双语标题共用一个编号，`label:` 用于交叉引用。
图表和公式按章编号，附录使用字母前缀；脚注逐页重新编号。
引用目标所在页可写为 `#ref(<fig:workflow>, form: "page")`。
参考文献文件路径相对论文文件解析，文献表默认仅收录已引用条目。
英文文献使用 `langid = {english}`，作者按 `Shannon, Claude E.` 录入；题名中的专有名词与缩写用 `{Typst}`、`{IEEE}` 等写法保护大小写。

### 版式依据

研究生版式依据学校发布的撰写规范和四类封面、扉页样例，正文采用小四号字、固定 20 磅行距。
本科版式参考 `thesisuestc`，保留其字号与间距。主目录不收录摘要、图目录等前置部分。
跨平台替代字体可能改变字形与分页，提交前应核对适用规范；正式声明页需按学校要求签署。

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

代码采用 [MIT 许可](LICENSE)。电子科技大学校徽与书法校名的权利归相关权利人所有，
不适用 MIT，详见 [素材许可](assets/README.md)。
引用样式 [uestc.csl](utils/uestc.csl) 改编自 CSL 项目的 GB/T 7714 样式，沿用 [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) 许可。
