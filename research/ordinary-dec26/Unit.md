# Unit corrections with convergence and both P-complete deadlines

**Explore · PROPOSED.** Let $T(2z)=z$ and $T(2z+1)=3z+2$.
For any fixed integer $A\ge1$ there is one autonomous map $V$
on positive integers with all the following properties.

* Every input reaches 1.
* Even steps are unchanged. On odd inputs $V(x)-T(x)$ belongs to
  $\{-1,0,1\}$. The odd branch is injective.
* At most $O_A(X/(\log X)^A)$ arguments through $X$ change.
  The step and the partial odd inverse, including its domain test,
  have logspace-uniform $\mathrm{TC}^0$ circuits.
* Both parity after $n=\ell(x)$ steps and strict drop below $x$ by
  that date are P-complete under deterministic logspace many-one
  reductions. The **same launch** works for both reductions.

A polynomial-time step gives support $O(X^{24/25})$ while retaining
convergence. A third version keeps the threshold-circuit step and
both completeness claims and has at most $2^{O(m^\epsilon)}$
changed inputs of length $m$ for any preassigned $\epsilon>0$,
without a global convergence claim. All three versions can avoid
any fixed finite initial segment of the **programmed** changes.
Only the third uses ordinary $T$ everywhere outside those changes.

[PR 251, One Unit][unit] gives the bounded change, sparse support and
descent hardness. [PR 261, Convergent][conv] gives convergence with
both hardness conclusions and exact predecessor counts using larger
corrections. Here we combine unit changes with both deadlines and
convergence. We do **not** preserve the odd image. In fact the
intervals $[T(x)-1,T(x)+1]$ for distinct odd $x$ are disjoint and
contain no other odd-source image of $T$. This proves injectivity,
gives the odd inverse by testing the unique candidate, and explains
why an exact permutation of those images would preclude any change
at this scale.

The memory below uses a short rounding code. The main issue for
convergence is that a launch outside a prescribed simulation can
visit its correction region accidentally. We bound the time to the
next such visit and show that its internal date strictly increases.
The method does not require an exact test for a valid past transcript.

## 1. Writing a bit in three odd steps

As in [One Unit §1][unit], write an odd physical state $x=2z-1$
and $R=3/2$. To keep the next physical state odd we may replace $z$
by either nearest rounding $\lfloor Rz\rfloor,\lceil Rz\rceil$.
At every earlier date $a$ of such a run,
$$
                |R^{a-i}z_i-z_a|<1\qquad(i\ge a)
$$
by the geometric sum of errors at most $1/2$. A known odd $z_a$
is recovered by rounding the quotient to the nearest odd integer.
One step backwards always uses nearest integer rounding of
$2z_i/3$, with error at most $1/3$.

Start a block with $z$ odd and end three steps later with $z$ odd.
To store zero keep it odd throughout. To store one, when $z$ is
odd in the **first** step choose its even child $E$ if $8\nmid E$,
and otherwise its odd child. At the second step, if $z$ is odd
choose the even child. On either of these steps an even $z$ has
only its exact child. On the third step keep or restore oddness.

Indeed if $E$ is chosen at once, it has one or two factors of two,
so the forced exact steps remove them by the block end. If
$8\mid E$, the odd child is $E+\sigma$ for $\sigma=\pm1$.
Its even child is $3E/2+2\sigma$, exactly twice an odd number.
Thus a block records one precisely if an internal half-state was
even. From any later date of continued physical oddness recover
the odd half-state at the block end and then the two internal
half-states by the single-step inverses. Each read uses a constant
number of divisions and rounds.

## 2. Schedule and inputs

Fix an integer $p\ge3$, taking $2/p\le\epsilon$ for the third
version. Use sufficiently large powers of two $P$. Define
$$
 N=1024P^p,\qquad B=3\cdot2^{N-2},\qquad
 L=3P(2P+1),\qquad H=BR^L.
$$
In particular $L\le N/100$. We describe the intended schedule
before specifying how a single integer selects an action.

