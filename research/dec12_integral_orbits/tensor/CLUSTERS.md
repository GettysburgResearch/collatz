# A large Fourier average forces clustering of sums in short intervals

**PROPOSED.** This is a conditional implication with an explicit finite
inequality. The condition is a large phase average on a single path. All
scales in the conclusion are ordinary real distances between sums of
actual folded labels. The proof applies a rotation estimate to **the
difference of two sums** at its own, possibly much smaller, height.

We use successive odd states $2^{a_i}x_{i+1}=3x_i+1$ of the shortcut
map $T(2x)=x$, $T(2x+1)=3x+2$. Assume $x_i\ge S$.
For $\gamma=\log_2 3$ let
$$
 u_i=\{\log_2(x_i/S)\},\qquad Y_i=S2^{u_i},\qquad
 u_{i+1}=\{u_i+\gamma+\epsilon_i\},\qquad |\epsilon_i|\le 1/S .
$$
Here $\epsilon_i=\log_2(1+1/(3x_i))$. The proofs below use only the
bound, allowing either sign and real $Y_i$. No upper bound on $x_i$
is used. Write $e(v)=\exp(2\pi\mathrm i v)$.

## 1. Asymptotic implication

Fix $0<p\le1$, an even integer $h\ge2$, and constants
$0<\eta<\alpha<1$. Let $S\to\infty$, $1\ll R\le S$,
$R\to\infty$, $K=\lfloor R^\eta\rfloor$, $r=R^\alpha$ and
$t>0$. Suppose
$$
 t\longrightarrow0,\qquad rt\longrightarrow\infty,\qquad
               t\le (\log R)^{-\kappa}                              \tag{1}
$$
for some fixed $\kappa>0$. Take any probability distribution $P$ on
launch indices $i$ having $K$ available dates $i,\ldots,i+K-1$.
The hypothesis is
$$
 \left|\frac1K\sum_{0\le j<K} v_j
             \sum_i P(i) w_i e(tY_{i+j})\right|\ge p,\qquad
        |v_j|,|w_i|\le1 .                                          \tag{2}
$$
The weights may be arbitrary within this separated form. In particular,
one may restrict the launches to any desired set such as a chosen
height interval. For a uniform launch law on all available starts
and all weights one, the difference from the usual average over the
whole path is $O(K/M)$ when there are $M\ge2K$ dates.

Put $p_0=(p/2)^h/2$ and fix any vector of signs $\sigma_1,\ldots,
\sigma_h$ with $h/2$ of each sign. For all sufficiently large S
there exist an angular interval I of length at most $p_0^2/100$,
of $P$-mass at least $p p_0^2/404$, and a set of ordered h-tuples
of launches in I with the following properties.

* Under independent sampling from $P$ conditioned on I, the set has
  probability at least $p_0$.
* Write $Z=\sum_{a=1}^h\sigma_a Y_{i_a}$ for its sums.
  In **every** interval of length R these sums can be covered by at
  most $\lceil 2/p_0^2\rceil$ intervals of radius r.

Thus for fixed $C>1/\alpha$, one can take $R=t^{-C}$ whenever
$R\le S$. In that case the proof uses just the interior power saving
of [PR 230, CASCADE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/altitude/CASCADE.md).
For (1) in general, including $R=\exp(t^{-A})$ with fixed $A>0$
and $R\le S$, this implication is conditional on the proposed
cancellation estimate of
[PR 234, COEFFICIENT §1 and (1)](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/waves/COEFFICIENT.md)
for rotations with errors. The proof and constants in the finite
inequality below are independent of that step.

## 2. From a phase average to tuple averages

Partition the angles into $L_0=\lceil100/p_0^2\rceil$ equal half-open
intervals of length $v=1/L_0$. By (2) the total mass of intervals
on which the absolute conditional average in (2) is at least $p/2$
is at least $p/2$. One of them, I, has mass
$\ge p/(2L_0)\ge p p_0^2/404$. Write $P_I$ for its conditional law.
Then
$$
 \frac1K\sum_{j<K}\left|\sum_i P_I(i) w_i e(tY_{i+j})\right|^h
      \ge(p/2)^h .
$$
Expand with $h/2$ conjugated factors. For at least $p_0$ of the product
law the tuple satisfies
$$
   \left|\frac1K\sum_{j<K} e\left(t\sum_a\sigma_a Y_{i_a+j}\right)\right|
                          \ge p_0 .                               \tag{3}
$$
Indeed the mean absolute value on the left is at least $2p_0$,
because the coefficient from the $w_i$ has magnitude at most one.
The left side never exceeds one. Use all tuples satisfying (3).
No independence across the K dates is asserted or needed.

## 3. Finite correlation inequality

