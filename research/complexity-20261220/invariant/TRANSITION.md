# Which Walsh degrees carry the first-trit bias?

**PROPOSED, source-qualified.** The two mean values come from [PR 234, CROSSING][C]. We use the conditional terminal comparison in [PR 239, TRANSITION §§2–5][P], the two-tape estimates in [TRANSLATE][T] and [BLOCK][B], [PR 232, TOWERS][W], and their proposed dependencies. The new step here is a change of binary numerator bits at a **single denominator depth**, as opposed to fixed translations averaged over depths. The arithmetic threshold from the rational Subspace Theorem is ineffective.

## 1. A critical real size and the two labels

Use $T(2v)=v$, $T(2v+1)=3v+2$, extending by parity at two to positive rationals of denominator a power of three. Let $S$ be the next-odd map, $o(m)$ the odd part of m, and $Q_j$ the number of odd departures through j shortcuts. Let f be a Boolean mark on ordinary positives with natural mean p and **global** invariance $f\circ T=f$. Write $\beta=\pi(f)=\pi_*(f)$ for its mean under the limiting odd rational landing laws in [PR 239, LAW][L]. The equality uses invariance and $\pi_*=\tfrac32\pi-\tfrac12 S_*\pi$.

Let $d\to\infty$, fix real s, and take
$$
          n=2d+s\sqrt{2d}+o(\sqrt d).
$$
Draw m uniformly from the integers $[2^n,2^{n+1})$. Its n free positions run from 0 to $n-1$ starting at the bottom. Define
$$
       Y_d(m)=S^d(o(m)/3^d),\qquad
       F(m)=f(Y_d(m)),\qquad
       W(m)=\mathbf1_{Q_n(m/3^d)\ge d}.
$$
The first expression is always an odd positive integer. Even if the denominator cancels early, the **displayed** d odd departures are used. The invariance makes F equal to the mark at the first integer reached. In particular $F_d(3m)=F_{d-1}(m)$ when subscripts denote denominator depths at the same numerator convention. This last identity can fail for a mere visit mark with one exceptional edge. A finite version for the Collatz problem is given in §5.

Let $a=\Phi(s)$, with $\Phi$ the standard normal cumulative distribution function, and put
$$
       b=ap+(1-a)\beta,\qquad
       R=F-\beta-(p-\beta)W,\qquad
       V_0=a p(1-p)+(1-a)\beta(1-\beta).
$$
Thus R measures the error after using the two conditional means. Both $F$ and $W$ are tables on the ordinary binary digits of m. This differs from [the product degree on a compact trit address](../landing/DEGREE.md) and [the invariant mark at an ordinary integer](../landing/BINARY.md).

For a real table G let $\widehat G(B)$ be its Walsh coefficient on subset B with probability normalization. Use the **unnormalized** nonconstant energy measure
$$
         \mathcal E_n(G)=\sum_{B\ne\varnothing}|\widehat G(B)|^2
                                                \delta_{|B|/n}.
$$
The mean mode is reported separately.

**Theorem.** The means of $W,F,R$ tend respectively to $a,b,0$. As measures on $[0,1]$ we have
$$
 \begin{aligned}
   \mathcal E_n(W)&\ \Longrightarrow\ \int_0^1\delta_{t/2}\,k_s(t)\,dt,\\
   \mathcal E_n(R)&\ \Longrightarrow\ V_0\,\delta_{1/2},\\
   \mathcal E_n(F)&\ \Longrightarrow\
              (p-\beta)^2\int_0^1\delta_{t/2}\,k_s(t)\,dt
                         +V_0\,\delta_{1/2},\\
   k_s(t)&=\frac{\exp(-s^2/(1+t))}{2\pi\sqrt{1-t^2}} .
 \end{aligned}                                                     \tag{1}
$$
In fact the spectral measures of the **locations** have the same limits with $\delta_{t/2}$ replaced by the point mass at $\tfrac12\mathbf1_{[0,t]}(z)\,dz$, and $\delta_{1/2}$ by that at $\tfrac12\,dz$. Here the location measure attached to B is $n^{-1}\sum_{i\in B}\delta_{i/n}$. No positivity of the limiting variance is required.

