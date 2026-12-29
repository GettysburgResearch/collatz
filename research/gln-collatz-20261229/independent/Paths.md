# Other paths tested in the independent pass

These exploratory notes distinguish duplicate routes from new
calculations and gaps. They use the notation of [Ternary](Ternary.md)
and [Collision](Collision.md), with the odd map S and total gap clock
$B_d$. They do not claim an exclusion of escape.

## 1. The excess clock

Let $c_{n,e}(y)$ count words with n odd steps and e extra halvings
at the specified trit row. The following elementary bounds were
rediscovered during this pass. For stronger results see
[PR 244, Sharp excess](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/SHARP_EXCESS.md)
and its links, which include the exact exponential rate.

* Every legal word is realized at a fixed positive odd representative
  y. For a chronological segment containing d odd steps and r even
  steps, the possible starting coordinates at a common endpoint
  lie in an interval of width strictly less than $2^r$. This follows
  from $R_w<2^r$ in Collision §2, also allowing initial even steps.
* Stop the chronological parity word once its current q ones and
  z zeros satisfy $3^q2^z\ge2^e$. At a given prefix, possible
  intermediate coordinates lie in a single class modulo $3^q$ by
  the affine parity formula. The remaining suffix puts them in an
  interval of width $<2^{e-z}\le3^q$. Thus there is at most one
  completion. Assign the letters weights $3^{-\lambda}$ and
  $2^{-\lambda}$ with sum one. The stopped prefixes are prefix-free
  and each has weight at least $(3\cdot 2^e)^{-\lambda}$. This proves
  $c_{n,e}\le 3^\lambda 2^{\lambda e}$, including $e=0$.
* Another compression uses the numbers $q_i$ of ones before the
  i-th zero. Take $q_0=0$ and let i minimize $q_i-3i$.
  Then $q_i\le3i$. Cut after zero i or at the start for $i=0$.
  In the suffix, the shifted inverse formula has the correction
  $\sum_{j=1}^{e-i}2^{j-1}(2/3)^{q_{i+j}-q_i}$, strictly less
  than one by summing a geometric series. In detail an odd step
  multiplies $x+1$ by $3/2$ and an even one sends $x+1$ to
  $((x+1)+1)/2$. Thus the intermediate integer plus one is
  $2^{e-i}(2/3)^{n-q_i}(y+1)$ minus this correction. The counts
  alone fix the intermediate integer, which determines the suffix.
  This version reduces arbitrary depth to depths at most three
  times the retained excess with $O((1+e)^2)$ choices of counts.
  PR 244 uses a different cut with a polynomial list of intermediate
  integers and obtains the sharp bound using its entropy input.

The real geometric series at excess weight $1/2$ is therefore well
inside the common boundedness disk. Both the classification of the
pointwise limit by dyadic addresses and the basic positive-target
cutoff are in [Excess](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/EXCESS.md).
One has to divide out the weight of the moving clock for a positive
escape. The common radius alone gives no gain there.

**Boundary parameter $2/3$.** One possible route to
$\sup_y\sum_e c_{n,e}(y)(2/3)^e=O(n)$ is to use a very narrow
strict record condition $B_i<(1+\delta)i$ at all forward prefixes.
In one such record layer the e-extra contributions are summable
uniformly. Indeed $e<\delta n$, and the first e shortcut bits then
contain at most $\delta e$ zeros by the strict prefix condition
(applied through the odd block containing those bits). The input
interval has width $<2^e$, so the parity permutation leaves at
most $2^{H_2(\delta)e}$ choices for $0<\delta<1/2$, with $H_2$
binary entropy. Choose $H_2(\delta)<\log_2(3/2)$. The record cut
would give the desired $O(n)$ bound if the complementary barrier
densities for gaps $\pi(g)=(1/3)(2/3)^{g-1}$ were uniformly bounded
with that narrow barrier. I did not establish this input. Transplanting
[PR 246, Transfer](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md)
fails even at the central clock $u=3d$. The factor $2^u$ in its
counting estimate times the new word probability at total u is
$(32/27)^d$ there. The character estimate alone does not absorb
this factor.

