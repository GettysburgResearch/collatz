# Products that meet neither prime factor's orbit

**PROPOSED, source-qualified written theorem.** Use the ordinary positive shortcut \(T\). Assume the counted-fusion, positive-predecessor and ordinary minimum-density inputs specified in the two companion notes. The analytic number theory is free of RH. If any positive source misses 1, then for some \(c>0\) and all sufficiently large \(R\),
\[
 \sum_{\substack{p<q\ {\rm prime},\ pq\le R\\
  \operatorname{orb}(pq)\cap(\operatorname{orb}(p)\cup\operatorname{orb}(q))=\varnothing}}
       \frac1{pq}\ \ge\ c(\log\log R)^2.                              \tag{1}
\]
Thus the obstruction occupies positive lower relative harmonic weight among all squarefree semiprimes. One may confine the sum to the smaller-factor band below. In every such product counted by the proof, both primes have the same convergence bit, and the product has the opposite bit. The theorem tests forward intersection at arbitrary, potentially unequal clocks. Under full convergence every product meets both factor orbits at 1.

The same harmonic lower bound holds for the **decidable** mismatch \(F(pq)\notin\{F(p),F(q)\}\), with \(F(u)\) testing a visit to 1 by \(5(1+\lfloor\log_2u\rfloor)\). Under full convergence the corresponding sum is \(o((\log\log R)^2)\) on the selected band. These two statements give a finite-statistic equivalence on the band. The proof establishes neither vanishing nor an individual factor merger for every product.

Write \(\operatorname{orb}(u)=\{T^i u:i\ge0\}\). Use integer product octaves \(Y=2^k\) and the band \(\mathcal S_Y\) of \(Y<pq\le2Y\) with \(\exp((\log Y)^a)<p\le\exp((\log Y)^b)\), where \(2/3<a<b<1\) and \(a<b^2\). Let \(\mu_Y\) be uniform on this actual finite set, which has size \((b-a+o(1))Y\log\log Y/\log Y\). For its endpoints, changing a strict endpoint to a closed one has negligible normalized cost. Let \(b_1\) denote the ordinary density of the known basin. [Smaller-factor weighted theorem](WEIGHTED_SEMIPRIME_SAMPLING.md) · [Finite-clock inputs and the rare-prime transfer](FINITE_FACTOR_DISCREPANCY.md).

## Independence at the larger prime

Let \(f(n)\) be the exact known-basin bit or the finite bit \(F(n)\). Uniformly in arbitrary complex weights \(|v_q|\le1\) depending only on the *larger* prime in this octave,
\[
 \mathbb E_{\mu_Y} v_q\,(f(pq)-b_1)=o(1).                             \tag{2}
\]
For a component bit of any other fixed union with natural density, replace \(b_1\) by that density. This is separate from the smaller-factor law, which allows both a varying component and a varying subpower odd multiplier. Here a common ordinary mean on macroscopic subintervals is used. We first prove (2) for the exact component bit.

Set \(L=\log Y\), choose \(b<c<1\) and \(0<\sigma<\min(a-2/3,a/2)\), and put \(H=\exp(L^c),\ h=H/Y,\ V=\exp(L^\sigma),\ d=V^{-3}\). In each smaller-prime dyadic block let \(P<p\le2P\) and \(Q_0=Y/P\). For the moment take a complete block. Use the same four long-prime blocks \(Q_0/4<q\le4Q_0\) as before. This time the short polynomial \(B(t)=\sum_{p\sim P}p^{-1-it}\) is unweighted, and the long polynomial \(C(t)=\sum_qv_q q^{-1-it}\) has arbitrary coefficients. Jain's Lemma 2.6 with ambient height \(Y^2\) gives
\[
 \sup_{V\le|t|\le Y^2}|B(t)|
 \ll \exp\!\left(-c_0 L^{a-2/3}/(\log L)^{1/3}\right)+L^3/V.
\]
Indeed \(P\ge\frac12\exp(L^a)\) meets the size threshold, and \(a>2/3\). The mean-value and outer frequency estimates of (2) in the [smaller-factor note](WEIGHTED_SEMIPRIME_SAMPLING.md) use only \(|v_q|\le1\) for the long polynomial. Consequently its super-logarithmic \(L^2\) short-to-long smoothing estimate still holds, uniformly over all these \(v_q\), without any exceptional-frequency count. The two partial dyadic blocks at the ends of the prescribed smaller-prime band may both be discarded: Brun–Titchmarsh for \(q\) and the elementary prime upper bound for \(p\) give total \(O(Y/(L^{1+a}))\). Discarding them avoids applying a complete-block form of Jain's lemma to partial polynomials. [S. Jain, *Existence of Smooth Numbers in Short Intervals*, Lemma 2.6](https://doi.org/10.1093/qmath/haag010).

