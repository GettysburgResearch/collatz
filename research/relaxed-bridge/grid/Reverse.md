# From every positive start to every unit in quadratic logarithmic time

**Explore · PROPOSED, computer-assisted.** Use the two choices $T$
and $9T+2$ per slot, as in [Three](Three.md). A unit here is a
positive integer coprime to three. The short paths in this note may
use consecutive edits. The [separated extension](../strict/SeparatedReverse.md)
proves the same length bound with no consecutive edits, and a
different inverse resistance exponent.

## Results

1. For every positive $x$ and unit $y$, there is a path from $x$ to
   $y$ of length $O(1+\log^2 x+\log^2 y)$ in **raw operations**.
   Its peak is bounded by a fixed power of $2+x+y$.
2. Put $c=99999/100000$. For each unit $y>1$ there is an inverse
   word ending at a smaller unit $z\le cy$ using $O(1+\log y)$
   operations. Its inverse multiplier is at most $c$.
3. Among the unit classes modulo $3^{A+1}$, the number resisting
   **all** inverse words of multiplier at most $c$, with at most
   $A$ inverse multiplications and a unit endpoint, is $\Theta(A^4)$.
   Every 3-adic unit resisting forever is a positive dyadic rational
   in $[.05,1.74]$.
4. In any interval of length $H\ge3$, all except $O((1+\log H)^4)$
   unit targets admit the reduction in 2 with at most
   $\lfloor\log_3 H\rfloor-1$ inverse multiplications.

Here an inverse multiplication is $z\mapsto(z-1)/3$, permitted only
on $1\bmod3$. An inverse slot first doubles then takes zero to three
inverse multiplications. A reverse path begins with a doubling and
can stop partway through any slot. Reversing it gives an ordinary
sequence of legal **relaxed** slots from its endpoint to its start.
The words in this note are selected with knowledge of the target.

[Balance](Balance.md) strengthens the peak bound in 1 to
$O(N(1+\log N)^{80})$ for $N=\max(x,y)$, with the same length bound.
[Low](Low.md) gives the corresponding polynomial-time algorithm.

The new work needed here is a uniform bound on the number of
changes of certain dyadic rationals. The finite implications use
[Reverse.cpp](Reverse.cpp) and the prescribed-clock table in Three.
The precise fourth power requires two further arguments in
[Inverse](../strict/Inverse.md) and [InverseUpper](../strict/InverseUpper.md).
The forward part of 1 uses [Turns](Turns.md). None of these
quantitative results is attributed to the Lean endpoint theorem.

## A marker for a ternary prefix

At date $a$ count the inverse multiplications already made.
The inverse multiplier of an actual word with $b$ doublings is
$2^b/3^a$. Define
$$
 q_0=1,\quad b_0=0,\qquad
 q_a=2^{b_a}/3^a\in(c/2,c]\quad(a\ge1).
$$
Then $b_{a+1}-b_a=t\in\{1,2\}$, even on the first transition.
These are reference clocks. The actual doubling count can differ.

Admissibility and final unit status of any inverse word up to
date $A$ are determined by the target modulo $3^{A+1}$.
Each inverse multiplication consumes just one ternary digit.
Starting with a positive target, a legal inverse path stays
nonnegative, and zero can never lead to a unit. Thus we can test
resistance on **any** positive representative $Y$ of the class.
Choose it divisible by 64 by the Chinese remainder theorem, and
as large as desired, say $Y>1000$. This last condition makes all
the auxiliary grid sources positive. A successful inverse word
transfers to the given target. There is no assumption about the
statistics of real positive orbits.

A marker $r$ at date $a$ means
$$
               W=q_a(Y-r)\in64\mathbb Z.
$$
Start with $r=0$ at date zero. Its $W$ is a unit. Subsequently
$.05\le r\le1.74$, and for $r>1.5$ we additionally require
$128\mid W$. If $3\mid W$, the same marker works at the next date
since the new coordinate is $2^tW/3$. Otherwise call this date a
departure. During any interval with the same marker, $Y$ agrees
with it to increasing ternary precision. The denominator of $r$
divides $2^{b_a}$ at its first date.

### Finite step at a departure

At the initial date or any subsequent departure arising this way,
within **40** additional dates at least one of the following holds.

* Some inverse word from $Y$ reaches a unit with multiplier $\le c$.
* At a strictly later date there is a new marker $r'$ with
  $r+.05\le r'\le1.74$, satisfying also the 128 condition if
  $r'>1.5$.

