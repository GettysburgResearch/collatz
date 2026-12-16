# Partial compression leaves a determinant cost that can be separated

**Proposed, conditional on simultaneous comparison for the smaller construction.** We permit arbitrary extra tensor entries at each time label, including dependent columns, truncated Fourier observations and overlapping sums. We isolate the effect of the *other* legs whose label columns are independent. This does not provide a bound for the fully compressed lag table.

Use a number field K and placed tensors
$$
 U=\sum_{j=1}^m e_j^{\otimes d}\otimes W_j,\qquad
 T=\sum_{j=1}^m G_1 e_j\otimes\cdots\otimes G_d e_j\otimes W_j,
                   \qquad d\ge2 .                                 \tag{1}
$$
All $G_i$ have m independent columns, possibly with extra rows. The $W_j$ can be **any** nonzero tensors in a common format over K, with arbitrary placements. Any number of sites may coincide. Use the [simultaneous law](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L215-L237) with fixed geometric functional H, and $\lambda>0$. Write
$$
 L(T)=\lambda^{-1}\sum_p\mathbb E\,[H(T)-P_{p,\lambda}(T)] .
$$
It is enough to assume the height comparison for *type projections of powers of U*. We do not apply it to T in proving the estimates below. The signed formulation extends to tensors with denominators by clearing them and using the scalar product formula.

## 1. The common extraction statement

For counts $b_j\ge0$, $\sum b_j=l$, let $U_b$ be the sum in $U^{\otimes l}$ restricted to all words with exactly these counts. Write $t=b/l$. Then there exist types with
$$
                   H(U_b)/l=H(T)-o(1) .                           \tag{2}
$$
Indeed $H(T)=H(U)$ by left inverses. The number of types is at most $(l+1)^m$. Projecting onto one type uses a coordinate map on one label leg. Conversely adding all these tensors by folding a direct sum costs at most $wm\log(l+1)$ above their maximum value, w the width of the whole occupied set.

At each finite place, choose a common order of the labels and for each i choose that order or its reverse, **with both orientations present**. Put $J_{ik}$ equal to the first k labels in the order used on leg i, write $t_{ik}$ for their k-th weight and $t_{i,m+1}=0$. For a full column matrix A put
$$
 c_v(A)=-\log\max_I|\det A_I|_v,
$$
using all full-size row minors. The contribution from a single site i to the extraction cost in natural units is
$$
                 q_{iv}(t)=\sum_{k=1}^m(t_{ik}-t_{i,k+1})
                                       c_v(G_i[:,J_{ik}]).        \tag{3}
$$
For any local functional P at v,
$$
                 P(T)\ge l^{-1}P(U_b)-\lambda\sum_i q_{iv}(t).
                                                                    \tag{4}
$$
To prove this, perform integral row elimination as in [Exact](EXACT.md), in the ordered columns of leg i, eliminating extra rows too. The result has a square upper triangular block. The product of the first k pivots generates the ideal of maximal minors of the first k columns, as the row operations are unimodular. The pivot log costs on a word of type b therefore sum to $l q_{iv}(t)$ by summation by parts. Restrict the outputs of each triangular factor to words of the requested type (relabelling the output row indices back to the original labels). At least two orientations are opposite. Their simultaneous coordinate inequalities force the original word to equal both requested output words since all have the same sum of ordered indices. Every other label leg then has the same output word. The untouched tensor $\bigotimes_s W_{j_s}$ remains. The diagonal scalar is common to all words of that type. This proves (4).

For any limiting type t obtained along a subsequence in (2), integrate (4), using identical functionals for T and the type projections. We obtain
$$
 \boxed{\quad
 L(T)\le\tfrac12\mathcal H(t)+
         \mathbb E_\sigma\sum_j t_j\log\|\sigma W_j\|_F
                  +\sum_i\sum_{v\text{ finite}} n_v q_{iv}(t).\quad}  \tag{5}
