# One counterexample would force XOR circuit hardness of a fixed finite test

**PROPOSED and source-qualified.** This strengthens [Cubes](CUBES.md) for polynomial questions. It uses different, unreviewed Collatz estimates and the unequal-angle consequence of [Anthropic note 207](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound) in [Parity §1](PARITY.md). No counterexample or proof of convergence is claimed.

Use $T(2a)=a,\ T(2a+1)=3a+2$. Let x be uniform in $[2^n,2^{n+1})$. Define
$$
         H_n(x)=\mathbf1\{\exists\,0\le j\le 5n:T^j x=1\}.
$$
Call the eventual hit bit H. Assume the following three inputs.

1. As in [#248, Binary §5][B], H has a natural mean $p>0$, any one failure forces $p<1$, and $\Pr(H_n\ne H)=o(1)$.
2. For the highest $m=\lfloor\delta n\rfloor$ free bits Y at any fixed $0<\delta\le1$, the squared Walsh norm of $H-p$ on terms with fewer than $\alpha m$ variables from Y has limit superior tending to zero as $\alpha\downarrow0$. This is the small-degree consequence of [Binary §§1,5][B].
3. For any fixed $\epsilon>0$, H on this octave has a cyclic Fourier list of size $\exp(O_\epsilon(\sqrt n))$ carrying all but $\epsilon$ squared mass. Use [#237, Multiscale (1)][M] with $L=n$, $A=2^n$, time $5n$ and the bounded terminal table $g(q,z)=H(z)$. This is exact since the **eventual** label is invariant everywhere. We do not apply an endpoint representation to a finite first-hit test.

Let $d=o(n^{1/4})$, $d\ge1$. Reveal every other bit for free and allow degree-d questions modulo two on Y with all adaptivity and unbounded outside computation. Every predictor B with expected $o(n/d^2)$ questions satisfies
$$
               \Pr(B\ne H_n)=p+(1-2p)\mathbb EB+o(1).               \tag{1}
$$
Thus under these inputs Collatz is equivalent to **vanishing error on the one finite table along any unbounded subsequence** using such predictors for some allowed d and $\delta$. Even nonuniform polynomial-size constant-depth circuits with XOR, AND, OR, NOT would suffice. If any failure exists, the same hypotheses force vanishing advantage over the better constant at every fixed depth h and $\log(\mathrm{size})=o(n^{1/(4h)})$ by [Parity §5](PARITY.md). This implication does not make proving an arbitrary circuit lower bound a route to proving Collatz.

## Proof

Use frequencies k modulo $2^n$ and costs
$$
             L(k)=\sum_{i\in Y}\sin^2(\pi 2^ik/2^n).
$$
The constant term $p$ adds at most one list entry. Fix $\epsilon>0$, then any small constant $\alpha>0$. Let G be the cyclic projection of $H-p$ onto listed frequencies with $L(k)<\alpha m/4$. Each of those phases has exponentially small squared Walsh mass at Y-degree $\ge\alpha m$ by the independent inclusion law in [Parity §3](PARITY.md). Summing over the subexponential list costs $o(1)$ in norm. Orthogonality therefore gives
$$
     \|G\|_2^2\le\|G\|_2\|\Pi_{<\alpha m}(H-p)\|_2+o(1).
$$
On the remaining listed frequencies, [Parity (2)](PARITY.md) bounds the correlation with the prediction sign by $2^q\exp(-c_{\alpha,\delta} n/d^2)$ for worst-case cap q. Indeed if D is the least power of two above d then $L(Dk)\ge L(k)-\log_2 D$. Take a cap still $o(n/d^2)$ and much larger than the expected budget, losing $o(1)$ probability. Since $n/d^2\gg\sqrt n$ with ratio tending to infinity, the bound survives summing over the list. Remove the low-cost list by the displayed norm estimate and the omitted tail by Cauchy–Schwarz. Take n large, then $\alpha$ small, then $\epsilon$ small. This gives $\mathbb E B(H-p)=o(1)$ and proves (1).

The missing step is a low-error **upper** bound for this one predicate. The visit-to-5 label has a defect at 5. Use the parity-and-count endpoint table only for the invariant case. For the defective label a separate list argument is required, so we make **no** circuit claim here for 5. [Cubes](CUBES.md) handles it for fixed-degree questions under its own inputs.

[B]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/landing/BINARY.md
[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MULTISCALE.md
