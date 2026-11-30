# A ternary radial reconstruction with the binary source fixed at a positive integer

The first-odd-boundary decomposition and Haar continuation at a signed seed already occur in [the earlier mixed construction](https://github.com/GettysburgResearch/collatz/blob/3eb251fae9082fef33c047079a511d1c3f4c5969/research/unconventional-20261126/operator/MIXED_EIGENSTATES.md). Here the seed is the actual positive integer, and a single ternary perturbation is followed through all radii.

Fix an ordinary positive integer \(n\). Work with the raw shortcut on \(\mathbb Z_2\times G\), \(G=\prod_{\ell\ {\rm odd}}\mathbb Z_\ell\), with binary branch slopes \(1/2,3/2\). Perturb the initial point to \((n,n+3^r u)\), where \(r=0,1,\ldots\), \(u\in G\) has Haar-unit ternary coordinate and its other coordinates can be chosen arbitrarily. The same \(u\) is used at every radius.

**Written dichotomy.** If \(n\) eventually cycles, the full component through each such perturbed point has infinite raw homogeneous partition sum at every \(p>0\), for every \(r,u\). If \(n\) escapes, then for almost every single \(u_3\), every such component has finite partition sum at every \(r\) and every \(p>1\). After projection onto the binary coordinate, the unnormalized atomic measures of these components converge in total variation to the actual positive component measure as \(r\to\infty\), simultaneously at all \(p>1\). Even the sum over all radii of the mass on noninteger binary coordinates is finite. For \(p\ge2\) there is still infinite *mean* noninteger mass at each separate radius. The finite-mass assertion for a putative escape uses the existing ordinary homogeneous height, whose finiteness comes from uniform reciprocal packing on simple positive trajectories. [Prior ordinary height](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/ORDINARY_TILTED_GREEN_MEASURES.md) · [Reciprocal packing source](https://rstation.ai/problems/collatz/papers/28/v3).

## The shared ordinary part is exact

Write \(n_i=T^in\), and \(Q_i\) for its cumulative odd count. The perturbed forward coordinates are
\[
             (n_i,\ n_i+3^{Q_i}2^{-i}3^r u).
\]
They are distinct. For an escaping \(n\) this follows already at the binary place. For an eventually cyclic \(n\), repeated binary states occur only on the cyclic tail, and the product \(D\) of slopes of a physical positive lap is strictly less than one. Indeed its affine map has positive constant, and an all-even positive lap is impossible. The nonzero ternary displacement is multiplied by \(D\ne1\) at each lap. Thus the forward points still do not repeat. A component member reaches a forward point at some raw time \(t\), using \(q\) odd branches. Its grade and height relative to the chosen start are
\[
                  b=Q_i-q,\qquad h=3^b2^{t-i}.
\]
Both agree under a change of representation by forward extension. The absence of periodic points on the forward ray makes the extended descriptions consistent. Its binary projection is the dyadic-place value of the rational \(x\in\mathbb Z[1/3]\) obtained by pulling \(n_i\) back through this word. Its other coordinates are
\[
                         x+h3^r u.                                    \tag{1}
\]
In particular the formula does not require a rational or real choice of the perturbation.

Suppose now that \(n\) escapes. Write \(C\) for its true ordinary component and normalize the existing homogeneous height by \(h(x)=H_C(x)/H_C(n)\). On an actual word this is the same height as above. The total mass \(\sum_{x\in C}h(x)^{-p}\) is finite for \(p>1\) since \(H_C(x)\ge x\). If \(b\ge-r\), ternary integrality in (1) forces the binary rational \(x\) to be an integer, and this holds on all subsequent dates since the grade is nondecreasing. Backwards from positive \(n_i\), the integral inversions keep the source positive. Conversely each actual \(x\in C\) of this grade lifts through its full word: all intermediate grades are at least \(-r\), every coordinate in (1) is integral, and the binary itinerary is the true one. On the other side, \(b<-r\) implies
\[
                         v_3(x)=r+b<0.                                \tag{2}
\]
The binary projection is injective on the entire mixed component. For two instances of the same binary rational, the rational forward itinerary merges into the fixed nonrepeating binary ray of \(n\). Advancing to a common later target forces the same total time and the same affine slope. Formula (1) gives equality of the full points. This proves the exact decomposition of the binary-projected measure as its shared ordinary atoms with \(b\ge-r\), plus atoms at nonintegers of \(\mathbb Z[1/3]\).

## One boundary grade gives the complete leakage mean

Let \(L_{r,p}(u)\) denote the total noninteger mass, with weight \(h^{-p}\). At an ordinary gate \(y\in C_{-r}\) its perturbed ternary coordinate is \(y+2^a u_3\), where \(2^a=3^rh(y)\) is a possibly fractional dyadic power and is always a ternary unit. Write
\[
 B_{b,p}=\sum_{\substack{y\in C_b\\ y\not\equiv2\ (3)}}h(y)^{-p},
 \quad R_p=(1+3^{p-1})2^{-p},\quad
 K_p=\tfrac32\,3^{p-1}2^{-p}\sum_{j\ge0}R_p^j.
\]
Then, as an extended nonnegative identity for \(p>1\),
\[
                        \mathbb E L_{r,p}=K_p B_{-r,p}.                \tag{3}
\]
Use the unique first entrance from a lower grade to \(-r\). Its chronological length-\(t\) word ends in an odd letter. With \(q\) odd steps and affine numerator \(C_w\), its legality is exactly
\(2^t(y+2^a u_3)\equiv C_w\bmod3^q\).
It selects one ternary class for \(u_3\), which is a unit exactly when \(y\ne2\bmod3\): the last odd letter requires the perturbed target to be 2 modulo 3. For eligible gates the unit-class probability is \(3^{1-q}/2\). The inverse mass is \(h(y)^{-p}(3^q/2^t)^p\). Summing the remaining \(t-1\) free letters gives (3), by first-entry disjointness. This also explains why the coefficient does not depend on the boundaries of the actual component. Every grade occurs for an ordinary escaping component, and at each grade there is an eligible gate by doubling a representative if necessary. [Existence of all grades](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/RANKWISE_MINIMA.md).

For \(1<s<2\), strict concavity of \(v^{s-1}\) at \(v=1,3\) gives \(R_s<1\). Since the ordinary boundary grades at different radii are disjoint,
\[
              \mathbb E\sum_{r\ge0} L_{r,s}
                \le K_s\sum_{x\in C} h(x)^{-s}<\infty.                \tag{4}
\]
Choose a countable sequence of such \(s\) decreasing to 1. Almost surely all their aggregate sums are finite. Given any \(p>1\), take \(s<p\) from this sequence. The \(\ell^s\)-summability of the inverse heights over *all* noninteger vertices at *all* radii implies their \(\ell^p\)-summability. No independence between radii is used. Meanwhile the missed ordinary mass \(\sum_{x\in C:\ b(x)<-r}h(x)^{-p}\) decreases to zero. The two missing parts have disjoint supports, so the sum of their masses is the variation norm of the difference of the two unnormalized projected measures. This proves the asserted convergence, also for the normalized probabilities. At \(p=2\) one has \(R_2=1\); for \(p>2\) strict convexity gives \(R_p>1\). The positive boundary mass in (3) then forces infinite mean at every radius.

If \(n\) eventually cycles, the forward points of its perturbed component alone already have heights tending geometrically to zero along a cyclic phase, giving infinite partition sum at every positive exponent. Since positive dynamics either eventually cycles or tends to infinity, this completes the alternative. Taking a countable intersection gives one conull set of ternary unit perturbations working simultaneously for *every* escaping ordinary \(n\); the cyclic statement needs no null exceptions. The result distinguishes eventual periodicity from escape and leaves the number of positive cycles open.

## First-power flux on the actual boundary

Let \(m_b=\sum_{x\in C_b,\ x\ {\rm odd}}h(x)^{-1}\). The prior ordinary rank-flow theorem proves this is finite and bounded, has positive negative-end Cesàro mean \(J\), and tends to zero at the positive end. Its scale here includes normalization by \(H_C(n)\). The \(p\downarrow1\) limit of \(B_{b,p}\) is
\[
                           B_{b,1}=2m_b-\tfrac23m_{b-1}.               \tag{5}
\]
Indeed an odd \(x\) generates its full raw even tower \(2^j x\). The eligible first-power weights relative to \(1/h(x)\) sum to \(2,4/3,2/3\) at residues \(x=0,1,2\bmod3\), respectively. The incoming odd-branch weight \(\sum_{e:\ 2^ex=1\ (3)}3/2^e\) at those targets is \(0,1,2\). Summing these weights over the grade gives \(m_{b-1}\). The finite ordinary first-power grade mass also supplies a summable majorant for passage from \(p>1\), since the entire genuine heights have a positive floor. Therefore
\[
 \lim_{N\to\infty}\frac1N\sum_{r=0}^{N-1}
    \lim_{p\downarrow1}(p-1)\mathbb E L_{r,p}
          =\frac{J}{\log(2/\sqrt3)}.                                  \tag{6}
\]
Here \((p-1)K_p\to3/(4\log(2/\sqrt3))\) by differentiating \(R_p\), and the Cesàro mean of (5) at the negative end is \(4J/3\). No limit interchange or positivity of a pointwise limit \(m_{-r}\) is assumed. [Ordinary two-ended rank flow and its external hypotheses](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/TWO_ENDED_RANK_FLOW.md).

The total-variation result is on the **binary projection**. On the full profinite space the shifted odd coordinates are different even at each shared binary atom, so the analogous unshifted total-variation assertion would be false. The perturbation never changes the positive binary integer. This gives an ordinary radial boundary theorem conditional on escape, yet it supplies no arithmetic reason forcing its mixed sums to be infinite for a positive source that is not already known to return.

PR224 previously built full mixed components with finite power sums, nonperiodic block languages, and exact positive real affine coordinates. Its all-ones example also has a linear height density. The separate [signed-grade calculation in this pass](ATOMIC_MIXED_COMPONENTS.md) gives an explicit formula for the mean and its phase change. Here the shared ordinary grades, summability across radii with the same perturbation, total-variation reconstruction, and the flux identity use the true positive component. [PR224, mixed-adic components](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/MIXED_ADIC_COMPONENTS.md) · [PR224, all-ones height density](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/HAAR_INVERSE_COUNTING.md).

[Finite exact shell and tower checks](check_positive_shells.py) · [Replay receipt](../../../reports/astra-unbounded-20261130/explorer_c/positive-shell-check.json). The checks use genuine finite positive paths and formal unit classes. They do not assume that an escaping ordinary example has been found.