Use the P-complete [Rule 110 prediction problem][rule] at unary
time $t\ge1$, taking the $W=2t+1$ initial bits in its backward
cone. Choose $P$ to be the first allowed power at least $t$.
Let $v$ be the integer with those bits from low to high and a
single sentinel one at position $W$. Launch
$$
                     X=B+4v+1 .
$$
Its length is $N$ and its initial half-state $B/2+2v+1$ is odd.
These encodings are logspace computable.

For the first $L$ steps keep the physical state odd. Write
$w_{-2}=w_{-1}=0$, let $w_0,\ldots,w_{W-1}$ be the input, and
write one new bit per three steps,
$$
 w_{i+W}=\operatorname{bit}_{4w_{i-2}+2w_{i-1}+w_i}(110)
                   \qquad (0\le i<tW).
$$
The bit numbering starts at zero. Fill unused blocks through
date $L$ with zero. As in [Two Starts](TwoStarts.md), at row
$h$ the positions $2h\le j<W$ give the answers at initial
offsets $j-h$ from the left. Thus the last real write
$c=w_{(t+1)W-1}$ is the required answer. At each microstep
recover the initial half-state, hence the sentinel and $t$,
and read just the needed earlier block ends by §1. This also
recovers $c$ later if every physical state through the current
one has been odd.

## 3. Steering and waiting for the deadline

Use an odd rise, choosing the ordinary odd output if possible
and one more otherwise. For contraction use the following policy
from [One Unit §3][unit]. For $x=2z-1$ odd put $y=3z-1$.

* If $z\not\equiv3\pmod4$, take the unique choice within one
  of $y$ congruent to 2 modulo 4. After the halving the next odd
  state is $3x/4+O(1)$.
* If $z\equiv7\pmod8$, take $y$ itself. The next odd state is
  $(3x+1)/8$ after the two halvings.
* If $z=8u+3$, choose the odd output with half-state $12u+4$
  or $12u+5$. The first case then gives half-state $9u+3$ or
  $9u+4$, respectively. Use the former unless $9u+3$ is
  3 modulo 4. The first case applies once again.

These are blocks of length 2, 3 or 5. In the last case the
intermediate odd states are $3x/2+O(1)$ and $9x/8+O(1)$,
both higher than the start for large $x$, and the last is
$27x/32+O(1)$. In all cases the final error from the displayed
linear part has magnitude below four by substitution. In particular
the final state lies between $3x/8-4$ and $6x/7$ for $x\ge512$.
Only the current state is used in this policy.

At a date $i$ let $q$ count odd departures before $i$. Even
states always halve. For odd states at $L\le i<N-4$ do the
following in order.

1. At $x\ge2H$ use a rise if $x<8H$, and contraction otherwise.
2. Below $2H$ with $q=i$, recover $c$ as in §2. Rise for zero
   and use contraction for one.
3. In the remaining case contract for $x\ge B/64$ and rise
   below it.

From $N-4$ through $N-2$ rise at every odd state. At $N-1$
on an odd state choose the ordinary output or one more so the
parity is $[x<B]$.

Here is the verification of the two paths. At $L$ the state is
$(1+o(1))H$ by §1 and the initial encoding. If $c=0$ the next
two rises reach the high region. There the odd states stay
above $2H$. Indeed a contraction block started at $8H$ or
higher finishes above $2H$ and its intermediate odd states are
higher than its start. Blocks start at most at $12H+O(1)$,
so individual states before the final four dates stay below
$30H$. There is no drop below the launch, including the final
window. Even states on a contraction block are at least the
following odd return.

For $c=1$ the first contraction block runs to completion.
Before its first halving any odd intermediate still reads $c$
and stays below $2H$. Later intermediate odd states are also
below $2H$ and above its start. Subsequent contraction blocks
shrink at least as fast as $(6/7)^j$ at block ends. Since
$R(6/7)^4<1$, within $4L+32$ blocks there is a first odd state
below $B/64$, well before $N-4$. This gives strict descent.
The ensuing rises and contractions keep odd states between
$B/256$ and $B/20$ for all sufficiently large $P$. Indeed the
first return below the threshold exceeds $3B/512-4$, a rise
from below the threshold reaches at most $3B/128+O(1)$, and
even a factor $3/2$ on this last bound leaves room below
$B/20$. The even states are below $B/10$.

