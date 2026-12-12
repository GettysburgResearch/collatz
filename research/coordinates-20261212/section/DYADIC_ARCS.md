# Large additive correlations require a long dyadic approximation

**Proposed written theorem, conditional on the pressure and
Diophantine inputs below.** At a single frequency we test every
function of the entire endpoint and the grade together.
A large correlation forces a dyadic approximation on any prescribed
intermediate range of scales. The exponent of approximation can
be arbitrarily large but fixed. The issue of a genuine low dyadic
frequency is treated separately in [BOUNDARY](BOUNDARY.md).

## 1. Statement

Write $e(u)=\exp(2\pi i u)$, use $T(2x)=x$, $T(2x+1)=3x+2$
and let $Q_t$ count odd departures. Fix
$0<a<b<1,\ R>1,\ A>0$. There is a fixed block length L.
Take $t=Ln$ and an interval I of $H\ge2^{2t}$ consecutive
positive integers. For any real $\theta$ one of the following holds.

1. There are integers d and r with
   $$
             n^a\le d\le n^b,\qquad
             |\theta-r/2^d|\le 2^{-R d}.                          \tag{1}
   $$
   The fraction need not be reduced.
2. Uniformly in complex G with $|G|\le1$,
   $$
      \frac1H\left|\sum_{x\in I}
          e(\theta x)G(Q_t(x),T^t x)\right|\ll_{a,b,R,A} n^{-A}.
                                                                    \tag{2}
   $$

For comparison [PR 230, PROGRESSIONS §1](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/PROGRESSIONS.md)
has an inverse square-root estimate up to subpowers, without
excluding these arcs at frequencies above its small cutoff.
At $\theta=1/2$ a mark sensitive to the total count retains a
correlation of order $t^{-1/2}$, by conditioning the first bit
on the binomial total. Thus a restriction is essential for (2).

## 2. Fourier lifts from a real initial phase

Use the independent block clocks of [PR 231, AC §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md)
at fair bias. Choose L sufficiently large for the strict
pressure inequalities there. Number blocks in **chronological**
order from zero, so the innermost block acts first. For fixed
clocks the i-th map is
$$
      u\mapsto (Q_i u+B_i)/M,\qquad M=2^L,\quad Q_i=3^{r_i}.
$$
Here $r_i$ counts ones in the block, the $B_i$ are conditionally
independent digits and $w_i(y)=|\mathbb E(e(B_i y)\mid
\text{clocks})|^2$ is the full squared mask. Put
$$
     P_i=\prod_{l<i} Q_l=3^{G_i},\quad
     G_i=\sum_{l<i} r_l,\quad
     C=\sum_{i<n}B_i M^i P_n/P_{i+1}.
$$
The full map is $(P_n x+C)/M^n$. For each word, the legal
endpoint y is in the single class $M^n y=C\bmod P_n$.
Every such integer y with the decoded x in I is valid, by
the ordinary inverse parity formula. Replace the interval for
y by $(P_n/M^n) I$ using real endpoints. This costs $O(1)$
points per word since $0\le C/P_n< 2^t$ by the intercept
formula. The total normalized cost is $O(2^t/H)$.

For each clock list take the signed distribution on
$C\bmod P_n$ weighted by $e(-\theta C/P_n)$ under its
conditional digit law. Its sum norm bounds the contribution
for this clock list, up to an absolute factor. Indeed the
remaining phase is $e(\theta M^n y/P_n)$, and each class
occurs at most $H/2^t+1$ times before summing over words
with uniform word weights $2^{-t}$. By Cauchy–Schwarz and
finite Plancherel the sum norm is at most $\min(1,\sqrt Z)$,
where
$$
 Z=\sum_{s\bmod P_n}\left|
          \mathbb E(e(-(\theta+s)C/P_n)\mid\text{clocks})\right|^2
     =\sum_{\text{lifts}}\prod_{i<n} w_i(x_{i+1}).
                                                                    \tag{3}
