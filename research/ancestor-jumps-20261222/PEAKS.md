# Large peaks among least ancestors

**PROPOSED.** Let $X$ be uniform on $A_n$ and set $v=p(1-p)$,
$$
          W_n=\max_{0\le i\le n}
                       \frac{\log_3(T^i X/X)}{\sqrt{nv}}.
$$
We use [Excursion §1](EXCURSION.md) and the effective transfer in
[Transfer](TRANSFER.md) and [Labels](LABELS.md). Two consequences
go beyond convergence on fixed continuity sets.

* There exist $c,C>0$ with $\Pr(W_n\ge t)\le C\exp(-ct^2)$ for
  $t\ge0$ and all sufficiently large $n$. Hence all positive moments
  converge to the corresponding moments of the excursion maximum.
* For **each** sequence $t=t_n\to\infty$ with $t\le A\sqrt{\log n}$
  for any fixed $A$, using natural logs,
  $$
             \log\Pr(W_n\ge t)=-(2+o(1))t^2.                    \tag{1}
  $$
  For example a peak at least $X\,3^{\sqrt{v n\log n}}$ occurs
  with conditional probability $n^{-2+o(1)}$.

The same statements hold conditional on a prescribed label from
Labels (1) with polynomially many cells. An additive error of order
$n^{-1/2}$ in the profile would not by itself give (1) at this example.

## 1. A uniform upper estimate

Except for starts below $2^{0.8n}$ the log path differs from its score
path by $O(n2^{-0.8n})$ as in [Count](COUNT.md). The discarded mass
is exponentially small and $W_n=O(\sqrt n)$ deterministically since
$T(x)\le2x$. It suffices to bound positive words at the binary
horizon, since $|A_n|\gg 2^{Hn}L_n$. Their normalized counting mass
at score $s$ is at most $C(1+s)\rho^s$ by Walk (1).

Use the positive-cycle representation in Excursion §1. Conditional
on the cycle sets and their letters, each cyclic order is uniform.
With the original increments, the maximum height is bounded by
$$
                 s+\max_{\text{cycles}} \mathcal R_m ,
$$
where $\mathcal R_m$ is the range of the length-$m$ partial sums
centered by the cycle mean. Indeed completed cycles and any linear
part inside the current cycle contribute at most $s$, since all
cycle totals are positive. The range of the centered bridge is
unchanged by cyclic rotation, including the rotation chosen using
the perturbations.

For any fixed count the uniform random ordering satisfies
$$
                  \Pr(\mathcal R_m\ge u)\le C e^{-c u^2/m}.      \tag{2}
$$
For a proof let $D_i$ be its empirically centered sum. Then
$D_i/(m-i)$ is a martingale up to $i<m$ by sampling without replacement.
On the first half its increments are bounded by $C/m$. The maximal
Azuma inequality, and reversal on the second half, give (2). The
same proof gives $C\exp(-c u^2/r)$ for the maximum absolute centered
change on the first $r\le m/2$ steps, or starting at any fixed
cyclic position by exchangeability. Bounded small lengths cause no
difficulty.