For this section allow the parameters in the previous steps to vary.
Let $\theta$ be the left end of I,
$\phi_j=\{\theta+j\gamma\}$,
$B_j=\lfloor\theta+j\gamma\rfloor$ and $b_j=B_{j+1}-B_j$.
Write $D_K$ for the maximum discrepancy over ordinary subintervals
of $[0,1)$ of the K points $\phi_j$, with normalization $1/K$.
For each launch define $E_{i,j}=\sum_{0\le l<j}\epsilon_{i+l}$ and
$$
 A_{i,j}=S2^{\phi_j+u_i-\theta+E_{i,j}}
        =\frac{3^j}{2^{B_j}}Y_i 2^{E_{i,j}} .
$$
Thus $A_{i,0}=Y_i$. For all launches simultaneously
$A_{i,j}=Y_{i+j}$ except possibly at dates with
$\phi_j<K/S$ or $\phi_j\ge1-v-K/S$.
Their proportion is at most $v+2K/S+2D_K$. Suppose $v+K/S\le1/4$.
As $2^{b_j}A_{i,j+1}=3 A_{i,j}2^{\epsilon_{i+j}}$, we have
$$
              |2^{b_j}A_{i,j+1}-3A_{i,j}|\le20 .
$$
Here $A_{i,j}\le 2^{5/4}S$ and $|2^e-1|\le 2|e|$ for $|e|\le1$.

Consider two tuples, with absolute initial separation D between their
sums, and subtract their aligned sums in the order making
$H_0=D>0$. We have
$$
 |2^{b_j}H_{j+1}-3H_j|\le40h,\qquad
 |2^{\theta-\phi_j}H_j-D|\le 40hj.                                \tag{4}
$$
The second bound follows by telescoping since the change in its first
term per date has magnitude at most $2\cdot40h/3$.
Suppose $r\le D\le R$ and $40hK/r\le1/20$.
Then $H_j\ge D/4$ and with $s_D=D2^{-\theta}$,
$$
 \psi_j=\{\log_2(H_j/s_D)\},\qquad
 \psi_{j+1}=\{\psi_j+\gamma+e_j\},\qquad |e_j|\le 200h/D.         \tag{5}
$$
Indeed $e_j=\log_2(2^{b_j}H_{j+1}/(3H_j))$ and
$|\log_2(1+u)|\le3|u|$ when $|u|\le1/2$.
Moreover $H_j=s_D2^{\psi_j}$ except when $\phi_j$ is within
$120hK/r$ of either end of $[0,1)$, because
$|\log_2(H_j/s_D)-\phi_j|\le120hK/r$ by (4).

Define $\mathcal D(W,K,V)$ as the supremum of the absolute
K-date averages of $e(V2^{\psi_j})$ for all angles with increments
$\gamma$ modulo one up to errors at most $1/W$. The absolute inner
product of the two phase vectors of (3), normalized by K, is at most
$$
 \boxed{\quad
   \mathcal D(D/(200h),K,t s_D)
        +2v+4K/S+8D_K+480hK/r .\quad}                             \tag{6}
$$
Indeed replacing the two unaligned sums by their aligned difference
costs twice the first exceptional proportion. Replacing $H_j$ by
$s_D2^{\psi_j}$ costs at most twice the second exceptional proportion,
which is bounded by $240hK/r+2D_K$ before doubling.
All errors in (6) are costs for removing dates. No smallness of $tK$
is needed.

## 4. Packing and its size in the original law

If the right side of (6) is $\le p_0^2/2$ throughout $[r,R]$, choose
any collection of $J$ tuples of (3) with sums in the same interval
of length R and pairwise separation at least r. Rotate the associated
unit vectors to make their means real and positive. The squared norm
of their sum in normalized $\ell^2$ on the K dates lies between
$J^2p_0^2$ and $J+J(J-1)p_0^2/2$. Thus $J\le2/p_0^2$.
A maximal such collection gives the covering in §1.

For fixed parameters under (1), $D_K=o(1)$ by irrationality,
$hK/r+K/S=o(1)$, and $2v\le p_0^2/50$. In (6) the horizon
is at least $(D/(200h))^{\eta/2}$ for large R, the test frequency
is at least $tr/2\to\infty$, and the frequency divided by
$D/(200h)$ is at most $200ht\le(\log(D/(200h)))^{-\kappa/2}$
eventually. The cancellation input in §1 therefore gives
$\mathcal D=o(1)$ uniformly. For the polynomial choice
$R=t^{-C}$, the test frequency stays between fixed positive interior
powers of the height parameter, with upper exponent strictly less
than one, so the simpler input suffices.

For example, the sums all lie in $[-2hS,2hS]$. Partition this into
at most $1+4hS/R$ intervals of length R. For independent launches
from the **original** P there is some real a such that
$$
 \Pr\{|Z-a|\le r\}
 \ \ge\
  \frac{p_0^3}{3(1+4hS/R)}
           \left(\frac{p p_0^2}{404}\right)^h .                    \tag{7}
