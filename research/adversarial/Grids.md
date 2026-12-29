# A single escape would fill every admissible box at the sharp rate

**Explore · PROPOSED, written proof.** This concerns the ordinary
shortcut and its exact extension to rationals with denominators
a power of three. The result is conditional on the existence of
one positive integer escape. The upper bound holds unconditionally
and uses only a finite initial part of each orbit.

## 1. Statement

Let $T(x)=(3^e x+e)/2$, where $e$ is the parity of $x$ (the
parity of its numerator for odd denominators). Write $Q_j$ for
the odd count through $j$ departures, $A_j=3^{Q_j}2^{-j}$,
$\gamma=\log_2 3$, $p=1/\gamma$, and $H$ for binary entropy.
Use
$$
 U_j(x)=\frac{T^j x+1}{A_j(x)},\qquad
     D(x)=\lim_j U_j(x),\qquad W_j^*(x)=U_j(x)-x .
$$
Indeed $U_0=x+1$, and $U_{j+1}-U_j$ equals $1/A_j$ for an
even departure and zero otherwise. We allow $D=+\infty$.

An escaping component $C$ of positive integers consists of all
starts eventually meeting one fixed nonrepeating orbit, allowing
different dates. On a ternary grid take its extension
$\widetilde C$ consisting of points eventually entering $C$.
Every positive $x=n/3^h$ eventually reaches the integer grid.
An odd departure cancels a nominal factor of three, and an
infinite string of even departures cannot occur at a nonzero
rational with odd denominator. For positive launches, $D$ is
finite exactly on escapes, by [Transfer §1](Transfer.md) and
the scaling identity $D(T^j x)=A_j(x)D(x)$.

**Local counting theorem.** Fix $M\ge1$ and $r\bmod M$, and
write $d=v_2(M)$. Let $I,J$ be bounded nonempty open intervals,
$I\subset (0,\infty)$, and put
$$
    w_h=W_d^*(n/3^h)\quad(n\equiv r\bmod M),\qquad
    K_h=3^{hH(p)}(1+h)^{-3/2}.
$$
The floor $w_h$ is determined by $h$ modulo a fixed period,
since $r3^{-h}\bmod2^d$ determines the first $d$ bits. For
$d=0$ it is just 1. Then for **each** escaping component $C$,
$$
 \boxed{\displaystyle
 \#\{\,n\equiv r\bmod M:\ x=n/3^h\in I\cap\widetilde C,\quad
                                    D(x)-x\in J\,\}\asymp K_h }    \tag{1}
$$
as $h\to\infty$ through the indices with $\sup J>w_h$.
There are no such points at other indices. Constants can depend
on the fixed data, including $C$. Taking $M=3$ with $r=1$ or
$2$ demands **exact** denominator $3^h$.

Even if membership in the component is dropped, and the only
test on the orbit is
$$
            W_{\lfloor\gamma h\rfloor}^*(x)\le B
$$
for any fixed $B$, the count on $I$ is $O_{I,B}(K_h)$. Thus one
escape would already attain the full order allowed by this finite
test, locally and in each admissible congruence class. For instance
it would suffice to prove a little-oh bound along a subsequence
on the $3^{-h}$ grid with $1<x<2$ and $1<D(x)-x<2$, without any
progression restriction. That bound is open.

This concerns rare launches under ordinary counting. The factor
$K_h/3^h$ tends to zero exponentially. No absolute continuity
of the surviving points or positive density on an integer grid
is being inferred from (1).

## 2. Two elementary walk estimates

Generate bits independently with mean $p=1/\gamma$. For their
partial sums $Q_j$ write $S_j=\gamma Q_j-j$. This is a
bounded-step walk with zero drift and positive variance. Its
point probabilities at date $n$ are $O((1+n)^{-1/2})$ by the
binomial formula and Stirling's bounds. For $u\ge0$,
$$
 \Pr(\min_{i\le n} S_i\ge-u)\ll (1+u)(1+n)^{-1/2},
