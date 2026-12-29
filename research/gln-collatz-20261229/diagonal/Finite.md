# One finite rational sum, with a gap uniform over all other cycles

**Explore · PROPOSED, source-qualified.** This version of
[Clocks](Clocks.md) uses a single triangular array of finite sums.
The arithmetic reduction and the per-input gap in §§1–2 are
elementary. The asymptotic theorem uses the specified prior inputs.
It does not prove the required lower bound.

See [PR 237, Trace](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/TRACE.md)
for the earlier use of the same $1/y$ weight at a single depth and a
strict **averaged** deficit. [Clocks](Clocks.md) details the overlap
with the earlier inversion. Here the rational kernel, averaging over
depths through $N$, and the estimate before averaging in the source
are the points of the variant.

## 1. The test

Let $G_i$ be independent with $\Pr(G_i=g)=2^{-g}$ on positive integers.
Put $S_j=\sum_{i=1}^j G_i$, $Z_j=\sum_{i=1}^j3^{i-1}2^{-S_i}$.
Use the least positive odd representative
$Y_j\in[1,2\cdot3^j)$ of $Z_j\bmod 3^j$. For $k\ge3$ set
$A=(4/3)^k$, $D=\log(4/3)$ and $\nu=D/2$.
Take $N=k^2$ or any integer $N=N(k)$ with $N/k\to\infty$.
Use the rational sum
$$
 L_k=\frac1N\sum_{j=1}^N3^j\,\mathbb E\left[
  \frac{\mathbf1_{S_j\le8N}}{Y_j^2}
   \left(\min\left\{\tfrac43 A,\frac{Y_j}{Y_j-Z_j}\right\}
        -A\right)_+\right].                                      \tag{1}
$$
Here $Y_j>Z_j$. Although the brute force cost is large, there is no
infinite probability, infinite observation depth, unknown constant
or orbit stopping rule to supply in (1).

Let $d_2$ denote the natural density of the basin of the standard
cycle, as in Clocks. We show
$$
   \nu d_2\le\liminf L_k\le\limsup L_k
       \le \nu\big(d_2+0.92(1-d_2)\big).                          \tag{2}
$$
Thus even $\limsup L_k\ge\nu$ would suffice for full Collatz.
The limits carry further information. Convergence alone is
equivalent to absence of nonstandard cycles, and the nonconstant
frequencies distinguish their step ratios. This differs from the
sharp test at 1 in [Annulus][annulus] in retaining all the
addresses and a quantitative bound **on every contributing
nonstandard input**. The comparison does not assert that the
lower bound in (2) can be raised to $\nu$.

## 2. Exact physical decoding

For odd $x>0$ put $x_0=x$, $2^{g_i}x_{i+1}=3x_i+1$ with $x_{i+1}$
odd, $B_j=\sum_{i<j}g_i$, and
$$
  \alpha_j=\sum_{i<j} b_{x_i},\quad b_y=\log(1+1/(3y)),\qquad
  W(s)=
  \begin{cases}
    0&s\le0,\\
    1-e^{-s}&0<s<D,\\
    e^{-s}/3&s\ge D.
  \end{cases}
$$
For every gap word and every positive odd $y\equiv Z_j\bmod 3^j$,
the inverse with these gaps in the listed order reaches the positive
odd integer $x=(y-Z_j)2^{S_j}/3^j$. Indeed the congruence first
permits $(2^{G_1}y-1)/3$, a positive odd integer, and division
leaves the suffix congruence. This also proves the sign assertion
in §1. Conversely reversing the first $j$ forward gaps gives the
word, and $(y-Z_j)/y=e^{-\alpha_j}$. Only the least odd representative
can contribute. If $y\ge2\cdot3^j$, then
$Z_j\le(3/2)^j-1$ gives $Z_j/y<1/2$, whereas the test requires
$Z_j/y>1-1/A>1/2$. Including the word probability gives exactly
$$
 L_k=\frac1N\sum_{x>0\ {\rm odd}}\frac1x
  \sum_{\substack{1\le j\le N\\B_j\le8N}}
                   \frac{W(\alpha_j-kD)}{x_j}.                    \tag{3}
$$
All nonzero terms have $x<2^{8N+1}$ by $y<2\cdot3^j$.

Take $kD$ larger than the absolute simple-segment correction
bound $H$ of [Diagonal (6)][diag]. To see the existence of such a
bound, use the dyadic parity and distinct endpoint argument of
[Clocks §2](Clocks.md) on a simple segment, excluding the final
$\log_2 X$ dates in each octave $[X,2X)$ before using the endpoint
test. Their reciprocal cost is summable too. Hence every nonzero
summand is already on a cycle. A standard input (one reaching 1)
contributes at most 1 to the inner sum, since
$\sum_{i\in\mathbb Z}W(s+iD)=1$ by a geometric series. An escape
contributes zero.

For every other cycle $y\ge9$ at its odd departures, since 1, 3,
5 and 7 reach 1 by direct iteration. Hence
$b_y\le b_*=\log(28/27)$ and
$1/y\le b_y/(9b_*)$ by concavity of $\log(1+u/3)$ on $[0,1/9]$.
Compare the left sum with mesh lengths $b_{x_j}$ to the integral
of $W$. The intervals are disjoint with consecutive left endpoints
$\alpha_j-kD$ on the full orbit. On an interval the overestimate
is at most its length times the negative variation of $W$ there.
Since the integral is $D$ and the total negative variation is $1/4$,
even the unrestricted inner sum is at most
$$
                    \frac{D+b_*/4}{9b_*}<0.92.                   \tag{4}
