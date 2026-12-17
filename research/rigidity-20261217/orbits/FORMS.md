# Simultaneous radical and gcd estimates for adaptive linear forms

**Proposed theorem with a conditional arithmetic input.** Assume the rational-point case of the truncated Vojta inequality in [Macro §4](../radicals/MACRO.md). We also use the simultaneous rank bound of [Tracks](../radicals/TRACKS.md), specifically with a countable set of anchors and one extra time-dependent unit. All logarithms are binary. These are written deductions, with no local verification of the external Vojta theorem.

## 1. A uniform conclusion at one date

Consider m columns of positive shortcut trajectories of length $\lfloor LH\rfloor$, for fixed $L>0$, with $H\to\infty$. These can start at unrelated dates. Suppose that for all columns j and all dates i in the interval
$$
          x_{j,i}=2^{h_j H+o(H)}\qquad (h_j>0).
$$
At the initial date impose the real separation of Tracks. For some fixed $a>0$,
$$
       |\textstyle\sum q_j x_{j,0}|\ge 2^{aH}
       \qquad (q\in\mathbb Z^m\setminus\{0\},\quad
                             \max |q_j|\le 2^{aH}).                 \tag{1}
$$
At each date i consider **all** integral affine forms in the column $x_i=(x_{j,i})_j$ with coefficient log maximum at most $\eta_H H$, for any $\eta_H\to0$. Discard constant forms. The coefficients may depend on the entire array and on i. Fix $\delta>0$.

**Theorem.** At all but at most $(\sum h_j+o(1))H$ dates the following hold simultaneously.

* Every such value $A$ is nonzero and $\log\operatorname{rad}(|A|)>\log |A|-\delta H$.
* For any two such forms not proportional as affine forms, their values satisfy $\log\gcd(|A|,|B|)<\delta H$.

Consequently the same dates give nearly the full radical on a product of any bounded number of pairwise nonproportional such forms, adjusting $\delta$ first. Indeed the total loss is at most the sum of the individual losses and the pairwise log gcds. This also leaves nearly the full log weight on primes dividing just one value to the first power, since multiplicities at least two cost at most twice the individual loss with multiplicity.

For $N/H\to\infty$ the exceptional count is $o(N)$ if the growth hypothesis is uniform through N and (1) holds at all but $o(N)$ window starts with a common a. Average the estimate over windows and then let L increase. The short-window theorem holds uniformly for families obeying fixed bounds of the indicated form, by passage to a subsequence of violating windows. In the long-window conclusion, for fixed tolerances one can replace $\eta_H$ by a sufficiently small positive constant and $o(N)$ by an arbitrarily small positive fraction. This follows by a diagonal contradiction.

The simultaneous qualification is substantial. The ordinary single-state estimate of [Marks](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/MARKS.md) instead controls the total cost at exceptional states, allowing arbitrary spread. [Rays](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/cycles/RAYS.md) studies distant paired columns of a narrow cycle. Here the condition is on a real linear combination at the initial date. We give one way to ensure it below.

## 2. Two consequences of Vojta at a generic column

Use the scaled field $\mathcal L$ and the field $k$ of normalized height zero from Macro. All statements about rational sequences are along a fixed nonprincipal ultrafilter. Use h for normalized projective height and $\lambda_\infty$ for the normalized real log. For a nonzero rational sequence A let $\rho(A)$ count its primes in either numerator or denominator with weight $(\log p)/H$ once, taking the ultralimit. For two such values let $g(A,B)$ count the log gcd of their reduced numerators, scaled in the same way. Changing a value by a factor in $k^*$ has no effect on these quantities.

Let $P=(1:P_1:\ldots:P_{r-1})$ have the indicated affine coordinates algebraically independent over k. Forms below are homogeneous in these r coordinates with coefficients in k. Assume $n\ge r\ge2$.

1. For $L_1,\ldots,L_n$ in general position, meaning every r are linearly independent, one has
$$
             (n-r)h(P)\le\sum_i \rho(L_i(P)).                     \tag{2}