$$
also with signs reversed. For $n\ge1$ stop on leaving
$[-u,\sqrt n)$, or at $n$, whichever comes first. The probability
of upper exit is at most $(u+1)/\sqrt n$ by mean zero. The
second moment of the stopped value is at most
$(u+1)(\sqrt n+1)$ by its range and mean. This moment equals
the step variance times the expected stopped time by summing
centered increments. Markov's inequality handles survival with
no exit.

Consequently for each possible $s\ge-u$,
$$
 \Pr(S_n=s,\ \min_{i\le n}S_i\ge-u)
       \ll \frac{(1+u)(1+u+s)}{(1+n)^{3/2}} .                   \tag{2}
$$
Use the first third for survival, the last third backwards for
a walk bounded above by $s+u$, and then the middle third for
the exact sum. These use independent blocks.

For any fixed $C_0$ there is $C_1$ such that whenever
$|\gamma q-n|\le C_0$ and $0\le q\le n$, there are
$\gg_{C_0}\binom nq/(n+1)$ words of length $n$ with $q$ ones
and affine intercept at most $C_1$. The affine map of a word,
applied in chronological order, is
$$
      F_w(x)=2^{S_n}x+B_w,\qquad
      B_w=\tfrac13\sum_{0\le i<n} e_i\,2^{S_n-S_i}.
$$
The empty word is harmless. For $n>0$ rotate each word to begin
at a minimum of $S_i-i S_n/n$. Then every partial score is at
least $-C_0$. Since this map has at most $n$ preimages per word,
the event $G$ of that barrier and final score $s=\gamma q-n$
has probability $\gg_{C_0}(1+n)^{-3/2}$.

The barrier by itself does not bound $B_w$. Apply (2) at time $i$
and on the remaining segment with its shifted barrier. For a
possible $S_i=v\ge-C_0$,
$$
 \Pr(G,S_i=v)\ll_{C_0}
    \frac{(1+C_0+v)^2}{(1+i)^{3/2}(1+n-i)^{3/2}} .
$$
Multiply by $2^{-v}$ and sum, first over $v$ (spacing $\gamma$),
then over $i$. Splitting at $n/2$ gives
$\mathbb E[\mathbf1_G B_w]\ll_{C_0}(1+n)^{-3/2}$.
At least half the probability on $G$ therefore has bounded
intercept. Words at the given endpoint have equal probabilities,
proving the claim.

## 3. The upper bound

Put $L=\lfloor\gamma h\rfloor$. If $W_L^*\le B$, we may assume
$B\ge1$. At each $i\le L$,
$$
      1/A_i\le W_i^*=(B_{w[0,i)}+1)/A_i\le B .
$$
In the walk of §2 this is the barrier $S_i\ge-\log_2 B$.
An individual word ending at $s$ has probability
$$
  2^{-LH(p)}(p/(1-p))^{s/\gamma}.
$$
Apply (2), divide by that word probability and sum over possible
$s$ using $p>1/2$. There are $O_B(2^{LH(p)}(1+L)^{-3/2})$ words.
Each prescribes exactly one class of numerators modulo $2^L$.
Indeed the two branches determine the parity, and lifting a
launch by $2^j$ changes its state at date $j$ by the odd
integer $3^{Q_j}$ while preserving the preceding bits.
Multiplication by $3^h$ permutes binary classes. With $n/3^h\in I$
there are $O_I(1)$ representatives per class. This proves the
upper bound even for bounded intervals of **signed** launches.

## 4. Choosing the destination and the displacement

Fix a phase of $h$ for which $w_h=w<\sup J$ and the forced
$d$ bits are constant. Write $M=2^d3^a m$ with $\gcd(m,6)=1$.
Fix $x_*\in I$ and $v_*\in J$ with $v_*>w$, set $D_*=x_*+v_*$,
and choose $\epsilon>0$ small enough that errors of $4\epsilon$
in each of $x_*,v_*$ remain in the prescribed intervals,
with $D_*>\epsilon$.

Start a word with the forced bits. Append $l$ ones, then $g$
zeros. The resulting fixed prefix $P$ has
$$
        W_P^*=w+A_d^{-1}(2/3)^l(2^g-1).
