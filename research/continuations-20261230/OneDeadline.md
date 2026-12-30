# A single unary deadline has a sharp threshold for first-order arithmetic

**Proposed elementary theorem.** All dynamics here are on the ordinary
positive shortcut $T(2n)=n,\ T(2n+1)=3n+2$. Define $L(x)=\lfloor
\log_2 x\rfloor$ on positive integers, $\tau(x)$ the first time at 1
(infinity allowed), and let $s$ be a nondecreasing function from
the natural numbers to the natural numbers. Give the structure
$(\mathbb N,+,F_s)$ just one extra **unary** predicate
$$
                 F_s(x)=[\tau(x)\le L(x)+s(L(x))],\qquad F_s(0)=0 .
$$
Neither the clock nor $L$ nor $s$ is named in the structure.

**Dichotomy.** If $s=o(L)$, then

* for bounded $s$ the full theory is decidable,
* for unbounded $s$ multiplication is first-order definable on the
  given naturals. Both multiplication and its complement have
  definitions by an existential block and a bounded matrix, with
  signed predicate literals. The single translation formula
  $F_s(x+y)$ shatters arbitrarily large finite sets.

For computable unbounded $s$ in this range the full theory has degree
$0^{(\omega)}$ and the existential fragment with bounded checks is
c.e.-complete. This holds even for $s(L)=\lfloor\log_2(1+L)\rfloor$
and for arbitrarily more slowly increasing computable examples.
In the sublinear range the support below $X$ has size $X^{o(1)}$.
The large-slack conclusion also holds for $s(L)=L$, and more
generally for unbounded nondecreasing $s$ with
$\limsup s(L)/L<\log_2 3$. There is no claim of a classification
for all faster clocks.

The proof below does not require a density theorem, an analytic
mixing estimate, a negative-map counterexample, or a decision about
positive convergence. It uses the elementary parts of
[InvariantArithmetic](InvariantArithmetic.md), [Isolated](Isolated.md)
and [FinitePatterns §2](FinitePatterns.md). This answers a variant of
the binary bounded-hit question in which even the time argument has
been removed.

## 1. Bounded excess time and sparsity

Write $\gamma=\log_2 3$. A first hit at $t$ with $q$ odd departures
requires $L(x)\le t$ and $\gamma q\le t-\log_2 x$ by the linear
part of the iterate. For $s=o(L)$ the number of possible words at a
given $L$ is at most
$$
 (1+s(L))\sum_{q\le s(L)/\gamma}\binom{L+s(L)}q=2^{o(L)}.
$$
Each word ending at 1 has at most one positive input. Summing over
octaves proves sparsity.

Bounded nondecreasing $s$ is eventually some constant $C$. Ignore
the finitely many smaller inputs initially. For each
$0\le d\le C$, $0\le q\le C/\gamma$, test the existence of
$$
 P=2^{L(x)},\qquad 1\le z_1<\cdots<z_q<2^d P,\quad
 z_i\text{ powers of two},\qquad
 3^q x+\sum_{i=1}^q 3^{q-i}z_i=2^d P .
$$
Here $P\le x<2P$ identifies $P$ among powers of two. The $z_i$
are the powers corresponding to the odd positions. Conversely
the displayed equality forces the prescribed parities. Reducing
modulo two determines the first parity, then performing that
step and dividing the remaining formula by two gives induction.
A hit at this date suffices even if it repeats a previous visit.

This is a fixed finite disjunction in addition, order and the set of
powers of two. All three relations are recognized by finite automata
on padded binary expansions (use the addition carry and the test for
a single one). Boolean operations, projection with arbitrary harmless
padding, and emptiness give the decision procedure. Finitely many
exceptions can be named. No uniform algorithm for finding the last
change of a bounded schedule from its program is asserted. In
particular multiplication cannot be definable in the bounded case.

## 2. Large inputs with prescribed fast and late groups

Suppose a prescribed binary class on a variable $x$ gives, on
further finite restriction and a common clock, precisely two
distinct affine endpoint formulas on the unread high part, one per
group. Allow any fixed original arms of the form $3^a x+c$.
Choose which group should be fast. Using the elementary reduction
of [FinitePatterns §2](FinitePatterns.md), the endpoints can be made
$D,D-1$ in that order at a fixed common clock $h$, where
$$
 x=2^h z+r,\qquad D=3^a z+u.
$$
Arrange $a>0$ and $3\nmid u$. For example use the six-step
order reversal there twice after reaching distance one, so that
both formulas have had odd steps. At the last odd step the intercept
is a ternary unit and further halvings preserve this.

Choose $\ell$ arbitrarily large with $2^\ell\equiv u\bmod 3^a$,
possible since 2 generates the units. Put $z=(2^\ell-u)/3^a$.
Every original start $y_i$ has $L(y_i)=\ell+O(1)$ and no early
hit in the fixed prefix for sufficiently large $\ell$. The two
times obey
$$
 \tau_A=h+\ell,\qquad
 \tau_B\ge h+\ell+\log_2(3^\ell-1).
 \tag{1}
$$
Indeed $2^\ell-1$ takes $\ell$ consecutive odd steps to $3^\ell-1$.
In particular for every allowed unbounded schedule the first group
passes and the second fails the test. The same remains true if
individual starts are scaled by arbitrary **fixed** powers of two,
which add the corresponding exponents to both $L$ and $\tau$.
This proves the needed separation with any preassigned orientation.