$$
The phases are centered representatives modulo one,
$x_0=\theta/M$ for centered $\theta$, and
$$
 x_{i+1}=M^i(\theta+s)/P_{i+1}\pmod1,\qquad
                   Q_i x_{i+1}= M x_i+a_i,\quad a_i\in\mathbb Z .
$$
All lifts occur exactly once, since the final representatives
are distinct by coprimality and the total number is $P_n$.

For the pressure estimate one can replace $x_0$ by a fixed
nonzero ternary rational of denominator dividing $3^{C_0 n}$
within $M^{-4n}$ of it, for sufficiently large integral $C_0$.
Indeed changing $\theta$ by $\Delta$ in the signed distribution
above costs at most $2\pi 2^t|\Delta|$ in sum norm. This
changes neither the interval nor the remaining y-phase in the
sum-norm bound. We prove (1) with strict slack in the exponent
for the modified starting value, so the perturbation is
absorbed. Henceforth $x_0$ denotes this fixed approximation.

## 3. Large correlation supplies many sparse lifts

Use [OVERSHOOT §1, (3)](../horizon/OVERSHOOT.md), with its
stated extension of [PR 231, PRESSURE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md)
to a prescribed nonzero initial phase of the indicated
denominator. This is the only pressure estimate needed.
For any law on clocks T and lifts with that initial phase,
writing $D$ for divergence of the clock marginal from the
product law, one has
$$
      H(\mathbf a\mid T)+\mathbb E\log\prod w_i(x_{i+1})
           \le -c\,\mathbb E J+C_1\log(n+1)+q_0D ,
$$
where J is the number of nonzero labels $a_i$.
Restrict the sum in (3) to $J>K\log n$ and call it $Z_>$.
By the finite entropy variational formula used in OVERSHOOT
(8), for $q\ge\max(2,q_0)$,
$$
 q\log\mathbb E Z_>^{1/q}
       \le -c K\log n+C_1\log(n+1).
$$
Take K large in terms of A. Since
$\min(1,\sqrt{Z_>})\le Z_>^{1/q}$, it suffices to bound the
probability of **existence** of a lift with at most $K\log n$
jumps by $O(n^{-A})$ when (1) fails. We may require regular
clocks, in particular
$$
   \log P_i=v i+o(i)\qquad (n^a\le i\le n),\qquad
   v=(L/2)\log3 < u=\log M .
$$
Take a uniform relative error $n^{-a/4}$ times a fixed constant.
The exceptional probability is superpolynomially small by
binomial concentration. The Diophantine argument below works
with either this error or any fixed choice tending to zero.

## 4. Two lifts agree at a cut in each sparse interval

For two such clock strings and lifts from the same $x_0$ put
$$
 Y_i=P_i x_i-P'_i x'_i,\quad
 Y_0=0,\qquad
 Y_{i+1}=M Y_i+a_iP_i-a'_iP'_i .
$$
The Y are integers regardless of the starting phase and of
the two clock strings. At regular dates
$|Y_i|\le\exp((v+o(1))i)$.

Here is the cut fact. On an interval $[j,k)$ with
$j\ge n^a,\ k\le n$, $k/j\to D_0>1$ and
$(1-1/D_0)u>v$, suppose there are at most a fixed B jumps
of the two lifts combined. Then, for all sufficiently large
n, some $l\in[j,2j)$ with $l\le k$ satisfies $Y_l=0$.
In fact one can require $l=j+o(j)$.

This is the annulus calculation of [SPARSE §2](../horizon/SPARSE.md),
now **without** a nonzero starting residue obstruction.
For completeness suppose to the contrary there is no zero
within a fixed positive fraction of j past j. Pass to a
subsequence fixing the number of jumps and all their limiting
ratios $i/k$. Advance j to $l=j+o(k)$ past the jumps with
ratio $1/D_0$. Expand $Y_k$ as a sum with first term
$Z_0=M^{k-l}Y_l\ne0$. Group all remaining terms
$\pm a_i P_i M^{k-1-i}$ and their primed versions by equal
limiting ratio $\alpha>1/D_0$, discarding zero groups.
Each surviving group has absolute value at most
$\exp(((1-\alpha)u+\alpha v)k+o(k))$ and is divisible by
powers of two and three whose log sizes are at least
$(1-\alpha)uk+o(k)$ and $\alpha vk+o(k)$ respectively.
Thus its product norm at infinity, two and three is
$\le\exp(o(k))$, with exact log two-part
$(1-\alpha)uk+o(k)$. The first term has log two-part
at least $(1-1/D_0)uk+o(k)$.

