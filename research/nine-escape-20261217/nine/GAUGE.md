# The logarithms in the size of the correction measure

**PROPOSED written theorem with one additional source input.**
We use [Center](CENTER.md), [Transfer](TRANSFER.md), the elementary
[affine merger estimate](ARM.md), and the pure trit-power case of
[local progression comparison (1)][lp]. The latter uses
[`lyapunov_weaver` and `fourier_wren`, Theorem 6][mix]. The extra trits matter here
because we retain a fixed positive fraction of the initial bits
at each transition. We give the precise application in §3.
No Diophantine conjecture is used. The critical upper bound is
still open.

This refines the small-arc mechanism of [Lag §2][lag]. The phase
below keeps the odd count. Even on the basin of 1 its distribution
is singular, with a specific Hausdorff measure describing its size.

## 1. Measures

Use the positive shortcut $T(2u)=u,T(2u+1)=3u+2$. Put
$a=\log2$, $b=\log3$ and $\nu=a-b/2$. Use $Q_t$ for the
number of odd departures. On a circle of any fixed length
$P>0$ suppose a fixed set $C$ of positive integers and a function
$\Gamma:C\to\mathbb R/P\mathbb Z$ satisfy, for all $x>R$,
$$
      \mathbf1_C(x)=\mathbf1_C(Tx),\qquad
      \Gamma(x)=\Gamma(Tx)+a-b(x\bmod2)\quad(x\in C).              \tag{1}
$$
The threshold $R$ is fixed. Put $\theta(x)=\Gamma(x)-\log x$.
This changes very little on edges at large height,
$$
       \theta(Tx)=\theta(x)-
             \log\left(1+\frac{x\bmod2}{3x}\right).
$$
For the main example take $C$ the basin of 1, $P=2\nu$ and
$\Gamma(x)=a t-bQ_t(x)$ for any $t$ with $T^t x=1$. Then $\theta$
is the log correction accumulated to first hitting 1, reduced
modulo $P$. Other examples include the following.

* On the basin of a cycle of period $p$ and grade $q$ take
  $P=ap-bq>0$ and $\Gamma(x)=\log y+a t-bQ_t(x)$ on reaching
  one fixed member $y$ at time $t$.
* On an escaping component with reference $y$, take $P=b$ and
  $\Gamma(x)=a(t-j)$ when $T^t x=T^j y$. This gives the reflection
  of the angle in [Phase][phase].
* For one fixed nonperiodic $y$, take the set of all $x$ reaching
  $y$ with $\Gamma(x)=\log y+a t-bQ_t(x)$ at the unique visit.
  One may use any $P>0$ and $R=y$.

There is a common weak limit $\mu$ of the following subprobabilities.
Draw $x$ with weights proportional to $1/x$ in $[X,eX)$ or
uniformly in $[X,4X)$, discard $x\notin C$, and record $\theta(x)$.
The mass of $\mu$ is the natural density of $C$. For sufficiently
small $r>0$, put
$$
        h(r)=r\sqrt{\log(1/r)\,\log\log\log(1/r)} .
$$
We claim that
$$
   \boxed{\displaystyle
       0<\limsup_{r\downarrow0}
            \frac{\mu(B(\theta,r))}{h(r)}<\infty
                                      \quad\mu\text{-almost surely}.}   \tag{2}
$$
More explicitly, $\mu$ is absolutely continuous with respect to
Hausdorff measure $\mathcal H^h$ and is carried by a Borel set $E$
of finite $\mathcal H^h$ measure on which $\mathcal H^h\ll\mu$
as measures. Thus when nonzero it has Hausdorff dimension one and
is singular to arc length. The positivity of its mass in each
component example follows from [Transfer (8)](TRANSFER.md) by
[Center §3](CENTER.md). A target divisible by three in the last
example may give zero mass.

### Existence and change of band

