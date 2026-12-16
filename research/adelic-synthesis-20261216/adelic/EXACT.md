# Opposite triangular maps give the exact determinant at all sites simultaneously

**Proposed theorem.** This strengthens [Global](GLOBAL.md) by removing every auxiliary prime factor. It also gives an alternative proof of the all-leg local estimate in [Diagonal](../DIAGONAL.md). All maps are integral at every finite place and the same maps give the identity below over the number field. No asymptotic typicality, almost-everywhere choice of frames, or external spectral theorem is required.

Let $K$ be a number field with integer ring $\mathcal O$, $d\ge2$, and $G_i\in\mathrm{GL}_m(K)$, $1\le i\le d$. Write
$$
 D_r=\sum_{j=1}^r e_j^{\otimes d},
 \qquad T=\left(\bigotimes_{i=1}^d G_i\right)D_m.
$$
For **every** $k\ge1$ let $l=mk$ and $N=l!/(k!)^m$. There exist $N\times m^l$ matrices $F_i$ over $\mathcal O$ with
$$
       \boxed{\quad \left(\bigotimes_{i=1}^d F_i\right)T^{\otimes l}
              =\left(\prod_i\det G_i\right)^k D_N .\quad}          \tag{1}
$$
The $F_i$ can be built from one fixed row per leg of length $m^m$, independent of k. In particular their log Frobenius norms are $O(l)$ at all embeddings, for fixed original data. The input matrices and T itself need not be integral.

## 1. A fixed row with triangular support

For any $G\in\mathrm{GL}_m(K)$ seek a single integral row f on $(K^m)^{\otimes m}$ such that
$$
   f G^{\otimes m} e_{(1,2,\ldots,m)}=\det G,\qquad
   f G^{\otimes m} e_v=0\quad\text{if any }v_s<s.                 \tag{2}
$$
Here $e_v=e_{v_1}\otimes\cdots\otimes e_{v_m}$. We can also ask for the opposite support by replacing $v_s<s$ with $v_s>s$.

First work over the localization at any nonzero prime ideal. By elementary row operations over this discrete valuation ring write $G=A B$ with A unimodular and B upper triangular over K. Indeed one can first clear a common denominator, then select a nonzero entry of least order in the first column, move it to the top and use integral multiples of it to clear the lower entries. Continue in the complementary square and divide the resulting triangular factor by the common denominator. Starting at the last column and eliminating upward gives lower triangular B if desired. The integral row
$$
       (\det A)\, e_{(1,2,\ldots,m)}^t (A^{-1})^{\otimes m}
$$
solves (2), as the diagonal product of B is its determinant.

These are **linear equations** for f, with the same right side at every localization. Clear a common denominator in the equations. Existence of a global integral solution means the right side has zero class in the cokernel of the resulting matrix over $\mathcal O$. This holds because the class vanishes in every localization: if a class were nonzero, a maximal ideal containing its proper annihilator would give a localization in which the class is still nonzero. This proves (2) over $\mathcal O$, for either requested orientation. Computation, if desired, is a fixed integer linear system in an integral basis. There is no requirement to triangularize G globally by unimodular operations.

## 2. Balanced words and opposite orientations

Index the N rows by words w of length l containing exactly k copies of each symbol. For each w partition the positions into k ordered groups: in group h take the h-th occurrences of $1,2,\ldots,m$ in that order, regardless of their order in the word. Apply the fixed row of (2) to each group and multiply the results to get row w of F. This gives
$$
    (F G^{\otimes l})_{w,w}=(\det G)^k,\qquad
    (F G^{\otimes l})_{w,v}\ne0\ \Longrightarrow                 v_s\ge w_s\quad\text{for all }s .
$$
The reverse inequalities hold for the opposite orientation. Each row is a permutation of $f^{\otimes k}$, so its Euclidean norm at each embedding is the k-th power of that of f. This proves the map norm estimate.

Use the first orientation on leg 1, the opposite on leg 2, and either orientation on every other leg. A term with original word v contributing to the output at $(w_1,\ldots,w_d)$ requires
$$
              w_{1,s}\le v_s\le w_{2,s}\qquad(1\le s\le l).
$$
All retained words have coordinate sum $km(m+1)/2$. Summing therefore forces equality in every position. Thus v is itself balanced and equals both $w_1,w_2$. The same sum argument forces $w_i=v$ on every other leg. The diagonal coefficient is exactly the one in (1), which proves the identity. In particular the argument works even when d is odd. Symmetrizing or alternating all legs together would not justify it.

## 3. Consequences and limits

Since $m^l/(l+1)^m\le N\le m^l$, $l^{-1}\log N\to\log m$. Here the balanced type is a largest multinomial class by moving one letter between counts differing by at least two. For arbitrary occupied positions of width w and any local tensor functional P with scalar value $-\mathrm{val}$,
$$
          lP(T)\ge w\log N-k\sum_i\mathrm{val}(\det G_i).
$$
The geometric value is $w\log m$ by invertibility. Taking the limit gives the exact determinant bound of Diagonal, with a single simultaneous integral construction. If T has integral entries, already $k=1$ implies $\prod_i\det G_i\in\mathcal O$. When using the construction globally one must still account for the exponential archimedean norm of the maps. The height conclusion in Diagonal uses the singular values of the original matrices and does not need to charge those maps.

The construction requires a full basis of transformed labels at each site. A rectangular projection at one site or a sum with more underlying labels than the dimension can defeat step (2). Thus the obstruction concerns this class of orbit encodings, not all possible constructions.

For rational matrices there is an elementary implementation using ordinary Hermite row operations. Clear a denominator and use the Euclidean algorithm to triangularize each matrix over the integers by a unimodular row change. Undo the scalar denominator in the triangular block. This produces a globally integral row in §1 immediately. Run `python -B check_exact.py` to verify the full output on 16 small rational constructions with two to four legs. The script uses the standard library only.
