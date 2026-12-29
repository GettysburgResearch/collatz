# Full column rank after erasing long intervals of rows

**Explore · PROPOSED.** The proof combines [Rank](Rank.md) with
the finite-place Subspace Theorem argument in [Packing](../scattered/Packing.md).
The latter makes the onset ineffective. Even a large fraction
of the rows may be missing, provided they come in a bounded
number of intervals.

## Result

Use the affine setting and assumptions of Rank §2, with
$0<g\le h$, $b=2^h$, $\lambda=g/(g+h)$. In particular
$P_i=pi+o(n)$ uniformly, $\log z_0=o(n)$ and
$\log z_n=gn+o(n)$, with binary logarithms. Choose $d<n$
and a set $I\subset[0,n-d)$ of integer row indices which
is a union of a bounded number of intervals. Put $E=\max I+1$
and $L=|I|$ for nonempty $I$. For any fixed $\delta>0$,
$$
       L \ \ge\ \lambda E +\frac{(1-\lambda)^2}{\lambda}d
                           +\delta n                            \tag{1}
$$
implies that $(A_{i+j})_{i\in I,0\le j\le d}$ has full
column rank over $\mathbb Q$ for all sufficiently large $n$.

* For ordinary Collatz with limiting odd proportion
  $p>1/\log 3$ on the shortcut clock, take
  $\lambda=1-1/(p\log3)$ and the weighted parity matrix of Rank.
* For [aligned pairs](TwoBlock.md) take the **unweighted**
  binary choices and $\lambda=\log(9/8)/\log9=0.05360\ldots$.
  Thus for $d=o(n)$ any such collection totaling at least
  $0.054n$ rows suffices. Even with $d=\lfloor n/100\rfloor$
  it suffices to keep $0.23n$ rows. In particular, for a
  putative fixed survivor a rational linear prediction rule
  of that order cannot be exactly correct throughout those
  intervals. It may change with $n$ but must be the same
  throughout the selected rows.

For a full initial interval of rows (1) recovers the threshold
$d<\lambda n$ with fixed slack. That case has the elementary
proof in Rank. The restriction on the number of intervals
is essential to the present argument. A positive fraction
of individual prediction failures does not follow.

## 1. A small relation on the selected rows

Suppose the assertion fails on a sequence. Enlarge $d$ by
$\lfloor\epsilon n\rfloor$ for sufficiently small fixed
$\epsilon>0$, erasing this many rows at the right end of
each selected interval (or all of a shorter interval).
The strict margin persists, with $\delta/2$ instead of
$\delta$. The original relation and all its shifts through
$\lfloor\epsilon n\rfloor$ give independent relations for
this new matrix. Use $d,I,E,L$ for the enlarged problem.

The argument of Rank §2, using only the retained rows in
the pigeonhole step, now gives
$$
  C(t)=(bt-1)^m Q(t),\qquad
  Q(t)=\sum_{j=0}^d q_j3^{P_j}t^j,\qquad
  Q(1/b)\ne0,\qquad m=o(n),\quad q_j\in\mathbb Z,\quad
  \max|q_j|\le 2^{o(n)}
$$
with $C(S)A_i=0$ on $I$. Put $Y_i=Q(S)Z_i$,
$V_i=b^iY_i$ and $D_i=Q(S)A_i$. For $0\le i<n-d$,
$$
          V_{i+1}-V_i=b^i D_i,\qquad
          |b^iD_i|\le 2^{-gi+o(n)} .                            \tag{2}
$$
Uniformity of the profile gives the latter bound directly,
and the denominator of $D_i$ divides $3^{P_i+o(n)}$.

On a retained interval $[s,e)$ we have
$(bS-1)^m D_i=0$. For $m>0$, backward induction gives
$b^{e-i}\mid D_i$ in the ring with odd denominators for
$s\le i<e$. The coefficient of $D_i$ is a unit and that
at shift $j$ is divisible by $b^j$. All terms are available
since $\deg Q\le d-m$. But after clearing the indicated
power of three the magnitude is at most $2^{o(n)}$ by
(2). Thus $D_i=0$ except possibly on a terminal $o(n)$
part of each interval. For $m=0$ vanishing already holds.
Remove those parts at total cost $o(n)$. Each remaining
interval now has a **constant** value $V_s=V_e$.

## 2. Which constants are nonzero?

For any $i\le n-d$, propagation from $i+d$ as in Rank (5)
gives
$$
  \left|3^{P_i}Y_i-
      b^d Q(1/b)3^{P_i-P_{i+d}}z_{i+d}\right|\le2^{o(n)} .
$$
Here $\log z_l=gl+o(n)$ uniformly at all $l$ bounded below by
a fixed positive multiple of $n$. Indeed $b^l Z_l$ differs
from $b^n Z_n$, of size $2^{o(n)}$ with reciprocal $2^{o(n)}$,
by at most $2^{-gl+o(n)}$ from the original recurrence.
Since $b^d Q(1/b)$ is a nonzero integer, $V_i=0$ implies
$$
                            gi\le hd+o(n).                     \tag{3}
$$
Also $|V_0|\le2^{gd+o(n)}$ by the uniform upper bounds in Rank.

If there is a zero interval, let $a$ be the end of the last
such interval. Ignore all intervals up to it, at a total length
cost at most $a$. By (3), $a\le hd/g+o(n)$. On every later
interval the constant is nonzero. If there was no zero interval,
keep all intervals and set $a=0$. Let $L'$ be the remaining
total length. In the zero case $V_a=0$ even at the end.

## 3. Adding the remaining lengths

For each remaining interval $[s_i,e_i)$ use the coordinate
$V_{s_i}=V_{e_i}$ in chronological order. At two its log
absolute value is at most $-he_i$ by the end representation.
At three it is at most $(g+h)s_i+o(n)$ by the start representation.
In ordinary absolute value the log bound for the first coordinate
is $gd+o(n)$ in the no-zero case, and $-ga+o(n)$ otherwise.
For successive differences the bound is $-ge_{i-1}+o(n)$ by (2).

The greedy bases of [Packing §4](../scattered/Packing.md)
now give
$$
     hL'\le B+g(E-a-L')+o(n),\qquad
        B=\begin{cases}gd&\text{no zero interval},\\
                         0&\text{otherwise}.
          \end{cases}                                         \tag{4}
$$
Indeed at three take the forward greedy basis, at two the
backward greedy basis, restricted to a least-dimensional
recurring rational subspace. At infinity use the forward
basis, differencing each coordinate after the first against
its immediate predecessor. The contribution with coefficient
$h$ is at most $-hL'$ by the rank integral of Packing (5).
The remaining log cost is $B$ plus at most $g$ times the
intervening gaps from $a$ through $E$, using nonnegativity
of each gap. All rational denominators are supported at two
and three and the cleared heights are $2^{O(n)}$. A linear
violation contradicts the Subspace Theorem as there. With
no remaining interval (4) is immediate.

Without a zero we get $L\le\lambda(E+d)+o(n)$. With a zero,
$$
 L\le a+\lambda(E-a)+o(n)
   \le\lambda E+(1-\lambda)hd/g+o(n).
$$
The latter right hand side dominates the former since $g\le h$.
Both contradict the retained margin in (1).
