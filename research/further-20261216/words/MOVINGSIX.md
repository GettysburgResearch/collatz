# Six offsets in a polynomial family

**Proposed written bound.** Assume the rational-point Vojta inequality
of [Triples](../offsets/TRIPLES.md). Take the six-label setting of
[SixRank](SIXRANK.md), including its condition (1) on primes
occurring exactly once, pair genericity, and the full diagonal in
the rational locus. Suppose all six dates are comparable to N.
Suppose the relative dimension of the coordinates over a finite
list of additional rational parameters of log height \(o(N)\)
is one, as in [MovingFive](../offsets/MOVINGFIVE.md).

Then on the polynomial line of that argument the limiting ratio
\[
                   \kappa=\lim v_2(t)/h(t)
\]
is **strictly greater than \(0.94\)**. Here we translate the point
approached at two to zero, with the unique common pole at infinity.
The conclusion holds for every subsequential limit. In particular in
the notation of [Path](PATH.md), for every \(i<j\),
\[
          m_{ij}\le 0.06(L_j-K_i),\qquad
          H_j\le 0.37(L_j-L_i)+0.06(L_j-K_i).                 \tag{1}
\]
Thus the parameter case requires small real gaps on the logarithmic
scale, including when the terminal state is large. This is a necessary
condition. It leaves the range near \(\kappa=1\) open.

## 1. Degrees and orders

Take a subsequence generic on the joint locus of the parameters and
coordinates. As in MovingFive §§1–2, let k denote the relative algebraic
closure of the parameter field in this function field. On the generic
line we have
\[
   Y_i=P_i(t),\qquad M_i=1-P_i(t),\qquad P_i\in k[t],
   \qquad d_i=\deg P_i,\quad m_i=\operatorname{ord}_0 P_i,
   \quad e_i=d_i-m_i,\quad b=d_5.
\]
The single subscript on \(m_i\) indicates polynomial order, independent
of the two-subscript real gap notation. Put \(d_{-1}=m_{-1}=0\).
All \(m_i\) are positive. Degrees and orders are nondecreasing. The
translation, degree estimates and multiplicity argument of MovingFive
§§1–2 work verbatim with six labels, using the final label 5 in place
of 4. Those steps use only the terminal height and pole, individual
heights, pairs of labels, and the count at factors of multiplicity
one in the whole product. Thus with \(\gamma=\log_2 3\),
\[
\begin{gathered}
 h(t)=\gamma N/b+o(N),\quad L_i=d_i/b,\quad K_i=\kappa m_i/b,
 \quad 0.63\le\kappa\le1,\qquad
 m_{ij}\le (1-\kappa)(d_j-m_i)/b,\\
  0.63d_i\le\kappa m_i,\qquad
  \kappa e_i+(1-\kappa)m_{i-1}\le0.37(d_i-d_{i-1}),
  \qquad e_i\le 0.4(d_i-d_{i-1}).                             \tag{2}
\end{gathered}
\]
For the last estimate see [FiveCurves §1](../offsets/FIVECURVES.md).
Every geometric root of \(\prod_{i=0}^5 M_i\) has multiplicity at least
two. The derivation below uses only this weaker multiplicity statement
even if the original condition is small support modulo a prime.

## 2. A differential root budget

At a geometric root z let \(a_i(z)=\operatorname{ord}_z M_i\).
Write
\[
 E_{ij}=\sum_z(a_i(z)+a_j(z)-1)_+,\qquad
 R=M_1 M_2 M_3 M_4/M_5.
\]
Let W count distinct geometric points of the affine line where
\(M_0\) or R has nonzero order. We claim
\[
                E_{ij}\le e_i+e_j,\qquad W\ge m_0+m_1.        \tag{3}
\]

