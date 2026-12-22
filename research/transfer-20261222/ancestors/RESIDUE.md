# Degree on the upper bits of the moving ancestor test

**PROPOSED.** Here the score is prediction on uniformly sampled **ordinary binary lifts** of a prescribed lower word, as in [Prefix](PREFIX.md). All degrees are over $\mathbb F_2$. The key lower bound works for any subset missing one trit.

* For **arbitrary** low words, any sequence of moving least-ancestor indicators $1-B_{t,L}$ of positive lower density needs degree $d/\sqrt n\to\infty$ for vanishing error. This lower bound does not limit $t$ and only requires $L\ge t+1$.
* For a low word of **all ones** in either regime of Prefix, this order is sufficient as well, with no hypothesis on the density. At $d=o(\sqrt n)$ the best accuracy is the majority accuracy plus $o(1)$, using the [every-frequency estimate in note 207][A]. In the unlimited-clock experiment with $t=\lfloor n/20\rfloor$, this majority accuracy converges to a value between $0.504$ and $0.521$ by [Signed](SIGNED.md).

## 1. Concentration on a single residue

Write $b_N(d)=\Pr\{\operatorname{Bin}(N,1/2)<N/2-d\}$. Let $P$ have degree at most $d$ on $N$ bits, and let $r(x)$ be a constant plus a linear combination of those bits modulo three with every coefficient nonzero modulo three. For each $a\in\mathbb Z/3$,
$$
    \Pr(P=1,\ r\ne a)\ \ge\ b_N(d)\Pr(P=1).                      \tag{1}
$$
In particular we make no uniformity assumption on the support of $P$.

To prove this let $G=\omega^{r-a}$ over $\mathbb F_4$ as in [Trits §2](TRITS.md). In the Boolean function algebra let $V_k$ be the space of multilinear polynomials of degree at most $k$, where $k$ is the largest integer strictly below $N/2-d$. If $k<0$ the claim is trivial. The image $P V_k$ has dimension at least $\Pr(P=1)\dim V_k$. Indeed there is a set of $\dim V_k$ coordinate points where evaluation on $V_k$ has full rank. Translate that set by a uniformly random XOR. Evaluation still has full rank, since bit flips preserve degree. Some translate meets the support in at least the asserted number of points, and multiplication by $P$ keeps all those independent evaluations.

On the image $P V_k$ all degrees are at most $d+k<N/2$. Multiplication by $G-1$ is injective there by the shifted-variable proof in Trits §2, since multiplication by $G$ sends this space to degrees at least $N-d-k$ in the shifted basis. Its image lives on the support of $P$ outside the specified residue. Comparing dimensions proves (1).

## 2. Omitting just one of three residues

Now let $0<m<n$ and write $r=r_L(x)+r_H(y)$ where $x,y$ are independent groups of $m,n-m$ bits. A constant may be included in either part. Put $s=\Pr(P=1)$ and $q=\Pr(P=1,\ r=0)$. Then
$$
          \boxed{\quad q\ge \tfrac14\,b_m(d)b_{n-m}(2d)s^2 .\quad} \tag{2}
$$
Any forbidden residue can be used by adjusting the constant.

At fixed $y$, write $a_i=\Pr_x(P=1,r=i)$ and $s_y=\sum a_i$. By (1) on the low group, $\min(a_1,a_2)+a_0\ge b_m(d)s_y$. Consequently
$$
   2a_1a_2 \ge (a_1+a_2)\min(a_1,a_2)
        \ge b_m(d)s_y^2-2a_0.
$$
Take independent $x,x'$ with the same $y$. The mass of $P(x,y)P(x',y)=1$ on pairs with $r_L(x)\ne r_L(x')$ is at least $\mathbb E_y(2a_1a_2)\ge b_m(d)s^2-2q$. But for each such pair, unless one of the two full residues equals zero, the high part $r_H$ is forced to one residue. Apply (1) to that product in the high bits, using degree $2d$, and average to get
$$
                  2q\ge b_{n-m}(2d)\big(b_m(d)s^2-2q\big).
$$
This implies (2).

Thus any degree-$d$ indicator approximating a set of measure $\alpha$ which avoids residue zero, with error $\epsilon$, must satisfy
$$
        \epsilon\ge\tfrac14\, b_m(d)b_{n-m}(2d)
                              (\alpha-\epsilon)_+^2 .
$$
Take $m=\lfloor n/3\rfloor$. At $d=O(\sqrt n)$ both binomial tails are bounded below away from zero. In the exact case even one point of the set forces $d\ge \min(m/2,(n-m)/4)$.

## 3. Moving ancestors

On $x\equiv2\bmod3$ the earlier parent $(2x-1)/3$ is smaller and can continue to $T^t x$ within $t+1$ steps. The least-ancestor indicator therefore omits this residue. Since the coefficients of the free raw bits in $x$ are powers of two, (2) applies to every prescribed lower word.

For the all-ones word, (4) of Signed reduces the test at arbitrary fixed error to a bounded trit table with depth depending only on the error. The largest allowed limiting mass of $B_{t,L}$ is at most $\mathcal H(F_\infty=1)<0.496$ even when $t,L-t$ do not grow, by the same finite cutoff and containment. Thus $1-B_{t,L}$ has positive lower density. For $d/\sqrt n\to\infty$ use the counting polynomial of Trits §4 on each fixed trit table. For $d=o(\sqrt n)$ use the same section's every-frequency argument. Here the coefficient of bit $i$ modulo a fixed $3^J$ is $2^{t+i}$, so the selected indices still have a common unit coefficient. The affine constant is harmless. First take a fixed trit depth and then increase it. The lower at the square-root scale and sufficiency above it require no results from the Anthropic note.

The same reasoning works for any uniformly bounded $t$ and arbitrary fixed lower words whenever the complementary probability is bounded below, via Prefix (1). That error has a factor depending on $t$, so the upper bound at the indicated scale is not asserted for general growing lower words.

[A]: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound/lean/ModThree/Statements.lean