$$
Choose it within $\epsilon$ of $v_*$. The additive shifts
$g-l\log_2(3/2)$ with $g,l$ large integers are dense by
irrationality, and the relative error from replacing $2^g$ by
$2^g-1$ goes to zero.

A later integer destination $z\in C$ will be chosen very large
with $D(z)/z$ very close to one. We may require $3\mid z$ if
$a>0$ and $3\nmid r$. In the other cases take a unit modulo three.
In either case we have a supply of such $z$ whose $\log_2 D(z)$
are dense modulo one, even after imposing arbitrarily large fixed
lower bounds and arbitrarily small fixed relative errors.

Indeed take successive points just after odd updates on the
given escape. They are units modulo three. The corrections left
on the tail tend to zero in logarithms by summability in
[Transfer](Transfer.md), so $D(y)/y\to1$. The phases advance
by $\gamma$ modulo one. For the multiple-of-three version choose
$1\le f\le6$ with $2^f y\equiv1\bmod9$, and put
$z=(2^f y-1)/3$. Then $T^f z=y$, $D(z)=2^f D(y)/3$, so the
phases are all translated by $-\gamma$ and $D(z)/z\to1$ still.

Use a finite sufficiently fine net from this supply. For every
$h$ we can choose $z$ in the net and an integer $t$ with
$$
        |D(z)/A-D_*|<\epsilon,\qquad A=3^h/2^t .                   \tag{3}
$$
This is approximation modulo one followed by an integer shift.
Since the net is fixed, $t=\gamma h+O(1)$. Also $A\asymp z$
with constants independent of how far out we take the net.

## 5. Constructing all the required launches

A full word of length $t$ with $h$ ones has
$$
        F_w(x)=A x+C_w/2^t,\qquad
        C_w=\sum_{i:e_i=1}2^i3^{h-Q_{i+1}}.
$$
The inverse launch $x=(2^tz-C_w)/3^h$ is legal, irrespective of
the word. Each inverse update $y\mapsto 2y$ or
$y\mapsto(2y-1)/3$ has the prescribed parity. We use the word
$$
     P,\qquad 1^b,\qquad R,\qquad V,\qquad S
$$
with the following choices.

* Choose $b$ so the multiplier of $P1^b$ is in $[A,3A/2)$.
  This is possible for sufficiently large $z$.
* $R$ consists of $m-1$ pairs, each $01$ or $10$.
* If $a=0$ take an empty $S$. Otherwise take $a-1$ ones and
  a block of $2\cdot3^{a-1}$ bits containing one more one.
  The position $i$ of this last one fixes its term $2^i$,
  all earlier terms being unchanged. The first $h-a$ ones
  contribute zero modulo $3^a$. We can arrange
  $C_w\equiv 2^t z-r\bmod 3^a$ because the right side is a unit
  by choice of $z$, and each fixed earlier term is a multiple of
  three. Indeed 2 generates the units modulo $3^a$, as follows
  by induction from $v_3(4^{3^j}-1)=1+j$ by cubing.
* Give $V$ the remaining length $N$ and one-count $q$. We have
  $N=\gamma h+O(1)$, $q=h+O(1)$ with the net fixed. More
  importantly $|\gamma q-N|$ is bounded **independently of the
  net**, since the multiplier of $P1^b$ is comparable with $A$
  and the counts in $R,S$ are fixed. By §2 there are
  $\gg\binom Nq/(1+N)\gg K_h$ choices with bounded intercept,
  the last comparison by Stirling. The intercept bound does
  not depend on the net.
* After choosing $V$, orient the pairs in $R$ to get
  $2^t z-C_w\equiv r\bmod m$. Each pair swap adds or subtracts
  a unit $2^i3^j$ modulo $m$, independently of all other swaps.
  Adding the choice of a unit grows any nonempty proper set of
  attainable residues by at least one, since that unit generates
  the additive group. The $m-1$ pairs suffice. The trit condition
  remains true, and the initial bits impose the desired binary
  class automatically.

For the final real check, the affine intercept and multiplier of
$RVS$ are bounded independently of the net. Since ones add
nothing to $W^*$, composing the maps gives
$$
      \frac{C_w}{3^h}=W_P^*+O(1/A).
