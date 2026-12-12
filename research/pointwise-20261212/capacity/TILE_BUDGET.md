# A sharp side budget without separation of right edges

**Proposed written theorem.** We consider the powers-of-three board
of [PR 230, QUADRATIC §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md).
Use its coordinates and completed open tiles
$$
       u<h_i,\quad v<a_i,\quad u+v>b_i,\qquad
                  s_i=h_i+a_i-b_i>0 ,
$$
with $b_i\ge h_i$, pairwise disjoint in $u>0$. One can decrease
any of the $a_i$ in advance, keeping $s_i>0$. We use the decreased
parameters in all the following inequalities.

Fix $\eta,\delta>0$, $C<\infty$. Let $T\to\infty$ and take **any**
list of tiles with $h_i\ge \delta T$, $s_i\ge\delta T$ and
$$
  \max h_i+\max a_i-\min b_i\le CT.
$$
Uniformly over every real seed on the board, every board length
and all such choices,
$$
 \boxed{\qquad \sum_i s_i\le \max h_i+\max a_i-\min b_i+\eta T .\qquad}     \tag{1}
$$
In particular arbitrarily close or identical h coordinates are allowed.
The restriction to $h_i\ge\delta T$ simply ensures that we see
the vertical sections near the right edges in the scaling limit.
There is no effective onset in this result.

The idea is to use the basis bound of
[Simultaneous §2](SIMULTANEOUS.md) on the **space of relations**.
Every relation has at least two terms at the least limiting
two-adic order. At that same right edge the limiting vertical
intervals have disjoint interiors. Thus when the coordinate functionals
of the relation space are scanned in opposite vertical orders, their
two sets of pivots must interlace in a useful direction.

## 1. Proof of (1)

Suppose there is a counterexample sequence. The h and a coordinate
ranges are $\le CT$, as are the sides. Each listed tile contains a
disjoint open triangle of side $\delta T/2$ in $u>0$, by taking
a subtriangle near $(h_i,a_i)$. All lie in a box of dimensions
$O_C(T)$, so we may fix a finite list length N on a subsequence.
Translate h by $-\min h_i$, a by $-\min a_i$, and b by the sum
of these translations. Scale the coordinates by $1/T$ and pass
to a subsequence with finite limits $H_i,A_i,B_i$ respectively.
For b this follows from $b_i=h_i+a_i-s_i$.

In the argument of Simultaneous §2, stabilize all fixed rational
affine relations on the original centers $Z_i$. Let
$$
  K=\{c\in\mathbb Q^N:\quad
     \sum_i c_i=0,\quad \textstyle\sum_i c_i Z_i=0
                                      \text{ eventually}\}.
$$
Here and below a relation always has fixed coefficients. For every
nonzero vector in K the smallest H in its support occurs at least
twice. Indeed the two-adic orders are $\gamma h_i+c_*$ for
$\gamma=\log_2 3$ and a common $c_*$, so a unique smallest
limiting H among those terms gives a unique smallest actual
valuation in the relation for all sufficiently large T.

We use the following limit form of Simultaneous (3). For a real
weight vector w let $m(w)$ be the maximum basis weight in the
affine matroid of the centers with stabilized relations K. Then
$$
       m(H)+m(A)+m(-B)\le \max H_i+\max A_i-\min B_i.             \tag{2}
$$
For clarity the same proof works with the normalization here.
At infinity, two and three take respectively bases maximizing
$A,H,-B$, and take differences to the entry of each basis
of largest local weight. They give independent fixed rational
linear forms at each place on any fixed difference basis. In
dimension $d=N-\dim K-1>0$ the product of all these absolute
values at the three places would be $\le 3^{-cT}$ for some
$c>0$ if (2) failed, using QUADRATIC (3) and the triangle inequality.
Using the decreased a only weakens the bound at infinity.
Multiply the vector of differences by
$3^{\max b_i}2^{-\min(\gamma h_i+c_*)}$. Its coordinates
are integral of size at most
$2\cdot 3^{\max b_i-\min h_i-\min a_i}\le 2\cdot3^{2CT}$
and the product is unchanged. As in the cited proof the rational
Subspace Theorem, or the product formula for $d=1$, contradicts
stabilization and the choice of basis. Removing the common gcd
can only decrease the product. The case $d=0$ gives (2) directly.

For any weight w let $d(w)$ denote the minimum sum of its entries
over index sets whose coordinate functionals form a basis on K.
Complementation of bases gives
$$
                 d(w)=\sum_i w_i-m(w).
$$
Indeed the restriction to those coordinates is bijective
exactly when the complementary set has the right size and
supports no relation. We prove
$$
                    d(H)+d(A)+d(-B)\le0.                           \tag{3}
$$

Filter K by requiring its coordinates to vanish on successively
more groups of equal H, starting at the smallest H. On the group
at value H let U be the space of coordinate projections of relations
vanishing on all earlier groups. No vector of U has support of
size one, by the valuation test. For each group select indices
whose coordinate functionals form a basis on U. The union gives
a basis on K. The selected coordinates detect any nonzero relation
by its earliest group, and their numbers sum to $\dim K$ by
successive kernels and images. We may use different selections
for each weight.

