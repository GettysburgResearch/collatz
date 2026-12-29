# Short paths to all units with no consecutive edits

**Explore · PROPOSED, computer-assisted.** This strengthens the
reachability part of [Separated](Separated.md) by adding a length
bound. It also proves the matching upper bound for [Sixth](Sixth.md).
The finite checks are separate from the Lean developments.

Use forward slots $U^kD$ in chronological order, where
$U(x)=3x+1$, $D(2x)=x$ and $0\le k\le3$. Digits 2 and 3 are
edited. Forbid consecutive edited slots. A unit is an integer
coprime to three. Set $c=99999/100000$.

**Theorem.**

1. From every positive $x$ to every positive unit $y$ there is
   such a path of length $O(1+\log^2 x+\log^2 y)$ in raw operations.
   Its peak is bounded by a fixed power of $2+x+y$.
2. Every unit $y\ge2$ has a reverse path of length $O(1+\log y)$
   to a smaller unit $z\le cy$. Its multiplier is at most $c$ and
   its first reverse slot is ordinary.
3. Among unit classes modulo $3^{A+1}$ the number resisting every
   reverse path of multiplier at most $c$ with at most $A$ inverse
   multiplications and a unit endpoint is $\Theta(A^6)$. An
   infinite 3-adic survivor is a positive dyadic in $[1/4,1.74]$.

By comparison [Reverse](../grid/Reverse.md) proves exponent four
when adjacent edits are allowed. The forward exponent is two in
both settings by [SeparatedTurns](SeparatedTurns.md).

## 1. Inverse clocks and a finite lemma

Use the clocks of Reverse. An inverse slot doubles and then takes
zero to three inverse multiplications $X\mapsto(X-1)/3$. Each such
multiplication consumes one ternary digit. Legality and unit status
through $A$ depend only on the class modulo $3^{A+1}$. Choose a
representative $Y>10^9$ divisible by 64. This ensures positivity
for the auxiliary grid sources. A legal path ending at a unit on
$Y$ transfers to every positive representative. Indeed inverse
operations on nonnegative integers stay nonnegative, and zero
cannot lead to a unit.

At date $a$ the inverse word has used $a$ inverse multiplications.
Its actual multiplier is $2^b/3^a$ for $b$ doublings. Write
$$
 q_0=1,\quad b_0=0,\qquad
 q_a=2^{b_a}/3^a\in(c/2,c]\quad(a\ge1).
$$
These are reference clocks. We have $b_{a+1}-b_a\in\{1,2\}$.

If $Y\equiv2,8\pmod9$, the ordinary reverse slot to $(2Y-1)/3$
already gives a unit at multiplier $2/3$. On all remaining targets
every reverse path beginning with a slot begins with an ordinary
one, since an edited slot in forward order ends at $2\bmod9$.

At a marker $r$ require
$$
         W=q_a(Y-r)\in64\mathbb Z,\qquad
         1024\mid W\quad\text{if }r>1.
$$
While $3\mid W$, keep $r$ and take one more date, replacing $W$
by $2^{b_{a+1}-b_a}W/3$. The last date of this wait, when $W$
is a unit, is a departure. A wait may consist of one date.
The marker is dyadic with denominator dividing $2^{b_a}$ on arrival.

**Finite lemma.** At the prescribed start and every subsequent
departure, within 80 more dates either a successful inverse word
exists or a marker can be installed as follows.

* For $Y\not\equiv7\pmod{27}$ start at date zero with $r=0$.
  The first marker is at date $a\ge6$ and has $r\ge.42$.
* For $Y\equiv7\pmod{27}$ but $4Y\not\equiv1\pmod{729}$, start
  the same way and require $r\ge.32$ instead.
* For $4Y\equiv1\pmod{729}$ install $r=1/4$ at date six directly.
  Indeed $b_6=9$ and $W=128(4Y-1)/729$. At its departure require
  the next marker to have $r\ge.32$.
* From all markers with $r\ge.32$, require an increase by at least
  $.03$. Every new marker lies at a strictly later date, has
  $r\le1.74$ and satisfies both divisibility conditions above.

A successful inverse word here ends at a unit with multiplier
at most $c$. The marker itself need not correspond to a path.

## 2. Checking a departure

