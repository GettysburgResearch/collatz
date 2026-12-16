# A determinant barrier for all independent label transformations

**PROPOSED theorem.** This extends the typical-direction argument in [One tensor](ONE_TENSOR.md) and [Smith](SMITH.md) to simultaneous, possibly different, transformations at **every** site. It answers the open basis question at the end of [All placements](ALL_PLACEMENTS.md). It applies in particular to any choice of integral bases, any real placement and any positive scale for the orbit construction there. Collatz is open.

## Theorem

Place $d\ge2$ legs of dimension m at arbitrary points in a Euclidean plane, with occupied set S and width $w=W(S)$. Let
$$
 D=\sum_{j=1}^m e_j^{\otimes d},\qquad
 T=(G_1\otimes\cdots\otimes G_d)D,\qquad G_i\in\mathrm{GL}_m(K)
$$
for a number field K. Suppose the **entries of T** are algebraic integers. The individual transforms may have denominators. For any local functional at a place $v\mid p$ with scale $\lambda>0$ in the sense of the [December 14 simultaneous comparison][A], normalized by $|p|_v=p^{-1}$,
$$
 \boxed{\quad H(T)-P_{v,\lambda}(T)
  \le \frac{\lambda}{m}\sum_i -\log|\det G_i|_v.\quad}               \tag{1}
$$
This is a purely local result. With the specified distribution of places, the global comparison therefore has a fixed margin
$$
 \boxed{\quad
 \sum_p\mathbb E[H(T)-P_{v,\lambda}(T)]
    \ \le\ \lambda\left(h_\infty(T)-\tfrac12\log m\right).
 \quad}                                                          \tag{2}
$$
Only the functional axioms and place distribution are inputs. We do not use the global height inequality to derive (2). In particular there is no possible gain over the determinant budget by placing the sites off a line, changing all of their integral bases separately, or factoring the transformation over a number field. The margin is sharp for scalar multiples of D.

## 1. Disjoint repair coordinates

Work first in a discrete valuation ring R with residue field k. Let $U_1,\ldots,U_d$ be unimodular matrices of order M. Retain any $M-c_i$ rows of $U_i$, obtaining $L_i$. The tensor $(\bigotimes_i L_i)D_M$ admits an **integral restriction** to a diagonal with at least $M-\sum_i c_i$ labels if this number is positive. Here $D_M$ denotes the size M diagonal of order d.

For each i the row span of $L_i$ is the kernel in $R^M$ of a surjective linear constraint $C_i$ with $c_i$ rows, obtained from the complementary coordinates in the unimodular basis. Process the legs in order. Choose a subset $B_i$ of columns of $C_i$ on the labels still available which generates its column module on those labels. It has size at most $c_i$: the module is free of rank at most $c_i$ over a DVR, and a basis modulo its own maximal-ideal multiple lifts from a subset of the generators by Nakayama's lemma. Remove $B_i$ from availability. This uses the quotient of the **column module itself**, important if an earlier removal made all remaining columns divisible by the uniformizer.

Let J be the final unused set. For each $j\in J$ the vector $e_j$ can be corrected by a linear combination of coordinates in $B_i$ to belong to $\ker C_i$. Use the resulting vectors as rows of integral linear combinations of $L_i$. On J they read the identity. Every other coordinate occurs in the corrections for at most one leg, so for $d\ge2$ its contribution to the restricted tensor is zero. This proves the claim. For $c_i=0$ no correction is needed.

## 2. Truncating each Smith decomposition simultaneously

Locally factor $G_i$ as an integral unimodular map, a diagonal of uniformizer powers (possibly negative), and another integral unimodular map $U_i$. Let the diagonal valuations in natural units be $u_{ij}$, with average $\mu_i=-\log|\det G_i|_v/m$. Unimodular maps at the output can be removed at no cost.

In the l-th tensor power group each leg with its copies, so $M=m^l$. Fix $\epsilon>0$. On leg i retain the strings with sum of their l valuations at most $l(\mu_i+\epsilon)$. Their count is $M-o(M)$ by the weak law for uniform strings in a fixed finite alphabet. These strings concern the matrix, independently of how any dynamical observations were obtained. Multiply the inverse diagonal on the retained strings by a scalar $b_i$ of valuation the least value in the local value group at least $l(\mu_i+\epsilon)$, and set all other outputs to zero. The resulting operation is integral even if some $b_i$ have negative valuation.

This leaves the retained rows of $U_i^{\otimes l}$ times $b_i$. Apply §1 in the localization of the ring of integers at v to all legs simultaneously. After a further integral restriction the result is $\prod_i b_i$ times a diagonal with $M-o(M)$ labels. All maps can be taken over K. Thus
$$
 lP_{v,\lambda}(T)\ \ge\
 w\log(M-o(M))-\lambda\sum_i\big(l(\mu_i+\epsilon)+O_v(1)\big).
$$
The geometric value is $w\log m$ by invertibility and the direct-sum rule. When several sites coincide, diagonal labels on the grouped legs can be included and extracted by coordinate maps. Divide by l, let l grow and then let $\epsilon$ decrease to zero. This proves (1).

## 3. Real and complex cost

At each embedding, take singular value decompositions of the $G_i$. The left unitaries do not affect the norm. The right unitaries take $D/\sqrt m$ to a unit tensor whose squared coordinates form a probability distribution with **every one-leg marginal uniform**. Indeed each one-leg flattening originally has orthogonal rows of equal norm since $d\ge2$, and unitary operations preserve that property. With $\sigma_{ij}$ the singular values, Jensen's inequality gives
$$
 \log\|T\|_F
 =\tfrac12\log m+\tfrac12\log\mathbb E\prod_i\sigma_{i,J_i}^2
 \ \ge\ \tfrac12\log m+\frac1m\sum_i\log|\det G_i|.
$$
Apply the number field product formula to the determinants and average over embeddings. This gives (2), including over fields in which only the factorization is defined. At all but finitely many places the maps are unimodular, so no interchange issue occurs.

## 4. Structural consequence for the orbit problem

If a tensor of format $m\times\cdots\times m$ has full rank m in each one-leg flattening and has an exact decomposition into m pure terms over the algebraic numbers, the m vectors on each leg form a basis. Taking a common field puts it under (2). In particular a square date-label construction with enough redundant copies to recover the labels and a single invertible interpolation matrix cannot force a violation of simultaneous comparison. This statement includes $m=1$ with zero margin. It does not cover arbitrary tensors of larger tensor rank, rectangular compressions, or degenerations with unbounded denominators in a limiting parameter.

A candidate way past the obstruction is to let *different dates contribute to the same basis positions* through overlapping sums of time indices. The [lag tensor](rank/HANKEL.md) and its erasure test begin this program. The arithmetic task is to derive a cheap decomposition from the non-descent hypothesis at the precision of that test. A decomposition simply listing all dates need not be cheap.

[A]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L117-L295
