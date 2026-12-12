# A power bound for all the later grade changes

**Proposed written theorem.** Use an arbitrary nonempty union B of
escaping components, with any separate integer grade origins in its
components. Use the definitions of [the signed current](Symbolic63Defect.md).
Thus \(g\) increases by one at an odd departure, S is the next-odd
map, and on odd members of B
\[
 w(x)=W_{d(x)}(x)/H_x,\quad d(x)=\lfloor (\log_2 x)/200\rfloor,
 \quad J(y)=w(y)-\sum_{Sx=y}w(x),\quad u_x=x/H_x.
\]
Write \(m(x)=\min_{t\ge0} T^tx\),
\(M_j=\min\{x\in B:g(x)\ge j\}\) and
\[
 P_g(v)=\sum_{\substack{x\in B\text{ odd}\\g(x)=g,\ u_x\le v}}w(x).
\]
In a subscript g denotes a grade value. Each estimate below is uniform
over the choices of B, the grade origins and the integer j.

For every fixed \(A\ge0\),
\[
 \begin{aligned}
   \sum_{\substack{y\in B\text{ odd}\\m(y)\ge M}}
                     (1+\log y)^A |J(y)|&\ll_A M^{-0.0608}
                           \qquad(M\ge1),\\
   P_j(1)&\ll M_j^{-0.0608},\qquad
   \sum_{\substack{x\in B\\g(x)=j}}\frac1x\ll M_j^{-0.061},\\
   \sum_{g\ge j}\ \sup_{v\in\mathbb R}|P_{g+1}(v)-P_g(v)|
                          &\ll M_j^{-0.053}.
 \end{aligned} \tag{1}
\]
In particular the first estimate applies simultaneously to **all**
grades at least j with \(M=M_j\). The third line sums the full
changes in the distribution functions, including all moves in the
normalized coordinate and the differences in total mass.

For comparison, fix a single component containing an odd unit
\(y_0\), choose its grade zero there, and put \(y_i=S^iy_0\).
Let \(D(y)\) be the natural density of the positive starts that
visit y, and \(D_\infty=\lim_i D(y_i)\). For \(j\ge0\),
\[
 \sum_{i>j}\frac{i-j}{y_i}
  \ \ll\ \sum_{g\ge j}P_g(1)
  \ \ll\ M_j^{-0.053}+\sum_{g\ge j}(D_\infty-D(y_g)).                \tag{2}
\]
Inequalities here allow infinite values. The sum of masses in the
middle differs from the sum of changes in (1). We have no general
finiteness theorem for that middle sum. In particular finiteness
would require \(\sum_i i/y_i<\infty\) on an escape.

## First-landing comparison on a cut

