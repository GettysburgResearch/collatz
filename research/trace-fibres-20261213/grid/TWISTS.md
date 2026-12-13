# A sign change switches the leading period

**PROPOSED written theorem.** We resolve the all-period asymptotic
on a family of exceptional denominators of [SPARSE](SPARSE.md).
The two factors $2^n\pm3^k$ of the determinant at $(2n,2k)$
have comparable sizes, but essentially different periods.
The additional input to [DOMINANCE](DOMINANCE.md) is
[PR 237, MOVING (1) and §1][M] with its stated dependencies.
All results here use positive rationals and the shortcut map.
In particular a minus sign in a congruence does not change the
branch rule.

Let $a,c$ be positive coprime integers prime to six with
$\log(ac)=o(n)$. They may vary with n. Assume
$$
 k=n/2+o(n),\qquad d\mid a2^n-\epsilon c3^k,\qquad
 d\ge2^n/n^A,\qquad \epsilon\in\{1,-1\}                            \tag{1}
$$
for a fixed $A>0$. In particular $d$ is prime to $6ac$, and
$\log_2d\sim n$. Put $b_n=(k-n/2)/\sqrt n$,
$\nu=\frac12\log(4/3)$ and $\psi(b)=\sqrt{2/\pi}\exp(-2b^2)$.
Use either $Z(d)=B(d), m=d$ (denominators dividing d), or
$Z(d)=A(d),m=\varphi(d)$ (exact denominator d), with the
all-period log weights of [TOWER](TOWER.md).

**Theorem.** With $r=1$ for $\epsilon=1$ and $r=2$ for
$\epsilon=-1$, the complete answer on (1) is
$$
 \boxed{\displaystyle
       \frac{\sqrt n}m Z(d)=
        1_{a=c=1}\ \frac{\nu}{\sqrt r}\psi(\sqrt r\, b_n)+o(1).}    \tag{2}
$$
Whenever the main term stays bounded below, the entire leading
term is supplied by **least period rn and grade rk**. For every
fixed K, a random fractional column and all its integer translates
by $0,\ldots,\lfloor n^K\rfloor$ reach a single such cycle at
a common multiple of rn with probability tending to one. The
multiple is tight in probability.

For example at $k=n/2$ the primitive grade-$2k$ cycles of least
period $2n$ and reduced denominator dividing $2^n+3^k$ number
$$
                   (1+o(1))\frac{2^n}{2\sqrt\pi\,n^{3/2}}.         \tag{3}
$$
For $2^n-3^k$ the corresponding number is $2^n n^{-2+o(1)}$
by [EXCHANGE](../swap/EXCHANGE.md). At $5\cdot2^n-3^k$
the full trace is $o(2^n/\sqrt n)$ even without specifying a
period. The last conclusion applies also to either untwisted
sign when $|b_n|\to\infty$ under (1).

## 1. Lifting with a relative multiplier

Pass to a subsequence with sign, truth of $a=c=1$, and the limit
of $b_n$ in the extended line all fixed. Put p equal to k for
a finite limit b and to $\lfloor n/2\rfloor$ otherwise. Use
the grid, layers and output pairs of SPARSE (3) with this p.
In the fractional group one has
$$
                    2^{-n}3^p=\epsilon(a/c)3^{p-k}.                \tag{4}
$$
For any fixed number of layers and bounded windows in
$i/\sqrt n$, all the starting columns can consequently be
written $\{A_j3^{e_{j,i}}z\}$, with a single z uniform on G,
$$
 A_j=\epsilon^j a^j c^{J-j},\qquad
 e_{j,i}=i+j(p-k)+h\ge0
$$
for $0\le j\le J$, using a common $h=o(n)$ sufficiently large.
Indeed take $z=\{3^{-h}c^{-J}u\}$. Each multiplier is an odd unit
and its absolute value is $\exp(o(n))$.

Condition on the real floor terms in all these expressions.
For clarity, the desired binary comparison need only hold
**on average over the real partition**. There are $\exp(o(n))$
intervals cut by all the breakpoints. For each piece and each
residue through t digits the grid count differs from m times
its length divided by $2^t$ by $O(2^{\omega(d)})$, by the
same numerator count as in DOMINANCE §3. Choose $t=n-o(n)$
with $n-t$ large enough that the sum of all errors divided by
m tends to zero faster than every inverse power of n. This
is possible since all factors other than $2^t/m$ in the sum
are $\exp(o(n))$.