[separated_reverse.cpp](separated_reverse.cpp) uses the table of
Separated. The main changes to the turn proof of Reverse are the
guard on the last inverse slot, the stronger divisibility
condition and the choice of the initial marker.

During a test keep the original $r$ fixed and use
$$
                 W=q(Y-r)-h\in64\mathbb Z,
$$
starting with $h=0$. For $n=W/64\bmod3$, $t\in\{1,2\}$ and $p=2^t$,
write
$$
 q'=pq/3,\quad W'=(pW-64N)/3,\quad h'=(ph+64N)/3 .
$$
Choose $N=pn-3j$ to keep $h'$ near zero. Thus $W'/64=j$ on the
representative $W/64=n$. Both $n=1,2$ are tested at departure and
all three residues thereafter. At the initial test we know
$W/64\bmod 3^m$ from the target group modulo $3^m$. If this
residue is $s$, allow only $n=s\bmod3$ and retain
$j+p(s-n)/3\bmod3^{m-1}$ for the next date.

Accept a return when $r'=r+h/q$ satisfies the date and increase
requirements and the upper bound. When $r'$ might exceed one,
require at least four doublings since the last step with $N\ne0$,
counting only steps with $N=0$. These supply the four additional
powers of two in $W$. This may decline some admissible returns.

### Available paths

An item $(e,d,g,f)$ represents an inverse word at multiplier
$Q=2^e q$ with endpoint $X=2^eW+d$. The flag $f=0$ guarantees
that the last reverse slot is ordinary. The allowance $g$ counts
further inverse multiplications permitted without doubling.
We keep $-1\le e\le6$. A unit endpoint with $e\le0$ at a positive
date proves success. Unit status uses $X\equiv2^e n+d\pmod3$.
Thus each such item leaves just one possible unresolved ternary
digit. The code intersects these unresolved sets.

At positive dates try items with $e\ge0$ by the grid. The forward
problem $X\to Y$ has $a$ multiplications and $b_a+e$ divisions.
The coordinates are
$$
      u/2=QY-X-1/2=2^e(h+qr)-d-1/2,\qquad v=(u/2)/Q.
$$
The source residue is $d\bmod64$. A successful test with external
left flag one guarantees the first forward slot is ordinary.
Otherwise mark it as possibly edited. For even $d$ take $g=1$,
since the first digit is then 0 or 2, and one further inverse
multiplication preserves its edited status. For odd $d$ take $g=0$.

At a noninitial departure also try $d=0$ after removing a forward
prefix taking 0 to $w$ with $i\le6$ multiplications and $j\le7$
divisions. Let $P=2^e3^i/2^j$. On $X=2^eW$ the same prefix ends
at $w+PW$. We require $2^j\mid2^e W$ by the guaranteed binary
divisibility, which makes every intervening division legal. The
remaining problem uses
$$
         u/2=Pqr-w-1/2,\qquad v=(u/2)/(Pq).
$$
Its left flag records the last prefix edit. Cover every lift
of $W/64\bmod64$ or, on the strong tier, $W/1024\bmod64$.
The prefix may depend on the lift. Clocks fit since $a\ge6$,
$b_a\ge9$. A successful test gives $(e,0,1,1)$.

Both grid tests may also remove a terminal $UD^h$ for
$1\le h\le8$ when clocks permit. This uses only ordinary slots.
For the current inverse multiplier $R$ and half-coordinate $u/2$
of the remaining problem, the new target, multiplier and
half-coordinate are
$$
           (2^hY-1)/3,\qquad 3R/2^h,\qquad u/2-R/2^h .
$$
Require the new target to be a unit integer and intersect the
masks of all lifts modulo 243. This includes the three choices
differing by 81 for each old target residue. Tests always use
the clear external right flag.

For $e>0$, propagate an item by $k$ doublings followed by one
legal inverse multiplication. The new grade is $e+k-t$. Its offset
is computed on the representative $W/64=n$ by subtracting the
new scaled $64j$ term from $(2^kX-1)/3$. The offset is unchanged
on replacing $n$ by $n+3s$. For $k>0$ the new slot has digit one
and hence flag zero. Its allowance is two, except that $k=1$ and
$f=1$ force allowance zero to avoid a possible adjacent edit.
For $k=0$ require $g>0$, decrease it by one and set the new flag
if $f=1$ or $g=2$ before the step. Indeed only a digit-one slot
ready to become edited is given allowance two. The allowances
for grid items of even parity agree with this rule. For fixed
$e,d,f$ it suffices to keep the largest allowance.