For a real bounded Lipschitz test of the angle, with zero weight
off $C$, the one-step comparison at log scale $w$ in Center §2
still works. Replacing the angle by that of the next state costs
$O(e^{-w})$. To erase the class modulo three on the odd branch,
use the angle a further $l=\lfloor w/1000\rfloor$ steps on at
cost $O(2^l e^{-w})$, since $T^j z\ge2^{-j}z$ and all these
states exceed $R$. Now use [Transfer (9)](TRANSFER.md).
The log-uniform band uses $F=\mathbf1_{[0,1)}$ in Center §2.
Iterating until the first fair crossing of a fixed large $B$
has error $O_A(B^{-A})$ on this test. The overshoot calculation
in Center §3 gives a limit for the comparison, proving convergence
by letting $B$ grow. Natural density and the common weak limit
follow first for the uniform band, then for initial segments by
geometric decomposition, then for log-uniform bands by partial
summation. The same argument permits real cutoffs.

## 2. What is needed from nearby scales

Write $B_i=2^i$. Fix a small $\eta>0$ as in §3, and use a
sufficiently small positive $\epsilon$ allowed by [Arm](ARM.md).
Define
$$
 t_i=\lfloor\eta B_i\rfloor,\qquad
 M_i=\lfloor\exp(\epsilon t_i)\rfloor,\qquad
 c=1-\epsilon\eta,\qquad r_i=\exp(-cB_i).
$$
Take $1/2<c<1$. Thus $M_i/e^{B_i}\asymp r_i$. For log scale
$w$, write $Z(w)$ for the probability distribution proportional
to $1/x$ on the integers of $[e^w,e^{w+1})$.

We use a finite succession of comparisons, from level $K$ down
to level $J$ for any $K>J$ with $J$ sufficiently large. Start
at $w_K=B_K$, $x_K\sim Z(w_K)$. At each $i>J$ generate a tape
of independent fair bits, with the tapes for different levels
independent. Starting at $w_i$ use its fair walk with increments
$-a+b e$ up to the first crossing of $B_{i-1}$. Call its duration
$l_i$, its grade $q_i$ and its final scale
$$
   w_{i-1}=w_i-a l_i+b q_i\in[B_{i-1}-a,B_{i-1}].
$$
The coupling will give $x_i\sim Z(w_i)$ conditional on the tapes
at levels **strictly above** $i$. At transition $i$ the following
statements hold except on an event of probability $O(B_i^{-2})$.

1. The first $t_i$ genuine parities of $x_i$ equal the first
   $t_i$ tape bits.
2. Membership in $C$ agrees between $x_i$ and $x_{i-1}$. When
   both belong, $\Gamma(x_i)=\Gamma(x_{i-1})+a l_i-bq_i$.
3. The log positions $\log x_j-w_j$ for $j=i,i-1$ differ by at
   most $r_{i-1}$.

In particular the angular displacement on such a transition is
at most $r_{i-1}$. The exact relation in item 2 and the small
angular displacement play different roles. We make no assertion
that the sampled integers are on one actual trajectory.

## 3. Proof of the coupling

Here is the additional analytic input, stated with only the power
required. For $l$ large, on $2^{4l}$ consecutive positive integers,
a restriction to any one class modulo $3^g$, $0\le g\le c_0 l$,
changes the joint law of grade and endpoint at date $l$ by
$O(l^{-4})$ in sum norm, for some absolute $c_0>0$.
This is [local progression laws (1)][lp]. To isolate the source,
[Theorem 6, (65)–(66)][mix] says the joint law of the first $n$
reverse gaps' total and offset modulo $3^{n+g}$ differs from
its uniform extension above the first $n$ trits by
$O(n^{-4})$ in sum norm for $0\le g\le\delta n$.
In [Transfer §6](TRANSFER.md) take $n=\lfloor l/8\rfloor$ and
replace the single extra trit by $g$. In the signed mass formula
the prefactor becomes $2\cdot3^g2^s/D$ and the number of
occurrences per residue is $O(1+D/(3^g2^s))$. Their product
is bounded for $g\le c_0l$ with $c_0$ small. The class-count
and truncation errors remain exponentially small. Thus this
application needs only the pure trit-power extension.

