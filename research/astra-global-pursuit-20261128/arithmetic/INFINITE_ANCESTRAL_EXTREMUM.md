# The infinite ancestral extremum selects an actual two-sided path

Write \(Uu=(3u+1)/2^{e(u)}\) on odd positive ternary units and \(A_e=3/2^e\). For a finite inverse word of length \(k\) from \(y\), write \(x_k\) for its actual unit source and \(a_k=3^k2^{-S_k}\) for its gain. Define the absolute endpoint quantity
\[
       L(y)=\inf_{k,w} a_kx_k,
       \qquad B(y)=y-L(y)=\sup_{k,w}\beta(w),                       \tag{1}
\]
including the empty word. Every unit has unit inverse parents at arbitrarily large exponents. Extending its word strictly lowers the positive normalized source. At a periodic \(y\), repeated actual laps give \(L(y)=0\). At every nonperiodic unit the uniform product bound on simple positive paths gives
\[
                      c y\le L(y)<y                                 \tag{2}
\]
with one absolute \(c>0\). Indeed \(a_kx_k/y=\prod_{i<k}3U^ix_k/(3U^ix_k+1)\) and no such path can repeat before reaching its nonperiodic target.

If \(a\) is any fixed nonperiodic unit, then, uniformly as \(x\to\infty\) among the ordinary unit ancestors of \(a\),
\[
                            L(x)/x\longrightarrow1.                  \tag{3}
\]
For any fixed \(M\), each positive integer at most \(M\) can reach \(a\) at most once. The finite paths by which these finitely many integers reach \(a\) contain only finitely many vertices. An ancestor \(x\) outside that finite set therefore has no ancestor at most \(M\). On every inverse path from it the sum of reciprocal odd sites is \(O(M^{-\epsilon})\), uniformly in the words and their length, by the simple-orbit packing estimate. Let \(M\) tend to infinity. [Elementary compression and its prior source](FINITE_CREST_CLASSES.md) · [Weaver 28/v3](https://rstation.ai/problems/collatz/papers/28).

For every nonperiodic unit the Bellman minimum
\[
                   L(y)=\min_{e : I_e y\ {\rm unit}} A_e L(I_e y)     \tag{4}
\]
is attained. In fact the infimum identity follows by the first outward edge, and (3) applied to the large parents gives \(A_e L(I_e y)\to y>L(y)\). Recursively selecting attaining parents gives a true infinite inverse ray. Along that ray \(a_k L(x_k)=L(y)\) exactly, and \(a_k x_k\to L(y)\) by (3), since its nonrepeating ordinary vertices tend to infinity. Thus the supremum in (1) is realized as the intercept of one infinite ordinary ray. The finite-depth *source* optimizers evaluated at a changing future endpoint are treated in [the separate stabilization theorem](ORDINARY_OPTIMAL_REPRESENTATIVES.md).

## A whole escaping component has one eventual minimizing trunk

On an escaping component use the genuine homogeneous height \(H(x)\) and mark \(F(x)=x/H(x)\). Set
\[
                l(y)=L(y)/H(y)
                    =\inf_{x:\,U^kx=y,\ k\ge0} F(x),
           \qquad l_C=\inf_{x\in C,\ x\ {\rm unit}} F(x)>0 .         \tag{5}
\]
The lower bound uses the same absolute simple-orbit packing. All equalities in (5) retain the actual component; \(H(Ux)=A_{e(x)}H(x)\). For each \(t<1\), every \(x\) with \(F(x)\le t\) visits a bounded ordinary odd unit in its future, with a uniform bound in \(x\). Otherwise the reciprocal tail bound would make its product closer to one than \(t\). All bounded units in this one component merge into one ordinary future unit \(z_t\). Hence all \(F\le t\) points are ancestors of \(z_t\). In particular choose \(l_C<t<1\). Every vertex \(y\) on the forward ray beyond \(z_t\) has the exact equality \(l(y)=l_C\). At each such vertex strictly after \(z_t\), its actual predecessor on this ray is the **unique** attaining parent in (4). Every other unit parent and its entire inverse tree miss all \(F\le t\) points, so their values of \(l\) are at least \(t\). Taking successively larger fixed \(t<1\) shows that the infimum of these off-ray sibling values tends to one along the advancing ray.

Repeated minimizing parents from a late ray node now produce a bi-infinite positive path with \(l=l_C\) at every site. Along its forward end \(F\to1\), so \(B(y)/y\to1-l_C\). Along its reverse end \(L(y)/y\to1\) by (3), so \(F\to l_C\). There is no uniqueness assertion for the entire backward end. This construction uses all actual ancestral depths, distinguishing a global minimum real mark from the previously studied maximal homogeneous gain of a fixed low root, exact-grade ordered spectra and high precursor densities. [PR 193 graded corrections](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/GRADED_CORRECTION_SETS.md) · [fixed inverse-gain winner](../dynamics/ESCAPE_GAIN_SPECTRUM.md) · [PR 221 heavy precursor roots](https://github.com/GettysburgResearch/collatz/tree/96b55be5efe90dfdae0892a2e49de6b287ae8b8b/research/astra-nine-hour-resolution-20261128).

## Why a bounded monotone-current construction fails on this extremum

Let \(d(y)>0\) be the fixed unit’s ordinary odd-precursor density. On this acyclic unit tree \(d(y)=\sum_{Ux=y}d(x)\), with the sum over unit parents. A nonunit has zero odd-precursor density. Thus \(d(x)/d(y)\) gives the canonical *natural-source* probabilities of inverse prefixes. The uniform lower bound \(d(x)\gg1/x\) for unit roots is an outside written input. [Weaver 12/v1](https://rstation.ai/problems/collatz/papers/12/v1) · [Weaver 202/v1, input 1](https://rstation.ai/problems/collatz/papers/202/v1).

More generally, take any bounded potential \(u\) on this unit tree that is nondecreasing in the reverse direction, and set \(\Delta(x)=u(x)-u(Ux)\ge0\). On the complete inverse ray measure from a fixed \(y\),
\[
 \sum_{k\ge1}\sum_{U^k x=y}\frac{d(x)}{d(y)}\Delta(x)
            \le \sup u-u(y).                                         \tag{6}
\]
This is just the monotone telescope on the same sampled inverse ray. If positive edge conductances \(c(x)\le C d(x)\) made \(u\) subharmonic in the undirected tree, then for every \(k\),
\[
            0\le c(y)\Delta(y)\le\sum_{U^k x=y}c(x)\Delta(x).
\]
The right side tends to zero by (6). Therefore every edge difference vanishes. This excludes all positive \(c(x)\ll1/x\), including ones chosen separately at each ordinary root and tending arbitrarily fast to zero.

In particular \(u=l\) is nondecreasing outward but nonconstant by its high sibling separation. The opposite superharmonic inequality also fails for every strictly positive conductance on the eventual minimizing trunk: the outgoing edge has zero difference there and some sibling edge has strictly positive difference. This retires the attempt to turn (4) itself into a recurrent-network certificate by adaptive dilution of the nonoptimal edges. Other nonmonotone correctors remain available. [Earlier raw-network current and low-power obstruction](https://github.com/GettysburgResearch/collatz/blob/0df68e7ceedacf7d8e12c741e87a80da83a6a455/research/astra-nine-hour-resolution-20261128/analysis/RECURRENT_COMPONENT_CURRENT.md).
