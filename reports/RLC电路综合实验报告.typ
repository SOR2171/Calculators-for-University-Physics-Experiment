#let show_frame = true
#let primary = rgb("#1B365D")
#let muted = luma(95)
#let line_gray = luma(195)

#set page(
  width: 18.5cm,
  height: 26.0cm,
  margin: (left: 2.1cm, right: 2.1cm, top: 3.75cm, bottom: 1.75cm),
  background: context {
    if show_frame {
      let pg = counter(page).get().first()
      let total = counter(page).final().first()
      if pg == 1 {
        place(
          top + center,
          dy: 1.35cm,
          text(font: ("Noto Serif SC", "SimSun", "SimHei"), size: 17pt, weight: "bold", tracking: 0.14em)[
            实验报告
          ],
        )
      }
      place(
        top + center,
        dy: 3.4cm,
        rect(width: 15.0cm, height: 21.2cm, stroke: 0.65pt + black),
      )
      place(
        bottom + center,
        dy: -0.55cm,
        text(size: 8.2pt, fill: muted)[第 #pg 页 / 共 #total 页],
      )
    }
  },
)

#set text(
  font: ("Noto Serif SC", "SimSun"),
  size: 10pt,
  lang: "zh",
  region: "cn",
  fill: luma(25),
)
#set par(leading: 1.05em, spacing: 1.2em, justify: true)

#show heading.where(level: 1): it => block(above: 1.45em, below: 0.75em, sticky: true)[
  #set text(font: ("Noto Sans SC", "SimHei"), size: 11.4pt, weight: "bold", fill: primary)
  #box(width: 2.8pt, height: 10pt, fill: primary, radius: 1pt, baseline: 1.4pt)
  #h(0.45em)
  #it.body
]

#show heading.where(level: 2): it => block(above: 1.2em, below: 0.6em, sticky: true)[
  #set text(font: ("Noto Sans SC", "SimHei"), size: 10pt, weight: "bold", fill: luma(35))
  #it.body
]

// 通用辅助函数：三线表包装与图片卡片
#let fig-card(path, caption) = {
  stack(
    dir: ttb,
    spacing: 0.35em,
    rect(
      inset: 2pt,
      stroke: 0.45pt + luma(205),
      radius: 2pt,
      fill: white,
      image(path, width: 100%),
    ),
    text(size: 8.2pt, fill: luma(60))[#caption],
  )
}

#let group-label(title) = block(above: 0.95em, below: 0.45em, sticky: true)[
  #text(font: ("Noto Sans SC", "SimHei"), size: 9.4pt, weight: "bold", fill: primary)[▎ #title]
]

// ==================== 实验步骤 ====================
#pagebreak(weak: true)

= 实验步骤

== 1. 实验仪器准备与信号源设置
+ 开启 DH-LC-2 型 RLC 电路综合实验仪与 Keysight DSOX1202A 双通道数字存储示波器，预热并检查仪器零点。
+ 将信号发生器切换至*方波*输出模式，调节输出幅度约为 $0.995" V"$（示波器测得峰峰值 $E approx 2.15" V"$），频率调至约 $984" Hz"$（半周期 $T\/2 approx 500" "mu"s"$）。
+ 示波器 CH1 通道接入信号源输出端，用于实时监测输入方波；CH2 通道用于观测被测元件两端电压。

== 2. 一阶 RC 串联电路暂态过程观测
+ 按「信号源正极 $->$ 电阻箱 $R_N$ $->$ 电容 $C$ $->$ 信号源负极」串联连线，示波器 CH2 跨接在电容 $C$ 两端观测 $U_C$。
+ 固定电容 $C = 0.1" "mu"F"$，依次调节电阻箱 $R_N$ 为 $600" "Omega$（$tau lt.double T\/2$）、$5" k"Omega$（$tau approx T\/2$）及 $10" k"Omega$（$tau > T\/2$）[cite: 17]。
+ 调节示波器扫描时基与垂直档位使波形稳定清晰，记录各状态下的 $U_C$ 峰峰值与半周期 $T\/2$，并拍照保存对应暂态波形。

== 3. 一阶 RL 串联电路暂态过程观测
+ 将电路中的电容替换为电感 $L$，按「信号源正极 $->$ 电阻箱 $R_N$ $->$ 电感 $L$ $->$ 信号源负极」连接，示波器 CH2 跨接在电感 $L$ 两端观测 $U_L$。
+ 固定电感 $L = 100" mH"$，依次调节电阻箱 $R_N$ 为 $1" k"Omega$（$tau < T\/2$）、$300" "Omega$（$tau approx T\/2$）及 $50" "Omega$（$tau > T\/2$），注意避免电阻过小引起波形严重失真或自激[cite: 9, 17]。
+ 观测并对比不同阻值下电感电压的衰减形态，记录 $U_L$ 峰峰值并保存三组典型波形。

