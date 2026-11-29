# A two-copy determinant criterion for simultaneous native parity

**PROPOSED written theorem, pending independent review.** Let $x_1,\ldots,x_r$ be independent Haar units in $\mathbb Z_2$ (the odd coset). Take nonempty distinct subsets $I_1,\ldots,I_m$ of $\{1,\ldots,r\}$ and actual monomials $F_j(x)=\prod_{i\in I_j}x_i$. Suppose the collection of their indicator row vectors in $\mathbb Q^r$ admits a partition into two linearly independent sets. Then the $m$ actual shortcut parity streams are jointly normal almost surely. This includes $x,y,z,xy,xz,yz$ together, and every entry of a $3$-by-$3$ or $3$-by-$4$ product grid from independent row and column factors. Each length-$k$ tuple of words occurs at frequency $2^{-mk}$. The simpler case of the factors and their one product has an [elementary one-grade proof](FACTORS_AND_PRODUCT.md).

## A physical-time occupation bound for a bounded martingale

Suppose $D_t$ takes values in $\mathbb Z^d$, with bounded increments of conditional mean zero and **one fixed positive-definite conditional covariance matrix** $\Sigma$. For $0<\eta<1$, simultaneously for each integer $M\ge1$ and each class $a\bmod M$,
$$
    \limsup_{N\to\infty}\frac1N\sum_{t<N}1_{\{D_t=a\bmod M\}}
                         \le C_{\eta,\Sigma,d} M^{-d+\eta}.            \tag{1}
$$
The constant also depends on the increment bound. The selection rule for the increment distribution may depend on the entire previous history.

For the proof put $\beta=2-d+\eta\ne0$. In coordinates $w=\Sigma^{-1/2}v$ set $f(v)=\mathrm{sign}(\beta)(R^2+|w|^2)^{\beta/2}$. The trace of $\Sigma\nabla^2f$ is the ordinary Laplacian in $w$, equal to
$$
 |\beta|(R^2+|w|^2)^{\beta/2-2}
            \big(dR^2+\eta |w|^2\big)
       \gg_{\eta,d} (R+|w|)^{\beta-2}.
$$
Third derivatives have norm $O_{\eta,\Sigma,d}((R+|w|)^{\beta-3})$. Thus for the prescribed bounded increments $\Delta$ a Taylor expansion with the two conditional moment identities gives
$\mathbb E[f(v+\Delta)-f(v)\mid\text{past}]\ge c(R+|v|)^{\beta-2}$ whenever $R$ is a sufficiently large fixed constant. This covers small radii and does not require exact symmetry of the increments.

Center a smooth bump at $a$ in a fundamental cube of side $M$, equal to one on a Euclidean ball of radius $M/5$ and zero beyond $M/3$. Multiply $f(v-a)$ by this bump and extend periodically to obtain $\Phi_M$. For large $M$, the preceding drift is positive inside radius $M/6$. On the remaining region the second and third derivatives in any crossing of one bounded step have size $O(M^{\beta-2})$ and $O(M^{\beta-3})$, respectively, or vanish. Centering eliminates the first derivative. For every history the conditional drift of this fixed periodic function is consequently at least
$c'1_{\{D_t=a\bmod M\}}-C M^{\beta-2}$. Its actual increments minus these conditional drifts are bounded martingale differences for each fixed $M$, with vanishing time average almost surely. Telescoping its bounded values proves (1), and countability allows all $M,a$ and a sequence $\eta\downarrow0$. Increase $C$ to handle bounded $M$.

## Conditional linear forms and grade-residue Fourier energy

Write $x_i=1+2u_i$ and delete one common tick on all the odd monomial arms. Each resulting polynomial in the $r$ unrestricted Haar variables $u_i$ has mod-two linear coefficient row the indicator of $I_j$ and even nonlinear coefficients. At any subsequent date its next bit, conditional on the common prefix of length $t$, is that nonzero linear form in the $r$ independent fresh bits, plus a known offset. Distinct nonzero forms over $\mathbb F_2$ give pairwise independent fair next bits. Let $Q_j$ count odd departures and apply (1) to
$$
                  D_t=(Q_1-Q_m,\ldots,Q_{m-1}-Q_m)(t).
$$
Its conditional covariance is $(I+\mathbf 1\mathbf 1^\top)/4$ and its increments are bounded. The case $m=1$ is single marginal normality.

For every fixed modulus $q=2^k$, $k\ge3$, pass to a subsequence on which the empirical grade-residue vector modulo $M=2^{k-2}$ converges to a probability $\pi_k$; do this simultaneously in $k$ while taking the empirical joint-state limit $\nu$. By (1) every atom is at most $C_\eta M^{-m+1+\eta}$. Write $J$ for the $m$-by-$r$ matrix of partial derivatives of the normalized start polynomials at the actual fixed parameter tuple. At $t\ge k$, Taylor expansion of each polynomial and its prefix affine formula make a frequency $c\in(\mathbb Z/q)^m$ vanish under conditional averaging unless
$$
                   J^\top\operatorname{diag}(3^{D_1},\ldots,
                             3^{D_{m-1}},1)c=0\bmod q.                 \tag{2}
$$
A common factor $3^{Q_m}$ cancels. The matrix is already determined modulo $q$ on the revealed parameter cell. Bounded delayed martingale differences replace actual character averages by these conditional ones, simultaneously for every character, just as in the pair proof.

