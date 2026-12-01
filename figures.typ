// 《重识数学》全书矢量数学插图库
#import "template.typ": c-ink, c-navy, c-navy-light, c-navy-bg, c-teal, c-teal-bg, c-amber, c-amber-bg, c-rust, c-rust-bg, c-slate, c-border, c-soft, font-sans, font-serif
#import "draw.typ": canvas, lbl, seg, arrow, darrow, mdot, oval, rect-box, node, polyline, curved-arrow, axes

// ============================================================
// 0. 封面全幅现代主义纯几何主视觉（无任何文字标签，纯几何隐喻）
//    核心意象：球极投影（有限圆周 ↔ 平直连续统双射）+ 共切极限圆族（以直代曲）+ 精密测度游标
// ============================================================
#let fig-cover-art() = canvas(595.28, 841.89, {
  let cx = 297.64
  let R = 154.0
  let cy = 504.0
  let ny = cy - R // 350.0（北极去点投影源）
  let sy = cy + R // 658.0（南极平直切空间基准线）
  // 外边界严格锁死在 ±72°（正五边形黄金角 2π/5，半角 36°）的球极投影落点
  let half-span = 2 * R * calc.tan(36deg) // 223.78
  let x0 = cx - half-span // 73.86
  let x1 = cx + half-span // 521.42

  let col-white = rgb("#F5F8FA")
  let col-ice = rgb("#9EC0DC")
  let col-teal = rgb("#38B69E")
  let col-rust = rgb("#E25B45")
  let col-gold = rgb("#EAB354")
  let col-dark = rgb("#0D2134")

  // 1. 极淡建筑学辅助网格（外接正方形、对角线与十字对称轴）
  rect-box(
    cx - R, cy - R, 2 * R, 2 * R,
    fill: none,
    stroke: 0.5pt + col-white.transparentize(88%),
    radius: 0pt,
  )
  seg((cx - R, cy - R), (cx + R, cy + R), stroke: 0.4pt + col-white.transparentize(93%))
  seg((cx + R, cy - R), (cx - R, cy + R), stroke: 0.4pt + col-white.transparentize(93%))
  seg((x0, cy), (x1, cy), stroke: 0.45pt + col-white.transparentize(88%))
  seg((cx, ny - 36), (cx, ny), stroke: 0.45pt + col-white.transparentize(84%))

  // 2. 球极投影光锥微光幕布（北极 N 投向平直切空间 [x0, x1]）
  polyline(
    ((cx, ny), (x0, sy), (x1, sy)),
    stroke: none,
    fill: gradient.linear(
      col-teal.transparentize(87%),
      col-teal.transparentize(97%),
      dir: ttb,
    ),
    closed: true,
  )

  // 3. 主流形圆盘立体微光与两道内嵌共切极限圆（Horocycles：曲率逐级趋向平直切线）
  oval(
    cx, cy, R, R,
    fill: gradient.radial(
      rgb("#1A4665").transparentize(42%),
      rgb("#0B1C2C").transparentize(24%),
      center: (50%, 35%),
    ),
    stroke: none,
  )
  for r-sub in (R * 0.64, R * 0.34) {
    oval(
      cx, sy - r-sub, r-sub, r-sub,
      fill: none,
      stroke: (paint: col-white.transparentize(81%), thickness: 0.65pt, dash: "dashed"),
    )
  }

  // 4. 球极投影射线束（步长 12°：±12°, ±24°, ±36°, ±48°, ±60°, ±72°）
  // 上半圆内部晶体弦线（±84°..±156°）
  for deg in (-156, -144, -132, -120, -108, -96, -84, 84, 96, 108, 120, 132, 144, 156) {
    let rad = deg * calc.pi / 180.0
    let px = cx + R * calc.sin(rad)
    let py = cy + R * calc.cos(rad)
    seg((cx, ny), (px, py), stroke: 0.5pt + col-teal.transparentize(68%))
  }

  // 主投射光束（-72°..+72°，精确落入 [x0, x1]）
  for k in range(-6, 7) {
    let deg = k * 12.0
    let rad = deg * calc.pi / 180.0
    let px = cx + R * calc.sin(rad)
    let py = cy + R * calc.cos(rad)
    let qx = cx + 2 * R * calc.tan(rad / 2.0)
    let fade = calc.abs(k) / 6.0
    // 圆内弦段（青碧色）
    seg(
      (cx, ny),
      (px, py),
      stroke: (
        if k == 0 { 1.15pt + col-gold.transparentize(20%) }
        else { (0.95 - 0.25 * fade) * 1pt + col-teal.transparentize(20% + fade * 26%) }
      ),
    )
    // 圆外延拓至平直切空间（冰蓝透白）
    if k != 0 {
      seg(
        (px, py),
        (qx, sy),
        stroke: (0.85 - 0.2 * fade) * 1pt + col-ice.transparentize(28% + fade * 26%),
      )
    }
  }

  // 5. 切线正下方：精密游标卡尺式测度刻度（干净利落，中央加密、两侧舒展）
  for k in range(-12, 13) {
    let deg = k * 6.0
    let rad = deg * calc.pi / 180.0
    let qx = cx + 2 * R * calc.tan(rad / 2.0)
    let is-major = calc.rem(calc.abs(k), 2) == 0
    if k == 0 {
      seg((qx, sy), (qx, sy + 18), stroke: 1.5pt + col-rust)
    } else if is-major {
      seg((qx, sy), (qx, sy + 12), stroke: 0.85pt + col-ice.transparentize(28%))
    } else {
      seg((qx, sy), (qx, sy + 6), stroke: 0.5pt + col-ice.transparentize(58%))
    }
  }

  // 6. 核心前景主体：大圆轮廓、离散节点、平直切空间基座与南北极焦点
  oval(cx, cy, R, R, fill: none, stroke: 2.2pt + col-white)

  // 圆周等分穿透节点
  for k in range(-12, 13) {
    if k != 0 {
      let deg = k * 12.0
      let rad = deg * calc.pi / 180.0
      let px = cx + R * calc.sin(rad)
      let py = cy + R * calc.cos(rad)
      let is-cone-edge = calc.abs(k) == 6
      mdot(
        (px, py),
        r: if is-cone-edge { 3.0 } else { 2.0 },
        fill: if is-cone-edge { col-white } else { col-teal },
        stroke: 0.85pt + col-dark,
      )
    }
  }

  // 南极平直切空间（全宽刚性白线 + 局部线性化朱砂核心段）
  seg((x0, sy), (x1, sy), stroke: 1.6pt + col-white)
  seg((cx - 92, sy), (cx + 92, sy), stroke: 3.0pt + col-rust)

  // 切线上的双射落点
  for k in range(-6, 7) {
    if k != 0 {
      let deg = k * 12.0
      let rad = deg * calc.pi / 180.0
      let qx = cx + 2 * R * calc.tan(rad / 2.0)
      mdot((qx, sy), r: 2.0, fill: col-white, stroke: 0.7pt + col-dark)
    }
  }

  // 北极去点投影源（金色空心双环：象征 S^1 \ {N}）
  mdot((cx, ny), r: 5.8, fill: col-dark, stroke: 1.6pt + col-gold)
  mdot((cx, ny), r: 2.0, fill: col-gold, stroke: none)

  // 南极切点（弯曲世界与平直切空间的唯一相切核心）
  oval(cx, sy, 10.5, 10.5, fill: col-rust.transparentize(74%), stroke: none)
  mdot((cx, sy), r: 4.8, fill: col-rust, stroke: 1.6pt + col-white)
})

