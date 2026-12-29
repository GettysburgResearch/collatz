# A least launch and permanent winner on both clocks

**Explore · PROPOSED.** On a hypothetical escaping component
use units throughout, meaning positive integers prime to three.
[Coincidence](Coincidence.md) compares two choices at equal
shortcut time. Here we add two more conditions at equal odd depth
without increasing the speed threshold. The argument uses
[Rivals §§1–2](Rivals.md) and [Coincidence §§2–3](Coincidence.md),
plus the negative-input observation in [PR 250, Align][align].
The growth hypothesis is open.

## 1. Statement

Take the reference path to start at an odd unit.
Write $S$ for one odd return, so $Sx=(3x+1)/2^{v_2(3x+1)}$
on odd inputs. For an odd unit $p$, its odd phase contains the
odd units $x$ with $S^n x=S^n p$ for some $n\ge0$. The odd-depth
score at such a meeting is $x/2^{A_n(x)}$, where $A_n$ counts
shortcut steps to that return. Compare this score at every depth,
allowing all competitors with that endpoint and odd depth.
On the shortcut clock compare the earlier score $3^{Q_t(x)}x$ at
fixed $t$, without fixing the odd count $Q_t$.

Keep $p_i,b_i,W,L_i,u_i,\gamma,\sigma,\nu$ from Coincidence.
Let $C_N^*$ count dates $0\le i<N$ with $L_i<7$ and $p_i$ odd
meeting **all four** requirements.

* It is the least unit in its equal-time class and wins the
  shortcut score at every time.
* It is the least odd unit in its odd phase and wins the odd-depth
  score at every odd depth.

Then
$$
       \boxed{\displaystyle u_N-u_0\le\nu N+10(1+C_N^*) .}         \tag{1}
$$
In particular $\alpha=\liminf_i(\log_2 b_i)/i>\nu$ implies lower
density at least $(\alpha-\nu)/10$ on the shortcut clock.

In terms of the lower exponential growth $\beta$ of the least
odd units per odd phase, the sufficient condition becomes
$$
          \beta>\gamma-\tfrac{26}{17}=0.0555507\ldots .           \tag{2}
$$
This also gives positive lower density of the fourfold coincidences
on that clock. For comparison [PR 250, Slope §3][slope] uses
$\beta>\gamma-4/3=0.2516291\ldots$ for the two odd-clock conditions
at positive lower density. Its added conclusion about all smaller
partners lying in earlier phases is **not** asserted in (1) or
(2). Neither lower speed is necessarily that of the actual orbit.

## 2. The two clocks

For an odd $p_i=p$, take any odd unit $x$ in its odd phase.
The corrected height ratio $W(x)/W(p)$ is $2^h$ with
$h=A_n(x)-A_n(p)$ at a meeting. We have
$$
                        x\ge2^h p.                               \tag{3}
$$
For $h\le0$ double $x$ repeatedly to align the shortcut times and
use optimality of $p$. For $h>0$, if $x<2^h p$, put
$z=x-2^h p<0$. The first $h$ parities of $z$ and $x$ coincide
using the same formulas also on negative integers. Thus
$T^h x=3^{Q_h(x)}p+T^h z<3^{Q_h(x)}p$, since the negative
integers stay negative. But $T^h x$ belongs to the shortcut class
of $p$ and has corrected height $3^{Q_h(x)}W(p)$. This contradicts
optimality. Formula (3) proves the permanent odd-depth score
condition.

If $W(p)$ is minimal in its odd phase, (3) forces $p$ to be the
least launch there. Its corrected height must then be minimal
in the shortcut class too. In fact a smaller corrected height in
that class would be $W(p)/3^s$, $s\ge1$. Such a launch would use
$s$ more odd steps at an equal-time meeting. Advance it through
these $s$ odd departures and strip the following powers of two.
The resulting odd launch belongs to the phase of $p$ with
corrected height at most $W(p)/2^s$, impossible. Thus $p=b_i$
by optimality. It follows that at any odd date with $L_i<7$
not counted by $C_N^*$, there is an odd unit $m$ of minimum
corrected height in its phase, chosen least in a tie, such that
$$
 W(p_i)=2^d W(m),\qquad
 L_i=2^d L(m)+(2^d m-p_i),\qquad d\ge1.                          \tag{4}
$$
The last parenthesis is a positive odd integer by (3), and
$L(m)\ge1$.

## 3. What a low date can be

We work in an interval free of the counted dates. For an odd date
with $L_i<7$ the only possibilities in (4) are

| Type | $d$ | $p_i$ | Minimum $L_i$ | Initial true word |
|---|---:|---|---:|---|
| A | 1 | $2m-1$ | 3 | $10$ |
| B | 1 | $2m-3$ | 5 | $110$ or $1111$ |
| C | 2 | $4m-1$ | 5 | $110$ |

Here and below true words specify the actual parities of $p_i$,
and apply to successive optimizers until a skip $J\ge2$. For type B,
$m\equiv3\bmod4$ gives $110$. If $m\equiv1\bmod4$ then $Tm$
is even and $L(Tm)<5/2$ since $L(m)<2$. So $T^2m$ is odd,
$m\equiv1\bmod8$ and the word is $1111$. In this case
$L(m)\ge5/3$ and $L_i\ge19/3$. For type C,
$L(m)<3/2$ forces $m\equiv3\bmod4$.

