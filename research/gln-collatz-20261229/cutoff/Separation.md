# A deterministic subpower sample and a separating trigonometric test

**Explore · PROPOSED · source-qualified.** This is an
application of [Ordinary](Ordinary.md). There are two
different error questions. The first compares two finite
experiments and has a bound. The second compares an ordinary
finite convergence count with its asymptotic density and
has no such bound here. We do not deduce global convergence
from a finite verification.

## 1. Shrinking the bias exponent

In (O1)–(O2) one can take
$$
            \kappa=(\log d)^{-3/4},\qquad d=\log_2 N             \tag{S3}
$$
for all sufficiently large N, retaining error
$O(\exp(-c d^{1/25}))$ with an absolute positive c.
In particular $N^{-\kappa}$ is then larger than $N^{-\delta}$
for each fixed $\delta>0$ at large N.

To check uniformity, use blocks of size
$n\sim\kappa d/1000$ as in Ordinary. Now $K=O(1/\kappa)$
and $\log M_K=d^{1/25+o(1)}$. The losses from binary
nonuniformity and from (O3) are at most $O(e^{-c\kappa^3 d})$
per state by the two explicit counts and a binomial tail.
The height union still costs $O(e^{-c d^{1/25}})$, since
$M_{i+1}=M_i^8$. The ceiling comparison costs
$O(e^{-c d^{1/4}})$ for one test. Use the equally spaced
exponents in (O6), with gaps $\gg 1/K$ also at both
endpoints $1/13,1/7$.

Here is the only needed uniformity in
[Sparse (F1)](../analytic/Sparse.md) for
$\rho=\kappa/100$. The size and supremum arguments there
have absolute constants. In §4 of that proof, the binomial
moment order is $\lfloor c_0\rho^2 r\rfloor\to\infty$
and the ratio of the first term to the lower bound there
is at most $(C\sqrt{c_0})^{\lfloor c_0\rho^2 r\rfloor}$,
with $c_0$ sufficiently small. The second term still costs
$O(\exp(-c n/r^4))$. Consequently the norm error there
is at most $C\exp(-c\rho^2 r)$ with absolute constants.

In products, successive r values have ratio at least
$\exp(c(\log d)^{1/4})$, exceeding every fixed power
of $\log d$ eventually. Thus the sum of earlier log
supremum costs is $o(\rho^2 r_i)$ and the first error is
$O(\exp(-c d^{1/13}))$. The number of products needed
has logarithm $d^{1/25+o(1)}$. In the Fourier cost the
extra $O(K(d^{1/4}+d^{1/7}\log d))$ is $o(\kappa d)$.
The end estimates of Ordinary, including early visits,
follow with the claimed uniformity.

## 2. A fixed sample for every interval

Let $Q=3^l$ be the smallest power of three at least N.
Take
$$
          H=\left\lceil\exp(d/(\log d)^{1/5})\right\rceil.
$$
Take **any** trit unit b and H consecutive exponents s,
and emit the three representatives
$$
      v=[2^s b+j]_Q,\qquad j=0,1,2 ,
$$
using $[0,Q)$ here. Keep just $v<N$. Use the empirical
law of $x=A+v$ with repetitions counted. Then (O2)
and §5 of Ordinary hold between this law and the uniform
interval, with (S3). Thus **one list of $N^{o(1)}$ starts**
simultaneously approximates all probabilities about the
entire future after $t_*$ in total variation. The starts
depend on the interval and can be generated before running
any Collatz steps.

In fact the law before cutting at N has discrepancy
$$
             O(\exp(-c d/(\log d)^{3/5}))
$$
from uniform at every additive frequency modulo Q. Use
[Subpower §1](Subpower.md) with the stated Korobov estimate,
splitting at remainder size $\sqrt H$ when removing periods.
Here $l=O(d)$ and the input exponent is
$c(\log H)^3/l^2$. Add the three shifts as in
[Samples §2](Samples.md). Cutting to $v<N$ and testing
any character there costs $O(1+d)$ on the Q-group by
geometric summation, and the kept mass is $N/Q+o(1)>1/4$
eventually. This proves (O1), since $3/5<3/4$.

For $A=1$ the deterministic estimate of the **finite**
uniform probability of hitting 1 by date $\lfloor5d\rfloor$
uses $N^{o(1)}$ arithmetic operations with bit lengths
$O(d)$ if $s=0,\ldots,H-1$ and $b=1$. The representatives
use doubling and reduction. During the test the bit length
can increase by at most one per shortcut. One can replace
H by any easily computed integer with comparable log
size, for instance by integer bit lengths with rounding
and a fifth root for the slowly growing denominator.
There is no assertion of polynomial cost in d, or of a
matching error bound for the difference from $d_1$.

## 3. A finite dual condition for the missing estimate

Let $E_N$ consist of $1\le x\le N$ hitting 1 by date
$\lfloor 5\log_2 N\rfloor$. Write
$$
  b_N=\min_{\mu\text{ probability on } E_N}
          \max_{0<k<N}|\sum_x\mu(x)e(kx/N)|.
$$
Ordinary Collatz is equivalent to the following condition
**with contamination allowed**. There exist unbounded N
and probabilities on $[1,N]$ with Fourier bias at most
$N^{-\kappa}$ as in (S3) and mass $1-o(1)$ on $E_N$.
Sufficiency is (O2) applied after $t_*$ and the component
density theorem. Necessity follows for the uniform laws
by [Samples §3](Samples.md) with N in place of Q.
Without contamination, $b_N\le N^{-\kappa}$ infinitely
often remains sufficient. We have not proved necessity
in this version.

If even one start fails, then for all sufficiently large N
there is a **real** trigonometric polynomial P on $x\bmod N$
with
$$
     \widehat P(0)=0,\qquad
     \|\widehat P\|_1\le1,\qquad
     P(x)\ge\tfrac12 N^{-\kappa}\quad(x\in E_N),                 \tag{S4}
$$
using at most $O(N^{2\kappa}\log N)=N^{o(1)}$ frequencies.
One can even impose this on every actually successful
$x\le N$, with no deadline.

Indeed replace $E_N$ in the optimization by all successful
starts. The event is measurable from the state at $t_*$,
so failure anywhere forces this minimum to exceed
$N^{-\kappa}$ eventually by (O2) and positive failure
density. The maximum absolute value is the maximum of the
averages of $\cos(2\pi kx/N+\theta)$ over all nonzero k
and phases $\theta$. Allow convex combinations and use
finite-dimensional minimax on their compact convex hull.
We get a mixture whose value on every successful x exceeds
$N^{-\kappa}$. Sample $O(N^{2\kappa}\log N)$ terms of the
mixture independently. The bounded-variable tail bound
and a union over N inputs give a realization within
$N^{-\kappa}/2$ everywhere. Each cosine has mean zero and
Fourier cost one or less. This proves (S4).

The converse to this last obstruction is unsafe with a
deadline. A small missed fraction could be larger than
the separating margin. A two-sided version with a precise
mean test follows in [Sandwich](Sandwich.md).
