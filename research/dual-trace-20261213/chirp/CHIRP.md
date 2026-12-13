# Large discrete Fourier coefficients of a single arithmetic phase

**Scope update.** Assuming the external [curve-period exponent
theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L64),
[PR 242, CLOCK](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/cycle/CLOCK.md)
already excludes the growing range (1) because $s\le p^{2+o(1)}$.
We checked the external theorem statement without rebuilding the
proof. The test below is of separate interest when that input is
omitted. It supplies no further cycle exclusion under that input.

**Proposed written theorem.** Let p be the least odd period of a
primitive positive cycle, let s be its minimum and suppose every
odd state is strictly less than 4s. Use odd edges
$2^{a_i}x_{i+1}=3x_i+1$. Take $p\to\infty$. Write
$e(t)=\exp(2\pi\mathrm i t)$ and consider, for powers of two N,
$$
 B(p,N)=\max_{0\le j<N}
 \frac1{\sqrt N}\left|\sum_{N\le h<2N}
      e\left(-p h\log_2(h/N)+jh/N\right)\right|,
$$
where j is integral. Under
$$
                    p^{2.544}\le s\le p^{3.01}                      \tag{1}
$$
we obtain, for all sufficiently large p, **some** N such that
$$
 \boxed{\quad p^{0.09}<N\le p^{1.01},\qquad
               B(p,N)>\max(p^{0.045},N^{0.081}).\quad}             \tag{2}
$$
This uses only a list of dyadic discrete Fourier transforms indexed
by p. In particular a uniform bound of $N^{0.08}$ on this range
would exclude a growing sequence of these cycles. The test has no
unknown weights, slopes, minimal state, calendar, continuous frequency
or moving endpoints. Its matrix is obtained by taking the **p-th
power entrywise** of the single sequence $e(-h\log_2 h)$, restricting
to full dyadic intervals, and taking the unitary Fourier transform.
The mean square over the Fourier indices is exactly one.

We have no proof of the required upper bound. Even the conditional
conclusion here would leave larger spreads, boundedly many small
periods and unbounded paths to address.

## Inputs and strategy