Put $h=t\sqrt{nv}$ with $t\ge1$. The mass with $s>h/2$ has a
geometric tail, at most $C e^{-c't^2}$ for $t=O(\sqrt n)$.
At $s\le h/2$, group lengths by
$2^{-j-1}n<m\le 2^{-j}n$. There are at most $2^{j+1}$ cycles in
that group. Sum (2) with threshold $h/2$ over groups, obtaining
$C e^{-c''t^2}$. This proves the first bound after adjusting constants.

## 2. Sharp upper exponent

Take $t$ as in (1). Fix small $\epsilon>0$ and discard $s>\epsilon h$
at cost $\exp(-\omega(t^2))$. Using (2) and the same grouping,
cycles with $m<\delta n$ contribute at most $C e^{-4t^2}$ for
sufficiently small fixed $\delta$. For the other cycles the fraction
of ones is $p+o(1)$, uniformly since their positive scores are
at most $s$.

A range at least $(1-\epsilon)h$ supplies a cyclic interval of that
centered gain. Round both ends to a fixed grid of $J$ equal parts
on the cycle, rounding the grid dates to integers. By the short-block
version of (2), the probability of a rounding error greater than
$\epsilon h$ is at most $CJ\exp(-c\epsilon^2 J h^2/m)$, at most
$C_J e^{-4t^2}$ for $J$ sufficiently large. There are at most $J^2$
nontrivial grid intervals. For any one of length $r$, $r/m$ bounded
away from zero and one, the probability of gain at least
$u=(1-2\epsilon)h$ is at most
$$
                 C_J\exp\left(-\frac{u^2}
                  {2(v+o(1))m(r/m)(1-r/m)}\right).              \tag{3}
$$
To verify the prefactor here, use independent binomials of sizes
$r,m-r$ at the empirical parameter. The conditional mass at the
first count above the threshold is their product at opposite
deviations divided by the binomial atom at its mean for size $m$.
Stirling gives (3)'s exponential times $O_J(m^{-1/2})$ because the
deviations are $O(\sqrt{m\log m})$ and both portions are macroscopic.
If the cycle contains $q$ ones, successive hypergeometric probabilities
at counts $a,a+1$ have ratio
$$
             \frac{(r-a)(q-a)}{(a+1)(m-r-q+a+1)} .
$$
It is decreasing and at most $1-c_J u/m$ above the threshold,
by subtraction of the numerator from the denominator. The tail
factor $O_J(m/u)$ cancels the atom prefactor up to a bounded factor.
This proves (3) also for slowly growing $t$.
Use $(r/m)(1-r/m)\le1/4$, $m\le n$, and at most $1/\delta$ long
cycles. Let $\epsilon\downarrow0$ to obtain the upper exponent $-2$.

## 3. A lower bound that preserves all ancestor tests

Fix $0<\lambda<1/10$ and $K=\lfloor\lambda n\rfloor$. Use a possible
score $s$ on the unit grid in a fixed interval $[S,S+1]$ where
$\Phi(S)>0$. All constants below may depend on this choice and on
$\lambda$. We construct paths as follows.

**End blocks.** Under the forward law $\mathcal Q$ with independent
Haar trits require the first $K$ letters to pass $E_K$.
Under $\nu_s$ require the terminal block of $K$ letters to pass
$T_K(s)$. Their respective masses are at least $c_\infty>0$ and
$\Phi(S)>0$. Retain heights
$$
        a=\sigma(w_K),\qquad y=s-\sigma(b_K)
                       \quad\text{in }[d\sqrt K,D\sqrt K]
$$
at the inside ends, for some fixed $0<d<D$. Here $b_K$ is the final
block. We still have both masses bounded below. For the lower cutoff
use Walk (1) and the linear harmonic weights, giving
$O_S((d+K^{-1/2})^3)$. For the upper cutoff the second moment under
either harmonic weight is $O_S(1+K)$. Indeed, for the underlying
centered walk killed on reaching nonpositive height the expectation
of $(1+x)$ on surviving paths stays bounded by its initial value.
The one-step increase in the expectation of $(1+x)^3$ is at most a
constant times the surviving first moment, by bounded increments
of mean zero and nonnegativity of the polynomial on the discarded
exit. Iterate, then use the linear harmonic upper bound. This also
works for a first step from zero.

Require additionally $s-S_i>G+3$ on the terminal block for
$K/2\le i\le K$, using suffix notation and $G=C_1\log n$ rounded up
as in Transfer §3. By Walk (6) this costs
$O_S((1+G)^3/\sqrt K)=o(1)$. The terminal count is
$pK+s-y>K/2$ for large $n$.

**Middle block.** Its length is $m=n-2K$. Require height above
$G+3$ everywhere inside and an even date nearest the midpoint with
height in $[h+2,h+2+\sqrt n]$. The two portions of lengths
$m_1,m_2=m/2+O(1)$ use independent fresh bits before specifying their
counts. For each admissible midpoint height $z$ in this interval,
the required count deviations are $z-a$ and $y-z$. The product of
their binomial atoms is at least
$$
             c_\lambda n^{-1}
               \exp\left(-\left(\frac{2}{1-2\lambda}+o(1)\right)t^2\right)
$$
uniformly, by Stirling since $a,y=O(\sqrt n)$ and $t\to\infty$.
There are $\gg\sqrt n$ midpoint values on the compatible grid, since
the total count is fixed and both portions have lengths comparable
to $n$.

The positivity restriction costs at most a constant factor in this
lower bound. For the first portion the count is at least
$\lceil pm_1\rceil$. Couple uniform lists at increasing counts by
turning on more entries of one uniform permutation. Starting at
$a-(G+3)$ the chance of staying positive is at least the chance
at count $\lceil pm_1\rceil$ from height $c\sqrt{m_1}$, choosing
$c>0$ small compared with $d\sqrt\lambda$. By Bridge (1), its joint
mass with that count is $\gg c^2/\sqrt{m_1}$. Choose $c$ small enough
that the relative error is less than half the main term. Divide by
the count atom $O(m_1^{-1/2})$. Use the same argument backwards with
negated increments for the last portion (equivalently swap zeros and
ones and replace $p$ by $1-p$ in the ballot proof).

Sum the midpoint bounds and divide by the two end weights
$U^-(a)U^+(y)=O_\lambda(n)$, exactly as in Bridge (5).
The Haar model therefore supplies positive word mass at least
$$
           c_\lambda L_n
               \exp\left(-\left(\frac{2}{1-2\lambda}+o(1)\right)t^2\right).
                                                                    \tag{4}
$$

**Why this entire event can be used.** We need errors smaller than
(4), which can be a small fixed power of $n$ times $L_n$.
Choose all exceptional exponents in Transfer and Labels larger than
$10+4A^2/(1-2\lambda)$, increasing $B,G$ and the number of bands
accordingly. The earlier estimate for the end restrictions still holds
at this choice. Use the effective comparison of $E'_K$ with uniform
trits in Transfer, since $E_K$ implies $E'_K$. All extra tests here are
visible or factor by pair. The selected early band is before $K$, and
the interior height requirements begin at $K$. Thus (4) transfers
with negligible loss after multiplying by $2^{Hn}\rho^s$.

On actual words every shorter comparison remaining outside the
exceptional sets fuses in $j\le J=\lceil(\log n)^8\rceil$ aligned
letters, at a cut of height at most $G$. A cut up to $K-J$ is
covered by $E'_K$. From $K-J$ through $K$ the height is at least
$a-J>G$, then the middle block and the terminal restriction keep
it above $G$ through date $n-K/2$. A later cut gives an incoming word
of length at most $K/2$, covered by $T_K(s)$. Longer incoming clocks
are either discarded by the full last-passage estimate of Labels or
detected within $J+B<K$ by the initial test. Thus (4) counts genuine
least ancestors to the required accuracy. Divide by $|A_n|$ and send
$\lambda\downarrow0$ to obtain the lower exponent in (1).

Finally the maximum score over even dates and the last date differs
from the full maximum by at most one. The record of Labels includes
these dates, so (1) persists at any of the specified label values,
using arbitrarily high polynomial accuracy and shifting $h$ by a
bounded amount. For the uniform sub-Gaussian bound use Labels (1)
up to $t=\sqrt{C_2\log n}$ with sufficiently high polynomial accuracy.
Above that threshold divide the unconditional bound by the label
probability $\gg n^{-A'}$ for the fixed cell budget exponent $A'$,
choosing $C_2$ large enough to absorb this loss by decreasing the
Gaussian constant. This proves uniform integrability of every fixed
positive power, as asserted.
