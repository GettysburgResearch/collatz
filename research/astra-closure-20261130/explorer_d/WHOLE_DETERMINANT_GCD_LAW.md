# The distribution of the full cycle-numerator gcd at critical weights

**PROPOSED written theorem.** Fix \(B>0\). Choose uniformly one of the \(\binom{s}{k}\) binary words of length \(s\) and weight \(1\le k<s\). Use the shortcut map on positive rationals of odd denominator, with parity read modulo two. Write
\[
 \delta=s\log2-k\log3,\quad D=2^s-3^k,\quad
 \beta_w=\sum_{j:w_j=1}2^j3^{\#\{i>j:w_i=1\}},\quad G_w=(\beta_w,D).
\]
Logs without a subscript are natural. Uniformly on every positive row \(0<\delta\le B\log(s+1)\), the entire probability law on the divisors of \(D\) satisfies
\[
 d_{\rm TV}\bigl(\mathcal L(G_w),\mathcal L((U,D))\bigr)
       \le C_B\exp(-c_B s^{1/3}),                                      \tag{1}
\]
where \(U\) is uniform modulo \(D\). Equivalently, the common reduced denominator \(D/G_w\) of the positive rational cycle has, to this error in total variation, the law assigning mass \(\varphi(q)/D\) to each \(q\mid D\). The same estimate holds for primitive words and for uniform primitive necklaces whenever the sets are nonempty. The constants can be chosen effective.

Every primitive positive integer cycle lies on a row in this range for an absolute \(B\). Formula (1) allows isolated ordinary cycles. Near the integer event \(G_w=D\), its absolute error can exceed the probability of an entire primitive necklace by an exponential factor.

## Two inputs and priority

The classical Böhm–Sontacchi–Lagarias formula realizes every word here as the actual itinerary of \(\beta_w/D\). Each rotation gives the corresponding actual phase, the denominator stays constant and the minimum is positive. Lagarias's Theorems 4.1–4.3 give uniform bounds on numerator concentration, summing over all weights, and mean counts of primitive cycles with small denominators. Helms also compared the number of keys with the possible ordinary minimum heights. [Lagarias, *The set of rational cycles for the 3x+1 problem*, 1990](https://doi.org/10.4064/aa-56-1-33-53) · [Helms, *Number of orbits for given key*, pp. 4–5](https://go.helms-net.de/math/collatz/CombinatoricalCountForNumberOfCyclicOrbits.pdf)

Konan108's Paper 245 v2, Theorem 1, gives the fixed-weight zero-residue asymptotic for each **fixed** divisor. Its trace, the branch commutator and the tilted coefficient estimate are used below. The quantitative word-length estimate replaces its fixed-modulus compactness step. The separate large-divisor estimate uses the real minimum and its actual binary prefix. Neither step requires a conjecture on the maximum primitive gcd. The average assertion (1) is compatible with the project's exceptional near-full-gcd families. [Paper 245 v2, §§4, 6–7](https://rstation.ai/problems/collatz/papers/245/v2) · [Earlier primitive near-full rotation gcd construction](https://github.com/GettysburgResearch/collatz/blob/ab7de8929edadcc362c5092b91b953ec6b95cd47/research/unrestricted-cycle-denominator/NEAR_FULL_GCD.md)

The earlier example also decides the precise **extremal** conjecture in Paper 245 v2, §6 in the negative. Its primitive periods satisfy \(s\to\infty\), \(0<\delta\to0\), \(\log D\sim s\log2\) and \(\log(D/G_w)=O(\sqrt{s}(\log s)^3)\). Since \(k=\alpha s-\delta/\log3\) is an integer, eventually \(k=\lfloor\alpha s\rfloor\), precisely the conjectured row. Thus \(\log G_w\sim s\log2\), whereas \(\log\binom{s}{k}\sim Hs\log2\) with \(H=h_2(\alpha)<1\). The difference is linear in \(s\). The construction in the pinned source supplies the counterexamples; the comparison identifies the exact quantifiers of the later conjecture. The source also exhibits a prime remaining in the reduced denominator for each of its examples.

## A quantitative gap for the tilted trace

Use \(A(x)=x/2\), \(F(x)=(3x+1)/2\) on \(\mathbb Z/d\) for \((d,6)=1,d\ge 2\). Their permutation pullbacks \(U_A,U_F\) are unitary. Work on the zero-mean subspace and put
\[
 K=(1-p)U_A+p\zeta U_F,\qquad |\zeta|=1,\quad a\le p\le1-a,\quad 0<a\le1/2.
\]
For a unit eigenvector \(Kf=\lambda f\), let \(v=\lambda/|\lambda|\) when \(\lambda\ne0\). Expanding squared distances gives
\[
 (1-p)\|U_Af-vf\|^2+p\|\zeta U_Ff-vf\|^2=2(1-|\lambda|).
\]
Thus each generator acts on \(f\) within \(e=\sqrt{2(1-|\lambda|)/a}\) of its designated scalar of modulus one. Each inverse acts within the same error of the inverse scalar. Induction using unitarity bounds the error of a word of length \(r\) by \(re\) from the product of its scalars. These bounds concern eigenvectors only. The trace step below works also for a nonnormal matrix.

The affine word \(F A (A F)^{-1}\) is translation by \(1/4\), since \(F A(x)-A F(x)=1/4\). This length-four word has zero signed count of each generator. Conjugating a translation by \(A^{-1}\) doubles its amount at a cost of two letters. For any desired residue \(h\), take the binary digits of the least residue of \(4h\); reading its digits from the left, double the previous translation and add \(1/4\) on each one digit. This gives \(x\mapsto x+h\) in at most \(6\lceil\log_2d\rceil\) letters. Its counts remain balanced, so its associated scalar equals one for every tilt. Reversing compositions when taking pullbacks preserves the word bound and scalar product.

The mean squared distance of \(f\) from its translates, averaged uniformly over all \(h\), is exactly two, because the average translate is zero. At least one translation therefore moves \(f\) by \(\sqrt2\). It follows that every eigenvalue satisfies
\[
 |\lambda|\le 1-\frac{a}{36\lceil\log_2d\rceil^2}.                    \tag{2}
\]
The zero eigenvalue also satisfies (2).

Write \(P_d=\Pr(d\mid\beta_w)\) for \(d\mid D\). Such a modulus is prime to six. The coefficient of \(z^k\) in the trace of \((U_A+zU_F)^s\) counts fixed points modulo \(d\) of all words of this weight. Each is a translation of amount \(2^{-s}\beta_w\), so the coefficient is \(d\binom{s}{k}P_d\). On constants the trace is \((1+z)^s\). On the circle \(|z|=k/(s-k)\), apply (2) at \(p=k/s\) to the operator divided by \(1+|z|\). The trace of a matrix power is the sum of the same powers of its eigenvalues with algebraic multiplicities. Cauchy's coefficient bound, divided by \(d\binom{s}{k}\), gives
\[
 |P_d-1/d|\le (s+1)\exp\bigl(-a s/(36\lceil\log_2d\rceil^2)\bigr),      \tag{3}
\]
whenever \(k/s\in[a,1-a]\). Here the mass of the mode \(k\) of a binomial distribution with parameters \(s,k/s\) is at least \(1/(s+1)\). In particular (3) is a relative asymptotic uniformly for \(d\le\exp(\eta s^{1/3})\) when \(\eta>0\) is sufficiently small depending on \(a\). The case \(d=1\) is exact.

## A minimum phase counts large divisors

Put \(\alpha=\log2/\log3\), \(H=-\alpha\log_2\alpha-(1-\alpha)\log_2(1-\alpha)>3/4\). The weak numerical inequality also follows from \(1/2<\alpha<2/3\) and \(h_2(2/3)>3/4\). At each divisor of the full determinant,
\[
              P_d\le C_B(s+1)^{C_B}d^{-H}.                              \tag{4}
\]
To prove it, rotate a qualifying word to its least real phase \(m\). On one whole lap the multiplicative excess is
\[
 \delta=\sum_{i:w_i=1}\log(1+1/(3x_i))\le k/(3m).
\]
At any prefix of this rotated lap, of length \(j\) and odd count \(t\), the positive log corrections total at most \(\delta\). Its endpoint is at least \(m\), giving \(t\ge\alpha j-\delta/\log3\). All rotations have the same gcd with \(D\). Indeed the cyclic numerators obey \(2\beta_{\rm next}=3^{w_0}\beta+w_0D\) and \((D,6)=1\).

Use the common **unreduced** denominator \(Q=D/d\). At the minimum \(m=b/Q\), \(b\) is a positive integer, and
\[
 b\le Qk/(3\delta)\le 2^s k/(3d),                                       \tag{5}
\]
since \(D=2^s(1-e^{-\delta})\). Thus no lower linear-form estimate for \(\delta\) is needed. If \(d\le s+1\), (4) follows by enlarging the polynomial. Otherwise take \(j=\lceil\log_2(1+2^s k/(3d))\rceil\le s\). A length-\(j\) parity prefix determines the input modulo \(2^j\). For example its iterated affine formula forces \(3^t m+\beta_{\rm prefix}=0\bmod 2^j\). Therefore it determines \(b\bmod 2^j\) as \(Q\) is fixed and odd. The whole integer \(b\) lies in \([1,2^j)\). Consequently a single qualifying prefix determines the entire rotated word by deterministic forward iteration. At most \(s\) rooted words arise from this one minimum.

With \(R=\alpha/(1-\alpha)>1\), the number of length-\(j\) words with \(t\ge\alpha j-\delta/\log3\) is bounded by
\[
 (1+R)^j R^{-\alpha j+\delta/\log3}=2^{Hj}R^{\delta/\log3}.
\]
The last tilt factor costs a polynomial in \(s+1\). From (5) and \(d<2^s\) we have \(2^j\le C(s+1)2^s/d\). Also \(k/s=\alpha-O_B(\log(s+1)/s)\); for all sufficiently large \(s\), \(1/2<k/s<\alpha\) and hence \(\binom{s}{k}\ge 2^{Hs}/(s+1)\). Dividing the rooted count by this row size proves (4). Finitely many smaller rows go into the constant.

## Inverting over all divisors

For each \(g\mid D\) recover its atomic probability by summing \(\mu(d/g)P_d\) over \(g\mid d\mid D\). Uniform \(U\bmod D\) instead has divisibility probability \(1/d\). Summing the absolute differences over the atoms gives
\[
 2d_{\rm TV}\le \sum_{d\mid D} 2^{\omega(d)}|P_d-1/d|.                 \tag{6}
\]
Choose \(M=\exp(\eta s^{1/3})\). On \(1<d\le M\), the weights total at most \(M^2\), since \(2^{\omega(d)}\le d\). On these rows take fixed \(a>0\) in (3) for every sufficiently large \(s\). Choose \(\eta>0\) small enough that (3), even after the factor \(M^2(s+1)\), contributes at most \(C\exp(-c s^{1/3})\).

For \(d>M\) use (4) and \(1/d\le d^{-H}\). A divisor product gives
\[
 \sum_{d\mid D}2^{\omega(d)}d^{-3/4}
 \le\prod_{p\mid D}\left(1+\frac{2p^{-3/4}}{1-p^{-3/4}}\right)
 \le\exp(C(s+1)^{1/4}).
\]
In fact \(D<2^s\) has at most \(s\) distinct primes, whose \(i\)-th is at least \(i+1\). The large-divisor contribution in (6) is at most \(C_B(s+1)^{C_B}M^{-(H-3/4)}\exp(C(s+1)^{1/4})\). This proves (1).

The proportion of imprimitive words is at most \(s(s+1)2^{-s h_2(k/s)/2}\): sum \(\binom{s/r}{k/r}\le 2^{s h_2(k/s)/r}\) over repetition multiplicities \(r\mid(s,k), r\ge2\), and divide by the row size. Removing these words changes any image law by at most their probability. Every primitive necklace has exactly \(s\) representatives and the gcd is rotation-invariant, proving the asserted unpointed variant.

## Arithmetic consequences and the integer endpoint

For example, the probability of any cancellation at all is \(1-\varphi(D)/D+O_B(e^{-c_Bs^{1/3}})\). The log amount cancelled satisfies
\[
 \mathbf E\log G_w=\sum_{p^j\mid D,\ j\ge1}\frac{\log p}{p^j}+O_B(e^{-c'_B s^{1/3}}),
\]
because \(0\le\log G_w\le s\log2\) and the uniform model has the indicated exact expectation. The sum is \(O(\log(s+2))\): primes up to \(s\) contribute \(O(\log(s+2))\) by the elementary Chebyshev bound \(\sum_{p\le x}\log p=O(x)\) and partial summation. Larger primes contribute at most \(2\log D/s\). Thus a uniform word typically retains the whole determinant up to a factor with logarithm \(O(\log(s+2))\) in mean. These are unconditional rational-cycle statements on the specified rows.

If \(x_i\) form a primitive positive integer cycle, its \(k\) odd states are distinct positive odd integers. Hence \(0<\delta\le\frac13\sum_{i=1}^k(2i-1)^{-1}\le B\log(s+1)\) for an absolute \(B\). The integer condition is the single atom \(G_w=D\), whose uniform probability equals \(1/D\). One primitive integer cycle would contribute \(s/\binom{s}{k}\) to its actual row. Both numbers can be much smaller than the absolute error in (1). The large-divisor counting proof counts a possible ordinary minimum at \(d=D\). It supplies no bound less than one on the number of such minima. Repeating one integral word preserves an integer cycle but yields only repetitions, and forward determinism gives at most one full word from a fixed ordinary minimum at each length. An amplification that forces many distinct primitive integer words or a separate exclusion of every candidate minimum is missing. An escaping nonperiodic ordinary orbit lies outside the finite-cycle population altogether.

The spectral and all-length counting arguments are written proofs. The [finite checker](check_whole_determinant_gcd.py) tests the balanced translation words, exact small-row gcd laws and the unreduced minimum-prefix injection. Its [receipt](../../../reports/astra-closure-20261130/explorer_d/whole_determinant_gcd.json) gives the finite scope. Paper 245 reports a Lean proof of its fixed-modulus theorem. Neither its external build nor the new estimates in (1)–(6) were formally verified here.