// ============================================================
// 0b. 全书九章知识路线图（第 0–8 章，3×3 左向右 Z 字形无循环递进架构）
// ============================================================
#let fig-roadmap() = canvas(415, 224, {
  let cards = (
    (0, 58, 32, "第0章 逻辑与证明", "量词 · 蕴含 · 证明法", c-teal, c-teal-bg),
    (1, 200, 32, "第1章 分类与集合", "ZFC · 映射 · 关系", c-teal, c-teal-bg),
    (2, 342, 32, "第2章 学会数数", "皮亚诺 · N/Z/Q · 势", c-teal, c-teal-bg),
    (3, 58, 112, "第3章 运算与结构", "群 · 环 · 域", c-navy, c-navy-bg),
    (4, 200, 112, "第4章 连续世界", "实数 · 极限 · 完备性", c-navy, c-navy-bg),
    (5, 342, 112, "第5章 匀速与线性", "线性 · 行列式 · 外代数", c-navy, c-navy-bg),
    (6, 58, 192, "第6章 距离与拓扑", "内积欧氏 · 赋范 · 拓扑", c-amber, c-amber-bg),
    (7, 200, 192, "第7章 测度与积分", "黎曼 · σ-代数 · 勒贝格", c-rust, c-rust-bg),
    (8, 342, 192, "第8章 地面是平的", "微分 · 流形 · 斯托克斯", c-rust, c-rust-bg),
  )

  // 行内左向右箭头
  arrow((110, 32), (148, 32), stroke: 1.15pt + c-teal, head: 4.8)
  arrow((252, 32), (290, 32), stroke: 1.15pt + c-teal, head: 4.8)

  // 第 2 章 → 第 3 章（通道内回折）
  seg((342, 55), (342, 72), stroke: 1.0pt + c-slate)
  seg((342, 72), (58, 72), stroke: 1.0pt + c-slate)
  arrow((58, 72), (58, 89), stroke: 1.0pt + c-slate, head: 4.8)

  arrow((110, 112), (148, 112), stroke: 1.15pt + c-navy, head: 4.8)
  arrow((252, 112), (290, 112), stroke: 1.15pt + c-navy, head: 4.8)

  // 第 5 章 → 第 6 章（偏左出口，避免与 5→8 交叉）
  seg((322, 135), (322, 152), stroke: 1.0pt + c-slate)
  seg((322, 152), (58, 152), stroke: 1.0pt + c-slate)
  arrow((58, 152), (58, 169), stroke: 1.0pt + c-slate, head: 4.8)

  // 第 5 章 → 第 8 章（跨章虚线直连：线性近似 · 楔积）
  seg((358, 135), (358, 163), stroke: (paint: c-navy-light, thickness: 1.0pt, dash: "dashed"))
  arrow((358, 159), (358, 169), stroke: 1.0pt + c-navy-light, head: 4.6)
  lbl(364, 152, "线性近似\n与楔积", anchor: "left", size: 6.9pt, fill: c-navy-light)

  // 第 6 章 → 第 7 章 → 第 8 章
  arrow((110, 192), (148, 192), stroke: 1.15pt + c-amber, head: 4.8)
  arrow((252, 192), (290, 192), stroke: 1.25pt + c-rust, head: 5.0)
  lbl(271, 177, "面积与\n积分基石", size: 6.8pt, fill: c-rust)

  for (id, cx, cy, t1, t2, sc, bg) in cards {
    node(cx, cy, 102, 44, fill: bg, stroke: 0.95pt + sc, radius: 4pt, inset: 3.5pt, [
      #text(weight: "bold", size: 8.1pt, fill: sc)[#t1] \
      #v(1.5pt)
      #text(size: 6.8pt, fill: c-slate)[#t2]
    ])
  }
})

// ============================================================
// 第 1 章插图：1.1 单射、满射、双射对比
// ============================================================
#let fig-ch1-mapping() = canvas(405, 128, {
  let panels = (
    (0, "单射（一对一，不撞车）", c-teal, ((0, 0), (1, 1), (2, 3)), 3, 4),
    (138, "满射（靶点全覆盖）", c-navy, ((0, 0), (1, 0), (2, 1), (3, 2)), 4, 3),
    (276, "双射（完美一一配对）", c-rust, ((0, 0), (1, 1), (2, 2)), 3, 3),
  )
  for (ox, title, col, pairs, nA, nB) in panels {
    lbl(ox + 64, 11, title, size: 8.2pt, fill: col)
    oval(ox + 28, 72, 19, 44, fill: c-soft, stroke: 0.9pt + c-slate)
    oval(ox + 100, 72, 19, 44, fill: c-soft, stroke: 0.9pt + c-slate)
    lbl(ox + 28, 122, $A$, size: 8pt, fill: c-slate)
    lbl(ox + 100, 122, $B$, size: 8pt, fill: c-slate)

    let ysA = if nA == 3 { (48, 72, 96) } else { (42, 62, 82, 102) }
    let ysB = if nB == 3 { (48, 72, 96) } else { (42, 62, 82, 102) }

    for (ia, ib) in pairs {
      arrow((ox + 33, ysA.at(ia)), (ox + 95, ysB.at(ib)), stroke: 1pt + col, head: 4.5)
    }
    for y in ysA { mdot((ox + 28, y), r: 2.8, fill: c-navy) }
    for y in ysB { mdot((ox + 100, y), r: 2.8, fill: col) }
  }
})

// ============================================================
// 第 1 章插图：1.2 笛卡尔积网格 与 等价关系划分
// ============================================================
#let fig-ch1-cartesian() = canvas(390, 132, {
  // 左半：笛卡尔积 A x B
  lbl(95, 10, "笛卡尔积 A × B（有序对网格）", size: 8.3pt, fill: c-navy)
  let xs = (48, 86, 124, 162)
  let ys = (100, 72, 44)
  // 网格辅助线
  for x in xs { seg((x, 34), (x, 110), stroke: 0.45pt + c-border) }
  for y in ys { seg((38, y), (172, y), stroke: 0.45pt + c-border) }
  arrow((34, 112), (178, 112), stroke: 0.8pt + c-slate, head: 4.5)
  arrow((34, 112), (34, 28), stroke: 0.8pt + c-slate, head: 4.5)
  lbl(181, 112, $A$, anchor: "left", size: 8pt, fill: c-slate)
  lbl(34, 22, $B$, anchor: "bottom", size: 8pt, fill: c-slate)

  let a-lbls = ($a_1$, $a_2$, $a_3$, $a_4$)
  let b-lbls = ($b_1$, $b_2$, $b_3$)
  for i in range(4) { lbl(xs.at(i), 121, a-lbls.at(i), size: 7.8pt, fill: c-slate) }
  for j in range(3) { lbl(24, ys.at(j), b-lbls.at(j), size: 7.8pt, fill: c-slate) }
  for i in range(4) {
    for j in range(3) {
      let highlight = (i == 1 and j == 2) or (i == 2 and j == 0)
      mdot((xs.at(i), ys.at(j)), r: if highlight { 3.5 } else { 2.4 }, fill: if highlight { c-rust } else { c-navy })
    }
  }
  lbl(86, 33, $(a_2, b_3)$, size: 7.5pt, fill: c-rust)
  lbl(124, 90, $(a_3, b_1)$, size: 7.5pt, fill: c-rust)

  // 中间分隔线
  seg((200, 18), (200, 122), stroke: (paint: c-border, thickness: 0.6pt, dash: "dashed"))

  // 右半：等价关系将集合切分为互不相交的等价类（3 块，代表模 3 的 3 个剩余类）
  lbl(295, 10, "等价关系 ↔ 集合的“切蛋糕”划分", size: 8.3pt, fill: c-teal)
  rect-box(220, 26, 150, 82, fill: c-soft, stroke: 1.1pt + c-teal, radius: 12pt)
  // 内部切分线（切成不重不漏的 3 块）
  seg((220, 68), (370, 68), stroke: 1pt + c-teal)
  seg((295, 26), (295, 68), stroke: 1pt + c-teal)
  lbl(258, 47, $[0]_3 = {...,0,3,6}$, size: 7.4pt, fill: c-navy)
  lbl(332, 47, $[1]_3 = {...,1,4,7}$, size: 7.4pt, fill: c-teal)
  lbl(295, 88, $[2]_3 = {..., -1, 2, 5, 8, ...}$, size: 7.6pt, fill: c-rust)
  lbl(295, 121, "商集 " + $ZZ \/ 3ZZ = {[0]_3, [1]_3, [2]_3}$ + "（不重不漏）", size: 7.5pt, fill: c-slate)
})

// ============================================================
// 第 2 章插图：2.1 康托尔“之字形”遍历有理数（证明 |Q+| = |N|）
// ============================================================
#let fig-ch2-cantor() = canvas(395, 168, {
  lbl(114, 10, "正有理数的康托尔之字形排队", size: 8.5pt, fill: c-navy)
  let cols = (38, 76, 114, 152, 190)
  let rows = (35, 62, 89, 116, 143)

  // 严格按 p + q 从小到大往返的 5x5 之字形箭头路径（完整覆盖 p + q <= 6）
  let path-idx = (
    (0, 0),
    (1, 0), (0, 1),
    (0, 2), (1, 1), (2, 0),
    (3, 0), (2, 1), (1, 2), (0, 3),
    (0, 4), (1, 3), (2, 2), (3, 1), (4, 0),
  )
  for k in range(path-idx.len() - 1) {
    let (c1, r1) = path-idx.at(k)
    let (c2, r2) = path-idx.at(k + 1)
    let p1 = (cols.at(c1), rows.at(r1))
    let p2 = (cols.at(c2), rows.at(r2))
    let dx = p2.at(0) - p1.at(0)
    let dy = p2.at(1) - p1.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    let q1 = (p1.at(0) + dx / d * 10.5, p1.at(1) + dy / d * 9.5)
    let q2 = (p2.at(0) - dx / d * 10.5, p2.at(1) - dy / d * 9.5)
    arrow(q1, q2, stroke: 0.95pt + c-teal, head: 4.1)
  }

  for r in range(5) {
    for c in range(5) {
      let num = c + 1
      let den = r + 1
      let dup = calc.gcd(num, den) > 1
      let x = cols.at(c)
      let y = rows.at(r)
      rect-box(x - 11.5, y - 8.5, 23, 17,
        fill: if dup { c-rust-bg } else { c-navy-bg },
        stroke: if dup { (paint: c-rust, thickness: 0.7pt, dash: "dashed") } else { 0.8pt + c-navy },
        radius: 3pt,
        body: text(size: 7.5pt, fill: if dup { c-rust } else { c-navy })[$#num \/ #den$],
      )
    }
  }
  lbl(212, 35, $dots.c$, size: 9pt, fill: c-slate)
  lbl(38, 160, $dots.v$, size: 9pt, fill: c-slate)

  // 右侧说明框
  node(314, 89, 152, 114, fill: c-soft, stroke: 0.7pt + c-border, radius: 5pt, inset: 7.5pt, [
    #set par(leading: 0.78em)
    #align(left)[
      #text(weight: "bold", size: 8.2pt, fill: c-navy)[如何给分数“编号”？] \
      #v(3pt)
      #text(size: 7.4pt, fill: c-ink)[
        1. 按 $p+q$ 从小到大斜线往返走； \
        2. 虚线框为可约分数（如 $2/2, 2/4$），遇到直接跳过； \
        3. 依次排成：$1, 2, 1/2, 1/3, 3, 4, 3/2, 2/3, 1/4, 1/5, 5, dots$ \
        4. 每个正有理数都获唯一编号！
      ]
    ]
  ])
})