Within a group order the intervals $(B_i-H,A_i)$ vertically.
Their interiors are disjoint. Otherwise by taking a vertical
section a sufficiently small positive constant times T to the
left of the smaller actual right edge, with that constant below
$\delta$, we would have an overlap in $u>0$. Thus for indices
$i<j$ in this order,
$$
                         H+A_i-B_j\le0.                            \tag{4}
$$
Let $d=\dim U$. Take greedy coordinate bases by scanning the
indices from the left and from the right respectively, writing
both in increasing order as $l_1,\dots,l_d$ and $r_1,\dots,r_d$.
Then $l_k<r_k$ for every k. Indeed strictly to the left of
$l_k$ the coordinate rank is $k-1$. Deleting $l_k$ still leaves
rank d since no vector of U is supported on that singleton.
Strictly to its right the rank is therefore at least $d-k+1$,
forcing $r_k>l_k$.

Use the left basis for A, the right basis for $-B$ and either
for H. Their combined weight is nonpositive by (4), summed
over k. Taking the union across groups proves (3). Now (2)
gives $\sum_i(H_i+A_i-B_i)\le\max H_i+\max A_i-\min B_i$,
a contradiction. This proves (1).

## 2. Exponential integral over rays from the bottom edge

This consequence gives a quantitative bound for the amount of
logarithmic time spent inside long runs. Put
$\mu=1-(\log_2 3)/2$ and draw the ray
$$
           (u,v)=(x-y,\mu y),\qquad y>0.
$$
For a tile i write
$$
 T_i(x)=\int_0^\infty
       1_{\{x-y<h_i,\ \mu y<a_i,\ x-(1-\mu)y>b_i\}}\,\frac{dy}{y}.
$$
The definition allows negative u when using this upper bound.
Uniformly under the conditions for (1), for all sufficiently
large T depending on $\delta,C$,
$$
             \int_{\mathbb R}\Big(\exp(\tfrac12\sum_i T_i(x))-1\Big)dx
                                  \ll \sum_i s_i .                 \tag{5}
$$
The implied constant is **absolute**, independent even of
$\delta,C$.

To prove (5), put $z_i=b_i-h_i\ge0$. The support lies in
$$
          I_i=(h_i+z_i/\mu,\ h_i+a_i/\mu).
$$
At a fixed y the x interval has length $(\mu y-z_i)_+$ for
$y<a_i/\mu$, so $\int T_i\le s_i$. At a fixed x in $I_i$ the
y range is
$$
         x-h_i < y < \min\{a_i/\mu,(x-b_i)/(1-\mu)\}.
$$
The ratio of the upper to the lower bound has maximum
$(1-\mu s_i/a_i)^{-1}$, at the switch of the two formulas.
Consequently, by convexity on $[0,1]$,
$$
  0\le g_i(x):=e^{T_i(x)/2}-1
       \le L s_i/a_i,\qquad L=(1-\mu)^{-1/2}-1<1/8,
       \qquad \int g_i\le s_i .
$$
For the integral use $e^{t/2}-1\le t$ in the indicated range.
The numerical bounds $1/5<\mu<17/81$ follow by integer powers.

Order the tiles by increasing h, breaking ties arbitrarily.
Expand the left side of (5) by the first selected index in
$\prod_i(1+g_i)-1$. In the term for i, keep only later j
whose support meets $I_i$. They have $h_j\in[h_i,h_i+a_i/\mu]$
and $z_j<a_i$. Decrease each such $a_j$ to
$\min(a_j,2a_i)$. This preserves its contribution on $I_i$,
since
$$
       \mu y<\mu(x-b_j)/(1-\mu)\le a_i/(1-\mu)<2a_i .
$$
The new sides $s'_j$ are still at least $\delta T$, since
every side actually clipped stays above $a_i\ge\delta T$.
Thus (1) with $\eta=\delta/2$ gives
$$
                       \sum_{j} s'_j\le (1/\mu+2+1/2)a_i .
$$
All subsequent lists are also sublists with decreased a of
the original, so the threshold in (1) works at every step.

Induct on the number of tiles with bound $16\sum s_i$ in (5).
For term i the integral is at most
$$
      s_i+(L s_i/a_i)16\sum_j s'_j
       \le s_i\big(1+16\cdot(1/8)\cdot(15/2)\big)=16s_i,
$$
using the induction hypothesis on the clipped later list.
Summing proves (5).

In particular, in a window of x length T with $x>3T$, the
integral of $\exp(\frac12\sum_i T_i)$ **restricted to**
$rT\le y\le T$ and tiles of side $\ge rT$ is $O(T)$
for every fixed $0<r<1/2$, with absolute constant and onset
depending on r. Indeed keep only tiles meeting these rays.
Then $h_i$ is inside the window extended T to the left,
$z_i<\mu T$, and we can decrease $a_i$ to at most $2T$
without changing the restricted integral or losing the floor.
Use (1) and (5). The same estimate holds when only part of
the indicated y interval contributes for each tile.

This is a written argument. The sharp packing concerns a floor
which is an arbitrarily small **fixed** fraction of the scale.
It does not supply a single threshold uniform down to unit sides.

[TileBudget.lean](TileBudget.lean) checks the strict pivot comparison
from coordinate detection and the greedy vanishing hypotheses, its
weight consequence, and the numerical bounds and induction constants
for the ray integral. The matroid and Subspace Theorem arguments,
ray parametrization and integration are written proofs.
