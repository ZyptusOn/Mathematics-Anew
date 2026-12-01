#import "../template.typ": *
#import "../figures.typ": fig-ch8-frechet, fig-ch8-stereo, fig-ch8-manifold, fig-ch8-stokes

#chapter(
  8,
  "地面是平的！",
  "学习处理复杂的数量关系",
  lead: [
    地球明明是一个巨大的弯曲球体，可为什么站在操场上环顾四周，我们怎么看都觉得*地面是平的*？古人因此以为天圆地方，而现代数学家却从中悟出了征服一切复杂非线性世界的终极心法——*“局部线性化”与“以直代曲”*！只要凑得足够近，弯曲的函数看起来就像一条笔直的线性映射（这就是*微分学*）；弯曲的空间看起来就像一小块平直的欧氏平面（这就是*微分流形*）！本章作为全书的总收官，先从一维导数与微积分基本定理严密起步，升维至赋范空间的*弗雷歇微分*与重积分换元，再把第 5 章的外代数、第 6 章的拓扑和第 7 章的积分融为一炉，带你站上现代数学最壮丽的山巅：*广义斯托克斯定理*！
  ],
  goals: (
    [掌握一元导数的极限定义，完成*微积分基本定理*的严格闭环，并升维理解*弗雷歇微分*、雅可比矩阵与重积分换元公式；],
    [看懂*局部欧氏空间*与*微分流形*的“地图册”定义，能亲手给圆周 $S^1$ 和球面 $S^2$ 制作光滑坐标图册；],
    [将第 5 章外代数升级为流形上的*微分形式*，掌握楔积自动换元与外微分算子 $dif$（及 $dif^2 = 0$）；],
    [欣赏*广义斯托克斯定理* $integral_M dif omega = integral_(partial M) omega$ 如何用一行公式统一整个微积分！],
  ),
)

#sec("8.1", "从一元导数到赋范空间中的微分学")

回忆第 5 章“小明的匀速跑”。匀速运动 $f(t) = v t$ 之所以简单，是因为它是*线性的*；而现实世界中，火箭加速、行星绕轨、流体翻滚——绝大多数映射都是*弯曲、非线性的*！面对弯曲，微积分的第一大绝招就是*在局部用直线逼近曲线*。

=== 一维基石：导数与微积分基本定理的严格闭环

利用第 6 章 6.2 节建立的函数极限，我们先将一元实函数 $f: (a, b) -> RR$ 在点 $x_0$ 处的瞬时变化率——*导数*（Derivative）——严格确立下来：
$ f'(x_0) := lim_(h -> 0) frac(f(x_0 + h) - f(x_0), h) quad <==> quad f(x_0 + h) = f(x_0) + f'(x_0) h + o(abs(h)), $
其中高阶无穷小记号 $o(abs(h))$ 表示余项除以步长 $abs(h)$ 后趋于 $0$。由极限运算法则立得基础求导公式：$(x^n)' = n x^(n-1)$、$(sin x)' = cos x$、$(cos x)' = -sin x$、$(e^x)' = e^x$。更重要的是，第 7 章留下的变上限面积悬念此刻只需四行便严密闭合：

#theorem(kind: "定理", title: "微积分基本定理", en: "牛顿–莱布尼茨公式")[
  设 $f$ 在 $[a, b]$ 上连续，令变上限积分 $Phi(x) := integral_a^x f(t) dif t$，则 $Phi$ 在 $[a, b]$ 上可导且 $Phi'(x) = f(x)$！进而若 $F'(x) = f(x)$，则 $integral_a^b f(x) dif x = F(b) - F(a)$。
]

#proof[
  对任意 $x_0 in (a, b)$ 与微小非零步长 $h$，由积分区间可加性有 $Phi(x_0 + h) - Phi(x_0) = integral_(x_0)^(x_0 + h) f(t) dif t$。由第 6 章连续性，任给 $epsilon > 0$，当 $abs(h)$ 足够小时区间内恒有 $f(x_0) - epsilon <= f(t) <= f(x_0) + epsilon$，积分后再同除以 $h$ 即得 $abs(frac(Phi(x_0 + h) - Phi(x_0), h) - f(x_0)) <= epsilon$，故 $Phi'(x_0) = f(x_0)$！又因 $(F - Phi)' = f - f = 0$ 知 $F(x) - Phi(x) equiv C$（常数），代入 $x = a$ 得 $C = F(a)$，再代入 $x = b$ 立得 $Phi(b) = F(b) - F(a)$！
]

