# Two square-root transition laws for Collatz characters

**Explore · PROPOSED.** We use the coding idea of [PR 251, Trace][trace] and the elementary estimates in [Edge](Edge.md), with a refinement that removes the longest gap from the coding charge. No Subspace Theorem or OpenAI preprint theorem is required. These are estimates for individual Fourier coefficients, uniform in the frequency. The total variation question in [Window](../Window.md) asks for a different norm.

## 1. Statements

Write $\gamma=\log_2 3$. Take independent gaps with $\Pr(G_i=k)=2^{-k}$ for $k\ge1$ and put
$$
 S_j=\sum_{i\le j} G_i,\qquad Z_n=\sum_{j=1}^n3^{j-1}2^{-S_j},
          \qquad e(u)=\exp(2\pi i u).
$$
In $e(h Z_n/3^{n+m})$ use modular inverses for the powers of two. Take $m\ge0$ integral, possibly depending on $n$, and $n\to\infty$. A primitive frequency has $3\nmid h$.

**Random clock.** Suppose
$$
              \frac{\gamma(n+m)-2n}{\sqrt{2n}}\longrightarrow \tau .
$$
With $\Phi$ the standard normal distribution function,
$$
 \boxed{\displaystyle
     \sup_{3\nmid h,\ |w|\le1}
        \left|\mathbb E\,w(S_n)e(h Z_n/3^{n+m})\right|
                                 \longrightarrow\Phi(\tau).}      \tag{1}
$$
The same limit holds for the supremum with $w=1$ alone. Thus in the critical window for the extra trits of [Towers §7](Towers.md), one frequency attains the limiting maximum even without a mark.

**Fixed clock at zero drift.** Suppose
$$
       \frac{s-\gamma n}{\sqrt s}\longrightarrow \xi,\qquad
             \frac{\gamma m}{\sqrt s}\longrightarrow a\ge0
$$
with finite limits. Then
$$
 \boxed{\displaystyle
     \sup_{3\nmid h}
       \left|\mathbb E\big[e(h Z_n/3^{n+m})\mid S_n=s\big]\right|
        \longrightarrow
        \begin{cases}
          1-\exp(-2a(a-\xi)/(\gamma-1)),&a>\max(0,\xi),\\
          0,&a\le\max(0,\xi).
        \end{cases}}                                               \tag{2}
$$
Here $h=2^s$ attains the limit. The difference between the two transitions is that at zero drift a large excursion can occur in the middle of a word even if its final height is small.

We also prove an additive-margin bound at all interior counts. For fixed $0<\epsilon<1/2$, if $\epsilon\le n/s\le1-\epsilon$, then
$$
     \sup_{3\nmid h}
       \left|\mathbb E\big[e(h Z_n/3^{n+m})\mid S_n=s\big]\right|
       \ll_\epsilon (1+[s-\gamma(n+m)]_+)^{-c_\epsilon}.           \tag{3}
$$
In particular any diverging positive margin suffices here. No upper for a single fixed launch follows from these coefficient bounds.

## 2. Removing the longest gap

Given $S_n=s$, put $b_i=1$ at the positions $s-S_j$, $1\le j\le n$, and zero elsewhere. This gives a uniform word of length $s$ with first bit one and $n-1$ further ones. Write $R_i$ for the count before $i$. The tower
$$
       \theta_q=[h2^{-s}]_{3^{m+q}}/3^{m+q}
$$
gives the phase $e(\sum_{i<s} b_i2^i\theta_{R_{i+1}})$ as in [Towers §3](Towers.md).

Use pairs starting at $u_j=1+2j$ through a prescribed cut $u_\ell\le s$. Set $r_j=R_{u_j}$, $a_j=s-u_j$, $q_j=m+r_j$. The centered representatives $P_j=2^{u_j}\theta_{r_j}\bmod1$ give integer centers $U_j=2^{a_j}3^{q_j}P_j$ with
$$
        2^{a_j}\mid U_j,\qquad U_j\equiv h\pmod {3^{q_j}},\qquad
                  0<|U_j|<2^{a_j}3^{q_j}/2 .
