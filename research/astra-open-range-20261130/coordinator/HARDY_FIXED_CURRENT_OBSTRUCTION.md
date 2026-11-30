# The Hardy fixed space is already infinite inside the standard basin

**Independent reconstruction of prior project work; not a new Hardy-space obstruction.** A broader history audit after checkpoint 4 located [PR162, 20 November, CAF-001--006](https://github.com/GettysburgResearch/collatz/blob/2279da37ac612dbe049777354cdedb3c0aa03282/research/creative-closure-20261120/analytic_flow.md). That note already constructs the same branching signed currents, their disjoint supports and exact leaf residual, proves infinite Hardy multiplicity and failure of Fredholmness, and classifies the nonnegative finite-`p` fixed cone. It also proves a disk of eigenvalues, sharper norm bounds and further coercivity statements absent here. The present construction is a replay with a different bounded-exponent tree, an explicit all-`p>1` summability statement, and the general signed `ell^1` endpoint argument. Explorer C independently reconstructed it in this pass. No priority over PR162 is claimed.

For the shortcut map

\[
T(n)=\begin{cases}n/2&n\text{ even},\\(3n+1)/2&n\text{ odd},\end{cases}
\]

let the pushforward operator act on coefficient sequences by

\[
(Pa)_m=\sum_{T(n)=m}a_n.
\]

There are infinitely many linearly independent real fixed vectors of `P` that belong to every sequence space `ell^p`, `1<p<infinity`, and whose support lies entirely in explicitly constructed paths to 1. They can be chosen with disjoint supports, and hence orthogonal in `ell^2`. Every nonzero vector in the particular family below fails to belong to `ell^1`.

Under the identification `a <-> sum a_n z^n`, the `ell^2` statement concerns the **ordinary Hardy space H^2**, not the larger Bergman space. It follows that `I-P` on `H^2` is not Fredholm and has an infinite-dimensional kernel even after quotienting by the known cycle polynomials. Thus the kernel-dimension or index bound on cycle count cannot by itself give a finite bound for this operator.

The contrasting endpoint is exact: all `ell^1` fixed vectors are summable linear combinations of the uniform coefficient vectors on finite cycles. This endpoint characterization is a general fact about deterministic maps of a countable set; it does not identify the cycles of Collatz.

## Why examine this route

Neklyudov relates cycle polynomials to fixed points of `P`, uses its Hardy adjoint to bound the number of cycles by a kernel-dimension difference, and constructs other fixed functions on larger analytic spaces. [Neklyudov, arXiv:2106.11859v9, sections 2 and 4](https://arxiv.org/pdf/2106.11859). Béhani proves strong dynamics on weighted Bergman spaces under conditions on their weights; those conditions need not hold for the constant weight defining Hardy `H^2`. [Béhani, arXiv:2303.03203v1, Theorems 1.1–1.2](https://arxiv.org/pdf/2303.03203).

The explicit construction here addresses the unweighted coefficient space directly, as the cited November 20 note already did. The initial main-tree search missed that unmerged research branch; this priority correction supersedes any impression in checkpoints 3--4 that the obstruction was first obtained in this pass. No external formal proof is used, and no Lean verification of this argument is claimed.

## 1. Two bounded-length genuine predecessors at every odd unit

For a positive odd integer `y` with `3` not dividing `y`, take

\[
\mathcal A(y)=
\begin{cases}
\{3,5,7\},&y\equiv2\pmod3,\\
\{4,6,8\},&y\equiv1\pmod3.
\end{cases}
\]

For every `a` in this set, `x_a=(2^a y-1)/3` is a positive odd integer. Exactly one of these three integers is divisible by 3. Indeed the three numbers `2^a y` are the three units congruent to 1 modulo 3 when reduced modulo 9: multiplication successively by 4 cycles that three-element set. Exactly one equals 1 modulo 9.

Keep the other two exponents, in increasing order. Both retained predecessors are odd units, satisfy `x_a>y`, and have the **actual** trajectory

\[
x_a\longmapsto 2^{a-1}y\longmapsto 2^{a-2}y
\longmapsto\cdots\longmapsto2y\longmapsto y.
\tag{1}
\]

Its shortcut length is `a<=8`. No additional odd visit occurs in its interior. Starting at `y=1` and repeating this selection gives a full binary tree of odd vertices. Every such vertex reaches 1, with its odd values strictly decreasing on the selected forward route. The two first children are 5 and 85.

The odd vertices are all distinct: a repeated vertex would have two different prescribed sequences of actual odd successors to the root, or would repeat an odd successor on one route. Determinism excludes the first possibility and strict decrease excludes the second. Distinct odd edges may share **even** final portions of (1); the construction below explicitly accounts for them.

## 2. A current that cancels at one root

Choose any odd root `r` in this tree. At its two selected children assign currents `+1` and `-1`. At every later odd vertex, give each of its two children half its own current. Set the current at `r` to zero. Thus for every odd vertex `y`, including `r`,

\[
c_y=\sum_{x\text{ a selected child of }y}c_x.
\tag{2}
\]

At odd depth `d>=1` there are `2^d` coefficients, each of absolute value `2^{1-d}`. The signs are fixed by the first branch.

To obtain coefficients on **all actual shortcut vertices**, put `a_y=c_y` on odd vertices. For an even vertex whose odd part is `y`, put

\[
a_{2^t y}=\sum_{\substack{x\text{ a selected child of }y\\a(x)>t}}c_x,
\qquad t\ge1.
\tag{3}
\]

Here `a(x)` is the selected exponent of the edge from `x` to `y`. The sum is empty for `t>=8`. Every coefficient not described by (2)–(3) is zero. Formula (3) adds the currents of the overlapping even trunks instead of treating those trunks as disjoint paths.

At an odd vertex `y`, the incoming even coefficient at `2y`, together with an incoming exponent-one odd edge if present, is the sum in (2). There is in fact no exponent-one selected edge in this construction. At an even vertex `2^t y`, its possible odd predecessor is the unique child with exponent `t+1`, and its even predecessor is `2^{t+1}y`. Formula (3) gives

\[
a_{2^{t+1}y}+\sum_{a(x)=t+1}c_x=a_{2^t y}.
\tag{4}
\]

Unselected odd predecessors carry zero. Equations (2) and (4) therefore prove `Pa=a` coefficient by coefficient. At and below the root there is no leakage: the two root currents sum to zero and the root coefficient is zero. All vertices carrying nonzero coefficients lie in the standard basin by (1).

## 3. Summability, including the exact endpoint failure

For every fixed `p>1`, the odd coefficients satisfy

\[
\sum_{y\text{ odd}}|a_y|^p
=2^p\sum_{d\ge1}2^{(1-p)d}<\infty.
\tag{5}
\]

For each odd parent, there are at most seven even sites with nonzero coefficients. The inequality `|u+v|^p <= 2^(p-1)(|u|^p+|v|^p)` in (3), followed by summation over parents, gives

\[
\sum_{n\ge1}|a_n|^p
\le\bigl(1+7\cdot2^{p-1}\bigr)
      2^p\sum_{d\ge1}2^{(1-p)d}.
\tag{6}
\]

In particular `||a||_2^2<=60`. The operator `P` is bounded on each such sequence space: every target has at most two incoming vertices, so `||Pa||_p^p<=2^(p-1)||a||_p^p`. Thus the coefficient identity also holds in the Banach-space sense. In `ell^2` it defines the claimed analytic Hardy function.

At `p=1`, every odd generation has absolute mass exactly 2. Consequently `sum |a_n|=infinity`. This failure is not merely an estimate on the even trunks.

There is a quantitative finite approximation. Truncate immediately after odd depth `D`, retaining all raw paths from those depth-`D` leaves to their parents, and call the finite vector `a^(D)`. Its exact residual is

\[
(P-I)a^{(D)}=-\sum_{y\text{ an odd depth-}D\text{ leaf}}c_y e_y,
\qquad
\|(P-I)a^{(D)}\|_2^2=2^{2-D}.
\tag{7}
\]

Every interior conservation equation already holds. The `ell^2` tail from (6) tends to zero, so these finite approximations converge to the fixed vector just constructed. Formula (7) is also a direct check on the overlapping-trunk implementation.

## 4. Infinitely many disjoint fixed currents

In the selected binary tree from 1, take the left child of each vertex on the infinite right-child ray. These roots form an infinite antichain. Their selected descendant trees are disjoint. The full actual raw precursor sets are disjoint as well: a vertex visiting two roots would put the two roots in a forward ancestor relation, contradicting the antichain.

Apply sections 2–3 separately at each root. The resulting fixed vectors have disjoint supports and are nonzero. They are linearly independent, and in `ell^2` they are mutually orthogonal. Their support avoids the cycle sites 1 and 2, so the conclusion survives quotienting by those known finite-dimensional cycle vectors (and by the constant coefficient if the index starts at zero).

Therefore `dim ker(I-P)=infinity` on Hardy `H^2`. A finite Fredholm index is unavailable. If one uses an extended kernel-dimension difference as in the cited cycle bound, the bound is infinite; this does not contradict the paper's inequality, but prevents it from excluding any additional cycle without a different restriction.

For completeness, the adjoint on positive coefficient indices is `(P* b)_n=b_(T(n))`. A fixed `ell^2` vector would satisfy `b_(2^j n)=b_n` for every `j>=0`, so `b_n=0` for every positive `n`. Thus `ker(I-P*)` is zero here; adding the index `n=0` makes that kernel one-dimensional. The extended dimension difference is explicitly infinite in either convention, not an indeterminate subtraction of two infinite dimensions.

## 5. What changes at absolute summability

Let `T` be any deterministic map of a countable set, and let `a in ell^1` satisfy `Pa=a`. Pointwise triangle inequalities imply

\[
|a_y|\le(P|a|)_y,
\qquad
\sum_y(P|a|)_y=\sum_y|a_y|.
\]

The nonnegative differences have total zero, hence `P|a|=|a|`. Thus `mu({y})=|a_y|` is a finite invariant measure.

Every nonperiodic point has zero mass under a finite invariant measure on a countable deterministic system. An elementary proof avoids any ergodic theorem. Let `A={y}` and let `W` be the set of points of `A` that never return to `A`. If `y` is nonperiodic, `W=A`. Its inverse images `T^(-j)W` are pairwise disjoint: an intersection would force a positive return to `W`. Invariance makes all of them have mass `mu(W)`, so finiteness forces `mu(W)=0`.

Consequently `a` vanishes away from periodic points. On each finite cycle, the equation `Pa=a` makes the coefficients constant around that cycle, since all nonperiodic incoming coefficients are zero. Conversely every absolutely summable combination of such constant cycle vectors is fixed. This proves the endpoint characterization.

It follows, in particular, that an entire fixed function of `P` has coefficients supported on cycles, since its coefficients are absolutely summable. Deciding that the standard cycle is the only possible support remains precisely the cycle problem. The new signed currents do not create a Collatz counterexample; they expose the gap between the Hardy and absolutely summable formulations.

### Positivity gives a stronger endpoint

Explorer C independently supplied the following `c_0` formulation after reviewing the construction. The same proof and its finite-`p` consequence were already in PR162, CAF-004. For any deterministic map of a countable set, every **nonnegative** fixed vector in `c_0` is supported on finite cycles. Here `c_0` means that for every positive threshold only finitely many coordinates exceed it. In particular the nonnegative fixed cone in every `ell^p`, with finite positive `p`, consists only of cycle-supported vectors.

Indeed `Pa=a>=0` gives `a_(Tn)>=a_n`. If the forward orbit of `n` is infinite and injective, a positive value at `n` would persist at infinitely many distinct coordinates, contrary to `c_0`. On a finite cycle the same inequalities force equality of all cycle coefficients. At each cycle vertex the contribution of its cycle predecessor already equals its full coefficient, so every other incoming coefficient is zero. Working backwards along any finite path entering that cycle shows that all strictly preperiodic coefficients are also zero. These exhaust the nonperiodic points of any deterministic countable system. Conversely, cycle-constant nonnegative vectors satisfying the chosen sequence-space condition are fixed.

This positivity observation requires no summability of total mass and is separate from the signed `ell^1` result above. It also explains why the explicit `ell^2` currents must use cancellation. It supplies no classification of the possible cycles and therefore does not by itself settle either part of Collatz.

## 6. Verification and research consequence

The companion [exact replay](check_hardy_currents.py) checks the modular two-child selection, genuine raw trajectories, the finite residual formula, summability bounds, and disjoint current supports. It uses exact rational arithmetic and raises explicit errors rather than relying on Python assertions. Finite replay validates those interfaces; the infinite geometric-series and `ell^1` arguments above are written proofs.

Explorer C independently checked the full argument, including the overlapping even trunks, the antichain supports, the bound 60, the finite residual, and the absolute-summability endpoint. That is a separate mathematical reconstruction within this research pass, not external human review or a formalization of the infinite theorem.

This investigation attempted to make a global operator bound concrete and independently recovered an obstruction already established inside paths known to terminate. Its value here is verification and clarification, not a new closing advance. A useful continuation of an operator attack must distinguish these signed currents, for example by a justified positivity or absolute-summability condition that still captures every possible counterexample. Neither simply computing more Hardy eigenvectors nor asserting that they must be cycle polynomials meets that requirement.
