# From a polynomial inverse-record estimate to a uniform bound

**Proposed conditional result.** The inputs include
[Thermal](../inverse/THERMAL.md), [Weighted](../inverse/WEIGHTED.md),
[Raw](RAW.md), [Dual](DUAL.md), [Tilt](../inverse/TILT.md)
and their dependencies. The assumption below is weaker than
the subpolynomial estimate in Thermal. We do not prove this
polynomial estimate here. All logs use base two.

## 1. Consequences

Use bias $p=1/3$, $\gamma=\log 3$, the shortcut T and the
record condition of Thermal. With $q_t$ the odd count,
$D_t=t-\gamma q_t$, require $D_t>D_i$ for all $0\le i<t$.
For the signed integer terminal y define
$$
 F_t(y)=\sum_{T^tX=y,\,\mathrm{record}} (2/3)^{t-q_t(X)},
 \qquad
 L(g)=\sup_y\sum_{t\ge0}\
       \sum_{\substack{T^tX=y,\,\mathrm{record}\\|D_t(X)-g|\le1}}
                                              (2/3)^{t-q_t(X)} .
$$
We claim the implication
$$
 \boxed{\quad L(g)\le C_0(g+2)^{C_0}\quad(g\in\mathbb Z_{\ge0})
                  \quad\Longrightarrow\quad \sup_g L(g)<\infty.\quad}    \tag{1}
$$
Indeed under the same hypothesis, for every A,
$$
                 \|F_{N+1}-F_N\|_\infty\ll_A (N+2)^{-A}.          \tag{2}
$$
The limiting function on the trit integers is continuous
and bounded away from zero on units. The argument in Tilt
§§4–5 gives (1) from (2) by positive drift, propagation to
all units and extension of records by three even steps.
The hypothesis in (1) is also equivalent to a polynomial
upper bound on $\|F_t\|_\infty$. In one direction sum over
at most $t+1$ scales and in the other use the elementary
record tail from [Ladders §1](../inverse/LADDERS.md) beyond
a sufficiently large multiple of $g+1$.

As in Thermal, (2) gives divergence of the series in
[PR 243, Atoms (2)][atoms] and rules out a finite positive
fixed measure with an atom for the critical transfer.
Obtaining an unconditional polynomial estimate would suffice
for these conclusions.

## 2. Choosing an exponent

Take
$$
       d=38/5,\qquad u=\frac{d}{d-1}=\frac{38}{33}.
$$
Here $d>6$, $d-1>6.55$ and
$$
               \frac d{2(d-1)}H_2(1/3)>\gamma/3 .             \tag{3}
$$
The last comparison reduces to $3^{24}>2^{38}$.
Choose the block size b of Thermal large enough for (1) of
Raw and for
$$
                  \mathbb E_\pi\log Q_t<
                               (u/2)\mathbb E_\pi\log d_t.       \tag{4}
$$
This is possible by (3) using the limits in Thermal §2.
Here $d_t$ denotes the clock's digit-list size, not a
divergence.

Suppose (2) fails. Use Thermal §§1–4 unchanged, with
$N=m+bn$ and n proportional to N. The polynomial hypothesis
is all those sections require from the inverse counts.
In particular the weighted measure of retained origins
$\nu$ on the last m steps has polynomial mass. In the
failure sequence use its sampled lifts, the marginal
clock divergence $D_n$, expected jump count B and
conditional label entropy $\mathcal H$ given the clocks.
Write
$$
      W=\mathbb E\sum_{i<n} -\log|\Phi_{t_i}(x_{i+1})|,
           \qquad V=\mathbb E\log|\widehat\nu(v/Q)|.
$$
The variational inequality and preliminary bounds there give
$$
                 \mathcal H-D_n-W+V\ge -o(B),                    \tag{5}
