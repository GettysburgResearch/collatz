# Returning to ordinary integers from ternary denominators

**Explore · PROPOSED, SOURCE-QUALIFIED.** Use the ordinary shortcut
on positive rationals of odd denominator. Its branch is the parity
of the reduced numerator. We determine an **exact probability
flow across all the grids** $3^{-h}\mathbb N_{>0}$ and a limit
theorem for other initial distributions. The endpoint is an
ordinary integer. The continuous input is the proposed density
theorem [Density, §§1–3][density]. See [Scan](Scan.md) for how
these grids arise in integer progressions.

## 1. The law at the integer end

Write $F$ for the left-continuous real density of the invariant
law of the two fair maps $x/2,(3x+1)/2$, zero on $x\le0$.
We import boundedness, continuity off a null set, the everywhere
identity and the upper and lower estimates
$$
 F(x)=F(2x)+\tfrac13 F((2x-1)/3),\qquad
                  F(x)\asymp (1+x)^{-2}\quad(x>0).
$$
Define
$$
   G(x)=\tfrac23 F((2x-1)/3)=2(F(x)-F(2x)).
$$
This is the real density just after a random odd update,
supported on $x>1/2$. For every nonnegative integer $h$ set
$$
       \pi_h(n/3^h)=3^{-h}G(n/3^h),\qquad n=1,2,\ldots .
$$
These point masses **sum to one for every $h$**. At $h\ge1$
run through the next odd departure, including its update.
The image law is **exactly** $\pi_{h-1}$. Even when a numerator
has a factor of three we retain the nominal grid index.
In particular after $h$ such departures the law is
$$
          \pi_0(n)=G(n)\asymp(1+n)^{-2} .
$$
For any bounded label $f$ satisfying $f(2n)=f(n)$ everywhere,
$$
          \sum_{n\ge1}G(n) f(n)=2\sum_{n\ \mathrm{odd}} F(n) f(n).
                                                                     \tag{1}
$$
This includes the indicator of never reaching 1. The equality
follows by telescoping along powers of two.

**Proof of the flow.** For a nonnegative density $u$, use
$\mathcal D_h u$ to mean the same grid sampling, without
normalization. Define the real density operator
$$
      Lu(y)=\frac13\sum_{r\ge0} u\left(2^r(2y-1)/3\right),
      \qquad y>1/2,\qquad Lu(y)=0\quad(y\le1/2),
$$
with $u$ zero on the nonpositive half-line. The positive
antecedents of $v/3^{h-1}$ through exactly $r$ halvings and
one odd departure are
$$
               \frac{2^r(2v-3^{h-1})}{3^h}
                  \quad\text{if }2v>3^{h-1}.
$$
The parenthesis is odd. Consequently the deterministic
pushforward of $\mathcal D_h u$ is $\mathcal D_{h-1}Lu$.
On the real line $L$ is the transfer operator of choosing
$r$ with probabilities $2^{-r-1}$ and applying
$x\mapsto(3x/2^r+1)/2$. The two identities agree including
their normalization.

Now $LG=G$ by the expression in differences of $F$ and
telescoping. This shows the grid masses are all equal and
Riemann sums at $h\to\infty$ give their common value one,
using the tail bound. The same bounds justify (1).

## 2. Other starting laws and averaging the denominator

Let $\mathcal K_h u$ denote the finite measure on ordinary
positive integers obtained by running $\mathcal D_h u$
through $h$ odd departures. Consider any nonnegative probability
density $u$ on $(0,\infty)$, Riemann integrable on bounded
intervals and bounded by $C(1+x)^{-2}$. Suppose $w_H(h)$
are probability weights on nonnegative integers with mass
escaping every finite set and
$$
           \sum_{h\in\mathbb Z}|w_H(h+1)-w_H(h)|\to0,             \tag{2}
$$
extending by zero. Then in total variation
$$
                \sum_h w_H(h)\mathcal K_h u\longrightarrow\pi_0.
                                                                     \tag{3}
$$
In particular one may use the binomial weights on a moving
interval of positive limiting mass as in Scan. One can also
round a real input of density $u$ up to the next grid point,
since its input law differs from $\mathcal D_h u$ by $o(1)$
in total variation. This last fact follows by upper and lower
Riemann sums on compact sets and the uniform tail bound.

The proof uses averaging in (2). It does not assert (3) at
every single large deterministic index for arbitrary $u$.

### Real Cesàro convergence

