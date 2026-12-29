# Frequent signed rational approximants

**Explore · PROPOSED, computer-assisted.** This records an independent
route to a preliminary lemma. The stronger [turn theorem](../grid/Turns.md)
now implies a 65-date version directly. Its proof does not use this
checker.

Use forward slots of digits 0 through 3. A class is resistant through
date $B$ if no nonempty word with at most $B$ divisions has slope
at most $c=99999/100000$. Write $m=v_2(x+1)$ and normalize
$q_b=3^{a_b}/2^b\in(c/3,c]$.

**Claim.** If $x>0$ resists through $B$, every 98 consecutive dates
in $[m+16,B]$ contain some $b$ with
$$
           q_b(x+1/2+L)\in243\mathbb Z,
           \qquad 1/4\le L\le5/4.
$$
In particular the negative rational $-1/2-L$ has denominator dividing
$3^{a_b-5}$ and agrees with $x$ modulo $2^b$.

For the short proof using Turns, use the marker $-1$ initially, then
keep the current marker until departure. At each departure by $B-64$
the turn lemma forces another marker within 64 dates, under resistance.
The representative adjustment modulo 243 has no effect on the stated
condition because $a_b\ge5$ in the date range. This proves the
stronger 65-date claim.

## Independent 98-date proof

The ordinary small-word checks in Turns leave only $x\equiv7\pmod8$
and $x\equiv27\pmod{32}$. The code first checks that within the
first 19 dates of any block a normalized slope falls in $[.936,c]$.
Indeed the arcs $[.936,c]\,2^j$ for $0\le j\le18$, taken modulo
powers of three, cover all positive reals. The check sorts their
scales, using common denominator $3^{18}$.

Start at that date and test 80 consecutive dates, so the last is
within the block. Advance a slope $q$ by $q'=rq/2$, $r=1$ or 3.
The choice is fixed on each interval of starting slopes. Start with
$q=q_b$. The interval arithmetic ensures $1/4<q\le c$ at every
date. This may give $q=q_b/3$ instead of $q_b$. Any visit to the
required set at the smaller slope works at $q_b$ by multiplying
by 3.

Write $q(x+1/2)=243n+z$, $0<z\le243$. Its transition obeys
$$
                    2z'=rz+243t,\qquad -2\le t\le1 .
$$
Parameter intervals are closed, but intervals in $z$ are open on
the left and closed on the right. From each date remove the visits
that are guaranteed throughout the slope interval
$[q_0,q_1]$. These include
$(243-5q_0/4,243-q_1/4]$.

Also remove points where [Three](../grid/Three.md) certifies a
word of slope $q$, contradicting resistance. For target $243n+y$
the coordinates are $v=y-z$ and $u=2v/q$. For each unit residue
of $y$ and each $v$ cell, combine consecutive retained $u$ cells
into intervals $[a,b)$. Intersect the $v$ cell with
$[a q_1/2,b q_0/2)$. A resulting $[l,h)$ excludes
$(y-h,y-l]$ modulo 243. Propagate surviving points forward, then
intersect with the backward possibilities. All disjoint intervals
are kept.

## Additional prefixes

To handle survivors, remove a prefix of slope $P$ ending at
$x'=P(x+1)-(W+1)/2$. Starting with $P=W=1$, a digit $k$ replaces
the parameters by $3^kP/2,(3^kW-1)/2$. The remaining slope and
grid coordinates are
$$
          q/P,\qquad
          u'=2Pv/q-P+W,\qquad
          v'=v-q(P-W)/(2P).
$$
Use $1\le P\le25$ and $W\le P$. If $P$ varies we also have
$W\ge0$. The checker chooses a unit target residue and bounds both
coordinates by their endpoint extrema. For $u'$ the extremizing
endpoint of $P$ depends on the sign of $2v-q$. The $v'$ bound
uses the opposite endpoints of $q,P$ from the chosen endpoint of
$v$. Require every cell intersected to be retained at the prefix
residue. When inconclusive, subdivision is allowed. Points are
removed only after successful checks, then the forward propagation
is repeated.

For $x\not\equiv63\pmod{64}$ test both lifts modulo 128 with
prefixes of length one. For $6\le m\le9$, split the odd part of
$x+1$ modulo $2^j$ up to $j=12$, using prefixes of length at most
$m+j-6$. This knows the required six extra bits of the source.

For $m\ge10$, in addition to the first four slots from the known
ten bits, use [Clocks](Clocks.md). Take the least $A$ with
$3^A/2^m\ge q_-$, where $q_-$ is the signed threshold there.
Then $m-A\ge3$ at $m=10$ and the difference cannot decrease. The
signed loop from $-1$ lifts to a prefix with $W=1$,
$2\le P\le6.5$, ending at the even integer $P(x+1)-1$.
Test each even residue and subdivide the $P$ interval as necessary.
One further ordinary division is allowed, accounting for both
lifts of the even residue. All prefix lengths are at most $m+6$,
so the remaining multiplier numerator is at least
$2^{10}q/P>1$ and both remaining clocks are nonnegative.

## Reproduction

Use the checked binary export of Three. The checker needs a C++17
compiler with 128-bit integer support.

    c++ -O3 -std=c++17 corridor.cpp -o /tmp/corridor
    /tmp/corridor /path/to/slots.bin

All four starting intervals passed with 76, 88, 88 and 92 prefix
passes. The scales are $5\cdot2^{38}$ for slopes and remainders and
$2^{19}$ for prefixes. Transition intervals round outward after
clipping to $(0,243]$. Removed intervals round inward. Prefix
products use signed 128-bit integers.
