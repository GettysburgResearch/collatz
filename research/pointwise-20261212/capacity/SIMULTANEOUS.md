# Simultaneous slices and inverse moments of the displacement

**Proposed written theorems, source-qualified.** Take a Haar binary input x,
the shortcut map $T(2u)=u,\ T(2u+1)=3u+2$, odd counts $Q_n(x)$ through n
steps, and
$$
    H(h)=\lim_{n\to\infty}\mathbb E|Q_n(x+h)-Q_n(x)|.
$$
Here $\gamma=\log_2 3,\ \mu=1-\gamma/2$. For each fixed $C_0<\infty$
and $0<r<2$, uniformly in positive integers $g\le 2^{C_0 M}$, we obtain
$$
 \boxed{\quad
 \frac1M\sum_{M\le j\le2M}
   \left(\frac{\sqrt M}{\min_{a,b\ge0,\ a+2b=j} H(g2^a3^b)}\right)^r
                          \ll_{r,C_0}1 .\quad}                      \tag{1}
$$
The minimum ranges over integers. In particular the number of j
with even one of these displacements below $M^{1/2-\sigma}$ in H
is $O_{r,C_0}(M^{1-r\sigma})$ for $\sigma>0$. This result allows
g of exponential size. [TOWERS](TOWERS.md) has a sharp constant
and an independence assertion outside an exceptional set for
$\log g=o(M)$.

The new input is geometric. In the powers-of-three array of PR 230
we show that a typical horizontal line supports a distribution on
binary changes with exponent $\alpha$ and a random constant having
**all moments below $1/\alpha$**. Two nearby lines cannot both be
almost completely filled by very small gaps in the changes.
The argument uses **different affine bases at the three places** in
the Subspace Theorem. Independence of all the rational centers would
be too strong an assumption.

The proof uses the board construction and local packing from
[QUADRATIC §§1–2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md),
geometry from
[SLICES §§1,4,6](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md),
and the probabilistic estimate of [TOWERS §1](TOWERS.md) from PR 230's
joint excursion kernel. We specify the exact uses below.

## 1. Board and statement of the slice bound

Use the board for $X\in[1,2)$ with as many rows as needed.
Write $w=v+\mu u$. Its changes come from consecutive differing
binary digits at positions P and $P-1$ in row z of $X3^z$.
A change has coordinates $(P/\gamma,z-P/2)$ in the $(u,w)$ system.
The open tiles in $(u,v)$ are
$$
        u<h_i,\qquad v<a_i,\qquad u+v>b_i,\qquad
                         s_i=h_i+a_i-b_i>0 .
$$
They are disjoint in $u>0$, and $b_i\ge h_i$. A point of the working
board outside their union is within an absolute distance of a change,
as in SLICES §6. Use the admissible rectangles $Q=I\times J$ of SLICES §1
in $(u,w)$, $|I|=T,\ |J|=\beta T,\ \beta=1/32$, with left coordinate
at least $2T$ and the board margins of that paper. In particular
protection by $v=0$ is allowed.

For every $0<\alpha<1$ there is a measurable family of laws on changes
for almost every $w\in J$ with
$$
 \begin{gathered}
 P/\gamma\in I+[-C,C],\qquad |z-P/2-w|\le C,\\
 \Pr_w(P\in B)\le K(w)\min(1,|B|/T)^\alpha\qquad(|B|\ge1),\\
 \boxed{\quad \frac1{|J|}\int_J K(w)^q\,dw\ll_{\alpha,q}1
                                \qquad(0<q<1/\alpha).\quad}        \tag{2}
 \end{gathered}
$$
Here $K\ge1$ and C is absolute. One may choose a different family
for each q. Equivalently take the smallest possible K, since there
are finitely many choices of the available support sets as w varies,
and the best constant on each simplex of laws is attained.

## 2. A simultaneous budget for several groups of tiles

Fix an upper bound N on the list length and numbers $\eta,\rho>0$.
For all sufficiently large T the following holds for any list of
at most N tiles meeting Q. There is a matroid of affine independence
on the list in which every sublist with h coordinates separated by
at least $\rho T$ is independent. Its bases satisfy
$$
 \max_B\sum_{i\in B}h_i+\max_B\sum_{i\in B}a_i-\min_B\sum_{i\in B} b_i
    \le \max_i h_i+\max_i a_i-\min_i b_i+\eta T .                 \tag{3}
$$
One may lower any of $h_i,a_i,-b_i$ on **both sides** of (3), retaining
the separation condition on the original h. For this version use
the lowered numbers throughout the estimate. We impose the lowering
in advance, without needing one matroid to work simultaneously
for all choices.

