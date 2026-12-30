# A two-multiplier limit at individual levels of the observed array

**Explore · PROPOSED.** Use the notation and probability
normalization of [Flattening](Flattening.md), now for a
T-invariant probability $\mu$ on the binary integers.
The full exterior array has weak limits of a particular
form, including for nonatomic laws. An extra measurement
of a few bits of the integer part separates the two factors.

For a binary integer x, $x/2^l\bmod1$ uses its residue
modulo $2^l$. Let $J_l$ be the number of selected maps
$U_i$ in the construction there, so $J_l$ is binomial
of $l-1$ trials. Write
$$
              \lambda_l=\mathcal L(3^{J_l}W/2^l\bmod1).
$$
Here $W\sim\mu$. Denote by F the law on the real line of
$$
               Y=\sum_{i\ge1} b_i 3^{b_1+\cdots+b_{i-1}}2^{-i}
$$
for fresh fair bits. It converges almost surely by the
strong law. This is the real series in [Shape](../cutoff/Shape.md).

## 1. Result

Take any subsequence with $\lambda_l\Rightarrow\lambda$.
No average over levels is taken. Then
$$
 \begin{gathered}
   (\times2)_*\lambda=(\times3)_*\lambda=\lambda,\\
    Y_l/2^l\bmod1\quad\Longrightarrow\quad
                     \lambda * (F\bmod1),                         \tag{C103}\\
    Y_l/2^{l+r}\bmod1\quad\Longrightarrow\quad\lambda
        \qquad(r\to\infty,\ r=o(\sqrt l)).                        \tag{C104}
 \end{gathered}
$$
Here $Y_l$ is the binary random variable of Flattening.
$\lambda$ has mass at zero at least $c=\mu(\mathbb Z)$.
It dominates $(1-w)$ times circle Haar, where w denotes
the weight of zero-entropy components in the ergodic
decomposition of $\mu$. In fact for $r$ as in (C104),
without passing to a subsequence, the event
$E_l=\{\|Y_l/2^{l+r}\|_{\mathbb R/\mathbb Z}\le2^{-r/2}\}$
satisfies
$$
             \boxed{c\le\liminf\Pr(E_l)
                          \le\limsup\Pr(E_l)\le w.}               \tag{C105}
$$

In particular if $\mu$ is supported on ordinary integers
or ergodic positive-entropy laws, with any mixing between
those two cases, the two limits in (C105) equal c. There
may be a third part for actual limiting path measures.
No entropy hypothesis on ordinary escaping trajectories
is proved here.

## 2. The argument

A binomial law of $l-1$ trials changes in sum norm by
$O(l^{-1/2})$ under a unit translate, by unimodality and
the estimate of the largest atom. The same applies to
adding one trial. Also $3^{J_l}/2^l\to0$ in probability
and its square-root moment decays exponentially since
$(1+\sqrt3)/(2\sqrt2)<1$. Tripling $\lambda_l$ thus
changes it by $O(l^{-1/2})$ in sum norm. Doubling
$\lambda_{l+1}$ gives $\lambda_l$ to the same accuracy.

By T-invariance replace W by $TW$ in $\lambda_l$. For
$e=W\bmod2$ we have
$$
       3^{J_l}TW/2^l
             =3^{J_l+e}W/2^{l+1}+e3^{J_l}/2^{l+1}\pmod1 .
$$
The last term costs exponentially little on tests with
supremum and Lipschitz bounds one, by the square-root
moment. Given W the exponent law differs by $O(l^{-1/2})$
from that of $J_{l+1}$. Thus consecutive levels differ
by $O(l^{-1/2})$ on such tests, and $\lambda_{l+r}$ has
the same limit when $r=o(\sqrt l)$. This proves both
invariances for every limit.

Writing the affine recurrence for $Y_l/2^l$ gives
$3^{J_l}\Omega(W)/2^l$ plus a real intercept having the
law of the first $l-1$ terms of Y by reading the bits in
reverse order. Truncate that intercept to its first h terms
in the reversed order. The tail in bounded Lipschitz tests
costs $o_h(1)$ uniformly in l by convergence of the series.
Conditional on these h bits, $J_l$ is a binomial of
$l-1-h$ trials plus a fixed integer at most h. Also
$\Omega(W)=3^{1-e}W+1-e$. Thus the first term has law
$\lambda_l$ up to $o_l(1)$ for fixed h, uniformly on the
conditioning, by the same binomial and small-offset
estimates. Send l to infinity then h to infinity. This
proves the independence in the convolution. After division
by $2^r$ the whole intercept tends to zero in probability,
while the exponent law differs by $O((r+1)/\sqrt l)$ from
that for $\lambda_{l+r}$ even with the extra power in
$\Omega$. This gives (C104).