An antichain of odd states is a set in which no forward S-path can
visit two members. We only consider nonrepeating paths. The whole
of any one odd grade is an antichain. Write
\[
 E(M)=\{x\in B:m(x)\ge M\}.
\]
By [the barrier estimate, (2)](../arithmetic/BARRIER.md),
\[
                \#(E(M)\cap[1,X])\ll X M^{-\alpha},
                       \qquad \alpha=0.061 .                      \tag{3}
\]
We use the stated written result with its external inputs. For a
finite antichain of odd units \(\mathcal A\subset E(M)\) (unit means
prime to three), each \(a\in\mathcal A\) has \(\gg X/a\) odd
ancestors in \((X/4,X]\) whose first odd landing at or below a is a,
for all sufficiently large X by
[Weaver, Paper 12, Theorem 14](https://rstation.ai/problems/collatz/papers/12).
The thresholds a may differ. The sets are disjoint by the antichain
condition, and all these ancestors belong to \(E(M)\). Indeed any
intermediate shortcut value before the landing is at least a, since
the skipped even steps are decreasing. Hence
\[
                       \sum_{a\in\mathcal A}1/a\ll M^{-\alpha}.
                                                                    \tag{4}
\]
This also holds for infinite antichains, by taking all finite
subsets. For the unweighted grade sum in (1), odd nonunits y are
sent injectively to odd units \(4y+1\) with the same successor, hence
the same grade. This costs at most a constant since \(4y+1\le5y\).
Every state of grade j has minimum at least \(M_j\). The sum over
even parts costs one geometric series.

Here is a version with variable depths. For each target y of an odd
antichain in \(E(M)\) choose any integer
\(0\le k(y)\le (\log_2 y)/200\). Require that a target with depth
zero be a unit. Then
\[
                   \sum_y W_{k(y)}(y)/H_y\ll M^{-\beta},\qquad
   \beta=\alpha\left(1-\frac{\log_2(3/2)}{200}\right)>0.0608.         \tag{5}
\]
To see this, use the exact expansion
\[
                 W_k(y)/H_y=\sum_{S^k z=y}1/H_z                     \tag{6}
\]
from the parent recursion. All these z are mutually incomparable,
even across the different depths. A path through two would have
to reach the same target, so both depths would agree and it would
reach that target twice. For a nonunit z we have positive depth,
and can use \(4z+1\) in its place. Its next odd value is the same,
so it still lies in the expanded antichain. This substitution costs
at most two in multiplicity.

Write \(\omega=(\log_2(3/2))/200\). Each odd v between z and y,
including both ends, satisfies
\[
               K v\ge H_v \ge (2/3)^{k(y)} H_y\ge y^{1-\omega}.
\]
The even states between successive odd states are at least as large
as the following odd state. All states after y are at least M, so
both z and its substitute have minimum at least \(M^{1-\omega}/K\).
Apply (4) at this floor, adjusting the constant for floors smaller
than one. This proves (5). For the stated weight the zero-depth
nonunits are confined to \(y<2^{200}\), a finite set which only
arises for bounded M. This proves the second estimate of (1) for
\(P_j(1)\) as well.

## The absolute defect over an entire tail

For \(L\ge\max(2,\log_2 M)\) we have
\[
        \sum_{y\in E(M)\text{ odd},\ y\le 2^L}w(y)
                         \ll (1+L)M^{-\beta}.                       \tag{7}
\]
The targets need no longer form an antichain. In (6) a given z can
now occur for at most two depths. Indeed
\(S^n z\le 2^n z\), so if \(k_2>k_1\) and
\(d(S^{k_i}z)=k_i\) for both i, then
\(k_2-k_1\le 1+(k_2-k_1)/200\). As before, z has minimum at least
\(M^{1-\omega}/K\). For \(z\le 2^{2L}\), (3) summed over octaves
therefore gives (7). Larger z require the gap sum to exceed L,
because \(z\le 2^{G_1+\cdots+G_k}y\). By the geometric moment
bound in [the current calculation](Symbolic63Defect.md) these
contribute at most
\[
 \sum_{y\le 2^L} y^{-1}\,2^{-L/2}
        (3(1+\sqrt2))^{L/200}\ll(1+L)2^{-L/3}
\]
even without the minimum condition. This fits in (7).

For the incoming weights \(w(x)\) with \(Sx=y\) the part
\(x\le2^{2L}\) is bounded by (7) with \(2L\) and floor \(M/2\),
since \(y\le 2x\). A larger x requires \(a(x)>L\) and
\(x=(2^{a(x)} y-1)/3\gg 2^{a(x)}y\). The estimate
\(w(x)\le x^{-1+\delta}\) with \(\delta=(\log_2 3)/200\)
bounds the remaining sum by \(O(2^{-(1-2\delta)L})\). Thus
\[
 \sum_{y\in E(M)\text{ odd},\ y\le 2^L}
             (1+\log y)^A |J(y)|\ll_A(1+L)^{A+1}M^{-\beta}.
\]
For the complementary range the [absolute estimate (1)](Symbolic63Defect.md)
gives \(O_{A,D}((1+L)^{-D})\) for every D. Taking
\(L=M^\epsilon\) for sufficiently small fixed \(\epsilon>0\)
depending on A and then choosing D large proves the first part
of (1). The bounded initial range of M is absorbed using that same
absolute estimate.

## Adding the changes of distribution function

Write \(F_g(v)\) for the sum of weights of odd x in grade g with
\(u_x\le v<u_{Sx}\). Directly from conservation with error J,
\[
 P_{g+1}(v)-P_g(v)
   =\sum_{\substack{y\in B\text{ odd}\\g(y)=g+1,\ u_y\le v}}
                       J(y)-F_g(v).
\]
All sums here are absolutely convergent by the preceding estimates.
The absolute total of the J terms at grades above j has already been
bounded. For the other terms use the label
\((\text{component},g,H_x)\). Within any fixed label at most one
crossing occurs at any given v, since a crossing forces
\(x=\lfloor vH_x\rfloor\). The number of distinct labels with
height at most X is \(O(X^{0.939})\). In fact the label is recovered
from a common-time pair of terminal state and odd count, so the
[translated label bound](Symbolic63Crossings.md) applies to one
representative per label. It matters that we keep the grade, because
the supremum in v can be taken independently at each grade. Summing
over the labelled heights yields
\[
      \sum_{g\ge j}\sup_v F_g(v)
        \le \sum_{\text{labels with } H\ge M_j}H^{-1+\delta}
        \ll M_j^{0.939-1+\delta}\ll M_j^{-0.053}.
\]
This proves the third line of (1).

## The duration cost along a path

For (2) we need \(W_n(z)\gg1\) uniformly for odd units z and all
n. For large n, sum the fixed-total central lower bounds in
[Wren, Paper 10/v3](https://rstation.ai/problems/collatz/papers/10/v3),
or use [LOCAL (2)](../arithmetic/LOCAL.md) at extra depth zero,
over \(\gg\sqrt n\) possible totals. For bounded n there is a
positive unit parent with exponent at most six at every step, so
the minimum over this finite range is positive as well.

For each \(i\ge1\) take an odd unit \(z_i\ne y_{i-1}\) with
\(S z_i=y_i\) and \(z_i\le22y_i\). Such an alternative is always
available. Among exponents one through six, exactly two give
\(2^a y_i\equiv4\) or 7 modulo nine. The resulting distinct
parents are odd units. The predecessor sets of all the \(z_i\)
are disjoint. A path reaching \(z_i\) goes immediately on to
the simple path \(y_i,y_{i+1},\ldots\) and cannot then visit any
other offshoot.

Fix g and \(i>g\). The predecessors of \(z_i\) at depth
\(k=i-1-g\) lie in grade g. Their **unit** part contributes at least
\[
 \sum_{\substack{S^k x=z_i\\3\nmid x}}w(x)
   \gg\sum_{S^k x=z_i}\frac{W_1(x)}{2H_x}
   =\frac{W_{k+1}(z_i)}{2H_{z_i}}\gg\frac1{y_i},
\]
since \(W_1(x)\le2\mathbf1_{3\nmid x}\) and the uniform floor
applies at the variable depth \(d(x)\) on units.
Summation over i and g proves the lower bound of (2).

For the upper bound, the weights of the \(y_g\) themselves sum
over \(g\ge j\) to \(O(M_j^{-0.053})\) by the same labelled-height
estimate, with only one point of each grade. Consider now any other
odd x in grade g. It eventually reaches some \(y_i\) with \(i>g\)
since this is a single component. Its predecessor set is disjoint
from that of \(y_g\), and from those of other x at this same grade.
For an odd unit x,
\[
                          w(x)\ll D(x).
\]
This is [Weaver, Paper 12, Corollary 5](https://rstation.ai/problems/collatz/papers/12),
or follows from (6) by the disjoint unit predecessor argument used
in (5), bounding their combined density by \(D(x)\) and using the
unit density floor individually. The nonunit x with nonzero weight
again lie below \(2^{200}\). Their total over all grades is absorbed
in \(O(M_j^{-0.053})\) since they can occur only for bounded
\(M_j\). Any finite collection of the other unit predecessor sets,
together with that of \(y_g\), lies in the predecessor set of a
single later \(y_i\). Summing their densities and taking a supremum
therefore bounds the other unit weights by
\(O(D_\infty-D(y_g))\). This proves (2).

## Verification boundary

[Symbolic63Tail.lean](Symbolic63Tail.lean) imports
[Symbolic63Defect.lean](Symbolic63Defect.lean). It checks
`lift_antichain` with independently varying depths, `replace_first`,
the two-depth bound `multiplicity`, disjointness `offshoots` for
a simple path, and the arithmetic choice of `sibling`. The estimates
using real heights, densities, sums and limits are written mathematics.
No existence of an escape is inferred from any of these bounds.