### Interval details and scope

Use closed intervals for $q,h$ at scale $S=200000\cdot2^{12}$,
and for $r$ at scale $T=100\cdot2^{19}$. The center of $h$ is
rounded toward zero after division by three. With incoming scaled
radius $E$, use $\lfloor(pE+4)/3\rfloor$ for the new radius.
This equals $\lceil(pE+2)/3\rceil$, covering the rounding error.
Round $q'$ outward and intersect with $[c/2,c]$, testing both
choices of $t$ wherever needed. For a jump by $\delta$ to at
most $M$, require $h_{\min}\ge\delta q_{\max}$ and
$h_{\max}\le(M-r_{\max})q_{\min}$. Grid bounds use outward
products for $qr$, and opposite endpoints for the positive
quotient defining $v$. Every intersecting cell must pass.

The program subdivides at entrance and can also split a later
branch, keeping only items already justified over the larger
parent box when starting that branch. Both halves must pass.
An exhausted work budget forces a retry by subdivision or an
explicit failure. Only some grades and offsets are tried, which
is sufficient for existence.

The signed 64-bit arithmetic has ample range. For example, in
the prefix test $r_0=2^e3^i\le46656$, $w\le364$ and the prefix
denominator is at most 128. The unscaled magnitude before the
optional tail is bounded by $46656\cdot1.75+128\cdot365$ in
units of $S$. Even after the tail factor 256 and the clipping
factor 64 this fits. The factor 1280 for indexing is applied
only after clipping the first coordinate. The program checks
the bounds on $h$, its radius and propagated offsets.

The initial targets in the second bullet of §1 are exactly
$7,34\bmod81$, $142,223\bmod243$ and $61,304\bmod729$.
For later departures check $r=1/4$ on $61\bmod243$,
$[.32,.42]$ on $7\bmod27$ and $[.42,1.74]$ on each of the
twelve admissible groups modulo 27, including
$7\bmod27$. The last interval is split at one. The equality
case is covered without extra divisibility by the lower tier.

## 3. Length and infinite survivors

A class resisting through $A$ admits a history of at most 50
waits. Indeed the first marker is at least $.25$ and all increases
are at least $.03$ through $1.74$. Apply the finite lemma until
fewer than 80 dates remain at a departure or a wait reaches $A$.
The first wait begins by date 80 and successive gaps and the final
remainder are at most 80. In total at most $51\cdot80=4080$ dates
are outside the waits. Small $A$ with no wait cause no difficulty.

For the actual $y\ge2$, a wait from $l$ through $d$ gives
$$
     3^d\mid 2^{b_l}(y-r),\qquad
     0<2^{b_l}(y-r)\le 3^l y.
$$
Therefore $d-l\le\log_3 y$. Resistance is impossible by
$A=4131+50\lceil\log_3 y\rceil$. A successful word uses at
most $A\log_2 3$ doublings. Its endpoint is at most $cy$
since all inverse offsets are nonpositive. Iteration gives a
quadratic logarithmic path from 1 by reversing the reductions.
The joins are safe since every reduction starts with an ordinary
reverse slot. Prepend the path from [SeparatedTurns](SeparatedTurns.md).
Any slot ending at 1 is ordinary as well. Each separate reduction
has logarithmic length and increases magnitude by at most a fixed
factor per operation, giving the polynomial peak.

For an infinite 3-adic survivor, choose histories through arbitrarily
large finite horizons. At a fixed departure the next marker has
only finitely many choices from the recentering formulas. Pass to
a subsequence agreeing on that marker. If the survivor differs
from the marker, their ternary discrepancy fixes the next departure
date. There are at most 50 waits, so some marker equals the input.

## 4. The sharp sixth power

We give the changes to [InverseUpper](InverseUpper.md). This part
uses the additional exact check
[separated_inverse_cover.py](separated_inverse_cover.py).

At a departure $d$ after at least 21 dates in a wait, choose $j$
so that
$$
 R=2^j q_d,\quad .75\le z=Rr<1.5.
