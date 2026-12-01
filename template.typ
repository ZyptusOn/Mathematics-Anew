// 《重识数学》教材排版模板
// 风格：简明大方、学术优雅、初学者友好（适合 A4 阅读与打印）

#let c-ink = rgb("#1E242B")
#let c-navy = rgb("#1B4965")
#let c-navy-light = rgb("#2E6F95")
#let c-navy-bg = rgb("#F3F7FA")
#let c-teal = rgb("#1E6F5C")
#let c-teal-bg = rgb("#F2F9F7")
#let c-amber = rgb("#B45309")
#let c-amber-bg = rgb("#FEFBF3")
#let c-rust = rgb("#B84A39")
#let c-rust-bg = rgb("#FDF6F4")
#let c-slate = rgb("#52606D")
#let c-border = rgb("#D8E0E8")
#let c-soft = rgb("#F8FAFC")
#let c-plum = rgb("#6B5B95")
#let c-plum-bg = rgb("#F8F6FB")

// 矩阵转置直体上标（与线性映射 T 区分）
#let tp = math.sans("T")

#let font-serif = ("Libertinus Serif", "Noto Serif SC", "SimSun")
#let font-sans = ("Noto Sans SC", "Microsoft YaHei")
#let font-kai = ("Libertinus Serif", "STKaiti", "KaiTi", "Noto Serif SC")
#let font-mono = ("DejaVu Sans Mono", "Source Code Pro", "Noto Sans SC")
#let font-math = ("New Computer Modern Math", "Noto Serif SC")

// 章节内计数器
#let ch-counter = counter("book-chapter")
#let def-counter = counter("book-def")
#let thm-counter = counter("book-thm")
#let ex-counter = counter("book-ex")
#let fig-counter = counter("book-fig")
#let in-cover = state("book-in-cover", true)

// 重置每章计数器
#let reset-chapter-counters() = {
  def-counter.update(0)
  thm-counter.update(0)
  ex-counter.update(0)
  fig-counter.update(0)
}

