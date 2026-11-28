# A summable boundary criterion for complete orbit closure

**PRIOR written theorem, independently reconstructed here.** This is a sufficient global criterion, not an established estimate for the Collatz basin. Its purpose is to identify an actual energy estimate that would settle both escape and additional positive cycles. It concerns disagreement of eventual orbit labels, which is a different quantity from failure of a prescribed counted merger.

**Priority correction, 28 November 2026.** Lean Assurance Lab's [Paper 212 v1, “Density from dyadic siblings”](https://rstation.ai/problems/collatz/papers/212) already proves the dyadic summability criterion, including finitely many exceptional edges. [PR217's pinned reconstruction](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/collision/DYADIC_BOUNDARY_ZERO_ONE.md) already states the harmonic form, the even-edge equivalence, and the positive-density implication below. Our independent proof is retained as a checked dependency and active target; it is not a new theorem of this pass. The current infinite argument is written mathematics. We did not replay the finite Lean checks associated with those sources.

Let

\[
 T(n)=\begin{cases}n/2&2\mid n,\\(3n+1)/2&2\nmid n.\end{cases}
\]

For a Boolean function \(f:\mathbb N_{>0}\to\{0,1\}\), put

\[
 \mathcal V(f)=\sum_{n\ge1}\frac{|f(n+1)-f(n)|}{n}.
\]

## Theorem

Suppose \(f\circ T=f\) and \(\mathcal V(f)<\infty\). Then the natural mean of \(f\) exists and belongs to \(\{0,1\}\). If, in addition, every positive target prime to three has a predecessor set of positive lower natural density, then \(f\) is constant at every positive integer.

Consequently, under that predecessor-density input, proving

\[
 \sum_{n\ge1}\frac{
  |1_{\{n\text{ reaches }1\}}-1_{\{n+1\text{ reaches }1\}}|}{n}<\infty
 \tag{1}
\]

would prove the full Collatz conjecture. No estimate establishing (1) is claimed here.

The predecessor-density hypothesis is supplied by the outside written theorem [Weaver, *A uniform linear lower bound for Collatz predecessor counts*, Paper 10](https://rstation.ai/problems/collatz/papers/10). Only its fixed-target positive-density consequence is used. Its reported formal dependencies have not been rebuilt in this pass.

## Proof of the scaling assertion

Write \(a_n=|f(n+1)-f(n)|\). Invariance gives the two exact identities

\[
 f(2n)=f(n),\qquad f(2n+1)=f(3n+2).
 \tag{2}
\]

For \(j\ge0\), set \(F_j(x)=f(\lfloor2^jx\rfloor)\) where the argument is positive. Work on an arbitrary fixed compact interval \([A,B]\subset(0,\infty)\), ignoring the finitely many early \(j\) for which its leftmost argument is zero.

On the first half of the cell \([n2^{-j},(n+1)2^{-j})\), the difference \(F_{j+1}-F_j\) vanishes. On the other half its absolute value is \(a_{2n}\). Thus

\[
 \|F_{j+1}-F_j\|_{L^1[A,B]}
 \le 2^{-j-1}\sum_{A2^j-1\le n\le B2^j+1}a_{2n}.
 \tag{3}
\]

After discarding finitely many indices, every summand has \(n\asymp_{A,B}2^j\). A fixed \(n\) occurs in only \(O_{A,B}(1)\) of these ranges. Summing (3) over \(j\), and using \(\sum a_{2n}/n<\infty\), proves

\[
 \sum_j\|F_{j+1}-F_j\|_{L^1[A,B]}<\infty.
 \tag{4}
\]

Hence \(F_j\) converges in local \(L^1\) and almost everywhere to a Boolean function \(F\). The exact identity \(F_j(2x)=F_{j+1}(x)\) gives \(F(2x)=F(x)\) almost everywhere.

We also need tripling invariance. For complete dyadic cells, define \(G_j(x)=f(3n+2)\) on the cell indexed by \(n\). Equation (2) and the calculation above give

\[
 \int_{n2^{-j}}^{(n+1)2^{-j}}|G_j-F_j|\,dx
 =2\int_{n2^{-j}}^{(n+1)2^{-j}}|F_{j+1}-F_j|\,dx.
 \tag{5}
\]

Moreover, \(F_j(3x)\) on that cell takes only the values
\(f(3n),f(3n+1),f(3n+2)\), so

\[
 \int_{n2^{-j}}^{(n+1)2^{-j}}|F_j(3x)-G_j(x)|\,dx
 \le 2^{-j}(a_{3n}+a_{3n+1}).
 \tag{6}
\]

The hypothesis implies \(N^{-1}\sum_{n\le N}a_n\to0\): split at a fixed \(M\), bound the tail average by \(\sum_{n>M}a_n/n\), then let \(M\to\infty\). Summing (6) over cells in a compact interval therefore tends to zero. The two endpoint cells cost \(O(2^{-j})\). Equations (4)–(6) imply \(F(3x)=F(x)\) almost everywhere.

The function \(u\mapsto F(e^u)\) is measurable and periodic with periods \(\log2\) and \(\log3\). Their ratio is irrational. Translation continuity in local \(L^1\), or ergodicity of the corresponding irrational circle rotation, makes this function constant almost everywhere. As \(F\) is Boolean, its constant \(c\) is zero or one.

Finally,

\[
 2^{-j}\sum_{2^j\le n<2^{j+1}}f(n)=\int_1^2 F_j(x)\,dx\longrightarrow c.
\]

Local \(L^1\) convergence controls the same integral uniformly over upper endpoints in \([1,2]\). Decomposing any initial interval of integers into complete dyadic shells and one final partial shell proves the natural mean is \(c\).

## From the mean to every integer

If some source has label \(1-c\), a positive target prime to three with the same label lies on its forward orbit. To see this, remove initial factors of two. An odd multiple of three has an accelerated successor prime to three; an odd unit already qualifies. Every predecessor of that target has label \(1-c\). The stated positive lower-density input then contradicts the natural mean \(c\). This proves pointwise constancy.

## What the estimate must control

Condition (1) is equivalent, up to absolute comparison constants, to summability over dyadic scales of the normalized number of adjacent label disagreements. A bound \(O((\log N)^{-1-\varepsilon})\) for those normalized counts would suffice.

It is enough to control only the even edges. In fact (2) gives
\(a_{2n+1}\le a_{2n}+a_n\). If
\(A=\sum_{n\ge1}a_{2n}/(2n)<\infty\), the truncated variation satisfies

\[
 V(2X+1)\le1+2A+\tfrac12V(X).
\]

Iteration on \(X=2^j-1\) gives \(\mathcal V(f)\le2+4A\). The converse follows by taking a subseries. This identifies the exact edges in (3) as a sufficient target without an additional odd-edge estimate.

The existing generic counted-pair absorption estimate has inverse-square-root order in the available clock. It does not establish this summability. The construction in (3) shows exactly where the stronger information is used: it prevents Boolean mass from moving indefinitely to finer spatial scales. Neither natural density, equality of the densities in every fixed progression, nor convergence of each fixed Fourier coefficient supplies (4).

The active attack is to bound this boundary energy using certified neighbor switches and the actual invariant label. Replacing the label disagreement by generic nonabsorption loses the information the criterion needs. The criterion and its even-edge reduction have the explicit prior sources named above.
