# How much of the full determinant can cancel?

**Proposed theorem.** The first estimate below is elementary and treats every divisor up to and including the full determinant. Its exponent is best possible for unrestricted words. The second result uses the [individual modulus estimate](EXPONENTIAL.md) to compute the law of the **exact** greatest common divisor, with an error bound strong enough for exponentially growing weights. The unrestricted exponent leaves an important distinction between repetitions and primitive periods.

Use the shortcut map \(x\mapsto (3^b x+b)/2\) on parity b. Take length N, weight h and
\[
 \tfrac12\le\theta=h/N<\rho=\log_3 2,\quad
 D=2^N-3^h,\qquad G(w)=\gcd(C(w),D).
\]
Here \(C(w)=\sum_{i:w_i=1} 2^i3^{\sum_{j>i}w_j}\). The exact reduced denominator of the periodic point is \(D/G\). Set
\[
 \alpha=\frac{-\theta\log\theta-(1-\theta)\log(1-\theta)}{\log 2},
 \qquad \alpha_*=\frac{-\rho\log\rho-(1-\rho)\log(1-\rho)}{\log 2}.
\]
Thus \(\alpha\ge\alpha_*\approx0.950\). This range contains every hypothetical nontrivial positive integer cycle, since multiplication of the odd-step equations gives \(3^h<2^N<4^h\) when every odd state exceeds one.

## A finite bound for every divisor, without any mixing hypothesis

For each \(d\mid D\), put \(t=\lfloor\log_2 d\rfloor,\ L=N-t\). Among all words in the row,
\[
 \#\{w:d\mid G(w)\}
 \le N(t+1)\sum_{j\ge\theta L}\binom Lj
 \le N(t+1)2^{\alpha L}.                                           \tag{1}
\]
In particular, under the uniform law,
\[
                \Pr(d\mid G)\le 2(N+1)^3d^{-\alpha}.              \tag{2}
\]
This also applies with an additional factor of two to the uniform primitive law for all sufficiently large N. Proper powers have total count at most \(N2^{\alpha N/2}\), whereas the row has size at least \(2^{\alpha N}/(N+1)\) by the mode bound for a binomial of parameter \(\theta\).

To prove (1), give a string v discrepancy \(N|v|_1-h|v|\). Cut \(w=uv\) where v is a suffix of maximum discrepancy, and use the rotation \(vu\). Every suffix of that rotation has nonpositive discrepancy. Indeed a tail of u can be extended by v in the original word, so its own discrepancy is nonpositive. A tail of v followed by u has discrepancy at most that of v plus that of u, which is zero. Divisibility by d is preserved because
\[
             2^{|u|}C(vu)=3^{|u|_1}C(uv)+D C(u)
\]
and d is odd.

Write \(vu=pz\) with \(|z|=t\). Every suffix s of z satisfies \(3^{|s|_1}\le2^{|s|}\). Thus \(C(z)\le t2^t\) by bounding each summand or by induction. In addition \(|p|_1\ge\theta L\). Record only

* the original rotation index modulo N,
* the prefix p,
* the integer \(\lfloor C(z)/d\rfloor\in[0,t]\).

This recovers w. Indeed \(|z|_1=h-|p|_1\) is known and \(3^{|z|_1}C(p)+2^L C(z)\equiv0\bmod d\) recovers the remainder of \(C(z)\). At fixed length and weight the integer carry is injective. Read its parity to recover the first bit b, subtract \(b3^{|z|_1-b}\), divide by two and repeat with the updated weight. The number of possible p is at most \(2^{\alpha L}\) since under independent bits of parameter \(\theta\ge1/2\) each such prefix has probability at least \(2^{-\alpha L}\).

[Divisor.lean](Divisor.lean) proves the existence of the cut and record (`Cancel.encode`) and uniqueness of the omitted suffix (`Cancel.decode`) in stock Lean 4.36.0. The cardinality and asymptotic arguments are written mathematics.

### Why the exponent is sharp

