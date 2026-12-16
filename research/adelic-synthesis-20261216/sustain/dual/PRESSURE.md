# Exact moment growth in the tilted ternary law

**PROPOSED.** We compute the growth of every moment of order greater than one of the densities $h_q(\cdot;2)$ from [Mass](MASS.md). The constants in the comparison are independent of q. This controls concentration even on very small ternary sets but also exhibits why ordinary Hölder bounds at the positive edge lose too much.

Write $\sigma=\sigma_2$ for the stationary law of [Law](LAW.md), $L=3^q$, $\sigma_q(z)=\sigma(z+L\mathbb Z_3)$, $h_q=L\sigma_q$. A reversed coding word stopped at its q-th one has, in forward order, q blocks $10^{a_i-1}$ with $a_i\ge1$. Write $m=\sum_i(a_i-1)$. It contributes mass
$$
              P(w)=(3/4)^q4^{-m}
$$
to precisely one cylinder, defined by the intercept $B_w$ as in [Inverse](INVERSE.md). For every fixed $v>1$,
$$
 \boxed{\quad
 \sum_{z\bmod L}\sigma_q(z)^v\asymp_v
         \left(\frac{3^v}{4^v-1}\right)^q,\qquad
 \int h_q^v\,d\mu\asymp_v
         \left(\frac{3^{2v-1}}{4^v-1}\right)^q .\quad}             \tag{1}
$$
For instance the second moment of the density grows as $(9/5)^q$. At infinite order,
$$
             (9/4)^q\le\max_z h_q(z)\le 2(9/4)^q.                 \tag{2}
$$

## 1. The upper bound with overlaps

The sum of $P(w)^v$ over all words at this depth is exactly $(3^v/(4^v-1))^q$, by q geometric series. This gives the lower bound. For the upper bound group words by $A\le 1+R_w<2A$ with $A=1,2,4,\ldots$. For fixed cylinder and length, there are at most $3A$ such words, since $0\le B_w<2A\cdot3^q$, the cylinder fixes $B_w$ modulo $3^q$ at this length, and each intercept identifies at most one word.

In a single cylinder and group, write the word weights in decreasing order $b_1,b_2,\ldots$, repeating multiplicities. Each block of $3A$ positions has weights at most one quarter of those one block earlier, coordinate by coordinate. This follows because equal weights correspond to the same length, and successive distinct weights fall at least geometrically. Hence
$$
 \left(\sum_i b_i\right)^v
 \le (4/3)^v(3A)^{v-1}\sum_i b_i^v .
$$
The normalized weights $P(w)^v/\sum P(w)^v$ are independent blocks with geometric parameter $1-4^{-v}$ for the count of extra zeros. Under this law the one-block inverse gain $V=2^{a_i}/3$ satisfies
$$
   \mathbb E V^v = (2/3)^v\frac{1-4^{-v}}{1-2^{-v}}
                =(2/3)^v+(1/3)^v<1.
$$
As $R_w$ is one third the sum of successive prefix products of V, starting at 1 and ending after $q-1$ blocks, Minkowski gives $\|1+R_w\|_v\ll_v1$ uniformly in q. The total normalized $v$-mass in the group is therefore $O_v(A^{-v})$. Combining these bounds and summing over the cylinders, the $\ell^v$ norm of that group's contribution is at most
$$
            O_v(A^{-1/v})\left(\sum_w P(w)^v\right)^{1/v}.
$$
The geometric sum over groups converges. This proves (1).

For (2), every word of excess m has
$$
             R_w\le 2^m\cdot\frac13\sum_{i<q}(2/3)^i<2^m.
$$
There are at most $2^m$ possible intercepts in one residue class, at this fixed m. Sum $2^m4^{-m}$ for the upper bound. The all-ones word at $-1$ gives the lower bound.

## 2. What this comparison misses

For any collection of $K$ trit cylinders, Hölder and (1) give an upper bound for its $\sigma$ mass of order
$$
 K^{1-1/v}\left(\frac{3^v}{4^v-1}\right)^{q/v}.
$$
Even taking the best high moment cannot handle a single arbitrary residue on the scale $3^{-q}$ needed in [Mass §4](MASS.md). In fact the odd representative of $-1$ is $2L-1$ and is far from the positive edge. The sign and size of the representatives matter, even when all orders of the unweighted moment growth are available.
