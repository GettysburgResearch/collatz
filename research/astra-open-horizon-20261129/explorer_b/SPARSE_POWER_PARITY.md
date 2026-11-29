# Early ordinary parity from sparse odd powers

Fix \(C\ge0,\epsilon>0\). A piece beginning at raw date \(t\) of an
integer trajectory is a finite string of its shortcut bits that agrees
with the initial itinerary of a signed rational \(p/d\), with \(d>0\)
odd, of logarithmic height
\[
 h(p/d)=\log\max(2,|p|,d)\le H+Ct
\]
in reduced form. The choice may depend on the entire source and its
future and may be changed at each new piece. Logs in this note are
natural. The source and the anchors use the actual \(3x+1\) shortcut.

## One large odd power, effective rate

Let \(g\ge3\) be a fixed odd integer and \(n=A g^k+B\) with integers
\(A\ne0,\ B\). Let \(H\ge2\) bound \(\log(1+|A|+|B|)\) and put
\(W=k/H\). If \(r\) pieces cover the first \(\lfloor\epsilon k\rfloor\)
bits of \(n\), then, along every sequence with \(W\to\infty\),
\[
 \liminf \frac{r\log\log W}{\log W}\ \ge 1.                            \tag{1}
\]
The constants in the proof are effective and depend only on \(g,C,\epsilon\).
The same lower bound holds for one plus the Hamming distance to any
single rational trajectory with starting log height \(\le H\). Such
a reference has log height \(\le H+C_0t\) at date \(t\), for an absolute
\(C_0\). A cover may instead use a small-height anchor for each
agreeing segment and charge one free additional bit at every change.

For every nonzero integer \(u\), the initial \(k\) bits of \(2^k u-1\) are odd and its actual endpoint
is \(3^ku-1\). Thus the following \(\epsilon k\) bits satisfy (1)
provided \(\log(2+|u|)=o(k)\). Also, for any ordinary \(b\),
the actual endpoint of \(b+2^m\) after \(m\) steps is
\(3^{q_m(b)}+T^m b\). If \(k=q_m(b)\to\infty\) and
\(\log(2+|T^m b|)=o(k)\), equation (1) applies there. For fixed
\(b\) on the standard cycle this gives explicit ordinary families.

### A local two-adic bound