Let \(k\ge2\) divide both clocks and \(l=N/k\). For
\[
                    d_k=D/(2^l-3^{h/k})
\]
all \(\binom{l}{h/k}\) repetitions of arbitrary base words k times are counted, by the geometric sum for their carry. Since \(2^{N-l}\le d_k\le k2^{N-l}\), their proportion is at least \(d_k^{-\alpha}/(l+1)\). This matches (2) up to a polynomial. Even after deleting the one trivial positive integer cycle, this issue persists on rows with \(\theta>1/2\). The witnesses themselves have smaller periods. This proof of sharpness does **not** apply to primitive words.

## Law of the exact cancellation

Let U be a uniform residue modulo D and \(G_0=\gcd(U,D)\). In either the unrestricted or primitive model, for any fixed \(A>0\) there is \(c>0\) such that simultaneously for all \(g\mid D,\ g\le e^{cN}\),
\[
 \Pr(G=g)=(1+O(N^{-A}))\Pr(G_0=g)
          =(1+O(N^{-A}))\frac1g\prod_{p\mid D/g}(1-1/p).             \tag{3}
\]
The event here rules out *every* additional prime factor of the gcd, including primes larger than the modulus range of the Fourier theorem.

In fact for every fixed \(\epsilon>0\) and \(0\le s\le\alpha-\epsilon\),
\[
 \sum_{g\mid D}g^s\left|\Pr(G=g)-\Pr(G_0=g)\right|
      \ll_{A,\epsilon} N^{-A}\,\mathbb E G_0^s .                    \tag{4}
\]
For example the probability of a rational cycle with no cancellation is asymptotic in relative error to \(\varphi(D)/D\), uniformly in the clocks.

**Proof.** Use the exponential range estimate with accuracy \(N^{-A-4}\) for moduli at most \(e^{aN}\), decreasing a if needed. The elementary divisor bound \(\tau(D)=e^{o(N)}\) is uniform for \(D\le2^N\). Indeed for any fixed \(\delta>0\), \(j+1\le p^{\delta j}\) for all sufficiently large primes p, and for the finitely many smaller primes pay the finite maximum ratio for each one. Then let \(\delta\) tend to zero.

By Möbius inversion the exact probability is
\[
                    \sum_{b\mid D/g}\mu(b)\Pr(gb\mid G).
\]
For \(gb\le e^{aN}\) the sum of the absolute errors against the uniform residue model is \(O(N^{-A-4}(1+\log D)/g)\) by the harmonic sum. For larger terms, (2) bounds the entire error by \(\exp(-a\alpha_* N+o(N))\). The comparison probability is at least \(1/((N+1)g)\), since the j-th distinct prime is at least \(j+1\) and D has at most N prime factors. Choose \(c<a\alpha_*/2\). This proves (3). Above \(e^{cN}\), (2) bounds the sum in (4) by \(e^{-\epsilon cN+o(N)}\). Below it, sum (3) directly. This proves (4).

## A precise threshold for the cycle application

For the unrestricted law, (2) and the divisor bound imply for fixed \(s\ge0\)
\[
 \log\mathbb E G^s \le (s-\alpha)_+N\log2+o(N).
\]
Along rows with \(\gcd(N,h)\to\infty\) this is an equality to within \(o(N)\), using \(k=\gcd(N,h)\) above and \(G\ge1\). The same upper bound holds for the primitive law.

For a primitive integer cycle the N rotations alone would give
\[
                 \mathbb E_{\rm prim}G^s\ge N D^s/\binom Nh .
\]
Consequently the threshold is consequential even at polynomial precision. For example \(D\ge 2^N N^{-B}\) for an absolute B and all sufficiently large N by the standard two-logarithm lower bound for \(N\log2-h\log3\). At \(s=\alpha\), the integer cycle would force a contribution at least \(N^{1-B\alpha}\). At any fixed positive distance above \(\alpha\), it would force the full exponential rate of the upper bound. For the qualitative exponential statement it even suffices to use the [earlier elementary estimate](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/ELEMENTARY_CYCLE_CLOCK.md).

A strict uniform saving in that upper rate at \(s>\alpha\) on primitive words would therefore exclude all sufficiently long integer periods. One would still need an effective start and the smaller periods. **No such saving has been proved here.** At fixed distance below the threshold the agreement in (4) has too much remaining error to see even a whole primitive integer cycle. There is no deduction about divergent trajectories.

