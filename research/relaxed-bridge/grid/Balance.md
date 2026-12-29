# Near-linear peak and short paths at once

**Explore · PROPOSED, computer-assisted.** This improves the polynomial
height bound of [Reverse](Reverse.md). The new finite input is
[Balance.cpp](Balance.cpp) on the validated table of [Three](Three.md).
No assumption on the distribution of ordinary orbits is used.

**Theorem.** For any positive $x,y$ with $3\nmid y$, put
$N=\max(2,x,y)$. There is a path from $x$ to $y$ using only
$T$ and $9T+2$ with
$$
   \text{raw operations}=O(\log^2 N),\qquad
   \text{raw peak}=O(N\log^{80} N).
$$
In particular every fixed exponent $1+\epsilon$ suffices for a
power bound on the peak. A factor of order at least $\log N$
beyond $N$ is necessary in general by [Overshoot](Overshoot.md).
The power 80 is a bound from the certificate. The implicit
constant from the rotation argument can be very large.

The problem with the earlier construction is that the two ends
of a word may both grow exponentially towards its middle.
The new argument cuts the word near its middle *before* constructing
either half. The cuts preserve both prescribed clocks exactly.

## 1. A stronger form of the grid lemma

Use $Q=3^a/2^b$, $u=2y/Q-(2x+1)$ and $v=Qu/2$ as in Three.
Use signed integral endpoints too, with residues taken in the
usual nonnegative ranges. For any instance in a retained state
there is a path with these clocks for which
$$
        u\max_{0\le j\le b} Q_j \ll (1+b)^{80},             \tag{1}
$$
where $Q_j$ is the multiplier of the first $j$ slots. The statement
is about prefix multipliers, so it applies also to any lift on
which the same digits can be used.

All bounded $b$ are automatic by the grid lemma, including
[its sign extension](../strict/Signed.md), since $u<32$ and
$Q_j\le(27/2)^b$. In the rest of the argument take $b$
sufficiently large. Since $Q=2v/u$ is bounded above and away
from zero, $a=b\log_3 2+O(1)$.

## 2. Splitting at a marked state

The first test below marks a subset of retained states with
$u<5/2$ and $v<3/2$. On each one choose base counts $A,B$ with
$$
        B=b/2+O(1),\qquad P=3^A/2^B,\qquad
        3.5\le D=Pu/2\le3.5001 .
$$
Indeed $\log_2 P$ must lie in an interval of fixed positive
width with bounded location. A fixed finite segment of the
irrational rotation by $\log_2 3$ is a net finer than that
width, as is every translate. Start this segment with $A$ near
$b\log_3 2/2$, then choose $B$ by an integer shift.

Write $P(x+1/2)=F+\theta$ with $F$ integral and $0\le\theta<1$.
Allow $E=2^r$ with $0\le r\le10$, $F=EC+s$ with $0\le s<E$,
and $k=2^i3^j$ from the finite search below. Our first and
second words have multipliers
$$
        Q_1=kP/E,\qquad Q_2=Q/Q_1 .
$$
The first clocks are $(A+j,B+r-i)$ and the second are the
complements in $(a,b)$. For large $b$ all counts are positive,
with both division counts $b/2+O(1)$. For a proposed integral
middle point $z=kC+w$, set
$$
 H=kD/E,\qquad V=w-k(s+\theta)/E .
$$
Direct substitution for $x\to z$ and $z\to y$ gives
$$
       u_1=uV/H,\quad v_1=V,\quad
       u_2=2(H-V)-1,\quad v_2=v\frac{2(H-V)-1}{2H}.       \tag{2}
$$
The test requires both states retained. In particular $z$ is
a unit, and with positive $x$ it is positive since $V>0$.
With negative $y$ it is negative since $u_2>0$.

For every marked state, the finite test proves existence of such
a split for **every** $D,F,\theta$ as above. The lower grid edges
$u_1\ge1/32$, $v_2\ge1/16$ give
$$
         u/u_1\le80,\qquad uQ_1/u_2=v/v_2\le24 .
$$
Thus the left side of (1) is at most 80 times the larger of
the corresponding two quantities for the children.

## 3. Reaching a marked state with controlled loss