First, $N^{-1}\sum_{i=0}^{N-1} L^i u\to G$ in $L^1$.
For a density bounded by a multiple of $G$, conjugate $L$ by
$G$ on $(1/2,\infty)$ to get the positive operator
$P\phi=L(G\phi)/G$. It preserves constants and integrals
against $G(x)\,dx$, so is an $L^2(G\,dx)$ contraction by
Jensen. Every nonnegative invariant integrable density is a
constant multiple of $G$. Indeed two stationary probabilities
for the random affine maps above can be coupled using identical
choices. Their difference is multiplied by a product with
binary log drift $\log_2 3-2<0$, so it tends to zero almost
surely. Bounded Lipschitz tests give equality of the measures.
The Hilbert mean ergodic theorem now gives the assertion for a
nonnegative input dominated by a multiple of $G$, since the
limit is nonnegative, invariant and has the prescribed mass.

For general $u$, $Lu$ is supported on $x>1/2$ and absolutely
continuous with respect to $G\,dx$. Truncate its ratio with
$G$ and use $L^1$ contraction, then remove the first iterate
from the average. This gives the stated real convergence.

### Passing the average to the grids

The identity of §1 implies
$$
              \mathcal K_h(L^i u)=\mathcal K_{h+i}u .
$$
The measures on the right have uniformly bounded mass. Hence
(2) lets us replace $u$ in (3) by its **fixed** $N$-term
Cesàro mean $u_N$ with an $o(1)$ error. For this fixed $N$,
$$
 \limsup_{h\to\infty}
    \|\mathcal K_h u_N-\pi_0\|_1
        \le \lim_{h\to\infty}\|\mathcal D_h u_N-\mathcal D_h G\|_1
        =\|u_N-G\|_1 .
$$
For the last equality note that $L^i u$ is continuous almost
everywhere by induction. Away from $y=1/2$, the infinite
series converges locally uniformly in its tail by the quadratic
bound at infinity, which is preserved at each fixed iteration.
Possible unbounded values near finite singularities cause no
difficulty. The piecewise constant extensions from the right
grid endpoints converge almost everywhere, and their integrals
converge to one because $\mathcal D_h L^i u$ has the same
mass as $\mathcal D_{h+i}u$. Thus they converge in $L^1$ by
Scheffé's lemma. Sending $N$ to infinity proves (3).

## 3. The time to clear $h$ factors

Under $\mathcal D_h u$, the number $S_h$ of shortcut steps
through the $h$th odd departure satisfies
$$
                           S_h/h\to 2
                      \quad\text{in probability}.                 \tag{4}
$$
This holds at each large index, even without (2). Normalize
the input if necessary. First use $\pi_h$. At every remaining
level $d\ge1$ the state has law $\pi_d$. The probability of
at least $r$ halvings before the next odd departure is bounded by
$$
       C3^{-d}\sum_{a\ge1}(1+2^r a/3^d)^{-2}\le C2^{-r},
$$
by divisibility and integral comparison. For each fixed $b$,
as $d\to\infty$ the next $b$ waiting times (each including its
odd update) converge jointly to independent geometric variables
of mean two. Indeed any particular tuple prescribes one parity
prefix, hence one residue of the numerator modulo the corresponding
power of two, with the asserted limiting weight by Riemann sums
on that residue. The individual tail bounds ensure uniform
integrability for a fixed block.

Divide the $h$ successive waiting times into blocks of size $b$.
The expectation of the absolute deviation of the overall
average from two has upper limit at most the expected absolute
deviation for the mean of $b$ independent geometrics. This
uses the triangle inequality, the law at each remaining level
and a negligible final fragment. Send $b$ to infinity.

For a general $u$ the very first wait has the same tail bound
up to a constant. Past it, the inputs $\mathcal D_{h-1}Lu$ are
uniformly absolutely continuous asymptotically with respect to
$\pi_{h-1}$: truncate the density ratio in the real law as above
and use $L^1$ convergence of the grid extensions of $Lu,G$.
Explicitly, the mass of the positive part of
$\mathcal D_{h-1}(Lu-CG)$ tends to $\int(Lu-CG)_+$ for each $C$,
which tends to zero as $C$ increases. This proves (4).

[density]: https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/DENSITY.md

## Finite arithmetic

[Grid.lean](Grid.lean) proves the inverse formula of §1 with
independent prescribed halving count. It also proves that
the parity word on a fixed odd grid distinguishes residues
and that the two alternating words identify precisely the
numerators $b,2b$ below the modulus when both fit. The continuous
input and the passage to limits are outside these Lean statements.