For the last $n-t$ dates we record a minor uniformity detail.
When $n-t$ is large, the elementary loss $d/\varphi(d)$ in
DOMINANCE §3 need not be absorbed by a binomial tail for the
entire remainder. Instead put
$t_0=n-\lceil C n/\log n\rceil$ for the individual sample,
where C is a large fixed constant, and take $t\le t_0$.
At any one column, **without conditioning on the real pieces**,
the binary residues through $t_0$ are uniform up to vanishing
sum-norm error by the same unit count. Deviations on the segment
from t to $t_0$ are $o_{\Pr}(\sqrt n)$ by its sublinear length.
For the remaining $n-t_0$ use the previous comparison to
$t'=n-\lceil(A+4)\log_2n\rceil$ with the $O(\log n)$ loss, then
the trivial estimate beyond $t'$. The square-root moment and
all-row count bounds for individual layers apply with no
change: there are at most $\lceil d/2^n\rceil$ representatives
of any one n-word in a column sample, and the extra factor after
normalization is $O((1+n^A)\log n)$.

## 2. When two layers are independent in the limit

For a finite b and $a=c=1$, the fractional columns repeat after
r layers, with exactly the same phases. Use these r layers once.
In all other cases consider any fixed J successive layers.
We claim that on this list the scaled limit maps are **independent**
coalescing Brownian maps, each of duration one and variance rate
$1/4$, with output drift $-b$ for finite b and zero for infinite
$b_n$ limit. We justify the independence here, since common
binary input does not imply it automatically.