// ============================================================
// 第 2 章插图：2.2 皮亚诺后继链与数系扩张阶梯
// ============================================================
#let fig-ch2-numbers() = canvas(400, 128, {
  // 上半：皮亚诺后继链
  lbl(200, 10, "皮亚诺公理：从 0 与“下一个（后继 S）”多米诺骨牌式生成自然数", size: 8.2pt, fill: c-navy)
  let pxs = (48, 120, 192, 264, 336)
  let plbls = ($0$, $S(0)=1$, $S(1)=2$, $S(2)=3$, $dots.c$)
  for i in range(5) {
    node(pxs.at(i), 38, 48, 22, fill: if i == 0 { c-teal-bg } else { c-navy-bg }, stroke: 0.85pt + if i == 0 { c-teal } else { c-navy }, radius: 11pt, [#text(size: 8pt)[#plbls.at(i)]])
    if i < 4 {
      arrow((pxs.at(i) + 25, 38), (pxs.at(i + 1) - 25, 38), stroke: 1pt + c-teal, head: 4.5)
      lbl((pxs.at(i) + pxs.at(i + 1)) / 2, 27, $S$, size: 7.5pt, fill: c-teal)
    }
  }

  // 下半：数系扩张
  let stages = (
    (68, 96, 92, 36, $NN$, "自然数", "计数与加法", c-teal, c-teal-bg),
    (200, 96, 98, 36, $ZZ$, "整数", "解 x + a = b", c-navy, c-navy-bg),
    (332, 96, 104, 36, $QQ$, "有理数", "解 a x = b (a≠0)", c-rust, c-rust-bg),
  )
  for (cx, cy, w, h, sym, nm, desc, col, bg) in stages {
    node(cx, cy, w, h, fill: bg, stroke: 0.9pt + col, radius: 4pt, [
      #text(weight: "bold", size: 8.6pt, fill: col)[#sym（#nm）] \
      #text(size: 7.2pt, fill: c-slate)[#desc]
    ])
  }
  arrow((115, 96), (150, 96), stroke: 1.1pt + c-navy, head: 4.8)
  lbl(132, 85, "引入负数", size: 7pt, fill: c-slate)
  arrow((250, 96), (279, 96), stroke: 1.1pt + c-rust, head: 4.8)
  lbl(264, 85, "引入分数", size: 7pt, fill: c-slate)
})

// ============================================================
// 第 3 章插图：3.1 正三角形对称群 D_3（直观看到 rs ≠ sr）
// ============================================================
#let fig-ch3-d3() = canvas(400, 152, {
  let draw-tri(cx, cy, r, v1, v2, v3, col: c-navy, show-axis: false) = {
    let p1 = (cx, cy - r)
    let p2 = (cx - r * 0.866, cy + r * 0.5)
    let p3 = (cx + r * 0.866, cy + r * 0.5)
    if show-axis {
      seg((cx, cy - r - 6), (cx, cy + r * 0.5 + 8), stroke: (paint: c-amber, thickness: 0.75pt, dash: "dashed"))
    }
    polyline((p1, p2, p3), stroke: 1.2pt + col, fill: col.lighten(92%), closed: true)
    mdot(p1, r: 2.5, fill: col)
    mdot(p2, r: 2.5, fill: col)
    mdot(p3, r: 2.5, fill: col)
    lbl(p1.at(0), p1.at(1) - 8, v1, size: 7.8pt, fill: col)
    lbl(p2.at(0) - 8, p2.at(1) + 5, v2, size: 7.8pt, fill: col)
    lbl(p3.at(0) + 8, p3.at(1) + 5, v3, size: 7.8pt, fill: col)
  }

  // 上排：先旋转 r（逆时针 120°），再沿固定竖直中轴线左右翻转 s -> s ∘ r
  lbl(200, 9, [为什么“运算顺序”很重要？—— 正三角形对称群 $D_3$（非交换群）], size: 8.3pt, fill: c-navy)
  draw-tri(56, 54, 20, "1", "2", "3", col: c-slate)
  arrow((84, 52), (136, 52), stroke: 1pt + c-teal, head: 4.5)
  lbl(110, 41, [旋转 $r$ ($120 degree$)], size: 7.3pt, fill: c-teal)
  draw-tri(170, 54, 20, "3", "1", "2", col: c-teal, show-axis: true)
  arrow((198, 52), (250, 52), stroke: 1pt + c-navy, head: 4.5)
  lbl(224, 41, [竖轴翻转 $s$], size: 7.3pt, fill: c-navy)
  draw-tri(284, 54, 20, "3", "2", "1", col: c-navy, show-axis: true)
  lbl(350, 52, [结果：$s compose r$], size: 8pt, fill: c-navy)

  // 下排：先沿固定竖直中轴线左右翻转 s，再旋转 r -> r ∘ s
  draw-tri(56, 120, 20, "1", "2", "3", col: c-slate, show-axis: true)
  arrow((84, 118), (136, 118), stroke: 1pt + c-navy, head: 4.5)
  lbl(110, 107, [竖轴翻转 $s$], size: 7.3pt, fill: c-navy)
  draw-tri(170, 120, 20, "1", "3", "2", col: c-navy, show-axis: true)
  arrow((198, 118), (250, 118), stroke: 1pt + c-rust, head: 4.5)
  lbl(224, 107, [旋转 $r$ ($120 degree$)], size: 7.3pt, fill: c-rust)
  draw-tri(284, 120, 20, "2", "1", "3", col: c-rust)
  lbl(350, 118, [结果：$r compose s$], size: 8pt, fill: c-rust)

  // 右侧不等号对比
  darrow((350, 64), (350, 106), stroke: (paint: c-rust, thickness: 0.9pt, dash: "dashed"), head: 4)
  lbl(376, 85, $s r != r s$, size: 8.5pt, fill: c-rust)
})

// ============================================================
// 第 3 章插图：3.2 代数结构层级图（群 → 环 → 域）
// ============================================================
#let fig-ch3-algebra-hierarchy() = canvas(405, 112, {
  let items = (
    (46, 58, 72, 46, "集合 + 运算", "满足封闭性", c-slate, c-soft),
    (142, 58, 76, 46, "群 (G, *)", "结合 · 单位元\n逆元", c-teal, c-teal-bg),
    (244, 58, 84, 46, "环 (R, +, ×)", "加为交换群\n乘结合+分配律", c-navy, c-navy-bg),
    (352, 58, 84, 46, "域 (F, +, ×)", "非零元皆有\n乘法逆元（可除）", c-rust, c-rust-bg),
  )
  for (cx, cy, w, h, t1, t2, col, bg) in items {
    node(cx, cy, w, h, fill: bg, stroke: 0.95pt + col, radius: 4pt, [
      #text(weight: "bold", size: 8.2pt, fill: col)[#t1] \
      #v(2pt)
      #text(size: 7pt, fill: c-ink)[#t2]
    ])
  }
  arrow((83, 58), (103, 58), stroke: 1.1pt + c-teal, head: 4.5)
  arrow((181, 58), (201, 58), stroke: 1.1pt + c-navy, head: 4.5)
  arrow((287, 58), (309, 58), stroke: 1.1pt + c-rust, head: 4.5)

  lbl(142, 18, "例子：" + $(ZZ, +), D_3$, size: 7.4pt, fill: c-teal)
  lbl(244, 18, "例子：" + $ZZ, RR[x], M_n (RR)$, size: 7.4pt, fill: c-navy)
  lbl(352, 18, "例子：" + $QQ, RR, CC, FF_p$, size: 7.4pt, fill: c-rust)
  lbl(202, 100, "越往右，运算规则越丰富，可做的代数操作越自由（加 → 减 → 乘 → 除）", size: 7.8pt, fill: c-slate)
})

// ============================================================
// 第 4 章插图：4.1 戴德金分割填补有理数轴上的“裂缝” √2
// ============================================================
#let fig-ch4-dedekind() = canvas(395, 98, {
  lbl(198, 11, "戴德金分割：用有理数集的两半（A, B）精准“夹出”无理数 " + $sqrt(2)$, size: 8.3pt, fill: c-navy)
  // 数轴左半 A (teal) 与 右半 B (rust)
  seg((28, 56), (194, 56), stroke: 3.2pt + c-teal)
  arrow((204, 56), (368, 56), stroke: 3.2pt + c-rust, head: 6.5)

  // 中间空洞 √2
  mdot((199, 56), r: 4.5, fill: white, stroke: 1.8pt + c-navy)
  seg((199, 26), (199, 48), stroke: (paint: c-navy, thickness: 1pt, dash: "dashed"))
  lbl(199, 76, "裂缝 " + $sqrt(2) in.not QQ$, size: 8.2pt, fill: c-navy)

  // 刻度
  let ticks = ((65, $1$), (120, $1.3$), (168, $1.41$), (234, $1.42$), (295, $1.5$), (340, $2$))
  for (tx, tl) in ticks {
    seg((tx, 52), (tx, 60), stroke: 0.9pt + c-ink)
    lbl(tx, 68, tl, size: 7.4pt, fill: c-slate)
  }

  // 集合标签
  lbl(105, 37, "下组 " + $A = {q in QQ : q <= 0 "或" q^2 < 2}$, size: 7.8pt, fill: c-teal)
  lbl(295, 37, "上组 " + $B = {q in QQ : q > 0 "且" q^2 > 2}$, size: 7.8pt, fill: c-rust)
})

