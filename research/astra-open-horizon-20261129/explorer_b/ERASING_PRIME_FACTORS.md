# What remains of a Collatz component after erasing prime factors

**Written conclusions from the two-factor theorem, a dimension-one sieve and the cited ordinary-source results.** Sample \(n\) uniformly on \((Y,2Y]\), let \(L=\log Y\), fix \(2/3<a<b<1\), and put
\[
 \mathcal P=\{p\text{ prime}:e^{L^a}<p\le e^{L^b}\},\qquad
 S(n)=\prod_{p\in\mathcal P}p^{v_p(n)},\qquad K(n)=n/S(n).
\]
Let \(\mathcal C(n)\) denote the actual ordinary forward component, with two integers in the same component precisely when their future orbits meet. There is a fixed ordinary component probability law \(\mu\) under the source-qualified PR215 input below. Then
\[
\begin{aligned}
 d_{\rm TV}(\mathcal L(\mathcal C(n),K(n)),\ \mu\otimes\mathcal L(K(n)))&\to0,\\
 d_{\rm TV}(\mathcal L(\mathcal C(n),S(n)),\ \mu\otimes\mathcal L(S(n)))&\to0,\\
 d_{\rm TV}(\mathcal L(\mathcal C(n),\mathcal C(K(n))),\ \mu\otimes\mu)&\to0. \tag{1}
\end{aligned}
\]
The variables \(K,S\) in the first two rows are their **exact integer values**. Knowing both determines \(n\). The product \(K(n)\) retains \((1-o(1))\log_2 n\) bits of ordinary height in probability. Whenever two distinct components have positive \(\mu\)-mass, (1) forces sharply different fates above the *same* large ordinary divisor. The resulting mismatch frequency between \(n\) and the deterministic smaller \(K(n)\) tends to \(1-\sum_C\mu(C)^2\). A bound making that frequency vanish on any unbounded subsequence would prove full convergence under the separately sourced positive predecessor densities. Such a bound remains open.

## The large cofactor