$$
Here $\mathcal H(t)=-\sum_j t_j\log t_j$ and $\mathbb E_\sigma$ averages over all embeddings. More explicitly, first sum over any finite set of good rational primes together with all primes of denominators or nonunit maximal minor ideals. The omitted losses for the type projection are nonnegative since it is integral there. The geometric error in (2), times the fixed number of primes, vanishes as l grows. The log Frobenius norm of each projected tensor equals half the log of the multinomial count plus $\sum b_j\log\|\sigma W_j\|_F$ because the words have disjoint label coordinates. Now pass to the limit in l and then increase the finite prime set. All pivot terms are supported on a fixed finite set. This order avoids summing the $o(1)$ error over infinitely many places.

## 2. A raw label gives a quantitative margin

Suppose $G_1$ is the identity. Order all remaining legs by nonincreasing limiting weights (choose a subsequence with a fixed sorting order), and take the first in reverse. At embedding $\sigma$ put
$$
   a_j=\|\sigma W_j\|_F\prod_{i\ge2}\|\sigma G_i e_j\|_2,
        \qquad p_j=a_j^2/\sum_s a_s^2 .
$$
For $i\ge2$ let $V_{ik}$ be the Euclidean volume of the parallelepiped on the first k columns in the selected order, after embedding. Then
$$
 h_\infty(T)-L(T)\ \ge\ \mathbb E_\sigma\left[
   \tfrac12 D_{\rm KL}(t\|p)+
   \sum_{i\ge2}\sum_k (t_{ik}-t_{i,k+1})
       \log\frac{\prod_{j\in J_{ik}}\|\sigma G_i e_j\|_2}{V_{ik}}
                                     \right].                     \tag{6}
$$
Indeed $q_{1v}=0$. All other differences in (3) are nonnegative. The finite-place sum of each $c_v$ is at most the average log volume by selecting one fixed nonzero maximal minor, applying its product formula and bounding it by the complex volume. The raw label ensures $\|\sigma T\|_F^2=\sum_j a_j^2$. Subtract (5) to get (6). The right side is nonnegative by Hadamard and relative entropy. If even one embedding has two nonorthogonal columns on one transformed label leg, the minimum of the right side over all t is strictly positive: vanishing forces $t=p$, hence every weight positive, so the k=m volume ratio is strictly above one. The expression is continuous in each sorting chamber and agrees across ties.

## 3. No raw leg when the untransformed tail is transitive

Suppose a transitive permutation group of the m labels carries the list of $W_j$ to itself by simultaneous invertible maps on the tail legs and individual nonzero scalar factors. These scalar factors can be absorbed on one label leg. Then one may take $t_j=1/m$ in (5). Indeed permuting each maximizing type by the group preserves its geometric value. Take the product of one copy for each permutation in the group. This product is a restriction of the full balanced type of that longer length, by selecting the specified block types on one leg. Consequently the balanced type achieves (2) too.

For this case only full volumes remain. Write $V_i$ for the Euclidean m-volume of all columns of $\sigma G_i$. We have
$$
 L(T)\le\tfrac12\log m+
       \frac1m\mathbb E_\sigma\left[\sum_j\log\|\sigma W_j\|_F
                                      +\sum_i\log V_i\right]
                         \le h_\infty(T).                           \tag{7}
$$
The first estimate follows from (5). For the second normalize the $W_j$ to unit Euclidean norm and absorb their norms into the first matrix. The normalized starting tensor divided by $\sqrt m$ has uniform one-leg reduced densities on every label register since $d\ge2$. Applying singular value decompositions and Jensen to squared coordinates, as in [Diagonal](../DIAGONAL.md), gives precisely the second estimate.

For example the m columns $e_1,\ldots,e_{m-1},-\sum_{j<m}e_j$ on a single extra site have this symmetry, since their only dependence is the all-ones relation. More generally any m rays in projective dimension $m-2$ with all $(m-1)$-subsets independent reduce to this example after individual rescaling. Also any list of nonzero vectors indexed by a finite abelian group with entries given by a fixed set of characters is transitive by group translations, even if only one character row remains. Arbitrary additional weights can be moved into a full label leg. Thus retaining two full Fourier legs and truncating another still admits (7).

The residual cost of the untransformed tail in (5) was bounded by an external comparison. This is a transfer of that inequality, not an elementary replacement for it. In particular one must not infer a universal strict margin for all compressed tensors from (7).
