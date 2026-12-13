# Arbitrary initial words and two lengths of insertion

**PROPOSED.** Same shortcut map and bit convention as
[DISJOINT.md](DISJOINT.md). This argument uses only elementary
arithmetic. It adds a second allowed length of the extra odd run and
allows an arbitrary initial word.

Let $B=110$, $A=1$, and fix **any** finite shortcut parity prefix $P$.
Fix finitely many disjoint nonempty open intervals in $(0,1)$.
For every sufficiently large $k$, suppose a positive integer $x$
has parity sequence starting with $P$ and continuing forever as an
arbitrary concatenation of
$$
 B,\quad B^k A,\quad B^k AA.
$$
Then $x$ escapes, and for **each** prescribed interval there is a
smaller positive integer $y$ with $y/x$ in the interval that also
escapes. All the orbits in this conclusion are disjoint, including the
original. The threshold depends on $P$ and the intervals. There is no
assumption that a positive integer realizes such an infinite word.

## A common coefficient for both insertions

Put $Q_k=2^{3k+2}$. At every block boundary after $P$ the current
state $z$ agrees with the negative cycle $-5$ through $B^k11$, so
$z=Q_k u-5$ for a positive integer $u$. Under the three blocks the
parameter changes by
$$
 B:\quad u' =9u/8,\qquad
 B^k A^a:\quad u'=\frac{3^{2k+a}u-(3^a-2^a)}{2^{3k+a}},
 \quad a=1,2.
$$
Indeed the formal maps $T_B$ and $T_A$ satisfy
$T_B(z)+5=9(z+5)/8$ and $T_A(z)+5=3(z+5)/2-2$.
The integer parameter increases strictly, so the given orbit escapes.

For $0<c<Q_k$ integer seek words $W_a$ of length $3k+a$ and odd
count $2k+a$ with
$$
 2^{3k+a}(T_{W_a}(-5)+5)=-(3^a-2^a)c.                     \tag{1}
$$
These are formal affine evaluations. With $cu-5$ as the companion,
the word $W_a$ now gives $cu'-5$ exactly. On a $B$ block use $B$
itself. Integer endpoints ensure that the words are the true parities,
by the elementary parity argument in DISJOINT.md. Thus any positive
companion escapes.

At $k=5$ take $c=115484$. Direct evaluation gives (1) for
$$
 W_1=1111000111110101,\qquad W_2=11101011010110111 .
$$
To pass from $k$ to $k+1$, either append $110$ to both words, or
append $101$ to $W_1$ and $011$ to $W_2$. In coordinates $z+5$
the three triple maps have slope $9/8$ and offsets $0,2/8,5/8$.
Consequently (1) persists with
$$
 c'=9c-eQ_k,\qquad
 \mu'=\frac{9\mu-e}{8},\qquad \mu=c/Q_k,\quad e\in\{0,1\}.
$$
In particular $v_2(c)=2$ throughout. If the last choice is one,
then $3\nmid c$.

## Attaining a prescribed slope

From any initial $0<\mu<1$ the two updates can reach every fixed
open subinterval of $(0,1)$ at **every sufficiently large length**.
Here is a deterministic proof. Write $b=9/8$, $t=8\mu$. After $n$
updates the results for $t$ are
$$
 b^n t-\sum_{j=0}^{n-1}\varepsilon_j b^j,
 \qquad \varepsilon_j\in\{0,1\}.
$$
Fix an interior target $t_*$ of the scaled interval and a sufficiently
small $\delta>0$. Reserve finitely many disjoint sets of odd positions
as follows. Arbitrarily far out there are two subset sums of a finite
string of odd positions whose positive difference is less than
$\delta$. For $m$ positions beginning at $j$ and spaced by two, the
$2^m$ sums are distinct by the rational root theorem, and span at most
$O(b^j (b^2)^m)$. Use $b^2<2$ and pigeonhole. Translating this string
up by even positions makes the difference lie in
$[\delta/b^2,\delta]$. Repeat beyond the last used position until
the differences sum to at least one. By switching successively from
the smaller to the larger option in each pair we obtain sums starting
at some fixed $s$, ending at least at $s+1$, with gaps at most $\delta$.

For $n$ beyond this fixed collection, all remaining weights include
every even position below $n$. They start with one and have consecutive
ratios at most $b^2<2$. Their subset sums have gaps at most one. Indeed
each weight is at most one plus the sum of its predecessors, so adding
each weight preserves that bound on the gaps. The total remaining
weight is $8(b^n-1)-O_\delta(1)$. For all large $n$ we can therefore
approximate $b^n t-t_*-s$ from below to within one, since $0<t<8$.
The reserved positions fill that residual to within $\delta$. This
proves the assertion. No intermediate update could have left $(0,1)$
and then returned, by the two update formulas.

## Transport through the initial prefix

Let $P$ have length $L$, odd count $q$, and affine numerator
$3^q x+J$. For a fixed $r\ge1$ with $2r\ge q$, end with $r$ choices
$e=1$. This sends $\mu$ to $1+(9/8)^r(\mu-1)$, so any prescribed
open target interval in $(0,1)$ still has a nonempty open preimage
there. It also makes the **final** dyadic slope satisfy
$\mu\equiv1\pmod{3^q}$. Use the preceding construction for each
target, first shrinking its interval strictly inside itself.

At the first boundary after $P$ the companion
$z'=\mu(z+5)-5$ now satisfies $z'\equiv z\pmod{3^q}$. Pull it back by
the same prefix to
$$
 y=x+2^L(z'-z)/3^q
   = \mu x +(\mu-1)(J+5\cdot2^L)/3^q.
$$
This is an integer with the required prefix. Since $z\ge Q_k-5$,
$x$ grows uniformly without bound as $k$ grows for this fixed prefix.
Thus $y$ is positive and $y/x$ belongs to the desired interval for all
large $k$. At synchronized block boundaries the limiting ratios to
the original are $c/Q_k$ and between companions $c/c'$. Each $c$
has two-adic valuation two, is coprime to three, and is larger than
four for large $k$. No such ratio is a product of integer powers of
two and three. By the fixed-time-shift argument of DISJOINT.md,
the orbits are pairwise disjoint.

**Extra finite identity.** At $k=12$, $c=191629695460$ also satisfies
(1) for all $a=1,2,3$, using the three explicit words in
[check_insertions.py](check_insertions.py). It gives one smaller
divergent start when the initial prefix is empty and all three
insertion lengths are allowed. Prepending $B$ to all three partner
words and multiplying $c$ by eight extends this to all $k\ge12$.
The two-choice slope argument above is asserted only for $a=1,2$.

**Open.** This rules out a least divergent start under the stated
language restriction. The proof supplies no bound linear in $q$
on the required $k$, and does not treat general parity sequences.