In either region at most two halvings can remain when the final
window starts. The state at $N-1$ is odd. On the low path it
is below $B$, since three rises cost at most $R^3$ plus bounded
additive error from a state below $B/10$. On the high path it
is above $B$. Thus **both** decisions equal $c$.

## 4. An autonomous rule

At each scale $P$ use as its region all integers $x$ in
$[B/1024,256H]$ for which some $0\le q\le i<N$ gives
$$
        \left|\frac{x}{B3^q2^{-i}}-1\right|\le
                     \delta_N=\frac{N^2 2^{4P+30}}B .             \tag{1}
$$
Ranges for successive scales are disjoint. Within a scale
the pair $(i,q)$ is unique for sufficiently large $P$. The
only transcendence estimate used here and below is the standard
two-logarithm consequence of [Matveev][matveev]. For integers
$a,b$ not both zero,
$$
       |3^a 2^b-1|\ge (2+|a|+|b|)^{-C}                          \tag{2}
$$
for some fixed $C$. This follows by the lower bound on
$|a\log 3+b\log 2|$ and exponentiation near zero. The linear
form is nonzero by prime factorization. The right side in (1)
is exponentially smaller than the separation in (2).

On odd states of this region apply the rule for date $i$ with
count $q$ from §§2–3. In the writing phase require $q=i$.
When an input is to be read, require the decoded initial
half-state to have the prescribed form for some $1\le t\le P$.
Use ordinary $T$ if one of these checks fails or a requested
move is not available. A tie in an irrelevant rounding can be broken
downwards. In all events accept only integer outputs within one
of $T(x)$. On even states halve. Outside the regions use the
background rule of §5. This specifies an autonomous map with
any sufficiently large **fixed** lower cutoff on $P$.

The intended paths up to date $N-1$ stay in the stated height
interval by §3. At a state $x\ge B/1024$ an odd output has
ratio to $Rx$ within $1/x$ of one, and halving is exact.
Multiplying the ratios shows that (1) holds with the intended
$(i,q)$ throughout, since $|X-B|<2^{2P+5}$ and the relative
drift from all steps is $O(N/B)$. This argument on the
prescribed path proves that the autonomous rule follows it.
At a given length $m$ the region contains at most
$$
 O\left(N^2(1+\delta_N H)\right)
                      =2^{O(P^2)}=2^{O(m^{2/p})}
$$
integers. Indeed there are $O(N^2)$ centers, each at most
$512H$ when relevant. This proves the support claim for the
third version, which uses ordinary $T$ on the complement.

## 5. Converging backgrounds and accidental visits

Let $m=\ell(x)$ and choose one of two nondecreasing deadlines
$$
         d(m)=\min(m,32(A+1)\ell(m)),\qquad d(m)=m .
$$
Outside the regions mark an odd input when its **ordinary**
trajectory fails to drop strictly below it through $d(m)$.
On such an input take $T(x)$ rounded down to even, using
$T(x)$ itself if even. Leave all other steps ordinary. Call
this rule, extended without any regions, the background.

Ignoring the programmed regions, every $x>1$ drops within
$\max(2,d(m))$ steps. From a mark the second state is at
most $(3x+1)/4<x$. From an unmarked start follow the ordinary
orbit until the first drop. No earlier mark can intervene,
since any intervening state is at least $x$ and has at least
as long a deadline. This is the inheritance argument of
[PR 261][conv].

For large $m$, each such background passage to a smaller integer
decreases it by a relative factor at least $m^{-C_1}$ for some
constant $C_1>0$. The marked case has a constant gap. In the
ordinary case the product $3^q2^{-j}$ through the first drop
is strictly below one. It is separated from one by (2), and
the additional relative factor is at most $\exp(m/(3x))$
since no intermediate state is smaller than $x$.
The maximum in any such passage starting at $m$ bits is below
$2^{2m+2}$ by the step bound and duration.