// ============================================================
// 第 4 章插图：4.2 序列极限的 ε-N 管道图
// ============================================================
#let fig-ch4-epsilon-n() = canvas(395, 138, {
  axes(38, 112, -10, 330, -8, 92, xlabel: $n$, ylabel: $a_n$)

  // 极限线 L 与 ε 管道
  let yL = 56
  let eps = 16
  rect-box(39, yL - eps, 322, 2 * eps, fill: c-teal-bg.transparentize(25%), stroke: none, radius: 0pt)
  seg((38, yL), (360, yL), stroke: (paint: c-navy, thickness: 1pt, dash: "dashed"))
  seg((38, yL - eps), (360, yL - eps), stroke: (paint: c-teal, thickness: 0.75pt, dash: "dotted"))
  seg((38, yL + eps), (360, yL + eps), stroke: (paint: c-teal, thickness: 0.75pt, dash: "dotted"))

  lbl(33, yL, $L$, anchor: "right", size: 8.2pt, fill: c-navy)
  lbl(33, yL - eps, $L+epsilon$, anchor: "right", size: 7.5pt, fill: c-teal)
  lbl(33, yL + eps, $L-epsilon$, anchor: "right", size: 7.5pt, fill: c-teal)

  // 阈值 N
  let xN = 178
  seg((xN, 22), (xN, 112), stroke: (paint: c-rust, thickness: 1pt, dash: "dashed"))
  lbl(xN, 122, $N$, size: 8.5pt, fill: c-rust)
  lbl(270, 26, "对所有 " + $n > N$ + "，点全被关在 " + $epsilon$ + "-管道内", size: 7.6pt, fill: c-teal)

  // 序列点 a_n = L + 42 * (-1)^n / n^0.65
  for k in range(1, 16) {
    let x = 44 + k * 20
    let amp = 46 * calc.pow(k, -0.72)
    let sign = if calc.rem(k, 2) == 0 { 1 } else { -1 }
    let y = yL - sign * amp
    let inside = x > xN
    mdot((x, y), r: 2.8, fill: if inside { c-teal } else { c-rust })
  }
})

// ============================================================
// 第 4 章插图：4.3 实数完备性五大等价定理循环图
// ============================================================
#let fig-ch4-completeness() = canvas(390, 134, {
  let pts = (
    (195, 20, "确界原理", "有界非空必有上/下确界"),
    (326, 54, "单调有界定理", "单调且有界必收敛"),
    (284, 114, "闭区间套定理", "套叠闭区间交于一点"),
    (106, 114, "Bolzano-Weierstrass", "有界数列必有收敛子列"),
    (64, 54, "Cauchy 收敛准则", "柯西列必有极限"),
  )
  // 循环箭头（干净连接边框外沿）
  arrow((253, 24), (288, 37), stroke: 1.1pt + c-navy, head: 4.8)
  arrow((320, 71), (303, 96), stroke: 1.1pt + c-navy, head: 4.8)
  arrow((226, 114), (165, 114), stroke: 1.1pt + c-navy, head: 4.8)
  arrow((88, 96), (71, 71), stroke: 1.1pt + c-navy, head: 4.8)
  arrow((102, 37), (137, 24), stroke: 1.1pt + c-navy, head: 4.8)

  lbl(195, 67, "彼此逻辑等价\n刻画同一件事：\n实数轴“毫无缝隙”", size: 7.6pt, fill: c-teal)

  for (cx, cy, t1, t2) in pts {
    node(cx, cy, 112, 30, fill: c-navy-bg, stroke: 0.9pt + c-navy, radius: 4pt, [
      #text(weight: "bold", size: 7.7pt, fill: c-navy)[#t1] \
      #text(size: 6.7pt, fill: c-slate)[#t2]
    ])
  }
})

// ============================================================
// 第 5 章插图：5.1 线性映射的几何本质（保持网格平行与原点不动）
// ============================================================
#let fig-ch5-linear-map() = canvas(400, 146, {
  // 左图：标准正交网格
  lbl(82, 10, "原空间 " + $RR^2$ + "（标准网格）", size: 8.2pt, fill: c-navy)
  let ox1 = 54
  let oy1 = 108
  let u = 26
  for k in range(0, 4) {
    seg((ox1 + k * u, oy1), (ox1 + k * u, oy1 - 2.6 * u), stroke: 0.5pt + c-border)
  }
  for k in range(0, 3) {
    seg((ox1, oy1 - k * u), (ox1 + 3.2 * u, oy1 - k * u), stroke: 0.5pt + c-border)
  }
  // 单位正方形着色
  polyline(((ox1, oy1), (ox1 + u, oy1), (ox1 + u, oy1 - u), (ox1, oy1 - u)), fill: c-teal-bg, stroke: none, closed: true)
  arrow((ox1, oy1), (ox1 + u, oy1), stroke: 1.6pt + c-teal, head: 5)
  arrow((ox1, oy1), (ox1, oy1 - u), stroke: 1.6pt + c-rust, head: 5)
  mdot((ox1, oy1), r: 2.6, fill: c-ink)
  lbl(ox1 + u / 2, oy1 + 11, $bold(e)_1$, size: 8.2pt, fill: c-teal)
  lbl(ox1 - 11, oy1 - u / 2, $bold(e)_2$, size: 8.2pt, fill: c-rust)
  lbl(ox1 - 8, oy1 + 10, $O$, size: 7.5pt, fill: c-slate)

  // 中间映射箭头
  curved-arrow((158, 74), (195, 58), (232, 74), stroke: 1.3pt + c-navy, head: 5.5)
  lbl(195, 52, "线性映射 " + $T$, size: 8.4pt, fill: c-navy)
  lbl(195, 88, "直线仍为直线\n平行仍保持平行\n原点仍在原点", size: 7.2pt, fill: c-slate)

  // 右图：变换后的平行四边形网格 T(e1)=(30, -8), T(e2)=(14, -26)
  lbl(316, 10, "像空间（拉伸 + 错切后的网格）", size: 8.2pt, fill: c-navy)
  let ox2 = 252
  let oy2 = 116
  let v1 = (30, -8)
  let v2 = (14, -26)
  for i in range(0, 4) {
    let p0 = (ox2 + i * v1.at(0), oy2 + i * v1.at(1))
    let p1 = (p0.at(0) + 2.3 * v2.at(0), p0.at(1) + 2.3 * v2.at(1))
    seg(p0, p1, stroke: 0.5pt + c-border)
  }
  for j in range(0, 3) {
    let p0 = (ox2 + j * v2.at(0), oy2 + j * v2.at(1))
    let p1 = (p0.at(0) + 3.1 * v1.at(0), p0.at(1) + 3.1 * v1.at(1))
    seg(p0, p1, stroke: 0.5pt + c-border)
  }
  let q0 = (ox2, oy2)
  let q1 = (ox2 + v1.at(0), oy2 + v1.at(1))
  let q2 = (ox2 + v1.at(0) + v2.at(0), oy2 + v1.at(1) + v2.at(1))
  let q3 = (ox2 + v2.at(0), oy2 + v2.at(1))
  polyline((q0, q1, q2, q3), fill: c-teal-bg, stroke: none, closed: true)
  arrow(q0, q1, stroke: 1.6pt + c-teal, head: 5)
  arrow(q0, q3, stroke: 1.6pt + c-rust, head: 5)
  mdot(q0, r: 2.6, fill: c-ink)
  lbl(q1.at(0) + 12, q1.at(1) + 8, $T(bold(e)_1)$, size: 7.8pt, fill: c-teal)
  lbl(q3.at(0) - 16, q3.at(1) - 4, $T(bold(e)_2)$, size: 7.8pt, fill: c-rust)
})

