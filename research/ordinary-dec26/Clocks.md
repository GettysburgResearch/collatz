# Undecidability at two observation speeds with a supplied integer gap

**Explore · PROPOSED.** Use the ordinary positive shortcut $T(2x)=x$,
$T(2x+1)=3x+2$. Put $e_i(x)=T^i(x)\bmod 2$.

**Claim.** There exists a **fixed regular language** $\mathcal R$
over the eight letters $\{0,1\}^3$ for which the following set of
positive integers is computably enumerable complete under computable
many-one reductions:
$$
 \left\{D:\ \exists y\ge1,\ n\ge1,\quad
  \big( e_i(y+D),e_{2i}(y),e_{2i+1}(y)\big)_{0\le i<n}
                         \in\mathcal R\right\}.                    \tag{1}
$$
The finite automaton and speed ratio two are fixed. Only the ordinary
integer D is the input. It remains undecidable if we require in
addition that **the two starts reach 1 at the same date**.
On the hard inputs an accepting pair can even be required to
merge before the simulation begins.

The existential quantification over launches and the two speeds
are important. The theorem is compatible with every positive orbit
reaching one. The computation is carried by comparisons between
different dates on the common tail. The arithmetic work is to
supply the input by an exact integer gap and force a prescribed
prefix without supplying either start.

## 1. Reading and emitting blocks

Work with chronological blocks of seven bits. Write v for the
departure word from $y+D$ and w for the word from y. Use a
fixed deterministic finite-state transducer. It emits one initial
block P before reading, and emits **two** blocks per input block of v.
Check that w agrees with these emissions to the available length.
Acceptance also requires that the transducer reach its accepting
state at the end of the input, which must consist of whole blocks.

This is regular on the triples of (1). In each group of seven
triples read one v block and two w blocks. Check the first w block
against the pending block, initially P. Check the second against the
first new emission and keep the other emission pending. The final
pending block is ignored. These operations use only a fixed buffer.

For fixed D, any two passing pairs agree on all v blocks through the
shorter checked length. Indeed their first w blocks agree. Agreement
on k departure bits starting at date zero is equivalent to agreement
of launches modulo $2^k$, by the two inverse parity branches. It
transfers from w to v by adding D. Given the first j blocks of v
the check fixes the first $1+2j$ blocks of w up to the available end.
Induction proves the assertion. This also forces any initial
segment through which we have a consistent witness, even if no
accepting continuation is yet known.

## 2. Forcing unary input by an integer difference

Let $P=0000001$, $M=1000000$. Until it reads M the device emits
$P,P$ on each input block. On reading M for the first time it
emits $P,\#$ and enters simulation mode. The delimiter is a
third seven-bit block.

For **each** integer $m\ge1$ construct a positive integer $D_m$
with $O(m)$ bits and a word V of length $7m$ such that

* V has m ones and ends in M. No earlier block equals M.
* For every positive y beginning with $P^m$, the start $y+D_m$
  begins with V, and $T^{7m}(y+D_m)=T^{7m}y$ exactly.

For this construction use rationals with odd denominator.
An inverse branch for an odd departure followed by $a-1$ even
departures is $F_a(z)=(2^a z-1)/3$.
The fixed point of P is $b=64/125$, since its forward formula
is $(3b+64)/128$. Begin at b and take
$z=F_7(b)=2689/125$. Retain exponent 7 for the **last**
odd departure. This z has numerator prime to three. For each
preceding odd departure choose $a\in\{3,4,5,6\}$ such that
$F_a(z)$ still has denominator dividing 125 and numerator prime
to three, then replace z by this value. There are two exponents
of the parity required for $2^a z=1\pmod3$. Their powers differ
by a factor four, so at most one gives $2^a z=1\pmod9$. Choose
the smaller valid exponent. The variable z stays above one
and increases.

Let l be $7m$ minus the sum of all m exponents. Prepend l even
departures. This gives the word V and starting rational $z_*=2^l z$.
Only the final one has six following zeros before the next one
or the end. Thus the last block is M and no earlier block is M. Set
$$
                           D_m=z_*-b .
$$
Both denominators divide 125. Both words have the same length
and m ones and take their starts to b. Subtraction of the
forward equations shows that $3^mD_m$ is integral. Hence $D_m$
is a positive integer. The size bound follows from the inverse
branches. The first five gaps are $21,912,38912,1660224,70835904$.