Suppose the assertion fails along a sequence $T\to\infty$ with a
fixed number of entries. Use the centers $Z_i\in\mathbb Z[1/3]$ of
QUADRATIC, with
$$
    |Z_i-X|\le 3^{-a_i},\qquad
    |Z_i|_2=2^{-c_*}3^{-h_i},\qquad |Z_i|_3\le3^{b_i}.
$$
Here $c_*$ is common, either 1 or 2. For the rest of this paragraph
the parameters in the bounds are the original ones. Stabilize the
finite separation tests and, by diagonal extraction over rational
coefficients, every fixed rational affine relation on the centers.
Take the affine matroid over $\mathbb Q$ of the resulting sequences
modulo eventual equality. A fixed relation on any separated sublist
is impossible by the unique least two-adic valuation. If the rank is
one, (3) holds. Otherwise the differences relative to one member of
a fixed basis give $d=\operatorname{rank}-1$ coordinates. All basis
changes for differences are fixed rational invertible matrices for
sufficiently late terms of the sequence.

At infinity choose a basis maximizing the sum of the (possibly
lowered) a, at two a basis maximizing summed h, at three one
minimizing summed b. At each place take the d differences of the
basis entries to the one with highest local weight ($a,h,-b$
respectively). Pass to fixed bases and anchors. These are independent
linear forms at each place. By the triangle inequality at infinity
and the ultrametric inequalities at two and three, the product of
the absolute values of the forms is at most $2^d 3^{-\eta T}$
if (3) fails. Indeed the three omitted weights sum to at most the
three global maxima. To bound height, multiply all coordinates by
$3^{\max b_i}2^{-\min(\gamma h_i+c_*)}$ using the **original**
parameters. The vector is integral and has height at most
$2\cdot 3^{\max b_i-\min h_i-\min a_i}\le 2\cdot 3^{O(T)}$
because every tile meets Q. The product is unchanged. Removing the
common gcd cannot increase it. The rational Subspace Theorem
in the form used in [ERASURE_PROJECTIONS](../sums/ERASURE_PROJECTIONS.md)
now gives a fixed nonzero rational relation on a subsequence.
In dimension one the product formula alone gives a contradiction.
Bounded primitive vectors also cannot have product tending to zero
without a zero form. The relation contradicts stabilization and the
choice of basis. This proves (3).

### Two lines cannot both be filled by tiny tiles

Use units of T, translating Q to $[0,1]\times[0,\beta]$ with the
corresponding translation of h, a and b. The budget is invariant
since the three weight translations sum to zero. Take two horizontal
segments over the same u interval $[c,c+3D]$, on lines $w_1<w_2$
with $D=w_2-w_1$. On each line take a list of tiles meeting its
segment with $s\le D/100$. Require h separation within each list,
as in (3), with no cross-list separation. The two lists are disjoint
since each tile projects onto an interval of length s in w.
Then
$$
              \sum_{\text{both lists}}s_i\le 4.03 D+\eta .         \tag{4}
$$
Indeed $h\le c+3D+D/100$, $a\le w_2-\mu c+D/100$,
$b\ge w_1+(1-\mu)c-D/100$. The right side of (3) after scaling
is at most the right side of (4). Every second-list a exceeds
every first-list a by at least $(1-3\mu-1/100)D>D/100$.
Extend list one to a basis B using some members of list two.
Extend list two to a basis C using some members of list one.
Both extensions are possible by the separation test.
Use B for h and $-b$, C for a. The increase in the sum of a on
passing from B to C pays for the sides of all missing second-list
members, since exactly that many first-list members are dropped.
This proves (4). The finite comparison is checked in
[TwoSlices.lean](TwoSlices.lean).

## 3. Limits of exceptional sets of lines are countable