$$
$\log(n+2)=o(B)$, causal clock divergence $K=O(B)$,
and expected sum of log item lengths $O(B)$. Keep also the
actual word law in Thermal (9) for the empirical clock test.
The absolute maximum of the transform is polynomial in m.

## 3. Supply the labels on all marked pieces

Use [Clocks §2][clocks], in particular its modification
of [Cuts §§2–3][cuts] for $D_n=O(B)$. Its auxiliary data Z
give all marked pieces and exceptional flags with
$H(Z)=o(B)$. With these data, each marked label is determined
by the two pasts and the current clock. The expected number
of pieces is $o(B)$, and the expected sum of the logarithms
of two plus their lengths is $o(B)$ by Cuts (6) and the
fourth-power length bound. The retained item lengths have
uniformly integrable logarithms in the sense of Dual (2).

Use Z in the past of the chronological chain throughout.
Let $K_m,K_r$ denote its sums of expected conditional clock
divergences on **marked** and **retained** dates respectively.
They sum to at most $K+H(Z)=O(B)$. Similarly split
$W=W_m+W_r$. Let $H_r$ be the sum of the corresponding
causal label entropies on retained dates, with current clocks
given in each. The initial one-bit convention of Thermal
uses only a bounded extra entropy. Thus the joint entropy
chain rule of Clocks gives
$$
                    \mathcal H-D_n
                       \le H_r-K_r-K_m+o(B).                    \tag{6}
$$
On the other hand, to give the full marked **strings** without
their pasts, [Raw (2)](RAW.md) applies with these same data.
Their conditional entropy given the clocks and Z is at most
$$
                        6.55 K_m+6.2 W_m+o(B).                   \tag{7}
$$
Indeed the incoming phase is determined by the past, including
the initial nonzero phase convention. All ordinary phases are
nonzero because the new trit numerators stay prime to three.
No assertion of vanishing entropy given the clocks alone
is made in (7).

## 4. Fourier cost of the remaining uncertainty

We claim
$$
                \mathcal H +d V\le6.55 K_m+6.2 W_m+o(B).         \tag{8}
$$
Use the whole marked pieces as prescribed intervals for
[Dual](DUAL.md), with their actual label strings supplied.
They are clusters of complete items, with the bounded
initial convention there. The continuation bound in Dual
(3) holds. Indeed by Dual §3 the auxiliary test forces
zero labels except on a terminal portion of each interval,
of total expected length $O(B)$ by Dual (6). The finite
alphabet then gives the required entropy cost. Alternatively
given an entrance the auxiliary phases at the end of a
prescribed interval I form a translated grid with denominator
$Q_I$ and unique paths. Division by $M^{|I|}$ on trit
characters leaves a translated grid, so the number passing
the test is at most $1+Q_I M^{-|I|}$. Summing the positive
log deficits costs $O(B)$ by the exponential clock bound
in Dual §3.

Apply Dual §§2–6 on the free items, which here are the
retained items of Cuts. For any small $\eta>0$ take its
fixed $C_\eta$ and then the desired bound $\eta'$ on the
expected number of additional intervals divided by B.
This supplies the extra positions and strings at entropy
at most $\eta B$, with slack for the free zero runs.
Denote the full prescribed list, including marked strings,
by Y. Thus
$$
 \begin{aligned}
 H(Y\mid\text{clocks})&\le 6.55 K_m+6.2 W_m+\eta B+o(B),\\
     \mathbb E l&\le \eta'B+o(B),&
                  \mathbb E D&\le C_\eta B,
 \end{aligned}                                                   \tag{9}
$$
where l is the total interval count and
$D=\log(Q/|P|)$ is the log index of the box progression.
Use Dual (5),(10) for this last estimate, independently of
$\eta'$ after choosing $C_\eta$. Moreover for arbitrarily
small $\tau>0$, taking the threshold H in Dual sufficiently
large, one has
$$
               \mathbb E\sum_{I\in Y}\log(1+b|I|)
                            \le \tau B+o(B).                     \tag{10}
