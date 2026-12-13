# Even a finite union of automatic well-founded relations fails

**PROPOSED elementary theorem.** Use [AUTOMATIC](AUTOMATIC.md) §1
and its conventions. Fix an integer base $b\ge2$. A unit here means
a positive integer not divisible by three. Let $R$ be the union of
finitely many automatic relations in this base. Alignments can differ.
Assume that for each fixed $n>0$, for all units $x$ outside a set of
upper natural density zero,
$$
                             R(x,T^n x).                           \tag{1}
$$
Then for some $\eta>0$ all but $O(X^{1-\eta})$ units $x\le X$
begin an infinite increasing **clique**
$$
      x=x_0<x_1<\cdots,\qquad R(x_i,x_j)\quad(i<j).               \tag{2}
$$
In particular at least one constituent contains an infinite clique
by the infinite Ramsey theorem for pairs. It cannot be well-founded.
For completeness, pass to an infinite subsequence on which the
edges out of the first vertex have one color (one chosen constituent),
and repeat on the remaining vertices. Take the subsequence of selected
vertices sharing their outgoing color.

This rules out a disjunctively well-founded transition invariant of
this kind, even for trajectories stopped on entering a set of upper
density zero. For each fixed duration the set hitting the stop set
during those steps still has upper density zero. There is no
transitivity requirement. The clique is in the covering relations,
and need not consist of actual orbit pairs.

## 1. Large regular sets have a uniform supply on finer progressions

Let $S$ be a large regular set of units. For a progression $P$ of
modulus $D$, use the relative lower logarithmic density
$$
       \liminf_{X\to\infty}
          \frac{D}{\log X}\sum_{\substack{x\in S\cap P\\x\le X}}1/x.
$$
There exist $a,c\ge1$, a unit class $r$ modulo
$2^a3^c$ and $\delta>0$ depending only on $S,b$ such that
this density is at least $\delta$ on **every** progression
refining $r$ of modulus $2^A3^C$, $A\ge a,C\ge c$.

Partition the primes 2 and 3 into those dividing $b$ and the others.
Call the parts of $2^A3^C$ on these two sets $D_0,D_1$ respectively.
Read from the least significant end. Choose $j$ with $b^j$ greater
than the number of states of a complete deterministic automaton
for $S$. Fix $d$ so large that $2^d>b^j$. Let $M_1$ be the part
of $2^d3^d$ coprime to $b$. Choose one class modulo $M_1$ whose
intersection $S'$ with $S$ is still large. The intersection is
regular because reduction modulo a fixed integer is automatic.

Choose a fixed low word of length $l$ driving the automaton for
$S'$ into a closed component containing a final state, with
completion length at most $K$ from every state there. If $3\mid b$
make $l\ge1$ so the word forces a unit. Require the desired class
on the primes dividing $b$ to agree with this low word modulo the
corresponding part of $b^l$. On the other primes require the class
chosen modulo $M_1$. This is compatible by the Chinese remainder
theorem and specifies $a,c,r$, extending by extra digits if needed.

Fix a refinement. First count $S'$ on the $D_0$ progression.
For $h\ge l$ with $D_0\mid b^h$, at least $b^{h-l}/D_0$ length-$h$
low words extend the chosen word and meet the progression.
Each can be completed to acceptance in at most $K$ extra digits,
without affecting the progression. Their reciprocal weight in
lengths $h,\ldots,h+K$ is at least $b^{-l-K}/D_0$. Summing
disjoint such blocks gives a lower logarithmic density on this
progression bounded below independently of $D_0$.

Next refine the $M_1$ class to the requested $D_1$ class.
At length $m$ the resulting count for $S$ on the full progression
is $M_1/D_1$ times the preceding count plus $o(b^m)$, and the
same holds for counts cut off anywhere inside that length.
Indeed Fourier inversion leaves only characters of $D_1$ whose
order does not divide $M_1$, hence exceeds $b^j$. Freeze sufficiently
many low digits to ensure the $D_0$ condition, and apply the block
cancellation from AUTOMATIC §1 to the **original** automaton for
$S$ on the remaining digits. The proof there works whenever the
order is coprime to $b$. A cutoff inside a length can be handled
by fixing any bounded number of high digits, then letting this number
increase to make the unfinished interval arbitrarily small in
relative length. Alternatively, for the claimed lower bound it
suffices to use full lengths and bound reciprocal weights below
by $b^{-m}$. The finitely many fixed moduli in a single refinement
can affect the threshold but not the resulting positive lower bound.
This proves the claim.

