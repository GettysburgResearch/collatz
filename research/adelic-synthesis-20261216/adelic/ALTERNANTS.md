# A determinant bound with constant one at every placement

**Proposed elementary theorem.** This resolves the factor-two gap left by [All placements](../ALL_PLACEMENTS.md), including after changing the integral basis on the third register. It treats **any** nonsingular square matrix in this construction. The proof uses only the tensor functional axioms [here](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L117-L201) and elementary alternating products. Existence of the functionals is not needed for the restriction statement.

For a nonsingular integer $m\times m$ matrix V, take
$$
    T=\sum_{i=1}^m e_i\otimes e_i\otimes V e_i .
$$
The three points are arbitrary, possibly coincident, and their mean width is w. Let $P$ be any local tensor functional at p of scale $\lambda$, and H any geometric one. Then
$$
    \boxed{\quad H(T)-P(T)\le
         \frac{\lambda}{m}\,v_p(\det V)\log p.\quad}              \tag{1}
$$
More generally the right side is the local valuation of $\det V$ divided by m, over any nonarchimedean field. The estimate survives any number of untransformed copies of the label in place of the first two, provided at least one remains. The placements and the functional can be chosen independently at each prime.

## 1. A simultaneous integral restriction

Fix a positive integer k and set $l=km$. A word of length l on $1,\ldots,m$ is admissible if each letter occurs k times and the counts of letters in every prefix are weakly decreasing from 1 to m. Let $\mathcal W$ be the set of such words. If $u\in\mathcal W$, let $s_{i,h}$ be the position of the h-th copy of letter i. For each h we have
$$
                s_{1,h}<s_{2,h}<\cdots<s_{m,h}.
$$
On the tensor power of the last register take the integral linear map L whose coordinate indexed by u evaluates a pure tensor of l vectors by
$$
        L_u(z_1\otimes\cdots\otimes z_l)=
           \prod_{h=1}^k \det[z_{s_{1,h}},\ldots,z_{s_{m,h}}].
$$
These are multilinear because every vector occurs exactly once. In particular
$$
                  L V^{\otimes l}=(\det V)^k L.                   \tag{2}
$$
Write $e_v=e_{v_1}\otimes\cdots\otimes e_{v_l}$. The submatrix
$A=(L_u(e_v))_{u,v\in\mathcal W}$ is upper triangular in increasing lexicographic order with diagonal one. Indeed $L_u(e_u)=1$, and any word giving a nonzero value must have a permutation of the m letters in each of the ordered position groups of u. The lexicographically least such assignment is u itself. Thus $A^{-1}$ is integral, with no denominators even at small primes.

In $T^{\otimes l}$ the first two labels are both the original word. Project each of those registers onto $\mathcal W$ by coordinate deletion. On the last register apply $A^{-1}L$. Equation (2) gives exactly
$$
          (\det V)^k\sum_{u\in\mathcal W} e_u\otimes e_u\otimes e_u .
                                                                    \tag{3}
$$
All maps are integral simultaneously at all primes. At coincident sites their tensor product is still an integral map there. Neither antisymmetrization on all sites nor division by a factorial is involved.

## 2. Almost no loss of labels in exponential scale

Here is an elementary count along a sufficient sequence of k. Fix q and begin a word with $(m-i)q$ copies of each i in ascending letter order. Next use q consecutive blocks, each an arbitrary ordering of q copies of every letter. Finish with $(i-1)q$ copies of each i, also in ascending letter order. The initial gaps of q between successive counts prevent any prefix violation in the middle blocks. The finish raises each count to the common value $k=q(q+m-1)$ after raising all earlier letters. Therefore
$$
          |\mathcal W|\ge\left(\frac{(mq)!}{(q!)^m}\right)^q,
     \qquad \frac{\log |\mathcal W|}{mk}\longrightarrow\log m .
$$
For the limit one may simply bound the central multinomial coefficient below by $m^{mq}/(mq+1)^m$, since moving one copy from a larger count to a smaller one never decreases the coefficient when the counts differ by at least two. The trivial upper bound is $m^{mk}$ for the word count.

## 3. Consequence for the global bill

By geometric invertibility, $H(T)=w\log m$. The restriction (3) gives
$$
      lP(T)\ge w\log|\mathcal W|-k\lambda v_p(\det V)\log p .
$$
Divide by l and use §2, proving (1) even for $w=0$. The direct-sum evaluation of (3) is valid with repeated sites by grouping and removing unused coordinates there. Summing over the primes gives
$$
   \boxed{\quad
     \lambda^{-1}\sum_p(H(T)-P_{p,\lambda}(T))
       \le \frac{\log|\det V|}{m}
       \le \log\|V\|_{\mathrm F}-\tfrac12\log m.\quad}            \tag{4}
$$
The last step is the arithmetic-geometric mean inequality on squared singular values. Thus no choice of triangular placement or unimodular integral change on the last leg of [the orbit tensor](../ONE_TENSOR.md) can charge more than the determinant amount, at **any** scale. This also works for expectations. The constant one is attained at all placements by a scalar multiple of the identity. For general V the collinear lower estimate of One tensor attains it in the small-scale limit when $|\det V|>1$.

The conclusion concerns a shared label with a single transformed register. A network in which no register retains the original label need not admit the word restriction used here. The argument does not assert that arbitrary tensors are paid for by one square matrix.