We claim that every path under the actual rule reaches 1.
After a visit to a programmed region of scale $N$, the next
visit, if any, can only have the same or a smaller scale.
Indeed immediately after the visit the bit length is at most
$1.1N$ by the height interval and the one-step bound.
Until another visit the background passes to successively
smaller integers, with peaks below $2^{2.2N+4}$. The next
larger scale has $N'\ge8N$.

If the next visit has the same scale, the elapsed number
$d_*$ of steps is polynomially bounded in $N$. At all
intervening dates the state must have at least $N/3$ bits.
From a smaller state, background passages could never return
as high as $B/1024$ before meeting a different region. Thus
there are at most polynomially many complete background
passages, by the relative factor just proved, with at most one
last incomplete passage. Each takes $O(N)$ steps. This also
covers immediate reentry.

Suppose these two visits have labels $(i,q)$ and $(i',q')$,
and the intervening $d_*$ departures include $b_*$ odd ones,
counting the first visit's departure. Multiplication of the
actual ratios and (1) give
$$
          3^{q+b_*-q'}2^{i'-i-d_*}=1+2^{-\Omega(N)}.
$$
Here the error denotes an absolute bound, since every odd
relative error is at most $2^{1-N/3}$. The exponents are
polynomially bounded. By (2) both exponents must vanish, so
$i'=i+d_*>i$. This rules out infinitely many visits at the
same scale, even when the first visit has no relation to a
valid simulation. There are only finitely many smaller scales.
An orbit avoiding 1 forever would need infinitely many visits
by strict decrease on the background. This is impossible.

## 6. Support and complexity

For large $m$ a mark requires at least $5d(m)/8$ ordinary odd
steps by time $d(m)$. Indeed the ratio at the deadline is at
most $3^q2^{-d(m)}\exp(m/(3x))$, and $3^{5/8}<2$.
Departure words of that length correspond bijectively to
residues modulo $2^{d(m)}$. Thus the number of marks is at
most
$$
          2^{m-d(m)}\sum_{j\ge5d(m)/8}\binom{d(m)}j
                \le 2^{m-d(m)/25}
$$
by the binomial entropy bound and $H_2(5/8)<24/25$.
Adding the programmed regions and summing over lengths gives
the two stated supports. Shorter lengths below the top half
of the length range can be bounded trivially.

All the scale comparisons, rational powers, divisions and
roundings in the selector use polynomial-bit
[uniform arithmetic][hab]. Enumerate the polynomially many
possible indices and compare in parallel. The history reads
take a constant number of such layers. For the shorter
background deadline, enumerate all $2^{d(m)}$ candidate
ordinary words in parallel, compute their cylinders and all
their prefix states by the affine formula, and test descent.
This is polynomial size and logspace uniform. The full
deadline version can use direct simulation for marking.
The two decision problems are in P since the bit length
increases by at most one per step. The reduction of §2 proves
the asserted hardness.

The arithmetic replay [check_unit.py](check_unit.py) covers
the rounding code, the control branches, and complete finite
paths. The default run uses the diagnostic scales $P=1,2$ and
48 complete paths, exhaustive over inputs $1\le t\le P$. Add
`--long` for eight paths at $P=4$, of 65,536 steps each. The
replay tests the guard and uniqueness of its date on these scales.
It does not certify a lower cutoff for the arbitrary-entry proof. The statement for sufficiently large scales and the
arbitrary-entry convergence argument are proofs, independent
of those examples. Nothing here supplies the choice of odd
child under unmodified $T$.

[unit]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/ONE_UNIT.md
[conv]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/Convergent.md
[rule]: https://mural.maynoothuniversity.ie/id/eprint/15737/
[matveev]: https://doi.org/10.1070/IM2000v064n06ABEH000314
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