For the long averaging scale write \(I_q=[qP,2qP]\). The ordinary quantitative prime number theorem at scale \(P\), including any subinterval by subtracting two endpoint estimates, gives
\[
 d^{-1}\sum_{\substack{p\sim P\\ x<pq\le e^d x}}p^{-1}
 =\frac{1}{\log P}\frac1d\int_0^d {\bf1}_{I_q}(xe^u)\,du
  + O\!\left((\log P)^{-2}+d^{-1}e^{-c_1\sqrt{\log P}}\right)
\]
uniformly for \(x\in[Y,2Y]\) and the four \(q\)-blocks. This follows by integration of \(1/\log t\) in \(d\log t\) over the intersected prime window. The error for the two endpoints at prime scale \(P\) is \(O(e^{-c_1\sqrt{\log P}})\) before division by \(d\). Since \(\sigma<a/2\) this part is smaller than every negative log power.

Integrate against \(f(\lfloor x\rfloor)-b_1\). Its sum over any interval in \([Y,2Y]\) is \(o(Y)\), uniformly in the two endpoints by ordinary natural density. For each \(q,u\) the indicator above cuts out one such interval; a partial unit cell costs \(O(1)\). The four \(q\)-blocks have \(\sum1/q=O(1/L)\). Therefore the main term, including the \(v_q/q\) coefficient from the large polynomial, contributes \(o(1/(L\log P))\) per block in normalized \(dx/Y\) mass, with one error function independent of \(P,q\). The error just displayed sums to \(o(\log L/L)\) over all blocks, as does the main term because \(\sum_P1/\log P=O(\log L)\). Summing the short-to-long smoothing estimate costs less than any fixed inverse logarithmic power. Finally remove the short smoothing through the actual counted-fusion charge exactly as in the smaller-factor note. Its absolute upper bound uses the unweighted semiprime population and still applies to \(|v_q|\le1\). Dividing by \(|\mathcal S_Y|/Y\) proves (2).

For the finite bit start with either common bounding deadline \(K_\pm(Y)\) of the [finite discrepancy note](FINITE_FACTOR_DISCREPANCY.md). Ordinary sources on \([Y,2Y]\) where this common bit differs from the exact known-basin bit are \(o(Y)\) by the minimum-clock theorem. Hence the macroscopic interval discrepancy is again \(o(Y)\). Its common-deadline transfer uses early fusion through \(t=\lfloor\frac14\log_2Y\rfloor\), before either source can reach 1. Squeezing the variable bit between the two common ones proves (2) for \(F\). Taking the sign of each conditional discrepancy shows that (2) is total-variation independence of the bit and the exact larger-prime coordinate.

## Why two separate laws give simultaneous failure

Let \(X=f(pq),\,A=f(p),\,B=f(q)\) be the three Boolean observations, using either exact basin bits or all three finite bits. There is an exact identity
\[
 {\bf1}_{X\ne A,\ X\ne B}=X(1-A-B)+AB .
\]
In particular the cubic term cancels, and separate factor independence is sufficient. From (2) and its smaller-factor companion,
\[
 \mu_Y(X\ne A,\ X\ne B)
 = b_1\mu_Y(A=B=0)+(1-b_1)\mu_Y(A=B=1)+o(1).                        \tag{3}
\]
The prime-pair agreement law on the right is the *actual* one. No prime marginal or independence between \(p\) and \(q\) is presupposed. If \(0<b_1<1\), the right side is at least \(\min(b_1,1-b_1)\mu_Y(A=B)+o(1)\).

## A triangle of well-separated primes