// ============================================================
// 第 5 章插图：5.2 线性空间、模与代数的结构关系
// ============================================================
#let fig-ch5-mod-vec-alg() = canvas(405, 114, {
  node(65, 58, 116, 58, fill: c-soft, stroke: 1pt + c-slate, radius: 5pt, inset: 6pt, [
    #text(weight: "bold", size: 8.4pt, fill: c-ink)[模 ($R$-Module)] \
    #v(2pt)
    #text(size: 7.2pt, fill: c-slate)[标量放宽为一般*环* $R$ \ 例：整数系数组合、$ZZ \/ 6ZZ$]
  ])
  node(203, 58, 120, 58, fill: c-navy-bg, stroke: 1.1pt + c-navy, radius: 5pt, inset: 6pt, [
    #text(weight: "bold", size: 8.4pt, fill: c-navy)[线性空间 (Vector Space)] \
    #v(2pt)
    #text(size: 7.2pt, fill: c-ink)[标量来自*域* $F$（非零可除） \ 拥有规整的基与维数]
  ])
  node(341, 58, 114, 58, fill: c-teal-bg, stroke: 1.1pt + c-teal, radius: 5pt, inset: 6pt, [
    #text(weight: "bold", size: 8.4pt, fill: c-teal)[代数 (Algebra)] \
    #v(2pt)
    #text(size: 7.2pt, fill: c-ink)[向量之间也能*相乘* \ 例：矩阵、李代数、外代数 $and$]
  ])
  darrow((124, 58), (142, 58), stroke: 1.05pt + c-navy, head: 4.4)
  lbl(133, 21, "环 ↔ 域", size: 7.3pt, fill: c-navy)
  arrow((264, 58), (282, 58), stroke: 1.1pt + c-teal, head: 4.8)
  lbl(273, 21, "添向量乘法", size: 7.3pt, fill: c-teal)
  lbl(202, 102, "以线性空间为枢纽：标量退回一般环即得“模”，添上双线性乘法即得“代数”", size: 7.6pt, fill: c-slate)
})

// ============================================================
// 第 6 章插图：6.1 内积与正交投影 + 三种范数的单位球
// ============================================================
#let fig-ch6-inner-and-balls() = canvas(405, 134, {
  // 左半：内积与正交投影
  lbl(98, 10, "内积空间：长度、夹角与正交投影", size: 8.2pt, fill: c-navy)
  let o = (30, 106)
  let v = (162, 106)
  let u = (112, 38)
  let p = (112, 106)
  arrow(o, v, stroke: 1.3pt + c-slate, head: 5)
  arrow(o, u, stroke: 1.5pt + c-navy, head: 5)
  arrow(o, p, stroke: 2pt + c-teal, head: 5)
  seg(u, p, stroke: (paint: c-rust, thickness: 1pt, dash: "dashed"))
  // 直角符号
  polyline(((112, 98), (104, 98), (104, 106)), stroke: 0.8pt + c-rust)
  lbl(64, 65, $bold(u)$, size: 8.6pt, fill: c-navy)
  lbl(166, 106, $bold(v)$, anchor: "left", size: 8.6pt, fill: c-slate)
  lbl(72, 118, $op("proj")_(bold(v)) (bold(u))$, size: 7.8pt, fill: c-teal)
  lbl(117, 72, $bold(u) - op("proj")_(bold(v)) (bold(u))$, anchor: "left", size: 7.3pt, fill: c-rust)
  lbl(54, 95, $theta$, size: 8pt, fill: c-amber)

  seg((204, 18), (204, 126), stroke: (paint: c-border, thickness: 0.6pt, dash: "dashed"))

  // 右半：L1, L2, L∞ 单位球
  lbl(306, 10, "换一种“尺子”（范数），圆就变了形状", size: 8.2pt, fill: c-navy)
  let cx = 298
  let cy = 74
  let r = 38
  // 坐标轴
  arrow((cx - 52, cy), (cx + 54, cy), stroke: 0.7pt + c-slate, head: 4)
  arrow((cx, cy + 48), (cx, cy - 48), stroke: 0.7pt + c-slate, head: 4)
  // L∞ 正方形
  rect-box(cx - r, cy - r, 2 * r, 2 * r, fill: none, stroke: (paint: c-amber, thickness: 1.1pt, dash: "dashed"), radius: 0pt)
  // L2 圆
  oval(cx, cy, r, r, fill: c-navy-bg.transparentize(45%), stroke: 1.3pt + c-navy)
  // L1 菱形
  polyline(((cx, cy - r), (cx + r, cy), (cx, cy + r), (cx - r, cy)), stroke: 1.3pt + c-teal, fill: c-teal-bg.transparentize(45%), closed: true)

  // 图例
  lbl(355, 42, $L^infinity$ + " 方形", anchor: "left", size: 7.4pt, fill: c-amber)
  lbl(355, 60, $L^2$ + " 欧氏圆", anchor: "left", size: 7.4pt, fill: c-navy)
  lbl(355, 78, $L^1$ + " 菱形", anchor: "left", size: 7.4pt, fill: c-teal)
  lbl(cx + r + 4, cy + 7, $1$, anchor: "top-left", size: 7.2pt, fill: c-slate)
})

// ============================================================
// 第 7 章插图：7.1 变上限积分与微积分基本定理的面积微元直觉
// ============================================================
#let fig-ch7-ftc() = canvas(405, 134, {
  let ox = 28
  let oy = 112
  let f(t) = 26 + 38 * calc.sin(t * 2.4 + 0.3) + 14 * t

  // 累积面积区 [a, x]
  let xa = 24.0
  let xx = 128.0
  let xh = 156.0
  let xb = 194.0

  let area-pts = ((ox + xa, oy),)
  for i in range(0, 41) {
    let u = xa + (xx - xa) * (i / 40)
    let t = (u - xa) / (xb - xa)
    area-pts.push((ox + u, oy - f(t)))
  }
  area-pts.push((ox + xx, oy))
  polyline(area-pts, stroke: none, fill: c-teal-bg, closed: true)

  // 新增微元窄条 [x, x + h]
  let tx = (xx - xa) / (xb - xa)
  let fx = f(tx)
  rect-box(
    ox + xx, oy - fx, xh - xx, fx,
    fill: rgb("#FDE68A").transparentize(25%),
    stroke: (paint: c-rust, thickness: 0.95pt, dash: "dashed"),
    radius: 0pt,
  )

  // 完整曲线 y = f(t)
  let curve-pts = ()
  for i in range(0, 61) {
    let u = 10.0 + 196.0 * (i / 60)
    let t = (u - xa) / (xb - xa)
    curve-pts.push((ox + u, oy - f(t)))
  }
  polyline(curve-pts, stroke: 1.6pt + c-navy)
  seg((ox + xa, oy), (ox + xa, oy - f(0)), stroke: 0.8pt + c-teal)
  seg((ox + xx, oy), (ox + xx, oy - fx), stroke: 1.0pt + c-teal)

  axes(ox, oy, -6, 214, -6, 94, xlabel: $t$, ylabel: $y$)
  lbl(ox + xa, oy + 10, $a$, size: 8pt, fill: c-ink)
  lbl(ox + xx - 2, oy + 10, $x$, size: 8pt, fill: c-ink)
  lbl(ox + xh + 4, oy + 10, $x + h$, size: 8pt, fill: c-rust)
  lbl(ox + 76, oy - 24, $Phi(x)$, size: 8.6pt, fill: c-teal)
  lbl(ox + (xx + xh) / 2, oy - fx / 2, $Delta Phi$, size: 7.5pt, fill: c-rust)
  lbl(ox + 188, oy - f(0.84) - 9, $y = f(t)$, size: 8pt, fill: c-navy)

  // 右侧直觉推导卡片（留足上下内边距）
  rect-box(256, 12, 140, 108, fill: c-soft, stroke: 0.75pt + c-border, radius: 4pt, inset: (x: 8pt, y: 7pt), body: [
    #align(left)[
      #text(weight: "bold", size: 8pt, fill: c-navy)[面积增长率 = 当前高度！] \
      #v(3.5pt)
      #text(size: 7.2pt, fill: c-ink)[
        1. 累积面积 $Phi(x) = integral_a^x f(t) dif t$ \
        2. 往右微推 $h$，新增窄条： \
        #h(8pt)$Delta Phi approx f(x) dot.c h$ \
        3. 两边同除以步长 $h -> 0$： \
        #h(8pt)$frac(Phi(x + h) - Phi(x), h) -> f(x)$！
      ]
    ]
  ])
})

