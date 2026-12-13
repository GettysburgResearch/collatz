# Separating escape and cycles with the same sparse matrix

**Proposed proof.** The first [cutoff determinant](README.md) has a
nonzero boundary term even for the standard basin. Here is a different
comparison eliminating that term entirely. The construction takes
the internal edges on the first N vertices. Its entries require
one parity test per row. There is no feedback, enumeration of words,
inspection of cycles, or choice of launch in constructing the matrix.

The key point is to retain exactly the same diagonal kernel masses on
every open tree to within a relative $O(1/N)$, while deleting all
kernels on cyclic components. At the same time the nonzero singular
values have polynomial separation from zero. This gives two independent
bounds needed in a trace comparison, independently of the heights and
lengths of excursions. This note does not prove that either limiting
exceptional mass is zero.

## 1. Construction and theorem

Use the positive integer shortcut map $T(2u)=u$, $T(2u+1)=3u+2$.
Take $N\ge2$ and write $D=\operatorname{diag}(1,2,\ldots,N)$.
The rows of $B(q)$ are $e_1^t$ and
$$
      x(x e_x^t -q y e_y^t),\qquad
      2\le x\le N,\quad y=T(x)\le N .
$$
Thus the edge out of 1 has been replaced by a pin. For $u\ge0$ set
$$
 Z_N(q,u)=
 \frac{\det(I+N^6 B(q)^tB(q)+uD^{-2})}
      {\det(I+N^6 B(q)^tB(q))},\qquad
 L_N(q)=\left.\frac{\partial}{\partial u}\log Z_N(q,u)\right|_{u=0}.
$$
The only two parameters used are $q=1$ and $q_N=1-1/N^2$.
All entries and both observations at rational u are rational.

A component of the infinite ordinary graph identifies two starts if
their forward paths meet, possibly at unequal times. For any nonempty
set S of positive integers define
$$
                     r(S)=\frac{\sum_{x\in S}x^{-4}}{\sum_{x\in S}x^{-2}} .
$$
Let $\mathcal E$ be the set of escaping components and $\mathcal C$
the set of **whole basins** of cycles other than $1,2$. Then
$$
 \begin{aligned}
 Z_N(q_N,u)&\longrightarrow\prod_{E\in\mathcal E}(1+u r(E)),\\
 Z_N(1,u)&\longrightarrow\prod_{S\in\mathcal E\cup\mathcal C}(1+u r(S)),\\
 L_N(q_N)&\longrightarrow\sum_{E\in\mathcal E} r(E),\\
 L_N(1)-L_N(q_N)&\longrightarrow\sum_{C\in\mathcal C} r(C).
 \end{aligned}                                                     \tag{1}
$$
The product limits hold locally uniformly for complex u. One
positive parameter u suffices. For example convergence of the
untwisted ratio to one, even on a subsequence, would prove Collatz.
An additional component of minimum m has contribution at least
$1/(2m^3)$ to the appropriate limiting trace, since
$\sum_{j\ge m}j^{-2}\le2/m$. An arbitrarily small positive limit
is therefore significant.

The two matrix parameters approach each other. Replacing
$N^6$ by a fixed regularization generally loses the separation.
Below we give quantitative singular value bounds using paths and
a separate finite argument showing the critical scale of the twist.

## 2. Uniform estimates for the two matrices

Use Euclidean norms. Put $h_x=xv_x$ and $b=B(q)v$.
Along any simple directed segment, including a closing edge if needed,
$$
  |h_x-q^j h_{T^j x}|\le
  \sum_{0\le i<j}\frac{|b_{T^ix}|}{T^ix}
  \le\sqrt{2}\|b\|                                               \tag{2}
$$
by Cauchy–Schwarz. Here $b_z$ means the row at source z. We only
use segments with distinct departing vertices and $0\le q\le1$.
The last bound is global since $\sum n^{-2}<2$.

In a component with no cycle, all forward paths end at the same
terminal vertex r. It is either the pin 1 or a vertex whose edge
leaves the interval. Write $d(x)$ for distance to r. In the latter
case subtract the kernel vector $k_x=q^{d(x)}h_r/x$ on this tree.
In the pinned component subtract zero and use $|h_1|\le\|b\|$.
In a cyclic component at $q=1$ choose any one vertex on the cycle
as r and subtract $h_r/x$. In all these cases the remaining
coordinates have magnitude at most $(1+\sqrt2)\|b\|/x$.
All subtractions together form a single kernel vector. In particular
$$
            \operatorname{dist}(v,\ker B(1))\le4\|B(1)v\|.         \tag{3}
$$

At $q=q_N$ a cycle of length p satisfies $1-q^p\ge N^{-2}$.
Apply (2) for a whole lap at r, then from any other vertex to r.
Now the entire component has zero kernel and
$|h_x|\le\sqrt2(1+N^2)\|b\|$. Combining all components gives
$$
         \operatorname{dist}(v,\ker B(q_N))\le4N^2\|B(q_N)v\|.    \tag{4}
$$
Thus for $R(q)=(I+N^6 B(q)^t B(q))^{-1}$ and $P(q)$ the orthogonal
projection onto the kernel,
$$
  0\le R(1)-P(1)\le16N^{-6} I,\qquad
  0\le R(q_N)-P(q_N)\le16N^{-2} I.                               \tag{5}
$$
Nothing here assumes that a path entering the top range comes back.

## 3. Identifying the full trace and its roots

