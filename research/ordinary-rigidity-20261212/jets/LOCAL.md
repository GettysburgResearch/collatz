# Local laws of the actual rational cycle, including the derivatives

**Proposed consequence of the [fixed order estimate](../noether/JET_EXTENSION.md).** This application does not assume coprime clocks. It counts cycles satisfying all the requested congruences at every rotation, even for sets of primes chosen after seeing the two clocks. It also quantifies their nonintegral neighbors.

Take N shortcut steps with h ones in a fixed interior density interval and \(D=2^N-3^h>0\). Use a uniformly chosen primitive word of this weight. Its exact rational formal closure is
\[
        F_w=\frac{C_w(U,V)}{U^N-V^h},\qquad U=2+X,\ V=3+Y .
\]
The fixed point at \(X=Y=0\) is positive. Its numerator has the required parity at each date by the rotation identity
\[
         U F_{\rm next}=V^{w_0}F_w+w_0 .
\]
In particular the scalar reduced denominator is common to all rotations.

Fix \(r\ge0,\ A>0\), and let \(J=(r+1)(r+2)/2\). For a set S of primes at least five put
\[
                         d=\prod_{l\in S} l^{v_l(D)} .
\]
There exists \(c>0\), depending only on the fixed parameters and interval, such that if \(d\le\exp(cN)\), the probability that **every Taylor coefficient of F through total degree r is integral at every prime in S at every rotation** is
\[
                              d^{-J}(1+O(N^{-A})).                  \tag{1}
\]
One may further prescribe any one compatible residue vector of these coefficients modulo an integer m supported on S, replacing d in the right hand side by dm and assuming \(dm\le\exp(cN)\). The vector is prescribed at one root. Its values at all other roots follow by rotation. In the first assertion the event is rotation invariant, so the same fraction holds among unpointed primitive cycles.

## Proof

All primes of D exceed three. Work first at one of them, l. In the free rank-J module of polynomials truncated above total degree r, multiplication by \(U^N-V^h\) has an integer triangular matrix B with every diagonal entry D. Its image on the l-adic integer lattice has index \(l^{Jv_l(D)}\) by triangular elimination. The inverse is the finite geometric series in the strictly triangular part, divided by D, so multiplication by \(D^{r+1}\) clears all its entries. Thus the local condition on the numerator is membership in the image lattice, an event decided modulo \(l^{(r+1)v_l(D)}\). To specify a residue vector for F modulo the local part of m, use a coset of B applied to the smaller lattice \(m\mathbb Z_l^J\), increasing the index by \(l^{Jv_l(m)}\) and the required precision by \(v_l(m)\). For primes in S not dividing D this calculation still applies with local index 1 before the extra condition.

By CRT the proportion of available vectors modulo \(d^{r+1}m\) is \((dm)^{-J}\). Use joint relative equidistribution of the numerator coefficients at this modulus with the constant c reduced by the factor \(r+1\). Summing the relative estimate over the coset gives (1), including the extra condition. Both U and V remain units in each local truncated ring. Hence the rotation identity transfers integrality both ways. This also shows why imposing every rotation does not give a product of N independent probabilities.

## A family passing increasingly deep tests

One can force a growing primary part of the determinant into the test. For any fixed integer \(u\ge1\) take a sufficiently large multiple N of \(4\cdot 5^u\) and h a multiple of \(4\cdot5^{u-1}\) not divisible by \(5^u\), with \(0<N\log2-h\log3<1/u\). Such pairs exist arbitrarily far out by the irrationality of \(\log_2 3\) and density of irrational rotations, taking h in the class \(4\cdot 5^{u-1}\bmod 4\cdot5^u\). Then
\[
                v_5(2^N-1)\ge u+1,\qquad v_5(3^h-1)=u
\]
by lifting from \(2^4,3^4\), so \(v_5(D)=u\). For fixed u one may take order \(r=u\) and apply (1) with S consisting of 5. At sufficiently large length it gives positive rational cycles whose formal coefficients are 5-integral through order u. To ensure nonintegrality elsewhere one can also use rows with \(v_7(D)=1\) and impose \(C_w(2,3)\not\equiv0\bmod7\). For example choose \(N\equiv3\bmod21,\ h\equiv0\bmod42\) in addition. These choices are compatible by CRT with the previous progressions, and then \(2^N\equiv8,\ 3^h\equiv1\bmod49\). Include the additional modulus 7 in the joint estimate, giving a factor \(6/7\) in the count. The minimum of each such cycle exceeds \(1/(3(e^{1/u}-1))\) by the real product formula over the odd departures.

This family illustrates the function of the growing-modulus bound. Taking a fixed set of primes and arbitrarily many derivative tests by diagonalization can still miss the actual denominator. The problem requires controlling **the full divisor on the same word**, including any prime factors outside the range of (1).
