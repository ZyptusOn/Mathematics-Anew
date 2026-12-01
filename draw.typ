// 《重识数学》矢量数学插图基础绘图工具库（原生 Typst 0.15 矢量图形 + 原生数学公式标签）
#import "template.typ": c-ink, c-navy, c-navy-light, c-navy-bg, c-teal, c-teal-bg, c-amber, c-amber-bg, c-rust, c-rust-bg, c-slate, c-border, c-soft, font-sans, font-serif

// 画布容器（坐标系：左上角为 (0, 0)，单位 pt）
#let canvas(w, h, body) = {
  box(width: w * 1pt, height: h * 1pt, clip: false)[
    #set par(first-line-indent: 0pt, justify: false)
    #set text(font: font-sans, size: 8.5pt, fill: c-ink)
    #body
  ]
}

// 精准锚点文字/公式标签
#let lbl(x, y, body, anchor: "center", size: 8.5pt, fill: c-ink) = {
  let content = text(font: font-sans, size: size, fill: fill)[#body]
  context {
    let sz = measure(content)
    let dx = if anchor.contains("left") {
      x * 1pt
    } else if anchor.contains("right") {
      x * 1pt - sz.width
    } else {
      x * 1pt - sz.width / 2
    }
    let dy = if anchor.contains("top") {
      y * 1pt
    } else if anchor.contains("bottom") {
      y * 1pt - sz.height
    } else {
      y * 1pt - sz.height / 2
    }
    place(top + left, dx: dx, dy: dy, content)
  }
}

// 直线段
#let seg(p1, p2, stroke: 1pt + c-ink) = {
  place(top + left, line(start: (p1.at(0) * 1pt, p1.at(1) * 1pt), end: (p2.at(0) * 1pt, p2.at(1) * 1pt), stroke: stroke))
}

// 带箭头的有向线段
#let arrow(p1, p2, stroke: 1pt + c-navy, head: 5.5, fill: auto) = {
  let (x1, y1) = p1
  let (x2, y2) = p2
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  if len > 0.001 {
    let ux = dx / len
    let uy = dy / len
    let px = -uy
    let py = ux
    let bx = x2 - ux * head
    let by = y2 - uy * head
    let hw = head * 0.42
    let p-left = (bx + px * hw, by + py * hw)
    let p-right = (bx - px * hw, by - py * hw)
    let end-line = (x2 - ux * (head * 0.72), y2 - uy * (head * 0.72))
    let head-fill = if fill == auto {
      if type(stroke) == color { stroke }
      else if type(stroke) == stroke and stroke.paint != auto { stroke.paint }
      else if type(stroke) == dictionary and "paint" in stroke { stroke.paint }
      else { c-navy }
    } else { fill }
    seg((x1, y1), end-line, stroke: stroke)
    place(
      top + left,
      polygon(
        fill: head-fill,
        stroke: none,
        (x2 * 1pt, y2 * 1pt),
        (p-left.at(0) * 1pt, p-left.at(1) * 1pt),
        (p-right.at(0) * 1pt, p-right.at(1) * 1pt),
      ),
    )
  }
}

// 双向箭头
#let darrow(p1, p2, stroke: 1pt + c-navy, head: 5.2, fill: auto) = {
  let (x1, y1) = p1
  let (x2, y2) = p2
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  if len > 0.001 {
    let ux = dx / len
    let uy = dy / len
    let mx = (x1 + x2) / 2
    let my = (y1 + y2) / 2
    arrow((mx, my), (x2, y2), stroke: stroke, head: head, fill: fill)
    arrow((mx, my), (x1, y1), stroke: stroke, head: head, fill: fill)
  }
}

// 实心/空心点
#let mdot(p, r: 2.6, fill: c-navy, stroke: 0.8pt + white) = {
  place(
    top + left,
    dx: (p.at(0) - r) * 1pt,
    dy: (p.at(1) - r) * 1pt,
    circle(radius: r * 1pt, fill: fill, stroke: stroke),
  )
}

// 椭圆（中心坐标）
#let oval(cx, cy, rx, ry, fill: none, stroke: 1pt + c-navy) = {
  place(
    top + left,
    dx: (cx - rx) * 1pt,
    dy: (cy - ry) * 1pt,
    ellipse(width: 2 * rx * 1pt, height: 2 * ry * 1pt, fill: fill, stroke: stroke),
  )
}

