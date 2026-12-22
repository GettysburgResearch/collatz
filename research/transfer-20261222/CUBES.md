# XOR cubes of ordinary Collatz labels

**PROPOSED, source-qualified.** The finite Fourier lemma in §2 is independent of Collatz. The application in §3 assumes two asymptotic inputs in §1. Neither convergence nor P-hardness follows. The group here is bitwise XOR. The additive uniformity result for integers with carries in [#237, Gowers][integer] concerns another group.

## 1. Claim and inputs

Let $X=2^n$ and $x\in[X,2X)$ be uniform. Use $T(2u)=u,\ T(2u+1)=3u+2$. Let $f(x)$ be a Boolean mark of natural mean $p$ invariant under T above a fixed cutoff. Examples are the components of 1 and visits to 5. Identify the free bits with $(a,y)$, where $y$ consists of the **highest** $m=\lfloor\delta n\rfloor$ free bits for any fixed $0<\delta\le1$, and $a$ is the remaining word. Write $F_a(y)=f(x)-p$. The notation $U^s$ uses the probability-normalized alternating product over an affine cube, with the $2^s$-th root. All additions inside such a cube are XOR.

For every fixed $s\ge2$,
$$
             \mathbb E_a \|F_a\|_{U^s(\mathbb F_2^m)}^{2^s}=o(1).       \tag{1}
$$

In particular, after observing all of $a$, even a decision tree asking $o(n)$ adaptive questions of the form “what is this arbitrary degree-at-most-$d$ polynomial in $y$ modulo two?” has only $o(1)$ advantage over the better constant prediction. Here $d$ is fixed, the tree can vary with $a$ and $n$, and all its computation apart from the questions is free. The decision-tree assertion is stronger than an immediate consequence of (1), which by itself gives no rate. The same result holds for an $o(1)$-error modification of the mark. Under the cited hitting-time inputs one can therefore use just the first $5n$ steps for testing visits to 1 or 5. With the cited positivity input even one failure makes the first test have nonzero limiting variance. The second has nonzero limiting variance regardless.

We use the following hypotheses on $f$, without certifying the upstream proofs.

* **Small Walsh levels.** With $P_{<r}$ the orthogonal Walsh projection in $y$ to degrees below $r$,
  $\lim_{\alpha\downarrow0}\limsup_n\|P_{<\alpha m}F\|_2=0$.
  This follows from [#248, Binary §§1,5][binary], using the absence of a mass at zero for the limiting proportion in the top band. When $p=0,1$ no input is needed.
* **Signed transfer.** For weights $b(x)$ supported on this octave with $\mathbb E|b|^2\le1$, assume $\mathbb E b(x)(f(x)-p)=o(1)$ whenever for some fixed $c>0$,
  $$
        \sup_{\theta\in\mathbb R} |\mathbb E b(x)e(\theta x)|\le 2^{-cn},
                   \qquad e(t)=\exp(2\pi i t).                       \tag{2}
  $$
  This is a specialization of the **argument** of [#239, Products §§2–4][signed], not its product-indexed statement. Take $I=[1,2]$, ordinary reference $w=1$ on the octave, zero elsewhere. It satisfies [#237, Coarse §1][coarse] by counting and a geometric sum. The signed moment in Products (5) starts from $\sum |b|^2/(Xw)\le1$. Condition (2) gives Products (4) for *every* frequency by interval completion. Indeed an interval cut on the $X$ sites has normalized Fourier 1-norm $O(1+\log X)$ by the geometric sum. Each cut or translated cut therefore costs $O(Xn2^{-cn})$ in counting measure. Disjoint cells of length $X^{1-\kappa+o(1)}$ meeting the support number $O(X^{\kappa+o(1)})$, so choose $\kappa_*<c/2$ there. Products §§3–4 after (4) use only these bounds, reference hypotheses, and the cited path and landing inputs. They make no further use of product representation for the eventual mark. In particular this is an $L^2$ signed input. Applying a positive-weight theorem directly to an unbounded Walsh projection would leave a gap.

## 2. A finite lemma on two Fourier systems

Say that a function $D$ of $m$ bits obeys
$$
               |\mathbb E Dg|\le K\|g\|_{U^s}
                         \quad\text{for all complex }g,             \tag{3}
$$
and $|D|\le1$. For fixed $s\ge2$, $0<\alpha<1$, put $r=\lceil\alpha m\rceil$. There exists $c=c(s,\alpha)>0$ such that
$$
 \sup_{\beta\in\mathbb R}
 \left|\mathbb E_y(P_{\ge r}D)(y)\,e\left(\beta\sum_{j=0}^{m-1}2^jy_j\right)\right|
       \ \le\ (1+K)\exp(-cm)                                         \tag{4}
$$
for large m. It is crucial that the phase is evaluated on the binary integer. For general independent angles, take all of them equal to $1/2$ and D to be their parity sign.

**Proof.** Write $t_j=2^j\beta$, $\phi_j=\pi t_j$, and $L=\sum_j\sin^2\phi_j$. Up to a global unit scalar, the test phase is a product of
$$
                 h_j(y_j)=\cos\phi_j-i(-1)^{y_j}\sin\phi_j.
$$
Its squared Walsh coefficients form the law of independent inclusions of probabilities $\sin^2\phi_j$. If $L<\alpha m/2$, the probability of reaching level r is at most $\exp(-(\log 2-1/2)\alpha m)$ by testing $2^{\text{level}}$. Cauchy–Schwarz proves (4) then.

Otherwise consider the generating polynomial
$$
       A(z)=\mathbb E D(y)\prod_j
                (\cos\phi_j-i z(-1)^{y_j}\sin\phi_j).
$$
The desired correlation is, up to phase, the sum of its coefficients of orders at least r. We bound the whole circle $|z|=1$.

At $z=1,-1$ the factors are unit phases or their conjugates. For a one-bit phase $e(tu)$ the $2^s$ power of the $U^s$ norm is
$$
          1-2^{-s}(1-\cos(2\pi\,2^{s-1}t)).
$$
Indeed only the cube with all directions nonzero contributes a nontrivial derivative, with the base bit choosing the sign. The norms multiply on products. Also
$\sum_j\sin^2(2^{s-1}\phi_j)\ge L-(s-1)$ by shifting the indices. Thus at least a positive fraction of the factors have norm uniformly below 1. By continuity on the compact angle circle the product is still exponentially small on fixed neighborhoods of $1,-1$. In detail, take at least $\alpha m/8$ indices with squared sine at least $\alpha/4$ for all sufficiently large m. Their norms stay below some $1-\eta$. All other norms are at most $1+\epsilon$ by shrinking the neighborhoods, with $(1-\eta)^{\alpha/8}(1+\epsilon)<1$. Apply (3). This reasoning allows the off-axis factors to have norm greater than one.

On the remaining arcs $|\Im z|$ is bounded away from zero. Use $|D|\le1$. The one-bit mean modulus of the rotated factor is
$$
  \frac{\sqrt{1+b}+\sqrt{1-b}}2\le \exp(-b^2/8),
                \qquad b=\Im(z)\sin(2\phi_j).
$$
Squaring verifies the inequality. Now $\sum_j\sin^2(2\phi_j)\ge L-1$. Independence therefore bounds $|A(z)|$ exponentially on these arcs too. Every coefficient is bounded by the circle maximum. Absorbing $m+1$ into the exponent proves (4). $\square$

## 3. Testing the mark

Choose $D_a$ as the dual cube function of $F_a$, i.e. the average over directions of the product of the other $2^s-1$ corners, conjugating the odd ones. It has modulus at most one, satisfies (3) with $K=1$ by Gowers–Cauchy–Schwarz, and $\mathbb E F_aD_a=\|F_a\|_{U^s}^{2^s}$. In fact the next argument works uniformly for any such family with $K=2^{o(n)}$.

Set $b(a,y)=P_{\ge r}D_a(y)$. Its global 2-norm is at most one. Condition on $a$ in (2) and use (4) at $\beta=2^{n-m}\theta$. The constants from $a$ and the leading one have modulus one. As $m\sim\delta n$, this gives (2) with some positive exponent depending on $\alpha,\delta,s$. Signed transfer now gives $\mathbb E Fb=o(1)$. The omitted part is bounded by $\|P_{<r}F\|_2$ by orthogonality. First take the limit superior in n and then send $\alpha$ to zero. This proves (1) and the claimed uniformity. For bounded modifications on $o(1)$ of the launches use a telescoping sum on cube corners, each marginally uniform.

For the decision tree take $D_a$ to be its output sign. Each depth-$q$ leaf indicator is a product of at most q terms $(1\pm(-1)^P)/2$. Expansion has absolute coefficient sum at most one and each resulting phase has degree at most d over $\mathbb F_2$. Such a phase satisfies (3) with $K=1$ and $s=\max(2,d+1)$ by vanishing of its s-fold derivative and Gowers–Cauchy–Schwarz. Sum over at most $2^q$ leaves. This handles worst-case $q=o(n)$ and randomized trees by conditioning on their coins. Expected $o(n)$ cost reduces to this case by truncating at a sublinear budget much larger than the expectation. For a Boolean prediction B we have
$$
            \Pr(B\ne f)=p+(1-2p)\mathbb EB+o(1).
$$
A constant advantage requires linear expected cost by the same argument on subsequences.

## 4. What remains for convergence

Given the inputs in [Binary §5][binary], it would suffice to predict the **finite** $5n$-step hit of 1 with vanishing error along any unbounded subsequence using the decision trees above, for some fixed d. Even nonuniform trees would do. The proof supplies no such tree. Bounds on a fixed number of ordinary bits or a low real polynomial degree alone do not control arbitrary XOR questions. Conversely the argument allows coefficients of the questions to depend arbitrarily on revealed low bits. It does not cover degrees growing with n, or imply a reduction of circuit value to Collatz.

The motivation comes from [note 207][207] on the correlation of binary polynomials with a phase, [208][208] on rotating Walsh levels by a noise parameter and [210][210] on Gowers structure. The proof uses an elementary cube calculation instead of their deep estimates. In particular no polynomial inverse theorem is assumed.

[integer]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/GOWERS.md
[binary]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/landing/BINARY.md
[signed]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/PRODUCTS.md
[coarse]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[207]: https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000207-mod-three-correlation-bound
[208]: https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000208-polynomial-fourier-growth
[210]: https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000210-gowers-u4-polynomial-inverse