$$
For example use $D<0.288$ by the alternating series and
$b_*\ge 1/27-1/(2\cdot27^2)$. This strict gap is independent of
the period, transient, phase and sampling deadline.

## 3. A simultaneous limit

Use [Gauge §1][gauge], [Flux §2][flux], and the grade concentration
argument of [Diagonal §3][diag] with their dependencies. We explain
how the last argument applies here. On a fixed cycle basin let
$J(x)$ be the grade to first entry, zero on the cycle, and fix an
odd member $y$. In a band $[X,4X)$, outside $o(X)$ exceptions for
each fixed $\epsilon>0$,
$$
          |J(x)-\log X/(2\nu)|\le\epsilon\log X                   \tag{5}
$$
on this basin. Indeed the proof of Diagonal (8) applies to first
entry. Take its fixed threshold above every member of the fixed
cycle. On the high bands the entire block used in the proof stays
above this threshold's target set. Membership is unchanged and
each odd departure adds one to the grade. At the fresh bounded
set there are only finitely many possible first-entry grades
on membership. Equivalently, apply Diagonal (8) to the finitely
many off-cycle immediate predecessors of the cycle. They are
nonperiodic and first entry differs by at most one odd departure.
Initial starts on the cycle itself cause only finitely many
exceptions. For odd starts one can use the next odd cycle member
as entry, changing the grade by at most one.

First drop the $8N$ restriction in (1). The added normalized
amount is at most
$$
  \frac{4A}{3N}\sum_{j\le N}3^j\Pr(S_j>8N)
   \le (4A/3)\,9^N (2/3)^{8N}=o(1)
$$
by the moment $\mathbb E(3/2)^{G_i}=3$ and $k=o(N)$. Thus
(3) without the restriction may still be truncated to
$x\le2^{8N+1}$ at $o(1)$ cost.

On each fixed basin replace the cutoff $j\le N$ by summing the
whole trajectory for $x\le\exp(2\nu N)$ and zero thereafter.
The error after normalization tends to zero. To check it, first
exclude a log interval of width $2\epsilon N$ around $2\nu N$,
costing $O(\epsilon)$ by §2. Outside, (5) with sufficiently small
tolerance places the first entry either at least $c_\epsilon N$
before the deadline or after the deadline. The exceptional set
has harmonic weight $o(N)$ by summing the band estimates.
After early entry the fixed cycle has positive correction per
lap, so the omitted $W$ tail is exponentially small since $k=o(N)$.
Let $\epsilon$ tend to zero. One can do this on finitely many
basins of arbitrarily large total density including escape
components, by Flux §2. The omitted starts through $2^{8N+1}$
have arbitrarily small normalized harmonic weight by partial
summation and §2. This avoids any uniformity assumption in the
period of a possible new cycle.

At each odd $y$ on a fixed cycle, the corrections at visits are
its phase modulo $P_C$ followed by a progression with increment
$P_C$. Extending backwards to a two-sided progression costs zero
since the first visit has correction at most $H$ (it is simple).
Use the measure $\mu_y$ of Clocks (2). The harmonic mean over odd
starts up to $\exp(2\nu N)$, divided by $N$, of any continuous
periodic test on this phase tends to $\nu$ times its integral
against $\mu_y$. This follows by partial summation in Gauge, removing
evens by $x\mapsto2x$ which does not change the phase. It holds
uniformly over translations of a fixed continuous test by compactness.
Consequently
$$
 L_k=\nu\sum_C\sum_{y\in C,\ y\ {\rm odd}}\frac1y
    \int\sum_{i\in\mathbb Z}W(\theta+iP_C-kD)\,d\mu_y(\theta)+o(1).
                                                                    \tag{6}
$$
This proves (2) by §2. Equalities for the ordinary cycle use the
whole bilateral sum. For (6), the tails over basins on the right
are controlled by the same pointwise estimate, since every
$\mu_y$ is the translated common phase law in a fixed basin.

Formula (6) is exactly [Clocks (1)](Clocks.md) with $b_y$
replaced by $D/y$, up to $o(1)$. This follows by averaging the
exponential in Diagonal (1) over a $D$-interval. The argument
of Clocks §§3–5 applies with these new positive weights. It
recovers **weighted** group masses
$\sum_{C:r_C=r} d_C\sum_{y\in C,\ y\ {\rm odd}}D/(yP_C)$
at nonstandard ratios, not the unweighted masses. Replacing
$1/Y_j^2$ in (1) by $b_{Y_j}/(D Y_j)$ gives the unweighted
Clocks sequence up to $o(1)$ by the same proof. For this variant
use the absolute bound $(D+D/4)/D$ from the same variation
comparison, and the initial tail estimate with $b_y/D\le1$.

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[annulus]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ANNULUS.md

### Replay

[check_finite.py](check_finite.py) compares word enumeration with a
separate forward enumeration, term by term as rational numbers for
five small choices of depths, clocks and scales. It uses smaller
step caps than $8N$ for speed. It also checks the numerical margin
using rational log bounds and the geometric identity at four
phases. No asymptotic statement is computer-verified by that run.
