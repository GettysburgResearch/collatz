# Prime factors of the odd states at four selected dates

**Proposed written theorem.** Use the assumptions of [Band](BAND.md), in particular the rational-point Vojta inequality in [Triples](../offsets/TRIPLES.md). For an integer x define
\[
       J(x)=\prod_{v_p(x)=1}p,\qquad
       R_L(x)=\prod_{1\le v_p(x)\le L}p .
\]
There are absolute constants \(L\ge1\) and \(\epsilon>0\) with the following property. For each fixed odd launch \(X>0\) there exists \(\delta_X>0\) such that for \(0<n_0<n_1<n_2<n_3=N\) and N sufficiently large,
\[
        \log_2\operatorname{sf}\left(\prod_{i=0}^3 C_{n_i}\right)
                              \ge \delta_X N                   \tag{1}
\]
whenever either of the following holds.

* \(J(x_N)\le 3^{N/40}\).
* At least two of the four \(R_L(x_{n_i})\) are at most \(3^{\epsilon N}\).

Thus the first test includes any powerful terminal state and the second includes any two selected states of small enough radical. The threshold \(1/40\) uses the finite search in [Binary](BINARY.md). Without that search the argument gives \(1/75\). The second test uses [Uniform](../offsets/UNIFORM.md) and its absolute constants are ineffective.

## 1. A lower bound for simple geometric zeros

A sequence on which the left side of (1) is \(o(N)\) gives, on a subsequence, the fixed rational polynomials \(f_i(T)\) of Band, with \(f_i(t)=2^{A_{n_i}}x_{n_i}/(3^{n_i}X)\), and \(\prod_i (1-f_i)\) a square. Write
\[
   f_i=T^{m_i}A_i^*(T),\qquad A_i^*(0)\ne0,\qquad
         \deg A_i^*=e_i=d_i-m_i,\qquad b=d_3.
\]
The loop count \(q_{33}\) for \(1-f_3\) satisfies
\[
                         2q_{33}-e_3>b/32 .                       \tag{2}
\]
Indeed [check_simple.py](check_simple.py) and [simple_weights.json](simple_weights.json) replay the inequalities of Band with the contrary test \(32(2q_{33}-e_3)-b\le0\). Only the three active sets with masks 10, 12 and 14 survive the initial exclusions of Band. In the columns of the loop case, \(b=-\sum S_i\), \(e_3=-F_3\), and the original test is \(8q_{33}-b\). The check substitutes the displayed linear form and verifies 56 nonnegative integer row sums over the three cases, each using a strict row. Run with Python assertions enabled and the verifier files from Band.

If \(A_3^*\) has r distinct complex roots, the derivative of \(f_3\) has at least \(m_3-1\) zeros at zero, \(e_3-r\) at those roots and \(q_{33}\) at roots of \(1-f_3\), counted with multiplicity. These sets are disjoint, and the derivative has degree \(b-1\), so \(r\ge q_{33}\). The number of simple roots of \(A_3^*\) is at least \(2r-e_3>b/32\).

## 2. From zeros to primes

Take any nonempty Galois-stable set of u distinct roots of \(A_i^*\), and write F for the monic polynomial with these simple roots. Put \(H=h(t)\) in binary logarithms. The parameters are rational and integral outside fixed S by Triples §3. Enlarge S to include \(2,3,\infty\), primes of X, bad coefficients and all bad resultants between distinct irreducible factors of \(f_i\). At a prime outside S where \(v_p(F(t))=1\), the order of \(x_{n_i}\) is exactly the multiplicity in \(A_i^*\) of the unique factor meeting the reduction of t.

The boundary on the parameter line at zero, infinity and the roots of F has log canonical height \(uH+O(1)\). The truncated count at infinity vanishes outside S, and at zero it is at most \(H-v_2(t)+O(1)\). The parameters have unbounded height, so the Vojta inequality gives
\[
       \sum_{p\notin S:\,v_p(F(t))>0}\log_2 p
                  \ge uH-(H-v_2(t))-o(N).
\]
The corresponding count with multiplicity is at most \(uH+O(1)\) by the height bound. Subtract this upper bound from twice the preceding lower bound to get
\[
       \sum_{p\notin S:\,v_p(F(t))=1}\log_2 p
                  \ge uH-2(H-v_2(t))-o(N).                      \tag{3}
\]
In the notation of [Curve4](../words/CURVE4.md),
\[
    H=\gamma N/b+o(N),\qquad v_2(t)=\theta N/b+o(N),\qquad
    \theta\ge b/m_3>8/7,\qquad \gamma=\log_2 3<317/200,
\]
using Band (3). Thus the lower limit of the weight in (3) divided by \(\gamma N\) is at least
\[
                     (u-2c)/b,\qquad c=1-1600/2219 .
\]

Take all simple roots of \(A_3^*\). Since \(u>b/32\) and \(b\ge101\) by Binary, this gives
\[
         \liminf\frac{\log_3 J(x_N)}N
                \ge\frac{u-2c}b>\frac1{32}-\frac{2c}{101}>\frac1{40}.
\]
Without Binary use \(u\ge1\) to obtain \((u-2c)/b\ge (1-2c)u/b>(1-2c)/32>1/75\).

## 3. Any two dates

Uniform §3 proves that the normalized image curves arising here range over a finite set. The parameter in Triples §3 is a coordinate on the smooth projective normalization. Thus b is the degree of projection to the last coordinate on that normalization, bounded by an absolute positive integer L. Take \(\epsilon=1/(3L)\).

By Curve4 §3, at most one \(f_i\) is a monomial. For every other i take all distinct roots of \(A_i^*\), so \(u\ge1\) and the orders obtained in (3) lie between 1 and L. Consequently
\[
            \liminf\frac{\log_3 R_L(x_{n_i})}N
                      \ge (1-2c)/b\ge (1-2c)/L>\epsilon .
\]
This precludes two small values on the same subsequence. If (1) had no suitable constant for the union of the two tests, a sequence with ratio tending to zero and a fixed violated prime bound would be available. The two contradictions prove (1).

These conditions concern primes in the states themselves. The proof leaves open configurations where the terminal state and several others have many prime factors of small multiplicity.