For one transition fix $w=w_i$. Partition $[0,1)$ into
$K_i=\lceil r_{i-1}^{-1}\rceil$ equal cells. Conditioning on
the cell of the log position, a log-uniform sample gives integer
weights within $O(1/K_i)$ of uniform in sum norm. The cell
index itself is uniform up to $O(K_i e^{-w})$ in sum norm.
The same statements hold at every scale $w'\ge B_{i-1}-a$.
Every cell has physical log length, meaning the log of its
ordinary interval length, at least
$(1-c)B_{i-1}-O(1)$ at those scales.

Record the first $t_i$ parities, and the mark consisting of
membership and, if applicable, the exact $\Gamma$ value at the
initial integer. On each initial cell, the parity word is uniform
up to exponentially small error by the binary parity bijection.
Fix its bits and their grade $g$. Their actual output is uniform
up to the same kind of error in one class modulo $3^g$ on
the interval scaled by $3^g2^{-t_i}$ and shifted by at most
$(3/2)^{t_i}$. This uses the affine formula and the fact that
the input cylinder has step $2^{t_i}$. All visited states
exceed $R$ and the prefix cannot cross $B_{i-1}$.

Use $l=\lfloor B_i/1000\rfloor$ additional steps for the
comparison of this class with the whole interval, on consecutive
blocks of $2^{4l}$ integers and a remainder. Indeed the scaled
cell has log length at least $B_i-cB_{i-1}-a t_i-O(1)>0.4 B_i$
for large $i$ and small $\eta$. Choose $\eta$ so small that
$t_i\le c_0 l$ and $3^{t_i}\ll2^{2l}$. The cost is
$O(B_i^{-4})$ by the displayed input and ordinary block counts.
The shift can then be deleted at exponentially small cost.
The mark is determined by the grade and state at the comparison
date because every intervening state is above $R$, by the
height lower bound. Thus the class erasure transmits the mark
*jointly* with the fixed prefix.

Continue replacing a single step at a time by a fair one until
first crossing $B_{i-1}$ in the log scale of the band, keeping
the same cell index. The scaled cell's physical log length $u$
is at least $(1-c)B_{i-1}-O(1)$. Use the one-step class removal
in Center §2 with $\lfloor u/1000\rfloor$ further steps. This
still determines the exact mark by (1) and the same height lower
bound. Each error is $O(u^{-4})$, and the expected total number
of steps is $O(B_i)$ by negative drift and the bounded overshoot.
For instance truncate the crossing time and sum the expected
increments up to the truncation. Thus the accumulated error
is $O(B_i^{-3})$. The comparison here is of the mark at the
initial point. It needs no reconstruction of a genuine stopping
date from the replaced process.

It follows that the joint law of cell, prefix and mark differs
by $O(B_i^{-2})$ in sum norm from this experiment. Take the
fair tape until crossing, draw $x_{i-1}\sim Z(w_{i-1})$,
use its log-position cell, and reconstruct the upper mark by
item 2 of §2. The cell probabilities differ negligibly from
uniform at both ends. The estimate follows by averaging the
conditional comparison. Couple the two triples maximally and
sample the rest of each side conditional on its triple. This
gives the claimed transition. In particular, with $w_i$ fixed
and $x_i$ having its required marginal, the **new tape** has
independent fair bits and $x_{i-1}$ given that tape has the
required fresh law. Iterating the conditional kernel downwards
proves the assertion about the joint tapes. This argument does
not require a fresh law conditional on the larger integers too.

## 4. An upper estimate outside small discarded mass

Restrict the coupled sample to all successful transitions and
to
$$
 \left|l_i-(B_i-B_{i-1})/\nu\right|
                 \le C_3\sqrt{B_i\log i}\quad(J<i\le K).         \tag{3}
