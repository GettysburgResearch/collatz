# Integral coordinates algebraic over powers of two and three

**Proposed written lemma.** Assume the published
[EffectiveSubspace statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean).
Let H tend to infinity along a sequence and use binary logarithmic
heights. We work after passing to a nonprincipal ultrafilter on this
sequence. Thus a stated limit is an ultralimit and identities of
sequences hold on a set in the ultrafilter. For applications by
contradiction one starts with a sequence of violations, so passing
to this limit is harmless.

Let K denote the field of rational sequences of height \(o(H)\),
identifying sequences which agree on a set in the ultrafilter. Let
\(U_1,\ldots,U_s\) be rational units outside two and three with
\[
   v_2(U_i)/H\longrightarrow\lambda_i,\qquad
   -(\log 3)v_3(U_i)/H\longrightarrow\lambda_i
\]
for positive, rationally independent real numbers \(\lambda_i\).
Let y be a nonzero rational sequence with
\[
  h(y)=O(H),\qquad
   \sum_{q\ne2,3}\max(0,-v_q(y))\log q=o(H).
\]
If y is algebraic over \(K(U_1,\ldots,U_s)\), then for some fixed
positive integer D it is a **finite Laurent polynomial**
\[
                    y=P(V_1,\ldots,V_s),\qquad
                       P\in K[T_1^{\pm1},\ldots,T_s^{\pm1}],
                                                                  \tag{1}
\]
where the \(V_i\) are rational units outside two and three with
\(U_i/V_i^D\in K^*\). For instance use
\[
            V_i=2^{\lfloor v_2(U_i)/D\rfloor}
                    3^{\lfloor v_3(U_i)/D\rfloor}.
\]
The weight of a monomial \(T^e\) in (1) is
\(\ell(e)=\sum e_i\lambda_i/D\). Distinct monomials have distinct
weights. The least and greatest weights in P are respectively the
limits of \(v_2(y)/H\) and \(-(\log 3)v_3(y)/H\).

## 1. Approximating at two

Allow sequences of algebraic numbers of bounded degree and log
height \(O(H)\), again modulo the ultrafilter. These form a field A.
The subfield C given by height \(o(H)\) is algebraically closed.
Indeed any fixed-degree polynomial over it has roots of bounded
degree and negligible height by the root height bound, applied at
each index. All the elementary height inequalities used here concern
a fixed number of terms.

Fix extensions of the two-adic valuation to the algebraic numbers
and define on A
\[
                        v(z)=\lim v_2(z)/H
\]
for nonzero z. This is a real-valued nonarchimedean valuation,
trivial on C. In fact, bounded degree gives
\(|v_2(z)|\le [\mathbb Q(z):\mathbb Q] h(z)\) at each index.
The residue characteristic is zero. The \(U_i\) are algebraically
independent over C because different Laurent monomials have different
valuations.

Inside A take E to be the union, over positive integers D, of the
fields generated over C by the Dth roots of the \(U_i\).
Any choices of roots give the same fields. Its value group is the
rational span of the \(\lambda_i\), and its residue field is C,
by taking the unique lowest-weight terms of a numerator and a
denominator. The completion of E for v has the same value group and
residue field, and is algebraically closed. Here is a short proof.
If a monic irreducible polynomial of degree \(d>1\) existed over the
completion, translate the variable to kill its degree \(d-1\)
coefficient. Its constant coefficient is nonzero. For its remaining
coefficients \(b_j\) with \(j<d\), choose a nonzero scalar a of
valuation
\[
                    \min_{b_j\ne0} v(b_j)/(d-j),
\]
possible by divisibility. Substitute \(aT\) and divide by \(a^d\).
The result is monic integral and has a nonzero lower coefficient
in reduction. Its reduction has at least two distinct roots, since
a pure dth power of a linear polynomial with zero degree \(d-1\)
coefficient in characteristic zero would be \(T^d\).
The coprime factors lift by Hensel's lemma for complete
nonarchimedean fields, a contradiction.

Inside the completion of A, the algebraic element y therefore lies
in the completion of E. For each fixed real M it can be approximated
to valuation strictly greater than M by a Laurent polynomial in a
fixed finite choice of roots. Indeed approximate first by a rational
function, factor out its denominator's lowest monomial, and truncate
the geometric series in the remaining positive-valuation part.
Replace each Dth root by the displayed \(V_i\) times an element of C.
Thus for finitely many distinct rational unit monomials \(W_j=V^{e_j}\)
and \(c_j\in C\) we have
\[
                   v\Big(y-\sum_j c_j W_j\Big)>M .              \tag{2}
\]
We use the usual convention \(v(0)=+\infty\).

## 2. From approximation to equality

Take M larger than \(4+4\lim h(y)/H\). The sum in (2) is nonempty.
If it consists of a single unit monomial W and \(h(y/W)=o(H)\),
the result already follows. Otherwise the rational vector
\[
                           x=(y,W_1,\ldots,W_m)
\]
has projective log height \(\asymp H\). This follows for two or more
monomials from the distinct limiting two-orders of their ratios.
The upper bound uses only a fixed finite list of monomials.

At each index take the Galois closure F of the coefficient field
generated by the \(c_j\). The degree is bounded, and
\(\log|\operatorname{disc}F|=o(H)\). To see the latter bound, the
field is generated by a bounded number of conjugates of bounded
degree and negligible height. A linear combination with bounded
integer coefficients generates F, by avoiding the finitely many
equalities between two distinct embeddings. Its height is negligible.
Multiplying by the leading coefficient of its primitive minimal
polynomial makes it integral, still of negligible height. The
discriminant bound follows from the product of squared differences
of its conjugates.

Apply the cited EffectiveSubspace statement to x over F with the
places over two, three and infinity. At infinity and three use all
coordinate forms. At each place over two retain the monomial
coordinates, replacing the first row by
\[
                            X_0-\sum_j c'_j X_j .
\]
At the chosen embedding use (2). At each other place over two choose
one simultaneous conjugate of the coefficients giving the same
approximation there. This works since x is rational and F is Galois.
The forms give independent frames selected from a list of bounded
length and log height \(o(H)\).

Divide logs of the local products by the field degree, counting
places with their local degrees. The total log of the **unnormalized**
product of the row values is at most
\[
                      -M H+2h(y)+o(H).
\]
Every unit monomial has total log zero, the replaced row gives
the saving at two, and the two other places each cost at most
\(h(y)\). The product of the vector norms over these places has
log at least \(h(x)-o(H)\), by the denominator condition on y.
Hence after normalization the product has the exponent in
EffectiveSubspace with some fixed positive extra saving
\(1/(n+1)\) beyond the dimension, choosing n sufficiently large.
The height threshold in that statement is \(o(H)\), since all
dimensions and degrees are bounded, the form heights and log
discriminant are negligible, and the finite places all lie over two
or three. The use of binary instead of natural logs changes none
of these comparisons.

It follows that on a set in the ultrafilter x satisfies a nonzero
linear relation over F of projective log height \(o(H)\).
Its coefficient on y must be nonzero. Otherwise, after normalizing
one coefficient to 1, the unique smallest two-order among the
remaining nonzero terms prevents cancellation. Normalize instead
on y and take the field trace divided by the degree. The resulting
relation is rational, with normalized coefficients of negligible
height by the conjugate sum bound. This gives (1). Unique extreme
orders at two and three prove the assertion about the two weights.
