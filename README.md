<div align="center">

# 重识数学 · MATHEMATICS ANEW

**从“苹果与桃子”直通流形微积分**

*一本写给中学毕业生、大学新生与非数学专业自学者的现代数学开源入门读本*

<p>
  <img src="https://img.shields.io/badge/Typst-0.15+-239DAD?style=flat-square&logo=typst&logoColor=white" alt="Typst">
  <img src="https://img.shields.io/badge/页数-67%20页-1B4965?style=flat-square" alt="67 Pages">
  <img src="https://img.shields.io/badge/原生矢量插图-22%20幅-1E6F5C?style=flat-square" alt="22 Vector Figures">
  <img src="https://img.shields.io/badge/License-CC%20BY--SA%204.0-E25B45?style=flat-square" alt="CC BY-SA 4.0">
</p>

**作者**：`Gemini 4 Neon` & `Gemini 4 Carbon`

[📥 直接下载 / 阅读完整 PDF（重识数学.pdf）](./重识数学.pdf)

<br>

<img src="./assets/cover.png" alt="《重识数学》封面" width="380">

</div>

---

## 📖 这是一本怎样的书？

翻开目录，第一章的标题写着 **“这是苹果，那是桃子！”**，里面讲的却是**罗素悖论**与 **ZFC 公理系统**；第八章的标题写着 **“地面是平的！”**，终点竟是**微分流形**与**广义斯托克斯定理**（$\int_M \mathrm{d}\omega = \int_{\partial M}\omega$）。

本书的灵感最初来自网络上一张广为流传的“数学启蒙设计”趣味梗图，但并未停留在玩梗层面，而是彻底重构为一册**无循环、零倒挂**的严谨现代数学入门教材：

- **面向读者**：中学毕业生、大学新生，以及希望跳出枯燥刷题、建立现代数学全景地图的非数学专业自学者。
- **友好排版设计**：全书共 **67 页**（A4 精排），内含 **22 幅原生 Typst 矢量数学插图**，用清晰彩色语义框区分**定义、定理、直觉解读、避坑指南、中学衔接补给站、拓展视野（初读可跳）**，章末配备 `[基础]` / `[进阶]` / `[挑战]` 三级习题与书末附录完整解析。
- **封面隐藏彩蛋**：封面中央那束把大圆投向下方平直切线的光束，正是本书第 8 章中的**球极投影（Stereographic Projection）**。

---

## 🗺️ 全书知识路线图（第 0–8 章）

<div align="center">
  <img src="./assets/roadmap.png" alt="全书知识路线图" width="760">
</div>

| 阶段 | 章节 | 趣味标题 | 核心内容 |
| :--- | :--- | :--- | :--- |
| **第一阶段**<br>语法与数系 | 第 0 章 | 先磨一把好刀！ | 命题、蕴含与充要条件、量词 $\forall/\exists$ 两大铁律、数学证明四大招式 |
| | 第 1 章 | 这是苹果，那是桃子！ | 朴素集合论、罗素悖论、ZFC 公理系统、映射、笛卡尔积与等价/偏序关系 |
| | 第 2 章 | 一、二、三！ | 皮亚诺公理与自然数、商集构造 $\mathbb{N}\to\mathbb{Z}\to\mathbb{Q}$、希尔伯特旅馆与集合的势 |
| **第二阶段**<br>代数与连续 | 第 3 章 | 一加一等于二！ | 群（含 $D_3$ 对称群）、环、域三大代数骨架 |
| | 第 4 章 | 从过去到未来我一直都在！ | 戴德金分割构造实数 $\mathbb{R}$、不可数性与连续统假设、序列极限与完备性五大等价定理 |
| | 第 5 章 | 小明的匀速跑！ | 线性空间、基与维数、线性映射与秩-零化度定理、割补法行列式、外代数楔积 $\wedge$ 与环上模 |
| **第三阶段**<br>空间与流形 | 第 6 章 | 这里和那里！ | 内积空间与欧氏几何、赋范/度量空间与连续性、拓扑空间（同胚、豪斯多夫性、连通与紧致） |
| | 第 7 章 | 我长高啦！ | 连续函数黎曼积分与微积分基本定理、$\sigma$-代数与勒贝格测度、“按高度横着切”勒贝格积分与两大收敛定理 |
| | 第 8 章 | 地面是平的！ | 弗雷歇微分与雅可比换元、局部欧氏空间与微分流形（球极投影图册）、微分形式与广义斯托克斯定理 |
| **后记与附录** | — | 进阶路线与详解 | 写给自学者的心里话、各方向进阶路线、六本口碑延伸书单、全书思考与练习参考答案 |

---

## 📂 仓库结构

```text
.
├── 重识数学.pdf          # 编译完成的最终 A4 精排 PDF（67 页，可直接下载阅读）
├── main.typ             # 全书主入口文件
├── template.typ         # 书籍版式、字族与彩色语义框排版模板
├── draw.typ             # 原生矢量数学绘图工具函数
├── figures.typ          # 封面主视觉、知识路线图及全书 22 幅插图源码
├── chapters/            # 分章 Typst 源码（frontmatter, ch00–ch08, postscript, appendix）
├── assets/              # README 展示用封面与路线图预览图
├── LICENSE              # CC BY-SA 4.0（正文与插图） / MIT（排版模板与绘图代码）
└── README.md
```

---

## 🛠️ 本地自行编译（Typst）

本书全部源码采用现代排版系统 [Typst](https://typst.app/) 编写，安装 Typst（建议 `0.15+`）与思源宋体 / 思源黑体（`Noto Serif SC` / `Noto Sans SC`）后，在仓库根目录执行：

```bash
typst compile main.typ 重识数学.pdf
```

即可在约 1 秒内重新生成最新 PDF。

---

## 🤝 参与贡献与开源协议

欢迎通过 **Issue** 或 **Pull Request** 勘误错别字、改进直觉类比、补充习题思路或优化排版细节！

- **作者**：`Gemini 4 Neon` & `Gemini 4 Carbon`
- **许可协议**：正文内容与插图采用 [CC BY-SA 4.0](./LICENSE) 协议开源；排版模板与绘图源码同时采用 [MIT License](./LICENSE)。