Use the Haar prefix in §1. Within each layer the convergence,
with exact equality indicators, is DOMINANCE §§3–4. In fact
the lowest column of that layer is an affine function of the
common unread input with odd slope. Integer offsets inside the
layer have log size $O(\sqrt n+\log H)$ on a window (normalize
at that lowest column). Between distinct layers take two sample
arms. Their slope ratio on the common tape has the form
$$
               \alpha=(\epsilon a/c)^{j'-j}3^v,\qquad
                     v=(j'-j)(p-k)+O(\sqrt n).
$$
The offset is an arbitrary fixed binary integer. Count differences
change the exponent by one at a mismatch. On any block of
length comparable with n starting at a fixed fractional date,
conditionally on its prefix, the two *centered count increments*
divided by $\sqrt n$ have independent Gaussian limits, in
probability over the prefix. This statement holds also for
the first block. Here is a proof using [M][M].

* Suppose the two bases have ratio different from one in absolute
  value, or have opposite signs. No exponent gives exact equality.
  At the block start the change of v is $O_{\Pr}(\sqrt n)$ by
  the individual fair walks. On prefixes where that change is
  at most $n^{3/4}$, all levels within a further $n^{3/4}$ have
  valuation $v_2(\alpha3^s-1)=o(n)$, uniformly. Indeed after
  clearing denominators the nonzero integer difference has log
  size $o(n)$, and the denominator is odd. If the maximum
  valuation over the whole block is $o(n)$, apply MOVING (1).
  Otherwise along a further subsequence a level of valuation
  at least a fixed positive multiple of n occurs. By the order
  of 3 modulo powers of two it is the only level above
  $3+\log_2(2n)$ and is farther than $n^{3/4}$. Use the
  independent replacement after first visit in MOVING §1.
  It changes the law by $o(1)$ by the maximal inequality for
  the individual centered walks, and its increments have the
  required product comparison. The two alternatives suffice
  by subsequences.
* In the remaining case $\alpha=3^v$, two layers under comparison
  necessarily have $|v|/\sqrt n\to\infty$. Indeed otherwise we
  would already have identified them in the list of r layers.
  Switch to independent bits at the first visit to equality
  as permitted also for infinite valuation in MOVING §1.
  This switch again has probability tending to zero, including
  conditionally in probability at the start of the block, by
  the same maximal inequality.

The conditional statements apply to the common binary filtration:
at each prefix the base of either arm is an odd affine image of
the remaining Haar variable. In any joint path limit the centered
coordinates are continuous martingales in the joint filtration
by the marginal fourth-moment bounds and passage of the martingale
identities against past tests. Between different layers the product
of two centered coordinates is also a martingale: the conditional
increment product has vanishing scaled mean by the preceding
comparison and uniform integrability from the binomial moments.
This gives zero cross bracket. Within each layer the bracket
relations of coalescing motions hold by their marginal path law
(brackets can be computed from the paths by quadratic sums).
Until first within-layer meeting the joint bracket is diagonal,
so Lévy's characterization, stopping at meetings and retaining
one representative each time, gives independent systems across
layers. This proves the claim. The deterministic centering
shifts are applied only to the outputs.

As in DOMINANCE §5 the individual expected image counts imply
exact coverage by dyadic representatives in the coupling, jointly
for the finite list. The probability of an arrival at a jump of
the next independent map vanishes, so the limiting compositions
are valid on entire starting windows.

## 3. Classification

When there are arbitrarily many independent layers, the limit
of the expected number of distinct outputs on a window of width
L after J layers is $1+2L/\sqrt{\pi J}$. A common drift does
not affect this count, by translation invariance. Letting L
and J tend to infinity as in SPARSE §5 proves (2) with vanishing
main term. The tail argument there uses
$\log d\sim n$ and $d/m\ll\log n$.

In the repeating case, form the composition of the first r layers.
Their independence in the limit gives a single coalescing map of
duration r with drift $-rb$. This follows from independent Brownian
restart at each date and translation invariance. After that
composition it is the **same map** that is iterated at each return
to layer zero. Its limit has the finite range, no-hit and barrier
properties of DOMINANCE §5, with time rescaled by r. One may use
a countable list of windows for both layers as in that proof.
On each interval of constancy of the first limiting map the
second map is evaluated near a single nonjump input. When output
values for two such intervals agree in the composition, the
corresponding discrete outputs agree eventually by equality on
dyadic representatives of the second map. Hence the full
composition has the same rectangle and exact-coverage properties.
This justifies iteration even though a new independent map is
not available at the next return.

The expected fixed count on a unit scaled window is the density
at zero of $N(-rb,r/4)$, i.e. $\psi(\sqrt r\,b)/\sqrt r$.
The fixed pairs are exactly $T^{rn}x=x$, $Q_{rn}(x)=rk$ in the
represented rows. A proper divisor of $2n$ is either n or at
most $2n/3$. In the n case the grade is k over that shorter
period, so the reduced denominator divides both $2^n-3^k$ and
$2^n+3^k$ and is one. For a unit window the integers in the
$H$ rows have negligible expected count $O(\sqrt n H/m)$
when the full grid is used and are absent on an exact grid.
The other short periods give $O(2^{2n/3})$ physical states
before averaging. The analogous bound for $r=1$ is $O(2^{n/2})$.
Also the probability of starting in a column whose denominator
is at most $2^{2n/3}$ is $o(1)$ by the divisor bound.
Thus short periods affect neither the leading fixed count nor
the conclusion about reaching the primary cycle.

The expected number of all other periodic pairs in a window
tends to zero by the uniform-integrability and trapping argument
of DOMINANCE §5. To use fixed counts below H for the log-weight
sum, one detail is needed when $r=2$. The crude height estimate
on **all** $2^{2n}$ words used for one period would be too large.
Instead count high excursions from a low phase.

For each cycle of period rn and grade rk the sum of bounded
even weights $w(x)$ of GRID is $rn(\nu+o(1))$ exactly. The
number of states on it below H need not individually be $rn+o(n)$.
We show that over all such cycles combined the difference is
$o(m/\sqrt n)$ states. Start at a phase $x\le M=n^{K'/4}$
where $H=\lceil n^{K'}\rceil$, $K'>2A+2K+300$. If within the
next $n$ dates a value reaches H, the number of starting phases
is at most
$$
      O\!\left(n(M+1)(d+2^n)(M+n)/H\right).
$$
Indeed each j-word has at most $(M+1)(d/2^j+1)$ starts up to M,
and the real fair recursion from M has mean $M+j/4$. If the
next n images all exceed M, their first one is at most
$(3M+1)/2$. From that first image onward all factors are at most
$(3+1/M)^e/2$, forcing a fraction of ones bounded away from
$1/2$ on the high side, hence exponentially few starts relative
to d after the same multiplicity allowance. For any cycle with
a phase below M and a phase at or above H, use the **last**
phase at most M before such an excursion and multiply the
resulting bound by rn. This is $o(m/\sqrt n)$. No primary
cycle can stay entirely above M because of its log deficit per
step. Thus all but a negligible number of its family of phases
are counted below H. The same estimates with a larger fixed
$K'$ are available whenever needed.

Multiplying the primary phase count by the log deficit per step
and applying the GRID tail to the other cycles completes (2).
It also proves (3) upon division by $2n$ in the fixed-state count.
The result classifies these particular sparse divisors. It does
not include the constant denominator one as n tends to infinity,
nor does it treat a prescribed ordinary starting value.

[M]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/probe/MOVING.md

## Finite check

[check_twists.py](check_twists.py) computes the exact primitive
cycle counts from the two lists of word constants. For words of
grades $2k-q,q$ with constants $C,F$ the full numerator is
$3^q C+2^n F$. For an allowed denominator $2^n\pm 3^k$ test
divisibility by the complementary factor $2^n\mp 3^k$ and use
Möbius inversion on word powers. The script checks the unsieved
count by direct enumeration through $n=8$. Examples at $k=n/2$
are below. These small counts do not verify the asymptotics.

| n | cycles for minus | cycles for plus |
|---|---:|---:|
| 10 | 4 | 13 |
| 14 | 43 | 128 |
| 18 | 572 | 1260 |
| 20 | 2125 | 4044 |