=== 升维飞跃：偏导数、弗雷歇微分与雅可比矩阵

到了高维空间（如二元山地海拔 $h(x, y)$ 或映射 $f: RR^n -> RR^m$），曲面上一点有无穷多个切方向，再也没法用一个数字充当导数了！怎么办？回头看上面的一维公式 $f(x_0 + h) approx f(x_0) + f'(x_0) h$——其中的 $h mapsto f'(x_0) h$ 其实正是一个从 $RR$ 到 $RR$ 的*线性映射*！抓住了这个本质，高维乃至无穷维空间中的微分瞬间豁然开朗：

#bridge(title: "从一元导数到“偏导数”：一次只拧一个旋钮！")[
  遇到多元函数如山地海拔 $h(x, y) = 100 - x^2 - 2y^2$ 时，*每次只让一个变量变化，把其余变量暂时锁死为常数*，按一元法则求导就得到*偏导数*：$(partial h)/(partial x) = -2x$，$(partial h)/(partial y) = -4y$。同时往东迈极小步 $h_1$、往北迈极小步 $h_2$，总变化量就近似等于两个方向线性叠加：
  $ h(x_0 + h_1, y_0 + h_2) - h(x_0, y_0) approx (partial h)/(partial x) h_1 + (partial h)/(partial y) h_2 = mat((partial h)/(partial x), (partial h)/(partial y)) vec(h_1, h_2). $
  看最右端：它对位移向量 $(h_1, h_2)^tp$ 恰恰是一个*线性映射*！
]

#definition("弗雷歇微分", en: "Fréchet Derivative")[
  设 $(X, norm(dot.c)_X)$ 与 $(Y, norm(dot.c)_Y)$ 为线性赋范空间，$U subset.eq X$ 为开集，映射 $f: U -> Y$。若在点 $x_0 in U$ 处存在一个*有界（连续）线性映射* $A: X -> Y$，使得当微小位移 $h -> bold(0)$ 时余项为高阶无穷小 $o(norm(h)_X)$：
  $ f(x_0 + h) = f(x_0) + A(h) + o(norm(h)_X), quad "即" quad lim_(h -> bold(0)) (norm(f(x_0 + h) - f(x_0) - A(h))_Y) / (norm(h)_X) = 0, $
  则称 $f$ 在 $x_0$ 处*可微*，称这个唯一确定的有界线性映射 $A$ 为 $f$ 在 $x_0$ 处的*（弗雷歇）微分*，记作 $D f(x_0)$ 或 $dif f_(x_0)$。
]

#mfig(caption: [弗雷歇微分的几何真谛：在点 $x_0$ 附近，弯曲映射 $f$ 的增量被有界线性映射 $D f(x_0) h$ 精准逼近，高阶余项 $o(norm(h))$ 随步长缩小而瞬间消失。])[
  #fig-ch8-frechet()
]

当 $X = RR^n, Y = RR^m$ 时，第 5 章告诉我们线性映射 $D f(x_0)$ 就是 $m times n$ 矩阵——把各分量对各变量的偏导数排成矩阵，正是大名鼎鼎的*雅可比矩阵*（Jacobian Matrix）：
$ J_f (x_0) = mat(
  (partial f_1)/(partial x_1), dots, (partial f_1)/(partial x_n);
  dots.v, dots.down, dots.v;
  (partial f_m)/(partial x_1), dots, (partial f_m)/(partial x_n)
)_(x = x_0) quad ("当" m = 1 "时其转置即梯度向量" space nabla f). $

把微分看作“最佳局部线性映射”，第 5 章的矩阵乘法、可逆判据与第 7 章的体积缩放公式立刻生长出多元微积分的三大支柱定理：

