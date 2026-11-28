# Closing an actual near-dyadic arc at a shorter period

Consider a simple ordinary odd orbit arc \(x_0=n,\ldots,x_h=m\).
Write \(e_i=v_2(3x_i+1)\), \(p_j=\sum_{i<j}e_i\), \(E=p_h\).
Suppose
\[
 m=2^k n+r,\qquad r>0,\qquad 3r+1<2^k,\qquad
 D=2^{E+k}-3^h>0.                                             \tag{1}
\]
A nested pair of jumps in a positive primitive cycle has these
properties in the orientation \(n\to m\). Indeed the geometric
subcycle following the original arc from just after \(n\) to \(m\)
closes by assigning the former \(n\)-successor to \(m\), with a
strictly positive jump. Its total halving winding is \(E+k\).
The assumptions also occur on genuine arcs in the known basin.

Closing the arc by distributing \(k\) extra halvings among its
\(h\) exponents gives a legal positive rational periodic word.
Its fixed point lies strictly between \(n\) and \(m\) for **every**
distribution. The two endpoint insertions already decide precisely
when they could give an integer.

Indeed put
\[
 A=\sum_{i=0}^{h-1}3^{h-1-i}2^{p_i},\qquad
 2^Em=3^h n+A,\qquad A=Dn+2^Er.
\]
If \(b_i\) extra halvings precede position \(i\), the new numerator is
\(A'=\sum_i3^{h-1-i}2^{p_i+b_i}\). Its fixed point is \(A'/D\).
The minimum, with all extras at the last exponent, is
\(n+2^Er/D\). The maximum, with all extras at the first, is
\[
 m-\frac{3^{h-1}(2^k-3r-1)}{D}.
\]
Since \(D\) is odd and prime to three, these are ordinary integers
exactly when \(D\mid r\) or \(D\mid 2^k-3r-1\), respectively.
Parity and exact divisions of any such rational fixed point follow
by reducing the affine closure modulo \(2^{E+k}\), or by rotating
the odd numerator formulas at the successive positions. All
numerators are positive odd and \(D\) is positive odd.

The geometric swap in the other circuit has new exponent
\(v_2(3m+1)-k=v_2(3r+1)-k<0\). Its positive winding alone does
not supply a legal valuation word.

## A uniform denominator bound for every single-site insertion

Put \(\mu=\min_{0\le i\le h}x_i\).
For absolute \(c,B>0\), assigning all \(k\) extra halvings to
*any one* exponent produces a fixed point of reduced denominator
at least
\[
 c\,\frac{\mu}{n}\,(h+1)^{-B}
 \exp\left[h\left(
 \frac{\log2\log3}{\log2+\log3}-\log(3/2)\right)\right].       \tag{2}
\]
The coefficient of \(h\) is \(0.0195361\ldots>0\).
For the two endpoint insertions the stronger bound
\(c2^h(h+1)^{-B}\) holds, without the height ratio.
In particular, every sufficiently long arc starting at its own
minimum resists all placements of the extra clock at a single site.

Let \(L_i=2^{p_i}x_i3^{-i}-n\). The uniform reciprocal packing
bound on simple segments gives an absolute \(K\) with
\(1\le(n+L_i)/n\le K\), also on all subarcs in their own
normalization. Thus
\[
 2^k<m/n\le K(3/2)^h,\qquad 3^h<2^{E+k}<K3^h.
\]
The two-logarithm lower bound gives
\(D\ge c3^h(h+1)^{-B_0}\), since \(E+k=O(h+1)\).
This immediately proves the two endpoint bounds from their numerators.
[Uniform simple-segment correction](https://rstation.ai/problems/collatz/papers/28)
· [Rhin bound, quoted with its constants in §3](https://rstation.ai/problems/collatz/papers/205)

Put all extras at exponent \(e_{l-1}\), with \(1\le l\le h\).
Write
\[
 A=3^{h-l}A_{\rm pre}+2^{p_l}A_{\rm tail},
\]
where the two terms are the usual numerator contributions before
and after the cut, with \(A_{\rm tail}=0\) if \(l=h\). Two
representatives of \(A'\bmod D\), up to units and signs, are
\[
 R_1=(2^k-1)A_{\rm pre}-3^l r,\qquad
 R_2=2^{E-p_l}r+(2^k-1)A_{\rm tail}.
\]
For the first, use \(A'=2^kA-(2^k-1)3^{h-l}A_{\rm pre}\) and
\(2^{E+k}\equiv3^h\bmod D\). For the second, use
\(A'=A+(2^k-1)2^{p_l}A_{\rm tail}\).
Both remainders are strictly positive: \(A_{\rm pre}\ge3^{l-1}\)
and \(3r<2^k-1\).

The normalized prefix sum bounds
\(A_{\rm pre}\le3^l hKn/\mu\) and
\(A_{\rm tail}\le3^{h-l}hKx_l/\mu\), since each term
\(2^{p_i}/3^i\le Kn/\mu\) on a simple arc. The same correction
gives \(2^{E-p_l}\le3^{h-l}Kx_l/\mu\) and
\(x_l\le K3^l n/2^{p_l}\). Hence
\[
 \gcd(A',D)\le\min(R_1,R_2)
 \ll (h+1)2^k(n/\mu)\min(3^l,3^h2^{-p_l}).
\]
Finally \(p_l\ge l\), and
\(\max(3^{h-l},2^l)\ge
\exp(h\log2\log3/(\log2+\log3))\) for all \(l\). Division by the
positive denominator lower bound proves (2).

## Ordinary checks and the unresolved surgery

The neighboring script starts from 47 and 27 on actual, simple
positive trajectories. It checks the cut congruences for every
single-site insertion and enumerates every weak distribution of
the \(k\) extra halvings.

| \(n\) | \(m\) | \(h\) | \(E\) | \(k\) | smallest denominator at a single site | smallest for all distributions |
|---:|---:|---:|---:|---:|---:|---:|
| 47 | 377 | 17 | 24 | 3 | 1,015,513 | 14,303 |
| 27 | 433 | 34 | 50 | 4 | 1,337,216,809,815,415 | 18,698,410,261 |

These arcs do not lie on a nonstandard cycle. The denominator
bound explains why a direct winding split need not repair to a
smaller ordinary cycle, and uses only local arc arithmetic.
Whether global information from the complementary arc forces an
integral repair with distributed clock changes remains open.
