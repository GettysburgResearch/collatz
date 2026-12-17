# The logarithms in the size of the correction measure

**PROPOSED written theorem.** We use [Center](CENTER.md),
[Transfer](TRANSFER.md) and the [affine merger estimate](ARM.md).
Only the class modulo three is used for progression removal.
We preserve a sufficiently accurate initial grade and then use
a tilt depending on that grade alone. No quantitative result
on growing trit moduli or Diophantine conjecture is required.
The critical upper bound is still open.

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

Write $B_i=2^i$. Fix $\eta=1/100$, and use a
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

1. $Q_{t_i}(x_i)$ differs from the number of ones in the
   first $t_i$ tape bits by at most $h_i=\lfloor t_i^{1/3}\rfloor$.
2. Membership in $C$ agrees between $x_i$ and $x_{i-1}$. When
   both belong, $\Gamma(x_i)=\Gamma(x_{i-1})+a l_i-bq_i$.
3. The log positions $\log x_j-w_j$ for $j=i,i-1$ differ by at
   most $r_{i-1}$.

In particular the angular displacement on such a transition is
at most $r_{i-1}$. The exact relation in item 2 and the small
angular displacement play different roles. We make no assertion
that the sampled integers are on one actual trajectory.

## 3. Proof of the coupling

For one transition fix $w=w_i$. Partition $[0,1)$ into
$K_i=\lceil r_{i-1}^{-1}\rceil$ equal cells. Conditioning on
the cell of the log position, a log-uniform sample gives integer
weights within $O(1/K_i)$ of uniform in sum norm. The cell
index itself is uniform up to $O(K_i e^{-w})$ in sum norm.
The same statements hold at every scale $w'\ge B_{i-1}-a$.
Every cell has physical log length, meaning the log of its
ordinary interval length, at least
$(1-c)B_{i-1}-O(1)$ at those scales.

The mark consists of membership in $C$ and, if applicable,
the exact $\Gamma$ value at the initial integer. In addition
record the grade at $t_i$. On each cell consider substituting
one fair step, with a fresh uniform integer in the same
log-position cell at the new scale, for a step from the current
uniform integer. This is the comparison of Center §2 with a
shorter interval. If the physical log length is $u$, the
rounding and odd-branch shift errors are $O(e^{-u})$. For $h$
steps of continuation use [Transfer (9)](TRANSFER.md) on blocks
of $2^{4h}$ consecutive integers, with a remainder. The cost is
$O_A(h^{-A}+2^{4h}e^{-u}+2^{-4h})$ for each $A$. This controls
any test determined by the grade and endpoint after those $h$
further steps, together with the current fair bit. It controls
the mark via (1) since all states on the genuine comparison
segment exceed $R$ whenever $h\le u/100$ and $i$ is large. Use
$T^j z\ge 2^{-j}z$ and the location of the cell.

First substitute $t_i-h_i$ fair steps using $h=h_i$. This
preserves the joint law of mark and grade at $t_i$ up to the
sum of the stated errors, because at least $h_i$ further steps
remain until that grade is read. Throughout this stage
$u\ge B_i-a t_i-cB_{i-1}-O(1)>0.4B_i$, and no crossing of
$B_{i-1}$ is possible. The errors sum to $O(B_i^{-3})$ with
$A$ large enough. We now have a fair prefix, a fresh integer
in the cell, and the grade at $t_i$ given by the prefix grade
plus a number between zero and $h_i$ from genuine continuation.

Keeping the prefix fixed, compare the **mark alone** for the
fresh integer with one obtained by continuing fair steps until
first crossing $B_{i-1}$, drawing a new uniform integer in the
same cell and reconstructing by item 2 of §2. Use
$h=\lfloor u/1000\rfloor$ at each step, so the cost per step
is $O(u^{-4})$ even at the smaller scales. Here
$u\ge(1-c)B_{i-1}-O(1)$ and the expected number of steps is
$O(B_i)$ by negative drift and bounded overshoot. For example
truncate the crossing time and sum the expected increments up
to the truncation. This gives $O(B_i^{-3})$ accumulated cost.
This comparison needs no reconstruction of a genuine stopping
date. On the full fair tape the grade at $t_i$ is again the
same prefix grade plus a number from zero through $h_i$.
Whatever the coupling of the continuations, this gives the
tolerance in item 1.