$$
Nonvanishing uses $q_j\ge1$ and $3\nmid h$. These are the original congruences of [Trace][trace]. The proof of [Edge §3](Edge.md) applies word for word with the zero congruence at two and the other one at three. In particular
$$
      U_{j+1}-U_j=2^{a_{j+1}}3^{q_j}z_j,\qquad |z_j|\le6 .
$$

Fix the count $v=r_\ell-1$ in the $2\ell$ paired positions and assume $v/(2\ell)$ lies in a fixed compact subinterval of $(0,1)$. Use the uniform law on that slice. Write $t_1<\cdots<t_k$ for the retained dates after erasing loops as in Edge. If $k>0$ include the two end gaps, taking
$$
         d_0=t_1,\qquad d_i=t_{i+1}-t_i\ (1\le i<k),\qquad
                      d_k=\ell-t_k .
$$
Choose a largest gap $d_*$ and put
$$
             T=\sum_{j=0}^k \log_2(1+d_j)-\log_2(1+d_*).
$$
For any fixed $\nu>0$ the full retained trace $(t_i,q_{t_i},z_{t_i})_{1\le i\le k}$ now has a binary prefix code of length
$$
                              C_\nu k+\nu T.                       \tag{4}
$$
Indeed, if a largest gap is at an end, the code of Edge already gives this. Otherwise split first at that largest gap. Since $d_*\ge\ell/(k+1)$, specifying $\lfloor\log_2 d_*\rfloor$ by its difference from $\lfloor\log_2\ell\rfloor$ costs $O(1+\log(k+1))$ bits, as do the two rounded valuation differences for the split. The same size margin as in Edge makes the rounded congruences determine the intermediate center. Then use the original code on each side. One initial bit distinguishes the cases. This proves (4).