// ============================================================
// 第 7 章插图：7.2 黎曼积分（竖切）vs 勒贝格积分（横切）
// ============================================================
#let fig-ch6-riemann-lebesgue() = canvas(405, 152, {
  // 双峰曲线：左峰约 80，中谷约 28，右峰约 64，使高度 y_k = 44 横切出两段分离的水平集 E_k
  let fval(t) = 14 + 66 * calc.exp(-calc.pow((t - 0.28) / 0.17, 2)) + 50 * calc.exp(-calc.pow((t - 0.76) / 0.16, 2))

  // 左图：黎曼积分（沿 x 轴竖切）
  lbl(98, 10, "黎曼积分：按位置（x 轴）竖着切", size: 8.4pt, fill: c-navy)
  let ox1 = 26
  let oy1 = 120
  let W = 148
  let n-bars = 9
  for i in range(n-bars) {
    let t = (i + 0.5) / n-bars
    let h = fval(t)
    let bx = ox1 + i * (W / n-bars)
    rect-box(bx, oy1 - h, W / n-bars - 0.6, h, fill: c-navy.lighten(84%), stroke: 0.75pt + c-navy-light, radius: 0pt)
  }
  let pts1 = ()
  for i in range(0, 81) {
    let t = i / 80
    pts1.push((ox1 + t * W, oy1 - fval(t)))
  }
  polyline(pts1, stroke: 1.5pt + c-navy)
  axes(ox1, oy1, -6, W + 14, -6, 94, xlabel: $x$, ylabel: $y$)
  lbl(98, 140, "像逐一数抽屉里的每枚硬币", size: 7.5pt, fill: c-slate)

  // 中间分隔
  seg((202, 16), (202, 144), stroke: (paint: c-border, thickness: 0.6pt, dash: "dashed"))

  // 右图：勒贝格积分（沿 y 轴横切分层，高亮层清晰切出两段不连通底集 E_k）
  lbl(306, 10, "勒贝格积分：按高度（y 轴）横着切", size: 8.4pt, fill: c-teal)
  let ox2 = 230
  let oy2 = 120
  let W2 = 140
  let y-levels = (16, 30, 44, 58, 72)
  for (idx, yl) in y-levels.enumerate() {
    let prev-y = if idx == 0 { 0 } else { y-levels.at(idx - 1) }
    let band-h = yl - prev-y
    let is-hi = (idx == 2)
    let col = if is-hi { rgb("#FDE68A").transparentize(25%) } else { c-teal.lighten(84%) }
    let sc = if is-hi { c-amber } else { c-teal }
    let seg-start = none
    for i in range(0, 161) {
      let t = i / 160
      let inside = fval(t) >= yl
      if inside and seg-start == none { seg-start = t }
      if ((not inside) or i == 160) and seg-start != none {
        let t-end = if inside { t } else { (i - 1) / 160 }
        let rx = ox2 + seg-start * W2
        let rw = (t-end - seg-start) * W2
        if rw > 1 {
          rect-box(rx, oy2 - yl, rw, band-h, fill: col, stroke: 0.7pt + sc, radius: 0pt)
          if is-hi {
            // 投影到 x 轴标出该高度层对应的可测底集 E_k
            seg((rx, oy2 - prev-y), (rx, oy2), stroke: (paint: c-amber, thickness: 0.65pt, dash: "dashed"))
            seg((rx + rw, oy2 - prev-y), (rx + rw, oy2), stroke: (paint: c-amber, thickness: 0.65pt, dash: "dashed"))
            seg((rx, oy2), (rx + rw, oy2), stroke: 2.4pt + c-amber)
          }
        }
        seg-start = none
      }
    }
    seg((ox2, oy2 - yl), (ox2 + W2 + 4, oy2 - yl), stroke: (paint: c-slate, thickness: 0.4pt, dash: "dotted"))
  }
  let pts2 = ()
  for i in range(0, 81) {
    let t = i / 80
    pts2.push((ox2 + t * W2, oy2 - fval(t)))
  }
  polyline(pts2, stroke: 1.5pt + c-teal)
  axes(ox2, oy2, -6, W2 + 14, -6, 94, xlabel: $x$, ylabel: $y$)
  lbl(ox2 - 6, oy2 - 37, $y_k$, anchor: "right", size: 7.6pt, fill: c-amber)
  darrow((ox2 + W2 + 6, oy2 - 44), (ox2 + W2 + 6, oy2 - 30), stroke: 0.8pt + c-amber, head: 3.1)
  lbl(ox2 + W2 + 10, oy2 - 37, $Delta y_k$, anchor: "left", size: 7.1pt, fill: c-amber)
  lbl(ox2 + 0.28 * W2, oy2 + 9, $E_(k,1)$, size: 6.9pt, fill: c-amber)
  lbl(ox2 + 0.76 * W2, oy2 + 9, $E_(k,2)$, size: 6.9pt, fill: c-amber)
  lbl(306, 140, [按高度切薄片：同层底集并入 $E_k$，薄片面积 $approx Delta y_k dot.c mu(E_k)$], size: 7.2pt, fill: c-slate)
})

// ============================================================
// 第 7 章插图：7.1 赋范空间中的连续性（δ-球映入 ε-球）
// ============================================================
#let fig-ch7-eps-delta() = canvas(400, 144, {
  // 左空间 X
  lbl(94, 14, "度量 / 赋范空间 " + $(X, d_X)$, size: 8.1pt, fill: c-slate)
  oval(94, 72, 66, 40, fill: c-soft, stroke: 0.9pt + c-slate)
  oval(94, 74, 24, 24, fill: c-teal-bg, stroke: (paint: c-teal, thickness: 1.1pt, dash: "dashed"))
  mdot((94, 74), r: 2.8, fill: c-navy)
  lbl(86, 82, $x_0$, size: 8.2pt, fill: c-navy)
  arrow((94, 74), (116, 66), stroke: 0.9pt + c-teal, head: 4)
  lbl(108, 60, $delta$, size: 8.2pt, fill: c-teal)

  // 右空间 Y
  lbl(306, 14, "度量 / 赋范空间 " + $(Y, d_Y)$, size: 8.1pt, fill: c-slate)
  oval(306, 72, 70, 40, fill: c-soft, stroke: 0.9pt + c-slate)
  oval(308, 72, 33, 33, fill: c-amber-bg, stroke: (paint: c-amber, thickness: 1.1pt, dash: "dashed"))
  // 像集 f(B_delta) 在 ε-球内部
  oval(306, 74, 21, 14, fill: c-teal-bg, stroke: 1pt + c-teal)
  mdot((306, 74), r: 2.6, fill: c-navy)
  lbl(298, 95, $f(x_0)$, size: 7.8pt, fill: c-navy)
  arrow((306, 74), (336, 56), stroke: 0.9pt + c-amber, head: 4)
  lbl(329, 51, $epsilon$, size: 8.2pt, fill: c-amber)

  // 中间映射箭头
  curved-arrow((120, 58), (200, 32), (284, 62), stroke: 1.2pt + c-navy, head: 5.5)
  lbl(200, 34, $f(B_delta (x_0)) subset.eq B_epsilon (f(x_0))$, size: 8pt, fill: c-navy)
  lbl(200, 130, "连续性直觉：输入稍微挪动一点点（< δ），输出绝不会发生断崖式跳跃（< ε）", size: 7.6pt, fill: c-slate)
})

// ============================================================
// 第 7 章插图：7.2 拓扑同胚（橡皮泥几何：允许连续拉伸，禁止撕裂打洞）
// ============================================================
#let fig-ch7-topology() = canvas(395, 96, {
  lbl(130, 9, "同胚（拓扑等价）：橡皮泥连续变形", size: 8.3pt, fill: c-teal)
  // 正方形 -> 圆角矩形 -> 圆
  rect-box(32, 28, 44, 44, fill: c-teal-bg, stroke: 1.3pt + c-teal, radius: 0pt)
  lbl(54, 83, "正方形", size: 7.5pt, fill: c-slate)
  darrow((82, 50), (106, 50), stroke: 1pt + c-teal, head: 4.5)
  rect-box(112, 28, 44, 44, fill: c-teal-bg, stroke: 1.3pt + c-teal, radius: 12pt)
  lbl(134, 83, "揉圆中", size: 7.5pt, fill: c-slate)
  darrow((162, 50), (186, 50), stroke: 1pt + c-teal, head: 4.5)
  oval(214, 50, 22, 22, fill: c-teal-bg, stroke: 1.3pt + c-teal)
  lbl(214, 83, "圆盘", size: 7.5pt, fill: c-slate)

  // 分隔线
  seg((258, 16), (258, 88), stroke: (paint: c-border, thickness: 0.6pt, dash: "dashed"))

  // 右侧：不同胚（中间挖洞）
  lbl(328, 9, "不同胚：挖洞改变了拓扑", size: 8.3pt, fill: c-rust)
  oval(328, 50, 24, 24, fill: c-rust-bg, stroke: 1.3pt + c-rust)
  oval(328, 50, 8.5, 8.5, fill: white, stroke: 1.1pt + c-rust)
  lbl(328, 83, "圆环（多了一个洞！）", size: 7.5pt, fill: c-rust)
})

// ============================================================
// 第 8 章插图：8.1 弗雷歇微分：以直代曲（“地面是平的”）
// ============================================================
#let fig-ch8-frechet() = canvas(400, 140, {
  axes(38, 120, -8, 330, -8, 102, xlabel: $x$, ylabel: $y$)
  let f(x) = 18 + 0.00125 * (x - 50) * (x - 50)
  // 曲线 y = f(x)，x 从 55 到 292，最大 f(292) = 91.2，完全留在画布内
  let pts = ()
  for i in range(0, 61) {
    let x = 55 + i * 3.95
    pts.push((x, 120 - f(x)))
  }
  polyline(pts, stroke: 1.6pt + c-navy)

  // 切点 x0 = 155
  let x0 = 155
  let y0 = 120 - f(x0)
  let slope = -0.0025 * (x0 - 50) // y 轴向下故取负
  // 切线
  seg((x0 - 85, y0 - 85 * slope), (x0 + 150, y0 + 150 * slope), stroke: 1.4pt + c-rust)

  // x0 + h = 255
  let x1 = 255
  let y1-curve = 120 - f(x1)
  let y1-tan = y0 + (x1 - x0) * slope

  // 辅助虚线
  seg((x0, y0), (x0, 120), stroke: (paint: c-slate, thickness: 0.6pt, dash: "dotted"))
  seg((x1, y1-curve), (x1, 120), stroke: (paint: c-slate, thickness: 0.6pt, dash: "dotted"))
  seg((x0, y0), (x1, y0), stroke: (paint: c-slate, thickness: 0.6pt, dash: "dotted"))

  // 标注增量 Df(x0)h 与 高阶误差 o(||h||)
  arrow((x1 + 5, y0), (x1 + 5, y1-tan), stroke: 1.1pt + c-teal, head: 4.2)
  lbl(x1 + 12, (y0 + y1-tan) / 2, $D f(x_0) h$, anchor: "left", size: 8pt, fill: c-teal)
  darrow((x1 + 5, y1-tan), (x1 + 5, y1-curve), stroke: 1pt + c-amber, head: 3.6)
  lbl(x1 - 2, y1-curve - 10, $o(norm(h))$, anchor: "right", size: 7.8pt, fill: c-amber)

  mdot((x0, y0), r: 3.2, fill: c-rust)
  mdot((x1, y1-curve), r: 2.8, fill: c-navy)
  mdot((x1, y1-tan), r: 2.5, fill: c-teal)
  lbl(x0, 129, $x_0$, size: 8pt, fill: c-ink)
  lbl(x1, 129, $x_0 + h$, size: 8pt, fill: c-ink)
  lbl(205, y0 + 9, $h$, size: 7.8pt, fill: c-slate)
  lbl(298, 28, "弯曲函数 " + $f$, anchor: "left", size: 8pt, fill: c-navy)
  lbl(312, 60, "局部线性近似", anchor: "left", size: 8pt, fill: c-rust)
})