If \(\xi\) is a rational 2-adic unit of logarithmic height at most
\(M\ge2\), and \(g^k\ne\xi\), then
\[
 v_2(g^k-\xi)\ll_g M\bigl(1+\log^+(k/M)\bigr).                        \tag{2}
\]
For multiplicatively independent \(g,\xi\), use K. C. Chim,
*Lower bounds for linear forms in two p-adic logarithms*, Journal of
Number Theory 266 (2025), Theorem 2.1, formulas (2.2)–(2.6).
Over the rationals at 2 its \(D,e,f\) and its residue-group order
are 1. Take exponents \(k,1\), a fixed
\(\log A_1\ge\max(\log g,\log2)\), and \(\log A_2=M\).
The exponent parameter \(b'\) is \(k/M+1/\log A_1\), and its
logarithm occurs to the first power. This yields (2), including the
case where the chosen \(M\) exceeds the actual height.
[Chim, primary article](https://doi.org/10.1016/j.jnt.2024.07.012)
and [author PDF](https://tugraz.elsevierpure.com/ws/portalfiles/portal/92346766/1-s2.0-S0022314X24001793-main.pdf).

For dependence, write \(g=b^l\) where the prime-exponent vector of
the odd positive integer \(b\) is primitive. Unique factorization
then gives \(\xi=\pm b^j\) for \(j\in\mathbb Z,\ |j|\ll_g M\).
For \(N=lk-j\ne0\), the elementary lifting-the-exponent formulas
for odd \(b\) give \(v_2(b^N\pm1)\ll_g 1+\log(1+|N|)\).
For \(N=0\) the permitted sign leaves \(2\). These bounds imply (2).

### Application at moving dates

At date \(t\) put \(q=q_t(n)\). The exact affine formula is
\[
 2^tT^t n=3^q n+D_t,\qquad 0\le D_t<3^t ,
\]
with \(D_0=0\). In fact the odd update is \(D_{t+1}=3D_t+2^t\);
the sharper all-ones bound \(D_t\le3^t-2^t\) follows by induction
in both branches. For an allowed anchor at date \(t\), its distance
from \(T^t n\), cleared of denominators, has numerator
\[
 L=d\,2^t(T^t n-p/d)=D_1g^k+D_2,\quad
 D_1=d3^q A,\quad D_2=d(3^q B+D_t)-2^t p.                            \tag{3}
\]
Both coefficients have absolute value at most
\(\exp(O_C(H+t))\), and \(D_1\ne0\).
Choose fixed \(0<\rho<\epsilon\) small enough, depending on \(C,g\).
For \(W\) sufficiently large and \(t\le\rho k\), one has
\(|D_2|<g^k\), hence \(L\ne0\). If \(D_2=0\), or
\(v_2(D_1)\ne v_2(D_2)\), the valuation of \(L\) is \(O_C(H+t)\).
Otherwise \(\xi=-D_2/D_1\) is a 2-adic unit of height at most a
constant times \(H+t\). Applying (2) and restoring \(v_2(D_1)\) gives
\[
 v_2(L)\ll_{C,g}(H+t)\bigl(1+\log^+(k/(H+t))\bigr).                 \tag{4}
\]
The number of initial agreeing bits of two different rationals of
odd denominator equals the 2-adic valuation of their difference.
Indeed equality of the bits is equivalent to divisibility by 2,
and an equal branch lowers the valuation by exactly one. Thus a piece
starting at \(t\le\rho k\) has length at most \(v_2(L)-t\). Even
with one extra free bit per piece, the next \(H+t\) is at most
\(C_1(1+\log W)\) times the current \(H+t\), for a fixed \(C_1\).
Iterate until first crossing \(\lfloor\rho k\rfloor\). The number
of pieces used is at least
\(\log((\rho+o(1))W)/\log(C_1(1+\log W))\), proving (1).

## Bounded sums of mixed odd prime powers

Fix a finite set \(P\) of odd primes and an integer \(a\ge1\).
Let \(|n|\) tend to infinity and put \(K=\log |n|\). Suppose
\[
 n=\sum_{i=1}^a b_i u_i,\qquad
 u_i\in\langle P\rangle_{\mathbb N},\quad
 \max_i\log(2+|b_i|)=o(K),\quad \max_i\log u_i=O(K),                  \tag{5}
\]
where \(b_i\) may have either sign. For every \(H=o(K), H\ge2\),
the number of allowed pieces covering the first
\(\lfloor\epsilon K\rfloor\) ordinary shortcut bits tends to infinity.
This includes every bounded-weight signed expansion in an odd base
with maximum exponent \(O(K)\), allowing arbitrary relative gaps
between its terms. A fixed bounded number of Hamming errors or single
free bits per piece makes no change. This second assertion is qualitative.

We use the following standard consequence of the \(S\)-adic Subspace
Theorem, giving the proof to handle exact subsums and changing
coefficients. Suppose \(z_1,\ldots,z_b\) are nonzero integers,
\(b\) bounded, each a product of a \(P\)-smooth positive integer and
a coefficient of log absolute value \(o(K)\), and
\(\max_i\log |z_i|=O(K)\). Then
\[
 \sum_i z_i\ne0\quad\Longrightarrow\quad
 v_2\left(\sum_i z_i\right)=o(K).                                     \tag{6}
\]
Take a contrary sequence with fixed \(b\), valuation \(\ge\eta K\)
and \(\eta>0\). For \(b=1\) this contradicts the coefficient bound.
In dimension \(b\ge2\), take the coordinate forms at infinity and
all \(p\in P\); at 2 replace the first coordinate by the sum.
These are independent at each place. Their product of absolute values
on the vector is
\[
 \left(\prod_i\prod_{v\in\{\infty,2\}\cup P}|z_i|_v\right)
 2^{-v_2(\sum z_i)+v_2(z_1)}\ \le e^{-\eta K\log 2+o(K)}.
\]
The excess factors away from \(P\) come solely from the small
coefficients. Since \(\max |z_i|\le e^{O(K)}\), the rational
\(S\)-adic Subspace Theorem puts a subsequence in one proper rational
hyperplane. One can divide by the common gcd first, since doing so
divides the product by at least 1 and does not raise the height.
Solve its fixed rational relation for one coordinate and substitute
in the sum. After multiplying by a fixed nonzero integer and deleting
zero coefficients, this gives a nonzero sum of strictly fewer terms
that still satisfies all hypotheses, whose valuation changed by \(O(1)\).
Induction proves (6), including cases with vanishing subsums. The
theorem is used in the integer-vector form of P. P. Varjú, *Times 2, 3 mod 𝑄*, Theorem 5
(\(S\)-adic Subspace Theorem, due to Schlickewei).
[Primary source, Theorem 5](https://publications.hse.ru/pubs/share/direct/809451625.pdf).

At an arbitrary \(t=o(K)\), the cleared distance (3) is now the sum of
the \(a\) terms \(d3^{q_t}b_i u_i\) and the extra term \(dD_t-2^t p\).
All coefficients are \(\exp(o(K))\) in magnitude, including the
entire extra term. Omit zero terms. The sum is nonzero since
\(|d3^{q_t}n|\ge e^K\), whereas the extra term is \(\exp(o(K))\).
Equation (6) bounds its valuation by \(o(K)\), so a piece starting at
a sublinear date ends at a sublinear date. Induction rules out every
bounded number of pieces reaching \(\epsilon K\).

The finite check enumerates signed rational anchors and explicitly
verifies their first disagreement date and the closed numerator formula.
It also checks forced-ascent examples. The two Diophantine estimates
are written proofs invoking the indicated published theorems.
The class (5) does not presently capture a point on every hypothetical
escape trunk.
