# An obstruction to rectangular polynomial relations between two moving ends

**PROPOSED written theorem.** The argument uses only finite Ramsey
theory, linear algebra and the two valuations at 2 and 3. It does
not use a height conjecture. The word can be prescribed independently
of an initial integer.

Let \(1\le a_i\le B\) be integers. For the ordinary application
\(2^{a_i}x_{i+1}=3x_i+1\) on odd inputs. Put
\[
 A_i=\sum_{k<i}a_k,\qquad
 C_{i,j}=\sum_{i\le k<j}3^{j-k-1}2^{A_k-A_i},\qquad
 U_i=\frac{C_{0,i}}{3^i}.
\]
Thus \(U_0=0\), and \(U_i\) is strictly increasing. The integers
\(C_{i,j}\) for \(i<j\) are prime to six by their first and last terms.

Fix B and nonnegative integers d,e. Let P be **any** polynomial
over a characteristic zero field with degrees at most d,e in its two
variables and nonzero coefficient of \(X^dY^e\). Then the number of
points satisfying
\[
 \begin{gathered}
      i_1<i_2<\cdots<i_m,\qquad j_1<j_2<\cdots<j_m,\\
      P(U_{i_l},U_{j_l})=0\quad(1\le l\le m)
 \end{gathered}
\]
is bounded in terms of B,d,e alone. The two coordinates can even
come from two different words with the indicated bound. Independent
invertible affine changes of either coordinate are allowed. The
coefficient of the corner monomial is essential. The relation
\(X-Y=0\) would allow an arbitrarily long list. A decreasing second
index is also outside the theorem.

## The two directions

Use binary logarithms and normalized absolute values. Center the
first coordinate at any index u by replacing \(U_i\) by
\[
              z_i=(U_i-U_u)3^u/2^{A_u}
        =\begin{cases}
           C_{u,i}/3^{i-u} & i\ge u,\\
           -C_{i,u}/2^{A_u-A_i} & i<u .
          \end{cases}                                               \tag{1}
\]
The logarithmic height of \(z_i\) is \(O_B(|i-u|)\) by the geometric
bound on the terms defining C. For \(i>u\) we have
\(\log |z_i|_3=(i-u)\log 3\). For \(i<u\) we have
\(\log |z_i|_2=A_u-A_i\ge u-i\).
There is no comparable simultaneous lower bound in the same
absolute value for arbitrary opposite directions.

## Small coefficients by selecting the rows

Suppose we have examples with m tending to infinity. Evaluate all
\(D=(d+1)(e+1)\) monomials in the rectangle to obtain rows in
\(\mathbb Q^D\). After restricting to sublists of sizes still tending
to infinity we can assume that **any r rows span all rows**, where r
is their rank. Indeed color every k-subset by the rank of its rows,
for \(1\le k\le D\). Apply the finite Ramsey theorem successively
for these finitely many sizes, taking arbitrarily long homogeneous
sublists. On each, some r rows are independent and then every r
are. The ranks are unchanged under separate invertible affine changes,
since these act invertibly on the rectangle of polynomials. The
coefficient at its upper corner stays nonzero under those changes.

Partition each such list into disjoint consecutive r-tuples,
discarding a final partial tuple. Choose one with minimum span W in
the coordinate \(i+j\), taking the span to be last minus first plus
one. Center at its first point \((u,v)\) using (1) separately,
and write z,w for the resulting coordinates. There are arbitrarily
many points all on the same side of this tuple with
\[
                        (|i-u|+|j-v|)/W\longrightarrow\infty
                                                                    \tag{2}
\]
uniformly. Indeed every complete tuple intervening between the two
positions occupies an interval of length at least W in \(i+j\),
and the intervals are disjoint. Use the outer half of the longer
side.

In the new coordinates the selected r rows have rational entries of
logarithmic height \(O_{B,d,e}(W)\). Solve the vanishing equations on
these r rows with corner coefficient fixed to 1. This is consistent
over the original field, hence over the rationals by row reduction.
A solution over the rationals has coefficient heights \(O_{B,d,e}(W)\)
by Cramer's rule, putting unnecessary free variables equal to zero.
This new polynomial Q vanishes on the entire sublist by the spanning
property. All constants are independent of the original coefficients.

## Dominant terms

If d or e vanishes the ordinary root count suffices. Otherwise the
coefficient of \(z^d\) is a monic polynomial in w of degree e, and
likewise the coefficient of \(w^e\) is monic in z of degree d.
Discard the at most \(d+e\) points of (2) that are roots of either.
Choose any remaining point in each example and pass to a subsequence.
Let \(l=|i-u|,\ k=|j-v|\) and \(H=l+k\). Use the 3-adic norm for
points to the right and the 2-adic norm for points to the left,
denoting the chosen prime by p. By (1)
\[
        \log|z|_p\ge l,\qquad \log|w|_p\ge k,\qquad W=o(H).
\]

If \(l/H\) and \(k/H\) have positive limits, the corner monomial
strictly dominates every other term for large H, which is impossible.
If \(k=o(H)\), view Q as a polynomial in z with coefficients evaluated
at w. Each evaluated coefficient has logarithmic height \(O(W+k)\)
and the leading one is nonzero. A nonzero rational of logarithmic
height h has p-adic absolute value between \(2^{-h}\) and \(2^h\).
Thus the degree-d term strictly dominates the others. The case
\(l=o(H)\) follows by interchanging coordinates. Taking a subsequence
on which \(l/H\) converges exhausts all possibilities.

This proves the bound. The point of allowing the coefficients to vary
is to exclude simultaneous tangencies to an unknown algebraic curve.
The statement only rules out a specific form of polynomial relation
and does not by itself imply a bound for Collatz orbits.
