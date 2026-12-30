# A linear bit-query bound for ordinary Collatz on squares

**Explore · PROPOSED · source-qualified.** The input is the
**base**. It has $n$ free bits and the known leading one,
so V is uniform integral in $[2^n,2^{n+1})$.
An algorithm may do arbitrary computation but each query
accesses only one input bit. The trajectory is that of the
ordinary integer power $V^a$, with any fixed $a\ge2$.
Use the shortcut map. Write $\lambda=1-(\log_2 3)/2$,
$\sigma=(\log_2 3)/(2\lambda^{3/2})$.

## 1. Statement

Let $B_n(V)$ be one of these Boolean tests, and p its
indicated limiting probability.

* Visit 1 by $\lfloor an/\lambda+z\sigma\sqrt{an}\rfloor$,
  for fixed real z. Here $p=d_1\Phi(z)$.
* Ever visit 1, or visit it by $\lfloor5a n\rfloor$.
  Here $p=d_1$.

Here $d_1$ is the ordinary density of convergence,
$\Phi$ the Gaussian cumulative distribution. Then for every
$k_n=o(n)$ the Walsh coefficients on the n free base bits obey
$$
       \boxed{\quad
       \sum_{|S|\le k_n}
             |\widehat{B_n-p}_{\rm Walsh}(S)|^2=o(1).\quad}       \tag{P8}
$$
No hypothesis on existence of a counterexample is made.
As elsewhere in this packet the proof uses prior **written**
results, detailed below. The bounds are asymptotic, with no
claimed practical threshold.

Consequently even **quantum** algorithms must use
$\Omega(n)$ queries to do better than the majority probability
$\max(p,1-p)$ by any fixed positive amount on this population.
This includes expected cost. For $a=2,z=0$ always answering
“late or never” already gives $1-d_1/2+o(1)$, yet any
vanishing-error predictor requires linear queries since
$d_1>0$. This example involves a bounded number of ordinary
steps linear in the base length.

For the later deadline or eventual success, vanishing error
with sublinear queries is possible **if and only if Collatz
holds**. A single failure forces $0<d_1<1$ by [Components](Components.md).
In the other direction, under convergence the constant
success answer suffices asymptotically. For comparison
[PR 248, Uniform probes][prior] treats a different problem,
the parity of an iterate of a uniform input, with no power
and no first-hit condition.

## 2. A scalar comparison with a weight on the base

Let $A_n$ be **any** complex function of V of normalized
$L^2$ norm at most one, with normalized cyclic Fourier
coefficients satisfying
$$
             \log(2+\|\widehat A_n\|_1)=o(n) .
$$
We claim
$$
                    \mathbb E A_n(V)(B_n(V)-p)=o(1).              \tag{P9}
$$
Let $X=2^n$. Use W and Y on one arm of exponent a from
[Reading](Reading.md). Choose $\epsilon=o(1)$ tending to
zero so slowly that $\epsilon\ge n^{-.0014}$ and
$\log(2+\|\widehat A_n\|_1)=o(n\epsilon)$.