If there are no later groups, $|Z_0|$ already contradicts the
bound on $|Y_k|$. Otherwise take coordinate forms at two and
three and the coordinate forms with the first replaced by the
sum at infinity. The product of absolute values is at most
$$
           |Y_k| M^{l-k}\exp(o(k))
         \le \exp((v-(1-1/D_0)u)k+o(k)).
$$
All coordinates are integers of size at most exponential in k.
The rational Subspace Theorem as in SPARSE §2 gives a fixed
nonzero linear relation on a subsequence. Among the participating
terms the last has uniquely least two-adic order even after
multiplication by the fixed coefficients. This is impossible.
The subsequence proof gives uniformity also for all ratios in
any fixed compact subinterval of the strict range.

## 5. A prescribed jump forces a prescribed clock total

Take a large fixed integer R' with
$(u-v)R'>4RL\log2$, and a fixed large integer D with
$(1-1/D)u>v$. Use disjoint annuli $[s,DR's)$ with s increasing
in ratio $2DR'$, starting at $\lceil 2n^a\rceil$ and ending
before $n^b/(3L)$. There are $\gg_{a,b,R,L}\log n$ of them.
If a regular reference lift with $\le K\log n$ jumps exists,
fix one. Otherwise we are done. For **any other** such lift,
at least half the annuli have total number of jumps of the
two lifts bounded by a fixed B, by choosing B large enough.
Call these annuli good.

In each good annulus use §4 twice, on $[s,DR's)$ and
$[R's,DR's)$, to get $l\in[s,2s)$ and $h\in[R's,2R's)$
with $Y_l=Y_h=0$. Thus
$$
         \sum_{i=l}^{h-1}a_i3^{G_i} M^{h-1-i}
          =\sum_{i=l}^{h-1}a'_i3^{G'_i} M^{h-1-i}.                \tag{4}
$$
If the common sum is zero, then
$$
 \left|x_0+\sum_{i<l}a_i3^{G_i}M^{-1-i}\right|
     = |P_h x_h| M^{-h}\le \exp(-(u-v-o(1))h).
$$
Multiplying by M gives (1) with $d=Ll$, including room for
the perturbation of §2. Thus if (1) fails, (4) is a
**nonzero** equality in every good annulus.

Split (4) into minimal vanishing subsums after moving all
terms to the left. At least one subsum uses terms from both
lifts since the common sum is nonzero. By the
[S-unit equation theorem of Evertse, Schlickewei and Schmidt](https://annals.math.princeton.edu/2002/155-3/p04)
the ratios of terms in such a subsum lie in a fixed finite
set. Indeed divide by one term and use nondegeneracy, with
at most B terms and the finite alphabet of possible nonzero
labels. This includes a two-term cancellation directly.
The two-adic and three-adic orders give, for some reference
jump i and another jump j in the annulus,
$$
                      |i-j|+|G_i-G'_j|\le C_B .                    \tag{5}
$$

For a random second clock string, (5) requires a hit in a
**fixed list** of at most B reference positions in that
annulus. We do not count choices of the second lift. For each
i the test only needs one of $O_B(1)$ prescribed times j
and totals within $O_B(1)$ of $G_i$. Conditional on all clocks
up to the end of the preceding annulus, each such total is a
translate of a fair binomial of length $\gg_L s$, by the gap
between annuli. Its probability is $O_B(s^{-1/2})$. Thus for
any specified half of the annuli the joint cost is
$\exp(-c(\log n)^2)$ or smaller. The number of choices of
the subset is $\exp(O(\log n))$. Annuli with too many reference
jumps cannot be chosen. Consequently the probability of
existence of any regular sparse lift when (1) fails is
$O_A(n^{-A})$, proving (2).
