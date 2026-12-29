# A quadratic logarithmic bound for paths to 1

**Explore · PROPOSED, computer-assisted.** This strengthens
[Thin](Thin.md). The dependencies are the prescribed-clock part of
[Three](Three.md), the sufficient half of the signed clock theorem
in [Clocks](../strict/Clocks.md), and [Turns.cpp](Turns.cpp). The new
finite check here is separate from the Lean proof of reachability.

Use slots $B_k(x)=(3^k(2x+1)-1)/4$ with $0\le k\le3$ and
$k\equiv x\pmod2$. Thus each slot is either the ordinary shortcut
$T$ or $9T+2$. Its multiplier is $3^k/2$. Put $c=99999/100000$.

## Theorems

1. Every positive integer $x$ has a path to 1 of length
   $O((1+\log x)^2)$, counting **raw operations**.
2. Every positive integer has a word of multiplier $\le c$ within
   $3\lceil\log_2(x+2)\rceil+333$ slots.
3. Among the $2^B$ classes modulo $2^B$, exactly $\Theta(B^2)$ resist
   all words of multiplier $\le c$ through $B$ slots. In particular
   the 2-adic set resisting forever consists only of negative
   rationals with denominator a power of three.
   [Signed](../strict/Signed.md) gives a quadratic lower bound.
4. In every interval of $H\ge2$ positive integers, all except
   $O((1+\log H)^2)$ starts have a path to at most
   $(1-1/200000)x$ in $\le\lfloor\log_2 H\rfloor$ slots.

All claims concern **existence** of a word. When taking an available
word one may use all the digits of the start. There is no claim of
a comparable time bound for the deterministic ordinary trajectory.

## A negative rational near a binary prefix

At each date $b\ge1$ choose the unique integer $a_b$ such that
$$
       q_b=3^{a_b}/2^b\in(c/3,c].
$$
From one date to the next $a$ increases by $t=0$ or $1$. We work
with a positive representative $X$ of a fixed binary class. At date
$b$ a marker $r=-1/2-L$ satisfies
$$
             W=q_b(X-r)\in243\mathbb Z,\qquad .5\le L\le1.25.
$$
If $W$ is even the same marker works at the next date, as
$W'=3^tW/2$. When $W$ is odd we call the date a departure.
In particular $X\equiv r\pmod {2^b}$ in the odd-denominator rationals,
with the next bit differing at departure. The reduced denominator of
$r$ divides $3^{a_b}$.

Write $m=v_2(X+1)$. At the initial departure $b=m$ use $r=-1$.
For resistance through $B$ we may take $X\equiv-1\pmod{243}$ as
well as the prescribed binary class, by the Chinese remainder theorem.
We will only need this when $m<B$. Now $W$ is an odd multiple of
243. Changing a representative by a multiple of $2^B$ preserves the
admissibility of every word through $B$, since before any of its
divisions the difference of current values is even. Hence it also
preserves resistance.

Even inputs and the classes $1\bmod4$, $3\bmod16$ and $11\bmod32$
have ordinary words of multipliers $1/2,3/4,9/16,27/32$ in at most
five slots. This leaves $7\bmod8$ and $27\bmod32$, ten classes
modulo 64 with $m\ge2$.

## Finite turn lemma

At each of the following dates, within **64** further slots, some
word from $X$ has multiplier at most $c$, or there is a new marker
$r'=-1/2-L'$ at a strictly later date, with $L'\le1.25$ and the
indicated lower bound. The word may also succeed on the current date.

| Case | Assumptions | Required if no success |
|---|---|---|
| Initial | $2\le b=m\le13$, $L=.50$ | $L'\ge .53$ |
| Initial | $b=m\ge14$, $L=.50$ | $L'\ge .65$ |
| Departure | $b\ge6$, $.53\le L\le1.25$ | $L'\ge .65$ |
| Departure | $b\ge6$, $.65\le L\le1.25$ | $L'\ge .84$ |
| Departure | $b\ge6$, $.84\le L\le1.25$ | $L'\ge 1.09$ |
| Either parity | $b\ge6$, $1.09\le L\le1.25$ | Success required |

We need only select **one** such later marker. We do not claim
monotonicity for all possible visits. An increase in any of the
first five rows takes at least nine dates. The last row is stronger
than a ban on further changes. A long wait there is impossible.

### Proof using a finite table

