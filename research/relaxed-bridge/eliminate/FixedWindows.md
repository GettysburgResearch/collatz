# Long windows of a fixed number of contractions

**Explore · PROPOSED, source-qualified.** This complements
[Determinant](../grid/Determinant.md) for **fixed** window sizes.
The arithmetic input is the rational $S$-integer
[Subspace Theorem, Schlickewei as stated by Bilu, Theorem 2.3′][st].
The resulting thresholds are ineffective. This does not improve
the elementary growing-window bound. [Patterns](Patterns.md)
applies the same argument directly to ordinary parity words.

## 1. A domination lemma

Let $S$ be a fixed finite set of places of $\mathbb Q$ containing
infinity and a prime $p$. Use $|p|_p=1/p$ and write
$[u]_S=\prod_{v\in S}|u|_v$. For a nonzero $S$-integer $u$,
$[u]_S\ge1$ by the product formula. Fix $m$, positive constants
$C,\eta$, and rational $a_1,\ldots,a_m$.

Take $B\ge1$ and an $S$-integer vector
$(x,v_1,\ldots,v_m)$ with positive integer $x$,
all $v_i$ nonzero, and
$$
 \begin{aligned}
 |x+\sum_i a_i v_i|_p&\le p^{-B},\\
 x\,\prod_{i=1}^m [v_i]_S&\le p^B e^{-\eta B},\\
 H(x,v_1,\ldots,v_m)&\le e^{CB}.
 \end{aligned}                                                   \tag{1}
$$
Here $H$ is projective height, the product over all places of
the maximum absolute coordinate. Then
$$
                     x\ll_{S,m,C,\eta,a}\max_i|v_i| .            \tag{2}
$$

**Proof.** Use the coordinate forms at every place in $S$ except
$p$, where the first form is replaced by $X+\sum_i a_i V_i$.
This is an independent system at each place. The product of
all absolute values is at most $e^{-\eta B}$ by (1), using
integrality of $x$ at every finite place different from $p$.
It is therefore less than $H^{-\eta/(2C)}$. The Subspace
Theorem places the vectors in finitely many proper rational
linear subspaces.

For each such subspace take one fixed nontrivial rational linear
relation. If the coefficient of $x$ is nonzero, (2) follows at
once. Otherwise eliminate a $v_i$ using the relation and
substitute in the first form. The new coefficients are fixed on
the subspace. The first bound of (1) is preserved. The second
and third remain true since $[v_i]_S\ge1$ and deleting a
coordinate cannot increase height. Apply induction on $m$.
At $m=0$ the two conditions $p^B\mid x$ and $x<p^B$ are
incompatible for integral $B$, as is $v_p(x)\ge B$ for general
real $B$. This proves (2). Zero shifts can simply be discarded
before applying the lemma.

## 2. Application to the contracting paths

Use either contracting side of
[Determinant §§1–2](../grid/Determinant.md), with
$(p,q)=(2,3)$ forward or $(3,2)$ backward. A window is a
nonempty consecutive group of contractions before the fixed
bounded endgame. Denote its initial state by $x$, final state by
$x'$, total dates by $B$ and total other operations by $A$.

Fix $k\ge1$ and $\epsilon>0$. **At all sufficiently large
starting states $x$**, every window of at most $k$ contractions
satisfies
$$
                         B\log p<(1+\epsilon)\log x .          \tag{3}
$$
The same holds if the window contains $k$ designated contractions
and arbitrarily many others of **combined** raw cost at most
$c_\epsilon\log x$, for a sufficiently small fixed
$c_\epsilon>0$. The cutoff can depend on $k$.
Thus the number of starting positions violating (3) under
either condition is bounded independently of the original route
length, even counting overlapping windows.

To prove this, take a window violating (3). Use the sparse shifts
of Determinant (2) for the designated contractions. The local
clock and coefficient bounds there are $O(1+\log x)$, since the
state of each contraction is at most $x$ and the turn bounds
use that contraction's own starting integer. Compress each
intervening stretch of raw length $l$ into one affine word.
Its shift divided by its multiplier is an $S$-integer of real
absolute value and $S$-product at most $\exp(C_0 l)$, for an
absolute $C_0$. Indeed each raw letter has a fixed rational
affine rule with multiplier a $\{2,3\}$-unit, so the numerator
and denominator grow at most exponentially. Take $S$ to include
$2,3,\infty$ and all primes of the fixed common denominator in
the marker bounds.

Translate the exponents in each of these shifts by the preceding
cumulative clocks as in Determinant (4). The translations multiply
by $S$-units, so leave $S$-products unchanged. We now have
$$
           x+\sum_i v_i=p^B q^{-A} x',\qquad
           \prod_{i:v_i\ne0}[v_i]_S
               \le (1+\log x)^{O_k(1)}e^{C_0 c_\epsilon\log x}.
$$
There are $O_k(1)$ terms. Their rational heights are at most
$\exp(O_k(1+\log x))$ and the same holds for the projective
height. Each shift has real size at most
$(1+\log x)^{O_k(1)}e^{C_1 c_\epsilon\log x}$ for another
absolute constant $C_1$. This uses that the designated
multipliers are between fixed positive constants, and that
other letters have reciprocal multipliers bounded by a constant.

Choose $c_\epsilon$ with $C_0 c_\epsilon<\epsilon/2$ and
$C_1 c_\epsilon<1/2$. Because $B\log p\ge(1+\epsilon)\log x$,
(1) holds with a fixed $\eta>0$ for all sufficiently large $x$.
But (2) is impossible since every shift is $o(x)$. This proves
(3). There are only boundedly many positions below a fixed
cutoff by geometric decrease.

[st]: https://www.numdam.org/item/AST_2008__317__1_0.pdf#page=6