#theorem(kind: "定理", title: "链式法则、反函数定理与重积分雅可比换元公式")[
  1. *链式法则（Chain Rule）*：复合映射的局部线性近似等于各自局部线性近似的复合（即雅可比矩阵相乘）：$D(g compose f)(x_0) = D g(f(x_0)) compose D f(x_0)$。
  2. *反函数定理（Inverse Function Theorem）*：若连续可微映射 $f: U subset.eq RR^n -> RR^n$ 在 $x_0$ 处的微分 $D f(x_0)$ 可逆（即 $det J_f (x_0) != 0$），则 $f$ 本身在 $x_0$ 附近必为局部光滑可逆双射！
  3. *重积分换元定理*：设 $Phi: U -> Phi(U) subset.eq RR^n$ 为光滑双射且处处 $det J_Phi (u) != 0$。由于在局部小块上 $Phi$ 近似为线性映射 $J_Phi (u)$（由第 7 章定理 7.1 将体积缩放 $abs(det J_Phi (u))$ 倍），故对可积函数 $g$ 恒有：
     $ integral_(Phi(U)) g(x) dif x = integral_U g(Phi(u)) abs(det J_Phi (u)) dif u. $
]

#example(title: "极坐标换元公式的真正几何起源")[
  极坐标映射 $Phi(r, theta) = (r cos theta, r sin theta)$ 的雅可比矩阵与行列式为：
  $ J_Phi (r, theta) = mat(cos theta, -r sin theta; sin theta, r cos theta), quad det J_Phi (r, theta) = r cos^2 theta + r sin^2 theta = r. $
  代入定理 8.2 第 3 条，小矩形 $dif r dif theta$ 映到 $(x, y)$ 平面后面积放大 $r$ 倍，立刻给出大学微积分最常用的极坐标积分公式：$integral.double_(Phi(U)) g(x, y) dif x dif y = integral.double_U g(r cos theta, r sin theta) space r dif r dif theta$！
]

#sec("8.2", "局部欧氏空间和微分流形")

刚才我们在*平直舞台*（$RR^n$ 或赋范空间）上征服了弯曲函数。现在迈向更宏伟的舞台：*如果空间本身就是弯曲的（比如二维球面 $S^2$）呢？*

一张平纸无法不撕破地铺平整个地球，但我们可以编印一本*《世界地图册》*：每一页局部地图都把地球表面的一小块摊平到欧氏平面 $RR^2$ 上，并且在两页地图的重叠区给出光滑的坐标换算公式！借助第 6 章的拓扑空间与同胚，这一思想化作了严谨的现代几何语言：

#definition("局部欧氏空间、拓扑流形与微分流形")[
  1. *局部欧氏空间*：若拓扑空间 $M$ 中每一点 $p in M$ 都有开邻域 $U$ 与 $RR^n$ 中某开集*同胚*（同胚映射 $phi: U -> phi(U) subset.eq RR^n$），称 $M$ 为 $n$ 维局部欧氏空间，$(U, phi)$ 称为一张*坐标卡*（Chart）。
  2. *拓扑流形*：满足*豪斯多夫性*（第 6 章 6.3 节）与*第二可数性*（技术安全阀，确保只需可数张地图即可覆盖，初读了解即可）的 $n$ 维局部欧氏空间。
  3. *微分（光滑）流形*：配备覆盖全空间的坐标卡图册 $cal(A) = {(U_alpha, phi_alpha)}$，且任意两张重叠坐标卡 $U_alpha inter U_beta != emptyset$ 之间的*过渡映射*
     $ phi_beta compose phi_alpha^(-1) : phi_alpha (U_alpha inter U_beta) subset.eq RR^n -> phi_beta (U_alpha inter U_beta) subset.eq RR^n $
     均为欧氏空间之间无穷次可微（$C^infinity$ 光滑）的映射！
]

#mfig(caption: [微分流形的图册结构：每张坐标卡 $phi_alpha$ 把弯曲流形的一小块摊平到 $RR^n$，重叠区的过渡映射 $phi_beta compose phi_alpha^(-1)$ 无穷次光滑，保证微积分跨卡无缝衔接。])[
  #fig-ch8-manifold()
]