Consequently the entire projection of F on degrees through $(1/2-\epsilon)n$ agrees in squared norm up to $o(1)$ with the corresponding projection of $\beta+(p-\beta)W$, for every fixed $0<\epsilon<1/2$. In particular for every unit-$L^2$ test of that degree the two correlations differ by $o(1)$, uniformly over tests. At $s=0$ the limiting nonconstant energy through degree $\lfloor n/4\rfloor$ is exactly $(p-\beta)^2/12$. **The difference in the two means is the only source of energy strictly below half the word.** The atom in (1) does not prescribe the fraction of variance captured at the exact cutoff $n/2$.

There is also a single-toggle formula. Write $m^i=m\mathbin{\mathrm{xor}}2^i$. In mean absolute error over the free i,
$$
 \Pr(F(m)\ne F(m^i))=
      2b(1-b)-2(p-\beta)^2\int_0^{i/n} k_s(t)\,dt+o(1).           \tag{2}
$$
At critical centering, disagreement in a shrinking neighborhood of the middle digit, with n taken to infinity first, is therefore $2b(1-b)-(p-\beta)^2/6$. This does not assert an estimate at the particular index $\lfloor n/2\rfloor$. The ordinary-integer formula in FLIPS has a different kernel.

## 2. The grades share only the initial tape

Fix r positive and toggle positions $0\le i_1<\dots<i_r<n$ in m to give $m^I$. We work up to errors tending to zero in mean absolute value over these tuples, with normalization $n^{-r}$. Discard positions within $\eta n$ of either end or of one another at cost $O_r(\eta)$ and retain fixed $\eta>0$ until the end. Let $i=i_1$.

For $j=1,2$ set $x_j=m_j/3^d$, $m_1=m$, $m_2=m^I$. Take $B_*=\lfloor K\sqrt d\rfloor$, $u=n-B_*$ with K a large fixed constant, and put
$$
              Z_j=(2Q_u(x_j)-u)/\sqrt{2d}.
$$
We claim that when $i/n\to z$ their model limit is a pair of standard normal variables of correlation z. This means that the bounded Lipschitz distance to the model with parameter $i/n$ tends to zero in the stated average. One can condition on any prescription of the original toggled bits.

First implement the toggles as translations with fixed signs, working initially on an unrestricted Haar binary input modulo $2^n$. Rational inputs with denominator $3^d$ use its inverse at two. The first i steps agree in parity. At the finitely many prescribed digit dates discard their bounded contributions to the normalized sums. At all other dates each centered parity is a fair martingale increment given the common prefix, since both unread slopes are odd binary units. To prove independence of the increments after i in the limit it suffices to make the fraction of dates with equal cumulative counts negligible. Indeed [BLOCK §§3–5][B] gives negligible off-tie bracket by the unequal-slope congruence and jump-walk occupation estimates there, or use [RATES (1)][RATES] conditionally on the prefix through i. The rational offsets and common denominator can be replaced by their binary residues on this finite tape, using a common Haar variable $m/3^d$ and fixed shifts. These off-tie probability estimates for fixed translations transfer by bounded density under the digit prescription. For the bracket defined in the digit filtration, each parity sign is a predictable sign times the same fresh sign, so its product on the two arms is exactly the summand in the bracket except at the finitely many prescribed dates. The bounded-increment martingale central limit theorem then gives the claimed correlation. We detail the tie estimate because a tiny **real** displacement is insufficient here.

### A grid for the displacement

Group the tuples by offsets $g_a=i_a-i$, so $g_1=0$. For fixed signs write the difference of the numerators as $2^i D_0$ where $D_0=\sum_a\epsilon_a 2^{g_a}$. At date j after i, only positions $i_a<j$ affect the parity history. Divide the time range at all toggles. On each segment use the **partial** translation given by the past toggles only and use $D_0$ for its multiplier, reversing the order of arms if convenient. Their actual parity histories are unchanged. For each date this is one of finitely many complete fixed-translation experiments obeying the same marginal fair bounds. For tie occupation discard dates within $\delta n$ of a toggle or the endpoint n, at cost $O_r(\delta)$, for fixed small $\delta>0$.