$$
For $C_3$ sufficiently large this discards probability
$O(\sum_{i>J}(B_i^{-2}+i^{-3}))=o_{J\to\infty}(1)$, uniformly
in $K$. The additional bound follows from Hoeffding at the upper
time cutoff for late passage and the maximal bounded-increment
inequality through the lower cutoff for early passage. The
starting scale differs from $B_i$ by at most $a$.

On retained samples in $C$, the possible values of $\Gamma(x_i)$
belong to a deterministic set of at most
$$
                         C_J\sqrt{B_i\log i}                       \tag{4}
$$
points. Indeed $x_J$ has a fixed finite range. The total time
$t=\sum_{J<j\le i} l_j$ is within $O(\sqrt{B_i\log i})$ of
$(B_i-B_J)/\nu$ by (3) and the geometric sum. At each such time
the total grade $q$ has only boundedly many choices, since
$at-bq=w_i-w_J=B_i-B_J+O(1)$. Apply item 2 of §2 repeatedly.
The finite set of points is independent of $K$.

For $r_i\le r<r_{i-1}$, $J<i\le K$, a retained top angle in
$B(\theta,r)$ implies $\theta(x_i)\in B(\theta,3r)$ by
summing the displacements. Given the tapes strictly above $i$,
the **unrestricted** $x_i$ has the fresh law $Z(w_i)$. For
each possible value in (4), its log must be in an interval
of length $6r$ modulo $P$. The probability of this is
$O_P(r+e^{-B_i})=O_P(r)$ by counting with the harmonic weights.
Consequently the retained top subprobability on the ball is
at most
$$
             C'_J r\sqrt{B_i\log i}\ll_J h(r).                    \tag{5}
$$
The last comparison uses $B_i=2^i$, so that
$\log\log\log(1/r)\asymp\log i$ in this range.

For each fixed $J$ take a subsequential weak limit of the
retained top subprobabilities as $K\to\infty$. It is a
measure $\lambda_J\le\mu$, with missing mass $o_{J\to\infty}(1)$.
Inequality (5) passes to open balls by weak convergence.
Thus $\lambda_J\ll\mathcal H^h$ and then
$\mu\ll\mathcal H^h$ by the missing-mass bound. Also, for
$\mu$-almost every point some $d\lambda_J/d\mu$ is positive.
The differentiation theorem for finite Borel measures on the
line, applied in circle charts, gives the finite upper limit
in (2).

## 5. High mass around particular integers

For any large $y\in C$ with $3\nmid y$ and $y>R$,
[Transfer (8)](TRANSFER.md) and the disjoint choice of central
arrival dates in Center §3 give starts of lower band density
at least $c_1/y$ first reaching $y$ with residual
$0<y-3^q2^{-t}x<1/8$. All earlier states exceed $y$. Thus by (1)
$$
       \theta(x)-\theta(y)
         =\log\left(\frac{y}{3^q2^{-t}x}\right)\pmod P
            \quad\text{has distance to zero at most }1/y .
$$
For any finite family of such targets, no one of which visits
another, the starts are disjoint. By weak convergence on closed
sets, any closed arc containing the corresponding closed balls
of radii $1/y$ has $\mu$-mass at least $c_1\sum_y 1/y$.

For this step first suppose $C$ has only finitely many periodic
states, as in all three examples. The reduction for arbitrary $C$
is at the end of §6.

Set
$$
        D_i=\lfloor\kappa\sqrt{t_i\log i}\rfloor
$$
with a sufficiently small fixed $\kappa>0$. Suppose
$x_i\in C$ passes the test $A(x_i)\ge D_i/8$ of [Arm (1)](ARM.md)
at the parameters $t_i,D_i,M_i$. For every agreeing input
$y=3^j x_i+u$ counted in that test, all its states and those of
$x_i$ through date $t_i$ are at least $e^{B_i-a}2^{-t_i}$.
They are consequently above $R$ and all the periodic states of
$C$ for large $i$. Thus $y\in C$ by (1). At that date the
ordinary endpoints agree and the effective grades agree. Hence
$$
      \Gamma(y)=\Gamma(x_i)+bj,\qquad
      \operatorname{dist}(\theta(y),\theta(x_i))
                    \le\log(1+u/(3^j x_i))\le M_i/x_i .