$$
For the marked intervals this was already observed. For
free runs use uniform integrability of the free log gaps.
For the extra whole blocks of k free items use the coding
bound in Dual §4, namely $O_b(1+\log k)$ plus the maximum
log length in the block. The expected sum of these bounds
is $o(B)$ by the slow diagonal choice of k and the same
uniform integrability. Thresholds can be chosen after
$C_\eta$ is fixed.

Given the clocks and Y the lift is determined by its terminal
frequency v in a set E of [Weighted §5](../inverse/WEIGHTED.md).
Use the conditional entropy inequality with weights
$|\widehat\nu(v/Q)|^d$. In the sixth moment bound there,
keep D from the progression, using Fisher (1) before
enlarging D to a charge for all unprescribed dates. More
explicitly the proof before Weighted (7), using Ladders
(2) with coefficient one on the main term and six times
the log record costs, gives
$$
 \log\sum_{v\in E}|\widehat\nu(v/Q)|^6
 \le \epsilon D+C_\epsilon(1+l)+C\log(m+2)
                               +C\sum_{I\in Y}\log(1+b|I|).     \tag{11}
$$
Here the gap sums from Fisher (1) absorb the polynomial
record costs at the expense of decreasing the preliminary
tolerance. The constant C can depend on the polynomial
hypothesis. Multiplying the sixth moments by
$\|\nu\|_1^{d-6}$ costs at most another $O(\log(m+2))$.
No nonintegral additive energy theorem is required.
The entropy bound is therefore
$$
 \mathcal H+dV\le H(Y\mid\text{clocks})
     +\mathbb E\log\sum_{v\in E}|\widehat\nu(v/Q)|^d .
$$
Take $\eta$ small, then $\epsilon$ small relative to
$C_\eta$, then $\eta'$ and $\tau$ small. Equations
(9)–(11) prove (8) in the normalized upper limit, on the
subsequence of Dual taken from any proposed violation.

## 5. Retaining the clock divergence

Eliminate V in (5) by (8) and multiply by u. This gives
$$
 0\le \mathcal H-D_n-uW+
             \frac{6.55 K_m+6.2 W_m-D_n}{d-1}+o(B).
$$
Drop the extra nonpositive term involving $D_n$ and apply (6).
In particular
$$
 0\le H_r-K_r-uW_r
        -\left(1-\frac{6.55}{d-1}\right)K_m
        -\frac{d-6.2}{d-1}W_m+o(B).                             \tag{12}
$$
Both marked coefficients being subtracted are strictly positive.
The divergence in (7) is paid by the **causal** chain in (6),
which is why the marginal divergence alone need not pay for
the entropy of the strings.

The remainder of the contradiction is Thermal §§6–7.
Use the same retained and marked partition as in §3 above.
The one-letter clock law on each finite retained component is
$\pi$ by the empirical test of Thermal §6, using Thermal (6)
and its physical word estimate (9). These use just the
polynomial bound. For the limiting entropy upper bound, (12)
has the same form as the inequality of Clocks §2 with different
constant coefficients on the two nonpositive terms on marked
dates. Its passage to the date towers uses exactly the same
bounded-age slices, with the flags in the conditioning.
The changed coefficients are positive constants on one value
of the flag, so convexity for divergence and upper limits
for the nonpositive log masks apply on each value separately.
The integrable positive entropy bound on retained dates is
unchanged.

On each retained component the log of the squared mask has
coefficient $u/2$. At finite mass use [Masks §2][masks]
and (4). At infinite mass use the same recovery argument
as in Thermal. On marked components there is no positive
entropy term. Equality there still requires both zero clock
divergence and zero mask cost. Thus the recurring mixed-pair
test of Thermal §7 excludes equality on all three types
of components. The strictly negative resulting integral
contradicts (12). This proves (2) and hence (1).

[atoms]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ATOMS.md
[clocks]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[cuts]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[masks]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/MASKS.md