// 核心排版配置
#let textbook(
  title: "重识数学",
  authors: ("Gemini 4 Neon", "Gemini 4 Carbon"),
  body,
) = {
  set document(title: title, author: authors)

  set page(
    paper: "a4",
    margin: (top: 26mm, bottom: 25mm, left: 28mm, right: 28mm),
    header: context {
      if not in-cover.get() {
        let ch-heads = query(selector(heading.where(level: 1)).after(here()))
        let starts-chapter = ch-heads.len() > 0 and ch-heads.first().location().page() == here().page()
        if not starts-chapter {
          let prev = query(selector(heading.where(level: 1)).before(here()))
          let cur-title = if prev.len() > 0 { prev.last().body } else { title }
          set text(font: font-sans, size: 8.5pt, fill: c-slate)
          grid(
            columns: (1fr, auto),
            align: (left, right),
            [#title],
            [#cur-title],
          )
          v(-6pt)
          line(length: 100%, stroke: 0.45pt + c-border)
        }
      }
    },
    footer: context {
      if not in-cover.get() {
        set text(font: font-sans, size: 8.5pt, fill: c-slate)
        align(center)[— #counter(page).display() —]
      }
    },
  )

  set text(
    font: font-serif,
    size: 10.5pt,
    fill: c-ink,
    lang: "zh",
    region: "cn",
  )

  set par(
    justify: true,
    leading: 0.78em,
    spacing: 0.95em,
    first-line-indent: (amount: 2em, all: true),
  )

  show math.equation: set text(font: font-math)
  show math.equation.where(block: true): it => {
    v(0.35em)
    it
    v(0.35em)
  }

  // 列表缩进与间距
  set list(indent: 1.2em, body-indent: 0.6em, spacing: 0.68em, marker: text(fill: c-navy)[•])
  set enum(indent: 1.2em, body-indent: 0.6em, spacing: 0.68em)

  // 表格默认样式（学术三线表风格）
  set table(
    stroke: (x, y) => (
      top: if y == 0 { 1.1pt + c-navy } else if y == 1 { 0.7pt + c-navy } else { 0.35pt + c-border },
      bottom: 0.7pt + c-border,
      left: none,
      right: none,
    ),
    inset: (x: 8pt, y: 6pt),
    align: left + horizon,
  )
  show table.cell.where(y: 0): set text(font: font-sans, weight: "semibold", fill: c-navy, size: 9.5pt)
  show table.cell: set par(justify: false)

  // 二级标题（节）
  show heading.where(level: 2): it => {
    v(1.9em, weak: true)
    block(breakable: false, sticky: true, below: 1.05em)[
      #set par(first-line-indent: 0pt)
      #set text(font: font-sans, size: 13.5pt, weight: "bold", fill: c-navy)
      #it.body
      #v(4pt)
      #line(length: 100%, stroke: 0.5pt + c-border)
    ]
  }

  // 三级标题（小节）
  show heading.where(level: 3): it => {
    v(1.55em, weak: true)
    block(breakable: false, sticky: true, below: 0.95em)[
      #set par(first-line-indent: 0pt)
      #set text(font: font-sans, size: 11pt, weight: "semibold", fill: c-ink)
      #box(width: 3pt, height: 9.5pt, fill: c-teal, baseline: 1.2pt)
      #h(5pt)
      #it.body
    ]
  }

  // 目录样式：章级去重粗点线保持通透，节级保留细腻浅灰引导点
  show outline.entry.where(level: 1): set outline.entry(fill: none)
  show outline.entry.where(level: 1): it => {
    v(0.62em, weak: true)
    set text(font: font-sans, weight: "semibold", fill: c-navy, size: 10.2pt)
    it
  }
  show outline.entry.where(level: 2): set outline.entry(
    fill: repeat(gap: 0.32em)[#text(fill: c-slate.lighten(35%))[.]],
  )
  show outline.entry.where(level: 2): it => {
    set text(font: font-serif, fill: c-ink, size: 9.6pt)
    it
  }

  body
}

// 封面页（全出血现代主义极简海报版式：仅保留书名及其外文变体、副标题 + 纯几何主视觉）
#let cover-page(
  title: "重识数学",
  variant: ("MATHEMATICS", "ANEW"),
  subtitle: none,
  art: none,
) = {
  in-cover.update(true)
  let x0 = 73.86pt
  let x1 = 521.42pt
  page(
    paper: "a4",
    margin: 0pt,
    header: none,
    footer: none,
    fill: gradient.linear(rgb("#0A1826"), rgb("#11293E"), angle: 128deg),
  )[
    #set par(first-line-indent: 0pt)
    #if art != none [
      #place(top + left, art)
    ]
    // 顶部包豪斯结构线（左端朱砂短横与极细延伸轴线严格共线居中）
    #place(
      top + left,
      line(
        start: (x0, 88pt),
        end: (x1, 88pt),
        stroke: 0.55pt + rgb("#F4F7FA").transparentize(78%),
      ),
    )
    #place(
      top + left,
      line(
        start: (x0, 88pt),
        end: (x0 + 46pt, 88pt),
        stroke: 3.2pt + rgb("#E25B45"),
      ),
    )
    // 主书名（高对比现代衬线重字重，沉稳恢弘）
    #place(
      top + left,
      dx: x0 - 2pt,
      dy: 114pt,
      text(
        font: ("Noto Serif SC", "STZhongsong", "SimSun"),
        size: 65pt,
        weight: 800,
        fill: rgb("#F5F8FA"),
        tracking: 0.12em,
      )[#title],
    )
    // 书名英文变体（几何无衬线宽字距大写，词间清晰留白）
    #place(
      top + left,
      dx: x0 + 1pt,
      dy: 202pt,
      text(
        font: ("Century Gothic", "Noto Sans SC"),
        size: 10.8pt,
        weight: "bold",
        fill: rgb("#86A7C2"),
        tracking: 0.34em,
      )[#if type(variant) == array { variant.join(h(1.05em)) } else { variant }],
    )
    // 底部中文副标题（位于底部结构细线上方，平衡上下视觉重心）
    #if subtitle != none [
      #place(
        top + left,
        dx: x0,
        dy: 726pt,
        text(
          font: font-kai,
          size: 11.5pt,
          fill: rgb("#9EC0DC"),
          tracking: 0.08em,
        )[#subtitle],
      )
    ]
    // 底部对角呼应结构细线（右端朱砂收尾，与顶距 88pt 严格上下对称）
    #place(
      top + left,
      line(
        start: (x0, 754pt),
        end: (x1, 754pt),
        stroke: 0.55pt + rgb("#F4F7FA").transparentize(80%),
      ),
    )
    #place(
      top + left,
      line(
        start: (x1 - 26pt, 754pt),
        end: (x1, 754pt),
        stroke: 3.0pt + rgb("#E25B45"),
      ),
    )
  ]
  in-cover.update(false)
}