The range (1) can alternatively be supplied by the written
[AXES bound](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md)
and the upper bound on the irrationality exponent in
[Chudnovsky, Corollary 1.2](https://arxiv.org/pdf/2611.30820#page=2).
Indeed $1/0.393>2.544$, and $0<(\sum_i a_i)\log 2-p\log 3\le p/(3s)$
with natural logarithms. Neither input was formally replayed here.
Assuming (1), the argument below is independent of both inputs.

We optimize the [DEVIATION](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/DEVIATION.md)
variant of the
[COMPRESS](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/COMPRESS.md)
mask in five ranges. The first step strengthens the earlier large
rank sum test and excludes the low frequencies. Then a Fourier integral
with a single stationary point, followed by completion, removes all
continuous parameters. We include details since a loss of a power in
either step can erase the gain in (2).

## 1. The sorted lifts

Lift each odd x to $Y=cx\in[2s,4s)$, $c\in\{1,2\}$. Write
$Y_0<\cdots<Y_{p-1}$ for the ranks, distinct by odd parts.
In temporal order $2^bY'=3Y+c$ with $b=1,2$ by the range,
and $b=a+\log_2 c-\log_2 c'$. A winding $b=1$ requires $c\le c'$.
As rank increases the numerators increase strictly, and the last
is smaller than twice the first. Thus the final segment with
$b=2$ maps in order to the first ranks, then the segment with
$b=1$ maps in order to the remainder. If $A=\sum a_i$ then the
permutation advances by $A-p$ ranks and the winding at r is
$\lfloor(r+A)/p\rfloor$. This is the rank argument of
[ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).

Write $\gamma=\log_2 3$. Multiplication over the cycle gives
$3<2^{A/p}\le 3+1/s$. Thus the normalized lifts $2^{-r/p}Y_r$
change by at most two on each temporal step (substitute the recurrence).
Since $Y_0=2s$,
$$
                  |Y_r-2s\,2^{r/p}|\le 4p .                        \tag{3}
$$

## 2. Cost of a test at resolution p

Let $\sigma=\log s/\log p$ and select a row
$\beta\le\sigma\le\beta'$ of the table. Use
$n=\lceil\beta\log_3 p\rceil,\ Q=3^n,\ K=\lfloor Q/(100p)\rfloor$.
The interval endpoints and $\tau$ are in thousandths. The four draw
parameters are in units of $10^{-5}$.

| $1000\beta$ | $1000\beta'$ | $1000\tau$ | a | b | c | d |
|---:|---:|---:|---:|---:|---:|---:|
|2544|2560|546|1177|16|161|883|
|2560|2610|550|1705|32|267|1246|
|2610|2700|561|3259|107|641|2278|
|2700|2840|573|5763|321|1381|3913|
|2840|3010|585|9092|799|2555|6119|

The letters a,b,c,d in this table refer only to the following
probability calculation. Choose a winding word on the n steps ending
at at least $p/(n+1)$ of the ranks. There are at most $n+1$ possible
words by taking successive differences of
$B_i=\lfloor u+iA/p\rfloor$ for $0\le u<1$. Pair each winding one
with the next winding, leaving any terminal one as a single.
No two ones are consecutive for large p. The numbers of singles
and pairs are $(2\gamma-3)n+O(1)$ and $(2-\gamma)n+O(1)$.
On each block starting at i of length $l=1,2$ the tag contributions
after subtracting the all-one base are respectively in
$D_1=\{0,1\}$ and $D_2=\{0,2,5\}$. In a pair this follows from
$3c_i+2c_{i+1}$ with $c_i\le c_{i+1}$. Iterating the recurrence gives
each target Y as a fixed translate modulo Q of
$$
  \sum_i d_i z_i,\qquad d_i=3^{n-i-l}2^{B_i-B_n}\pmod Q,\qquad
                         z_i\in D_l .
$$

Choose independent uniform orderings of each $D_l$ and subtract
the first symbol at each block. Name the remaining symbols A and
B when present. For a fixed target, its roles Z after recentering
are independently uniform on the indicated symbols. Given these
roles, independently split $Z=X+Y'$ at each block by the table.
Use both orders equiprobably on an unequal pair.

| size | Z | unordered outcomes and probabilities |
|---|---|---|
| 2 | 0 | $(0,0)$ with $1-a$, $(A,-A)$ with a |
| 2 | A | $(0,A)$ with 1 |
| 3 | 0 | $(0,0)$ with $1-b-2c$, $(A-B,B-A)$ with b, $(A,-A)$ and $(B,-B)$ each with c |
| 3 | A | $(0,A)$ with $1-d$, $(A-B,B)$ with d |
| 3 | B | $(0,B)$ with $1-d$, $(B-A,A)$ with d |

Using abstract roles, let $h_l=H_2(X)$, $t_l=H_2(X\mid Z)$ in
bits, with Z uniform on the roles. Write
$[v]=((2\gamma-3)v_1+(2-\gamma)v_2)/\gamma$. The exact rational
bounds in [check_rates.py](check_rates.py) give in every row
$$
 \beta[2h-t]<\beta-1-0.0007,\qquad
 \beta[h-t]<1-\tau-0.0001 .                                        \tag{4}
$$

Here is the compression argument. Keep words for X or $Y'$ whose
symbol counts at each size are within $n^{3/4}$ of their marginal
expectations. There are at most $2^{\sum h_l+O(n^{3/4})}$ such words
by their product probabilities, where sums run over blocks. Assign
each word weight $a_x=2^{-\sum t_l/2+n^{4/5}}$. For a fixed target
both draws are kept and their joint negative log conditional
probability is within $n^{3/4}$ of $\sum t_l$ with probability $1-o(1)$,
by independence and Chebyshev. For all but $o(1)$ of the orderings,
the conditional mass of these good pairs is at least half. Their
total product weight is then at least one. Fix orderings working
for at least half the selected ranks, by averaging.

Bin the representatives of $\sum d_i X_i\bmod Q$ in consecutive
bins of length p (shorten the last). Put $b_C=(\sum_{x\in C}a_x^2)^{1/2}$
at each bin's left endpoint. This defines b on the Q-circle.
For each fixed target, word pairs giving it in the split are a
matching, as one word determines the other coordinatewise.
For each bin pair their total product weight is at most $b_C b_D$
by Cauchy. Consequently $m=b*b$, translated by the base and
centers, puts mass at least one within $2p$ of each such target.
Use the unnormalized transform $W(k)=|\widehat m(k)|=|\widehat b(k)|^2$.
Then
$$
 W(0)\le(\sum_x a_x)^2\le p^{\beta[2h-t]+o(1)},\qquad
 K^{-1}\sum_{1\le k<K} W(k)\ll\sum_C b_C^2\le p^{\beta[h-t]+o(1)}.    \tag{5}
$$
For the second inequality expand the square. Majorize the frequency
interval by a constant times
$(\sin(\pi k/(2K))/(\pi k/(2K)))^2$ on the integers. Its Fourier
series is a periodized triangle bounded by $O(K)$ and supported
within $1/(2K)$ of an integer. Each bin has just $O(1)$ neighbors
within $Q/(2K)$, so $2uv\le u^2+v^2$ suffices.

## 3. Removing small frequencies

Let $F_K(v)=K^{-1}|\sum_{0\le j<K}e(jv)|^2$ and
$g(v)=2K^{-1}\sum_y m(y)F_K((v-y)/Q)$.
By (3), at each retained rank the argument at $v=2s\,2^{r/p}$
is within $6p/Q$ of an integer for the unit of mass just obtained.
The real parts of the K terms give $g(v)\ge1$ there. By positivity,
expansion over **all** ranks gives
$$
 \frac{p}{2(n+1)}\le
    \frac{2pW(0)}K+\frac4K\sum_{1\le k<K}W(k)|S_p(2sk/Q)|,\qquad
 S_p(t)=\sum_{0\le r<p}e(t2^{r/p}).
$$
For $0<t<p/10$, $|S_p(t)|\ll p/t$. Indeed the successive phase
increments increase from $\gg t/p$ to less than $1/2$, and
telescoping with the reciprocal of $e(\Delta)-1$ costs $O(p/t)$
by its total variation. Using $W(k)\le W(0)$ and $Q/s\le3$, the
zero and small frequencies together cost
$O(pW(0)(1+\log p)/K)=o(p/n)$ by (4).
Thus (4) and (5) imply for some t
$$
  p/10\le t\le s/(50p),\qquad |S_p(t)|>p^\tau .                    \tag{6}
$$

## 4. A discrete test by stationary phase

Put $q=t\ln 2/p$, so $q\gg1$, and $f(x)=t2^{x/p}$.
Poisson summation with half weights at the endpoints gives
$$
 S_p(t)=e(1/8)\sqrt{p/\ln 2}
       \sum_{q<h<2q}h^{-1/2}
            e(-p h\log_2 h+v h)
        +O\left(\sqrt{p/q}+1+\log(2+q)\right),                     \tag{7}
$$
where $v=p\log_2 q+p/\ln 2$. Details for uniformity follow.

Use the symmetric Fourier series of the periodization of
$1_{[0,p]}e(f)$ at zero. The endpoint change costs at most one.
In the resulting integrals of $e(f(x)-hx)$ the terms $|h|>4q+4$
cost $O(1)$ together. Integration by parts leaves boundary
terms paired at $h,-h$ of size $O(q/h^2)$ (p is integral)
and remainder of the same order. Outside $[q,2q]$ at distance
at least one, the first derivative estimate by integration by
parts costs $O(\log(2+q))$ in total. Within distance one of either
endpoint, use $O(\sqrt{p/q})$ per term by isolating where
$|f'-h|\le\sqrt{q/p}$ and integrating by parts on both sides.
The same size covers omitted main terms there.

For the interior, set $x_0=p\log_2(h/q)$, $z=(x-x_0)/p$.
The phase above its minimum is
$ph(2^z-1-z\ln 2)/\ln 2$. Set
$u=\operatorname{sgn}(z)\sqrt{2(2^z-1-z\ln 2)/\ln 2}$.
On $[-1,1]$ this is a smooth diffeomorphism onto its image with
$dz/du=1/\sqrt{\ln 2}+u\,a(u)$ for smooth a. The second term
costs $O(1/h)$ after integration by parts. Extending the constant
term to the full Fresnel integral costs
$O(1/(h-q)+1/(2q-h))$ by the quadratic tail bound and
$|u|\asymp|z|$. The Fresnel integral gives (7) since the phase at
$x_0$ is $vh-ph\log_2 h$. These errors sum as asserted.

In particular (6) forces q to grow. Split $(q,2q)$ at powers of two.
On either block $N\le h<2N$, summation by parts removes $h^{-1/2}$
at cost $O(N^{-1/2})$ times the largest partial sum. On any subinterval
the Fourier expansion of $1_I(h)e(vh)$ modulo N has normalized
coefficient sum $O(1+\log N)$, by the geometric series bound
$\min(1,1/(2N\|v-j/N\|))$. Since $p h\log_2 N$ is integral, (7)
therefore forces some $q/2<N\le2q$ with
$$
               B(p,N)\gg p^{\tau-1/2}/(1+\log p).
$$
Here $N\le p^{\beta'-2}$ and every row has
$\tau-1/2>\max(0.045,0.081(\beta'-2))$. The trivial $B(p,N)\le\sqrt N$
gives the remaining lower bound on N. This proves (2).

## Scope of the checks

[Chirp.lean](Chirp.lean) checks the paired carry, the matching property,
finite selection with natural weights, the rounded inequalities and
coverage at arbitrary rational scale, using Lean 4.36.0 with Std.
[check_rates.py](check_rates.py) verifies (4) independently for every
ordering by exact rational intervals for logarithms. Run with
Python 3 and the flags -OB. The mask, asymptotic and oscillatory
integral arguments are written proofs.
