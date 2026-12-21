# Larger distributed tests by intersecting samples

**PROPOSED.** This improves the range of [SLICES](SLICES.md), retains worst-case input guarantees and gives a matching scale in a linear model **without carries**. We use private random choices at the cells. All random choices used here are realized by ordinary diagonal blocks, without approximation or degeneration.

## 1. Cyclic inputs with carries

Use $A=\mathbb Z/3^{2k-1}$, $d\ge2$ and the loss profile $g(z)=1-\rho(D_z)$ from [POSTERIOR](POSTERIOR.md), for any Boolean mark. In place of the array in SLICES take $m$ rows, the smallest power of two at least $512k$. For each desired modulus $3^h$ take the deterministic multiplier table of [SLICES §1](SLICES.md) with m entries. Its union bound uses only the number of entries. Each nonzero sum modulo $3^h$ has at least $m/6$ rows separating it from zero.

Independently at each cell choose a uniform affine permutation of $\mathbb F_m$ and take the images of the first b rows in a fixed ordering. Record the permutation (at most $m^2$ options) and report the phases rounded as in SLICES only at the selected rows. The same row positions can be used for every modulus. For every fixed separated set, let Z count its rows sampled at **all** d cells. Then
$$
        \mathbb E Z\ge \frac{b^d}{6m^{d-1}},\qquad
        \operatorname{Var} Z\le\mathbb E Z .                     \tag{1}
$$
Indeed any two distinct inputs of a uniform affine permutation have uniform distinct images, since the affine map is uniquely determined by their images. For inclusion of two rows the probability in one sample is $b(b-1)/(m(m-1))\le(b/m)^2$. Independence between cells preserves this bound on pair correlations. Thus $\Pr(Z=0)\le 1/\mathbb E Z$. A zero sum is never rejected. Test **all** common rows and reject at any detection.

Take $J$ equally spaced thresholds of g as in SLICES §3 and
$$
          b=\lceil m^{1-1/d}(6R)^{1/d}\rceil\le m
$$
for $6R\le m$. As there, use a workspace with J diagonal positions to retain the fraction of thresholds accepting the sum. Each possible seed is a basis vector of local memory. Its scalar tuple consists of the indicators of its transcript, and every tuple of transcripts is assigned the referee's matrix. This gives the identity at zero and
$$
       0\le\rho(T)-\rho(D_z)\le 1/J+1/R,\qquad
       \ln L\le 2\ln m+bJ\ln(16d)                               \tag{2}
$$
for every input tuple. There is no shared seed, axis label, or repetition of the sample for different thresholds.

In particular take any fixed $0<c<1$ and
$$
      2\le d\le c\,\frac{\ln k}{\ln\ln\ln k}.
$$
Then $m^{1/d}\ge(\ln\ln k)^{1/c}$, $\ln(16d)=O(\ln\ln k)$. Taking $J=R=\lceil(\ln\ln k)^\epsilon\rceil$ for sufficiently small $\epsilon>0$ gives $\ln L=o(k)$ and vanishing error. The memory dimension is at most $m^2$. This is an improvement by a growing factor over the number of inputs of SLICES. It is still below the obstruction range. One cannot simply coordinate all samples with a common random seed.

## 2. Vector inputs without carries

Let the symbols belong instead to $V=\mathbb F_3^k$. For a sum $z\ne0$ we want a constant loss, and for zero the identity. Use m linear forms such that every nonzero z has at least $m/6$ forms nonzero on it. Random independent uniform forms work by the same tail bound and a union bound over $3^k-1$ vectors. Send their exact values on the sampled rows. The referee tests whether any common row has nonzero sum. With $R$ fixed large, each cell reads and sends
$$
                 b=O(k^{1-1/d})
$$
trits plus $O(\log k)$ seed bits. This works uniformly in d, including for arbitrary growth of d, with the same randomized encoding rule in all cells. The scalar list has $\log_3 L\le b+2\log_3 m$. For any $d=o(\log k)$ even vanishing miss probability is possible with $\log L=o(k)$ by taking $R\to\infty$ slowly.

## 3. A converse for linear observations

Suppose each cell independently samples a subspace $S_i$ of $V^*$ from the **same** law, independently of the data. It reports the seed and the values of a basis on its symbol. Allow arbitrary postprocessing. Write $b=\mathbb E\dim S_i$, permitting variable dimension. Let $R(z)$ be a $[0,1]$ score averaged over the reports on uniform decompositions of z. Then
$$
        \boxed{\ \min_{z\ne0}\big(R(0)-R(z)\big)
                    \ \le\ b^d/(k-1)^{d-1} \quad (k\ge2).\ }     \tag{3}
$$
In particular a constant gap $\delta>0$ forces $b\ge\delta^{1/d}(k-1)^{1-1/d}$, even for this average notion of completeness and soundness. This matches §2 in order. For diagonal tests realized by distinct seed-and-value transcripts it also forces $\log_3 L\ge b$. This conclusion is restricted to the indicated linear model.

**Proof.** Conditional on the seeds the reports on a sum are uniform on a coset of a fixed subspace. The cosets at 0 and z coincide exactly when $z\in\sum_i S_i^\perp$, or equivalently $z$ annihilates $\bigcap_i S_i$. Hence the score gap is at most the probability this intersection sees z.

For $b>0$ put $\lambda=b/(k-1)$. In $V^*$ start with $H=0$. If in the quotient by H a subspace W satisfies
$$
           \mathbb E\dim(\overline S\cap W)>\lambda\dim W ,
$$
replace H by the preimage of W. Here $\overline S$ is the image of one random observation space. The increase in $\mathbb E\dim(S\cap H)$ is exactly the left side. The total is at most b, so this procedure stops with $\dim H<k$ and the reverse weak inequality for *every* W. Choose a nonzero z annihilating H. If the original intersection sees z, the intersection of the projected spaces has dimension at least one. Start with the first projected space (expected dimension at most b) and intersect with each independent new one. Conditioning on the current intersection bounds the remaining expected dimension by a factor $\lambda$ at each step. Markov's inequality gives (3). The case $b=0$ is immediate.

Thus in this model $d\asymp\log k$ already requires linear cost, even with no bound on seed entropy. The use of a common law in the quotient argument matters. With different laws of mean dimensions $\le b$, the same greedy argument charging the sum over the laws gives the weaker upper bound $b(db/(k-1))^{d-1}$.

## 4. Relation to Collatz

The cyclic group of §1 has carries, and (3) does not apply there. Nor does (3) bound arbitrary nonlinear observations of vector inputs. [TRITS](TRITS.md) gives a second distributed test for the actual finite landing mark on vector inputs. The scalar loss test of §2 is available regardless of the mark, so even a successful construction at small d cannot exploit invariance of the failure set by itself. The broader problem is to find an inexpensive operator for long sums that uses the specific dynamics, or a substantially earlier obstruction for nonlinear observations.