// 矩形（左上角或中心）
#let rect-box(x, y, w, h, fill: white, stroke: 0.8pt + c-navy, radius: 3pt, inset: 0pt, body: none) = {
  place(
    top + left,
    dx: x * 1pt,
    dy: y * 1pt,
    box(
      width: w * 1pt,
      height: h * 1pt,
      fill: fill,
      stroke: stroke,
      radius: radius,
      inset: inset,
      align(center + horizon)[#body],
    ),
  )
}

// 节点框（以中心坐标定位）
#let node(cx, cy, w, h, body, fill: c-navy-bg, stroke: 0.9pt + c-navy, radius: 4pt, inset: 4pt) = {
  rect-box(cx - w / 2, cy - h / 2, w, h, fill: fill, stroke: stroke, radius: radius, inset: inset, body: body)
}

// 折线/采样曲线
#let polyline(pts, stroke: 1.2pt + c-navy, fill: none, closed: false) = {
  if pts.len() >= 2 {
    let cmds = (curve.move((pts.at(0).at(0) * 1pt, pts.at(0).at(1) * 1pt)),)
    for i in range(1, pts.len()) {
      cmds.push(curve.line((pts.at(i).at(0) * 1pt, pts.at(i).at(1) * 1pt)))
    }
    if closed {
      cmds.push(curve.close())
    }
    place(top + left, curve(stroke: stroke, fill: fill, ..cmds))
  }
}

// 二次贝塞尔曲线箭头（适合映射箭头、流形转移映射）
#let curved-arrow(p1, ctrl, p2, stroke: 1pt + c-navy, head: 5.5, fill: auto, steps: 24) = {
  let pts = ()
  for i in range(0, steps + 1) {
    let t = i / steps
    let mt = 1.0 - t
    let x = mt * mt * p1.at(0) + 2 * mt * t * ctrl.at(0) + t * t * p2.at(0)
    let y = mt * mt * p1.at(1) + 2 * mt * t * ctrl.at(1) + t * t * p2.at(1)
    pts.push((x, y))
  }
  let prev = pts.at(steps - 1)
  let last = pts.at(steps)
  let dx = last.at(0) - prev.at(0)
  let dy = last.at(1) - prev.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let px = -uy
  let py = ux
  let bx = last.at(0) - ux * head
  let by = last.at(1) - uy * head
  let hw = head * 0.42
  let head-fill = if fill == auto {
    if type(stroke) == color { stroke }
    else if type(stroke) == stroke and stroke.paint != auto { stroke.paint }
    else if type(stroke) == dictionary and "paint" in stroke { stroke.paint }
    else { c-navy }
  } else { fill }
  // 曲线本体略微提前收尾以免穿出箭头尖端
  let trim-pts = pts.slice(0, steps) + ((last.at(0) - ux * (head * 0.55), last.at(1) - uy * (head * 0.55)),)
  polyline(trim-pts, stroke: stroke)
  place(
    top + left,
    polygon(
      fill: head-fill,
      stroke: none,
      (last.at(0) * 1pt, last.at(1) * 1pt),
      ((bx + px * hw) * 1pt, (by + py * hw) * 1pt),
      ((bx - px * hw) * 1pt, (by - py * hw) * 1pt),
    ),
  )
}

// 坐标轴辅助
#let axes(ox, oy, xmin, xmax, ymin, ymax, xlabel: $x$, ylabel: $y$, stroke: 0.8pt + c-slate) = {
  arrow((ox + xmin, oy), (ox + xmax, oy), stroke: stroke, fill: c-slate, head: 4.8)
  arrow((ox, oy - ymin), (ox, oy - ymax), stroke: stroke, fill: c-slate, head: 4.8)
  if xlabel != none {
    lbl(ox + xmax + 6, oy + 1, xlabel, anchor: "left", size: 8.5pt, fill: c-slate)
  }
  if ylabel != none {
    lbl(ox + 2, oy - ymax - 5, ylabel, anchor: "bottom-left", size: 8.5pt, fill: c-slate)
  }
}