== 4. 二阶 RLC 串联电路暂态过程观测
+ 按「信号源正极 $->$ 电阻箱 $R_N$ $->$ 电感 $L$ $->$ 电容 $C$ $->$ 信号源负极」串联连线，示波器 CH2 跨接在电容 $C$ 两端观测 $U_C$。
+ 固定 $L = 10" mH"$、$C = 0.1" "mu"F"$，估算理论临界阻尼电阻 $R_"临界" = 2sqrt(L\/C) approx 632.5" "Omega$[cite: 8, 17]。
+ 由小到大调节电阻箱 $R_N$：先调至 $R = 300" "Omega$ 观察*欠阻尼*衰减振荡与过冲现象；再微调至 $R = 550" "Omega$，使过冲刚好消失且上升最快，记录*临界阻尼*波形；最后调大至 $R = 3" k"Omega$ 观察*过阻尼*缓慢上升波形[cite: 9, 17]。
+ 记录三种阻尼状态下的电阻值与 $U_C$ 峰峰值，拍照存档。实验结束后关闭仪器电源，整理导线与器材。

#pagebreak(weak: true)

// ==================== 实验数据处理 ====================
= 实验数据处理

// ==================== 报告头部 ====================
#v(0.25em)
#set text(size: 8.6pt, fill: luma(55))
#grid(
  columns: (auto, 1fr),
  column-gutter: 1.2em,
  row-gutter: 0.35em,
  [*信号源参数*], [幅值 $0.995" V"$、频率 $984" Hz"$ 周期对称方波],
  [*仪器分度值*],
  [$Delta R = 0.1" "Omega$，$Delta C = 10" pF"$，$Delta L = 1" mH"$（B 类不确定度按均匀分布 $u_B = Delta\/sqrt(3)$ 取值）],
)

== 1. 一阶 RC 与 RL 电路暂态数据处理
一阶电路理论时间常数 $tau_"理"$（RC 为 $R C$，RL 为 $L\/R$）的相对不确定度为 $u_r(tau) = sqrt((u_B(R)\/R)^2 + (u_B(X)\/X)^2)$（其中 $X$ 为 $C$ 或 $L$）。在周期对称方波激励下，RC 理论峰峰值比 $(U_o\/E)_"理" = tanh(T\/(4 tau_"理"))$，RL 理论峰峰值比 $(U_o\/E)_"理" = 2\/(1 + e^(-T\/(2 tau_"理")))$，据此由示波器实测 $U_o\/E$ 反演实测时间常数 $tau_"测"$。

#v(0.2em)
#{
  set par(justify: false)
  set text(size: 8.5pt)
  table(
    columns: (1.35cm, 1.55cm, 1fr, 2.75cm, 1.75cm, 1.45cm, 1.85cm),
    inset: (x: 2pt, y: 7.5pt),
    align: center + horizon,
    stroke: none,
    fill: (_, y) => if y > 0 and calc.rem(y, 2) == 0 { luma(250) } else { none },
    table.hline(stroke: 1.1pt + primary),
    table.header(
      [*电路*],
      [*状态*],
      [*元件参数*],
      [*$tau_"理"$（$mu"s"$）*],
      [*实测 $U_o\/E$ (V)*],
      [*$tau_"测"$（$mu"s"$）*],
      [*$E_r$（峰峰比）*],
    ),
    table.hline(stroke: 0.6pt + luma(110)),
    [RC ($U_C$)],
    [$tau lt.double T\/2$],
    [$R=600" "Omega$, $C=0.1" "mu"F"$],
    [$60.000 plus.minus 0.007$],
    [$2.15 \/ 2.17$],
    [$93.1$],
    [$-0.87"%"$],
    [RC ($U_C$)],
    [$tau approx T\/2$],
    [$R=5" k"Omega$, $C=0.1" "mu"F"$],
    [$500.00 plus.minus 0.03$],
    [$1.07 \/ 2.15$],
    [$457.9$],
    [$+7.66"%"$],
    [RC ($U_C$)],
    [$tau > T\/2$],
    [$R=10" k"Omega$, $C=0.1" "mu"F"$],
    [$1000.00 plus.minus 0.06$],
    [$0.640 \/ 2.15$],
    [$814.7$],
    [$+21.49"%"$],
    table.hline(stroke: 0.35pt + line_gray),
    [RL ($U_L$)],
    [$tau < T\/2$],
    [$R=1" k"Omega$, $L=100" mH"$],
    [$100.0 plus.minus 0.6$],
    [$3.96 \/ 2.15$],
    [$204.6$],
    [$-7.30"%"$],
    [RL ($U_L$)],
    [$tau approx T\/2$],
    [$R=300" "Omega$, $L=100" mH"$],
    [$333 plus.minus 2$],
    [$3.36 \/ 2.17$],
    [$372.7$],
    [$-3.06"%"$],
    [RL ($U_L$)],
    [$tau > T\/2$],
    [$R=50" "Omega$, $L=100" mH"$],
    [$(2.00 plus.minus 0.01) times 10^3$],
    [$2.37 \/ 2.15$],
    [$2445.6$],
    [$-2.01"%"$],
    table.hline(stroke: 1.1pt + primary),
  )
}
#v(-0.25em)
#text(size: 8.2pt, fill: muted)[
  注：示波器实测方波半周期 $T\/2$ 在 RC 与 RL（$1" k"Omega$、$50" "Omega$）组约为 $500.2"–"502.2" "mu"s"$（$f approx 1.00" kHz"$），在 RL（$300" "Omega$）组约为 $459.2" "mu"s"$（$f approx 1.09" kHz"$）。
]