At a tie of count Q after j steps put $l=d-Q$ and $v=j-i$. On prefixes of probability tending to one at all retained dates, $l\gg_\delta n$ and $v-\max g_a\gg_\delta n$ over the partial list. The first assertion uses the fair binomial tails and $n=2d+O(\sqrt d)$. For the difference $\Delta$ of the two current states one has
$$
              e=2^v\Delta-D_0/3^l\in\mathbb Z,\qquad
                         |2^{-v}e|\le 2n^{10}.                    \tag{3}
$$
In fact the affine intercept at every step is bounded by $n^{10}$ with high probability simultaneously by the square-root contraction in [BLOCK §2][B]. Before division by $2^j$ the difference of the intercept numerators is a multiple of $2^i$, since the first i parities coincide and each later contribution has this factor. This gives the integrality in (3) even after removing i powers of two. The linear difference is $2^{-v}D_0/3^l$. At a tie the current difference and both intercepts are prefix data. These conclusions do not bound either large real state separately.

Use $D=5n$ and $G\in[2^{50n},2^{50n+1})$ satisfying $3^D G\equiv D_0\pmod{2^{50n}}$, fixed across i. As in [TRANSLATE (4)][T],
$$
              d^*=(G3^{D-l}+e)/2^v
$$
is a positive integer agreeing with $\Delta$ through $50n-v$ low digits. A fresh-tape comparison can use it. The first current state is Haar conditionally on the common prefix, as its slope is a binary unit.

### Why sparse numerators of exponential size still work