$$
Then $j\ge-1$ and $.43<R<6$. The endpoint $X=2^jW=R(Y-r)$
is a unit and divisible by $2^{20}$. There exists an inverse
word to it at the indicated clocks ending with exactly two
consecutive inverse multiplications. To check this take a
separated forward prefix from zero starting with digit two,
with endpoint $s$ and multiplier $P=3^i/2^n$. Reserve $h$
terminal divisions. In the central word the endpoints are
$s+PX,2^hY$, and
$$
             u=2Pz-(2s+1),\qquad v=2^h u/(2RP).
$$
Use the flag of the last prefix digit at the left and clear the
right flag. The exact rectangle test covers
$z\in[.75,1.5]$, $R\in[.43,6]$ restricted to
$.25\le z/R\le1.74$, for every admissible target residue.
It checks $i\le16$, $n\le14$ and $n+h\le20$, so the clocks
fit. The divisibility of $X$ ensures the prefix is legal and
$s+PX\equiv s\pmod{64}$.

Suppose the next long wait has marker $r'$, starts at $l'>d$
and ends at $d'$. Here the gap $l'-d$ is bounded independently
of $A$ as specified below. Compare $X$ with $w=R(r'-r)$.
The identity
$$
 X-w=2^{b_d+j-b_{l'}}3^{l'-d}W_{l'}
$$
bounds the denominator of $w$ by $2^{2(l'-d)+1}$. The next
wait gives $X\equiv w\pmod{3^{d'-d}}$, so $w$ is a dyadic
unit. Also $0<w<9$.

If $w<1/2$, a separated continuation on $w$ can attain arbitrarily
small multiplier with a unit endpoint. Here one further inverse
multiplication without doubling is available. Choose $k=0,1$
so $2^kw\equiv1\pmod3$ and put $v=(2^kw-1)/3<0$.
If $v$ is a unit take this step. Otherwise use $k+2$ doublings and
one inverse multiplication, reaching $1+4v$. Repeat the map
$u\mapsto(4u-1)/3$ exactly $v_3(v)-1$ times. Each step keeps
$u<1$ and reduces $v_3(u-1)$ by one. Now $(u-1)/3$ is a negative
unit. This final step edits the last reverse slot, which followed
at least one empty slot of digit zero. Separation is preserved.
From a negative dyadic unit double at least once to a negative
integer $-N$. This clears any edit. Reverse the signed path
$-1\to-N$ of Separated, then repeat the ordinary inverse slot
fixing $-1$ at multiplier $2/3$.

For fixed bounded gap there are finitely many possible $w$.
Choose such continuations with multiplier at most $1/7$ whenever
$w<1/2$. A sufficiently long next wait transfers the continuation
to $X$ including the unit condition, contradicting resistance since
$R/7<c$. Thus
$$
            r'\ge r+1/(2R)>\tfrac43r .
$$
There are at most seven long waits, since $(4/3)^7/4>1.74$.

For uniformity set $L_0=1$ and $F_i=4080+50(L_i+1)+2$.
Take $L_{i+1}>\max(22,L_i)$ large enough to transfer every
chosen continuation for gaps through $F_i$, including one spare
ternary digit. Choose through $L_{51}$. Some $[L_i,L_{i+1})$
contains no wait length. Label waits of length at least $L_{i+1}$
long. All remaining waits have length below $L_i$. Thus $F_i$
bounds the start of the first long wait, each gap between long
waits, and the remainder after the last. In the absence of long
waits $A$ is bounded.

For fixed $i$ there are finitely many first long markers. At each
of at most six transitions choose the previous departure date in
at most $A+1$ ways. The previous marker and date determine $R$,
and the finite set of $w$ determines possible next markers.
The final marker agrees with the input to at least $A-F_i$
ternary places, leaving at most $3^{F_i+1}$ possible classes
when $A>F_i$. Summation over $i$ gives $O(A^6)$, with matching
lower bound by Sixth.

## 5. Reproduction

Generate and check the table using the commands in Separated.
Then from this directory run

    c++ -O3 -std=c++17 -Wall -Wextra -pedantic separated_reverse.cpp -o /tmp/separated-reverse
    /tmp/separated-reverse /path/to/separated.bin
    python3 -B separated_inverse_cover.py /path/to/separated.bin
    python3 -B check_sixth.py

The inverse turn check passed with 4,393 outer boxes and 4,934,556
visits, including retries. The prescribed-clock cover used 1,073 accepted rectangles and
maximum prefix length 14.