For clarity, the two comparisons can be realized first by a
maximal coupling of the initial mark and grade with the pair
computed after the first substitutions, then, conditional on
that prefix, by a maximal coupling of the fresh mark with its
reconstruction at the crossing. In each case sample the rest of
each side from its conditional law. Keep the cell throughout,
initially taking it uniform. At both ends we can couple back
to the prescribed log-uniform sampling, at the exponentially
small costs given above. At the bottom do this given the tape,
since conditional on the full tape the cell was uniform and
the integer in it fresh. We obtain a joint law with $x_i$
having the required marginal, the new tape having fair independent
bits, and $x_{i-1}$ given that tape having the required fresh
law. Iterating its conditional kernel from $x_i$ downwards gives
the assertion about all tapes. It requires no fresh law conditional
on the larger integers too.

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

Although we kept only approximate grades, the likelihood ratio
in [Arm (1a)](ARM.md) depends on the grade alone. Write
$K_*$ for its tilt constant, $\lambda_i=K_* D_i/t_i$ and
$$
     L_i(q)=(1+\lambda_i)^q(1-\lambda_i)^{t_i-q}.
$$
Take $\kappa$ so small that $K_*^2\kappa^2<1/4$. Then under
fair bits $\mathbb E L_i=1$, $\mathbb E L_i^2\le i^{1/4}$.
Accept the tape at level $i$ with probability
$$
      \min(1,L_i(q)/\sqrt i)
$$
using its grade $q$ at $t_i$ and auxiliary randomness independent
of the whole coupling. The acceptances are independent, each of
probability between $(1-i^{-1/4})/\sqrt i$ and $1/\sqrt i$ by
the second moment.

On successful comparison the acceptance probability is at most
$$
       (1+o(1)) L_i(Q_{t_i}(x_i))/\sqrt i,
$$
since $h_i\lambda_i\to0$. The probability of acceptance,
successful comparison and failure of the **genuine** §5 test
on $x_i$ is $o(i^{-1/2})$. Indeed the unrestricted law $Z(w_i)$
of $x_i$ given the tapes strictly above $i$ makes its first
$t_i$ parities fair up to $O(2^{t_i}e^{-B_i})$ in sum norm
by interval counts and partial summation. Both the grade and
the test are functions of these parities by cancellation of
the common slope in Arm. The maximum likelihood ratio is
$\exp(O(D_i))$, so this sampling error weighted by $L_i$ is
negligible. Under the exact tilted law the failure probability
tends to zero by (1a), since $D_i/\sqrt{t_i}\to\infty$.
This proves the claim without any independence among the
genuine tests.

For fixed large $J<m\le K$, with probability $1-o_{m\to\infty}(1)$
there are at least $\sqrt m$ acceptances in $J<i\le m$, by
the variance bound for independent indicators. The expected
number of accepted failures with successful comparison is
$o(\sqrt m)$, uniformly in $K$. Thus outside probability
$$
         O\left(\sum_{i>J}B_i^{-2}\right)+o_{m\to\infty}(1)
$$
all comparisons are successful and some $J<i\le m$ passes
the genuine test. This uses Markov's inequality and §2.

Let $F_i$ be the set of centers at which (6) holds with $C_4+2$
in place of $C_4$ and the same lower bound $c_4D_i r_i$.
This is a closed set by upper semicontinuity of closed-ball
mass. For a top sample in $C$ outside the preceding exceptions,
the top angle belongs to $\bigcup_{J<i\le m}F_i$ since membership
propagates and the summed displacements from $x_i$ up are at most
$2r_i$. Take $K\to\infty$ using the closed-set bound for weak
convergence, then $m\to\infty$ and $J\to\infty$. Thus $\mu$ is
carried by $E=\limsup_i F_i$, giving the positive lower bound
in (2).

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

[lag]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/LAG.md
[phase]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/PHASE.md
