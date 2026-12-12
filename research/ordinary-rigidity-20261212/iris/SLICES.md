# A measure on changed bits with a bounded density in the grade direction

**Proposed written theorem.** This note strengthens the local measures in
[CAPACITY §4](../ramanujan/CAPACITY.md). Use the triangle coordinates of
[QUADRATIC §1](../altitude/QUADRATIC.md) and put
\[
  \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
                    w=v+\mu u,\qquad \beta=1/32 .
\]
On a row \(q\approx u+v\) and at bit position \(p\approx\gamma u\), the
coordinate w is \(q-p/2+O(1)\). In particular \(0<\beta<\mu<1/4\).

Consider a rectangle Q in the \((u,w)\) coordinates, of width T and
height \(\beta T\), written \((u_0,u_1)\times(w_0,w_1)\). Suppose Q
is in the open board, \(u_0\ge2T\), and satisfies one of the four
conditions in §1 below. For any fixed \(0<\alpha<1\) and all
sufficiently large T, there is a probability on the changed bits of
the board, supported within bounded distance of Q in these coordinates,
such that for all intervals I,J with lengths at least one
\[
 \boxed{\quad
  \Pr\{p/\gamma\in I,\ q-p/2\in J\}
     \ll_\alpha \min(1,|I|/T)^\alpha\min(1,|J|/T).
       \quad}                                                     \tag{1}
\]
Here a changed bit at position p on row q is a change between positions
p and \(p-1\) in \(\lfloor X3^q\rfloor\), including the leading
padding. The input is any \(1\le X<2\) as in QUADRATIC.

The exponent **one** on the second factor matters even when \(\alpha\)
is close to one. We first obtain a continuous measure on points outside
the open tiles. In particular, the projection onto w has a bounded
density at scale T. The main issue is that a lower area bound need not
give large horizontal sections at typical w. We use a density increment
at the edge of a triangle to obtain that stronger statement. A second
issue is what to do on exceptional horizontal sections when repeating
the construction. They will have a subdivision with one child and a
controlled cost in scale.

## 1. Rectangles and protection by an edge

Write a tile as
\[
      u<h,\qquad v<a,\qquad u+v>b,\qquad s=h+a-b>0.
\]
The full tile lies in \(v>0\), since \(b\ge h\). The open tiles
are disjoint in \(u>0\), even after completing them beyond the board.
At fixed w the horizontal interval of a tile is \((y(w),h)\), where
\[
 y(w)=\max\{(w-a)/\mu,\ (b-w)/(1-\mu)\}.
\]
Its positive length is a tent, with maximum s. Its two endpoints in w
are \(b-(1-\mu)h\) and \(a+\mu h\), and its peak is where \(y=h-s\).
The horizontal intervals of Q are of course cut down to \((u_0,u_1)\).

Call Q admissible if at least one condition in this table holds for
**every** tile meeting Q. The same condition must work for all of them.

| Type | Condition |
|---|---|
| normal | \(s\le T\) |
| protected at the left | \(b-a\ge u_0\) |
| protected from below in v | \(b-h\ge w_0-\mu u_1\) |
| protected from above in \(u+v\) | \(h+a\le w_1+(1-\mu)u_1\) |

The last three lower or upper bounds are exactly the supporting lines
of Q in the indicated directions. A rectangle just outside a long
edge of one tile is protected, provided the contact is well inside
that edge. Here and below margins by a large absolute multiple of the
new width suffice. More precisely, take any interval J of w values
of length \(\beta R\) along an edge of a tile. The following placements
give protection if Q' is in the board and the corresponding edge
points have distance at least \(100R\) from both endpoints of that
edge.

* At the right edge, use left endpoint h and width R in u.
* On \(v=a\), use right endpoint \((\inf J-a)/\mu\) and width R.
* On \(u+v=b\), use right endpoint \((b-\sup J)/(1-\mu)\) and width R.

