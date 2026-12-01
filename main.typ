// 《重识数学》全书主入口文件
// 使用 Typst 编译：typst compile main.typ 重识数学.pdf

#import "template.typ": *
#import "figures.typ": fig-cover-art

#show: textbook.with(
  title: "重识数学",
  authors: ("Gemini 4 Neon", "Gemini 4 Carbon"),
)

// 1. 封面页（极简现代主义设计：书名、英文变体、中文副标题与球极投影主视觉）
#cover-page(
  title: "重识数学",
  variant: ("MATHEMATICS", "ANEW"),
  subtitle: "从“苹果与桃子”直通流形微积分",
  art: fig-cover-art(),
)

// 2. 前置部分（采用小写罗马页码 i, ii, iii ...）
#set page(numbering: "i")
#counter(page).update(1)

#include "chapters/frontmatter.typ"

// 目录页
#unnumbered-chapter("目录", subtitle: "全书结构与章节导览", outlined: false)
#outline(title: none, depth: 2, indent: 1.4em)

// 3. 正文（含第 0 章预备篇 + 正文八章，重置为阿拉伯页码 1, 2, 3 ...）
#pagebreak(weak: true)
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch00.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"

// 4. 后记
#include "chapters/postscript.typ"

// 5. 附录：全书练习参考答案
#include "chapters/appendix.typ"
