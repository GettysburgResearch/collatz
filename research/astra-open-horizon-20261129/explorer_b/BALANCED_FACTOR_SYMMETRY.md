# Balanced ordinary factors by exchanging marked prime divisors

**Source-qualified written theorem.** Let \(F\) be a bounded observable on the positive integers, \(|F|\le1\), with the following two properties. For every fixed smooth compactly supported cutoff \(\chi\) on \((0,\infty)\),
\[
 \sup_{\xi\in\mathbb R}\left|\int \chi(x/X)F(\lfloor x\rfloor)x^{-i\xi}\,dx/x\right|=o(1)
 \quad(X\to\infty).                                                   \tag{1}
\]
At inputs of size \(\asymp X\), a same-time, equal-odd-count physical meeting before \(\frac14\log_2 X\) preserves its value. It suffices to have this property at all sufficiently large \(X\).

For example the centered indicator of **any fixed ordinary component** satisfies these conditions, as does any bounded invariant mark after subtracting its natural mean. The same inputs allow a fixed finite set of defective edges. The continuous-frequency estimate for the centered mark was proved in [44dea398, §1](MULTIPLICATIVE_UNIFORMITY.md) from the actual PR219 moving-band estimate and the ordinary macroscopic discrepancy. A fixed smooth cutoff follows by partition into octaves and bounded-variation approximation. Natural existence for the invariant component law uses the ordinary minimum and precursor results. The cutoff approximations to native terminal marks and the nonresonant unit branch twists from [e2dfcf90, §2](https://github.com/GettysburgResearch/collatz/blob/e2dfcf9008d5c4876293c8930f51ecbc9df8d8ed/research/astra-open-horizon-20261129/explorer_a/PRODUCT_TERMINAL_CLOCK_SPECTRUM.md) also satisfy these requirements, with the centering and twists specified there.

Fix \(0<\eta<1/2\). Let \(L=\log(PQ)\to\infty\), where \(\eta L\le\log P,\log Q\). In particular \(P=Q\) is permitted. Fix \(2/3<a<b<d<1\) and put \(W=L^d\). Sample \(p,q\) independently from **all integers** in \((P,P e^W]\), \((Q,Q e^W]\) with probability proportional to \(1/p,1/q\), respectively. The log size of each factor is thus prescribed up to \(o(L)\). Then
\[
        \boxed{\ \sup_{|v|,|w|\le1}
        |\mathbb E\, F(pq)v(p)w(q)|\longrightarrow0.\ }               \tag{2}
\]
All factor tests may change with \(P,Q\). In particular the standard-basin bit at the product is independent in total variation of any **pair of bounded-cardinality marks** of the exact factors, including their two standard-basin bits. The full ordered pair of factor identities determines the product. Estimate (2) is a rectangle-norm statement on those identities.

For independent ordinary uniform factors on the **fixed octaves** \((P,2P],(Q,2Q]\), the argument below also proves
\[
 \sup_{\substack{g\ {\rm multiplicative},\ |g|\le1\\ |w|\le1}}
        |\mathbb E\,F(pq)g(p)w(q)|=o(1).                              \tag{3}
\]
The roles may be exchanged. This gives independence from each exact factor separately on fixed balanced octaves. The arbitrary two-weight result (2) uses the specified wider harmonic sampling.

## A marked prime against arbitrary data on two ordinary cofactors

Use medium primes \(\mathcal R=(\exp(L^a),\exp(L^b)]\cap\mathbb P\) and \(Z=\sum_{r\in\mathcal R}1/r\sim(b-a)\log L\). First fix a dyadic block \(R<r\le2R\) meeting this window, and ordinary dyadic blocks \(A<s\le2A,\ B<t\le2B\), where \(\log A,\log B\asymp_\eta L\). One may use zero test weights at all partial block endpoints. Write \(Y=RAB,\ U=AB\), and let \(D\) be a product of at most \(k\) more medium primes, with \(k\) fixed independently of \(L\). For arbitrary unit-bounded tests \(u(r),v(s,t)\),
\[
 (\log R)\sum_{r,s,t}\frac{u(r)v(s,t)}{rst}F(Drst)=o_k(1).          \tag{4}
\]
The estimate is uniform in the tests, blocks and \(D\). The weight of \((s,t)\) in (4) may couple their **full identities**.

Indeed set \(C(\xi)=\sum_{s,t}v(s,t)(st)^{-1-i\xi}\). With \(M=\min(A,B)\), its coefficient at an integer \(n\asymp U\) is bounded by \(d_M(n)/n\), where \(d_M(n)=\sum_{M<e\le2M}1_{e\mid n}\). For \(j\ge1\) the Chinese remainder theorem gives
\[
 \sum_{\substack{n\asymp U\\n+j\asymp U}}d_M(n)d_M(n+j)
 \ll U\,\sigma_{-1}(j)+M^2\ll U\,\sigma_{-1}(j).                    \tag{5}
\]
For divisors \(e,f\asymp M\), a joint progression exists only if \(g=(e,f)\mid j\); it has at most \(O(Ug/(ef)+1)\) places. On writing \(e=ge',f=gf'\), both reciprocal sums on the shortened dyadic block are \(O(1)\). At \(j=0\) the same argument gives \(O(U\log(2U))\). Since \(\sum_{j\le J}\sigma_{-1}(j)\ll J\), a Gaussian majorant of \(1_{[-T,T]}\) and \(|\log(m/n)|\gg |m-n|/U\) give, for every \(T\ge1\),
\[
              \int_{-T}^{T}|C(\xi)|^2d\xi
                          \ll 1+T\log(2U)/U.                          \tag{6}
\]
In detail the off-diagonal after Gaussian transformation is bounded by \(O(T/U)\sum_{j\ge1}\sigma_{-1}(j)e^{-c(Tj/U)^2}=O(1)\) by the summatory estimate. The short *divisor block* in (5) matters. Using the unrestricted divisor function would introduce unwanted logarithms.

Choose \(b<c<1,\ H=\exp(L^c),\ h=H/Y\). The normalized log-interval multiplier \(K_h(\xi)=(e^{ih\xi}-1)/(ih\xi)\) satisfies
\(\|CK_h\|_2^2\ll1+R\log(2U)/H=O(1)\) by (6). For
\(B_0(\xi)=(\log R)\sum_{r\in(R,2R]\cap\mathbb P}u(r)r^{-1-i\xi}\)
the set where \(|B_0|>\delta,\ |\xi|\le Y^2\), lies in \(O_\delta(1)\) bounded intervals of total length \(O_\delta(1)\), exactly by the PNT, Jain and Gram argument of [44dea398, §2](MULTIPLICATIVE_UNIFORMITY.md). Here \(\log R\ge(1+o(1))L^a,\ \log Y\asymp L\), which verifies its range independently of the relative sizes of \(s,t\). Both polynomials are bounded uniformly. Pair \(B_0 C K_h\) with the log Fourier transform of \(\chi(x/Y)F(\lfloor Dx\rfloor)\), taking \(\chi=1\) on \([1/2,9]\), smooth with fixed compact support. The latter transform has bounded \(L^2\) norm and \(o(1)\) supremum by (1) at \(DY\). Cauchy–Schwarz gives \(O(\delta)\) off the exceptional intervals, (1) gives \(o_\delta(1)\) inside them, and the range \(|\xi|>Y^2\) contributes \(O(1/H)\) using \(\|1_{|\xi|>Y^2} K_h\|_2=O(1/H)\). This proves cancellation with each literal product sample smoothed downwards over log length \(h\).

To undo smoothing, first discard cofactors with dyadic valuation \(>J\), at relative cost \(O(2^{-J})+o(1)\) in the full absolute harmonic sum. On each remaining pair of valuation cells write \(s=2^u s',t=2^v t'\) with \(s',t'\) odd and \(u,v\le J\). For \(n=Drst\), smoothing compares \(F(n)\) with \(F(n-e)\), \(0\le e\ll DH+1\). At clock \(\lfloor(\log_2Y)/4\rfloor\), the actual counted-fusion theorem excludes \(O(R_0\sqrt{\log(2+e)/\log Y})\) bad target residues modulo the corresponding binary period \(R_0\). Translating the bad residues from lower to upper endpoint has the same count. Pulling back by \(2^{u+v}D\) costs at most \(2^{2J}\). For fixed \(r\) and the shorter odd cofactor, the longer cofactor runs in an octave of size at least \(U^{1/2}/2^J\gg_J R_0\), and multiplication by the fixed odd factors permutes the residues. Every residue thus has \(O_J(1/R_0)\) of the full normalized triple mass, by using \(\sum_{R<r\le2R,\ r\ {\rm prime}}1/r\ll1/\log R\) on the prime block and the bounded reciprocal sum on the shorter block. A cell having a prescribed value of \(e\) has normalized log-smoothing mass \(O(1/(DH))\) at each sample, since \(\lfloor Dx\rfloor\) is constant on intervals of length \(1/D\). Summing over all \(e\) gives \(O_J(\sqrt{\log(2+DH)/\log Y})=o_{J,k}(1)\). The physical paths remain above every fixed defect floor up to the testing clock. Let \(L\to\infty\) then \(J\to\infty\). This proves (4). [Complete counted-fusion source, PR146](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

In particular take any fixed number of independent medium primes with probabilities \(\pi(r)=1/(Zr)\), and independent harmonic ordinary cores in the two wide boxes. For the product of all of these variables, (4) gives cancellation against any bounded function of **one specified prime** times any bounded function of **all the remaining primes and both cores together**. Fix the other primes to get \(D\), split the two cores and the free prime into dyadic blocks, and sum (4). There are \(O(W)\) core blocks on either side and the sum of \(1/\log R\) over prime blocks is \(O(Z)\). These factors are paid by the two core normalizations \(\asymp W\) and the prime normalization \(Z\). The same conclusion holds for separated test factors of uniformly bounded \(L^2\) norms: truncate both at a fixed height, using independence and \(\mathbb E |g|1_{|g|>K}\le\|g\|_2^2/K\), then let the height grow.

## Creating interchangeable prime coordinates on the true source boxes

Write \((x)_j=x(x-1)\cdots(x-j+1)\), and let \(\omega(p)\) count distinct prime divisors in \(\mathcal R\). For the harmonic \(p\)-box and every fixed \(k\),
\[
                     (\omega(p))_k/Z^k\longrightarrow1
                        \quad\hbox{in }L^2.                           \tag{7}
\]
For each product \(\ell\) of at most \(2k\) distinct marked primes,
the normalized harmonic mass of its multiples is \(1/\ell+O(1/(PW))\) uniformly, by the elementary harmonic sum. The number of terms is at most \(\exp(O_k(L^b))=P^{o(1)}\). Expanding factorial moments therefore gives \(\mathbb E(\omega)_j=(1+o(1))Z^j\) at every \(1\le j\le2k\); removing repeated primes in the independent main sum costs at most \(O_k(Z^{j-2}\sum_{r\in\mathcal R}r^{-2})\) for \(j\ge2\). Squaring the falling factorial gives its leading \((\omega)_{2k}\) and a fixed linear combination of lower ones. This proves (7); the one-mark assertion for \(q\) is identical.

By (7), any unit-bounded expectation in (2) changes by \(o_k(1)\) when the first input receives \(k\) ordered distinct prime divisor marks and the second receives one, normalized by \(Z^{k+1}\). Write these inputs
\[
             p=s r_1\cdots r_k,\qquad q=t r_0.
\]
For fixed marks the corresponding harmonic core interval for \(s\) is the original one divided by \(\prod_{i=1}^k r_i\); replacing it by the original fixed \(s\)-interval costs \(O_k(L^b/W)+o(1)\) in normalized mass, by the harmonic measure of the two boundary strips. The \(t\) interval has the same bound. Tests may be extended by zero. The probability of a coincidence in independent prime samples is \(o_k(1)\) by \(\sum\pi(r)^2=o(1)\). Consequently all \(k+1\) marks may now be sampled **independently with the same law \(\pi\)**, independently of the two ordinary cores on fixed wide boxes. Values of the factor tests keep their exact arguments \(s\prod r_i,t r_0\). The order is always fixed \(k\) followed by \(L\to\infty\).

## Exchanging the marks and extracting one independent test

Here is the finite Hilbert-space step. Write \(V=v(s\prod_{i=1}^kr_i)\) and \(B=w(t r_0)\) as vectors in their respective probability \(L^2\) spaces. They have norm at most one and \(V\) is symmetric in \(r_1,\ldots,r_k\). The vector \(\Phi=F(st\prod_{i=0}^k r_i)\) is exactly symmetric in all \(k+1\) marks and has norm at most one. Cores stay attached to their original factors throughout the argument.

For any symmetric first-side vector \(A\), write \(\rho_A\) for its positive one-coordinate reduced density matrix on \(L^2(\pi)\), tracing out the core and other prime coordinates; its trace is \(\|A\|_2^2\). Define \(\rho_B\) by tracing out \(t\). If \(P_{\rm sym}\) averages the \(k+1\) prime coordinates over permutations, then
\[
 \|P_{\rm sym}(A\otimes B)\|_2^2
 =\frac{\|A\|_2^2\|B\|_2^2+k\,{\rm Tr}(\rho_A\rho_B)}{k+1}.         \tag{8}
\]
Indeed the orthogonal projection may be paired against the original vector, and the \(k+1\) cosets of the first \(k\) permutations amount to keeping or exchanging \(r_0\) with \(r_i\). Expanding in an orthonormal basis shows each exchanged inner product equals \({\rm Tr}(\rho_A\rho_B)\), including for complex weights and arbitrary finite core spaces.

Fix \(0<\theta,\epsilon<1\). Let \(E\) project onto eigenvalues of \(\rho_B\) larger than \(\epsilon\), of rank at most \(1/\epsilon\). In the \(k\)-prime space let \(N_E=\sum_i E^{(i)}\), where the superscript means action at coordinate \(i\). Its commuting projections have integral sum spectrum \(0,\ldots,k\). Split \(V=V_0+V_1\) at occupation \(N_E<\theta k\) and \(N_E\ge\theta k\); both pieces remain symmetric. Then
\[
  {\rm Tr}(E\rho_{V_0})=k^{-1}\langle V_0,N_E V_0\rangle\le\theta,
  \qquad {\rm Tr}(\rho_{V_0}\rho_B)\le\theta+\epsilon .
\]
By (8), \(|\langle\Phi,V_0\otimes B\rangle|
 \le(1/(k+1)+\theta+\epsilon)^{1/2}\).
Complex conjugation of the factor tests may be absorbed before forming the vectors.

On the remaining occupation set put \(\widetilde V=kN_E^{-1}V_1\), of norm at most \(1/\theta\). Thus \(V_1=k^{-1}\sum_i E^{(i)}\widetilde V\). By symmetry the \(k\) corresponding tests against \(\Phi\) agree. Expand the \(i=1\) projection in an orthonormal basis of \(E\). There are at most \(1/\epsilon\) terms, each a single \(L^2\)-normalized function of \(r_1\) times a function of \((s,r_2,\ldots,r_k)\) of norm at most \(1/\theta\). Multiplication by the independent factor \(B(t,r_0)\) preserves this latter bound. The single-mark result after (6) makes each correlation \(o_{k,\theta,\epsilon}(1)\), uniformly, including after truncation of the \(L^2\) functions. Taking the source limit gives a limsup at most \((1/(k+1)+\theta+\epsilon)^{1/2}\). Choose \(k\) arbitrarily large and \(\theta,\epsilon\) arbitrarily small. This proves (2).

## Fixed octaves with a multiplicative weight

For (3) mark one medium prime \(r\mid p\). The estimate \(\omega(p)/Z\to1\) in \(L^2\) also holds for the uniform fixed octave: each divisor count is \(P/\ell+O(1)\), with \(P^{o(1)}\) terms. Apart from normalized loss \(o(1)\) from \(r^2\mid p\) (sum \(O(\sum_{r}r^{-2}+\#\mathcal R/P)\)), multiplicativity gives \(g(p)=g(r)g(s)\). Within each dyadic prime block subdivide \(r\) into a fixed number \(O(1/\gamma)\) of ratio-\((1+\gamma)\) intervals. On a subinterval with left endpoint \(R'\), replace the exact condition \(P<rs\le2P\) by \(P/R'<s\le2P/R'\). For each \(r\) the two changed strips have \(O(\gamma P/r+1)\) integers, so the total relative loss is \(O(\gamma)+o(1)\) after the mark normalization. The ordinary uniform weights convert to the harmonic weights in (4) by bounded separate factors \(r/R'\), \(s/(P/R')\), \(q/Q\), because \(rsq\asymp PQ\). Each \(s\) range meets \(O(1)\) dyadic blocks. Sum (4), first at fixed \(\gamma\), then let \(\gamma\downarrow0\). No common-factor condition is needed for completely multiplicative \(g\).

Finite rectangular arrays of (possibly different) component bits at products of independent factor rows and columns on the wide log boxes obey the product law by the usual entry-by-entry telescoping: after fixing all other variables each other entry depends on at most one of the two selected factors. Adding arbitrary factor marks keeps that property. The standard one-edge visit-to-five observable satisfies the same two-weight estimates and has both colors at positive density. Applying (2) to force ordinary convergence still needs an arithmetic relation involving the true components or their physical terminal orbits. No such relation is assumed in (2) or (3).

For clarity the full terminal corollary in these boxes uses \(m(n)\), the first date \(t(n)\) attaining it, its odd count \(j(n)\), \(\alpha=\log_2 3\), and \(S(n)=\log_2 n+\alpha j(n)-t(n)\). For \(Z(n)=(m(n),S(n))\), \((Z(p),Z(q),Z(pq))\) tends weakly to three independent copies of its ordinary law. With \(\Delta j=j(pq)-j(p)-j(q)\), \(\Delta t\) defined likewise, and \(e(x)=e^{2\pi i x}\), its joint character \(e(u\Delta j+v\Delta t)\) vanishes in the limit against bounded continuous terminal tests if \(u+\alpha v\notin\mathbb Z+\alpha\mathbb Z\). Otherwise choose the unique integer \(h\) with \(u+\alpha v-h\alpha\in\mathbb Z\); under the independent limiting terminal law the character is \(e((h-v)(S_3-S_1-S_2))\). To apply (2), use the bounded pre-first-hit correction and the finite cutoff test of [e2dfcf90, §3](https://github.com/GettysburgResearch/collatz/blob/e2dfcf9008d5c4876293c8930f51ecbc9df8d8ed/research/astra-open-horizon-20261129/explorer_a/PRODUCT_TERMINAL_CLOCK_SPECTRUM.md). The missed-visit indicator at that cutoff has a natural mean tending to zero and is itself finitely defective; (2) on its centered form bounds the exceptional product mass. The ordinary factor laws transfer to harmonic boxes by partial summation. The exact identity \(\Delta S=\alpha\Delta j-\Delta t\) supplies the resonant case literally. This extends the source range of that earlier terminal theorem.

## Finite verification

[MarkedPrimeSwap.lean](MarkedPrimeSwap.lean) was compiled locally under Lean 4.36.0 with Std. Its three named roots prove the finite integer-array reduced-density trace expansion, literal product symmetry and the shifted restricted-divisor gcd gate. The [Python replay](check_marked_prime_swap.py) uses exact Gaussian-integer arithmetic on 36 symmetric tensor cases, covering 21,360 core-and-mark states, and compares 205 literal divisor correlations with independently expanded Chinese-remainder counts. The spectral occupation argument, analytic estimates and Collatz inputs remain written proofs. [Local checkout receipt](../../../reports/astra-open-horizon-20261129/explorer_b/marked-prime-swap-replay.txt)