For this fixed power the comparison (R8) holds with
$2^{-c_a n\epsilon}$ on the right for an absolute
$c_a>0$ depending only on a. Indeed use the three ranges
of (R8), keeping its linear term. In the intermediate
range one can use the elementary finite-difference proof
of [Moving powers §2](MovingPowers.md) with degree a
fixed. At derivative order $j\ge2$ the extra linear term
is annihilated by differentiation and all estimates are
unchanged. At $j=1$ use the sublevel check in Reading.
The losses are bounded by $C_a X^{-c'_a\epsilon}$,
since the factors $D,2^D$ there are bounded at $D=a$.
This gives the claimed power saving after decreasing
$c_a$ and proves in particular the unweighted
hypothesis (G3) of [Five groups](FiveGroups.md) at
$N_a=(4X)^a$.

The weighted transfer needs a squared error bound because
$A_n$ need not be bounded pointwise. For each test f on
one ordinary input corresponding to §1, there is one cyclic
polynomial P on $[1,N_a]$ with
$$
 \log(2+\|\widehat P\|_1)=O_a(n^{.997}),\qquad
        \|P-f\|_{L^2(W)}+\|P-f\|_{L^2(Y)}=o(1).                  \tag{P10}
$$
Here the deadlines use n, the original base length, with
the same test applied at W and at Y. All finite deadlines
are later than the cut of Five groups for large n.

To check (P10) follow Five groups §§3–4 with reference Y
and sample W. On each retained sequence use the product
of its group polynomials multiplied by the terminal table
from the final floor, grade and offset, bounded by one
and extended by zero wherever necessary. The sum over
sequences is P. The log Fourier bound follows exactly
as there since the number of sequences has logarithm
$O(n^{.009})$. For the error, (G7) with one squared
replacement gives (G8) in **$L^2$** as well. In each
term of the telescoping sum, drop all exact factors of
modulus at most one, square, and take the square root
after expectation by (G7). Sum by the triangle inequality.
The same argument works after transfer of these moments
by (G3). Between groups multiply these norm errors by
the earlier supremum bounds as before. The total over
retained sequences is $O(\exp(-c n^{.016}))$. The
discarded mass and the probability of an early visit are
$o(1)$ on either law by Five groups, and the corresponding
exact test is bounded, giving (P10).

Cauchy–Schwarz allows both replacements by P in
expectations weighted by $A_n(V)$ and $A_n(\lfloor U\rfloor)$.
For the polynomials, Fourier inversion and the twisted bound
give comparison error at most
$$
            \|\widehat A_n\|_1\|\widehat P\|_1
                                  2^{-c_a n\epsilon}=o(1).
$$

On the V side remove the shift as in Moving powers §3,
at $o(1)$ cost also in the weighted expectation since
missed mergers have probability $o(1)$ and $A_n$ has
norm at most one. On the Y side use (D12) of
[Deadlines](Deadlines.md) or (M6) for eventual convergence.
For the later deadline use (D12) for every fixed positive z
as lower bound and eventual convergence as upper bound,
then send z to infinity. The conditional errors in these
laws tend to zero also in mean square by boundedness.
Another application of Cauchy–Schwarz proves (P9).

## 3. From few bits per Walsh character to small cyclic cost

Consider the Walsh sign $\chi_S$ of a subset S of k of
the n free bits. Pair it with the additive characters
of denominator $2^n$. If $b_i=\mathbf1_{i\in S}$ then
$$
 \|\widehat{\chi_S}\|_1
  =\sum_{h=0}^{2^n-1}\prod_{i=0}^{n-1}
        \left|\frac{1+(-1)^{b_i}e(-2^i h/2^n)}2\right|.
$$
Write a frequency as $u=h/2^n$ and group the factors
in blocks of successive positions. For a stretch of l
positions with $b_i=0$, summing their product over the
$2^l$ preimages of any fixed $v=2^l u\bmod1$ costs at
most $C(1+l)$, uniformly. Indeed the product is the
modulus of $2^{-l}\sum_{r<2^l}e(-ru)$, bounded by
$\min(1,2^{-l}/(2\|u\|))$ with value one at zero, so
use harmonic summation on that grid. For a single marked
bit the sum costs at most two. Applying these bounds
from the low bit upwards, with endpoint $2^n u=0$
on the circle, yields
$$
        \|\widehat{\chi_S}\|_1\le
      2^k\left(C(1+n/(k+1))\right)^{k+1}
$$
by the arithmetic-geometric mean on at most $k+1$ free stretches.

For $k\le k_n=o(n)$ this is $\exp(o(n))$ uniformly.
There are $\exp(o(n))$ such characters by the binomial
bound. Every unit vector in their span therefore has
cyclic Fourier cost $\exp(o(n))$ by Cauchy–Schwarz.
Use in (P9) the normalized conjugate projection of
$B_n-p$ on this span whenever nonzero. This proves (P8).

## 4. Queries and random perturbations

For a cap of q queries the expected answer bit as a
function of V is a bounded polynomial on the Boolean
cube of degree at most q classically or $2q$ for quantum
bit queries. Indeed a query multiplies amplitudes by
matrices whose entries are affine in the input bits,
and the final measurement probabilities are quadratic
in amplitudes. One can keep intermediate outcomes on
extra registers, make shorter branches inactive, and
average independent randomness. Compare [PR 248,
IP §5][ip]. Thus at cap $q=o(n)$ this function A has
$\mathbb E A(B_n-p)=o(1)$ by (P8). The success probability
is $1-p+(2p-1)\mathbb E A+o(1)$, at most the majority
probability plus $o(1)$. If expected queries were $o(n)$
along a subsequence, truncate at a growing multiple of
their mean still $o(n)$, losing $o(1)$ by Markov's
inequality. This proves the lower bound.

There is also a purely dynamical consequence. Let $V'$
be made by independently **resampling** each free bit
of V with probability $r_n$ where $nr_n\to\infty$. Then
$$
           \Pr(B_n(V)\ne B_n(V'))\longrightarrow 2p(1-p).       \tag{P11}
$$
Indeed the covariance weights each squared nonconstant
Walsh coefficient by $(1-r_n)^{|S|}$. Use (P8) up to
$\lfloor\sqrt{n/r_n}\rfloor$ and the vanishing multiplier
thereafter. The same proof works for a uniform set of
exactly $m_n\to\infty$ resampled positions, since the
probability of missing S is at most $\exp(-m_n |S|/n)$.

For instance take just $\lceil\log\log(n+3)\rceil$
resampled positions, $a=2$ and deadline $\lfloor10n\rfloor$.
Proving that the fraction of changed answers tends to zero
even on a subsequence would prove Collatz. Proving that
at deadline $\lfloor 2n/\lambda\rfloor$ it tends to
**one half** would do the same. Neither limit is established.
The event at the central deadline does have strictly positive
limiting disagreement regardless of ordinary convergence.

[prior]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/space/UNIFORM_PROBES.md
[ip]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/space/IP.md
