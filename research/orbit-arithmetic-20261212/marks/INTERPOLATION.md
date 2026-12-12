# An unconditional large-gcd theorem for ordinary Collatz orbits

**Proposed written theorem.** This removes the Vojta hypothesis
from [Separation (7)](SEPARATION.md) and from its multiplicative
independence consequence. We use the classical p-adic Subspace
Theorem for a single ratio of two states of comparable logarithmic
height. The rest is polynomial interpolation and arithmetic.
Neither the abc conjecture nor a uniformity assertion for moving
targets is needed.

## The theorem

Let \(H=\log_2 X\), let B and K be fixed, and consider **any**
positive odd Collatz segment with
\[
           X\le x_i\le X^B,\qquad 0\le i\le n\le KH,\qquad
           2^{a_i}x_{i+1}=3x_i+1 .
\]
For every fixed \(\delta>0\),
\[
 \boxed{\quad
     \#\{i<j:\ \gcd(x_i,x_j)
          \ge X^\delta\max(x_i/x_j,x_j/x_i)\}
                           = O_{B,K,\delta}(1).\quad}               \tag{1}
\]
In particular on a segment in \([X,DX]\) for fixed D,
**only boundedly many pairs in total** have gcd at least
\(X^\delta\), for any fixed positive \(\delta\). The same holds
for the pairs with both endpoints in any one band of ratio
at most \(X^{\delta/2}\), even with arbitrary intermediate excursions
subject to the hypotheses. The constants here are ineffective.

For any fixed r, after deletion of boundedly many dates in the
fixed-D segment, every set of at most r surviving states is
multiplicatively independent modulo 2 and 3. In particular for
fixed k, after a bounded deletion the unordered k-fold products
with repetitions allowed are all distinct. We give a quantitative
height form below.

## 1. A polynomial through the offset pairs

We only replace the independent case of Separation. In particular,
the inputs are precisely the unconditional arguments in §§1, 3,
the clustering and affine formulas of §4, and the dependent case
of §4. We recall the setup to distinguish the hypotheses.

If (1) fails, pass to a sequence of segments violating it by an
unbounded factor, and to an unbounded list with both endpoint
date ranges and both endpoint log height ranges of diameter
\(o(H)\). The two clusters are separated by \(\gg H\) dates,
since for a closer pair the gcd divides \(C_{ij}\) and has log
at most \(|\log x_i-\log x_j|+o(H)\). With anchors x,y at the
first dates in the two clusters, respectively, write
\[
                 x_i=u_i(x+b_i),\qquad x_j=v_j(y+c_j).
\]
The \(u_i,v_j\) are units outside six of height \(o(H)\).
The offsets \(b_i,c_j\) are rational of height \(o(H)\), with
denominators supported on 2 and 3, and are distinct within each
cluster. This follows by the affine iteration formula, since the
total exponent across each cluster is \(o(H)\).

Use k for the field of rational sequences of height \(o(H)\)
as in Separation. Suppose x,y are algebraically independent
over k. Take m **fixed** distinct pairs in the list and index
them by \(l=1,\ldots,m\), stabilizing which dates coincide.
Write
\[
      g_l=\gcd(x_{i_l},x_{j_l}),\qquad
      P_l=(-b_{i_l},-c_{j_l})\in k^2 .
\]
No \(g_l\) is divisible by 2 or 3, since the states are odd and
each date after zero is prime to three. The points \(P_l\)
are distinct, even when the pairs reuse an endpoint. Therefore
\[
          \sum_{l<r}\log\gcd(g_l,g_r)=o(H).                        \tag{2}
\]
Indeed, use a coordinate on which the points differ. The shared
gcd divides the numerator of the corresponding nonzero difference
of small offsets. This argument works also for high prime powers.

Let d be the smallest integer with \((d+1)(d+2)/2>m\).
Over k there exists a nonzero polynomial \(G(S,T)\) of total
degree at most d vanishing at every \(P_l\). This is just a
homogeneous system of m linear equations. In particular the
coefficients of G have height \(o(H)\). Clear them to integral
coefficients with a common multiplier of height \(o(H)\), writing
the resulting polynomial as \(\widetilde G\). The integer
\[
                         N=\widetilde G(x,y)
\]
is nonzero by independence and has
\(\log |N|\le dBH+o(H)\). At the same time the congruence
\((x,y)\equiv P_l\bmod g_l\), in rationals with denominators
prime to \(g_l\), implies \(g_l\mid N\) for **every** l.
By (2),
\[
  m\delta H\le\sum_l\log g_l
             \le\log\operatorname{lcm}_l g_l+o(H)
             \le dBH+o(H).
\]
The middle step follows prime by prime by picking the largest
valuation and charging every other valuation to the pair with
that one. Fixing m large enough that \(m\delta>dB\) gives the
contradiction.

If x,y are dependent, their leading logarithmic heights must
differ by the separation lemma of [Separation §1](SEPARATION.md).
With limiting exponents \(\alpha,\beta\), respectively, the
polynomial-curve bound in §3 of that note shows that at all
but finitely many points \(P_l\) the gcd has log at most
\((|\alpha-\beta|+o(1))H\). This contradicts the threshold in
(1) once we take more points than the number of singularities.
This completes the proof.

The gain over the dimension count in the plane comes from using
the **product** of m almost coprime divisors of one integer of
degree \(O(\sqrt m)\). On a curve, the dimension grows only
linearly with the degree, so there the unequal-height estimate
is needed. The two-dimensional estimate (2) in Separation using
Vojta is stronger as a sum bound. Its constant is independent
of m even if we sum the internal radical losses as well.

## 2. A lower bound for every multiplicative combination

Take fixed D,r, and \(0<\epsilon<1\). In a segment in \([X,DX]\)
delete date zero and the endpoints of all pairs with gcd at least
\(X^{\epsilon/r}\). This deletes only boundedly many dates by (1).
Choose any \(s\le r\) surviving states \(n_i\), and signed integer
exponents \(e_i\), with **no upper bound**. Put
\(L=\max_i|e_i|\). For any rational u supported on 2 and 3,
\[
       \boxed{\qquad h\left(u\prod_{i=1}^s n_i^{e_i}\right)
                         \ge (1-\epsilon)L\log_2 X .\qquad}         \tag{3}
\]
Here h is the binary logarithm of the maximum of the absolute
numerator and denominator in lowest terms. If L is positive,
invert the expression if necessary so one exponent equals L,
say \(e_1=L\). The reduced numerator retains at least
\[
                     \frac{n_1^L}{\prod_{i>1}\gcd(n_1,n_i)^L}
\]
from this factor. Indeed \(n_1\) is prime to six. At each other
prime p with \(v_p(n_1)=a\) the cancellation of these \(La\)
copies cannot exceed \(L\sum_{i>1}\min(a,v_p(n_i))\).
The gcd bounds give (3). This also proves the assertion about
k-fold products on taking \(r=2k\).

No private prime of exponent one is required in this argument.
That stronger assertion in [Separation §6](SEPARATION.md) still
uses the external preprint. All the results concern windows of
length logarithmic in the height. In particular they leave open
the possibility of a much longer nonrepeating component.