For any two functions \(f,g\in k(t)\) algebraically independent
over the rationals, with f nonconstant in t, choose a derivation D
of k over the rationals extended by \(Dt=0\), such that
\[
    J=(\partial_t\log f)(D\log g)-(\partial_t\log g)(D\log f)
\]
is nonzero. Here \(D\log g\) means \(Dg/g\). Indeed the two
differentials are independent in characteristic zero and the
\(\partial_t\) component of the first is nonzero. Adjoining t to
a transcendence basis of k, one of the other basis directions gives
the required D. Extend D uniquely to algebraic coefficients.

For any finite z this J has at most a simple pole. The possible
simple parts of the two logarithmic derivatives of f are
\(\operatorname{ord}_z(f)(1,-Dz)/(t-z)\), and likewise for g,
so the double pole cancels. Poles occur only where one of the
functions has nonzero order. At infinity \(J=O(1/t)\), since the
t-derivative of a logarithm decays there and the coefficient
derivative is bounded. If \(f=1+O(t^r),\ g=1+O(t^s)\) at zero
with positive r,s, then \(J=O(t^{r+s-1})\) there. Hence the finite
union of zeros and poles of f and g has at least \(r+s\) points
by the divisor degree of J.

Apply this to \(M_i,M_j\), independent by pair genericity. Their
number of distinct roots is \(d_i+d_j-E_{ij}\), proving the first
part of (3). For \(M_0,R\), the image closure contains the curve
\((u,u^3)\) because the rational locus contains the diagonal.
Dependence would force \(R=M_0^3\). At the sampled points
\(v_2(M_0^3-1)=A_{n_0}\), whereas \(v_2(R-1)=A_{n_1}>A_{n_0}\),
using the strictly increasing clock orders. This gives independence
and the second assertion of (3). The differential count works over
any finitely generated parameter field here. It does not require
another application of Vojta to a family of specialized curves.

## 3. Three integer combinations

Suppose \(100\kappa\in[l,h]\) in any of the three rows below. Set
\[
\begin{aligned}
 B&=100e_5-40(d_5-d_4),&
 F_{ij}&=100(E_{ij}-e_i-e_j),\\
 U&=100(m_0+m_1-W),&
 V&=63d_0-h m_0,\\
 Z_i&=l e_i+(100-h)m_{i-1}-37(d_i-d_{i-1}) &&(1\le i\le5).
\end{aligned}
\]
Each quantity is at most zero by (2)–(3). Use the coefficients
in the indicated column order.
\[
\begin{array}{c|rrrrrrr|r|rrrrr}
 [l,h]&B&F_{14}&F_{24}&F_{34}&F_{35}&F_{45}&U&V&
 Z_1&Z_2&Z_3&Z_4&Z_5\\ \hline
 [63,90]&17&2&2&5&3&14&2&5&18&25&35&37&0\\
 [90,93]&0&9&9&18&9&45&9&15&61&82&120&131&60\\
 [93,94]&0&32&32&64&32&126&32&46&180&228&343&368&170
\end{array}
\]

The combination in each row is at least \(d_5>0\). To verify this,
substitute \(m_i=d_i-e_i\). Check nonnegativity on the six
individual \(e_i\) columns. For the remaining terms set \(e=0\)
and sum over geometric roots with \(d_i=a_i\) and
\[
  E_{ij}=(a_i+a_j-1)_+,\qquad
  W={\bf1}_{a_0>0\ \mathrm{or}\ a_1+a_2+a_3+a_4\ne a_5}.
\]
The resulting expression is superadditive in the six orders, by
superadditivity of excess and subadditivity of W. Every multiset of
total at least two is a disjoint union of pairs and triples. Thus
it suffices to check the lower bound \(a_5\) on the 21 pairs and
56 triples, with repetitions. The accompanying
[integer check](check_movingsix.py) performs these checks directly.
This proves \(\kappa>0.94\).

Finally (2) gives \(m_{ij}\le (1-\kappa)(L_j-K_i)\), since
\(m_i/b\ge K_i\). The positive trajectory gives
\(H_j\le (1-1/\gamma)(L_j-L_i)+m_{ij}\), proving (1).
