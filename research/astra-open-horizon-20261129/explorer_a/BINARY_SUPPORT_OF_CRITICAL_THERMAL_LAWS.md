# Binary support of the critical Collatz thermal laws

**Written theorem.** Let \(T\) be the shortcut map on \(\mathbb Z_2\times\mathbb Z_3\), using the binary coordinate for the parity decision. Both coordinates use the same affine branch, of real multiplier \(\lambda=1/2\) or \(3/2\). Let \(p>1\). Suppose a finite positive measure \(\mu\) satisfies, on either branch,
\[
                  \mu(E)\le\lambda^p\mu(TE)                            \tag{1}
\]
for every Borel subset of its domain. Write \(Q_h\) for the first \(h\) odd departures, \(\Lambda_h=3^{Q_h}2^{-h}\) and \(\theta=\log_3 2\). For \(\mu\)-almost every point,
\[
 \liminf_{h\to\infty}Q_h/h\ge\theta,\qquad
 \Lambda_h\ge h^{-A}\quad\hbox{eventually for every }A>2/(p-1).      \tag{2}
\]
In particular the **binary marginal alone** is supported on a fixed Haar-null set of Hausdorff dimension \(h_2(\theta)<1\), where \(h_2(u)=-u\log_2u-(1-u)\log_2(1-u)\). All couplings with arbitrary ternary marginals are allowed. No regularity of either marginal is assumed.

On a hypothetical ordinary escaping component, (1) applies to the genuine Gibbs probability \(W_q(n)\propto n^{-p}F(n)^q\) for each \(q\ge p\), to every joint weak limit, and to the profinite projection of the Patterson–Mellin critical laws. It applies separately to their invariant sectors of finite and infinite additive defect. Therefore even a thermal limit with all its mass at infinite defect has only supercritical or critical lower parity frequencies in its binary address. This excludes every fixed positive periodic binary fiber across the full ternary place, and permits genuinely aperiodic binary support. The conclusion does not require an ordinary escaping component to exist in order to apply to a measure satisfying (1). [Finite-temperature edge formula](../explorer_c/GIBBS_REAL_STRESS_AND_SIGN.md) · [Critical temperatures, finite and infinite defects](../explorer_c/CRITICAL_THERMAL_DIAGONAL.md)

## Fixed-target numerator spacing at a running low