$$
2. For n pairs $L_i,M_i$, each independent, suppose the $L_i$ are in general position. Then
$$
             \sum_i g(L_i(P),M_i(P))\le r(r-1)h(P).               \tag{3}
$$
In both statements assume the affine coordinates have reduced denominators with log $o(H)$. The case $r=2$ of (3) follows by inverting each two-by-two matrix, since the first coordinate is 1.

Here are details for the two geometric inequalities. Regard the finite tuple of coefficients of the forms as a rational sequence on its projective locus S over the rationals, taking the generic locus along the ultrafilter. This means we use the prime ideal of polynomials vanishing on this tuple in $\mathcal L$. Since P is independent over k, the full point is generic on $S\times\mathbb P^{r-1}$. Take a smooth projective resolution W dominating this product and realizing the additional maps or divisors below. The lifted sequence avoids every fixed proper closed subset along the ultrafilter, and its ample height is $O(H)$ by fixed rational formulas on a dense open. The discriminant term is zero for the rational samples. Thus the Vojta error tends to zero on our scale by letting its tolerance tend to zero after taking the limit. For the height conventions, see [Moving §3](https://github.com/GettysburgResearch/collatz/blob/bf3a79dc58091db7afa33a0eac20e9a4a4070137/research/further-20261216/states/MOVING.md).

We use that a divisor class on W effective on the generic fiber has nonnegative normalized height on this sequence. A rational section effective on the generic fiber has poles only over proper closed subsets of S. Pulling back a hypersurface on S of sufficiently large degree and multiplicities clears them, by normality. The extra height is zero after scaling since the coefficient height is $o(H)$. A class trivial on that fiber thus has normalized height zero. Write A for pullback of the projective hyperplane class on the second factor.

For (2) resolve the union of the moving hyperplanes as divisors on the product, with D its reduced simple normal crossings inverse image. This can be done without changing the generic fiber, since the hyperplanes there are in general position. On it $K_W+D$ restricts to $(n-r)A$. In the truncated count a prime contact costs at most one $\log p$. Except for a fixed finite set and primes of total log $o(H)$, contact implies that some $L_i(P)$ vanishes on reduction. Indeed work over a fixed open of S where all coefficients are regular and the hyperplanes have good position, spreading out the morphism and support containment away from a fixed finite set of primes. Leaving this open on reduction costs $o(H)$ by any fixed nonvanishing equation cutting out an excluded locus on the base. Primes dividing any reduced denominator of the affine coordinates likewise cost $o(H)$ in total. Elsewhere the first coordinate 1 ensures that the displayed vector already gives integral projective coordinates with at least one unit. This proves (2).

For (3), resolve all rational maps $[L_i:M_i]$ and principalize the base ideals. On the generic fiber write $E_i$ for the effective divisor of the pulled-back ideal of the codimension-two center $L_i=M_i=0$. Its class is $A-A_i$ there, with $A_i$ pullback of a point class by the i-th map. The relative canonical divisor of the birational map to $\mathbb P^{r-1}$ dominates each $E_i$. Indeed factor through the blowup of that individual smooth center. Its discrepancy is one times its exceptional divisor, and the further relative canonical divisor is effective by the Jacobian. At most $r-1$ of the $E_i$ can contain any one divisor, since their image would lie on as many corresponding first hyperplanes. Thus on the generic fiber
$$
      (r-1)(K_W+rA)-\sum_i(A-A_i)
                         \quad\text{is linearly equivalent to an effective divisor}.
$$
Apply rational Vojta on W with empty boundary, giving normalized $h_{K_W}\le0$. The resulting inequality bounds $\sum_i(h(P)-h([L_i(P):M_i(P)]))$ by $r(r-1)h(P)$. Each summand dominates the corresponding g since clearing all denominators costs $o(H)$ and the two real logs are at most $h(P)$ after scaling. This proves (3). If desired one can use any smooth very ample boundary in place of the empty one and cancel its height against the upper bound on its truncated count.

## 3. Pulling all the exceptional equations to one space

Use the normalized column Y of Tracks. At scaled time t this is a coordinatewise rescaling of the actual column by elements of $k^*$. We have
$$
     Y(t)=V_t Y(0)+b_t,\qquad
     Y(t)=a_{st}Y(s)+b_{st},\qquad
     a_{st}=V_t/V_s,\qquad h(a_{st}),h(b_{st,j})\le|t-s|.
$$
The additive terms here are vectors. In particular all Y coordinates have denominators of log $o(H)$. An additional displacement by $o(H)$ steps is an invertible affine change over k, coordinate by coordinate.

Fix an ultrafilter and take the compact set T of accumulation times of exceptional indices divided by H along this ultrafilter. Explicitly every neighborhood of a time in T contains an exceptional sample time on an ultrafilter-large set. At each such t choose actual witnesses with times tending to t, by taking neighborhoods shrinking sufficiently slowly. This gives a witness in affine forms over k at Y(t), with exact value in $\mathcal L$ from the actual integral samples. Ignore times when the coordinates of Y(t) are already dependent over k. On the rest no nonzero form can vanish. There are two kinds of witnesses.

* A single row with value A and $\rho(A)\le\lambda_\infty(A)-\delta$.
* A pair of independent rows with values A,B and $g(A,B)\ge\delta$.

Write a witness row as $(w,c)$ acting by $w\cdot Y(t)+c$. Its pullback, divided by the common scalar $V_t$, is
$$
                   \left(w,\frac{w\cdot b_t+c}{V_t}\right).       \tag{4}
$$
Let $W_t$ be the span over $\mathcal L$ of the one or two pulled rows. Set $e=(0,\ldots,0,1)$. We show that all the $W_t$ just selected apart from a countable exception are contained, each individually, in members of **one countable family** of subspaces avoiding e.

Work separately by witness kind. Start with any fixed subspace D of dimension r containing all the $W_t$ in a subcollection. If $e\notin D$, retain D. If $D$ is the line of e there are no such witnesses since constant forms were discarded. Otherwise suppose $e\in D$ and $r\ge2$. We will cover the subcollection by countably many subcollections of smaller dimension.

Fix any s in this subcollection. Choose n large enough that
$$
              n\delta>r(r-1)\max_j h_j+r\max_j h_j+1 .
$$
In some neighborhood of s it is impossible to select n times and one row in each $W_t$ in general position within D. For a pair we allow any nonzero linear combination with **rational constants** for the selected row. We give the proof.

If possible in arbitrarily small neighborhoods, express all the original rows as forms at Y(s), now **without** division by the common scalar. Each becomes
$$
                     (a_{st}w,\, w\cdot b_{st}+c).
$$
Their entries have normalized height tending to zero as the neighborhoods shrink. All the ranks, the general position and the containment of e in the combined span are preserved, since the same projective change from the initial column to Y(s) is used for every row. Their evaluations are the actual values from the witnesses. In the pair case use the chosen combination for the first row and one of the original rows for an independent second row. Clear the constant combination denominators to make its coefficients integers. The two resulting evaluations are integers and their gcd is still at least the original one.

We can therefore take **one configuration over k** at Y(s) with the stated conditions. To detail this limiting step, for each positive integer j choose a configuration sufficiently near s for all its entry heights to be below $1/(2j)$. On an ultrafilter-large set of sample indices the entry log heights are then at most $H/j$, all the specified ranks and integrality tests hold, and the required log losses are at least $(\delta-1/j)H$. At index l use witnesses for the largest admissible $j\le l$, making arbitrary choices if none. This j tends to infinity along the ultrafilter. All rank tests concern finitely many minors with fixed matrix sizes. The resulting rows have entries in k, the same ranks, and retain the required losses. The original subspace D need not survive this limiting operation. Only dimension r and the inclusion of e matter.

Take a k-basis for the resulting row span beginning with e, and use its evaluations on Y(s) as the projective point P of §2. The remaining $r-1$ evaluations are independent over k in the algebraic sense, since the linear parts of the remaining rows are linearly independent and Y(s) is algebraically independent. Also $h(P)\le\max h_j$. The n selected first rows are in general position in these coordinates. For single rows (2) gives
$$
             (n-r)h(P)\le n(h(P)-\delta),
$$
since their real logs are at most $h(P)$. For pairs (3) gives $n\delta\le r(r-1)h(P)$. Both are impossible.

In such a neighborhood take a maximal list of fewer than n selected first rows for which every subset of size at most r is independent. For every unselected time its entire $W_t$ must lie in the span of at most $r-1$ rows from this list. Indeed the excluded choices are a finite union of such spans. If none contains $W_t$, a rational combination avoids them all since the rational field is infinite. Include each selected time separately if its own $W_t$ has smaller dimension than r. When its dimension is r the time may instead be a singleton exception. Retain all these singleton exceptions separately. By second countability, countably many of the neighborhoods suffice. Induction gives the claimed countable cover **apart from countably many individual times**, which have measure zero.

## 4. What a subspace avoiding the constant means

A subspace avoiding e is a graph of a linear functional on its projection to the first m coordinates. Extend the functional to a row pairing with a vector z over $\mathcal L$. For any of the covered times, (4) yields a nontrivial equation
$$
             w\cdot Y(t)+c=V_t\, w\cdot(Y(0)+z).
$$
Only countably many z are required. Include their coordinates and $Y(0)$ in the fixed anchors of Tracks, and $V_t$ as the extra time-dependent unit. Every covered time now has rank deficit at least one. The same holds at any time discarded for algebraic dependence over k. The integral estimate of Tracks shows
$$
                    |T|\le\sum_j (h_j-\nu_3 X_j(0))\le\sum_j h_j,
$$
where vertical bars on T denote Lebesgue measure. This reasoning needs no measurable selection of witnesses. The final cover is by a measurable rank-defect locus and countably many points.

On an ultrafilter-large set all exceptional indices lie in any given open neighborhood of T after time normalization, by compactness. Outer approximation by finite unions of intervals gives the same bound on the limiting count divided by H. Choosing an ultrafilter on any putative violating subsequence completes the proof.

## 5. A setting where the separation is automatic

Use a **single** shortcut segment staying at heights $2^{hH+o(H)}$ for a fixed $h>0$. Take a fixed number of its shifts in a range of length $O(H)$, with pairwise distances at least $\epsilon H$ for fixed $\epsilon>0$. At any available common starting date, take the earliest column as reference X. Every column is $u_j X+b_j$ with $u_j=3^{q_j}2^{-d_j}$ for the shift $d_j$ from that reference and $\log^+|b_j|=o(H)$. Indeed all subsegment gains are $2^{o(H)}$ by taking ratios of heights and bounding the accumulated corrections. Thus $\lambda_\infty(u_j)=0$, while $\nu_2(u_j)=-\lim d_j/H$ are pairwise distinct.

By the classical three-place estimate in [Macro §2](../radicals/MACRO.md), a nonzero k-linear combination of the units has real log zero on scale H. Therefore the corresponding combination of the columns has real log h. This gives (1) uniformly, by contradiction along any sequence with $a\downarrow0$. In particular, for flat positive cycles with period much longer than H one may test **any fixed number of shifts on the bit-length scale**, then choose the linear forms after seeing the column. The estimate is uniform in the shifts in the sense of an exceptional count bound for each fixed list. It does not give a common exceptional set for all possible lists.

The real separation is not automatic for arbitrary lags. Even a one-step shift allows a small affine equation depending on the parity. To rule out a flat cycle by §1 one would have to force many of the exceptional arithmetic relations, or extend the conclusion into a regime where a relation is automatic. No such inference is made here.