$$
This includes the cost of selecting I. The probability of hitting the
whole union of clusters in the original law is at least
$p_0(p p_0^2/404)^h$. For exact comparisons at finite parameters
one can instead use (2), the explicit smallness conditions in §3 and
the hypothesis on (6).

**Open.** A bad phase average at $t$ with $1/t$ very slowly increasing
would require such clustering for every fixed h, possibly for different
angular cells and different subfamilies of tuples. The estimate
does not supply a lower bound on the number of clusters actually
occupied within a given small interval. For example, the
[near-full sum estimates of PR 232](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md)
have a loss of a fixed power of S at each fixed order. This can be
larger than the ratio $R/r$ in (7). Conversely, when $R$ is a fixed
power of S, cancellation at the corresponding frequencies under (1)
is already supplied by PR 234. No conclusion on the unit residues,
general cycle exclusion, or convergence follows yet.

## 5. One family for a full range of scales

Here is a version reaching much smaller clusters inside each R-interval
by moving the common launch time once. Take $\eta=1/4$, and keep the
fixed $p,h$, the phase hypothesis (2), $t\to0$, $R\le S$ and
$t\le(\log R)^{-\kappa}$ from §1. Let
$$
        r_* t\to\infty,\qquad
        r_*^2\le R_*=(p_0/8)^4 R .
$$
There is a common $j_0\in[0,K)$ and a subfamily of $P_I^{\otimes h}$
mass at least $p_0/2$ for which the following assertion holds
**simultaneously** for every $r_*^2\le U\le R_*$.
In every interval of length U, the sums
$$
                     \sum_a\sigma_a Y_{i_a+j_0}
$$
can be covered by $\lceil2/p_0^2\rceil$ intervals of radius
$\sqrt U$. The same subfamily and the same shift work even when
$\log R/\log r_*$ is unbounded. In particular in any interval of
length $R_*$ one can cover the sums by
$$
           O_{p,h}\big((\log R/\log r_*)^{C_{p,h}}\big)
$$
intervals of radius $r_*$. For the last assertion apply the covers
with lengths $U,2\sqrt U,2\sqrt{2\sqrt U},\ldots$ until the length
drops below $r_*^2$, and finally with $U=r_*^2$. The logarithms of
the lengths divided by four, meaning $\log(U/4)$ at the first
stage, halve each time. Thus only
$O(1+\log(\log R/\log r_*))$ stages are used.

To prove the simultaneous assertion retain the expansion in §2 before
removing the weights. For one tuple let $a_j$ be the real part of
the exponential times its product of launch weights. It is at most
one, and averaging $a_j$ over tuples and dates gives at least $2p_0$.
Put
$$
                 F(i)=\sum_{0\le j<i}(a_j-p_0).
$$
The number of indices $i<K$ with $F(l)\ge F(i)$ for all
$i\le l\le K$ is at least $F(K)-F(0)$. In fact the running minimum
$G(i)=\min_{i\le l\le K} F(l)$ can increase to $G(i+1)$ only at
such an index, and its increase is at most one. Sum over i and use
$G(0)\le F(0)$, $G(K)=F(K)$.

The good indices therefore have joint mass at least $p_0$ under the
tuple law and uniform time. Discard the last $\lceil p_0 K/4\rceil$
dates and any date with
$\phi_j<K/S$ or $\phi_j\ge1-v-K/S$. This costs at most
$p_0/4+v+o(1)<p_0/2$ eventually. Select one remaining date $j_0$
at which good tuples have mass at least $p_0/2$. Their shifted
launch angles all lie in one interval of width $v+2K/S$ without a
wrap. Each of those tuples satisfies (3) starting at $j_0$ with
**every** horizon between one and $K-j_0$, since the launch weight
product has magnitude at most one.

For the test length U take the new horizon
$\lfloor U^{1/4}\rfloor\le K-j_0$, and use (6) with
$r=\sqrt U$, $R=U$ and the enlarged angular width. All the
cancellation conclusions of §4 are uniform here. Indeed
$\sqrt U\, t\ge r_* t\to\infty$ and
$t\le (\log U)^{-\kappa}$, so a sequence of failed bounds at
any chosen admissible U would violate the same cancellation estimate.
This proves the result.

## Lean scope

With Lean 4.36.0 and matching Mathlib, run
`lean -DwarningAsError=true Clusters.lean`.
The declaration `Collatz.SumClusters.gram_pack` gives the algebraic
packing count given the real Gram bound, and `prefix_count` proves
the running-minimum inequality in §5. The rotation estimates, choice
of the subfamilies, and conversion of the phase vectors into the
hypotheses of the finite lemmas are written arguments.