## 2. A possible sister branch and its obstruction

For positive odd x the sister $A_m(x)=4^m x+(4^m-1)/3$,
$m\ge1$, is odd and has the same next S-image as x. If one could
lift a sister at later and later points of a fixed escaping
trajectory to an alternative source in a bounded set, at the same
odd depth, it would contradict determinism. Each bounded source has
at most one first meeting on that clock. For a proposed lift
$x'=2^d x+c$, reversing an original gap g and a new gap h gives
$$
       d'=d+h-g,\qquad c'=(2^{d'}-1+2^h c)/3.
$$
One must keep the two odd inputs integral and maintain legal trit
conditions. In particular d alone does not prescribe h.

A tempting state on long runs of $g=1$ is
$B_d(x)=2^d(x+1)-1$. It is fixed when $h=g=1$.
For lifts with $d\ge0$ throughout, positive integral offsets and
starting at a sister $A_m$, the only first entry into any $B_D$
with $D\ge1$ is $A_1\to B_1$ by $(g,h)=(2,1)$. Here are details.
The bound $c\ge(2^d-1)/3$ holds initially and at every subsequent
step. Entry into $B_D$ requires $2^h c=2(2^D-1)$, hence $h=1$.
The preceding state has $d=D+g-1$, $c=2^D-1$. The bound forces
$g\le2$, and $g=1$ would already be $B_D$. At $g=2$ a preceding
transition into $(D+1,2^D-1)$ would require
$2^{h_0}c_0=2^D-2$. This is impossible for D one, and for larger
D requires $h_0=1$ and $c_0=2^{D-1}-1$ at exponent $d_0\ge D+1$,
violating the same bound. Thus $(D+1,2^D-1)$ must itself be
the initial sister, where equality in the bound forces $D=1$.
The state $B_1(x)=2x+1$ is a nonunit for $x\equiv1\bmod3$, so
even this candidate fails on some continuations. Negative d with
fractional offsets, or paths with occasional larger shifts, are
not disposed of by this test. Nor is there a proof of a sufficient
supply of alternative lifts.

## 3. Arithmetic and analytic boundaries

* [Dyadic](Dyadic.md) and [Ternary](Ternary.md) give simultaneous
  information at two places for the same rational density table.
  Primitive trit periods involve the factors
  $2^{2\cdot3^{n-1}}-1$ at the real specialization. Neither small
  local value provides a height bound on that scale. The congruences
  alone do not transfer a real upper bound.
* A uniform nonnegative supersolution $V(y)\gg1$ of $P V\le V$
  on ordinary positive odd y with $V(y)\ll y^\beta$,
  $0\le\beta<1$, would be very strong. Iterating along one legal
  branch already gives $V(S^n x)\ge3^n 2^{-B_n(x)} V(x)$.
  Thus on a simple path with bounded cumulative correction it
  implies $S^n x\ll x^{1/(1-\beta)}$ when the correction bound
  is uniform. Potentials concentrated at the negative center $-1$
  must also control all its dyadic images. The branch $g=1$ alone
  multiplies the real density by $3/2$ there.
* The signed central-grid test of
  [PR 237, Trit](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TRIT.md)
  suggests replacing $(-1)^{r+1}/r$ at modulus M odd by the
  bilateral principal sum $(-1)^{r+1}\pi/(M\sin(\pi r/M))$.
  That also reads negative lifts. Pairing opposite signs before
  controlling their separate contributions can erase the desired
  one-sided coefficient. The trit congruences at 2 and 3 do not
  repair this issue.
* A continuous trit extension of any invariant bounded color on
  positive units would force constancy by density of the powers of
  two on trit units and $f(2x)=f(x)$. Even continuity at one point
  with respect to all unit approaches suffices. Replacing $h_n(y)$
  by $f(y)h_n(y)$ on actual positive targets is tautological since
  every legal predecessor has that color. An extension independent
  of the given color does not follow from the transfer equation.
