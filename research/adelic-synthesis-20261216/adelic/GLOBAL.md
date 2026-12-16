# One simultaneous integral restriction for all transformed legs

**Proposed theorem.** Upgrade the placewise proof of [Diagonal](../DIAGONAL.md) to a single set of global integral maps. For one transformed leg [Alternants](ALTERNANTS.md) has no scalar overhead at all. Here every leg can be transformed independently. The maps may depend on the fixed matrices, but work simultaneously at all places and all placements.

Let $K$ be a number field, $\mathcal O$ its ring of integers, and
$$
 D_M=\sum_{j=1}^M e_j^{\otimes d},\qquad
 T=(G_1\otimes\cdots\otimes G_d)D_m,\qquad
 d\ge2,\quad G_i\in\mathrm{GL}_m(K).
$$
Call a finite place bad if any of the $G_i$ or their inverses have a nonintegral entry there. Let R be the product of the distinct rational primes below bad places, with empty product one. Put $l=mk$, $M=m^l$ and $h=\lceil l^{2/3}\rceil$.

There is a set J of labels of size at least $M(1-O(l^{-1/3}))$ and an $\mathcal O$-linear matrix $F_i$ of size $|J|\times M$ on each leg, with
$$
 \boxed{\quad
       (F_1\otimes\cdots\otimes F_d)T^{\otimes l}
            =R^{dh}\left(\prod_i\det G_i\right)^k D_{|J|}.\quad}    \tag{1}
$$
Each $F_i$ has log Frobenius norm $O(l)$ at every embedding. All constants may depend on the original matrices and field. No integrality assumption on T or on the individual matrices is needed. The proof works with $h$ replaced by any integer between $\sqrt l$ and l, and the fractional loss of labels by $O(l/h^2)$ when this is below one.

## 1. Prescribe corrections separately at each bad place

Write
$$
         \alpha_i=(\det G_i)^k R^h.
$$
At a bad place v use the normalized discrete order $\operatorname{ord}_v$ and its valuation ring $\mathcal O_v$. Decompose $G_i=A\operatorname{diag}(\pi^{u_s})U$ with A and U unimodular over that ring, and $\pi$ a local uniformizer. The $u_s$ may be negative. A row y with integral coordinates is acceptable at v if
$$
                    \alpha_i y (G_i^{-1})^{\otimes l}
                    \in\mathcal O_v^{M}.                           \tag{2}
$$
It suffices that $y(U^{-1})^{\otimes l}$ vanish in the coordinates with
$$
             u_{s_1}+\cdots+u_{s_l}>\operatorname{ord}_v(\alpha_i)
                     =k\sum_s u_s + h\operatorname{ord}_v(R).
$$
There are $c_{iv}=O(Ml/h^2)$ such coordinates by Chebyshev for uniform independent choices in a fixed finite alphabet, since $\operatorname{ord}_v(R)\ge1$. Define $C_{iv}$ to have as rows the transposes of the corresponding columns of $(U^{-1})^{\otimes l}$. Its entries are integral at v.

Process the legs in order. For leg i, using only labels not yet removed for earlier legs, choose for **each** bad place v a subset $B_{iv}$ of at most $c_{iv}$ labels whose columns generate the column module of $C_{iv}$ on the available set. Indeed this module is free of rank at most $c_{iv}$ over a discrete valuation ring. Reduce the given generating list modulo the uniformizer times that module, select a basis from the images and lift it. The selected elements generate by Nakayama, also when all available columns vanish modulo the uniformizer in the ambient free module. Now remove the union $B_i=\bigcup_v B_{iv}$ from availability. The sets $B_i$ are disjoint, and all removals together cost $O(Ml/h^2)$ labels because the number of bad places is fixed. Let J be the remaining set.

For each $j\in J$ there are local rows
$$
 y_{ijv}=e_j^t+\sum_{b\in B_i}c_{ijvb}e_b^t,\qquad
                   c_{ijvb}\in\mathcal O_v,
$$
with $C_{iv} y_{ijv}^t=0$. In particular they satisfy (2). Exact equality of these kernels across places is unnecessary.

## 2. Impose only the precision the inverse needs

For a constant $C_0$ independent of l, all entries of
$\alpha_i(G_i^{-1})^{\otimes l}$ have discrete order at least $-C_0 l$ at each bad place. This follows by multiplying the fixed entries and using $h\le l$. Take a positive integer $N> C_0 l$ with $N=O(l)$. Choose coefficients $c_{ijb}\in\mathcal O$ satisfying
$$
              c_{ijb}\equiv c_{ijvb}\pmod {\mathfrak p_v^N}
                   \qquad\text{for every bad }v .
$$
Such coefficients exist by the Chinese remainder theorem and the equality of the finite quotients before and after completion. Form $y_{ij}$ by replacing the local coefficients by these global ones. At each bad v the error in (2) has positive order. At every other finite place all factors are already integral, including $\alpha_i$. Thus the rows
$$
                      F_i[j,:]=\alpha_i y_{ij}(G_i^{-1})^{\otimes l}
$$
are globally integral.

For a height estimate reduce each coefficient in a fixed integral basis modulo $R^N$. This preserves all the required congruences since $R^N\mathcal O\subset\prod_{v\ \mathrm{bad}}\mathfrak p_v^N$. The coefficients are now bounded by $\exp(O(l))$ at every embedding. The same bound holds for $\alpha_i$, the entries of the tensor power of the inverse, and the number of entries in any sum, proving the asserted norm bound.

## 3. Exact output

After cancellation of the inverse, label j in J is read as its basis vector at every leg. Each other label belongs to corrections on at most one leg, hence contributes zero to the tensor product since $d\ge2$. This proves (1) as an identity over K. Its accuracy does not depend on the chosen local precisions beyond the integrality requirement.

If the occupied set has width w, (1) implies
$$
 l P(T)\ge w\log|J|+\sum_i P(\alpha_i)
$$
for every local tensor functional P. The same restriction works at all places. Dividing by l and taking the limit recovers the exact local determinant bound in Diagonal. The archimedean estimate on the **maps** is exponential in l, not subexponential. Any use of those maps in a separate height inequality must charge their actual cost.