The following rules apply when the dates in question lie far
enough inside the interval to inspect the next two halvings.
Any correction below five must be on an odd date of type A,
since an even date would halve below three and reach an odd one
within two steps. An odd correction below three is impossible by (4).

**Type A.** An ordinary odd step forces a $10$ pair. The
correction $x$ becomes $(3x-1)/4<5$, so the next odd date is
again A. If the initial $x<13/2$, a skip is required after zero,
one or two such pairs. Indeed the third iteration gives less than
three. Having $r=0,1,2$ pairs before the skip requires respectively
$x\ge3,13/3,55/9$.

**From a $110$ word.** Suppose three actual updates $110$ connect
two odd low dates, starting at $p=2m-3$ or $4m-1$. Write
$p'=(9p+5)/8\equiv4\bmod9$ for the next launch and $m'$ for
its representative. The oddness of $p'$ is automatic for a
permanent launch here. If even, $(p'-1)/3$ is an odd unit beating
it at $p'/2$.

* If the new type is B or C then $m'\equiv8\bmod9$. Two direct
  odd inverse steps give the positive odd launch
  $z=4(m'+1)/9-1$ with $S^2 z=m'$. A unit $z$ belongs to the
  phase of $p$. For a target of type C, $z=(p-3)/8$, equal to
  $(m-3)/4$ from B or $(m-1)/2$ from C. Both are units smaller
  than $m$, impossible. For the latter use $m\equiv2\bmod3$ as
  $4m-1$ is a unit. For a target of type B, $z=(p+1)/4$.
  From B this is $(m-1)/2$, so the starting $m$ must be
  $1\bmod3$. Thus there cannot be two consecutive transitions
  to B by this rule.
* A transition from C to A would give $m'=(9m+1)/4$.
  But $T^2m=(9m+5)/4=m'+1$ is even, having used two odds, and
  has height $W(m')$. Stripping at least one factor of two
  contradicts minimality at the new phase.
* A transition from B to A gives $m'=(9m-7)/8$. Since it is odd,
  $m\equiv7\bmod16$, so $T^3m$ is even. This forces
  $L(m)\ge1+8/27$ by the three odd updates. Moreover the type A
  date **must skip** if there is room to inspect its $10$ pair
  and two more dates. Otherwise the next type A would give
  $m''=(3m'+1)/4=(27m-13)/32$. But
  $T^3m=(27m+19)/8=4(m''+1)$, so $S^3m$ is obtained by stripping
  at least three factors of two. Since
  $W(m'')=(27/32)W(m)$ this is too small.

## 4. Reusing the real comparison

Use $G$ of [Coincidence §3](Coincidence.md) with $a=13/2$ and
$X=2^tL$ at local date $t$. Our target for a block starting at
$L=x$ is $X_{\rm end}\ge G^q(x)$ with $q$ the sum of $J$ in
the block. We can use the same single updates for even dates and
for $x\ge a$. We treat low odd starts with at least eleven dates
available including the start, none counted by $C_N^*$.

For a starting A take the skip forced by §3, as detailed below.
For starting B or C with actual word $1111$, use the comparison
for that word in Coincidence §4. Otherwise we have $110$.
If a skip occurs on either first odd, or the next odd at date
three, the early skip bounds there apply. With no such skip,
date three has correction less than $107/16$ and must be type B.
Indeed A would have had to skip and C is impossible.

If the fourth odd at date four skips, the corresponding bounds
of Coincidence §4 apply unchanged. In particular if $x<167/27$,
the correction at date three is below $19/3$, forcing a true
prefix $110$ from there. If the word at date three starts $1111$,
use the last comparison in Coincidence §4 with $x\ge167/27$.

It remains that the first four odds are ordinary and the word
starts $110110$. Date six is odd, with correction below
$(9\cdot107/16-5)/8<7$. Its only possible type is A, by the
transition rules. Hence it skips. The intervening B at date three
has correction at least $5+16/27$ by the transition from B to A.
Consequently $x\ge5+128/243=1343/243$.

### Skips at A

For all remaining cases the skip is on a launch $p\equiv1\bmod4$
of type A. The table gives lower endpoints $x_0$ for the comparison.
Here $t$ is the skip date, $h$ the count already spent and
$X_0$ the value just before the skip evaluated at $x=x_0$.

| Earlier word | $x_0$ | $t$ | $h$ | $X_0$ |
|---|---:|---:|---:|---:|
| Empty | $3$ | 0 | 0 | $3$ |
| $10$ | $13/3$ | 2 | 1 | $12$ |
| $1010$ | $55/9$ | 4 | 2 | $48$ |
| $110110$ | $1343/243$ | 6 | 4 | $1088/3$ |

The skip gives $Z=3^J X_0-2^t c$. If $J=3,c=5$ or $J=4,c=23$,
the successor $(3^Jp+c)/2$ would be even and $7\bmod9$, so its
immediate odd rival wins at the half. These are impossible.
For $J\ge5$ bound by the case $(5,81)$ and an extra factor
$3^{J-5}$. For $J=4,c\le19$ use $(4,19)$. This leaves the six
columns below. Each entry gives the margin above
$G^{h+J+e}(x_0)$ using $e$ extra ordinary odd updates.

| $t$ | $(2,1)$ | $(3,1)$ | $(3,7)$ | $(4,19)$ | $(4,25)$ | $(5,81)$ |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.75 | 6.25 | 0.25 | 10.75 | 4.75 | 40.25 |
| 2 | 3.5 | 19.5 | 10.5 | 26.5 | 127.5 | 111.5 |
| 4 | 52 | 60 | 412 | 52 | 348 | 284 |
| 6 | 0 | 256 | 512 | 768 | 5120 | 4864 |

The rule for $e$ is as follows.

* Take no extra updates in row zero, or in columns $(3,1)$,
  $(4,19)$ and $(5,81)$.
* Else take one extra update. The successor is odd by reduction
  modulo four in the three remaining columns.
* In row four, columns $(2,1),(3,7)$, take two extra updates.
  Indeed the correction before the skip is
  $(9x-7)/16<13/4$. Thus in $p=2m-1$ the odd $m$ has
  $L(m)<9/8$, forcing $m\equiv3\bmod4$ and $p\equiv5\bmod8$.
  The skip successor is $3\bmod4$ in either column.

If an extra update itself skips, stop there. Its lower bound is
the ordinary formula multiplied by $3^{J-1}$, which covers the
remaining comparison including the possible last extra odd since
$G(y)\le3y$. The table follows by applying $Z\mapsto3Z-2^{t+l}$
at extra date $t+l$ and subtracting the indicated iterate of $G$.
Each check suffices at the lower endpoint by the Lipschitz bound
in Coincidence §4. This proves the block comparison using at most
eight updates.

### Accounting for the exceptional dates

Proceed as in Coincidence §5 with at most ten unprocessed dates
per interval without counted dates. This costs at most
$3/2+11(\gamma-1)<8$ per interval including a counted date.
For $j\le N$, $Q=\sum_{i<j}J_i$ this gives
$$
       u_j-u_0\le(\gamma-\sigma)Q+8(1+C_N^*).
$$
Stopping at the last $j<N$ with $L_j<20$ gives an error at most
$8\gamma/\sigma+\nu\log_2 20$ at that date. Add at most
$\gamma-1$ for that step, and at most $\nu$ per later step.
The total error coefficient is below ten as claimed in (1).

## 5. Converting the speed

Index the forward odd phases by $j\ge0$ against the odd reference
$Y_0$, so $S$ increases the index by one. Each component member
has an integer shortcut index $i$ by equal-time meeting, extending
to negative indices if needed. Lack of repetitions makes both
indices well defined. For a unit launch $x$ at $(i,j)$,
$$
                   W(x)=W(Y_0)3^j/2^i .
$$
Let $h_j$ be the minimum corrected height on odd units of phase
$j$ and $I_j$ the corresponding maximum shortcut index. All
$i\le I_j$ occur there if evens are included, by doubling. Advancing
a minimizer gives $I_{j+1}\ge I_j+1$. An odd unit predecessor
with gap at most four exists at the next minimizer. Indeed an
inverse $(2^b y-1)/3$ is integral at $b=1$ or $2$, and increasing
$b$ by two replaces this predecessor by four times itself plus
one, giving a unit if needed. Thus $I_{j+1}\le I_j+4$.

For $i>I_0$, no negative phase occurs since it could advance to
phase zero at a later index. For $I_{j-1}<i\le I_j$ the minimum
unit height in class $i$ is therefore $2^{I_j-i}h_j$. As in
Rivals the relative correction tends to one uniformly on late
shortcut classes, so $\log_2 b_i=\log_2 h_j+O(1)$ there. The same
comparison holds between $h_j$ and the least ordinary odd unit
of phase $j$. To see uniformity over the whole odd phase, choose
one smallest odd unit per phase. Their reciprocal sum is finite
by the same parity packing as in Rivals §2. Indeed after a common
number of shortcuts the images are distinct at each fixed odd
count, since otherwise two different odd phases would agree.
The extra factor $k+1$ for $k$ shortcuts preserves the power
saving. The log correction on any odd phase $j$ is bounded by
one third of the tail reciprocal sum of those least odd units.

Writing $\beta=\liminf_j(\log_2 h_j)/j$ and
$I_j=\gamma j-\log_2 h_j+O(1)$ gives
$\alpha=\beta/(\gamma-\beta)$. This proves (2) from (1). Each
counted odd contact occurs at its own $I_j$ because it realizes
the minimum corrected height there. Thus positive lower density
also transfers to the odd indices, since $I_j\ge I_0+j$.

## 6. Finite checks

Run `python -B check_rivals.py` here for the transition identities
on representative residues and all 24 exact table margins in §4.
The script does not prove the interval comparison or the escape
implication.

[align]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/winners/ALIGN.md
[slope]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/winners/SLOPE.md
