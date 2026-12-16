# The raw orbit tensor has slack at every placement

**PROPOSED, finite.** This closes the unrestricted placement question for the specific tensor (1) of [One tensor](ONE_TENSOR.md). No estimate on the empirical distribution or clock is used. In fact, at every scale and every placement of the three registers, **the upper bound for total local loss already fits inside its height, without using simultaneous comparison**. We only need the functional axioms in [the source][A] and the integral orbit equations. This does not settle the case of other tensors or arbitrary changes of archimedean basis.

Let $m=n+2$ and retain exactly the anchor $O$ and all dates $0,\ldots,n$ with $n\ge1$. All logs are natural. For any supported local prices at scale $\lambda>0$, put $\ell_p=H(\mathcal T)-P_\lambda(\mathcal T)$. Then
$$
\boxed{\quad
 \lambda^{-1}\sum_p\ell_p\ \le\frac{2}{m}\log|\det V|
 \ \le\ h_\infty(\mathcal T)-\frac{n(n+1)}{n+2}\log 3.
 \quad}                                                          \tag{1}
$$
The law at different places need not be coordinated for this calculation. In particular (1) survives taking the expectations of the December 14 simultaneous law.

## 1. Local interpolation

For each label i take the homogeneous integer polynomial
$$
 F_i(s,t)=\prod_{j\ne i}(A_j t-B_j s).
$$
The coefficient rows give a common integral map on the third leg taking $v_k$ to $F_k(A_k,B_k)e_k$: all the other evaluations vanish. Write $d_k=|F_k(A_k,B_k)|$, a positive integer. The resulting tensor is the direct sum of the signed scalars on the set of occupied points. If the width of this set is w, its price is
$$
         w\log\sum_k \exp(-\lambda v_p(d_k)\log p/w)
 \ \ge\ w\log m-\frac{\lambda}{m}\sum_k v_p(d_k)\log p .
$$
This uses Jensen, with the maximum convention for $w=0$. It still holds at coincident sites by grouping the basis indices there and retaining just the diagonal labels. The geometric value before the map is $w\log m$ by invertibility of V and trivial valuation. The price after the map bounds the original local price from below. Since $\prod_k d_k=|\det V|^2$, summing proves the first inequality. Its factor two comes from charging both ends of each bracket. The smaller factor one in the collinear case follows by typical Smith projection in One tensor.

## 2. The actual height

Let $z_i=B_i/A_i$. These numbers are positive and strictly increasing because $z_{i+1}-z_i=2^{T_i}/3^{i+1}$. Consequently
$$
 0<A_iB_j-A_jB_i<A_i B_j\le3^{i+j}z_n\qquad (0\le i<j\le n).
$$
The anchor bracket with j is $B_j\le3^jz_n$. Thus in the determinant product each date contributes its index to the power of 3 exactly $m-1$ times, and each pair contributes at most one factor $z_n$. This yields
$$
 \frac2m\log|\det V|
 \le\frac{n(n+1)^2}{n+2}\log3+(n+1)\log z_n.
$$
The tensor contains the entry $B_n^{n+1}$, so its log Frobenius norm is at least
$(n+1)(n\log3+\log z_n)$. Subtracting proves (1).

For dates alone the index average is exactly $n/2$ and the bound gives merely nonnegative slack, sufficient to preclude strict excess. The quantitative margin in (1) is specific to including the ordinary anchor.

## 3. Consequence for the main proof attempt

Even a hypothetical functional attaining the interpolation bound at **every prime** would be insufficient for this realization. Increasing the length, computing all Smith layers, placing the sites in a genuine triangle, and adding more prime tests without changing the realization cannot fix that. In particular this failure applies both to the orbit of one and to any hypothetical least escaping launch.

A more serious target is the shortest integral realization in the same local equivalence class. For example a unimodular third-leg transformation keeps all local prices but may lower the norm of the largest entry used above. The determinant lower bound still obstructs the collinear case. For a genuine triangle the remaining interval between the determinant bound and twice that bound needs new input. A valid use of a reduced basis must charge its full real height and establish the local lower bound for losses on the **same** transformed tensor.

[A]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L117-L295
