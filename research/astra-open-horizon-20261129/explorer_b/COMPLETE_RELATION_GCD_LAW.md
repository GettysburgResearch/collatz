# The whole gcd with an exponential relation modulus

Let \(B(w)\) be the shortcut numerator of a uniformly chosen word of
length \(n\) and exact grade \(k\). Fix \(0<\delta<1/2\) and a
constant \(C>0\). Uniformly for \(\delta\le k/n\le1-\delta\) and
**every** integer \(1\le D\le e^{Cn}\) coprime to 6, let \(U\) be
uniform modulo \(D\). There is a constant \(b=b(C,\delta)>0\) with
\[
 \left\|\mathcal L(\gcd(B(w),D))-\mathcal L(\gcd(U,D))\right\|_{\rm TV}
 \le O_{C,\delta}(\exp(-n^b)).                                         \tag{1}
\]
In particular for \(D=2^n-3^k>0\), the **complete reduced denominator**
of the rational cycle has, up to this absolute error in total
variation, the law of \(D/\gcd(U,D)\). For each divisor \(q\mid D\)
the comparison law assigns this denominator the probability
\(\varphi(q)/D\). All tests on arbitrary sets of divisors are allowed
simultaneously. The result also holds on primitive words, uniform
Syracuse compositions of \(n\) into \(k\) parts, and primitive
compositions. Integer-cycle exclusion would require controlling the
particular mass at \(q=1\) on the much smaller scale \(1/D\).

We use the all-residue, all-conductor relative estimate in
[GROWING_DIVISOR_MIXING.md](GROWING_DIVISOR_MIXING.md), commit
9d06bbdc9f102157b07b0e4a26d011bccca48173, together with the
following separate rough bound valid at exponential conductors.

## A single short word at a large conductor

For some \(0<a=a(C,\delta)<1\), uniformly for \(1\le q\le e^{Cn}\)
coprime to 6 and every \(r\bmod q\),
\[
 \mathbb P(B(w)\equiv r\bmod q)\ll_{C,\delta}q^{-a}.                   \tag{2}
\]
For large enough \(q,n\) take
\(m=\min(\lfloor(\log q)/\log3\rfloor-1,\lfloor\delta n/4\rfloor)\);
the bounded cases cost a constant. Condition on the word after its
first \(m\) bits. This fixes the local grade \(j\) and leaves the
prefix uniform over \(\binom mj\) words. Its numerator is in
\([0,3^m)\), by the explicit formula, and the full numerator is that
integer times the unit \(3^{k-j}\) plus the fixed remainder. The
local numerator is injective on each grade. For \(j>0\) its
2-adic valuation gives the location of the first one; subtract that
exact term and continue with the remaining one-positions and known
grade. For \(j=0\) there is just one word. Equivalently this is the
fixed-clock numerator injectivity from the parity cylinder formula.
Consequently there is at most one prefix for any target residue.

With random prefix grade \(J\), the probability is therefore at most
\(\mathbb E\binom mJ^{-1}\). Each summand
\(\mathbb P(J=j)/\binom mj\) is the unconditional probability of any
one specified prefix pattern of grade \(j\). At every sequential draw
up to \(m\), at least \(3\delta n/4\) copies of each bit remain, before
the draw. Thus each pattern has probability at most
\((1-\delta/2)^m\), and the sum is bounded by
\((m+1)(1-\delta/2)^m\). Since \(m\gg_{C,\delta}\log q\) for
sufficiently large \(q,n\), this proves (2). The same argument works
if the target residue is shifted by a fixed amount and multiplied by
a unit, a point used for compositions.

## All divisibility tests at once

For \(|f|\le1\) on the positive divisors of \(D\), write the exact
Möbius expansion \(f(j)=\sum_{q\mid j}c(q)\) on that lattice.
Then \(c(q)=\sum_{e\mid q}\mu(e)f(q/e)\), so
\(|c(q)|\le2^{\omega(q)}\), including nonsquarefree \(q\).
It suffices to bound
\[
 \sum_{q\mid D} 2^{\omega(q)}
 \left|\mathbb P(q\mid B)-1/q\right|.                                 \tag{3}
\]
Choose \(0<\beta<a/2\) and put \(R=\exp(n^{1-\beta})\).
For \(q\le R\) the input size condition
\(n\ge C_\delta\log(2q)\log\log(4q)\) holds for large \(n\).
The relative probability error is
\(O_\delta(e^{-c_\delta n^\beta})\), uniformly over this range.
The sum of the weights \(2^{\omega(q)}/q\) over divisors of \(D\)
is at most \(\prod_{p\mid D}(1+2/(p-1))=n^{O_C(1)}\):
for \(p\le n\) the sum \(1/(p-1)\) is \(O(\log(2n))\) even over
all integers, and \(D\le e^{Cn}\) permits at most \(Cn/\log n\)
prime factors exceeding \(n\). This proves the required small-divisor
bound with room in the stretched exponential.

For \(q>R\) use (2) and \(1/q\le q^{-a}\). The contribution is at most
\[
 O(R^{-a/2})\prod_{p\mid D}\left(1+\frac{2}{p^{a/2}-1}\right)
 \le \exp\bigl(-\tfrac a2 n^{1-\beta}+O_{C,a}(n^{1-a/2})\bigr).        \tag{4}
\]
Indeed the sum of \(p^{-a/2}\) for \(p\mid D,\ p\le n\) is
\(O_a(n^{1-a/2})\) by comparison with all integers. Larger factors
contribute at most \(Cn^{1-a/2}/\log n\). The finitely many small
primes cost a constant depending only on \(a\). Since \(\beta<a/2\),
(4) is negligible. Equations (3)–(4) give (1), decreasing the
positive exponent \(b\) to absorb fixed constants.

The fixed-grade probability of nonprimitivity is \(O_\delta(e^{-c_\delta n})\)
as in the mixing packet, so primitive conditioning changes total
variation by less than (1). Composition words have a forced first
one and \(B(1v)=3^{k-1}+2B(v)\). At every \(q\mid D\) the test
is one residue condition on the uniform remaining word; both the
small-conductor and rough large-conductor estimates are uniform in
the residue. This proves (1) for compositions and, after the same
conditioning, for primitive compositions.

The mean of \(\log\gcd(B,D)\) consequently differs from
\(\sum_{p^e\mid D,\ e\ge1}(\log p)/p^e\) by \(O_{C,\delta}(n e^{-n^b})\).
The modulus \(D\) in (1) is the full specified integer, even when it
has large prime factors; the observable is its gcd with the numerator.
The theorem supplies no uniform law on all residues modulo
exponential-size \(D\). In particular the critical-line event of an
integer cycle is much rarer under the comparison law than the
absolute error proved here.

The local checker verifies numerator injectivity, reconstructs the
complete gcd law by Möbius inversion, and tests the uniform-residue
comparison law in exact arithmetic on positive relation rows. The
asymptotic estimate is a written proof.