== 2. 二阶 RLC 串联电路暂态数据处理（$L = 10" mH"$，$C = 0.1" "mu"F"$）
理论临界阻尼电阻及其 B 类不确定度传递计算如下：
$
  R_"临界,理" = 2 sqrt(L / C) = 632.46" "Omega, quad
  u(R_"临界,理") = R_"临界,理" sqrt((u_B(L)/(2 L))^2 + (u_B(C)/(2 C))^2) = 18.26" "Omega
$
修约得 $R_"临界,理" = (6.3 plus.minus 0.2) times 10^2" "Omega$，电路固有频率 $f_0 = 1\/(2 pi sqrt(L C)) = 5.03" kHz"$。欠阻尼由实测超调量 $sigma = (U_(C,"pp") - E)\/(2 E)$ 反演阻尼比 $zeta_"测" = (-ln sigma)\/sqrt(pi^2 + (ln sigma)^2)$，并与理想无内阻理论值 $zeta_"理" = R\/R_"临界,理"$ 对照。

#v(0.2em)
#{
  set par(justify: false)
  set text(size: 8.5pt)
  table(
    columns: (1.50cm, 1.45cm, 2.85cm, 1.85cm, 1fr, 2.75cm),
    inset: (x: 2pt, y: 7.5pt),
    align: center + horizon,
    stroke: none,
    fill: (_, y) => if y > 0 and calc.rem(y, 2) == 0 { luma(250) } else { none },
    table.hline(stroke: 1.1pt + primary),
    table.header(
      [*阻尼状态*],
      [*电阻 $R$ ($Omega$)*],
      [*理论判据 / 阻尼比*],
      [*实测 $U_C \/ E$ (V)*],
      [*实测反演结果*],
      [*相对偏差 / 特征*],
    ),
    table.hline(stroke: 0.6pt + luma(110)),
    [*欠阻尼*],
    [$300$],
    [$zeta_"理" = 0.474$],
    [$2.83 \/ 2.15$],
    [$sigma = 15.81"%"$，$zeta_"测" = 0.506$],
    [$E_r(zeta) = +6.73"%"$],
    [*临界阻尼*],
    [$550$],
    [$(6.3 plus.minus 0.2) times 10^2" "Omega$],
    [$2.15 \/ 2.15$],
    [$R_"临界,测" = 550" "Omega$],
    [$E_r(R_"临界") = -13.04"%"$],
    [*过阻尼*],
    [$3000$],
    [$zeta_"理" = 4.74 gt.double 1$],
    [$1.53 \/ 2.15$],
    [$tau_2 approx R C = 300" "mu"s"$],
    [慢上升未走平],
    table.hline(stroke: 1.1pt + primary),
  )
}

// ==================== 波形图展示页 ====================
#pagebreak(weak: true)

== 3. 示波器实拍暂态波形图

#group-label[（1）一阶 RC 电路暂态波形（测电容电压 $U_C$，$C = 0.1" "mu"F"$）]
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 0.35cm,
  align: center,
  fig-card("images/01_RC暂态_Uc_tau远小于半周期_135921.jpg", [图 1：$tau lt.double T\/2$（$R = 600" "Omega$）]),
  fig-card("images/02_RC暂态_Uc_tau约等于半周期_135903.jpg", [图 2：$tau approx T\/2$（$R = 5" k"Omega$）]),
  fig-card("images/03_RC暂态_Uc_tau大于半周期_积分三角波_135944.jpg", [图 3：$tau > T\/2$（$R = 10" k"Omega$）]),
)

#group-label[（2）一阶 RL 电路暂态波形（测电感电压 $U_L$，$L = 100" mH"$）]
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 0.35cm,
  align: center,
  fig-card("images/04_RL暂态_UL_tau小于半周期_尖脉冲_140631.jpg", [图 4：$tau < T\/2$（$R = 1" k"Omega$）]),
  fig-card("images/05_RL暂态_UL_tau约等于半周期_144437.jpg", [图 5：$tau approx T\/2$（$R = 300" "Omega$）]),
  fig-card("images/06_RL暂态_UL_tau大于半周期_平顶降落_140857.jpg", [图 6：$tau > T\/2$（$R = 50" "Omega$）]),
)