Write a parity word of length \(h\) as \(w\), with \(q=Q_h(w)\). Write its affine map as
\[
                2^h T^h x=3^q x+B_w,\qquad \beta_w=2^{-h}B_w.
\]
Each word is an entire binary cylinder, and its ternary image is contained in \(2^h y\equiv B_w\bmod 3^q\). The integer numerators are distinct at fixed \(h,q\). Indeed, if the odd positions are \(0\le t_1<\cdots<t_q<h\), then \(B_w=\sum_{j=1}^{q}3^{q-j}2^{t_j}\). Its binary valuation gives \(t_1\). Subtract that term and repeat, with \(q=0\) separate. This is the raw-word form of the known fixed-total numerator spacing used in Tao's Lemma 6.2 and Weaver's fixed-cap analysis. [Tao](https://doi.org/10.1017/fmp.2022.8) · [Weaver 146/v1, §2](https://rstation.ai/problems/collatz/papers/146/v1)

For any set of such words with \(\beta_w\le B\), at most \(1+B/\Lambda_h\) are eligible at one terminal ternary coordinate \(y\). Indeed the numerators lie in \([0,2^h B]\) in one residue modulo \(3^q\). Iterating (1) on each word and integrating their possible overlapping images therefore gives
\[
 \mu\!\left(\bigcup_w [w]\right)
             \le \|\mu\|(\Lambda_h^p+B\Lambda_h^{p-1}).              \tag{3}
\]
The estimate keeps the actual terminal residue and needs neither a fair independent prior on the letters nor a typical terminal trit.

A running low is a date \(h\) with \(\Lambda_h\le\Lambda_i\) for all \(0\le i\le h\). The raw affine intercept is
\[
                 \beta_w=\sum_{i=0}^{h-1}c_i
                                      \frac{\Lambda_h}{\Lambda_{i+1}},
\]
where \(c_i=1/2\) at an odd departure and zero otherwise. Thus \(\beta_w\le h/2\) at a running low. For fixed \(h\), sum (3) over grades \(q\) with \(\Lambda_h\le h^{-A}\). The possible multipliers form a geometric progression of ratio three, so the total is
\[
              O_p\!\left(\|\mu\|[h^{-Ap}+h^{1-A(p-1)}]\right).       \tag{4}
\]
For \(A>2/(p-1)\) this is summable. Borel–Cantelli excludes infinitely many such low dates. If \(\Lambda_h<h^{-A}\) at arbitrarily large dates, choose a lowest multiplier up to each such date. These lowest multipliers tend to zero at least on a subsequence. Their dates \(i\le h\) are running lows with \(\Lambda_i\le h^{-A}\le i^{-A}\), contradicting (4). Intersect over rational choices of \(A\). This proves (2), including the stronger logarithmic discrepancy barrier
\[
          Q_h\ \ge\ \theta h-A\log_3 h \qquad(h\text{ sufficiently large}).
\]

The parity-vector map on \(\mathbb Z_2\) permutes the \(2^h\) cylinders at every level and preserves their first differing bit. It is an isometry to the binary shift space with its usual prefix metric. For each \(\epsilon>0\) sufficiently small, a path satisfying (2) eventually has at least \((\theta-\epsilon)h\) ones at every length \(h\). The number of allowed words at that length is at most \(2^{h h_2(\theta-\epsilon)+o(h)}\). Covering the countably many choices of starting date and sending \(\epsilon\downarrow0\) bounds the dimension by \(h_2(\theta)\). The universal set \(\{\liminf Q_h/h\ge\theta\}\) has that exact dimension by the Bernoulli-\(\theta\) measure and its almost-sure cylinder exponent. No equality of the dimension of an individual thermal measure is asserted. On an ordinary positive cycle the multiplier per lap is strictly less than one by the strictly positive affine intercept, so its periodic and preperiodic binary addresses lie outside the universal support set.

For the finite Gibbs probabilities, (1) follows directly from \(H(Tn)=\lambda H(n)\) and the positive intercept: the odd preimage at \(y\) has weight relative to \(y\) equal to \((3/2)^p(1-1/(2y))^{q-p}\le(3/2)^p\), and the even preimage has exact ratio \(2^{-p}\). All projected branch images are clopen on finite cylinders, so the same inequalities hold in weak limits, then on Borel sets by regularity. For the critical laws the factor \((d/(d+c))^{s_*}\le1\) in the inverse branch equation supplies (1) on the projected sector, including \(d=\infty\). A measure living at an ordinary positive integer \(n\) along an escaping trajectory already has \(\Lambda_h=H(T^hn)/H(n)\to\infty\); the point of (2) is the restriction on *limits* of moving ordinary sources, where the parity asymptotic is not a continuous observable.

## Ordinary polynomial survival before taking a limit

For every fixed \(0<\delta<1\) and \(0<a<\delta(p-1)/2\), in the genuine Gibbs laws as \(q\to\infty\), and in each critical Mellin mixture,
\[
      \Pr\{\exists h\le n^a:\ T^h n\le n^{1-\delta}\}\longrightarrow0 .
\]
This is a moving-clock assertion for the sampled positive integers. A visit would give \(\Lambda_h\le T^hn/n\le n^{-\delta}\), since the affine intercept is nonnegative. Hence \(\Lambda_h\le h^{-\delta/a}\). Up to any fixed date the slope is bounded below and \(n\to\infty\) in probability. For a violation at a later date, take a date \(i\le h\) minimizing the slope. If \(i\) is bounded then again \(n^{-\delta}\) is too small, and otherwise (4), summed on the remaining running lows, is arbitrarily small uniformly in the finite Gibbs probability. Critical mixtures give asymptotically full mass to temperatures \(q\ge p\); their independent-gamma comparison gives the same conclusion for the actual discrete Patterson sources. This estimate includes the possibility that a point descends after the full displayed clock interval.

## A self-contained one-window comparison for the Mellin abscissa

The following calculation was obtained independently by explorers A and C. Put \(L(n)=\log(H(n)/n)\) on an escaping component and \(s_*(p)=\sup\{s:\sum_{n\in C}n^{-p}L(n)^{-s}<\infty\}\). With \(p_0=-\log_2(1-\theta)\),
\[
 s_*(p)\ \ge\
 \begin{cases}
            \log_3(2^p-1),&1<p\le p_0,\\[2pt]
            p-h_2(\theta),&p\ge p_0.
 \end{cases}                                                        \tag{5}
\]
This improves the immediate bound \(p-1\) but is weaker than a previously available estimate throughout. PR223's physical moment note, equation (5), gives \(Z_p(q)\ll q^{1-p-\xi}\) for a fixed \(\xi>1-h_2(\theta)\), using Wren 67's ordinary fixed-barrier count. Mellin integration gives \(s_*(p)\ge p-1+\xi\), strictly stronger than (5). The one-window calculation is included to distinguish the elementary source estimate from the new support theorem. The C packet supplies the complementary finite upper from reciprocal packing. [PR223, physical moment note](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/HIGH_CORRECTED_HEIGHT_MOMENTS.md) · [Wren 67/v1, Corollary 2](https://rstation.ai/problems/collatz/papers/67/v1)

For \(n\asymp X\), \(0<\alpha\le1\), take \(h=\lfloor\log_2 X\rfloor\). If \(L(n)\le X^{-\alpha}\), every subsequent ordinary state \(y\) has \(L(y)\le L(n)\), whereas \(H(y)-y>1\) yields \(L(y)\ge\log(1+1/y)\). Thus \(T^hn\gg X^\alpha\). On the other hand \(T^hn\le H(T^hn)=\Lambda_h H(n)\ll3^{Q_h}\) since \(2^h\asymp X\). Hence \(Q_h\ge\theta\alpha h-O(1)\). All words of length \(h\) have \(O(1)\) representatives in the octave, so the sublevel population is at most \(X^{D(\alpha)+o(1)}\), with \(D(\alpha)=1\) for \(\theta\alpha\le1/2\) and \(D(\alpha)=h_2(\theta\alpha)\) otherwise. The additive defect lower gives \(L^{-1}\ll X\). Split its logarithmic size into finitely many bins of exponent width \(\epsilon\), bound each bin using its lower-end sublevel, then sum dyadic octaves and send \(\epsilon\downarrow0\). This proves \(s_*(p)\ge\inf_{0<\alpha\le1}(p-D(\alpha))/\alpha\). The minimizing \(\theta\alpha\) in the entropy range is \(1-2^{-p}\) while this is at most \(\theta\), and \(\theta\) thereafter; differentiating \(h_2\) gives (5).

Both assertions here are written proofs. No additional Lean compilation or empirical asymptotic is claimed.
