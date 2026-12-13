# A Gaussian transition in the number of distinct outputs

**PROPOSED written theorem.** Take $1\le M_n\le A_n+1$
integer seeds from $0,\ldots,A_n$, with $A_n\ge1$,
all distinct. As in [SPARSE_SEEDS](SPARSE_SEEDS.md)
write $\mathcal V_n$ for the distinct affine outputs of
exact denominator $2^n$ on the whole line. No
exponential scaling assumptions on the two parameters
separately are needed. Suppose
$$
      \frac{\log(A_n/M_n)-\nu n}{\sqrt n}\to b\in\mathbb R,
                   \qquad \nu=\log2-\tfrac12\log3.
$$
Then for every selection
$$
 \boxed{\displaystyle
  \frac{\#\mathcal V_n}{2^{n-1}M_n}
                   \le\Phi(2b/\log3)+o(1),}                      \tag{1}
$$
where $\Phi$ is the standard normal CDF. For a uniform
subset the left side tends in probability to the leading
constant, so (1) is sharp even for a single seed.
In fact for a uniform subset, in probability in the
weak topology of finite measures,
$$
 \boxed{\displaystyle
 \frac1{2^{n-1}M_n}\sum_{x\in\mathcal V_n}
       \delta_{n^{-1/2}\log(1+x/M_n)}
          \ \longrightarrow\
          1_{(0,\infty)}\,\mathcal L\left(b+\tfrac{\log3}{2}Z\right),
                       \qquad Z\sim\mathcal N(0,1).}              \tag{2}
$$
The right side is a restriction without normalization.
Thus only the positive part of the normal range remains
at the scale of a fixed fraction of all possible pairs.

The proof uses
[BRIDGE (1)](../trits/BRIDGE.md) as in SPARSE_SEEDS §4
and the common sets of
[PR 232, DYADIC_CORES §2](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md)
with their stated inputs. The interval $[1,4)$
problem studied in [TRANSITION](../trits/TRANSITION.md)
has a different transition, involving much smaller
fractions of all the pairs.

[Finite checks](check_seeds.py) compare the covering and
collision formulas with exhaustive subset sampling.

## 1. Low grades

Write $M=M_n,\ A=A_n$. At grade q define
$$
          z_q=\frac1{\sqrt n}\log(3^q 2^{-n} A/M).
$$
There are $2^{n-1}M$ eligible seed-word pairs, since
the first chronological bit must disagree with the seed.
Under uniform sampling of these pairs $z_q$ tends in
distribution to the normal variable on the right of (2),
uniformly in the choice of seeds. Indeed all but the
first bit are independent fair bits. Fix $\epsilon>0$.
We first show that pairs with $z_q\le-\epsilon$
give $o(2^{n-1}M)$ distinct outputs for every selection.

If $M\ge n^2$, discard words with intercept greater
than n, an $o(1)$ fraction by the bounded square-root
moment at seed zero before requiring the first bit.
All remaining outputs are at most
$M e^{-\epsilon\sqrt n}+n$, so the entire grid through
this point has $o(2^{n-1}M)$ elements.

If $M<n^2$, put $r=\lfloor n^{1/4}\rfloor$ and
inspect the path with $2r$ steps left. Its homogeneous
term at that date is at most
$2^{2r} M e^{-\epsilon\sqrt n}=o(1)$, since every
remaining multiplier is at least $1/2$. Except for
an $o(1)$ fraction of the full word list the intercept
there is at most n by the same moment bound. The
chance of being below $2n$ at that date and then
avoiding $[0,B)$ through the next r steps is $o(1)$
for a sufficiently large fixed integer B. Indeed
use the surviving square-root estimate of [ALL_SEEDS](ALL_SEEDS.md)
§2, with cost $O(\sqrt n\,\rho^r)$ for a fixed
$\rho<1$. This estimate concerns the entire fair list
before restricting to low grades, so there is no
conditioning of the remaining bits. The initial bit
requirement costs at most a factor two. All remaining
low-grade outputs now lie in
$\bigcup_{r\le l\le n}K_{n,l}(B)$ of DYADIC_CORES.
Its cardinality is $O(2^n/\sqrt r)$ by (3), (6)
there. This proves the low-grade claim.

Counting all the pairs at higher grades separately
and then letting $\epsilon\downarrow0$ proves (1).

## 2. High grades

Take now a uniform subset. Keep pairs with
$z_q\ge\epsilon$ and use the same exclusions as in
SPARSE_SEEDS §4. Namely require
$$
   a\ge A/n,\qquad |q-n/2|\le n^{2/3},\qquad
      \beta_w\le n,\qquad R_{n,q}(\beta_w)\le n .
$$
Here $a$ is the seed, $\beta_w=C_w/2^n$ is the
intercept, and $R_{n,q}$ is the trit density of
legal words at exact grade q as in BRIDGE. The
excluded fraction of all pairs is $o(1)$ in
probability by the same estimates there, valid
even when M is bounded, since the expected fraction
of selected seeds below $A/n$ is $O(1/n+1/A)$.

For each retained pair with output x,
$$
          M e^{z_q\sqrt n}/n\le x\le M e^{z_q\sqrt n}+n .
$$
Thus the coordinate in (2) differs from $z_q$ by $o(1)$
uniformly. At any one seed the homogeneous terms at
different retained grades are separated by more than n,
so the outputs do not coincide. At one grade, distinct
words have distinct intercepts. For fixed x a grade q
can supply at most $n\binom nq 3^{-q}$ retained pairs
over all seeds, since it fixes the trit class of
the intercept. For $z_q\ge\epsilon$,
$$
          2^n 3^{-q}\le (A/M)e^{-\epsilon\sqrt n}.
$$
Therefore there are at most
$n(n+1)(A/M)e^{-\epsilon\sqrt n}$ potential retained
pairs at x. Given one pair is sampled, each other
pair is included with probability $(M-1)/A$.
Consequently the expected fraction of all pairs
involved in such a collision is $o(1)$. This proves
that, up to an $o(1)$ loss in the normalization of
(2), the high-grade points can be counted once
per pair.

For a bounded Lipschitz test the retained sum
therefore agrees in probability up to $o(1)$
with the limit restricted to $z\ge\epsilon$.
The other outputs add at most the low-grade bound
of §1 and the fraction of pairs with $|z_q|\le\epsilon$,
times the test norm. In particular overlap with
lower grades causes no problem. Letting $\epsilon$
decrease to zero proves (2), also jointly on any
finite list of tests. Tightness follows from the
same argument and the uniform binomial tails.
