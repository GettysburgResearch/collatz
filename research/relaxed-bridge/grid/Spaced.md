# A polynomial-time path finder without a table at runtime

**Explore · PROPOSED.** The executable [spaced.py](spaced.py)
requires Python 3.10+ and [check_route.py](check_route.py).
Its termination and worst-case estimates use the computer-assisted
proofs below. Checking an output word uses only integer arithmetic.

For positive $x,y$ with $3\nmid y$, write $N=\max(2,x,y)$ and
$n$ for its binary length. In polynomial bit complexity we obtain
a word of slots $U^kD$ with $k=0,1,2,3$, no two consecutive
digits at least two, peak $O(N(1+n)^{48})$ and raw length
$$
         O(n^2\exp(-c_1\sqrt{\log\log n}))
$$
for some absolute $c_1>0$ and $n$ large. The peak counts raw
intermediate values, including just before a division. The
algorithm does not optimize length or edit count. In particular,
for a small source it can follow the ordinary orbit all the
way to one before building the rest of the path.

## Run from this directory

~~~sh
python3 -B spaced.py 27 67 > /tmp/word
python3 -B spaced.py 27 67 --check < /tmp/word
python3 -B check_spaced.py
~~~

The first command writes the digits in chronological order to
standard output and statistics to standard error. Each digit $k$
means $k$ applications of $z\mapsto 3z+1$, then one exact
halving. The checker counts the multiplications at even inputs.
The example uses 111 slots, 181 raw operations and eight edits.

[The tests](check_spaced.py) compare 10,236 searches with direct
raw enumeration through eleven slots, reject malformed words,
and replay whole routes. They include the two long resistance
classes of [check_many.py](check_many.py) at depth 1024.
The 1,021-bit source and 1,625-bit target give 17,951 slots,
29,657 raw operations, 2,415 edits and peak bit length 1,638.
These counts describe the particular search order.

## Crossings

At each contraction search by increasing slot count $b$. For
a fixed ceiling $M\ge1$ admit only prefixes whose multiplier at
the slot boundary is at most $M$. Stop at the first multiplier
at most $c=99999/100000$. With $a$ multiplications and $b$
divisions, the forward multiplier is $Q=3^a/2^b$. In the reverse
direction undo the slots and use its reciprocal instead.
A digit $k$ with $r=3^k$ acts by
$$
 z\mapsto\frac{r(2z+1)-1}4\quad\text{forward},\qquad
 z\mapsto\frac{4z+1-r}{2r}\quad\text{backward}.
$$
An integral positive inverse image implies legality by direct
substitution. Require every reverse image to be a unit modulo 3.
This discards no desired path since a nonunit could be doubled
but could never undergo another inverse multiplication. Also
require the first reverse digit to be ordinary. At a fixed depth
retain one history per triple consisting of multiplication
count, current integer and last edit flag. All continuations
depend just on this triple and the depth.

For $z\ge2^{26}$, search forward through
$3\lceil\log_2(z+2)\rceil+493$ slots. This bound follows from
[SeparatedTurns](../strict/SeparatedTurns.md) as at the end of
[Turns](Turns.md). At most three waits cost at most
$\log_2(z+2)$ each, with at most 13 earlier slots, four changes
at cost at most 96 each and a final test costing at most 96.
At the first crossing, $c/2<Q\le c$ since the last digit must
be zero. The additive term is at most $b/2$, by the record
estimate in Turns. The chosen bound gives $100000b\le z$:
it holds using the largest clock bound over the first octave
and continues by doubling. Thus the endpoint is at most
$199999z/200000$. Below $2^{26}$ follow the ordinary shortcut
to 1 by the finite check [End.cpp](End.cpp) in [Routes](Routes.md).

For a reverse unit $z\ge2$, allow $2(4131+50\,\mathrm{bits}(z))$
slots. By [SeparatedReverse](../strict/SeparatedReverse.md) there
is a successful inverse path with at most $4131+50\lceil\log_3 z\rceil$
inverse multiplications and fewer than twice as many doublings.
Truncate at the first crossing, allowing truncation inside a reverse
slot after any inverse multiplication. Such truncation preserves
all guards and unit status. Testing digits in increasing order
includes every such crossing and ensures the selected inverse
multiplier exceeds $c/3$. Indeed a shorter final digit giving
a crossing would already have been accepted from that state.
The additive term is nonpositive, so the endpoint is at most $cz$.

Forward pieces join safely since their last digit is ordinary.
Reverse pieces start with an ordinary digit in reverse order,
so their forward words also end in ordinary digits. Every slot
arriving at one is ordinary, since an edit ends at 2 modulo 9.
Concatenate the forward path to one and the reversed list of
forward words from the inverse contractions.

## Size and simultaneous guarantees

At each contraction double $M$ on failure. Starting at one,
this finds a path with $M=O((1+n)^{48})$ by the multiplier
bounds of [SeparatedBalance](../strict/SeparatedBalance.md).
Those estimates apply at every contraction independently.
In fact the proof there has strict slack in the induction
factor, so the same estimate holds with $48-\epsilon$ for
some fixed $\epsilon>0$, keeping the split fractions fixed.
This follows by continuity of the finitely many limiting
induction factors. Thus for sufficiently large global $n$,
$M=(1+n)^{48}$ by itself admits a turn witness at **every**
contraction with start at most $N$.

For each fixed pair of counts, before the first crossing all
states lie within $O(bM)$ of the slope times the start. Indeed
each slot has bounded translation, and the multiplier from
its output to the current state is at most $M/c$. The final
crossing has the same bound by separating its last slot.
Thus only polynomially many distinct triples arise, even
counting all depths and grades. All integers and words have
polynomial bit length. Each path has $O(n)$ contractions on
either side by geometric decrease. The slot values are at
most $O(M(N+n))$ and the raw peak at most twice the largest
slot boundary value. The bounded endgame is absorbed here.

The first run stops as soon as a ceiling works for a given
contraction, which may cost extra slots. Keep its result if
the slot count is at most
$$
        128 n^2\,2^{-\lfloor\sqrt{\ell}/100\rfloor},
        \qquad \ell=\mathrm{bits}(\mathrm{bits}(n)).
$$
This already suffices for the claimed length since
$\ell\sim(\log\log n)/\log 2$ and each slot costs at most four
operations. Otherwise also run with initial ceiling $(n+1)^{48}$
at every stage, and return the shorter output. The extra run
has the same polynomial complexity and peak estimates. It is a
theoretical safeguard and can be expensive.

Here is why the second run inherits [Grouping](Grouping.md).
For large $n$ its first crossing by slot count is no later than
the crossing obtained from a turn witness. Forward, this is
exactly the clock comparison in [Determinant §1](Determinant.md).
Backward, a first crossing at $b$ doublings uses the **least**
$a$ with $2^b/3^a\le c$, since its last inverse multiplication
is the first crossing. This $a$ is nondecreasing in $b$. Thus the
number of inverse multiplications is no greater than at the first
crossing in the turn witness either. The selected word can be
different. What matters is the congruence of the **start** to the
marker through that date up to a bounded loss. This gives (3)
of Determinant for the actual clocks. The affine translation
at a crossing is $O(b)$ as before, using final multiplier at
most $c$ in the suffix estimates. These are exactly the two
properties required there. Applying Grouping completes the proof.