// 章节开篇组件
#let chapter(
  num,
  title,
  subtitle,
  lead: none,
  goals: (),
) = {
  pagebreak(weak: true)
  ch-counter.update(num)
  reset-chapter-counters()

  show heading.where(level: 1): it => {
    block(breakable: false, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(font: font-sans, size: 10.5pt, weight: "semibold", fill: c-teal, tracking: 0.12em)[
        第 #num 章
      ]
      #v(4pt)
      #text(font: font-sans, size: 21pt, weight: "bold", fill: c-navy)[#title]
      #v(5pt)
      #text(font: font-kai, size: 13pt, fill: c-slate)[
        #box(baseline: -3.2pt, line(length: 18pt, stroke: 0.85pt + c-slate.lighten(25%)))
        #h(5pt)#subtitle
      ]
      #v(8pt)
      #grid(
        columns: (42pt, 1fr),
        gutter: 0pt,
        line(length: 100%, stroke: 2.2pt + c-navy),
        line(length: 100%, stroke: 0.6pt + c-border),
      )
    ]
  }

  heading(level: 1)[第 #num 章　#title]

  if lead != none or goals.len() > 0 {
    v(0.7em)
    block(
      width: 100%,
      fill: c-soft,
      stroke: (left: 2.5pt + c-navy, rest: 0.45pt + c-border),
      radius: (right: 3pt),
      inset: (x: 13pt, y: 10pt),
      breakable: false,
    )[
      #set par(first-line-indent: 0pt, leading: 0.78em)
      #if lead != none [
        #text(font: font-sans, size: 9.5pt, weight: "semibold", fill: c-navy)[本章导读]
        #v(3pt)
        #text(size: 9.8pt, fill: c-ink)[#lead]
      ]
      #if goals.len() > 0 [
        #v(6pt)
        #text(font: font-sans, size: 9.5pt, weight: "semibold", fill: c-teal)[学完本章你将理解]
        #v(2pt)
        #set text(size: 9.5pt)
        #for g in goals [
          - #g
        ]
      ]
    ]
  }
  v(0.75em)
}

// 附录/前言等无编号章节
#let unnumbered-chapter(title, subtitle: none, outlined: true) = {
  pagebreak(weak: true)
  show heading.where(level: 1): it => {
    block(breakable: false, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(font: font-sans, size: 20pt, weight: "bold", fill: c-navy)[#title]
      #if subtitle != none [
        #v(4pt)
        #text(font: font-kai, size: 12pt, fill: c-slate)[#subtitle]
      ]
      #v(8pt)
      #grid(
        columns: (42pt, 1fr),
        gutter: 0pt,
        line(length: 100%, stroke: 2.2pt + c-navy),
        line(length: 100%, stroke: 0.6pt + c-border),
      )
    ]
  }
  heading(level: 1, outlined: outlined)[#title]
  v(0.7em)
}

// 节标题辅助函数
#let sec(num, title) = {
  heading(level: 2)[#num　#title]
}

// 定义框
#let definition(title, body, en: none) = {
  def-counter.step()
  v(0.65em, weak: true)
  context {
    let ch = ch-counter.get().first()
    let n = def-counter.get().first()
    block(
      width: 100%,
      fill: c-teal-bg,
      stroke: (left: 2.6pt + c-teal),
      radius: (right: 3pt),
      inset: (x: 12pt, y: 9.5pt),
      breakable: false,
    )[
      #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
      #set list(indent: 0.7em)
      #set enum(indent: 0.7em)
      #grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(font: font-sans, weight: "bold", fill: c-teal, size: 10pt)[
          定义 #ch.#n#if title != none [　#title]
        ],
        if en != none {
          text(font: font-sans, size: 8.5pt, fill: c-slate)[#en]
        },
      )
      #v(4pt)
      #text(size: 10pt)[#body]
    ]
  }
  v(0.68em, weak: true)
}