A specified trace has probability at most
$$
 C^{k+1}\sqrt\ell\prod_{j=0}^k(1+d_j)^{-1/2}
                                  \le (C')^k 2^{-T/2}.              \tag{5}
$$
The first bound uses independent binomial segments with bias $v/(2\ell)$ and divides by the mass of their prescribed total. The cost $\sqrt\ell$ is absorbed using $1+d_*\ge\ell/(k+1)$. Let $E_L$ mean there is a retained date in $[L,\ell-L]$, $L\ge1$. Then the sum of the gaps other than a largest one is at least $L$, so $T\ge\log_2(1+L)$. Using (4) with $\nu=1/4$ to sum (5) yields, for a sufficiently large constant $C_*$,
$$
                  \mathbb E\,2^{-C_* k}1_{E_L}\ll (1+L)^{-1/4}.
$$

As in [Edge §4](Edge.md), let $F$ be the product of the phase moduli obtained by averaging the mixed orientations. We claim
$$
                        \mathbb E\, F1_{E_L}\ll (1+L)^{-c}          \tag{6}
$$
uniformly over the prescribed counts in range. To see why conditioning here costs no power of $\ell$, split the pairs in half. In the first half count active left endpoints $|P_j|>1/20$. In the second count active right endpoints $|P_{j+1}|>1/20$, reading backwards from the known final count. Call these counts $A_1,A_2$ and the respective products $F_1,F_2$. Then $k\le2(A_1+A_2)+2$ by the center difference formula, allowing the shared middle endpoint. Each mixed orientation factor at an active endpoint is at most $\cos(\pi/80)$ by the factor three or four in Edge.

For either half alone its marginal on the count slice is dominated by a constant times its independent law of bias $v/(2\ell)$, by the binomial maximum bound for the complementary half. Thus $\mathbb E(F_i\lambda^{-A_i})\ll1$ for some fixed $\lambda<1$ by the sequential conditioning in Edge. In the independent reverse computation stop the comparison if $r_j$ would drop below one. The factor for a mixed pair can always be computed from the known right count before reading it. One can therefore include the current factor and assign no more activity after underflow, which never happens on the true slice. Cauchy–Schwarz gives
$$
                 \mathbb E(F\lambda^{-(A_1+A_2)/2})\ll 1 .
$$
For $k$ at most a sufficiently small constant times $\log(1+L)$ use the bound from (5) on $E_L$. For larger $k$ use this product estimate. This proves (6).

## 3. An excursion forces a middle transition

Set $X_i=i-\gamma R_i$ for $0\le i\le s$. At a pair cut,
$$
          s-u_j\le \log_2 |U_j|
                      \le s-X_{u_j}+\gamma m-1 .
$$
The lower bound uses integrality and nonvanishing. Suppose $X_{u_\ell}-\gamma m\ge L$ with $L\ge20$. No center at a date $j< L/10$ can equal a center at a date $j>\ell-L/10$. Indeed the former log size is at least $s-1-L/5$, while the latter is at most $s-1-4L/5$ since the walk changes by at most two per pair. Also $\ell\ge (L-1)/2$. Thus $E_{L/10}$ holds. Otherwise the retained list passes from the early to the late dates with an unchanged center, using the endpoints if necessary.

Fix $\ell\gg s$. In the whole conditioned word the paired count $v$ lies in $[\epsilon\ell,(2-\epsilon)\ell]$ except with exponentially small probability. Generate the $s-1$ free bits independently at bias $(n-1)/(s-1)$, use the binomial tail for the prefix and pay $O(\sqrt s)$ to condition. Given $v$ the prefix has exactly the uniform law of §2. Write $F^{\rm all}$ for the product of moduli on all full pairs through $u_{\lfloor(s-1)/2\rfloor}$. Applying (6) to the prefix bounds the whole product as well, giving
$$
   \mathbb E\left[F^{\rm all}1_{\{X_{u_\ell}-\gamma m\ge L\}}
       \mid S_n=s\right]\ll (1+L)^{-c}.                         \tag{7}
$$
Here $1\le L\le s$, with the bounded range absorbed in the constant. In particular the phase average on this event has the same bound, even after inserting any mark of modulus at most one measurable in the pair totals and any unpaired bit. Conditional on these data the mixed orientations are independent fair choices and all contributions from outside each pair stay fixed as its orientation varies.

At the last pair cut $X_{u_\ell}\ge X_s-1=s-\gamma n-1$, proving (3).

## 4. Random clock

In fact both suprema in (1) are
$$
         \Phi\left(\frac{\gamma(n+m)-2n}{\sqrt{2n}}\right)
                  +O(n^{-c'})
$$
for some absolute $c'>0$, uniformly over $m\ge0$. Put $t=\gamma(n+m)$. The probability of any value of $S_n$ is $O(n^{-1/2})$, for instance by the formula $\binom{s-1}{n-1}2^{-s}$ whose maximum occurs at $s=2n-2,2n-1$ for $n>1$. The ranges $s<3n/2$ or $s>3n$ cost exponentially little by the geometric moment generating function. For $s>t$ in the remaining range apply (3) with some $0<c<1$, using the point bound up to $t+\sqrt n$ and the uniform saving $O(n^{-c/2})$ beyond. Thus the contribution from $s>t$ is $O(n^{-c/2})$ even with marks. The remaining mass is $\Pr(S_n\le t)$, equal to the stated normal approximation with error $O(n^{-1/2})$ by Berry–Esseen, since the gap has mean two, variance two and finite third moment.

For attainment let $s_*=\lfloor t-4\log_2 n\rfloor$ and $h=2^{s_*}$. On $S_n\le s_*$ all powers of two in the denominators divide $h$, so the modular phase equals the real $e(2^{s_*-t} Z_n)$. Using $|1-e(z)|\ll\sqrt{|z|}$ and $\sup_n\mathbb E\sqrt{Z_n}<\infty$ from [Towers §6](Towers.md), replacing this by one costs $O(n^{-2})$ in expectation. The remaining strip $s_*<S_n\le t$ has probability $O(n^{-1/2}\log n)$. This proves the estimate with $w=1$ and gives (1).

## 5. Fixed clock at zero drift

Under the assumptions of (2), linearly interpolate $X_i/\sqrt s$ at times $i/s$. The path converges in distribution on $C[0,1]$ to
$$
               Y(u)=\xi u+\sqrt{\gamma-1}\,B^0(u),
$$
where $B^0$ is the standard Brownian bridge.

For details, generate the free bits at bias $p=(n-1)/(s-1)$ before conditioning on their total. For fixed times strictly between zero and one the successive blocks have lengths $l_i$ with positive limiting proportions, including the last block. Their count probabilities at $p l_i + z_i\sqrt s$ for bounded $z_i$ on the lattice are, uniformly by Stirling,
$$
   \frac{1+o(1)}{\sqrt{2\pi p(1-p)l_i}}\,
     \exp\left(-\frac{s z_i^2}{2p(1-p)l_i}\right).
$$
Multiply the point estimates subject to $\sum z_i=0$ and divide by the analogous estimate for the full length at zero deviation. These Riemann sums give independent normal increments conditioned to sum to zero. Tails can be truncated since each proper block's marginal is dominated by a constant times its unconditioned law using its complement. For tightness, the same domination on either half gives a fourth moment bound $C l^2$ for any centered increment over $l$ bits in a half, by expanding the independent fourth moment. Split across the midpoint if needed. After interpolation and normalization the fourth moments of centered increments are $O(|u-v|^2)$, also on subintervals of a single step by linearity, implying tightness by the Kolmogorov criterion. The fixed first bit costs $O(1/\sqrt s)$, the linear trend tends to $\xi u$ and $\gamma^2p(1-p)\to\gamma-1$.

Let $M_s$ be the maximum of $X_i$ over $i=0,s$ and the pair cuts. This depends only on the pair totals and the unpaired bit. It differs from the full maximum by at most two. Consequently $M_s/\sqrt s$ converges to $\max Y$. Its limiting distribution function is the right side of (2), continuous also at $\max(0,\xi)$. Indeed for a Brownian motion of variance rate $\gamma-1$ conditioned to end at $\xi$, reflection after hitting level $a>\max(0,\xi)$ gives a crossing probability equal to the ratio of the time-one densities at $2a-\xi$ and $\xi$. This yields the displayed formula and continuity gives the threshold value.

Fix $\delta>0$. On $M_s\le\gamma m-\delta\sqrt s$ the choice $h=2^s$ gives a phase uniformly tending to one, since now in real arithmetic
$$
        \frac{2^s Z_n}{3^{n+m}}
          =\sum_{i<s:\ b_i=1}2^i3^{-m-R_{i+1}}
          =\frac13\sum_{i<s:\ b_i=1}2^{X_i-\gamma m}
          \le \frac{s}{3}\,2^{2-\delta\sqrt s}.
$$

On $M_s>\gamma m+\delta\sqrt s$ the phase average restricted to this event tends to zero uniformly in $h$ primitive. Indeed, for fixed $K$ use the pair cuts with indices $\ell=\lfloor j\lfloor(s-1)/2\rfloor/K\rfloor$, $1\le j\le K$. If some such cut exceeds $\gamma m+\delta\sqrt s/2$, bound its contribution in absolute value by (7) and sum over the grid. This is valid for the union since we bound a nonnegative product after averaging orientations. The remaining high paths have oscillation at least $\delta/2$ in the rescaled walk over some interval of length at most $2/K$ for large $s$. Their limiting upper probability tends to zero as $K\to\infty$ by tightness.

The intermediate strip has limiting upper probability tending to zero with $\delta$ by continuity. Bounding the low event by its probability for arbitrary $h$, and using the attaining frequency there, proves (2).

## 6. Several separated trit levels on the same path

Take finitely many nonnegative trit levels $m_j$ with distinct limits $a_j=\lim\gamma m_j/\sqrt s$, under the fixed-clock assumptions of (2). On a single word define the circle coordinates
$$
                   U_j=\frac{2^s Z_n}{3^{n+m_j}}\pmod1 .
$$
The law of the whole interpolated path in §5 together with these coordinates converges to the following law. First draw $Y$ as in §5 and put $M=\max Y$. Conditional on $Y$,

* the coordinates with $a_j>M$ equal zero,
* the coordinates with $a_j<M$ are independent uniform circle points.

The equalities $a_j=M$ have probability zero. Thus the limit describes which of several widely separated groups of leading trits are visible at once. The independence is a property of the limiting finite list. At every finite stage adjacent levels satisfy an exact multiplication-by-three relation.

To prove the assertion, test with a bounded continuous function of the path times a character $e(\sum_j l_j U_j)$ for fixed integers $l_j$. One may replace the path by its interpolation at pair cuts and endpoints. Their sup distance is $O(1/\sqrt s)$ and tightness gives convergence of the expected difference to zero. Partition according to the position of $M_s/\sqrt s$ between the $a_j$, omitting strips of fixed width $\delta$ about those levels. On each remaining event replace all coordinates with $a_j>M_s/\sqrt s$ by zero, at a uniform error tending to zero as in §5. With no remaining nonzero $l_j$, use weak convergence of the path.

Otherwise let $j_*$ be the highest remaining level with nonzero coefficient. The character has denominator $3^{n+m_{j_*}}$ and numerator multiplier
$$
                  2^s\sum_{a_j\le a_{j_*}} l_j3^{m_{j_*}-m_j}.
$$
Its order at three equals the fixed $v_3(l_{j_*})$ for large $s$, since the level differences diverge. After cancellation the effective extra level is $m_{j_*}-v_3(l_{j_*})$. If this is negative, use the same estimates starting at a later first cut $u_0$ after at least $1+v_3(l_{j_*})$ ones, so all ternary exponents are positive there. More precisely, choose a fixed odd first cut $u_0$ large enough that having fewer ones before this cut has arbitrarily small limiting probability, by the binomial limit on initial segments. Condition on these first bits. The proof of (4)–(7) from this cut is unchanged except for $O(u_0)$ in the early log-size bound. The omitted initial phase is fixed, and the pair cuts after $u_0$ have the original alignment. For the high excursion the margin is at least a fixed multiple of $\delta\sqrt s$, so this bounded cost has no effect. Let the negligible initial probability tend to zero. Thus (7) and the grid argument in §5 give cancellation even with the path test and partition as marks. Sending $\delta\downarrow0$ and using density of the characters proves the claimed joint limit.

There is also a random-clock version. Suppose the levels satisfy
$$
       \frac{\gamma(n+m_j)-2n}{\sqrt{2n}}\longrightarrow\tau_j
$$
for distinct finite $\tau_j$. Take the same circle coordinates with $s=S_n$ in their numerators. Jointly with $(S_n-2n)/\sqrt{2n}$ they converge to a standard normal $G$ with coordinates conditionally zero when $\tau_j>G$ and independent uniform when $\tau_j<G$. Indeed partition according to the clock, again omitting fixed strips. On the low side the half-moment estimate of §4 gives the replacement by zero. For the highest surviving nonzero character the effective extra level is now positive, and (3) on each clock slice gives cancellation. Remove the strips by the normal limit. In both versions the coordinates are tested on the circle, so no point-mass assertion at a specific finite residue is intended.

## 7. Bounded checks

Run `python3 -B check_profile.py` here. The checks cover the rational phase identities, center congruences, the omitted gap, and the middle transition forced by an excursion. They do not test convergence rates or determine the limiting laws.

[trace]: https://github.com/GettysburgResearch/collatz/blob/d78dda3d0145b3c4ed37572f47dfcb0df11d27d3/research/inverse-circuits-20261220/mixing/TRACE.md