Let $A_s$ denote the matrix in (2). Squaring the upper bound for a Fourier coefficient and summing *all* characters, including imprimitive ones, gives
$$
 \sum_{c\bmod q}|\widehat\nu(c)|^2
 \le \mathbb E_{\pi_k\otimes\pi_k}|\ker A_s\cap\ker A_{s'}|
 \le C_\eta^2 M^{2\eta}\,
          \mathbb E_{\mathrm{unif}\otimes\mathrm{unif}}
                                    |\ker A_s\cap\ker A_{s'}|.        \tag{3}
$$
The notation $\widehat\nu(c)$ here is at modulus $q$. Multiplication of columns by binary units reduces the final common kernel size to that of a vertical stack with top $J^\top$ and bottom $J^\top\operatorname{diag}(z_1,\ldots,z_{m-1},1)$. The $z_i$ are now independent uniform residues in the subgroup generated by three modulo $q$. Equivalently one can take their independent Haar lifts in the closure of $\langle3\rangle$ within $\mathbb Z_2^\times$. That subgroup has index two in the full unit group, since its finite order is $2^{k-2}$ at all $k\ge3$. Its normalized Haar law is bounded by four times ordinary binary Haar.

The derivative row at an odd tuple of the original monomial is its indicator row multiplied on its left by $F_j(x)$ and on its right by $\operatorname{diag}(x_i^{-1})$. The normalized odd initial tick and parameter substitution multiply the entire Jacobian by a unit as well. Thus row independence over $\mathbb Q$ for the indicated partition implies row independence over $\mathbb Q_2$ separately for the two derivative blocks at the given tuple. Choose a full column minor of the first block in the top copy of $J^\top$ and one of the other block in the bottom copy. The resulting $m$-by-$m$ minor of the stack has determinant $H(z)$ which is multiaffine and *not identically zero*. Indeed its coefficient of the monomial indexed by the bottom-block columns is the signed product of those two nonzero minors. Setting $z_m=1$ does not cancel this coefficient: all terms before specialization have the same total degree, so two different bottom subsets specialize to different monomials. All coefficients are binary integers.

For every nonzero binary-integral multiaffine polynomial $H$ in $h$ variables, with independent subgroup-Haar inputs, and every integer $K\ge1$,
$$
                         \mathbb E\,2^{\min(K,v_2(H))}\ll_H(K+1)^h.    \tag{4}
$$
To prove this, write $H=A z+B$ in a variable that occurs. Conditional on the other inputs, the probability of divisibility by $2^\ell$ is at most $\min(1,4\cdot 2^{v_2(A)-\ell})$, by counting one binary coset or the empty set; for $A=0$ use the trivial bound. Summing the valuation layers through $K$ bounds the conditional moment by $C(K+1)2^{\min(K,v_2(A))}$. The coefficient polynomial $A$ is nonzero. Iterate to a nonzero constant. Constants depending on the fixed realized tuple are adequate in (3). For monomials the unit row and column factors also give direct uniform bounds on the valuation of a chosen minor coefficient.

If the determinant at a particular lift is nonzero, then the kernel size modulo $2^k$ of that minor is at most $2^{v_2(H)}$ and at most $2^{mk}$, by the elementary Smith normal form over $\mathbb Z_2$. The second bound also handles the zero determinant case. The full stack kernel is contained in that minor kernel. Thus (4) with $K=mk$ bounds the last expectation of (3) by $O_J((mk+1)^{m-1})$. Finite Parseval gives block collision entropy
$$
        H_k\ \ge\ mk\log2-2\eta k\log2-O_{J,\eta,m}(\log(k+1)).
$$
Let $k\to\infty$ and then $\eta\downarrow0$. Invariance and subadditivity force every finite word entropy to be maximal, proving the theorem. No high-dimensional Gaussian local limit, independent residence times, or independence of the grade-residue coordinates was assumed.

## Product examples and their scope

For the six monomials on three variables, take the three singleton rows in the first block and the three pair rows in the second. The second determinant has absolute value two. For a rectangular product grid, rows are the edge vectors of the complete bipartite row–column graph. Multiplying the column-side coordinate signs by minus one identifies them with oriented edge vectors. A forest has independent edge vectors by leaf elimination. Two spanning trees cover the $3$-by-$4$ grid: writing row vertices $A,B,C$ and columns $1,2,3,4$, take the first tree $A1,A2,B2,B3,C3,C4$ in path order; its six-edge complement $A3,A4,B1,B4,C1,C2$ is the path $3-A-4-B-1-C-2$. Deleting an arbitrary column gives a two-forest cover of the $3$-by-$3$ grid. Thus all the actual entries have independent joint parity-word frequencies. Every finite set of distinct monomials here also has independent Brownian grade fluctuations, directly by the pairwise conditional bit covariance and the vector martingale CLT, even in cases not covered by the two-block entropy argument.

The ordinary and independent-prime native transfers follow exactly the residue tests of [FACTORS_AND_PRODUCT.md](FACTORS_AND_PRODUCT.md#ordinary-and-prime-inputs). Dyadic valuations of unrestricted Haar or ordinary inputs can be truncated, and each monomial initially discards the sum of the participating valuations. At fixed valuations the remaining parameters are independent odd Haar. Finite clock shifts preserve product Haar and do not affect the grade limit. Repetitions among prime factors have vanishing probability for fixed lists in growing octaves. These results concern the actual related starts at native finite clocks. They do not transfer joint-word equidistribution to arbitrary fixed terminal basin labels on the product grid, nor do they force a shared low positive endpoint.