#example(title: [只用两张“球极投影”地图摊平圆周 $S^1$ 与整个地球 $S^2$！])[
  1. *1 维圆周 $S^1 = {x^2 + y^2 = 1}$*（图 8.3）：挖去北极 $N(0, 1)$，从 $N$ 向圆上点 $P(x, y)$ 发射线交水平轴于 $u = phi_N (x, y) = frac(x, 1 - y)$（相似三角形一步即得！）；再挖去南极 $S(0, -1)$ 得第二张卡 $v = phi_S (x, y) = frac(x, 1 + y)$。重叠区上由 $x^2 = 1 - y^2$ 立得 $u dot.c v = frac(x^2, 1 - y^2) = 1$，故过渡映射 $(phi_S compose phi_N^(-1))(u) = 1 / u$（$u != 0$）无穷次光滑！
  2. *2 维球面 $S^2 = {x^2 + y^2 + z^2 = 1}$*：同理从北极与南极分别向赤道平面投影得 $phi_N (x, y, z) = (frac(x, 1 - z), frac(y, 1 - z))$ 与 $phi_S (x, y, z) = (frac(x, 1 + z), frac(y, 1 + z))$。重叠区上由 $x^2 + y^2 = 1 - z^2$ 算出 $u^2 + v^2 = frac(x^2 + y^2, (1 - z)^2) = frac(1 - z^2, (1 - z)^2) = frac(1 + z, 1 - z)$，再注意到 $phi_S = frac(1 - z, 1 + z) phi_N$，立刻得出过渡映射 $(phi_S compose phi_N^(-1))(u, v) = (frac(u, u^2 + v^2), frac(v, u^2 + v^2))$（$(u, v) != (0, 0)$）同样无穷次光滑！（顺便回看本书封面——封面中央那束穿透大圆投向平直切线的光束，正是这幅球极投影！）
]

#mfig(caption: [圆周 $S^1$ 的球极投影：从去点北极 $N$ 发射射线，将弯曲圆周一一摊平到实数轴 $RR$ 上。])[
  #fig-ch8-stereo()
]

在流形 $M$ 上任一点 $p$ 处，收集所有穿过 $p$ 的光滑曲线在 $p$ 点的瞬时速度向量，就张成了一个紧贴在 $p$ 点的 $n$ 维线性空间——*切空间*（Tangent Space）$T_p M$（对地球表面而言，它就是脚下那块平整的切平面 $T_p S^2$！）。

#sec("8.3", "流形上微分形式的积分")

旅程来到最辉煌的终章！如果直接把普通函数拿去在流形上积分，换一张坐标卡就会冒出雅可比行列式 $abs(det J)$（定理 8.2），没法直接跨卡拼接。法国数学家嘉当（Élie Cartan）想出了绝妙一招：*把第 5 章 5.3 节发明的“外代数楔积 $and$”装在流形每一点的切空间上*，造出自带定向与换元因子的*微分形式*（Differential Form）！

=== 1. 微分形式与外微分 $dif$：梯度、旋度、散度三合一！

在坐标 $(x_1, dots, x_n)$ 下，基础 $1$-形式 $dif x_i$ 是把切向量映成第 $i$ 个分量的线性映射（称为线性泛函）；将它们按第 5 章的外代数规则做反对称*楔积*（$dif x_i and dif x_j = - dif x_j and dif x_i$，故 $dif x_i and dif x_i = 0$），便得到测量 $k$ 维有向微元的 *$k$-次微分形式*（比如 $2$-形式 $dif x and dif y$ 吃进两个向量，吐出的正是它们张成的平行四边形有向面积）！

#example(title: [亲手喂向量：看 $dif x, dif y$ 与 $dif x and dif y$ 如何“吃向量、吐数字”])[
  在二维平面上取两个具体向量 $u = (3, 4)$ 与 $v = (1, 2)$：
  - *喂给 $1$-形式*：$dif x$ 只抽取横坐标，$dif y$ 只抽取纵坐标，故 #box[$dif x(u) = 3$]、#box[$dif y(u) = 4$]，同理 #box[$dif x(v) = 1$]、#box[$dif y(v) = 2$]；对组合 $1$-形式 $omega = 2 dif x - dif y$，喂进 $u$ 立得 $omega(u) = 2 times 3 - 4 = 2$！
  - *喂给 $2$-形式 $dif x and dif y$*：按反对称行列式规则同时吃进有序向量对 $(u, v)$：
    $ (dif x and dif y)(u, v) = dif x(u) dif y(v) - dif y(u) dif x(v) = 3 times 2 - 4 times 1 = 2, $
    恰好是 $u, v$ 张成的平行四边形有向面积！反序喂入 $(v, u)$ 则得 #box[$1 times 4 - 2 times 3 = -2$]，自动记录了定向翻转！
]
- *自动换元奇迹*：正如第 5 章楔积自动吐出二阶行列式，对极坐标求全微分 $dif x = cos theta dif r - r sin theta dif theta$ 与 $dif y = sin theta dif r + r cos theta dif theta$，直接楔积立得 $dif x and dif y = r dif r and dif theta$——雅可比行列式 $det J_Phi = r$ 被楔积自动算了出来！