Let $S$ denote the left side of (1) on a proposed word.
When removing a front slot of digit $k$ put
$\rho=1-1/(3^ku)$. When removing a last slot put
$\rho=1-(3^k-1)/(4v)$. By the formulas of Three, if
$S'$ is the residual quantity then
$$
     S=\max(u,S'/\rho)\quad\text{or}\quad
     S=\max(2v,S'/\rho)
$$
respectively. Require a retained child and charge the smallest
integer $e\ge0$ with $\rho\ge2^{-e}$ on the entire parent
box. The only free move is removal of a last digit 0, doubling $v$
exactly. There are at most eight consecutive free moves within
the grid.

The second test proves **every retained state** can reach a marked
state at cost at most 73. The path may depend on actual endpoint
lifts. There are at most $73+8\cdot74$ removals. Both available
clocks therefore suffice for all the steps and the subsequent
split when $b$ is large.

Together, the tests give two children of lengths at most
$b/2+K$ for a fixed $K$, and
$$
        S\le 80\cdot2^{73}\max(64,S_1,S_2).
$$
Since $80\cdot2^{73}<2^{80}$, induction with the bound
$C(1+b)^{80}$ closes for all sufficiently large $b$. Enlarge
$C$ for the bounded base range. This proves (1).

## 4. What is checked

First generate and validate the little-endian binary table as in
Three. Then run from this directory on a C++17 compiler supporting
the GCC count and trailing-zero builtins.

~~~sh
c++ -O3 -std=c++17 Balance.cpp -o /tmp/balance
/tmp/balance /path/to/slots.bin
~~~

The test uses the same grid coordinates, lift lists and rectangle
intersection routine as the original search. Its working storage
is below one GB. It assumes the input table has already been
verified. This extra finite calculation is outside the Lean
soundness theorem for that table.

### Marking test

Group five consecutive cells of each axis at a time over
$85\le i<125$, $45\le j<90$, using zero-based indices.
The upper edges are $5/2,3/2$. Use all 72 closed intervals
$[t/72,(t+1)/72]$ for $\theta$. At a given depth $r$ and
remainder $s$ try the finite list in the program of factors
$k$ with $3.5k<34E$, and integer offsets $w$.
Only a successful candidate counts, so no assertion of optimality
or completeness of this list is needed.

* The common scale for $H,V$ is $R=10000\cdot72E$.
  Enclose $H$ by $[H_-,H_+]$, $V$ by $[V_-,V_+]$ from the
  closed input intervals. In (2), the smallest $u_1$ uses the
  lower $u,V$ and upper $H$. Both $u_2$ and $v_2$ are increasing
  in $H$ and decreasing in $V$ in the region tested. Enclose each
  rectangle by all intersected cells, including cells containing
  upper endpoints. Require the first grid hit on the original
  source residue and every lift of $z\bmod81$ to modulus 243.
  Require the second on $z\bmod64$ and every lift of $y\bmod27$
  to modulus 243. In particular a multiple of three cannot be
  used at the cut.
* At each depth keep unresolved possibilities for $C\bmod64$
  as a mask for each $x\bmod64,y\bmod27,C\bmod Z$. Start with
  $Z=81$. The candidate list uses $81\mid kZ$, so the two
  residues of $kC+w$ above are determined. Clear a bit only
  when both child tests work for that candidate.
* Descend the two branches $C=2C'+e$ for $e=0,1$. This updates
  $s$ to $s+eE$. For the new ternary modulus $W=Z$ or $Z/3$,
  at $C'\equiv l\pmod W$ take the union of unresolved masks at
  $C\equiv2l+e\pmod W$. The new binary mask has bit $c$ equal
  to old bit $(2c+e)\bmod64$. The routine doing this is tested
  on all singleton bits and uses only shifts and masks.
  The union can add possibilities, which is safe. When shrinking
  the modulus the next minimum factor triples, unless the modulus
  was already one. The code checks the divisibility invariant.
* A surviving bit after ten levels removes the seed for that
  source and target group. Empty work can be skipped. The marked
  entries are the surviving seed proposals intersected with the
  retained table.
* Scaled quantities use signed 64-bit integers. Here $k\le10000$,
  $E\le1024$, $R\le737280000$, and $w\le10036$.
  Even $wR$ is below $8\cdot10^{12}$. After the positive
  tests, $0<V_-\le V_+<H_-<34$ and $H_+<35$, in unscaled
  coordinates, so subsequent products with cell edges below
  21,000 are below $2\cdot10^{15}$.

### Cost test

Start from the marks. At each integer budget $t$ intersect the
child masks at budget $t-e$ over the image rectangle from Three.
For each target, either some last digit works for all its lifts,
or both lifts of the source have a working first digit, possibly
different. This is the same sufficient condition as in Three with
the additional budget test. An image within the grid has cost at
most five, checked explicitly, so six past tables suffice.
The free move uses a larger $v$ index and is processed in
descending order at the current budget. Every reached entry is
retained. Acceptance requires full equality to the input table.

The exact run gave **11,593,116** marked states and full equality
on **255,339,717** states at cost **73**.

## 5. From grid multipliers to actual height

The contractions of [Turns](Turns.md) and [Reverse](Reverse.md)
use a bounded number of extra operations before or after a grid
word, including the short outer pieces of any signed loop.
For the initial $-1$ loop its slope belongs to $[2.1,9]$ or
to the slightly wider band down to $q_-$ of [Clocks](../strict/Clocks.md).
Only bounded ordinary padding is required because each padding
step multiplies the slope by $3/2$. The initial small trees
need no grid. All grid words used at a contraction of size $n$
have $O(1+\log n)$ slots.

Use (1) for each such word, retaining the same endpoints and clocks.
Every prefix multiplier is $O((1+\log n)^{80})$. The same bound
holds for inverse prefixes, since an inverse prefix multiplier is
a forward prefix multiplier divided by the full multiplier and
$Q=2v/u>1/256$ on the grid. The given words may be transferred
from a representative or a signed endpoint by congruence. This
preserves every multiplier.

For positive inputs the forward prefix translation is nonnegative.
For a full grid word its normalized translation
$y/Q-x=(1+u)/2$ is bounded by $33/2$, including on a signed
representative. The normalized translation of a prefix is no
larger, since each added multiplication contributes a positive term.
In reverse every translation is nonpositive. Thus the actual peak
of each contraction in either direction is
$O(n(1+\log n)^{80})$, allowing the bounded extra steps and
the factor two for values before divisions. Truncation at an earlier
successful record does not increase the peak. The inputs to successive
contractions decrease on each side, so their peaks take a maximum
rather than a sum. The fixed endgame is absorbed into the constant.
The raw length bound is unchanged.

## Independent midpoint check

From this directory the second implementation can be run as

    c++ -O3 -std=c++17 ../strict/replay_balance.cpp -o /tmp/check-balance
    /tmp/check-balance /path/to/slots.bin

It uses [separate residue masks](../strict/midpoint.hpp) and
direct modular pullbacks. It reproduced 11,593,116 marked bits
and covered the retained table at cost 73. Both checks use
the same input table and written reduction.