For any fixed ordinary integer W the contribution
$3^{J_l} W/2^l$ tends to zero in probability, as does
$3^{J_l}\Omega(W)/2^l$. Moreover the real intercept is
tight, so $E_l$ has conditional probability tending to one.
For a positive-entropy ergodic law the proof of (C102)
with fixed nonzero frequency works also on
$3^{J_l} W/2^l$, without $\Omega$ or the intercept.
This gives uniform circle measure as limit by trigonometric
approximation. Then (C104) shows that the shrinking arc
in (C105) has probability tending to zero, by first using
a fixed closed arc. Integrate over the ergodic decomposition
for the upper and over ordinary integers for the lower.
These arguments also establish the two dominations of
$\lambda$.

## 3. An obstruction to cancellation between the two widths

Let $\widehat\lambda(n)=\int e^{2\pi i n x}\,d\lambda(x)$.
For every nonzero integer n,
$$
     c-\frac{w-c}{4}\le\Re\widehat\lambda(n)\le w.              \tag{C106}
$$
Indeed $\lambda-c\delta_0-(1-w)\operatorname{Leb}$
is a positive invariant measure of mass $w-c$.
Its coefficients at $n,2n,3n,4n$ coincide. Integrating
$|\sum_{j=0}^4 e^{2\pi i j n x}|^2$ against this measure
gives five times its mass plus twenty times the real
part of the coefficient, which is nonnegative in total.
The lower factor $-1/4$ is attained for this calculation
on the uniform orbit of nonzero fifths, at $n=1$.

In [Torsion (6)–(8)](../cutoff/Torsion.md), take the
full-failure limiting measure divided by its positive mass.
Its cycle part from subtracting the escape width is
supported on ordinary integers, so its mass fraction
$\alpha$ satisfies $c\ge\alpha$. At the first harmonic,
$\widehat F(1)\ne0$ by [Shape (16)](../cutoff/Shape.md).
Thus (C103) and (C106) give
$$
      \liminf_l\Re\left(\phi_l(1)/\widehat F(1)\right)
                        \ge\alpha-(w-\alpha)/4 .
$$
A vanishing first harmonic of the **full** array would
require a zero-entropy escape contribution at least four
times the cycle mass. This test does not require first
subtracting the escape array. The inequality does not
assert that the harmonic vanishes.

## 4. What the lifted measurement requires

At fixed $l,r$ one can realize (C104) in Torsion by
retaining the integer part of the observed site modulo
$2^r$ in addition to its odd numerator modulo $2^l$.
Specifically, in the event there replace
$y\in a/2^l+\mathbb Z$ by $y\in a/2^l+2^r\mathbb Z$,
with a odd modulo $2^{l+r}$. The splitting proof of
Torsion (8) is unchanged: each exterior word has exactly
the same endpoint numerator before reduction, now recorded
modulo $2^{l+r}$. For the inner values, projection to that
fixed modulus is permitted by weak convergence on the
binary integers. The positive total mass is the same
after summing the refined outcomes. This gives the law
of $Y_l\bmod2^{l+r}$ in the long-time limit. Only then
do we let l and r grow. No estimate uniform in the
initial averaging length is assumed.

For comparison [PR 266, Columns §3][col] treats averages
over spatial windows. One may also use [Rudolph's
theorem][rud] to decompose the doubly invariant law
in (C103) into a Lebesgue component and zero-doubling-entropy
remainder. We have not used that theorem for (C103)–(C106).
There is no inference that the doubly invariant law is
jointly ergodic, or that a zero-entropy binary input cannot
also contribute to its Lebesgue part.

[col]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/orbit-sums/Columns.md
[rud]: https://doi.org/10.1017/S0143385700005629

## 5. Which rational points give the sign loss?