The second alternative first becomes possible after at least four
dates. Consequently every noninitial departure occurs at $a\ge4$
and $b_a\ge6$. Moreover $r>1.5$ implies $a\ge6$. To see the last
claim, all markers at dates four and five are multiples of
$64/2^{b_a}$ since $64\mid Y$, and $b_4=6,b_5=7$. No such
multiple is in $(1.5,1.74]$.

### Proof of the finite step

Throughout one test hold $r$ fixed. At the current date, write $q$
for its reference multiplier and
$$
            W=q(Y-r)-h\in64\mathbb Z
$$
with $h=0$ at entry. For $v=W\bmod3$ choose an integer $N$ of
residue $2^t v\bmod3$. The next coordinates are
$$
    q'=2^tq/3,\qquad
    W'=(2^tW-64N)/3,\qquad h'=(2^th+64N)/3 .
$$
These identities preserve integrality and divisibility by 64.
The first residue $v$ is 1 or 2. At all later steps try all three,
so the check can safely forget information about later digits.
We choose $N$ to keep $h$ small. For $j>0$ steps after departure,
$3^jh$ is a multiple of 64 with exact 3-adic valuation zero, by
induction from the first step. In particular $|h/q|\ge64/3^j$,
which explains the four-date minimum for a change.

Recenter at $r'=r+h/q$ whenever this satisfies the second alternative.
If the larger endpoint of its enclosure can exceed $1.5$, require
the preceding $N=0$, which ensures $128\mid W$ at this arrival.
We do not require *every* possible recentering to increase $r$.

An available item $(e,d,g)$ represents a full inverse path with
predecessor $X=2^eW+d$ and multiplier $2^e q$. The nonnegative
integer $g$ is a guaranteed allowance for further consecutive
inverse multiplications before the next doubling. We only need
$-1\le e\le6$. All successful items have $e\le0$, $a>0$
and $3\nmid X$. For $e=-1$ compute $X\bmod3$ using $1/2=2\bmod3$.

**New items from the grid.** At any positive date, for $0\le e\le6$
take the forward problem $X\to Y$ with $a$ multiplications and
$b_a+e$ divisions. Put $Q=2^e q$. Its coordinates are
$$
    U/2=QY-X-1/2=2^e(h+qr)-d-1/2,\qquad V=U/(2Q).
$$
Try integer offsets $d$ putting these coordinates in the grid.
Require every intersecting box to be retained at source residue
$d\bmod64$ for the specified target group. This supplies the path
by Three. If $d$ is even, $X$ is even. Its first forward digit
must be 0 or 2, so at least one more inverse multiplication fits.

**Extra tests at entrance.** At a noninitial departure $h=0$ also
try $X=2^e W$, $0\le e\le5$. To reach $Y$, first apply a short
forward prefix of $j$ slots, $i$ multiplications, taking 0 to $w$.
We use only prefixes legal at zero with $j\le6$. They are legal
at $X$ and produce $w+P W$, with $P=2^e3^i/2^j$.
Test the remaining grid problem with
$$
        U/2=Pqr-w-1/2,\qquad V=U/(2Pq).
$$
The source residue depends only on $W/64\bmod64$. For each such
lift, one prefix suffices. The prefix can vary with the lift.
The ordinary list is 2, 20, 201, 2010 in chronological order.
For $e=0$ and the upper tier $r>1.5$, the code tries eleven
additional prefixes and need only cover the even lifts. All these
prefixes fit the clocks by the date bounds above. The upper test
covers the closed interval starting at $1.5$ under the extra
assumptions. The actual equality case uses the middle test.
There are no items at date zero.

**Propagating an item.** If $e>0$ and $X$ is a unit, take $k$
doublings and one inverse multiplication. The new predecessor is
$(2^kX-1)/3$. Choose $k$ even for residue 1 and odd for residue
2, allowing $k=0$ only if $g>0$. In the next coordinate,
$$
 f=e+k-t,\qquad
 d'=\frac{64\cdot 2^fN+2^kd-1}{3},\qquad
 g'=\begin{cases}2&k>0,\\g-1&k=0.\end{cases}
$$
Keep all such items through $f=6$. The next ternary branch
determines unit status at the new endpoint. Discarding bigger
items or one that hits a multiple of three is safe since we
are proving existence. Any path may be abandoned in favor of a
new one from the original $Y$.

### Exact checks