For any ordinary y starting with $P^m$, $y-b$ is zero modulo
$2^{7m}$ in the ring of rationals with odd denominator.
Thus $y+D_m$ follows V. After $7m$ steps both states equal
$b+3^m(y-b)/2^{7m}$. This proves both facts, including the
equality in ordinary integers. No rational orbit is used as
a witness in (1).

## 3. A finite observer can check an unbounded queue

By §§1–2 the first m blocks of v are forced on any candidate
lasting that long, and no shorter input can accept. At this
boundary the words v and w become identical. The first
$2m+1$ emitted blocks are
$$
                           P^{2m}\#.
$$
The common tail must therefore start by reading a queue initialized
to $P^m\#$. Each further input removes one symbol from the front,
and its two emissions join the back. For a finite check stopping
after j blocks of v, only $2j$ w blocks are actually checked.
Those include all j positions needed to force the input.
Thus the discarded last pending emission cannot create a false
acceptance.

Here is why a fixed deterministic finite control with this queue
discipline can recognize a computably enumerable complete unary
language. Use a fixed universal Turing machine on a semi-infinite
tape, with unary input m encoding a machine and its data by their
binary index. One can use a fixed small tape alphabet by grouping
binary cells and keeping the subcell position in the finite
control. The classical input is the
[halting theorem](https://plato.stanford.edu/entries/turing-machine/).

Reserve a padding symbol. Ignore it on reading and emit two
padding symbols in response. A live operation emitting zero or one
symbol is completed with padding to produce exactly two. Erasing
padding gives ordinary queue operations of output length at most
two. A live symbol at a finite distance is reached after finitely
many actual steps because emissions always go behind it.

Use P as the unary input symbol, a delimiter, symbols for tape
cells and copies marking the head. These and padding fit in 128
symbols, with the machine state in the control. An initialization
scan marks the first tape cell, converts the remaining unary
symbols and appends a blank and the delimiter on reading the old
delimiter. Before each machine transition make a copying scan,
appending one extra blank at the right boundary in the same way.
In the transition scan hold back one cell, emitting the preceding
cell on reading the next. When the head is seen, write the new
symbol and mark the previous, current or next cell as appropriate,
using a pending flag for a right move. At the left end use the
machine's boundary convention. The extra blank suffices for a
right move. At the delimiter emit the held cell and a new
delimiter. This implements a transition with finite control.
Accept exactly on a halt. Invalid encodings can go to a rejecting
sink. This defines a single fixed observer with regular acceptance.
Padding can make a run extremely long. There is no polynomial-time
simulation claim.

## 4. Realizing the finite check and reaching one

Suppose the simulated machine halts. Take all w blocks needed for
the check, including those emitted but not read by the simulated
queue. Their first m are P. Any positive y with this prefix of w
gives the required v by §2 and then exact equality of the two
ordinary states from that boundary on. Such y exist by the
parity bijection. Conversely a passing pair must execute the
forced queue from §3 and hence witnesses a halt.

In fact any finite parity word of length k with q ones can be
realized by a positive y **ending at a power of two**. If the
forward equation is $2^k T^k y=3^q y+C$, then $3\nmid C$ for
$q>0$, since only the last one contributes modulo three.
Choose an arbitrarily large e with $2^{k+e}=C\pmod{3^q}$.
The order of two is $2\cdot3^{q-1}$ there by
$v_3(4^{3^j}-1)=1+j$, obtained by cubing. The case $q=0$ is
immediate. Then $y=(2^{k+e}-C)/3^q$ is positive and has the
desired parities, since its residue modulo $2^k$ is the inverse
parity residue. Use this for the whole w prefix. The other orbit
has already merged, so both reach one together.

Thus $m\mapsto D_m$ reduces unary halting to either form of (1).
Both sets are computably enumerable by searching finite witnesses.
Even within this explicit sequence of gaps there is no computable
bound in m on the shortest accepting check for all yes cases.
Indeed a bounded check without the additional condition can be
decided by exhausting residues of y modulo the corresponding power
of two, and along these gaps the two answers agree.

[check_clocks.py](check_clocks.py) checks the gap construction and
ordinary synchronization on 640 positive lifts and tests 20
simultaneous power landings. It does not test the halting theorem
or the unbounded simulation.