// 定理 / 命题 / 引理 / 公理框
#let theorem(kind: "定理", title: none, en: none, body) = {
  thm-counter.step()
  v(0.68em, weak: true)
  context {
    let ch = ch-counter.get().first()
    let n = thm-counter.get().first()
    block(
      width: 100%,
      fill: c-navy-bg,
      stroke: (left: 2.6pt + c-navy),
      radius: (right: 3pt),
      inset: (x: 12pt, y: 9.5pt),
      breakable: false,
    )[
      #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
      #set list(indent: 0.7em)
      #set enum(indent: 0.7em)
      #grid(
        columns: (1fr, auto),
        align: (left + horizon, right + horizon),
        text(font: font-sans, weight: "bold", fill: c-navy, size: 10pt)[
          #kind #ch.#n#if title != none [　#title]
        ],
        if en != none {
          text(font: font-sans, size: 8.5pt, fill: c-slate)[#en]
        },
      )
      #v(4pt)
      #text(size: 10pt)[#body]
    ]
  }
  v(0.68em, weak: true)
}

// 直觉解读框
#let intuition(title: "直觉解读", body) = {
  v(0.68em, weak: true)
  block(
    width: 100%,
    fill: c-amber-bg,
    stroke: (left: 2.4pt + c-amber),
    radius: (right: 3pt),
    inset: (x: 12pt, y: 9pt),
    breakable: false,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
    #set list(indent: 0.7em)
    #set enum(indent: 0.7em)
    #text(font: font-sans, weight: "semibold", fill: c-amber, size: 9.8pt)[#title]
    #v(3.5pt)
    #text(size: 9.6pt)[#body]
  ]
  v(0.68em, weak: true)
}

// 易错点 / 避坑提示框（严格保留给高频概念误区与反直觉陷阱）
#let pitfall(title: "初学者避坑指南", body) = {
  v(0.68em, weak: true)
  block(
    width: 100%,
    fill: c-rust-bg,
    stroke: (left: 2.4pt + c-rust),
    radius: (right: 3pt),
    inset: (x: 12pt, y: 9pt),
    breakable: false,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
    #set list(indent: 0.7em)
    #set enum(indent: 0.7em)
    #text(font: font-sans, weight: "semibold", fill: c-rust, size: 9.8pt)[避坑指南 · #title]
    #v(3.5pt)
    #text(size: 9.6pt)[#body]
  ]
  v(0.68em, weak: true)
}

// 中学衔接 · 概念补给站（为中学毕业生零障碍补齐前置工具）
#let bridge(title: "概念补给站", body) = {
  v(0.65em, weak: true)
  block(
    width: 100%,
    fill: rgb("#F5F6FA"),
    stroke: (left: 2.4pt + rgb("#5B6B8A"), rest: 0.4pt + c-border),
    radius: (right: 3pt),
    inset: (x: 12pt, y: 9pt),
    breakable: false,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.62em)
    #set list(indent: 0.7em)
    #set enum(indent: 0.7em)
    #text(font: font-sans, weight: "semibold", fill: rgb("#425475"), size: 9.6pt)[中学衔接 · #title]
    #v(3pt)
    #text(size: 9.5pt)[#body]
  ]
  v(0.65em, weak: true)
}

// 拓展视野 · 选读框（用于初读可跳过的高阶背景与延展讨论）
#let extension(title: "拓展视野", body) = {
  v(0.65em, weak: true)
  block(
    width: 100%,
    fill: c-plum-bg,
    stroke: (left: 2pt + c-plum, rest: 0.4pt + c-border),
    radius: (right: 3pt),
    inset: (x: 12pt, y: 9pt),
    breakable: false,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.62em)
    #set list(indent: 0.7em)
    #set enum(indent: 0.7em)
    #grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(font: font-sans, weight: "semibold", fill: c-plum, size: 9.5pt)[拓展视野 · #title],
      box(
        fill: c-plum.lighten(86%),
        stroke: 0.4pt + c-plum.lighten(45%),
        radius: 2pt,
        inset: (x: 4.5pt, y: 1.5pt),
      )[#text(font: font-sans, size: 7.5pt, weight: "semibold", fill: c-plum)[选读 · 初读可跳过]],
    )
    #v(3pt)
    #text(size: 9.4pt)[#body]
  ]
  v(0.65em, weak: true)
}