$$
The targets are distinct since $M_i<x_i$ and different levels
are disjoint. They are prime to three. No target visits another,
since this would make the common endpoint periodic. Their
reciprocal sum is at least
$$
     \frac{M_i A(x_i)}{x_i+M_i}\gg D_i r_i .
$$
The preceding incoming estimate gives, for absolute constants
$C_4,c_4>0$ (allowed to depend on fixed parameters),
$$
       \mu(\overline B(\theta(x_i),C_4 r_i))
                     \ge c_4 D_i r_i\gg h(r_i).                    \tag{6}
$$

## 6. Infinitely many successes and the gauge

For all sufficiently large $i$, the test in §5 on the first
$t_i$ bits of the independent tape has probability at least
$c_5\exp(-C_5 D_i^2/t_i)\ge c_5 i^{-1/2}$ by (1) of Arm after
choosing $\kappa$ small. It is a test of the parity prefix alone
by the parity bijection and cancellation of the common slope.
The tape events are independent. On every successful comparison
the genuine test at $x_i$ has this same outcome.

Let $F_i$ be the set of centers at which (6) holds with $C_4+2$
in place of $C_4$ and the same lower bound $c_4D_i r_i$.
This is a closed set by upper semicontinuity of closed-ball
mass. For fixed large $J<m\le K$, any tape success in $J<i\le m$
puts the top angle in $\bigcup_{J<i\le m} F_i$ on the event of
all successful comparisons and top membership in $C$.
Indeed membership then propagates to $x_i$ and the summed angular
displacements are at most $2r_i$. The probability lost is at most
$$
       O\left(\sum_{i>J}B_i^{-2}\right)
         +\prod_{J<i\le m}(1-c_5 i^{-1/2}).
$$
Take $K\to\infty$ using the closed-set bound for weak convergence,
then $m\to\infty$ and $J\to\infty$. Thus $\mu$ is carried by
$E=\limsup_i F_i$, giving the positive lower bound in (2).

Since $h(5r)\ll h(r)$, the five-times covering lemma gives
$\mathcal H^h(A)\ll\mu(A)$ on Borel subsets $A\subseteq E$.
Indeed take the arbitrarily small witnessing balls inside any
open superset of $A$, sum the masses over a disjoint selection,
and cover $A$ by their fivefold enlargements. Then use outer
regularity. This proves the claims about $E$.

Finally for a set $C$ satisfying only (1), intersect with each
component (paths eventually meeting, allowing different times).
This yields a countable disjoint partition with at most one
cycle in each part. There is no loss of mass in this partition.
To see this, use the stopped comparison of Center §3 at a fixed
large threshold $B$, testing membership in any union of the
parts. Membership is unchanged during comparisons at scales
above $B$ for $B$ sufficiently large in terms of $R$. At the
crossing only finitely many integers can be sampled. Hence a
finite list of parts carries all but $O_A(B^{-A})$ of the
limiting mass. Each limiting part measure is dominated by
$\mu$ and the masses therefore add to its full mass. The lower
bound (6) and the threshold construction above use the same
constants for every part, although the starting index can depend
on its cycle. Each part is consequently supported on the same
$E$ defined with the total measure. This completes the proof.

## Evidence and limit of the result

[check_gauge.py](check_gauge.py) verifies finite recurrences and
angle identities using exact arithmetic. The coupling, probability
bounds and Hausdorff assertions are written arguments. In
particular (2) fixes a local size scale. The total mass for the
basin of 1 remains the unknown $d_1$.

[lp]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[mix]: https://rstation.ai/problems/collatz/papers/48
[lag]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/LAG.md
[phase]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/PHASE.md