For **any fixed coloring of primes with two colors**, not necessarily a Collatz observable, the harmonic weight of same-color band pairs through \(R\) is \(\gg_{a,b}(\log\log R)^2\) for all large \(R\).

Choose \(r\) with \(\sqrt a<r<b\); then \(a<r^2<r<b\). Fix three disjoint intervals \([\alpha_i,\beta_i]\subset(0,1)\) in increasing order, centered on \(sr^2,sr,s\) for one fixed \(s\in(0,1)\), so narrow that
\([\alpha_i/\beta_j,\beta_i/\alpha_j]\subset(a,b)\) for all \(i<j\). Put \(M=\log R\). Independently take one prime \(p_i\) from each of the three windows \(\exp(M^{\alpha_i})<p_i\le\exp(M^{\beta_i})\), with probability proportional to \(1/p_i\). Each normalizing sum \(Z_i\) is asymptotic to \((\beta_i-\alpha_i)\log M\). All three products are \(\le R\) eventually, with every pair falling in its band at the associated dyadic product octave. For the last assertion, \(\log(p_i p_j)=\log p_j(1+o(1))\) uniformly for \(i<j\), and the exponent ratio was chosen in a compact subset of \((a,b)\); shifting the log product to the lower octave endpoint changes it by \(O(1)\).

Each triple has at least one monochromatic edge. Therefore
\[
 1\le\sum_{i<j}\frac1{Z_i Z_j}
       \sum_{\substack{p_i,p_j\ {\rm in\ their\ windows}\\f(p_i)=f(p_j)}}
       \frac1{p_i p_j}.
\]
The three pair windows are disjoint as sets of ordered smaller/larger factors, and each \(Z_iZ_j\gg(\log M)^2\). This proves the harmonic lower bound. The statement holds for a prime coloring chosen for the entire cutoff \(R\), provided each prime receives just one color across the three windows. A different coloring at each edge is outside the argument.

## From counts in octaves to (1)

Except for a harmless initial range, the sum over dyadic \(Y\le R\) of \(|\mathcal S_Y|/Y\) is \(O((\log\log R)^2)\), by the unmarked count and \(\sum_{k\le\log_2R}(\log k)/k=O((\log\log R)^2)\). On \(Y<n\le2Y\) the weights \(1/Y\) and \(1/n\) differ by a factor at most two. All the triple products above lie below \(R/2\) eventually, so only whole dyadic octaves are required for the lower bound. Multiplying (3) by \(|\mathcal S_Y|/Y\) and adding those octaves turns its \(o(1)\) errors into \(o((\log\log R)^2)\) by a fixed-cutoff split. Thus positive harmonic agreement implies positive harmonic simultaneous mismatch if \(0<b_1<1\).

Under the named positive-predecessor input any counterexample gives \(0<b_1<1\). For exact basin bits, on each simultaneous mismatch any shared forward vertex with either prime would force agreement of its invariant bit; this proves (1). The total reciprocal sum of all squarefree semiprimes up to \(R\) is \(O((\log\log R)^2)\) by \(\frac12(\sum_{p\le R}1/p)^2\), so the claimed lower relative proportion follows.

Under full convergence the exact simultaneous mismatch is identically zero. For the finite bits, the probability of simultaneous mismatch is bounded by the probability of mismatch with the smaller prime alone, which tends to zero by the rare-event prime upper transfer established in the companion note; summing as above proves the \(o((\log\log R)^2)\) claim on the selected band. In particular, a proof that every such product shares a forward vertex with at least one of its two prime factors would settle Collatz. Even a failure set of relative harmonic density zero on this band would suffice. At present there is no such merger or upper-density theorem.

Paper 233 samples a marked smaller prime under RH. PR220 localizes the clock of a meeting with the larger prime conditional on its existence. The conclusion here detects simultaneous absence of both meetings, subject to an actual counterexample, on a positive proportion of the harmonic semiprime population. The factor band, weights, and hypothesis differ from octave-by-octave prime-marginal independence. [Paper 233](https://rstation.ai/problems/collatz/papers/233) · [PR220's larger-prime merger theorem](https://github.com/GettysburgResearch/collatz/blob/330dc8f7f1f7e970ad52b2835bf151cc71e44030/research/semiprime-factor-clocks-20261128/FACTOR_MERGER_FLOOR.md).