// ============================================================
// 第 8 章插图：8.2 微分流形的图册与坐标转换映射（地球与地图册）
// ============================================================
#let fig-ch8-manifold() = canvas(405, 174, {
  lbl(202, 10, "微分流形 " + $M$ + "（如弯曲地球表面）与其局部平面地图册", size: 8.4pt, fill: c-navy)
  oval(202, 54, 88, 33, fill: c-soft, stroke: 1.2pt + c-navy)
  let arc1 = ()
  for i in range(0, 25) {
    let t = i / 24
    arc1.push((118 + t * 168, 56 + 11 * calc.sin(t * 3.14159)))
  }
  polyline(arc1, stroke: (paint: c-border, thickness: 0.7pt, dash: "dashed"))

  // 重叠开集 U_alpha 与 U_beta（加大交集透镜宽度，避免文字压线）
  oval(180, 52, 42, 20, fill: c-teal.lighten(86%).transparentize(25%), stroke: 1pt + c-teal)
  oval(224, 52, 42, 20, fill: c-amber.lighten(84%).transparentize(25%), stroke: 1pt + c-amber)
  lbl(153, 52, $U_alpha$, size: 8pt, fill: c-teal)
  lbl(251, 52, $U_beta$, size: 8pt, fill: c-amber)
  lbl(202, 52, $U_alpha inter U_beta$, size: 7pt, fill: c-rust)
  lbl(300, 42, $M$, size: 9.5pt, fill: c-navy)

  // 左下：欧氏坐标卡 R^n (phi_alpha)，清晰标出交集像子区域
  rect-box(24, 110, 122, 52, fill: white, stroke: 0.85pt + c-slate, radius: 3pt)
  oval(85, 137, 45, 17, fill: c-teal-bg, stroke: 0.95pt + c-teal)
  oval(111, 137, 17, 12, fill: rgb("#FECACA").transparentize(25%), stroke: (paint: c-rust, thickness: 0.85pt, dash: "dashed"))
  lbl(35, 118, $RR^n$, size: 7.6pt, fill: c-slate)
  lbl(64, 137, $phi_alpha (U_alpha)$, size: 7.3pt, fill: c-teal)

  // 右下：欧氏坐标卡 R^n (phi_beta)，清晰标出交集像子区域
  rect-box(258, 110, 122, 52, fill: white, stroke: 0.85pt + c-slate, radius: 3pt)
  oval(319, 137, 45, 17, fill: c-amber-bg, stroke: 0.95pt + c-amber)
  oval(293, 137, 17, 12, fill: rgb("#FECACA").transparentize(25%), stroke: (paint: c-rust, thickness: 0.85pt, dash: "dashed"))
  lbl(369, 118, $RR^n$, size: 7.6pt, fill: c-slate)
  lbl(340, 137, $phi_beta (U_beta)$, size: 7.3pt, fill: c-amber)

  // 坐标映射箭头
  curved-arrow((148, 67), (108, 86), (86, 118), stroke: 1.1pt + c-teal, head: 4.8)
  lbl(102, 87, $phi_alpha$, size: 8.6pt, fill: c-teal)
  curved-arrow((256, 67), (296, 86), (318, 118), stroke: 1.1pt + c-amber, head: 4.8)
  lbl(302, 87, $phi_beta$, size: 8.6pt, fill: c-amber)

  // 底部转移映射（精准连接两侧红色虚线交集像区域）
  curved-arrow((124, 141), (202, 160), (280, 141), stroke: 1.2pt + c-rust, head: 5)
  lbl(202, 135, "重叠区光滑过渡映射", size: 7.4pt, fill: c-rust)
  lbl(202, 164, $phi_beta compose phi_alpha^(-1) in C^infinity$, size: 8pt, fill: c-rust)
})

// ============================================================
// 第 8 章插图：8.3 广义斯托克斯定理的大统一视角
// ============================================================
#let fig-ch8-stokes() = canvas(416, 132, {
  // 1D: 区间 [a, b]
  node(62, 42, 116, 68, fill: c-teal-bg, stroke: 0.9pt + c-teal, radius: 4pt, inset: 5pt, [
    #text(weight: "bold", size: 8pt, fill: c-teal)[1 维：牛顿–莱布尼茨] \
    #v(3pt)
    #text(size: 7.5pt)[$integral_a^b f'(x) dif x = f(b) - f(a)$] \
    #v(3pt)
    #text(size: 6.9pt, fill: c-slate)[线段 $[a,b]$ · 边界：两端点]
  ])

  // 2D: 平面区域
  node(208, 42, 142, 68, fill: c-navy-bg, stroke: 0.9pt + c-navy, radius: 4pt, inset: 5pt, [
    #text(weight: "bold", size: 8pt, fill: c-navy)[2 维：格林 / 斯托克斯] \
    #v(2pt)
    #text(size: 7.3pt)[$integral.double_D ((partial Q)/(partial x) - (partial P)/(partial y)) dif A = integral.cont_(partial D) P dif x + Q dif y$] \
    #v(2pt)
    #text(size: 6.9pt, fill: c-slate)[曲面 $D$ · 边界：闭曲线 $partial D$]
  ])

  // 3D: 空间体积
  node(354, 42, 120, 68, fill: c-amber-bg, stroke: 0.9pt + c-amber, radius: 4pt, inset: 5pt, [
    #text(weight: "bold", size: 8pt, fill: c-amber)[3 维：高斯散度定理] \
    #v(3pt)
    #text(size: 7.3pt)[$integral.triple_V (nabla dot.c bold(F)) dif V = integral.surf_(partial V) bold(F) dot.c dif bold(S)$] \
    #v(3pt)
    #text(size: 6.9pt, fill: c-slate)[立体 $V$ · 边界：闭曲面 $partial V$]
  ])

  // 底部统一公式
  arrow((62, 77), (135, 98), stroke: 0.95pt + c-slate, head: 4.5)
  arrow((208, 77), (208, 97), stroke: 0.95pt + c-slate, head: 4.5)
  arrow((354, 77), (281, 98), stroke: 0.95pt + c-slate, head: 4.5)
  node(208, 112, 196, 24, fill: c-rust-bg, stroke: 1.1pt + c-rust, radius: 12pt, inset: 3pt, [
    #text(weight: "bold", size: 8.8pt, fill: c-rust)[统一公式：$integral_M dif omega = integral_(partial M) omega$]
  ])
})

// ============================================================
// 第 0 章插图：0.1 量词顺序不能随便互换（∀x∃y vs ∃y∀x）
// ============================================================
#let fig-ch0-quantifiers() = canvas(400, 126, {
  // 左半：∀x ∃y（每个孩子各有自己的妈妈）
  lbl(96, 11, [$forall x space exists y$：每个孩子都有对应的妈妈], size: 8.2pt, fill: c-teal)
  let kids1 = (44, 72, 100)
  let moms1 = (44, 72, 100)
  oval(48, 72, 22, 42, fill: c-soft, stroke: 0.85pt + c-slate)
  oval(144, 72, 22, 42, fill: c-soft, stroke: 0.85pt + c-slate)
  lbl(48, 120, "孩子 " + $x$, size: 7.5pt, fill: c-slate)
  lbl(144, 120, "妈妈 " + $y$, size: 7.5pt, fill: c-slate)
  for i in range(3) {
    arrow((54, kids1.at(i)), (138, moms1.at(i)), stroke: 1.1pt + c-teal, head: 4.5)
    mdot((48, kids1.at(i)), r: 2.8, fill: c-navy)
    mdot((144, moms1.at(i)), r: 2.8, fill: c-teal)
  }
  lbl(96, 30, [$y$ 可随 $x$ 变化], size: 7.3pt, fill: c-teal)

  // 中间分隔线
  seg((200, 18), (200, 118), stroke: (paint: c-border, thickness: 0.6pt, dash: "dashed"))

  // 右半：∃y ∀x（存在一位“超级妈妈”是所有人的妈妈）
  lbl(304, 11, [$exists y space forall x$：存在一位大家共用的妈妈], size: 8.2pt, fill: c-rust)
  oval(256, 72, 22, 42, fill: c-soft, stroke: 0.85pt + c-slate)
  oval(352, 72, 22, 42, fill: c-soft, stroke: 0.85pt + c-slate)
  lbl(256, 120, "孩子 " + $x$, size: 7.5pt, fill: c-slate)
  lbl(352, 120, "妈妈 " + $y$, size: 7.5pt, fill: c-slate)
  for i in range(3) {
    arrow((262, kids1.at(i)), (346, 72), stroke: 1.1pt + c-rust, head: 4.5)
    mdot((256, kids1.at(i)), r: 2.8, fill: c-navy)
  }
  mdot((352, 44), r: 2.5, fill: c-border)
  mdot((352, 72), r: 3.4, fill: c-rust)
  mdot((352, 100), r: 2.5, fill: c-border)
  lbl(304, 30, [同一个 $y$ 管住所有 $x$], size: 7.3pt, fill: c-rust)
})