Equation (10) of the [multiplicative theorem](MULTIPLICATIVE_UNIFORMITY.md) holds for arbitrary tests of the cofactor \(q\) in \(n=pq\). Given any bounded test \(H\) of the exact stripped integer, set \(w_q=H(K(q))\), \(v_p=1\). The identity \(K(pq)=K(q)\) is exact for every \(p\in\mathcal P\). The sum therefore counts each \(n\) with multiplicity \(V(n)=\#\{p\in\mathcal P:p\mid n\}\). As in §5 there, its mean is \(\lambda\sim(b-a)\log L\), and \(\mathbb E|V/\lambda-1|=o(1)\). Consequently for any genuine bounded invariant mark \(f\),
\[
 \sup_{|H|\le1}\left|\mathbb E\,[f(n)-A_Y(f)]H(K(n))\right|=o(1),     \tag{2}
\]
uniformly in \(f\). This already gives total variation independence of any one basin bit and the exact cofactor \(K\), without introducing a global time or a stationary reference path.

Uniform ordinary convergence of all bounded invariant marks to their respective limiting means follows from PR215, equation (4), with both phases equal to one, approximating an octave indicator from above and below by continuous tests. Since the component set is countable and every bounded function on it pulls back to a genuine invariant mark, this says exactly that the ordinary octave component laws are Cauchy in total variation. Completeness of \(\ell^1\) gives their limit \(\mu\), a countably additive probability, and in particular uniform tightness. Fix a finite list of components carrying mass \(1-\epsilon\) under \(\mu\). For the indicator of each listed component take the supremum over \(H\) in (2), and sum the finitely many errors. The unlisted component rows of the joint law and the product law cost at most their marginal masses. Let \(\epsilon\downarrow0\). This proves the first row of (1). [PR215, ordinary Mellin rigidity, equations (1)–(4)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/NATIVE_MELLIN_RIGIDITY.md)

The mean \(\mathbb E\log S(n)\ll\log(e^{L^b})+o(1)\) follows by summing \(\log p\) over the divisibilities \(p^j\mid n\). The main term is \(\sum_{p\le e^{L^b}}\log p/(p-1)\ll L^b\), by partial summation of the ordinary prime upper bound. The sum of rounding errors is \(O(e^{L^b}L/Y)\), because for each \(p\) the number of possible exponents times \(\log p\) is \(O(L)\). Thus for a deterministic \(\zeta_Y\to0\), for instance \(\zeta_Y=L^{(b-1)/2}\), one has \(S(n)\le Y^{\zeta_Y}\) outside an \(o(1)\) fraction. Also \(V(n)\to\infty\) in probability, so \(K(n)<n\) with probability \(1-o(1)\).

Suppose both standard-basin colors have ordinary lower octave density at least \(\gamma>0\), as follows from a counterexample and the fixed-target predecessor input used in the companion. Equation (2) implies that outside a set of cores with total *sampled* mass \(o(1)\), the conditional proportion of each of these two colors among ordinary \(n\) having that core is at least \(\gamma/2\). Indeed the expected absolute discrepancy of the conditional bit from its mean is \(o(1)\), by the supremum over all core tests. For every source with such a core there is another source \(n'\) in the same octave, of the opposite color, with \(K(n')=K(n)\). In particular
\[
 \gcd(n,n')\ge K(n)\ge Y^{1-\zeta_Y}
\]
for \(1-o(1)\) of **all** ordinary sources on every large octave. This is a statement about actual different forward components, without a bound on the time needed to witness visits.

## Sifted sources and the smaller factor

Here a separate, elementary transfer handles any selected subset \(\mathcal Q\) of primes \(\le z\) with \(\log(2z)=o(\log Y)\), including all such primes. Write \(P=\prod_{p\in\mathcal Q}p\), \(\nu=\prod_{p\in\mathcal Q}(1-1/p)\). For an integer \(D\) with \(\log(2D)=o(\log Y)\) and a bounded invariant mark, we claim
\[
 {1\over Y}\sum_{\substack{Y<m\le2Y\\(m,P)=1}} f(Dm)
        =\nu\big(A_{DY}(f)+o(1)\big).                                 \tag{3}
\]
The error is uniform given common subpower bounds for \(z,D\). The mark \(f=1\) recovers the corresponding count. Octave endpoints or multipliers that leave a real rather than an integer scale can be rounded at a vanishing relative cost; \(\nu\gg1/\log(2z)\).

First remove the power of two from \(D=2^v D_0\), as \(f(Dm)=f(D_0m)\). The means \(A_{D_0Y}(f)\) and \(A_{DY}(f)\) differ by \(o(1)\) uniformly, by the uniform convergence of the ordinary octave laws just cited. Alternatively for the first mean one only needs the previously proved scalar comparison within its own octave; the uniform convergence handles the change of center.

Choose an integer window length \(H\) with
\[
 \log(2z)=o(\log H),\qquad \log H=o(\log Y).
\]
For example take \(\log H\asymp\sqrt{\log(2z)\log Y}\), raising it to \(\sqrt{\log Y}\) if necessary. Every length-\(H\) interval has \((1+o(1))H\nu\) admissible integers, uniformly in location and in \(\mathcal Q\). Indeed Granville and Soundararajan's form of the dimension-one fundamental lemma, Theorem 1.4.2, with modulus one gives relative error \(O(u^{-u/2})+O(H^{-1/4+o(1)}/\nu)\), \(u=\log H/\log(2z)\to\infty\). The second error tends to zero by Mertens' product bound. At the binary modulus \(R=2^{\lfloor(\log_2Y)/4\rfloor}\), the number of admissible integers on each class in \([Y/2,3Y]\) is \(O(\nu Y/R)\). Apply the same lemma with the binary modulus and all odd primes in \(\mathcal Q\), observing that \(\log(Y/R)/\log(2z)\to\infty\). The possible prime 2 only removes even classes and costs at most a factor two in the upper estimate. The theorem is uniform in the residue. [A. Granville and K. Soundararajan, *Multiplicative number theory: The pretentious approach*, Theorem 1.4.2 and its interval-in-a-progression proof](https://dms.umontreal.ca/~andrew/PDF/Book.To1.4.pdf)

Average the integer mark \(f(D_0m)\) at every admissible \(m\) over \(f(D_0(m+j))\), \(1\le j\le H\). For a fixed \(j\), the counted-fusion estimate at clock \(\log_2 R\) leaves an \(O(\sqrt{(1+\log(2+D_0H))/\log Y})=o(1)\) proportion of binary residues failing for the shift \(D_0j\). The odd multiplier permutes the classes, so the preceding sifted upper bound charges these exceptional inputs by \(o(\nu Y)\), uniformly before averaging in \(j\). Switching the order of summation gives a length-\(H\) admissible count as the weight for each ordinary \(m\). Truncating either end costs \(O(H/Y)=o(\nu)\) after normalization. The uniform fundamental lemma therefore replaces all interior weights by \(\nu(1+o(1))\). Finally \(Y^{-1}\sum_{m\sim Y}f(D_0m)=A_{D_0Y}(f)+o(1)\), by averaging the \(D_0\) adjacent shifts as in A's ordinary multiplier comparison or the transfer in the companion note. Here again the same counted-fusion bound controls every shift up to \(D_0=Y^{o(1)}\). This proves (3). [PR146, growing additive gaps](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

For a fixed selected set \(\mathcal Q\), let \(S_{\mathcal Q}(n)=\prod_{p\in\mathcal Q}p^{v_p(n)}\). As above, \(S_{\mathcal Q}\le Y^{o(1)}\) with probability \(1-o(1)\), uniformly under a common subpower bound for \(z\). Conditional on \(S_{\mathcal Q}(n)=d\), write \(n=dm\). The variable \(m\) ranges over exactly the \((m,P)=1\) integers in \((Y/d,2Y/d]\), for \(d\) supported on \(\mathcal Q\). Apply (3) at scale \(Y/d\) and multiplier \(d\), uniformly for all typical \(d\). The conditional mean of \(f(n)\) is \(A_Y(f)+o(1)\) there. Duality and finite component truncation as above give
\[
 d_{\rm TV}\big(\mathcal L(\mathcal C(n), S_{\mathcal Q}(n)),\,
                    \mu\otimes\mathcal L(S_{\mathcal Q}(n))\big)=o(1). \tag{4}
\]
This includes the second row of (1), and the exact full factorization at **all** primes below any prescribed subpower bound.

Taking multiplier 1 instead in the same sifted conditional law shows that \(\mathcal C(K(n))\) has marginal approaching \(\mu\) in total variation, where \(K\) is the original band-deleted cofactor. Indeed the conditional expectations of every invariant mark at \(m\) approach the common ordinary limit uniformly for typical \(d\), by (3) and PR215. Combine with the first row of (1) and apply the map \(K\mapsto\mathcal C(K)\) to the second coordinate to obtain the third row. Since equality of components is equivalent to eventual orbit meeting, the claimed mismatch probability follows.

As a simpler example, the multiplicative-function theorem applies to the completely multiplicative indicator that \(n\)'s largest prime factor is at most \(Y^{1/u}\). Hence every fixed positive-density component has the ordinary Dickman smooth-number proportions for fixed \(u\). The exact-factor conclusions above are stronger in a different respect: their observers can retain arbitrary identities on an unbounded, variable set of primes.

**Pointwise gap.** The same high-input comparison works for the visit-to-5 bit, which has one defective departure and two positive-density values. A proof that ordinary exact components are determined with vanishing error by their band-deleted cores would have to use an ingredient sensitive to that departure. The statistical loss of component information established here does not itself provide that reconstruction.