Use the exact array of [TRANSLATE §3 (5)–(6)][T] with its size parameter set to n, so $Q_*=200n$, $P_*=\lfloor\log_2 G-\gamma Q_*\rfloor$ and $\gamma=\log_2 3$. The normalized array input is $G2^{-P_*}3^{-Q_*}$. Use block length $H=\lfloor\theta n\rfloor$ small relative to $\delta n$. The rectangles about bit $v+O(H)$ and row $D-l+O(H)$ in that note are in the interior, since $\log_2 G\ge50n$, $v\le n$ and $l\le d$. The rounding argument there says a failure of normality yields $p'=v+O(H)$, $l'=l+O(H)$ and a signed residue w with
$$
            3^{l'} w\equiv D_0 \pmod{2^{p'}},\qquad
                 |w|\le 2^{p'-c H}                                \tag{4}
$$
for some absolute $c>0$. Both $p'-\max g_a$ and $l'$ still have positive linear margins. In particular w is odd. We verify the required exclusion without a subexponential size assumption on $D_0$.

First $v_3(D_0)=o(n)$ uniformly on these separated lists. Otherwise apply the rational Subspace Theorem to the vector of powers $2^{g_a}$ with coordinate forms at infinity and at two, replacing one coordinate by the signed sum at three. The product of the local absolute values is $3^{-v_3(D_0)}$, exponentially small at heights at most exponential. Any fixed rational dependence on a subsequence is impossible by the linearly separated two-orders. For one term the assertion is immediate.

Next use the vector $(3^{l'}w,(2^{g_a})_a)$, with coordinates at infinity and three and the first coordinate replaced by the signed difference at two. The local product is at most $|w|2^{-p'}\le2^{-cH}$. Thus (4) infinitely often would force a fixed relation
$$
                  A 3^{l'}w+\sum_a C_a 2^{g_a}=0
$$
on a subsequence, with integer coefficients not all zero. Reducing modulo $2^{p'}$ gives $\sum_a(C_a+A\epsilon_a)2^{g_a}=0\pmod{2^{p'}}$. The unique least two-order excludes this unless every coefficient vanishes. Hence $A\ne0$ and $3^{l'}w=D_0$, contradicting the three-order bound. This proves normality.

### Summing over the bit location instead of the depth

At fixed j, group i in consecutive bins of length at most $H/100$, splitting at changes of the partial list. Use a regular partition with at most a bounded number of extra end bins per change. Within one bin take the common horizontal interval of width H beginning at $(v_0+2H-P_*)/\gamma$, where $v_0$ uses its first i. The vertical band centers of width $\sqrt H$ from TRANSLATE are
$$
                Q_*+P_*/2+D-l-v/2 .                              \tag{5}
$$
On $|Q-j/2|\le n^{2/3}$ these centers range over an interval of length $O(H)$ for fixed $\theta$ and large n. Stack consecutive rectangles of height $H/32$ as in [TOWERS §2 (5)][W], with spare rectangles at each end. The same slicing count as in [FLIPS §5](../landing/FLIPS.md) excludes $O(\sqrt H)+O(\epsilon H)$ half-integer centers per bin. The first term counts bands meeting cuts. For the second sum the bad lengths using that each vertical point lies in $O(\sqrt H)$ candidate bands, excluding those more than half bad. The constants in these counts are independent of $\theta$.

For each fixed center the sum over i of its probabilities before requiring a tie is $O_\delta(1)$. Indeed at date j the marginal Q is exactly binomial and the translates from $-v/2$ have spacing $1/2$. Consequently discarded centers cost $O_\delta(\epsilon n)+o(n)$ summed over i at each j. At every retained tie the changed-bit sampling distribution from TOWERS uses
$$
      m'=p'-v,\quad q'=i'-(D-l),\quad
      H<m'<5H,\quad |q'-m'/2|=O(\sqrt H),
$$
where $i'$ is the sampled array row. The test $\operatorname{dist}(3^{q'}d^*/2^{m'},2\mathbb Z)\ge1/3$ follows from the changed bit and (3), with error $O(n^{10}3^{q'}/2^{m'})=o(1)$. These are precisely the translated rectangular distribution and separation in [TRANSLATE §4][T]. By TOWERS the conditional expected increase of the absolute count gap over $6H$ further dates is $\gg_\epsilon\sqrt H$. Use this with the fixed **partial translation** continued unchanged on that interval. No new toggles enter it by the margins, and its fresh input has no digit restrictions at this stage.

All other one-step conditional drifts of the absolute gap are nonnegative. Each is counted at most $6H$ times, and the expected final absolute gap is $O(\sqrt n)$ by the two binomial marginals on the partial-translation experiment. Sum separately for its finitely many choices. The resulting bound on the expected tie fraction summed over i and divided by n is
$$
         O_r(\delta)+O_{r,\delta}(\epsilon)
                           + O_{r,\epsilon}(\sqrt\theta)+o(1).
$$
Send n up, then $\theta,\epsilon,\delta$ down in that order. The bound is uniform over the fixed gaps. Summation over $O(n^{r-1})$ gap lists and bounded density for the digit prescriptions prove the stated normal comparison after $\eta$ decreases to zero.

## 3. The last $O(\sqrt n)$ bits

The cut at u above leaves $B_*$ fresh leading bits. Write $m=2^u v+c$, $0\le c<2^u$, so $2^{B_*}\le v<2^{B_*+1}$. All toggles are among the bits in c. Conditional on their prescription, write $m_j=2^u v+c_j$. Let
$$
         r_j=d-Q_u(x_j),\qquad
         \rho_j=\frac{2r_j-B_*}{\sqrt d}
                        =-\sqrt 2(s+Z_j)+o(1).
$$
By the marginal fair law $Q_n-Q_u-B_*/2=o_{\Pr}(\sqrt d)$, so W on either arm agrees up to $o(1)$ probability with $\mathbf1_{\rho_j<0}$. Fixing limiting locations with $z<1$, both $\rho_j$ and their difference have continuous limiting laws. Restrict as in [PR 239, TRANSITION (2)][P] to
$$
      c_0\le |\rho_j|\le C,\qquad |\rho_1-\rho_2|\ge c_0.
$$
Use large fixed C, small $c_0>0$ and K sufficiently large relative to C, so that all $r_j>0$. These restrictions can lose arbitrarily little limiting mass for locations separated from 1. We recall the precise terminal comparison needed, since the two arms use the **same** leading bits v.

By the affine formula, at date u the states are $v/3^{r_j}+c'_j$ with $|c'_j|\le2n^{10}$ outside negligible prefix events. Their fractional parts are determined by the numerator residues
$$
                U_j=v+2^{-u} c_j\pmod{3^{r_j}} .
$$
This uses only $0\le c_j<2^u$ and the fair intercept bound. In [TRANSITION §§3–5][P] take its scale $M=\sqrt d$, its residual depths $r_j$ as here, and $R_*=\max r_j$. Splitting $v=v_0+3^{R_*}w$ makes the residue $v_0$ asymptotically uniform in total variation, since $B_*-\gamma R_*\gg\sqrt d$ at the chosen K. On each row the two remaining slopes in w have exponents $R_*-r_j$ separated by a positive multiple of $\sqrt d$. The translated-row comparison [HEIGHTS §1][H] there is uniform in $c'_j$. After the physical cut at $2^{\lfloor\epsilon\sqrt d\rfloor}$ that proof replaces the grades by independent rounded normals using simultaneous counted joins in each bin. It uses bounded density for the individual $U_j$ only. In particular it requires no independence of these two residues or small difference between their translations.

On the side $\rho_j<0$ the remaining depth at this second cut is negative, giving the ordinary mean p after the angular average. On the side $\rho_j>0$ it is positive, giving $\beta$ after the compact landing average. The latter mean uses global invariance also on nonunit residues. The squared-norm error in [TRANSITION (10)][P] is made small by increasing K after the other limits of that comparison. These arguments apply along every subsequence of allowed prefix data on which the $\rho_j$ converge, hence uniformly for those data in the stated successive limits. They apply to either single arm as well. Thus given the sign choices of the two limiting normal grades, the marks are asymptotically independent with respective means
$$
          \beta+(p-\beta)\mathbf1_{Z_j>-s}.
$$
Precisely, the assertion concerns expectations with the early indicators and products of the marks, with errors tending to zero by first taking d large at fixed auxiliary parameters, then removing the terminal-comparison errors as in that reference and the grade restrictions. The bounded-Lipschitz comparison of §2 transfers to the sign tests by the continuous marginal laws. For the spatial averaging one can discard a zero-density set of locations using Markov's inequality with slowly shrinking tolerance for the path comparison, then apply the preceding argument to any retained sequence with limiting locations. This proves the averaged absolute error assertions.

## 4. Extracting the spectrum

For standard normals $Z,Z'$ of correlation z the covariance of $\mathbf1_{Z>-s},\mathbf1_{Z'>-s}$ equals
$$
                         C_s(z)=\int_0^z k_s(t)\,dt.
$$
Indeed the correlation derivative of the bivariate density equals its mixed spatial derivative by differentiating the Gaussian formula. Integrate over the two thresholds to get the value of the density at $(-s,-s)$ and start with independent normals. Thus $C_s(1)=a(1-a)$ by continuity.

The preceding comparisons give, for any fixed nonempty number of toggles at I in averaged absolute error, the centered correlations
$$
 \begin{array}{c|c}
 \text{table}& \operatorname{Cov}(G(m),G(m^I))\\ \hline
 W&C_s(i_1/n)+o(1)\\
 R&o(1)\\
 F&(p-\beta)^2 C_s(i_1/n)+o(1).
 \end{array}                                                       \tag{6}
$$
The one-arm laws give the stated means and limiting variances $a(1-a)$, $V_0$ and $b(1-b)$ respectively. For r independent uniform locations, repeated positions cost $O_r(1/n)$. The Walsh identity for the average centered correlation is the integral of $(1-2x)^r$ against $\mathcal E_n(G)$. Averaging the W entry in (6) over the positions gives
$$
          \int_{[0,1]^r} C_s(\min z_j)\,dz
                               =\int_0^1 (1-t)^r k_s(t)\,dt.
$$
This and the total masses determine all moments. Since $b(1-b)=V_0+(p-\beta)^2 a(1-a)$, (1) follows. Allowing fixed continuous weights at each location gives the joint moments of integrals against the signed spectral location measure $n^{-1}\sum_{i=0}^{n-1}(-1)^{\mathbf1_{i\in B}}\delta_{i/n}$ as in [BINARY §3](../landing/BINARY.md). For the W entry this replaces the product of constants $(1-t)^r$ by the product of the integrals of each weight over $[t,1]$. For R every such nonempty product has limiting mean zero, including squares. Subtracting from the deterministic grid and dividing by two gives the stated location law. The one-toggle F entry yields (2) since the label is Boolean.

## 5. First hits and tests of a putative failure class

Use $f(x)=\mathbf1_{x\text{ never reaches }1}$. This has a natural mean p under the inputs in [BINARY §5](../landing/BINARY.md). Then (1)–(2) continue to hold for the **finite** table
$$
         F^{\mathrm{miss}}_{d,n}(m)=
                \mathbf1_{T^jY_d(m)\ne1\text{ for }0\le j\le n}.   \tag{7}
$$
We justify this replacement rather than assuming time-to-hit estimates for an arithmetically sparse set of landings.

On $\rho<0$ in §3 the denominator is consumed in the first $O_K(\sqrt d)$ additional shortcuts with probability tending to one by [TRANSITION (5)–(7)][P]. At its physical cut the state is an ordinary positive integer. The bin comparison for the hit mark in that argument gives the same membership as a rounded integer at height about $2^{\lfloor\epsilon\sqrt d\rfloor}$ chosen by an independent grade. A counted join occurs above the fixed cutoff for both states within $O(\sqrt d)$ additional steps. At each deterministic grade the rounded representative has individual point probabilities $O(2^{-\lfloor\epsilon\sqrt d\rfloor})$ by the continuous phase coupling in TRANSITION §4. On a hit its remaining time exceeds $n/2$ with vanishing probability by the ordinary time tightness [PHASE (6)](../orbit/PHASE.md). Thus an eventual success missed by (7) here has vanishing probability.

On $\rho>0$ the physical cut precedes the displayed integer landing by a positive linear number of odd departures in the $\sqrt d$ scale. The same bin comparison and the subsequent removal of the integer translate in TRANSITION §5 preserve the **value at the displayed odd grade**, except with the same small error. Indeed in §4 the joint candidates are first advanced to the same date with their effective grades tracked, then joined at equal effective grade. The grade still needed at the cut is $(\rho+\epsilon)\sqrt d/(2-\gamma)+O(d^{1/4})$ on bounded standardized ranges. The bin alignment and the additional $\lfloor\epsilon\sqrt d/3\rfloor$ dates used there precede that grade. In §5 the translate is removed by a counted join using at most a third of the remaining depth in dates. Hence all comparisons finish before the displayed grade, whether or not the integer denominator had cancelled in advance. The compact representative has tight landing law by [LAW][L] and its unrestricted version. Discarding a finite tail and then using the finite maximum time of the successful values on the retained set proves the required conclusion. The slight difference between stopping at the last odd departure and reaching the next odd state is harmless: from a common state at a smaller grade the next-odd itinerary is identical. In the early case an intervening halving run has length at most the binary size of the state, $O_K(\sqrt d)$ on the bounded cut and intercept events, or one may continue to the joined path, since any hit after the grade also certifies a hit from its next odd value. The restrictions in §3 lose arbitrarily little mass. Thus the two tables differ in $o(1)$ probability. Parseval and Cauchy–Schwarz transfer the spectral measures, and uniformity of each toggled marginal transfers the correlations.

The mean gap $p-\beta$ for the failure class is exactly the gap in [CROSSING (2)][C] controlling the signed first-trit bias. That source proposes $\beta\ll m_0^{-1-\delta}$ and $p\gg1/m_0$ for a nonempty class of **sufficiently large** minimum $m_0$, with an ineffective threshold and additional hypotheses in its §7. Our energy identity is independent of this size comparison and includes $p=\beta$. At $s=0$ it recovers the **square** of the mean gap from the quarter-degree projection, despite the arbitrary small-scale behavior of the mark. In the equal-mean case a nonconstant mark could have all its energy concentrated at half the word. This note does not prove a general upper bound on the discrepancy or on the first-trit bias.

## 6. Finite check

[check_transition.py](check_transition.py) computes the displayed-odd-grade landing exactly, verifies the crossing bit using two parity computations, tests the nonunit recursion for the **state**, and checks Walsh energy, toggle and moment identities. With `--depth 8` it covers $2^{16}$ words in the last octave. At that size W has nonconstant energy 0.084203 through degree 4, with a proposed limit $1/12$ along the critical sequence. The finite miss test has 5421 positives, which are only misses by the stated deadline. The unrelated threshold mark $\mathbf1_{Y_d>5}$ violates the nonunit identity at 902 multiples of three in that octave. The computations verify finite formulas and provide no certification of the limiting estimates.

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md
[P]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/TRANSITION.md
[T]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/TRANSLATE.md
[B]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/BLOCK.md
[H]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/HEIGHTS.md
[L]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/LAW.md
[W]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[RATES]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md
