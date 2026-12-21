# The cost of the rank test with separate inputs

**PROPOSED.** The entropy inequality and finite tradeoff below are elementary. They work in any characteristic and use no Collatz input. The limiting curve for Collatz assumes the specific variance limit of [PR #239, RANK §2][rank] with its dependencies. See [the imported note](Collatz-Tate-rank-test.md) for the finite observation. We do **not** assume the December 19 rank lower bound in this proof.

We first treat actual simultaneous direct sums, allowing small rank errors, arbitrary workspace, arbitrarily many letters and arbitrarily large blocks. This does not automatically cover Zariski closure. The gap between these models matters.

## 1. What a separate cell can communicate

Let $A$ be a finite abelian group and $d\ge3$. At cell $i$ the symbol $a_i\in A$ supplies a tuple $u_{i,j}(a_i)$ of square matrices on a fixed nonzero space $M_i$. The test is a square matrix

$$
 T(a)=\sum_\nu \left(\bigotimes_{i=1}^d u_{i,j(i,\nu)}(a_i)\right)\otimes B_\nu
 \quad\text{on}\quad \bigotimes_i M_i\otimes W .
$$

The indices and the matrices on the nonzero space $W$ are input-independent. Identity letters are allowed. Let $\rho$ be rank divided by dimension. For each cell require that for every input, after a single conjugation of the whole tuple, the letters are a direct sum of tuples from a fixed list of $L_i$ templates. Multiplicities and conjugations may depend on the symbol. We also permit additive errors on the letters whose common kernel at that symbol has relative codimension at most $\eta_i$. Put $\eta=\sum_i\eta_i$.

Ignoring the errors changes $\rho(T)$ by at most $\eta$. Indeed, the two operators agree on the product of the common kernels tensored with $W$. The rank of the difference is at most the codimension of this product. In the exact direct sum, decompose the product over the block choices. Thus

$$
 \left|\rho(T(a))-\mathbb E[b(Y_1,\ldots,Y_d)\mid a]\right|\le \eta.       \tag{1}
$$

Here $b$ is the normalized rank on the selected blocks with $W$, in $[0,1]$. Conditional on the input the $Y_i$ are independent. Cell $i$ samples a template with probability its total dimension share. This works even if a template has huge dimension. The conjugations disappear by rank invariance.

## 2. A shift almost invisible to the observations

For uniform decompositions of a fixed sum $z$ let $P_z$ be the law of the tuple $Y$ in (1). Put
$H^2(P,Q)=\sum_y(\sqrt{P(y)}-\sqrt{Q(y)})^2$. Use natural logs.

**Lemma.** For $X$ uniform in $A$ let $I_i$ be the mutual information between $X$ and a sample from channel $i$ at $X$. Given any distinct anchor and last cells, number them $1,d$. For one $j\in\{2,\dots,d-1\}$ the following holds. Draw a random output of channel $j$ on the uniform law, then two independent samples $B,B'$ from the posterior law of the input given that output. Put $\Delta=B-B'$. Then, simultaneously for all $z$,

$$
 \mathbb E_\Delta H^2(P_z,P_{z+\Delta})
       \le {2 I_1\over d-2},\qquad
 \Pr(\Delta\in K)\le \min(1,L_j/[A:K])                            \tag{2}
$$

for every subgroup $K\le A$. In fact the first inequality holds with the expectation of the supremum over $z$.

**Proof.** Generate the first $d-1$ inputs $X_i$ independently uniformly and let $S=\sum_{i<d}X_i$. The last input is $z-S$. Write $Y_-$ for the first $d-1$ outputs. Conditional on $Y_-$ the inputs remain independent. Put

$$
 J_i=H_{\rm Sh}(S\mid Y_-)-H_{\rm Sh}(S-X_i\mid Y_-)
     = I(S;X_i\mid Y_-),\qquad i<d,
$$

where $H_{\rm Sh}$ denotes entropy. Inserting $X_i$ into the partial sum in order $1,\ldots,d-1$ increases its conditional entropy by at least $J_i$. Adding the remaining independent noise can only reduce the mutual information with $X_i$. Hence
$$
 \sum_{i=2}^{d-1}J_i
 \le \log |A|-H_{\rm Sh}(X_1\mid Y_1)=I_1\le\log L_1 .
$$
Choose $j$ of smallest $J_i$ among these cells.

Fix the outputs other than $j$ among the first $d-1$. Let $U$ denote the conditional law of $S-X_j$, independent of $Y_j$. Write $\tau_b$ for translation of a distribution by $b$. For each value of $Y_j$ the law of $S$ is $V=\mathbb E_{B\mid Y_j}\tau_B U$. The expected relative entropy of $\tau_B U$ against $V$, averaging also over the fixed outputs and $Y_j$, is $J_j$. Squared Hellinger distance in our normalization is at most relative entropy, by $-\log x\ge1-x$ applied to the square root of the likelihood ratio. Therefore

$$
 \mathbb E H^2(U,\tau_\Delta U)
 =\mathbb E\|\sqrt{\tau_B U}-\sqrt{\tau_{B'} U}\|^2
 \le 2\,\mathbb E\|\sqrt{\tau_B U}-\sqrt V\|^2 \le 2J_j.
$$

The middle inequality uses the two-sample variance identity and the least-squares property of the mean. Crucially, $\Delta$ is independent of $U$. To bound a shift of the **full** conditional sum, use a **fresh** independent output at $j$ and convolve both $U$ and $\tau_\Delta U$ with that posterior. Hellinger distance contracts under this operation and under the subsequent map taking $S$ to an observation of $z-S$. The latter compares $z$ and $z-\Delta$, equivalent by symmetry of $\Delta$. Contraction follows from Cauchy–Schwarz applied at each output of a stochastic matrix. The joint squared distance includes the common first transcript by averaging over it. The upper bound before the last map is independent of $z$, giving the supremum version.

For the second assertion, the posterior probability of a collision modulo $K$ is at most the largest posterior mass of one coset. Averaged over the output this is the optimal guessing probability, at most $L_j/[A:K]$ since each output can guess just one coset of a uniform quotient. $\square$

## 3. Exact finite profile and a converse

Keep $A=\mathbb Z/3^{2k-1}$, $U=(\mathbb Z/3^{2k})^\times$ and $D_z$ of the [note](Collatz-Tate-rank-test.md). Use an arbitrary Boolean $F$ on $U$. Let $E_b$ average over lifts from modulus $3^b$, and set

$$
 G_b=2\|F-E_bF\|_2^2,\quad 1\le b\le 2k,
 \qquad g(z)=1-\rho(D_z).
$$

Then $g(0)=0$ and $g(z)=G_{1+v_3(z)}$ for $z\ne0$, by the same subgroup calculation. The $G_b$ decrease. Write $R(z)$ for $\rho(T)$ averaged over uniform decompositions with sum $z$. Suppose
$$
 R(0)\ge1-f,\qquad R(z)\le1-g(z)+\epsilon\quad(3^k\nmid z).       \tag{3}
$$
These are **averages over decompositions**. Put $L=\max_i L_i$. For every $1\le b\le k$,

$$
 \boxed{\displaystyle
 (1-L/3^b)_+(G_b-\epsilon-\eta)_+
 \ \le\ \left(\sqrt{f+\eta}+\sqrt{2\log L/(d-2)}\right)^2.}       \tag{4}
$$

Indeed for the fixed loss $1-b(Y)$ of (1), square roots of expected losses differ by at most $H$ by the triangle inequality. Use (2) and the $L^2$ triangle inequality over $\Delta$. The expected loss at zero is at most $f+\eta$. At every shift outside $3^b A$ it is at least $G_b-\epsilon-\eta$. This proves (4).

**Matching construction.** For $L=3^l$, $0\le l<k$, disclose only the residue of each input modulo $3^l$. Use one-dimensional templates, with a letter for each possible residue indicating equality. Each term chooses a tuple of residues. The workspace matrix is $D_w$ for a representative $w$ of their sum if the residue sum is nonzero, and the identity otherwise. Exactly one term survives. This gives $f=\eta=0$ and $\epsilon=G_{l+1}$ uniformly, since the valuation below $l$ is known exactly. Disclosing $k$ trits gives zero error on the requested inputs. If allowing loss $f$ at zero, replacing the identity by a projection of rank fraction $1-f$ (up to rounding on an enlarged workspace) reduces the one-sided error to $(G_{l+1}-f)_+$.

## 4. Consequences

* For $d\asymp k^2$ and any fixed positive lower bound on $G_k$, vanishing $f,\eta,\epsilon$ force $L\ge(1-o(1))3^k$. With exact blocks and perfect completeness $L\ge(1-O(1/k))3^k$ even for $\epsilon\le G_k/2$. This follows from (4) at $b=k$ when $L<3^k$. Arbitrarily large template dimensions cannot pay for a smaller list here.
* If $L=3^{\alpha k+o(k)}$, $0\le\alpha<1$, $d\asymp k^2$, and $f,\eta=o(1)$, the optimal asymptotic one-sided error for the **Collatz finite miss test** under [PR #239][rank] is
$$
 2p(1-p)\left(1-\frac2\pi\arcsin\sqrt{\alpha/2}\right).          \tag{5}
$$
Use $b=\lceil\log_3 L+\sqrt k\rceil$ for (4) and $l=\lfloor\log_3 L\rfloor$ for the construction. The limiting variance at moving depths follows by sandwiching between fixed fractions. At $\alpha=0$ use the total variance upper bound and let the comparison fraction decrease to zero. At $L=3^k$ the required charged sums exclude the entire remaining uncertainty. There is a jump to zero if $p(1-p)>0$.
* Even a single fixed small anchor and a second small list can be informative if replicated many times. More precisely, if there are $m\ge2$ cells with $L_i\le L$ and one other cell for the last input, use the other cells as extra noise and choose $j$ from the $m-1$ non-anchor small cells. Replace $d-2$ by $m-1$ in (4). Thus any number of unrestricted individual disclosures outside these cells is harmless to the bound.

The calculation isolates a problem with trying to use only the low trits. Under failure, even an optimal separate-input construction in this model retains substantial distortion until almost every required residue can be named. To exploit the Tate paper's full strength one must account for degeneration, or find additional relations special to the invariant failure mark. The finite inequalities alone give no such construction.

[rank]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/RANK.md#L73-L92