// ============================================================
// 第 7 章新增插图：7.3 用中学割补法一眼看懂 2×2 行列式 = 平行四边形面积
// ============================================================
#let fig-ch7-det-area() = canvas(400, 152, {
  let ox = 44
  let oy = 122
  // v1 = (a, c) = (106, -26), v2 = (b, d) = (42, -76)
  let a = 106
  let c = 26
  let b = 42
  let d = 76
  let P0 = (ox, oy)
  let P1 = (ox + a, oy - c)
  let P2 = (ox + a + b, oy - c - d)
  let P3 = (ox + b, oy - d)

  // 外接大矩形 (a+b) x (c+d)
  rect-box(ox, oy - c - d, a + b, c + d, fill: white, stroke: (paint: c-slate, thickness: 0.85pt, dash: "dashed"), radius: 0pt)
  // 两个黄色切角小矩形（右下与左上各一个 b x c，高对比柔和填色）
  rect-box(ox + a, oy - c, b, c, fill: rgb("#FDE68A").transparentize(25%), stroke: (paint: c-amber, thickness: 0.75pt, dash: "dashed"), radius: 0pt)
  rect-box(ox, oy - c - d, b, c, fill: rgb("#FDE68A").transparentize(25%), stroke: (paint: c-amber, thickness: 0.75pt, dash: "dashed"), radius: 0pt)
  // 两个蓝色直角三角形（底 a 高 c）
  polyline((P0, (ox + a, oy), P1), fill: rgb("#BAE6FD").transparentize(30%), stroke: (paint: c-navy-light, thickness: 0.7pt, dash: "dashed"), closed: true)
  polyline((P2, (ox + b, oy - c - d), P3), fill: rgb("#BAE6FD").transparentize(30%), stroke: (paint: c-navy-light, thickness: 0.7pt, dash: "dashed"), closed: true)
  // 两个红色直角三角形（底 b 高 d）
  polyline((P0, (ox, oy - d), P3), fill: rgb("#FECACA").transparentize(32%), stroke: (paint: c-rust, thickness: 0.7pt, dash: "dashed"), closed: true)
  polyline((P2, (ox + a + b, oy - c), P1), fill: rgb("#FECACA").transparentize(32%), stroke: (paint: c-rust, thickness: 0.7pt, dash: "dashed"), closed: true)

  // 平行四边形本体
  polyline((P0, P1, P2, P3), fill: c-teal.lighten(82%), stroke: 1.5pt + c-teal, closed: true)
  arrow(P0, P1, stroke: 1.7pt + c-navy, head: 5)
  arrow(P0, P3, stroke: 1.7pt + c-rust, head: 5)
  mdot(P0, r: 2.6, fill: c-ink)

  // 内部子块面积微标与边长标注
  lbl(ox + a + b / 2, oy - c / 2, $b c$, size: 7pt, fill: c-amber)
  lbl(ox + b / 2, oy - d - c / 2, $b c$, size: 7pt, fill: c-amber)
  lbl(ox + a * 0.66, oy - c * 0.34, $frac(1, 2) a c$, size: 6.5pt, fill: c-navy)
  lbl(ox + b * 0.36, oy - d * 0.66, $frac(1, 2) b d$, size: 6.5pt, fill: c-rust)

  // 底部与左侧分段尺寸界线
  seg((ox, oy + 6), (ox + a + b, oy + 6), stroke: 0.55pt + c-slate.lighten(25%))
  seg((ox, oy + 3.5), (ox, oy + 8.5), stroke: 0.6pt + c-slate)
  seg((ox + a, oy + 3.5), (ox + a, oy + 8.5), stroke: 0.6pt + c-slate)
  seg((ox + a + b, oy + 3.5), (ox + a + b, oy + 8.5), stroke: 0.6pt + c-slate)

  seg((ox - 6, oy), (ox - 6, oy - d - c), stroke: 0.55pt + c-slate.lighten(25%))
  seg((ox - 8.5, oy), (ox - 3.5, oy), stroke: 0.6pt + c-slate)
  seg((ox - 8.5, oy - d), (ox - 3.5, oy - d), stroke: 0.6pt + c-slate)
  seg((ox - 8.5, oy - d - c), (ox - 3.5, oy - d - c), stroke: 0.6pt + c-slate)

  lbl(ox + a / 2, oy + 14, $a$, size: 8pt, fill: c-navy)
  lbl(ox + a + b / 2, oy + 14, $b$, size: 8pt, fill: c-amber)
  lbl(ox - 14, oy - d / 2, $d$, size: 8pt, fill: c-rust)
  lbl(ox - 14, oy - d - c / 2, $c$, size: 8pt, fill: c-amber)
  lbl(ox + (a + b) / 2, oy - (c + d) / 2, "面积 " + $= a d - b c$, size: 8.3pt, fill: c-teal)
  lbl(P1.at(0) - 18, P1.at(1) - 8, $(a, c)$, size: 7.3pt, fill: c-navy)
  lbl(P3.at(0) + 18, P3.at(1) + 4, $(b, d)$, size: 7.3pt, fill: c-rust)

  // 右侧代数推导卡片
  node(304, 74, 174, 112, fill: white, stroke: 0.7pt + c-border, radius: 5pt, inset: 8pt, [
    #set par(leading: 0.78em)
    #align(left)[
      #text(weight: "bold", size: 8.3pt, fill: c-navy)[中学割补法直接算出行列式！] \
      #v(4pt)
      #text(size: 7.6pt, fill: c-ink)[
        大矩形面积：$(a + b)(c + d)$ \
        $= a c + a d + b c + b d$ \
        #v(2pt)
        减去周围六块色块面积： \
        • 两个蓝三角：$2 times frac(1, 2) a c = a c$ \
        • 两个红三角：$2 times frac(1, 2) b d = b d$ \
        • 两个黄小矩形：$2 b c$ \
        #v(2pt)
        #text(weight: "bold", fill: c-teal)[净剩面积 $= a d - b c = det mat(a, b; c, d)$!]
      ]
    ]
  ])
})

// ============================================================
// 第 8 章新增插图：8.2 圆周 S¹ 的球极投影（从北极连直线摊平到数轴）
// ============================================================
#let fig-ch8-stereo() = canvas(400, 146, {
  let cx = 148
  let cy = 82
  let r = 44
  let N = (cx, cy - r) // 北极 (0, 1)
  // 取圆上一点 P，角度 25°（第一象限）
  let ang = 0.42
  let Px = cx + r * calc.cos(ang)
  let Py = cy - r * calc.sin(ang)
  // 直线 NP 与水平轴 y = cy 相交于 u = r * cos(ang) / (1 - sin(ang))
  let ux = cx + r * calc.cos(ang) / (1 - calc.sin(ang))
  let U = (ux, cy)

  lbl(200, 11, "球极投影：从北极 N 发射射线，把弯曲圆周（缺北极）一一摊平到实数轴 R 上", size: 8.1pt, fill: c-navy)

  // 水平 x 轴与竖直 y 轴
  arrow((36, cy), (344, cy), stroke: 0.9pt + c-slate, head: 4.8)
  arrow((cx, cy + r + 14), (cx, cy - r - 11), stroke: 0.8pt + c-slate, head: 4.5)
  lbl(350, cy, $RR$, anchor: "left", size: 8.5pt, fill: c-slate)

  // 单位圆 S^1
  oval(cx, cy, r, r, fill: c-navy-bg.transparentize(55%), stroke: 1.4pt + c-navy)

  // 射线 N -> P -> U
  seg(N, U, stroke: 1.2pt + c-rust)
  arrow((Px, Py), U, stroke: 1.2pt + c-rust, head: 4.8)

  // 标点
  mdot(N, r: 3.4, fill: white, stroke: 1.4pt + c-rust)
  mdot((Px, Py), r: 3.2, fill: c-teal)
  mdot(U, r: 3.2, fill: c-rust)

  lbl(cx - 8, cy - r - 6, "北极 " + $N(0, 1)$ + "（挖去）", anchor: "right", size: 7.6pt, fill: c-rust)
  lbl(Px + 6, Py - 10, $P(x, y) in S^1$, anchor: "left", size: 7.8pt, fill: c-teal)
  lbl(ux - 2, cy + 16, $u = phi_N (x, y) = frac(x, 1 - y)$, anchor: "left", size: 8pt, fill: c-rust)
  lbl(cx - r - 12, cy + 28, $S^1$, size: 9pt, fill: c-navy)
  lbl(cx + 10, cy + r + 7, "南极 " + $S(0, -1)$, anchor: "left", size: 7.4pt, fill: c-slate)
  mdot((cx, cy + r), r: 2.5, fill: c-navy)
})