#group-label[（3）二阶 RLC 串联电路暂态波形（测电容电压 $U_C$，$L = 10" mH"$，$C = 0.1" "mu"F"$）]
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 0.35cm,
  align: center,
  fig-card("images/07_RLC暂态_欠阻尼过冲振荡_144319.jpg", [图 7：欠阻尼（$R = 300" "Omega$）]),
  fig-card("images/08_RLC暂态_临界阻尼参考_144248.jpg", [图 8：临界阻尼（$R = 550" "Omega$）]),
  fig-card("images/09_RLC暂态_过阻尼_144300.jpg", [图 9：过阻尼（$R = 3" k"Omega$）]),
)

// ==================== 结果分析与讨论 ====================
#pagebreak(weak: true)

= 实验结果分析与讨论

== 1. 一阶 RC 与 RL 暂态响应规律及对比
在周期对称方波激励下，一阶电路的暂态波形形态完全由时间常数 $tau$ 与方波半周期 $T\/2$ 的比值决定：
- *RC 电路（测电容电压 $U_C$，积分充放电特性）*：时间常数 $tau = R C$ 随电阻 $R$ 增大而增大。当 $R = 600" "Omega$（图 1）时 $tau lt.double T\/2$，电容充分充放电并迅速走平；当 $R = 5" k"Omega$（图 2）时 $tau approx T\/2$，$U_C$ 呈明显指数变化，实测峰峰值比 $49.8"%"$ 与周期稳态理论值 $46.2"%"$ 接近；当 $R = 10" k"Omega$（图 3）时 $tau > T\/2$，充放电远未完成即翻转，波形压缩为近似线性三角波。
- *RL 电路（测电感电压 $U_L$，微分突变特性）*：时间常数 $tau = L\/R$ 随 $R$ 减小而增大，变化趋势与 RC 相反。电阻较大时（$1" k"Omega$，图 4）$U_L$ 迅速衰减形成正负尖脉冲；电阻减至 $300" "Omega$（图 5）时呈不完全指数衰减（峰峰比误差 $-3.06"%"$）；电阻降至 $50" "Omega$（图 6）时满足 $tau > T\/2$，波形呈现平顶倾斜降落特征（误差 $-2.01"%"$）。

== 2. 二阶 RLC 串联电路电阻 $R$ 对阻尼状态的影响
固定 $L = 10" mH"$、$C = 0.1" "mu"F"$，串联电阻 $R$ 直接决定了回路阻尼比 $zeta$ 与能量耗散速率：
- *欠阻尼（$R = 300" "Omega < R_"临界"$，图 7）*：能量在 $L$、$C$ 间往复交换，电容电压 $U_C$ 产生衰减振荡并出现明显过冲，实测超调量 $sigma = 15.81"%"$，反演阻尼比 $zeta_"测" = 0.506$。
- *临界阻尼（$R = 550" "Omega$，图 8）*：波形既无过冲振荡，又能以最快速度贴合方波稳态值，处于振荡与非振荡的临界分界点。
- *过阻尼（$R = 3" k"Omega > R_"临界"$，图 9）*：阻尼耗散占主导，波形同样无振荡，但上升与下降过程显著变缓，在当前频率下尚未走平即翻转。

== 3. 主要误差来源分析
#block(
  width: 100%,
  fill: luma(250),
  stroke: 0.45pt + luma(220),
  radius: 3pt,
  inset: (x: 11pt, y: 8pt),
)[
  + *电感内阻与信号源输出内阻影响*：电感线圈直流内阻 $r_L$ 及信号源内阻与外接电阻箱串联接入回路，增大了实际总阻尼电阻，一方面使实测临界阻尼电阻箱读数（$550" "Omega$）低于理想理论值 $(6.3 plus.minus 0.2) times 10^2" "Omega$，并导致欠阻尼实测阻尼比偏高 $6.73"%"$；另一方面在 RL 电路中对电感产生分压，使尖脉冲峰峰值（$3.96" V"$）略低于理想值。
  + *元件容差与示波器负载效应*：实验箱内置电容、电感元件存在标称容差；同时示波器探头输入阻抗对高阻 RC 支路（$5" k"Omega$、$10" k"Omega$）构成轻微并联分流，导致实测反演时间常数略偏小于标称计算值。
  + *周期残余储能与频率漂移*：当 $tau > T\/2$ 时，前一周期的残余储能尚未耗尽方波即反向跳变；此外，部分组别方波频率在 $0.984"–"1.09" kHz"$ 间存在轻微漂移，给理论模型拟合引入了一定偏差。
]