// 例题
#let example(title: none, body) = {
  ex-counter.step()
  v(0.85em, weak: true)
  context {
    let ch = ch-counter.get().first()
    let n = ex-counter.get().first()
    block(
      width: 100%,
      stroke: (left: 1.6pt + c-navy-light.lighten(35%)),
      inset: (left: 11pt, top: 3.5pt, bottom: 3.5pt, right: 2pt),
      breakable: false,
    )[
      #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
      #set list(indent: 0.7em)
      #set enum(indent: 0.7em)
      #text(font: font-sans, weight: "semibold", fill: c-navy, size: 10pt)[
        例 #ch.#n#if title != none [　#title]
      ]
      #v(4pt)
      #body
    ]
  }
  v(0.85em, weak: true)
}

// 证明块（去框线留白设计，与例题形成清爽的视觉层次区分）
#let proof(title: "证明思路", body) = {
  v(0.7em, weak: true)
  block(
    width: 100%,
    inset: (left: 4pt, top: 2pt, bottom: 2pt, right: 2pt),
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.62em)
    #set list(indent: 0.7em)
    #set enum(indent: 0.7em)
    #block(breakable: false, sticky: true, below: 3.5pt)[
      #text(font: font-sans, weight: "semibold", fill: c-navy, size: 9.6pt)[▸ #title]
    ]
    #body
    #h(1fr)#text(fill: c-navy)[$square$]
  ]
  v(0.75em, weak: true)
}

// 数学插图包装器
#let mfig(caption: none, content) = {
  fig-counter.step()
  v(0.75em, weak: true)
  context {
    let ch = ch-counter.get().first()
    let n = fig-counter.get().first()
    block(width: 100%, breakable: false)[
      #align(center)[
        #box(
          fill: white,
          stroke: 0.45pt + c-border,
          radius: 4pt,
          inset: 10pt,
        )[#content]
      ]
      #if caption != none [
        #v(5.5pt)
        #align(center)[
          #set par(first-line-indent: 0pt)
          #text(font: font-sans, size: 9pt, fill: c-slate)[
            *图 #ch.#n*　#caption
          ]
        ]
      ]
    ]
  }
  v(0.8em, weak: true)
}

// 本章小结
#let chapter-summary(body) = {
  v(0.9em, weak: true)
  block(
    width: 100%,
    fill: c-soft,
    stroke: 0.6pt + c-border,
    radius: 4pt,
    inset: (x: 13pt, y: 10pt),
    breakable: false,
  )[
    #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.65em)
    #set list(indent: 0.7em)
    #text(font: font-sans, weight: "bold", fill: c-navy, size: 10.5pt)[本章小结与脉络]
    #v(4pt)
    #body
  ]
  v(0.75em, weak: true)
}

// 本章思考与练习（采用题号独立列 + 悬挂缩进 + 充裕题距）
#let exercises(items) = {
  v(0.9em, weak: true)
  block(breakable: false, sticky: true, below: 0.65em)[
    #set par(first-line-indent: 0pt)
    #text(font: font-sans, weight: "bold", fill: c-navy, size: 11.5pt)[思考与练习]
    #v(3pt)
    #line(length: 100%, stroke: 0.5pt + c-border)
  ]
  set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.65em)
  for (i, item) in items.enumerate() [
    #let (tag, q) = item
    #let tag-color = if tag == "基础" { c-teal } else if tag == "进阶" { c-navy } else { c-rust }
    #let badge = box(
      height: 9.6pt,
      fill: tag-color.lighten(88%),
      stroke: 0.45pt + tag-color.lighten(48%),
      radius: 2pt,
      inset: (x: 4.5pt, y: 0pt),
      baseline: -0.9pt,
    )[#align(center + horizon)[#text(
      font: font-sans,
      size: 7.6pt,
      weight: "semibold",
      fill: tag-color,
      top-edge: "bounds",
      bottom-edge: "bounds",
    )[#tag]]]
    #block(breakable: false, below: 0.82em)[
      #enum(
        start: i + 1,
        indent: 0.4em,
        body-indent: 0.5em,
        numbering: n => [*#n.*],
        [#badge#h(4.5pt)#q],
      )
    ]
  ]
}