Write $q=q_{b+j}$ at offset $j$ from the departure. Keep the
original $r$ fixed during the test. Represent the updated coordinate
as $W=q(X-r)-h\in243\mathbb Z$ with $h=0$ initially. If $v=W\bmod2$
and $N$ is any integer of parity $v$, advancing gives
$$
 q'=3^t q/2,\qquad
 W'=(3^t W-243N)/2,\qquad h'=(3^t h+243N)/2.
$$
At $j=0$ use only $v=1$ except in the last row. Subsequently use
both choices. The checker
chooses $N$ to keep $h$ small. The indicated return condition is
exactly $L'=L-h/q$ in the required range, since the new marker
is $r+h/q$. Following a departure, at $j>0$, $2^j h$ is an odd multiple of 243 by induction
from the first step. Thus $|h/q|\le.75$ at return requires $j\ge9$.

Carry a list of *available* targets $3^eW+d$ at the current date,
for $1\le e\le5$, each with multiplier $3^e q$. All words giving
them start at the original $X$. Entering level zero certifies the
first alternative. We may omit any of the higher targets.

* **New words.** For dates at least six, test the profile in
  [Three](Three.md) for target $y=3^eW+d$ and the prescribed
  counts $(a_{b+j}+e,b+j)$. The target residue is $d\bmod243$.
  Its two coordinates are
  $$
       V=d-3^e(h-qL),\qquad U=2V/(3^e q).
  $$
  Indeed $V=y-3^e q(X+1/2)$. Require a unit target residue,
  positive coordinates in the grid and every intersecting cell
  retained for the pair of residues. Positivity of $y$ follows from
  that of $V$. This supplies a word independently of the earlier
  words. At level zero it gives success immediately.