The closed coordinate intervals for $q,h$ have scale $D=10^{10}$,
and those for $r$ have scale $K=10^6$. At a clock boundary consider
both choices for $t$ and intersect each new interval with $[c/2,c]$.
Adding or subtracting two before division by three and truncating
toward zero gives outward bounds on signed numerators. For a change
use $h_{\min}\ge.05q_{\max}$ and
$h_{\max}\le(1.74-r_{\max})q_{\min}$ with the stronger $1.5$
test if needed. Enclose $U/2$ by endpoint products, then divide its
lower and upper bounds by opposite bounds of the positive multiplier
for $V$. Use every cell from the lower index through the upper index.

The checker uses signed 64-bit arithmetic for coordinates and
unsigned 64-bit masks. It enforces $|h|\le33$, prefix numerator
$2^e3^i\le1000$, prefix denominator $\le64$ and $|3d'|<10^6$
before narrowing. In particular products in the change test are
at most $33\cdot10^{16}$. The scaled grid bounds are formed only
after clipping $U/2$ to $[1/64,16)$, with scale at most $64D$.
The largest cell-edge product is at most $20\cdot512\cdot1000D$.
A search exceeding its local budget or leaving a branch unresolved
requires both halves of a subdivision to pass, or the program fails.

## From the finite step to the theorems

Take a class resisting through date $A$. Apply the finite step
whenever a departure occurs at or before $A-40$. The marker can
change at most $\lfloor1.74/.05\rfloor=34$ times, since increases
are measured from zero. Every intervening wait has exactly the
form in [InverseUpper §1](../strict/InverseUpper.md), with the
invariant preserved while $3\mid W$. At most 40 dates per change
and at most 40 final dates need be omitted. This verifies that
hypothesis with $K=34$, $D=1400$ in its notation. Therefore its
quartic upper bound applies. The matching lower bound uses
[the four explicit perturbations](../strict/Inverse.md).
The interval assertion follows by taking
$A=\lfloor\log_3 H\rfloor-1$. Each class occurs at most three times.

For an infinite 3-adic survivor, the initial marker is zero.
At every fixed departure there are finitely many subsequent
marker choices by the formulas above. Pass to an unbounded
subsequence of finite horizons taking the same next marker.
If the marker differs from the 3-adic input, the discrepancy
fixes the next departure date, so this procedure repeats. At
most 34 changes are possible. The eventual constant marker is
the input itself and has the stated form.

For a given positive unit $y\ge2$, suppose a marker is retained from
date $l$ through $d\le A$. Then
$$
        3^d\mid 2^{b_l}(y-r),\qquad
        0<2^{b_l}(y-r)\le 3^l y .
$$
Indeed the agreement transfers from $Y$ to $y$, and
$r\le1.74<y$. This bounds each wait by $\log_3 y$ and gives
$A\le1400+34(1+\log_3 y)$ for a resistant start.
Consequently an inverse word with at most
$1435+34\lceil\log_3 y\rceil$ inverse multiplications reaches a
unit $z$ with inverse multiplier $\le c$. The number of doublings
is then at most $a\log_2 3$. All inverse operations are dilations
or subtract a positive constant after scaling, hence $z\le cy$.

Iterate from $y$ until 1, reversing the resulting path. This gives
the claimed quadratic logarithmic length from 1. Prepend the path
to 1 from [Turns](Turns.md). Each individual contraction, on either
side, uses only logarithmically many operations at the current
scale, each increasing magnitude by at most a factor four. This
gives the polynomial peak bound, absorbing the fixed finite
endgame of Turns into its constant.

## Reproduction

First generate and validate the table in [Three](Three.md).
Then use a C++20 compiler.

~~~sh
c++ -O3 -std=c++20 -Wall -Wextra -pedantic Reverse.cpp -o /tmp/reverse
/tmp/reverse /path/to/slots.bin
python3 -B ../strict/inverse_cover.py /path/to/slots.bin
~~~

The last command is needed for the sharp quartic count only.

The initial calculation used 4,691 visits. There were 977 accepted
rectangles on $[.05,.5]$ for all target units together. On $[.5,1.5]$
there were 411 and 276 for target residues 1 and 2 modulo three.
On the top tier there were 43 and 18. These figures are diagnostics,
not acceptance criteria. All six checks must succeed.

An [independent replay](../strict/replay_reverse.cpp) passed all six
tests using exact powers of three for the evolving denominators and
direct inverse operations on representatives. It builds its own
prefix list. Its low tier used 977 rectangles and 4,057,130 visits.
Like the first implementation, it assumes the underlying grid has
already been validated.

~~~sh
c++ -std=c++17 -O3 -Wall -Wextra ../strict/replay_reverse.cpp -o /tmp/replay-reverse
/tmp/replay-reverse /path/to/slots.bin
~~~
