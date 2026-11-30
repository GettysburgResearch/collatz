# Adjacent physical boundaries under dyadic subdivision

**Written elementary identities and local constructions.** Let `T` denote the positive shortcut map. Let `f` be any map from positive integers to an abelian group with `f(T(n))=f(n)`. In the application `f` is the indicator of reaching 1. Put `d(a)=f(a+1)-f(a)` for `a≥1`. The changes below concern actual positive integers. They give simultaneous physical representatives for the two children of each signed difference.

## Two independent choices at every subdivision

Take integers `k,l` in the full intervals

\[
 -v_2(a+1)\le k\le v_3(a+1),\qquad
 -v_3(a)\le l\le\lfloor v_2(a)/2\rfloor.
\]

Define

\[
 B_k=(2/3)^k(a+1),\quad A_l=(3/4)^l a,
 \qquad L_k=2B_k-2,\quad U_l=2A_l+1.
\]

Then all displayed indices are positive integers and

\[
 d(2a)=d(L_k),\qquad d(2a+1)=d(U_l),\qquad
 d(a)=d(L_k)+d(U_l).                                      \tag{1}
\]

Indeed `f(2t−1)=f(3t−1)` for `t≥1` by one odd shortcut step. Applying the identity repeatedly to the two arguments gives `f(B_k−1)=f(a)` and `f(2B_k−1)=f(2a+1)`. Replacing a factor 3 by 2 in `a+1≥2` leaves the result at least 2, so every argument stays positive. Likewise `4t+1→6t+2→3t+1` gives `f(4t+1)=f(3t+1)`. Thus `f(A_l+1)=f(a+1)` and `f(2A_l+1)=f(2a+1)`. Doubling preserves `f`. Subtraction yields the two separate identities. The last follows by telescoping across `2a,2a+1,2a+2`.

For binary `f`, every discordant parent has exactly one discordant child, of the same sign. Whichever child applies, **all** of its allowed representatives in (1) are discordant in that direction. This is a deterministic transport along a supplied physical boundary. The branch depends on the actual midpoint color `f(2a+1)`. For arbitrary binary `f` it cannot be chosen freely.

For example, if `9|(a+1)` and `64|a`, taking `k=2` and `l=3` gives smaller positive indices on **both** arms. Here `L_2=(8/9)(a+1)−2<a` and `U_3=(27/32)a+1<a`. Every boundary in this arithmetic class consequently yields a smaller physical boundary without knowing its midpoint color.

The even representatives can be listed without rational factors. Write `a+1=2^u 3^v r` with `gcd(r,6)=1`. The corresponding indices are `2·2^i 3^(u+v−i)r−2`, `0≤i≤u+v`. For the odd representatives write `a=2^e 4^u 3^v r`, `e∈{0,1}` and `gcd(r,6)=1`. Their indices are `1+2^(1+e)4^i 3^(u+v−i)r`, `0≤i≤u+v`. The extrema on each arm occur at the endpoints of the finite interval of exponents.

## Actual adjacent precursors with no exceptional long gap

These identities also retain the two labeled forward destinations in their inverse directions. For `0≤k≤v_3(a+1)`, the adjacent starts `(2B_k−2,2B_k−1)` reach `a` and `2a+1` respectively. The left first halves to `B_k−1`. The next `k` steps there and the first `k` on the right follow the true odd shortcuts `2t−1→3t−1`. For `0≤j≤v_3(a)`, put `C=(4/3)^j a`. The adjacent starts `(2C+1,2C+2)` reach `2a+1` and `a+1`. The left follows `j` actual two-step blocks `4t+1→6t+2→3t+1`. The right first halves to `C+1` and follows `j` blocks. Comparable endpoints or meetings beyond those prescribed are unnecessary. Both constructions have physical displacement exactly one at their starts and keep all intermediate states positive.

The affine carry is particularly simple. For the lower arm the paired odd states are `B−1` and `2B−1`, whose `2(B−1)−(2B−1)` equals `−1`. The common odd step fixes the signed value `−1` in this identity, although both actual arms stay positive. For the upper arm the carry is `+1` and the common two-step block fixes it. This avoids an unbounded repair gap within each permitted finite valuation range. The separate [two-root sparse zero-insertion construction](../explorer_b/SPARSE_ZERO_INSERTIONS_BETWEEN_FIXED_ROOT_TREES.md) achieves unbounded repeated refreshes for jointly generated inverse histories. Its general carry can require a large exceptional gap.

## Physical boundary growth records births exactly

For a binary invariant `f`, let `V_j` count discordant adjacent pairs with left endpoint in `[2^j,2^(j+1))`. Then

\[
 V_{j+1}-V_j=2\#\{2^j\le a<2^{j+1}:f(a)=f(a+1)\ne f(2a+1)\}.       \tag{2}
\]

Sum `|d(2a)|+|d(2a+1)|−|d(a)|` over that octave. A nonzero parent has exactly one continuing child. A zero parent contributes two exactly when its actual midpoint color differs from its endpoints. Thus `V_j` is monotone, and new boundaries are created in opposite-sign pairs. All three labels in (2) are labels of actual positive paths. For instance the two outer starts `2a` and `2a+2` can counted-fuse before the middle one does. At `a=4` their fourth shortcut states are `2,17,2`, with odd counts `1,3,1` respectively. Counting such births cannot assume a deterministic spatial noncrossing rule.

If `f` is the basin indicator and universal convergence fails, there is a discordant adjacent pair `(a,a+1)` with `a≡1 mod 3`. To check this, let `m>1` be the least start that never reaches 1. It is odd. The case `m≡2 mod 3` is impossible since the positive odd predecessor `(2m−1)/3<m` reaches `m`. If `m≡1 mod3`, take `(m,m+1)`; the even neighbor halves below `m`. If `3|m`, put `b=T(m)=(3m+1)/2`. This `b` is odd, since if even it would halve below `m`. The even `b−1` halves below `m` as well, whereas `b` has the fate of `m`. Here `b≡2 mod3`. This proves the assertion on actual endpoints.

The local rules leave an important unresolved case. On a positive multiple `a` of 6, the lower branch can be followed formally through `a,2a,4a,…`; its lower representative is unique at every one of these bases since `2^i a+1` is a unit at both 2 and 3. An actual invariant coloring would have to make **all** the corresponding branch choices and also obey every other identity. Formula (1) by itself gives no exclusion of that sequence or a guaranteed descent for an arbitrary prescribed boundary. No universal cover or global constancy follows here.

For comparison, the source-qualified directed separation theorem already forces a nonconstant invariant binary coloring to have more than any fixed multiple of `X/(log X)^B` directed physical discrepancies along a subsequence, for some finite comparison-dependent `B`, on the affine classes covered by its result. Its adjacent synchronization upper bound is `O(X/sqrt(log X))`. These rates have different exponents. The identities above preserve specific actual boundaries and signed orientations. They do not bridge that quantitative gap. [rStation P225 v1, directed lower estimate and sibling argument](https://rstation.ai/problems/collatz/papers/225/v1) · [rStation P227 v1, supply of directed crossings](https://rstation.ai/problems/collatz/papers/227/v1).