For each periodic orbit of the binary map T, write one
vertex as $a/b$ in lowest terms, $b>0$. Then
$\gcd(b,6)=1$. For its uniform probability measure one has
a full-sequence limit
$$
         \boxed{\lambda_l\Longrightarrow
             \operatorname{Unif}\{-2^i3^j a/b\bmod1:
                                     i,j\ge0\}.}                 \tag{C107}
$$
This is uniform on a finite set without counting
multiplicities. To see this, write p for the period and
q for its count of odd steps. For $q=0$ the only orbit
is zero. Otherwise $b\mid 2^p-3^q$, so b is coprime to
both multipliers and all vertices have the same denominator.
The numerators at consecutive steps satisfy
$a_{s+1}\equiv 3^{e_s} a_s/2\bmod b$ with parity $e_s$.
Take an integer t such that $2^l t\equiv a_s\bmod b$.
For that vertex the real phase is represented by
$$
             \frac{3^{J_l} a_s}{2^l b} - \frac{3^{J_l}t}{b}.
$$
The first term goes to zero in probability, and in the
second the exponent becomes uniform modulo the order of
three modulo b, with the trivial interpretation at $b=1$.
In the quotient of the unit group modulo b by powers of
three, the order of two divides p. Averaging over s thus
gives every coset in the displayed orbit equally often.
This also removes the shift by $2^{-l}$.

For a mixture of periodic laws and ergodic positive-entropy
laws, dominated convergence now gives convergence in (C103)
and (C104) on all levels. Exactly the periodic mass with
denominator b gives the weight on reduced rationals of
denominator b in this limit. In particular (C105) recovers
exactly $c=\mu(\mathbb Z)$ in this case. Use a fixed closed
arc shrinking to zero for the upper bound. Ordinary
integers here include negative points, and no such
decomposition has been shown for actual escape measures.

The sign loss in (C106) already occurs for invariant
binary inputs. The cycle $1/5,4/5,2/5$ has the nonzero
fifths as its limiting orbit. Even the numerical constraint
on odd density in Torsion (7) allows this loss. For example
iterate T from $187/5$. The successive numerators are
$$
 \begin{gathered}
 187,283,427,643,967,1453,2182,1091,1639,2461,3694,1847,2773,4162,\\
 2081,3124,1562,781,1174,587,883,1327,1993,2992,1496,748,374 .
 \end{gathered}
$$
There are 17 odd numerators in 27 steps, and
$17/27>1/\log_2(28/9)$. This is a test of (7) alone.
The stronger asymptotic odd-frequency bound for a simple
ordinary escape is $1/\log_2 3$, which exceeds $17/27$.

## 6. Retaining the binary point

Consider a joint subsequential limit of
$(W,3^{J_l}W/2^l\bmod 1)$. Write $\lambda_x$ for the
conditional circle law given $W=x$, defined almost
everywhere. Then
$$
      (\times3)_*\lambda_x=\lambda_x,\qquad
      (\times2)_*\lambda_{Tx}=\lambda_x.                         \tag{C108}
$$
The proof of tripling invariance was uniform conditional
on W. For the second identity use continuous tests of x
and the phase. Replacing $3^{J_l}W/2^l$ by
$2\cdot3^{J_l}TW/2^l$ again costs a bounded shift of
the exponent and an asymptotically negligible offset,
conditional on W. To identify the limit of the latter
pair, integrate a test g of W against its conditional
expectation given TW. This conditional expectation, as
a function of TW, can be approximated in $L^1(\mu)$ by
continuous functions, with the same error for every l
by invariance. Hence the conditional phase in the
second pair has limit $(\times2)_*\lambda_{Tx}$ as
asserted.

In particular $x\mapsto\widehat\lambda_x(n)$ belongs to
the completed tail $\bigcap_{r\ge1}T^{-r}\mathcal B$,
since it equals $\widehat\lambda_{T^r x}(2^r n)$
almost everywhere for every r. For any ergodic input
and any finite orbit Q of rational points with denominators
coprime to six under doubling and tripling,
$\lambda_x(Q)$ is constant almost everywhere. Indeed
$\lambda$ has no mass on $2^{-1}Q\setminus Q$ since
$Q\subset 2^{-1}Q$ and doubling preserves the marginal.
This holds for almost every conditional law too. Now
use (C108) and ergodicity. A rational atom in the
marginal of an ergodic input cannot in this sense come
from just a proper positive-mass subset of inputs.