对任意 $k$-形式施加统一的*外微分* $dif$（保持线性性，且对 $f dif x_(i_1) and dots$ 规定为 $dif f and dif x_(i_1) and dots$），便升阶为 $(k+1)$-形式：
- 对三维 $0$-形式 $f(x, y, z)$：$dif f = (partial f)/(partial x) dif x + (partial f)/(partial y) dif y + (partial f)/(partial z) dif z$（对应*梯度*）；
- #block(breakable: false)[对平面 $1$-形式 $omega = P dif x + Q dif y$：
  $ dif omega = dif P and dif x + dif Q and dif y = ((partial Q)/(partial x) - (partial P)/(partial y)) dif x and dif y quad ("对应格林公式的旋度！"); $]
- #block(breakable: false)[对三维 $2$-形式 $alpha = F_1 dif y and dif z + F_2 dif z and dif x + F_3 dif x and dif y$：
  $ dif alpha = ((partial F_1)/(partial x) + (partial F_2)/(partial y) + (partial F_3)/(partial z)) dif x and dif y and dif z quad ("对应高斯定理的散度！"). $]

只要光滑函数混合偏导数相等（$f_(x y) = f_(y x)$），配合楔积反对称性便恒有宇宙最简恒等式：
$ dif(dif omega) = 0 quad ("简记为" space dif^2 = 0)! $
物理中的“梯度无旋”与“旋度无散”，全都是 $dif^2 = 0$ 的化身！

=== 2. 流形积分与广义斯托克斯定理

在定向 $n$ 维流形 $M$ 上对 $n$-形式 $omega$ 做积分时，只需把积分按光滑权重拆入各张坐标卡，借助坐标卡把流形上的表达式代换回 $RR^n$ 中的普通坐标变量（数学上称为*参数拉回*），化为第 7 章 $RR^n$ 上的重积分相加即可。因为楔积携带的 $det J$ 与定理 8.2 换元公式严丝合缝抵消，最终积分结果*完全不依赖地图册的选取*！

#extension(title: "如何把多张地图上的积分无缝拼起来？——单位分解")[
  跨卡拼接流形积分的标准技术工具叫做*单位分解*（Partition of Unity）${rho_alpha}$：这是一族光滑权重函数，满足 $0 <= rho_alpha <= 1$、每个 $rho_alpha$ 仅在单张坐标卡 $U_alpha$ 内部非零，且流形上每一点处权重之和恒为 $sum_alpha rho_alpha = 1$。借此即可将整体积分拆分为各卡局部重积分之和：$integral_M omega := sum_alpha integral_(U_alpha) rho_alpha omega$。
]

#bridge(title: "直观认识曲线积分、旋度与散度（水流比喻 30 秒抓神髓）")[
  - *曲线积分* $integral.cont_(partial D) P dif x + Q dif y$：沿池塘区域 $D$ 边界逆时针划船一圈，水流场 $(P, Q)$ 顺船身推你的总做功（若曲线参数化为 $(x(t), y(t))$，代入 $dif x = x'(t) dif t, dif y = y'(t) dif t$ 即化为第 7 章定积分！）；
  - *旋度* $(partial Q)/(partial x) - (partial P)/(partial y)$：水流把水面小树叶原地拧转的强度；*散度* $nabla dot.c bold(F)$：每点向外涌水或向内漏水的源汇强度！
]