A useful extra margin in (1) is available. For large $j$ prescribe
$3^\ell\equiv-5\bmod 2^j$ for odd $\ell$, or $-7\bmod 2^j$ for
even $\ell$, using the parity already required by $2^\ell\equiv
u\bmod 3^a$. These targets are 3 and 1 modulo 8 respectively.
Powers of 3 modulo $2^j$ are exactly those two unit classes, by
$v_2(3^{2^b}-1)=b+2$ for $b\ge1$. The new condition fixes $\ell$
modulo $2^{j-2}$ and agrees in parity with the previous condition
modulo $2\cdot3^{a-1}$. By CRT choose $\ell$ between $2^j$ and a
fixed multiple thereof. The first $j$ steps from $3^\ell-1$ now
follow the parity of $-6$ or $-8$. Both reach $-1$ in at most
four steps. The actual positive trajectory cannot hit 1 during
these $j$ steps by size. Applying the linear lower bound to its
remaining hit time gives
$$
 \tau_B\ge h+(1+\gamma)\ell+\gamma\log_2\ell-O(1).
$$
Thus the large-slack conclusion even holds for any nondecreasing
unbounded schedule satisfying
$s(L)\le\gamma L+\gamma\log_2 L-\omega(1)$ eventually.

## 3. Exact recovery of the arithmetic table

The marker and comparison proof of
[InvariantArithmetic](InvariantArithmetic.md) uses two facts about
the predicate. We verify both directly, since $F_s$ need not be
invariant under doubling.

* Use the **oriented** marker $P(t)=F_s(t)\land\neg F_s(3t)$.
  It fails on every power-of-two multiple of either of the two
  forbidden odd classes, 23 modulo 32 and 33 modulo 256. On those
  classes the two inputs reach an identical value at the same clock
  without any earlier hit, including after common scaling. The
  deadline for $3t$ is at least that for $t$.
* In the packing lemma, stop immediately after the two distinct
  group formulas have been constructed, before invoking any external
  separation theorem. All the first arms form one group, all the
  triples the other. The powers of two factored out at the start
  account for a common fixed number of prefix steps. Apply §2 with
  the first group fast. This supplies arbitrarily large simultaneous
  witnesses to $P$, including any fixed common scaling needed when
  undoing the valuation normalization.

In detail the approximate comparison $R(x,y)$ uses the forms
$3^i u+rx+j2^K y$ of that proof. At $i=0$ the forbidden classes
force $v_2(u+rx)<K+v_2(y)$, and at $j=0$ they force
$v_2(x)<v_2(u+rx)+8$. The packing construction supplies $u$ when
$v_2(x)\le v_2(y)$. The same finite disjunction with $C=K+8$
therefore defines both signs of the exact valuation comparison
with existential witnesses. Powers of two and individual bits
follow as before.

For $p=2^k$ compare the predicate on $pn+r,pn+s'$, for every
positive $n$, with $0\le r,s'<p$. The deadlines are identical
since the bit lengths coincide. Both inputs are at least $2^k$,
so neither can hit before $k$. Equal branch formulas imply equal
answers for **every** such $n$. Distinct branch formulas give both
orders of disagreement by §2 applied after these $k$ prefix steps.
This recovers exactly the relation $E_p$ of the table construction.
The implementation uses positive multiples of $p$, available from
the valuation comparison, without assuming multiplication.

Consequently the extremal formula $F(p,d)$, the recurrence
$3F(2q,d)=2F(q,d)$, and the bounded checks on disjoint rows in
[the arithmetic proof](InvariantArithmetic.md) apply unchanged.
In particular false equalities at a finite comparison cutoff cannot
introduce a false address because integrality of the recurrence
already forces the divisibility condition. This proves both
definitions of multiplication and hence the degree statements by
the same finite trace argument when the predicate is computable.
The partite grid construction of that proof likewise stops at two
groups of affine endpoints. Apply §2 to the common free parameter
to realize the exact prescribed pattern. Each original cell is
$2^b z+c$ at a common fixed exposed depth $b$, and so again has
bit length $\ell+O(1)$.

## 4. What the threshold says about the actual basin

The fast and late distinction has an exact converse for fixed
affine patterns. For example, suppose the starts $3^{a_i}x+c_i$
with $x$ arbitrarily large have one group reaching 1 by
$1.01\log_2 x$ and the other still avoiding it after $2\log_2 x$.
At $t=\lfloor2\log_2 x\rfloor$ the fast group has at most
$$
 (0.01/\gamma+1/2)\log_2 x+O(1)
$$
odd departures by the first-hit bound and subsequent alternation.
On a slow arm the odd sites so far are at least 3. The factor
per odd step before halving is at most $10/3$, so its count is at
least $(\log_2 x)/\log_2(10/3)-O(1)$. This coefficient exceeds
the fast bound. The initial exponents are fixed, so the
[two-group lemma](Isolated.md) yields a finite certificate. This
argument allows the slow group to mix finite and infinite times.
Conversely every such certificate gives these timing inequalities
by (1), with either ordering.

For a genuine positive hit/miss pattern the elementary count-gap
argument of [BasinLanguage §2](BasinLanguage.md) supplies the
certificate immediately. Thus every such hypothetical pattern
has imitations at arbitrarily large scales with a fixed finite
deadline. Section 2 gives an explicit formula for the imitations
and makes no assertion of eventual convergence of their slow
members. The stronger result that **both groups can be made to
converge** uses the additional inputs in
[FinitePatterns](FinitePatterns.md). In particular, full arithmetic
in the theory can already come from a computable predicate whose
support has density zero, independently of the ultimate basin.