In each case Q' has w interval J. In the first placement a meeting
tile reaching strictly to the other side of \(u=h\) has an open
slice on that line. Its upper v endpoint is fixed and its lower
endpoint rises by at most R when moving back from Q'. Hence some of
this slice lies in the interior of the protecting edge, impossible by
disjointness. Interchanging u and v proves the second placement,
since all points of Q' have v within \(2R\) of a. For the third,
write \(t=u+v\). At fixed t the slice of another tile in u is
\((t-a',h')\). On increasing t from Q' to b its left endpoint rises
by at most \(2R\), and the same argument applies. The primes here
denote parameters of the other tile. The overlaps used in these
arguments take place in \(u>0\).

Two useful elementary observations hold for any admissible Q.
We use absolute constants in the bounds.

* Put \(\sigma_i=\min(T,s_i)\) for tiles meeting Q. Then
  \(\sum_i\sigma_i^2\ll T^2\). Each such tile contains a triangle
  of side \(\sigma_i/4\) within distance \(O(\sigma_i)\) of its
  meeting point. This follows by shrinking toward that point by
  factor \(\sigma_i/(4s_i)\). These small triangles are disjoint
  and stay in \(u>0\).
* For \(0<e<1/10\), the w values where **one** tile covers more
  than \((1-e)T\) of the horizontal section have length \(O(eT)\).
  Only \(O(1)\) tiles can arise by the first observation. In the
  normal case the tent must be within \(eT\) of its peak. With
  protection at the left, \(y(w)\) must be within \(eT\) of its
  minimum. Either costs \(O(eT)\) per tile. In the third type in
  the table, the length is at most \((\mu+\beta)T/(1-\mu)\),
  by \(h-y\le (w-b+(1-\mu)h)/(1-\mu)\) and \(h>u_0\).
  In the last type it is at most \((1-\mu+\beta)T\), by taking
  the minimum of \(h-u_0\) and
  \((w_1+(1-\mu)u_1-w-(1-\mu)h)/\mu\).
  These two bounds are less than \(9T/10\).

## 2. The arithmetic input and an area gap

We give the uniformity details needed for subdivision. Retain tiles of
side at least L, positive. Consider the following packing condition
on all subrectangles of Q of width R and height at most \(4R\),
with \(L\le R\le T\). Within each, take tiles meeting it of sides
in \([L,R]\), and select any subcollection whose h coordinates are
separated by at least \(\rho L\). We require
\[
                           \sum_i s_i\le A R .                    \tag{2}
\]
Here A is a large absolute constant and \(0<\rho<1\) will be fixed
sufficiently small. We can also use axis-parallel boxes meeting Q
of widths and heights at most \(4R\) in this condition, when
needed. For any fixed \(\rho,\zeta>0\), (2) with \(L=\zeta T\)
holds for all sufficiently large T by QUADRATIC §2. Indeed a box of
these dimensions maps into a square of side \(10R\) in \((u,v)\)
and \(\rho L\ge\rho\zeta R\). We can take \(A=100\) for these boxes.
The eventual threshold may depend on \(\rho,\zeta\). The condition
on subrectangles is inherited by restriction to a smaller rectangle
with the same floor L.

We claim that for a suitable fixed \(\rho\), in **every** admissible Q
satisfying (2), the tiles of side at least L miss area at least
\(cT^2\), where c is independent of L. Here one can take any finite
family of these triangles disjoint in \(u>0\) with Q in \(u,v>0\)
and \(u_0\ge 2T\). No integrality condition beyond (2) is used.
This abstract form will let us choose smaller and smaller L without
an exchange of asymptotic limits.

First include those retained tiles with \(s\ge\beta T/10\), called
large here. They miss area at least \(c_0T^2\) for some absolute
\(c_0>0\). To check this, normalize lengths by T and translate Q
to a fixed box. Their number is bounded by §1. The inequalities
cutting out their intersections with Q have three fixed outward
normals. Pass to a subsequence where all offsets converge in the
extended real line. Areas of intersections and unions converge by
bounded convergence away from finitely many limiting lines, and
interiors of the limiting polygons are disjoint. A cover up to null
sets by these polygons would force one to cover Q up to null sets.
Indeed an interior segment of an edge separating two positive areas
would require another polygon with the opposite outward normal.
More explicitly, if a positive-area polygon fails to cover Q, choose
an interior point of one of its edges in the open box away from
intersections with all noncoincident limiting lines. Immediately
across the edge another polygon would have to occupy an open half
neighborhood. The list of normals contains no opposite pair. A
single polygon covering Q is excluded by the second observation of
§1, which gives a uniform upper bound strictly below the whole
area for every individual polygon. This proves the claim about the
large tiles.