#theorem(kind: "定理", title: "广义斯托克斯定理", en: "Generalized Stokes' Theorem")[
  设 $M$ 是带边界 $partial M$（局部像半空间 ${x_n >= 0}$，对多边形等逐段光滑边界亦成立）的光滑定向 $n$ 维微分流形，边界 $partial M$ 赋予诱导定向（如平面区域取左内逆时针方向），$omega$ 是 $M$ 上具有紧支集（仅在某有限有界紧集内非零，避免无穷远处发散）的光滑 $(n-1)$-形式，则：
  $ integral_M dif omega = integral_(partial M) omega. $
]

#mfig(caption: "广义斯托克斯定理的大统一：牛顿–莱布尼茨公式、格林公式、经典斯托克斯公式与高斯散度定理，皆为同一公式在不同维度的化身！")[
  #fig-ch8-stokes()
]

#intuition(title: "一句话读懂“数学第一美诗”")[
  左边 $integral_M dif omega$ 是*区域内部所有局部微小变化（增量、涡旋、源头）的总和*；右边 $integral_(partial M) omega$ 是*穿过最外围边界 $partial M$ 的净流出总量*——相邻小块间的内部交换全部正负抵消，只剩边界！当 $M = [a, b]$、$omega = F$（$0$-形式）时，它正是本章开篇严格证明的微积分基本定理 $integral_a^b F'(x) dif x = F(b) - F(a)$！
]

#example(title: "4 行手算验证广义斯托克斯定理")[
  在单位正方形 $M = [0, 1]^2$ 上取 $1$-形式 $omega = x dif y$：先按外微分法则算得 $dif omega = dif(x dif y) = dif x and dif y$，故左边内部积分 $integral_M dif omega = integral_([0,1]^2) dif x and dif y = 1$；右边沿四条边逆时针积分：底边（$y=0, dif y=0$）为 $0$，右边（$x=1, y: 0 -> 1$）为 $integral_0^1 1 dif y = 1$，顶边（$y=1, dif y=0$）为 $0$，左边（$x=0$，故 $omega = 0$）为 $0$，总和也是 $0 + 1 + 0 + 0 = 1$，分毫不差！
]

#chapter-summary[
  - 一元导数与*微积分基本定理*确立了局部线性化与微积分互逆基石；*弗雷歇微分*将其升维为有界线性映射（雅可比矩阵），统一了链式法则、反函数定理与重积分换元公式。
  - *微分流形*用局部欧氏坐标图册与光滑过渡映射刻画弯曲空间及其切空间 $T_p M$。
  - 将外代数楔积 $and$ 赋予流形即得*微分形式*，配合外微分 $dif$（$dif^2 = 0$）与单位分解，最终凝结为全维度统一的*广义斯托克斯定理* $integral_M dif omega = integral_(partial M) omega$。
]

#exercises((
  ("基础", [求映射 $f: RR^2 -> RR^2, f(x, y) = (x^2 - y^2, 2x y)$ 在点 $(1, 2)$ 处的雅可比矩阵 $J_f (1, 2)$，并写出它在 $(1, 2)$ 附近的最佳线性近似表达式 $f(1 + h_1, 2 + h_2) approx dots$。]),
  ("基础", [利用微分形式的全微分与楔积法则，对双曲坐标变换 $x = u + v, space y = u - v$ 直接计算 $dif x and dif y$，并与雅可比行列式 $det J$ 对照！]),
  ("基础", [对 $RR^2$ 上的 $1$-形式 $omega = (x^2 + y) dif x + (x - y^3) dif y$ 计算外微分 $dif omega$，并判断是否存在光滑函数 $f(x, y)$ 使得 $dif f = omega$？]),
  ("进阶", [在单位圆周 $S^1$ 的北极球极投影 $u = phi_N (x, y) = x \/ (1 - y)$ 中，联立 $x^2 + y^2 = 1$ 与 #box[$x = u(1 - y)$]，解出逆映射 $phi_N^(-1)(u) = (x(u), y(u))$（提示：消去非零因子 $1 - y$，可顺便收获著名的有理勾股数参数公式！）。]),
  ("挑战", [设 $f(x, y)$ 是 $RR^2$ 上二阶偏导数连续的光滑函数（$0$-形式）。按外微分法则手动展开计算 $dif (dif f)$，验证混合偏导数相等（$f_(x y) = f_(y x)$）与楔积反对称性如何精准导致 $dif^2 f = 0$。]),
))