## 2. A large intersection of successor sets

Write $D_x=\{y:R(x,y)\}$. We prove that for some $x\in S$,
$D_x\cap S$ is large. Suppose otherwise. As in AUTOMATIC §2,
track also the regular restriction $y\in S$ in each constituent.
Every pair with both ends in $S$ and output longer by at least $k$
then has the following property. Either the leading $k$ digits of
the output belong to a fixed list $H_k$, or the trailing $k$
digits belong to a fixed list $L_k$, with
$$
                |H_k|+|L_k|=O((b-\epsilon)^k).
$$
The lists are independent of $x$.

Take $k$ sufficiently large. Factor $b^k=B_0 B_1$ with $B_0$ the
part on 2 and 3. Enlarge $a,c$ to $A,C$ so $B_0\mid 2^A3^C$.
Choose a lift $v$ of $r$ to this modulus for which at most
$\delta B_1/8$ elements of $L_k$ agree with $v$ modulo $B_0$.
Indeed the mean over lifts is at most $2^a3^c|L_k|/B_0$.
On any progression refining $v$ with only 2 and 3 in its modulus,
the relative logarithmic density of the trailing exception is
at most $\delta/8$ by the Chinese remainder theorem. The leading
exception has relative logarithmic density at most
$O_b(|H_k|/b^k)<\delta/8$ on any fixed progression, since a
leading string represents an interval of relative length
$O_b(b^{-k})$ per octave in base $b$. Explicitly the normalized
reciprocal sum on $[u b^m,(u+1)b^m)$ for a fixed leading
integer $u$ tends to $\log(1+1/u)$ per such interval.
Thus on each of those progressions the set $S$ with both exceptions
removed has relative lower logarithmic density at least $\delta/2$.

Choose a word $W$ as follows.
* Start with the $A$ parity bits determined by $v\bmod2^A$.
* Append $L\ge C$ ones, then $M$ zeros with
  $-2^{-M}\equiv v\bmod 3^C$, possible as in AUTOMATIC §2.
* Take $L$ large enough, keeping $M$ fixed, that the slope
  $\lambda=3^p/2^n$ exceeds $b^{k+1}$, where $n,p$ are the
  length and weight of $W$.

Choose a fixed $N$ with $(N-1)\delta/2>1$. Start on the single
binary progression realizing $W^N$. Parameterize it by
$x=2^{nN}t+u$ with $0\le u<2^{nN}$ and $t\ge1$. At each interior
boundary $1\le i<N$,
$$
          x_i=T^{in}x=2^{n(N-i)}3^{pi}t+u_i .
$$
Its progression refines $v$. The next word fixes the low binary
digits and the preceding run of ones followed by $M$ halvings
fixes the residue modulo $3^C$. Every later boundary exceeds its
predecessor by a factor of at least $\lambda$.

Under logarithmic averaging over $t$, each $x_i$ therefore lies in
$S$ outside both lists with lower density at least $\delta/2$.
This uses only the substitution $x_i=D t+u_i$ with fixed $D,u_i$,
for which $1/t-D/x_i=O(1/t^2)$ for large $t$. Summing the
indicators gives a mean strictly above one. Hence some pair of
interior dates $i<j$ has both properties on a set of positive
upper logarithmic density. For these fixed dates the exceptional
set in (1) with duration $(j-i)n$ pulls back along $x_i$ to
natural density zero in $t$, hence logarithmic density zero.
This gives a pair in $R$ violating the two lists, a contradiction.

## 3. Continuing forever in the comparison

For fixed $x$, $D_x$ is regular, even with both alignments in use.
Also $\{x:D_x\cap S\text{ is large}\}$ is regular by the
finite continuation-state test of AUTOMATIC §2, taking a finite
union. Its complement inside $S$ must be small. Otherwise apply
§2 to that large regular complement in place of $S$, obtaining
a large intersection where none is allowed.

Start with $S$ the units. Except for a set of the size in the
statement, $x\in S$ has $D_x\cap S$ large. Replace $S$ by that
intersection and remove the integers at most $x$. This still
gives a large regular set of units. Keep choosing a new element
with large successor intersection and updating in this fashion.
Every chosen element is related to every later one as required.

All word repetitions used in §2 are **finite**. No positive
integer following an infinite expansion word was assumed.