$$
In fact if $RVS$ has multiplier $a'$ and intercept $b'$,
the error is exactly $(b'-a')/A$. Therefore
$$
       D(x)=D(z)/A,\qquad
       D(x)-x=W_P^*+\frac{D(z)-z}{A}+O(1/A).
$$
Taking the net far enough out and the relative error small enough
makes the last two errors together less than $\epsilon$. Equations
(3) and the prefix choice give the two required interval tests.
Different $V$ give distinct launches by determinism. The argument
is uniform over the finitely many relevant initial phases of $h$.
This proves (1).

## 6. What a finite test can miss

Even all of the finite conditions
$$
        x\in I,\qquad U_t(x)-x\in J,\qquad T^t x=z,\qquad
        n\equiv r\bmod M
$$
can hold for $\gg K_h$ points with $t=\gamma h+O(1)$ and $z$
from a fixed finite set of integers already known to reach 1.
Here $h$ ranges over the admissible phases and the time can be
chosen separately at each grid level. Replace the net in §4 by
large successful integers with $\log_2(z+1)$ giving a fine net
modulo one. Use $z+1$ in (3) in place of $D(z)$.

For this begin at $2^L$ with $L$ arbitrarily large. Take a fixed
finite list of lengths $j$ giving a fine net of $-\gamma j$
modulo one by irrational rotation. For each $j$ take $j$
successive inverse odd gaps $g$ in $\{1,\ldots,6\}$, requiring
unit predecessors. Each unit has such a gap because 2 generates
the units modulo nine. After the inversions the main term is
$2^{L+\sum g}3^{-j}$ and the additive errors are bounded in
terms of the finite list alone. To require a multiple of three
take one more inverse as in §4, translating the net. The resulting
$z$ reach $2^L$ and then 1. At date $t$ the quantity $U_t(x)$
is exactly $(z+1)/A$ and the rest of §5 is unchanged.

Thus the obstruction is in the infinite continuation. The full
order of a finite set of prefixes is compatible with destinations
that all succeed.

## 7. A phase that does not spread out

For $x=n/3^h>0$ with $D(x)\le B$ put
$$
              \vartheta_h(x)=\log_2 D(x)+\gamma h\bmod1 .
$$
Give each such point mass $1/K_h$. The phase distributions, of
uniformly bounded total mass by §3, are concentrated up to a
uniformly small error on a **fixed finite set** at any prescribed
error level. In particular all weak limits are purely atomic.
With an escape and $B>1$ the masses are bounded below for large
$h$ by (1), choosing small enough $I$ and $J$ and no progression
restriction.

Indeed let $t$ be the date just after the $h$-th odd update and
$z=T^t x$ a positive integer. For $u=\gamma h-t$ we have
$$
        \vartheta_h(x)=\log_2 D(z)\bmod 1,
        \qquad z\le D(z)=2^uD(x)\le B2^u .
$$
Thus $u\ge-\log_2 B$. The number of possible prefixes at a fixed
$t$ is at most
$$
      O_B\big(K_h (1+u_+)\,\rho^{-u}\big),
                   \qquad \rho=\gamma/(\gamma-1)>2 .
$$
This follows from (2) at final score $u$ and lower barrier
$-\log_2 B$, since $t\ge h$. The algebra is
$H(p)+\log_2(p/(1-p))/\gamma=\log_2\rho$.
Each prefix and $z$ specify just one launch. Summing over $u>L$
costs $O_B((1+L)(2/\rho)^L)$ after normalization, and all the
remaining $z$ lie in $[1,B2^L]$. This proves the assertion.

This phase is preserved exactly in passing to a dyadic multiple
on the same grid or an odd predecessor on the next grid. Ignoring
the deterministic rotation by $\gamma h$ in the phase could turn
an atom into a uniform angular average over grid levels.

[Finite replay](check_grids.py) checks the prefix rotation, the
inverse formulas with signed destinations, and the simultaneous
choice of congruences on small moduli. It does not test (1)
asymptotically or assume any escaping example.
