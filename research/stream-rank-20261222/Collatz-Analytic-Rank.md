# A conditional Collatz test from analytic rank

**Proposed transfer · 22 December 2026**

This note separates an algebraic step from the proposed analytic work in the GettysburgResearch Collatz repository. I have not verified those upstream analytic arguments. The point of using four coordinates is that a binary tensor can have low partition rank using different pairwise cuts in different summands. A lower bound on one matrix flattening would not exclude that.

## 1. What the test asks

Let $U_1,\dots,U_4$ be independent uniform integers in $[N,2N)$, put $X=N^4$, and write $V=\prod_i U_i$. Use the ordinary shortcut $T(2z)=z$, $T(2z+1)=3z+2$. The table $M_N$ has one bit per tuple, equal to one when $V$ reaches 1 within $\lceil 8\ln X\rceil$ steps. Write $H(V)$ for eventual hitting and $p$ for its ordinary natural density when it exists.

For a binary table $B$ of this shape take its multilinear extension in **one-hot coordinates**, over $\mathbb F_2$:

$$
 \mathcal B(z_1,z_2,z_3,z_4)=
 \sum_{i_1,\ldots,i_4}B(i_1,i_2,i_3,i_4)\prod_{j=1}^4 z_j(i_j).
$$

Each $z_j$ is a vector of $N$ independent fair bits. Set

$$
 \beta(B)=\mathbb E_z(-1)^{\mathcal B(z)}
         =\Pr_{z_1,z_2,z_3}\{\mathcal B(z_1,z_2,z_3,\cdot)=0\},
 \qquad \operatorname{arank}(B)=-\log_2\beta(B).
$$

The probability identity is character orthogonality in the last variable. The bias here concerns the XOR of entries in a random Cartesian subtable. It is **different** from the excess of zeros over ones among entries. For example the identity matrix has density of ones $1/N$ and analytic rank $N$ in the corresponding two-coordinate definition.

**Conditional claim.** Under the assumptions in §2, any sequence $B_N$ with analytic rank $o(\log X)$ satisfies

$$
 \Pr(B_N\ne M_N)=p+(1-2p)\mathbb E B_N+o(1)
                   \ge\min(p,1-p)-o(1).                 \tag{1}
$$

Thus no such sequence beats the better constant guess by a fixed advantage. With the density assumption below, Collatz is equivalent to existence along an unbounded sequence of $N$ of binary approximants satisfying

$$
      \Pr(B_N\ne M_N)=o(1),\qquad
      \beta(B_N)\ge X^{-o(1)}.                            \tag{2}
$$

The table in (2) may be corrected on a vanishing fraction of entries. That flexibility is essential for the easy direction. When Collatz holds, the all-ones tensor works under the horizon hypothesis. It is the product of four linear forms, hence has partition rank at most one and constant bias. In the opposite direction even one failure forces $0<p<1$ under the density input, contradicting (1).

## 2. Assumptions and exact scope

The ingredients from the repository are **proposed** results, used as hypotheses. The table with eventual entries $H(V)$ needs only the first two items. The explicitly timed table additionally needs item 3.

1. Assume $p$ exists, is positive, and is below one if any start fails, as in [PR 237, Applications](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/APPLICATIONS.md).
2. Assume the degree-one, one-arm positive-weight transfer in [PR 237, Coarse §1](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md) and the uniform **power saving in the oscillatory test** in the proof of hypothesis 3 of [All Products](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/ALL_PRODUCTS.md), for four factors. Specifically use $I=[1,16]$, $P_1(v)=v$, $A=13$. The unrestricted product weight satisfies the two domination conditions there. The oscillatory estimate is required uniformly over products of four factors bounded by one, each missing its corresponding coordinate. The limiting statement of independence alone would not suffice.
3. For the finite version assume $\Pr(H(V)\ne M_N)=o(1)$ for the **four-factor** law. This is the late-time input suggested by [PR 239, Products](https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/PRODUCTS.md) and [Wires](https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/WIRES.md). Those files discuss two and three factors respectively. This note does not assert that the four-factor version was already proved there. Equivalently given item 2 it suffices to assume $\mathbb E M_N\to p$, since $M_N\le H(V)$.

The algebraic input is the fixed-order linear comparison $\operatorname{prank}\le C_4\operatorname{arank}$ over $\mathbb F_2$ in [Anthropic note 211](https://github.com/anthropics/crypto-notes/tree/main/notes/000211-partition-rank-vs-analytic-rank), also given in [Chen and Ye, arXiv:2611.30721](https://arxiv.org/abs/2611.30721). I use the stated comparison, without independently checking either full proof. The linear bound matters at the $o(\log X)$ threshold.

## 3. The transfer

Write $r=\operatorname{prank}(\mathcal B)=o(\log X)$. On evaluating a partition decomposition at basis vectors,

$$
 B(u)=\bigoplus_{j=1}^r g_j(u_{S_j}) h_j(u_{S_j^c})
$$

for nonempty proper $S_j\subset\{1,2,3,4\}$, with both factors taking binary values. A partition may change from term to term. For each term use the exact identity

$$
 (-1)^{gh}=\mathbf1_{g=0}+\mathbf1_{g=1}(-1)^h .
$$

Expand the product over $j$. Each of the at most $2^r$ terms is a product of functions bounded by one on proper subsets. Assign each factor to one coordinate it omits and multiply all factors assigned to the same coordinate. This gives a product of four functions, each missing its assigned coordinate. Since $B=(1-(-1)^B)/2$, its expansion costs at most $1+2^r=X^{o(1)}$ terms. If the oscillatory estimate is given for nonnegative factors only, split each of the four signed functions into positive and negative parts, costing at most a constant factor of 16.

Now form **one** nonnegative weight

$$
             w_B(v)=X\,\mathbb E[B(U)\mathbf1_{V=v}].
$$

It is bounded above by the unrestricted product weight. Hence the interval and binary concentration tests follow by domination. For the oscillatory test, expand $B$ as above **only at this step**. The assumed bound on each short interval of length at most $L=X^{1-\kappa+o(1)}$ is $O(LX^{-b})$ for some fixed $b>0$ once $\kappa,\epsilon$ are fixed, uniformly in the missing-coordinate factors and the stated frequency range. Summing $X^{o(1)}$ terms leaves a power saving. The same test with translated linear phases only introduces a constant phase.

Apply the positive-weight transfer to $w_B$ itself, once, to obtain

$$
                   \mathbb E[B(U)(H(V)-p)]=o(1).
$$

Applying the final $o(1)$ conclusion separately to every term would have been invalid without a quantitative rate. This distinction is the useful part of the argument. Take the constant weight on tuples to obtain $\mathbb E H(V)=p+o(1)$. Under item 3 replace $H(V)$ by $M_N$ in both formulas. Finally $[B\ne M]=B+M-2BM$ gives (1).

## 4. What would actually advance convergence?

The unresolved direction is to exhibit a binary proxy for the timed table with vanishing error and a probability of zero contraction at least $X^{-o(1)}$. For example, a decomposition into $o(\log X)$ products across arbitrary cuts would suffice, but (2) allows the proof to work directly with cancellation probabilities. An ordinary entry bias or mixing of individual trajectories gives neither of these. A low-rank lower bound alone is consistent with a counterexample. This is why the argument is a conditional criterion, not a convergence proof.
