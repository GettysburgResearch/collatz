# One ordinary slot between edits

**Explore · PROPOSED, finite computer-assisted proof.** This strengthens
[Three](../grid/Three.md) and [Guards](Guards.md). The search and
replay below are separate from the Lean development of cap three.

**Theorem.** From any positive integer to any positive integer coprime
to 3 there is a path of slots $B_k=U^kD$, $0\le k\le3$, in which
**no two edited slots are consecutive**. The same holds when both
endpoints are negative and the target is coprime to 3.

Here $U(x)=3x+1$, $D(2x)=x$, and a slot is written chronologically.
Digits 0 and 1 give the ordinary shortcut $T$. Digits 2 and 3 instead
give $E(x)=9T(x)+2$. Each $E$ uses exactly one multiplication at
an even input. Thus the theorem forbids 22, 23, 32 and 33. Such
multiplications are separated by at least four raw operation dates,
since the edited slot finishes with two operations after the violation
and the intervening ordinary slot has at least one operation. The
result still permits arbitrarily many violations in total.

## 1. What the table certifies

Use the parameters of Three:
$$
 p=3^a,\quad q=2^{b+1},\quad C=qy-p(2x+1),\quad
 u=C/p,\quad v=C/q.
$$
The same half-open mesh has 20 subdivisions per octave, $1/32\le u<32$
and $1/16\le v<32$. Each cell carries bits indexed by the residues of
$x$ modulo 64 and $y$ modulo 243, with $3\nmid y$. Add two flags
$L,R$ recording whether an external slot on the left or the right is
edited. A retained bit asserts there is a path with exactly $a$
multiplications and $b$ divisions, with no adjacent edits including
at both external joins.

Only $y\equiv2\pmod9$ can be the output of an edited slot. Hence when
$y\not\equiv2\pmod9$ the two values of $R$ share a bit. This is safe
because an actual path for $C>0$ cannot be empty. The 162 unit residues
and 27 additional right-flag cases yield 189 rows for each $L$.

For $C\le288$ use the base exclusion in Three with the boundary tests
of Guards, now treating **both** 2 and 3 as edited at either end. In
particular an empty subword is legal between external digits only
if at least one is ordinary. The C++ generator tests representability
from the front and the Python replay tests from the back.

## 2. A prefix can consume up to three slots

For $C>288$ the bounds on $u,v$ imply $p\ge27$ and $q\ge16$, hence
$b\ge3$. We prove the assertion by strong induction on $b$. At a
retained state either a suffix test succeeds for every lift of $y$,
or a prefix test succeeds for every lift of $x$. The successful word
may depend on the lift.

Consider a prefix of $m$ slots, $1\le m\le3$, with no adjacent edits
and obeying $L$. Write $r=3^K$ with $K$ its sum of digits, $d=2^m$,
and $h$ its offset:
$$
                 2d z=r(2x+1)+h .
$$
Starting with $(r,d,h)=(1,1,-1)$, appending digit $k$ gives
$(3^k r,2d,3^k h+(3^k-1)d)$. The 56 nonempty candidates all have
$33d+h\le864$. The prefix test requires integrality of $z$, which
forces all intervening divisions to be exact. The eight lifts of
$x\bmod64$ to modulo 512 determine legality and $z\bmod64$.

The proposed child has coordinates
$$
         u'=\frac{ru-h-d}{d},\qquad
         v'=v\left(1-\frac{h+d}{ru}\right).                   \tag{1}
$$
The test requires the full image rectangle to remain in the grid.
There are enough multiplications to execute the prefix. Indeed if
$p<r$ then $p\le r/3$, while $u'<32$ implies $ru<33d+h$. Hence
$C=pu<(33d+h)/3\le288$, a contradiction. Removing the prefix
therefore gives integral parameters
$$
 p'=p/r,\qquad q'=q/d,\qquad C'=(C-(h+d)p')/d,
$$
where $C'=q'y-p'(2z+1)$ and (1) ensures $C'>0$.
The child keeps $R$ and takes its left flag from the last prefix digit.

For a final slot of digit $k$ use the ordinary suffix formulas
of Three with $r=3^k$. Require the digit to obey $R$ and its predecessor
$$
                z=\frac{4y+1-r}{2r}
$$
to be an integral unit. The 27 lifts to modulo $27\cdot243$
determine this condition and $z\bmod243$. It is enough to find
a successful digit separately for each lift. This is more flexible
than requiring one digit to succeed on them all. The child keeps
$L$ and takes its right flag from the removed digit. Here $p\ge r$
already follows from $C>288$.

Both transformations increase weakly in both coordinates on the
positive image domain. For (1) this uses $h+d\ge0$. The lower and
upper corners thus bound the entire image, just as in Three. All
cells in the enclosing rectangle must have the required child bit.
Since either move uses at least one division, the induction applies.
For negative endpoints the sign checks in [Signed](Signed.md) apply
also to the longer prefixes.

## 3. Entering the grid

For each source residue certified at entrance there is a single
$u$ cell that works for every unit target residue and the full
octave $1/16\le v<1/8$, with $L=R=0$. One extra step in the proof
handles the missing source residues.

First enlarge $|x|$ to at least $1024|y|$ by repeating $E$ followed
by $T$. These pairs are legal and give at least the growth factor
$7/4$ checked in Signed. The entrance mask is tested on all 256 lifts
of the initial two-slot source. At least one of
$$
                     x,\qquad T(x),\qquad T(E(x))
$$
lies in the mask. The choice never decreases magnitude by more than
a factor of two and adds no trailing edit. Thus $|x|\ge512|y|$
and the two flags can be clear. Use the density argument of Three
or Signed according to the endpoint signs. The reserved terminal
divisions add only ordinary slots.

## 4. Reproduction

From this directory with C++17 and Python 3.10+:

    c++ -O3 -std=c++17 separated.cpp -o /tmp/separated
    (cd /tmp && ./separated --export)
    python3 -B replay_separated.py /tmp/separated.bin

The optional export has 108,864,000 bytes. The generator deletes
bits until stable and then checks every cell once more. All edge
products fit signed 64-bit arithmetic. For example $r\le3^7$,
$|h|\le131$, both coordinates' scaled edges are at most 20,480,
and the largest products in (1) are below $10^{13}$.

The replay reads the proposed bits, checks the base in reverse,
and verifies closure and entrance without repeating discovery.
It computes the effect of a prefix by applying each slot to the
rational corners in order. Binary lifts are checked by actually
running the multiplications and testing each division. The suffix
test works backwards by undoing individual multiplications. It uses
the grid's [rational single-slot geometry](../grid/replay.py).

Both programs passed. The search stabilized after 155 sweeps and
the independent replay verified 347,675,346 retained states and
entrance mask `0xfbfffffffff7fbf7`.