* **Propagation.** The ordinary digit is $k=(d+v)\bmod2$.
  Its new level and offset are
  $$
      f=e+k-t,\qquad
      d'=\big(3^k(2d+1)-1+2\cdot 3^f\cdot243N\big)/4.
  $$
  This follows by substituting for $W$ in the formula for $B_k$.
  The edited option gives $(f+2,9d'+2)$. Discard levels above five
  and remove duplicates. Only existence matters.
* **Initial supply.** For $2\le m\le13$, enumerate words on $-1$
  of length $m$ with multiplication count $A\le a_m+5$.
  Their parity decisions are valid on $X$ through date $m$.
  A signed endpoint $d$ gives $(A-a_m,d)$ since the difference
  of endpoints is $3^{A-a_m}W$. For $m\ge14$, use only $(e,-1)$
  with $e=1$ on $q_m\ge.70$ and $e=2$ on $q_m\le.70$.
  Indeed $3^e q_m\ge\min(2.1,3c)>q_-$ and $a_m+2\le m-3$,
  the last inequality holding at 14 and persisting. The unrestricted
  sufficient direction of [Clocks](../strict/Clocks.md) supplies
  the signed word. Its large-clock necessity estimate is unused.
  Later departures need no initial list.

The checker proves the two alternatives by finite branching using
these rules. For precision, $q,h$ are enclosed by intervals in units
of $10^{-10}$, and $L$ in units of $10^{-6}$. All intervals are
closed. At a clock change, intersect the outward enclosure for
$3^t q/2$ with $[c/3,c]$ for **both** $t$. Signed division by two
rounds toward zero in C++, so subtracting one before dividing a
lower numerator and adding one to an upper numerator enclose the
result. For the first five rows take gain at least the required new lower
bound minus the **lower** edge of the $L$ interval, and at least
$10^{-6}$. The return test uses $-h_{\max}\ge\text{gain}\cdot q_{\max}$
and $-h_{\min}\le(1.25-L_{\max})q_{\min}$. The grid test bounds
$h-qL$ using opposite endpoints. For positive $V$, the extrema of
$2V/(3^e q)$ are enclosed using opposite endpoints once again.
All cells from the lower through the upper index are required.

A failed or over-budget search is never accepted. In the continuous
later-date tests it causes subdivision of the starting rectangle.
The checker must pass on both children. All integer products fit
signed 64-bit arithmetic. In particular $|h|\le122$, the largest
scaled return product is at most $122\cdot10^{16}$, $3^e\le243$,
and the grid scales are only applied to $0<V<32$. The signed
enumeration uses $A\le13$ and $m\le13$, and subsequent offset
updates check bounds before narrowing.

## Counting and length

Use the strongest applicable row. A long stationary interval can
end at a departure, followed by a change in at most 64 dates. The
lower bounds in the two cases are
$$
\begin{array}{rcl}
 m\ge14 &:& .50\to.65\to.84\to1.09,\\
 m\le13 &:& .50\to.53\to.65\to.84\to1.09.
\end{array}
$$
After reaching $1.09$ no departure is needed for success. If later
dates skip a level the bounds only improve.

Suppose a class resists through $B\ge128$. If $m\ge B$ there is
only the all-ones class. Otherwise keep each marker as long as
$W$ is even. For a departure at or before $B-128$ apply the lemma.
The last transition into $[1.09,1.25]$ would contradict resistance
since it gives success within another 64 slots. Consequently only
the first two changes are possible in the first row, or the first
three in the second row, where the first departure date has only
twelve possible values. Altogether there are **at most two free
departure dates**. At each change there are only constantly many
possible values of $r'-r=h/q$ for a given date, since the elapsed
time is bounded, the clock is prescribed, and $N$ ranges over a
fixed finite set.

After the last such change, or from the start if there is none,
the marker agrees with $X$ modulo at least $2^{B-128}$. This holds
also if the change lands after $B-128$. Each history therefore
allows at most $2^{128}$ classes, proving the quadratic upper bound.
The lower bound from [Signed](../strict/Signed.md) applies even
to the larger move set with no cap.

For a 2-adic start that resists forever, apply the proof to each
finite horizon. The initial $m$ is fixed unless the start equals
$-1$. If a fixed marker is congruent to the start at all higher
precisions, they are equal. Otherwise their discrepancy has a
fixed valuation and the next departure date is fixed. Pass to
an unbounded subsequence of horizons choosing the same next
marker, possible since there are finitely many choices. After
boundedly many such changes equality is forced. The resulting
marker has denominator dividing a power of three. This proves the
one-way classification without using an infinite positive lift.

Now consider a positive integer $x$ in the specified class. A
marker first attained at date $b$ and valid through date $d\le B$
satisfies
$$
  2^d\mid 3^{a_b}(x-r),\qquad
  0<3^{a_b}(x-r)<2^b(x+2).
$$
The divisibility holds for $X$ and transfers to $x$. Thus
$d-b<\log_2(x+2)$. For the initial $-1$, measure from date zero
with numerator one. In particular if $m\ge B$ then $2^B\le x+1$.
At most three stationary intervals need this bound. For $m\le13$
charge at most 13 separately for the initial interval. At most four
changes cost at most $4\cdot64$, and at most 64 more dates are
needed either for terminal success or at the final departure.
Indeed every fixed marker differs from the positive start, so its
departure must occur unless the available horizon ends first.
Thus $B<3\lceil\log_2(x+2)\rceil+333$ for any resistant $x$.
This proves the second claim.

Stop a successful word at its first multiplier $Q\le c$. Its
additive term is at most $b/2$ after $b$ slots by the record-low
argument in [Thin](Thin.md). Therefore for all sufficiently large
$x$ the endpoint is at most $(1-1/200000)x$. Iteration until a
fixed finite range costs $O((1+\log x)^2)$ slots. Every member of
that range reaches 1 by [Three](Three.md), so its maximum distance
is an absolute constant. Each slot costs at most four raw operations.
Likewise in an interval of length $H$, take $B=\lfloor\log_2 H\rfloor$.
Each class occurs at most twice, and $x<100000B$ costs only $O(B)$
additional exceptions. This proves the remaining claims.

## Reproduce

Use the validated binary export from [Three](Three.md) throughout.

~~~sh
c++ -std=c++17 -O3 -Wall -Wextra -pedantic Turns.cpp -o /tmp/turns
/tmp/turns /path/to/slots.bin
~~~

The run passed 8,201 initial nodes and 882 accepted later rectangles,
using 330,905 later visits including subdivision attempts. Node totals
are diagnostics. Acceptance requires exhaustive branching on every
accepted rectangle. This does not check the input file itself. Use
the independent grid replay and the signed clock check first.

A second implementation, [replay_turns.py](../strict/replay_turns.py),
passed all ten residues. It retains exact binary denominators and
reconstructs raw slot extensions on representatives. Its run is
independent of the C++ turn calculation but uses the same verified
grid input.

~~~sh
python3 -B ../strict/replay_turns.py /path/to/slots.bin
~~~