Continue in the rescaled rectangle. Fix $\alpha<\alpha'<1$ and
a positive integer $k_0$. Partition Q into dyadic boxes at depth k
of width $t=2^{-k}$ and height $\beta t$. Each w band has $2^k$
such boxes. A box is available if its interior meets no tile
of side at least t. It is then a normal admissible child.
Call the band rich if at least $2^{\alpha' k}$ boxes are available.
Let $F_K$ be the union of the closed bands at depth K with no rich
ancestor at levels $k_0,\ldots,K$, including the band itself.
All lengths of tiles in this section are rescaled by T.

Take a sequence $K\to\infty$, choosing T sufficiently large at
each K to have the following properties.

* Apply (3) at $\rho=2^{-2K}$, $\eta=2^{-K}$,
  $N=\lceil 10\cdot 2^{2K}\rceil$.
* Use the local estimate SLICES §4 (4) down to $2^{-K}$. At any
  horizontal line, if $n_k$ counts tiles meeting Q, of side at
  least $t=2^{-k}$ reaching within t of the line in w, then
  $\sum_{k=1}^K 2^{-k} n_k\ll1$ uniformly.

Every Hausdorff limit F of nonempty $F_K$, after the extractions
below, is **at most countable**. First, for each $w\in F$ choose
$w_K\in F_K$ tending to it. On this line the union of tiles with
$s\ge 2^{-K}$ covers length $1-o(1)$ in $[0,1]$. Indeed choose
$K/2\le k\le K$ with $t n_k=O(1/K)$. Only a length at most
$t^{1-\alpha'}$ belongs to available boxes in its nonrich band.
A tile meeting any of the other boxes has horizontal section
$(y_i(w),h_i)$, when nonempty, with
$$
        y_i(w)=\max\{(w-a_i)/\mu,(b_i-w)/(1-\mu)\}.
$$
The left endpoint is Lipschitz, the right one fixed. Consequently
the union of boxes lost to that tile costs at most $O(t)$ in
excess of its actual length at $w_K$, even when its section is empty.
Summing gives the assertion, also at band endpoints by using a
band witnessing membership.

Order the tiles meeting Q by decreasing $\min(1,s_i)$. The area
estimate $\sum_i\min(1,s_i)^2\ll1$ of SLICES §1 bounds the number
of tiles above any fixed size. Pass to a subsequence so the
parameters of each fixed index converge in the extended reals,
padding by empty tiles as needed. In doing so we may cap h at 2,
a at 2, and $-b$ at 2 in the translated coordinates, retaining
the entire intersection with Q and all limiting sections there.
The opposite bounds follow from meeting Q. Use original sides
to order the tiles. Call the nonempty open limiting intervals
on the line w within $(0,1)$ the visible intervals. They have
disjoint interiors by continuity of their endpoints. We consider
separately the two ways the coverage on $w_K$ can occur.

### Full length of visible intervals

Only countably many w can have total visible length one.
A single tile covering the entire section occurs on a null
set consisting of at most one level per tile. Indeed SLICES §1
bounds the length of levels on which one tile covers more than
$1-e$ by $O(e)$, also in the limit by continuity. The levels of
full coverage for one tile are an interval by convexity.
Two visible intervals covering to full length have to touch.
Equality of a constant right endpoint and the maximum of two
affine functions of nonzero slopes is possible on at most two
levels per pair.

Otherwise choose a visible interval strictly between two others.
Its two endpoints lie in $(0,1)$. Choose a visible predecessor
somewhere on its left, with right endpoint $h_0$. Consider a
finite selection from the predecessor through the chosen interval,
inclusive, in horizontal order. Use the actual **unclipped**
left endpoints $y_i$ in the capped tile formulas, even for the
first interval. The right endpoints in the selection are distinct
and interior. Thus their original h coordinates are separated
for this fixed selection at large K. Applying (3) with caps
and passing to the limit gives
$$
           \sum_i (h_i+a_i-b_i)\le h_{\rm last}
                                          +\max_i a_i-\min_i b_i.
$$
Set $E_i=a_i-w+\mu y_i\ge0$ and $G_i=w+(1-\mu)y_i-b_i\ge0$.
Their minimum is zero. Subtracting horizontal lengths gives
$$
 \sum_i(E_i+G_i)
  \le L_{\rm gaps}
     +\max_i(E_i-\mu(y_i-y_0))
     +\max_i(G_i-(1-\mu)(y_i-y_0)),
$$
where $L_{\rm gaps}$ is the total length between consecutive
selected intervals. On the right each maximum is at most its
corresponding sum minus the smaller of the last term before
the penalty and the penalty for the last index. For example,
if the maximum for E uses the last index, the entire penalty
is lost, and otherwise $E_{\rm last}$ is omitted. By full length
coverage we can make $L_{\rm gaps}$ arbitrarily small, keeping
the first and last intervals fixed. Since $y_{\rm last}>y_0$,
both $E_{\rm last},G_{\rm last}$ must vanish. The two affine
functions defining that left endpoint agree at just one level.
This proves countability in this case.

### Positive residual length

For every remaining w in F, the set $R_w\subset(0,1)$ outside all
open visible intervals has positive measure. By the density
theorem, there is a positive-measure subset $B_w\subset R_w$
and an integer $m_w$ such that every interval centered at a point
of $B_w$ of length below $1/m_w$ lies in $(0,1)$ and has at least
$99/100$ of its length in $R_w$. We can require B measurable by
testing rational lengths. If uncountably many w remained, we could
fix $m_w=m$ and $|B_w|\ge 1/m$ on an uncountable subset, enlarging
m if needed. Restrict to a vertical interval of length $<1/(4m)$.
Some two distinct levels in it have $B_{w_1},B_{w_2}$ intersecting,
by the finite measure of $(0,1)$. Write $D=w_2-w_1>0$,
interchanging the labels as needed. At a common point center an
interval of length $3D$.

On the two approximating lines $w_{1,K},w_{2,K}$ use the concentric
interval of length $3D_K$, $D_K=w_{2,K}-w_{1,K}$. The tiles with
$s>D_K/100$ cover length at most $0.03D+o(1)$ there on each line,
since there are only boundedly many, and their sections converge
to visible intervals or sets of length zero. The coverage proved
at the start of §3 leaves at least $2.97D-o(1)$ per line to tiles
with $2^{-K}\le s\le D_K/100$. Discard sections of length smaller
than $2^{-2K}$ inside the interval, at cost $O(2^{-K})$ by the
bound on $n_K$. The remaining h coordinates on each line are
separated by $2^{-2K}$ since the sections are disjoint. There are
at most $2^{2K}$ per line. Their total sides over both lines are
therefore at least $5.94D-o(1)$, contradicting (4).
This proves the asserted countability. All uses of the Subspace
Theorem were at fixed finite list lengths before letting K grow.

## 4. Subdivision with an inverse moment

We give the details of the stopping rule because mere small
Lebesgue measure of bad levels would give a much weaker moment.
Fix $\lambda>0,\ \tau>0$ satisfying
$$
       \lambda\alpha+\tau<1,\qquad
                      \lambda(\alpha'-\alpha)>\tau .               \tag{5}
$$
At a rectangle Q, use a partition into dyadic w bands, each
carrying H choices of disjoint horizontal child intervals of
width $2^{-l}T$ over a band at depth l, or one terminal choice
at bounded width as in SLICES. All actual children are admissible.
We can arrange, with uniform vertical measure on the parent, that
$$
         \mathbb E\,2^{-\lambda(\log_2 H-\alpha l)+\tau l}\le1.     \tag{6}
$$
This is required only above a fixed threshold in T.

We use a fallback from SLICES §4. On **any** depth-g band we
can obtain a single child by further dyadic refinement, with
terminal points allowed below bounded widths. For $j\ge K_0$
the unconditional fraction of the parent in this band needing
more than $g+j$ levels is $O(2^{-g-j})$, with absolute constants.
For clarity, in the strip proof there take $e=2^{-g-j+3+K_0}$
and strip width $eT/8$. Except when one tile covers length more
than $(1-e)T$, there is a child at one of the depths from g through
$g+j$ for $j\ge K_0$ (enlarge the initial lower bound on g for
$e\le1/20$). The bad length is $O(e)$ in normalized units by
SLICES §1. If the strip is too small for that proof, allow
termination once the width drops below a sufficiently large
absolute constant. The exceptional levels for terminal points are
null as in SLICES §4. In particular the contribution to (6)
from this band is at most
$$
                    C_{\lambda,\tau} 2^{-g(1-\lambda\alpha-\tau)}. \tag{7}
$$

Take $k_0$ large enough that the first rich band encountered
after or at $k_0$ costs at most $1/3$ pointwise in (6).
If the assertion fails on arbitrarily large Q, choose a sequence
as in §3 on which it fails, and a subsequence with $F_K$ converging
in the Hausdorff metric to F. An empty $F_K$ would already give
the desired partition. Since F is compact countable, for any
$\epsilon>0$ cover it by the relative interior of a finite union
of dyadic bands with
$$
                   \sum_{\rm bands} 2^{-g(1-\lambda\alpha-\tau)}
                                                          <\epsilon .
$$
Indeed surround each point by one or two neighboring bands of
sufficiently fine depth to give a summable cost, then use compactness.
All sufficiently late $F_K$ lie in this cover. On the maximal
covering bands use the fallback unless a rich ancestor has already
been chosen. Elsewhere use the first rich band. This is a dyadic
partition up to endpoints because the bands are nested or disjoint.
Equations (5) and (7) give a cost at most $1/3+C_{\lambda,\tau}\epsilon$,
a contradiction. This proves (6).

Iterate, picking among H children uniformly. Given the past rectangles
and bands, w remains uniform in the current band. Hence the product
of the factors in (6) is a nonnegative supermartingale. Let A be
the maximum, including zero, of the cumulative deficits
$\alpha l-\log_2 H$. Then
$$
                        \Pr(A\ge a)\le 2^{-\lambda a}\qquad(a>0).
$$
At each fixed w let $K_0(w)$ be the smallest $2^a$, using integer
$a\ge0$, such that at least half the conditional probability in
the horizontal choices has $A\le a$. It has all moments of orders
below $\lambda$, uniformly in Q, by Markov's inequality on the
discarded mass and the preceding tail estimate.

Keep only those choices with $A\le a$ and normalize. Each prefix
at width t now has mass at most $2 K_0(w)(t/T)^\alpha$. For an
interval of length $d\ge1$, stop paths at the first width at
most d. The preceding parent intervals of width greater than d
are disjoint in their interiors, since all choices at fixed w
from a given parent have the same width. At most a bounded
number of them meet the test interval. Their prefix mass alone
is insufficient if a step shrinks a great deal. For a rich step
our available boxes may occupy only a small fraction. However
all rich steps can be taken at depths bounded by a **fixed** K
depending on (5). Indeed if no such K and T threshold exist, take
the contradicting sequence for increasing K as above, using
fallback bands only up to that K before their single-child
refinements. The finite cover above works for all sufficiently
large K in this sequence. Thus a rich parent at this crossing
has width at most $2^K d$. A fallback parent has just one
child, of width at most d, and we use its prefix mass. At
termination below the fixed T threshold one may use the final
prefix bound with the threshold as an additional constant for
$d\ge1$. Choosing an uncovered point there is possible off a null
set by SLICES §1. Moving points to changes as in SLICES §6 only
enlarges test intervals by a bounded amount. This proves (2),
since for any $q<1/\alpha$ we may choose $\lambda>q$ with
$\lambda\alpha<1$ and then take $\tau>0$ small.

## 5. The inverse moment on integer shifts

Fix $0<r<2$, choose $1/2<\alpha<1$ so $r\alpha<1$, and take
$q=r$ in (2). Let $d=\lfloor\log_2 g\rfloor$, $X=2^{-d}g$.
For every j define $w_j=(d+j)/2$. Use a bounded number of
rectangles of width $T=M/100$ with vertical intervals
$J=[c,c+\beta T]$, covering all bands
$J_j=[w_j-\sqrt M,w_j+\sqrt M]$ by their middle halves, each
band contained in one of these halves. Use the horizontal
interval $[c/\mu-T,c/\mu]$. These rectangles are protected
from below by $b_i-h_i\ge0$, lie in the board with the required
left margin, and use at most $O_{C_0}(M)$ rows.
Assign each j to one rectangle and put
$$
     L_j=\left(\frac2{|J_j|}\int_{J_j}K(w)^r\,dw\right)^{1/r}.
$$
Then $\sum_j L_j^r\ll M$ by (2) and bounded overlap after
normalization, since the centers have spacing $1/2$.

Use any $a+2b=j$ and $h=g2^a3^b$. Take w uniformly on the subset
of $J_j$ with $K(w)\le L_j$, of measure at least $|J_j|/2$.
Draw a change $(P,z)$ by (2) and put $l=P+a+d,\ u=z-b$. Then
$$
 l\asymp_{C_0} M,\qquad u-l/2=z-P/2-w_j=O(\sqrt M),
 \qquad
      2^{-l}3^u h = 2^{-P}3^z X .
$$
Since digits P and $P-1$ differ, the last expression has distance
at least $1/2$ from the even integers. Also for intervals of
length at least one,
$$
 \Pr(l\in A,\ u-l/2\in B)
   \ll L_j \min(1,|A|/M)^\alpha\min(1,|B|/\sqrt M).
$$
This follows by conditioning first on w, noting that the second
event requires $w-w_j$ within a bounded enlargement of B.

Use the estimate of TOWERS §1 at scale M. In integrating its
kernel (4), the contribution per coefficient on
$1+l-s\asymp R$ is at most
$$
           C L_j R^{-1}(R/M)^\alpha(R/M)^{1/2}.
$$
The dyadic sum is $O(L_j/M)$ since $\alpha>1/2$. Thus
$H(h)\gg \sqrt M/L_j$. The same $L_j$ works for every splitting,
which proves (1).

## Scope and dependencies

The finite comparisons in [TwoSlices.lean](TwoSlices.lean) cover
the exchange of two lists and the loss away from a tile peak.
The Subspace Theorem, extraction of the limiting lines, subdivision
and stochastic arguments are written proofs. There is no effective
onset in this argument. A moment below two on a family of shifts
does not imply the sharp order at every shift, and the input x
in the stochastic test is Haar throughout.