There is consequently a set of u of length at least \(c' T\) on
which the vertical w gap from these large tiles is at least
\(c'T\). Delete neighborhoods of radius \(\eta T\) around their h
coordinates, with \(\eta>0\) so small that at least half this set
remains. For the other retained tiles use h bins of width \(\rho L\).
For each occupied bin g, let \(H_g\) denote its left endpoint and
\(S_g\) the largest side in the bin. Applying (2) to representatives
in even and odd bins gives \(\sum_g S_g\le2AT\). A bin can be active
at u only in \([H_g-S_g,H_g+\rho L]\). Discard u in more than M
such intervals and u within \(2\theta S_g\) of any \(H_g\).
For sufficiently large M and small \(\theta\), both absolute, a set
of length \(\gg T\) remains. Fix \(\rho<\theta/10\).

On these u, insert the active bins in decreasing order of
\(d_g=H_g-u\), which is at least \(\theta S_g\). The vertical gap
after inserting a bin is bounded below by a fixed positive multiple
of the gap before inserting it. To see this use v on the section,
a translate of w. Each interval already included and each new one
persists as u increases by any amount less than
\(\min(d_g,\eta T)\). Their tops remain fixed and their bottoms move
down at speed one. For n intervals in the section this gives gap
at least \((n-1)\min(d_g,\eta T)\), by the argument of
QUADRATIC §3, since the full tiles stay disjoint beyond Q.
For \(n\ge2\) this is at least a fixed multiple of the newly covered
length, which is at most \(n S_g\). For just one interval after a
nonempty insertion the new length is at most \(\beta T/10\).
There are at most M insertions. Integration over the retained u
proves the claimed area gap.

## 3. Most horizontal lines have a gap independent of the floor

Continue with the abstract hypothesis of §2. For any fixed
\(\delta>0\) there is \(c_\delta>0\) such that except on a fraction
\(\delta\) of the w interval, the length uncovered on a horizontal
line by the retained tiles is at least \(c_\delta T\). Both constants
are independent of L.

Here are details of the density increment. In any sequence of such
instances let W be a measurable subset of the w interval, allowed to
vary with the instance. Write
\[
  D=\left|\{(u,w)\in Q:w\in W,\ (u,w)
                     \text{ outside the retained tiles}\}\right|.
\]
Take \(d_*\) the supremum of possible limiting densities
\(|W|/(\beta T)\) on sequences with \(D=o(T^2)\). The assertion is
exactly \(d_*=0\). If \(d_*>0\), choose a sequence attaining the
supremum by a diagonal choice. Let \(P_i\) be the intersection of
Q with the i-th retained tile. The gap in §2 implies
\[
        \sum_i\iint_{P_i}(1_W(w)-d_*)\,du\,dw
                          \ge c d_* T^2-o(T^2).
\]
Since \(\sum_i\sigma_i^2\ll T^2\) and \(|P_i|\ll\sigma_i^2\),
some fixed \(\lambda>0\) gives a set of indices with
\(\sum_i\sigma_i^2\gg T^2\) for which
\[
            \iint_{P_i}(1_W(w)-d_*)\,du\,dw
                                  \ge\lambda\sigma_i^2.           \tag{3}
\]
Constants in the remainder of this section may depend on \(d_*\).

For each such i there is an admissible subrectangle \(Q_i'\) of Q,
of width \(R_i\asymp\sigma_i\), whose w interval \(J_i\) has W
density at least \(d_*+\lambda'\), for fixed \(\lambda'>0\).
The feature we need is that it can be placed **outside** the tile
with exactly that w interval. To verify this, put \(\sigma=\sigma_i\)
and take a small fixed \(e>0\). The horizontal length
\[
        l(w)=\big(\min(h,u_1)-\max(y(w),u_0)\big)_+
\]
is bounded by \(\sigma\), supported on an interval of length at
most \(\sigma\) within the w interval of Q, and has bounded slopes
there. Discard w within \(10e\sigma\) of the two ends or the peak
of the uncut tent, and those with \(l(w)\le 10e\sigma\). The
integral cost is \(O(e\sigma^2)\). If \(h>u_1-e\sigma\), discard
also those with \(y(w)<u_0+e\sigma\). For the latter w a single
tile covers length \(>T-2e\sigma\), so their length is
\(O(e\sigma)\) by §1. In particular the extra cost is still
\(O(e\sigma^2)\).

The remaining set has a bounded number of interval components.
When \(h\le u_1-e\sigma\), each component has the right edge inside
Q at distance at least \(e\sigma\) from its vertical boundaries.
Otherwise the moving edge \(y(w)\) is inside at that distance, and
one of its two linear formulas applies on the component. Divide into
intervals of length \(\kappa\sigma\) for a fixed sufficiently small
\(\kappa\ll e\beta\), losing at most \(O(\kappa\sigma^2)\) on
remainders. Each full interval permits one of the three placements
of §1 inside Q with \(R=\kappa\sigma/\beta\), by the margins just
arranged. In applying §1, distances on a sloping edge are bounded
below by a fixed multiple of distances in w. The bounds on \(l(w)\)
and its slopes show that if every full interval had W density
\(\le d_*+\lambda'\), the integral in (3) would be at most
\(O(e+\kappa+\lambda')\sigma^2\). Choosing these constants small
in order gives the claimed interval and rectangle.

It remains to check that the error D does not get magnified by
choosing these much smaller rectangles. Each \(Q_i'\) lies inside
a box of width and height \(O(\sigma_i)\) also containing the
disjoint small triangle of §1 for that i. These boxes have
multiplicity function N with \(\int N^2\ll T^2\). Indeed for each
one the sum of the areas of all meeting boxes of no greater size
is \(O(\sigma_i^2)\), by packing their small triangles in a constant
enlargement. Sum this estimate over i to count all intersections.
Cauchy–Schwarz now bounds the sum of uncovered W areas in the
\(Q_i'\) by \(O(T\sqrt D)=o(T^2)\). Yet their areas sum to
\(\gg T^2\). Some choice in each instance therefore has uncovered
W area \(o(R_i^2)\). The subrectangles inherit (2) with the same L,
including when \(R_i<L\) since then the hypothesis is empty.
Passing to a subsequence gives an allowed limiting density strictly
larger than \(d_*\), impossible. This proves the horizontal gap.

## 4. Subdivisions on both good and exceptional lines

Return to actual run tiles. At each sufficiently large admissible
rectangle, use dyadic subdivisions in w. The many-child rule also
uses a dyadic grid in u. A single child may be shifted in u. A
horizontal child above an interval J in w will have width
\(t=|J|/\beta\). Child rectangles for a given J have disjoint
interiors. We prove the following rules for any small fixed
\(\delta>0\), with \(k_0\) arbitrarily large.

1. There is an integer \(k\in[k_0,k_1]\) with \(k_1\) fixed in
   terms of \(k_0,\delta\). On all but a fraction \(\delta\) of
   the dyadic w bands at level k there are at least
   \(c'_{\delta}2^k\) normal children of width \(2^{-k}T\).
2. On the exceptional bands we can refine in w until there is at
   least one admissible child. Include the option of terminating
   by choosing one uncovered point at that w when the scale is
   bounded. With normalized Lebesgue measure on the **whole**
   w interval the probability of needing more than \(k+j\)
   levels, \(j\ge0\), is \(\ll 2^{-j}\) with an absolute constant.

For the first rule use the grid of widths \(t=T2^{-l}\) and discard
all grid boxes meeting tiles of size at least t. The excess over the
actual covered area is at most
\[
                   C t\sum_{i:s_i\ge t}\sigma_i ,
\]
where only tiles meeting Q count. This follows by bounding the
perimeter of each clipped polygon, including the area cost \(O(t^2)\)
at its corners. The excess summed over all dyadic widths is
\(O(T^2)\) by §1. Choose \(k_1\) sufficiently large to make the
excess on some level k less than
\(\delta\beta c_{\delta/2}T^2/8\). At the smallest width tested the
condition (2) holds for large T. Thus §3 applies at every level
tested. At level k, except on at most a \(\delta\) fraction of w,
at least \(c_{\delta/2}T/2\) of the width remains in undiscarded
boxes. This width is constant across each band, as required.

We next prove the second rule. The following local sum bound is
useful. Fix any point on a w line of Q and a box around it of width
and height \(O(R)\), with \(0<R\le T\). At scale R use any fixed
finite list \(t_l=R2^{-l}\), \(1\le l\le K\), where K may be as
large a fixed number as needed. Let \(n_l\) count the tiles of
side at least \(t_l\) meeting Q within this box and at a w distance
at most \(t_l\) of the given w line. Then
\[
                     \sum_{l=1}^K t_l n_l\ll R                    \tag{4}
\]
as soon as R is sufficiently large in terms of K. The implied
constant does not depend on K. For sides above R this follows by
local packing, giving \(O(1)\) tiles. We use the bound for boxes of
width and height at most \(2R\). For smaller sides form h bins
as in §2 with \(L=R2^{-K}\) and apply QUADRATIC §2 on this local
scale. In any fixed bin, tiles of sides between s and \(2s\) with
\(s\ge L\) contributing to (4) all lie within distance \(O(s)\)
of the bin at the specified w. Indeed their vertical projection
has length equal to their side. There are only \(O(1)\) such tiles
by disjointness. Summing the sides over dyadic ranges in the bin
costs \(O(S_g)\). Each tile contributes at most twice its side to
the left of (4). This proves (4), since \(\sum S_g\ll R\) by (2)
on that local scale. All packing here takes place near Q in
\(u>0\).

Consider now a w where no single tile covers length more than
\((1-e)T\), for \(0<e\le1/20\) dyadic. Put \(R=eT/8\).
Take the strip in u from \(u_0+R\) to \(u_0+2R\).
Use (4) around this strip, choosing K an absolute constant large
enough that for some \(t=t_l\) we have
\[
                         t n_l<10^{-5}R .
\]
We may require \(l\ge 10\) by increasing K. Let J be the dyadic w
band of height \(\beta t\) containing w. If a tile with horizontal
interval at w of length at least \(1000t\) meets the strip at w,
its right edge h is between \(u_0+R\) and \(u_1-R\). Otherwise it
would cover more than \((1-e)T\). Its w distances from both ends
of that edge exceed \(100t\), since \(\mu>1/5\). The right-edge
placement in §1 gives a protected child over J.

If there is no such tile, each of the \(n_l\) tiles can obstruct at
most \(O(t)\) horizontal length in the strip over J, with bound
\(1010t\). Indeed its left endpoint has speed at most \(1/\mu<5\),
and the right endpoint is fixed, so a tile missed at w costs at
most \(5t\) inside the strip. Enlarge the obstructed intervals by t
on both sides. A whole interval of width t avoiding them exists
by the choice of l, giving a normal child. This proves existence
at a level at most \(\log_2(1/e)+3+K\), whenever R exceeds the
fixed threshold of (4).

On an exceptional band of rule 1, test for one admissible child over
the whole band, refining it into dyadic halves when none exists.
If the width drops below an absolute constant large enough to
allow the preceding test at all larger R, terminate instead. The
choice may be made band by band since existence over the whole
band depends only on the band. Use the preceding argument with
\(e=2^{-k-j+3+K}\) when this is at most \(1/20\). Its tested levels
are between k and \(k+j\) when \(j\ge K\), and the bounded-width
termination convention handles the case of small R. Thus failure
to have stopped by \(k+j\) is confined to the near-full lines of
§1, of probability \(O(2^{-j})\). The finitely many smaller j are
absorbed in the absolute constant.

At any terminal rectangle we may choose a point on each horizontal
line outside **all** open tiles. In fact the open disjoint intervals
cannot cover a connected open segment unless a single one covers it.
The latter w values are null by §1. For bounded-width termination
after refinements without a child, choose a point on the original
parent's line by this same argument. All choices can be made
measurably by using endpoints of the finitely many intervals, or
the midpoint if there are none.

## 5. Controlling the mass on a horizontal interval

Fix \(0<\alpha<1\). Choose \(\delta<(1-\alpha)/4\), then
\(k_0\) sufficiently large. Repeat §4 while the current width is
above a fixed threshold \(T_0\), chosen to validate both rules.
Draw w uniformly in the first rectangle once and for all. At each
step take the band containing w, and select uniformly among the
assigned horizontal children over that band, independently of the
history given the current rectangle and band. On an exceptional
band use only one child at its eventual level. Treat termination
on that band as a single child. Conditionally on the history of
rectangles and bands so far, w is uniform in its current interval,
since the horizontal selection probabilities are constant on a band.

For one such step let g be the number of dyadic levels used, H the
number of horizontal choices and
\[
                       Z=\log_2 H-\alpha g .
\]
On a nonexceptional band \(Z\ge(1-\alpha)k+\log_2 c'_\delta\).
Otherwise \(Z=-\alpha g\). By the second rule of §4, the conditional
mean of \(g-k\) over all bands is bounded absolutely. It follows
that the conditional mean of Z is at least one, by increasing
\(k_0\). The conditional exponential moments of \(|Z|\) at some
fixed positive argument are bounded uniformly since \(k\le k_1\)
and the excess has geometric tails. Taylor's formula now gives
\(\mathbb E(2^{-\lambda Z}\mid\text{history})\le1\) for a fixed
\(\lambda>0\) small enough.

The product of these factors is a nonnegative supermartingale.
By stopping at the first crossing, with probability at least
\(1/2\) one has \(\sum Z\ge-C\) on every prefix of the choices,
for a fixed C. There are finitely many steps at any initial width.
Keep only these paths. For **fixed w**, the original probability
of each retained prefix in its horizontal choices is at most
\[
                           2^C (r/T)^\alpha,                      \tag{5}
\]
where r is the current width. This follows by multiplying the
reciprocal choice counts. At bounded-width termination with no
actual child, use \(r=2^{-g}\) times the parent width as in Z.
The selected point is still inside that parent.

Here is a check on subdivisions that can go down by a large factor.
For an interval of length d, \(T_0\le d<T\), stop a path at the
first width at most d. At fixed w the parents of these first
crossings are pairwise incomparable, since every horizontal choice
in a parent uses the same next width. Their horizontal intervals
are disjoint up to endpoints and have width greater than d. Thus
at most three meeting the given interval need to be considered.
Each has at most \(2^{k_1}\) children, since exceptional refinements
have only one. Apply (5) to these children, also in the case of
termination without a child. Hence the mass of retained paths in
the given interval at fixed w is \(O_\alpha((d/T)^\alpha)\).
For \(1\le d<T_0\) just enlarge it. Integrating over w and
normalizing the retained mass to one gives the rectangle estimate
of (1) on the continuous points in \((u,w)\).

## 6. Moving to changed bits

For any chosen uncovered point take \(q=\lfloor u+v\rfloor\).
There is a changed bit within a bounded distance of \(\gamma u\)
in that row. Indeed in [TRIANGLES §2](TRIANGLES.md) a run
discards at most \(2/\gamma\) at its upper end in u and at most
\(1/\gamma\) at its lower end. The lower endpoint then increases
by at most one before the next integer row. If u is farther than
five from all run boundaries, the resulting open tile includes the
point. The bottom of the row is far away and the top is included
as a boundary, so this argument allows v arbitrarily close to zero.
Since \(w=(u+v)-\gamma u/2\), moving to such a bit changes both
displayed coordinates in (1) by \(O(1)\). Enlarge the two test
intervals to absorb this move. This completes the proof of (1).

This is a written geometric and probabilistic proof. It uses the
same external arithmetic input as QUADRATIC and gives no effective
threshold for T. Its consequence for additive displacements is in
[LOGCAPACITY](LOGCAPACITY.md).