The trace in question is $\operatorname{Tr}(D^{-1}R(q)D^{-1})$.
The determinant quotient is $\det(I+uD^{-1}R(q)D^{-1})$ by
cyclic permutation of factors. Replacing R by P changes the
compressed matrix by a positive matrix of trace at most $32/N^2$
at either parameter. This controls the determinants on every bounded
u-set. Indeed order the eigenvalues decreasingly, apply the
min-max principle, and telescope the products, using the bound
$\exp(2|u|)$ on every intervening partial product.

At $q=1$ each component S except the pinned one contributes
one nonzero eigenvalue $r(S)$ to the compressed projection,
by the normalized kernel vector proportional to $1/x$ on S.
At $q_N$ the only contributions come from the unpinned open trees.
The corresponding eigenvalue is
$$
        \frac{\sum_{x\in S} q_N^{2d(x)} x^{-4}}
             {\sum_{x\in S} q_N^{2d(x)} x^{-2}}.
$$
It differs from $r(S)$ by at most $O(1/N)r(S)$ uniformly since
$d(x)<N$ and $q_N^{2N}=1-O(1/N)$. No tree-size estimate is
needed. The sum of all $r(S)$ is below two since
$r(S)\le 1/(\min S)^2$ and the minima are distinct.

Index the contributions by their minimum, padding with zero.
Each minimum eventually ceases to contribute, or belongs to
a true component of that minimum. Indeed, whether any two fixed
integers are in the same component stabilizes, since a joining
uses a finite path. The deletion of the edge out of 1 does not
change connectedness for $N\ge2$, since the reverse edge remains.
For a true minimum the finite components increase to its whole
component. A cycle if present is eventually included, and no
finite component of an escaping integer can contain a cycle.
Dominated convergence on the minima, with bound $m^{-2}$ and
summable tail, proves (1). The error bounds (5) only concern
the replacement by the **finite** kernels. Convergence of
fixed minima need not have a known uniform rate.

## 4. Why the regularization exponent matters

More generally use $a_N\to\infty$ in place of $N^6$ and
$q=1-\delta_N$, where $0<\delta_N<1$ and $N\delta_N\to0$.
The proof gives (1) whenever $a_N\delta_N^2\to\infty$.
Conversely, if an extra cycle exists and $a_N\delta_N^2$
stays bounded along some subsequence, the contribution of
that component to the twisted trace stays bounded below by
a positive constant there. This is true even when the
finite basin grows without bound.

In fact at each cutoff containing the cycle, take h equal to
one on it and $q^{d(x)}$ on the attached trees at distance d
from the cycle. Set v equal to $h_x/x$ there and zero on other
components. On this vector all rows vanish except at cycle
sources, where they equal $\delta_N x$. Therefore
$$
  \langle v,(I+a_N B(q)^t B(q))v\rangle
           \le 2+a_N\delta_N^2\sum_{x\ \text{on cycle}}x^2 .
$$
For any fixed vertex y on this cycle, Cauchy–Schwarz applied
with this positive matrix and its inverse gives
$$
     y^{-2} R(q)_{yy}\ge
     \frac{y^{-4}}{2+a_N\delta_N^2\sum_{x\ \text{on cycle}}x^2}.
$$
This explains why simply approaching the same matrix at a fixed
power is insufficient. The comparison removes the analytic
ambiguity from all nonzero modes and distinguishes the two
possible kinds of counterexample, but it leaves the zero modes
of the actual arithmetic matrices to be controlled.

## Exact checks and scope

Run `python -OB check_gram.py` here. At six cutoffs through 34 the
script compared the trace and determinant ratio at $u=1$ with the
finite projection formulas and the bounds in (5). The 44 comparisons
use rational elimination, including control matrices with an extra
loop, an extra two-cycle, a pinned tree or an open chain. Those graphs
are controls only. The estimates and the limit above are written
arguments. No asymptotic statement follows from the sample values.

## 5. Counting components when either kind may be infinite

For $u>0$ let $A_N(q,u)=u\,\partial_u\log Z_N(q,u)$. This is a
rational expression in q and u. With the order of limits as written,
$$
 \begin{aligned}
 \#\mathcal E&=\lim_{u\to\infty}\lim_{N\to\infty} A_N(q_N,u),\\
 \#\mathcal C&=\lim_{u\to\infty}\lim_{N\to\infty}
                          (A_N(1,u)-A_N(q_N,u)).
 \end{aligned}                                                   \tag{6}
$$
Either answer can be infinite, including the first when the second
is finite. Indeed at fixed positive u local uniform convergence in
(1) allows differentiation, and the limit products have no zero there.
The difference cancels the escaping terms **at finite u**, leaving
$\sum_{C\in\mathcal C}u r(C)/(1+u r(C))$. The first expression gives
the same formula on $\mathcal E$. Each summand increases to one,
so apply monotone convergence. Taking the u limit first in either
finite positive definite matrix would just give N, losing the
separation.

There is an additional one-limit formula when only the cycles
are of interest. With $R$ as in §2,
$$
              \#\mathcal C=\lim_{N\to\infty}
                       \operatorname{Tr}(R(1)-R(q_N)).
$$
Indeed the uncompressed kernel dimension difference equals the
number of extra cycles contained in the finite interval, since
the open trees each cancel one dimension. By (5) the absolute
trace error is at most $16N^{-5}+16/N$. In particular rounding
the rational trace recovers the exact finite count for $N\ge33$.
This does not give an upper bound for future cutoffs.
