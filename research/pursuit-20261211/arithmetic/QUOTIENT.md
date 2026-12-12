# The arithmetic estimate on every quotient

**PROPOSED written theorem.** This strengthens the [Plücker support argument](../descent/PLUCKER.md) from an inequality for the full relation space to one for every quotient. The point is that a few coordinates in a low-dimensional subspace cannot pay for an arbitrarily large cost in the other directions. The only Diophantine input beyond the construction of the field is again the classical p-adic Subspace Theorem.

## Weights and primitive coordinates

Use the stabilized field of sequences and the Laurent ring \(R=\mathbb Q[u_1^{\pm1},\ldots,u_d^{\pm1}]\) with fraction field K as in the support argument. The units are supported at \(S=\{\infty,2,3\}\). They have logarithmic heights \(O(p)\), and the positive scale p tends to infinity. Denote the three linear weights on Laurent exponents by
\[
                       \alpha_\infty=b+c,\quad \alpha_2=-b,\quad \alpha_3=-c .
\]
Also write \(\alpha_v(f)\) for the maximum exponent weight of a nonzero polynomial f, extended by differences to rational functions. Give zero weight \(-\infty\) in this convention. These functions are additive on products and satisfy the maximum inequality on sums.

Let \(z=(z_1,\ldots,z_n)\) be a tuple of sequences of S-integers of logarithmic height \(O(p)\), with
\[
                \limsup p^{-1}\log_2 |z_i|_v\le h_{i,v}.
\]
The budgets are any fixed real upper bounds, possibly negative, with \(\log 0=-\infty\). In particular, for ordinary nonzero integers take their normalized real heights at infinity and zero at the finite primes. Use a K-basis \(e_1,\ldots,e_r\) of the span of the \(z_i\) to write \(z=eB\). Let \(V\subset K^n\) be the row space of B. Equivalently it is cut out by all constant-over-K linear equations valid on z. Assume \(r>0\).

For a subspace \(W\subset K^n\) of dimension k choose its **primitive** exterior vector \(\omega\): wedge a basis, clear denominators and divide by the gcd of the resulting Laurent coordinates. This is well-defined up to a nonzero rational times a Laurent monomial. For an index set I put \(h_{I,v}=\sum_{i\in I}h_{i,v}\), and set
\[
     N_v(W)=\max_{|I|=k}(\alpha_v(\omega_I)-h_{I,v}),
             \qquad N(W)=\sum_{v\in S} N_v(W).
\]
The sum is independent of the unit ambiguity, by \(\sum_v\alpha_v=0\) on monomials. Put \(N(0)=0\). We use the same weighted maximum on individual exterior vectors when the normalization is specified.

The proof of [equation (5) of the support argument](../descent/PLUCKER.md#applying-the-subspace-theorem) gives \(N(V)\le0\) in this generality. To be explicit, in a monomial box each coordinate \(u^a z_i\) has normalized upper cost \(\alpha_v(a)+h_{i,v}\) at v. Summing over the box gives exactly the same upper estimate with these budgets. The complementary vectors have the same \(O(N_{\rm box}^{d-1})\) error after division by p, by the global height bounds. A fixed common rational denominator still suffices to give S-integrality in any fixed rational basis of the translated module. Thus the same Subspace Theorem argument gives (5) with the new \(h_{i,v}\), independently for each choice of bases at the three places. Zero coordinates, if present, can be removed since they lie in no basis. A single fixed rational denominator on the original tuple also has no effect.

## Quotient inequality

For every K-subspace \(W\subseteq V\) we have
\[
                             \boxed{N(V)\le N(W).}                   \tag{1}
\]
Here the budgets on W are inherited from the same n ambient coordinates. The assertion includes subspaces that need not contain any particular evaluation vector.

The cases \(W=V\) and \(W=0\) have been covered. Let \(0<k=\dim W<r\), put \(s=r-k\), and fix primitive vectors \(\omega,\nu\) for W,V. Choose representatives \(q_1,\ldots,q_s\in V\) of a basis of \(V/W\), normalized so that
\[
                  \omega\wedge q_1\wedge\cdots\wedge q_s=\nu .
\]
In the space indexed by the \((k+1)\)-element subsets of \(\{1,\ldots,n\}\), consider the vector
\[
        \zeta=(\omega\wedge q_1)\wedge\cdots\wedge(\omega\wedge q_s).
\]
The outer wedge is taken in the exterior algebra **of that coordinate space**. The normalized vector is unchanged by altering the lifts or the normalized complementary basis.

### Exact local identity

Fix a place v, and use \(h_{J,v}\) as the budget on each new coordinate J. With these weights,
\[
             N_v(\zeta)=N_v(\nu)+(s-1)N_v(\omega).                 \tag{2}
\]
Choose a pivot set I achieving the maximum for \(\omega\). Subtract elements of W from the \(q_a\) so that all their I-coordinates vanish. This is possible because \(\omega_I\ne0\). Put \(Q=q_1\wedge\cdots\wedge q_s\). All nonzero coordinates of Q avoid I. The exterior product bound gives \(N_v(\nu)\le N_v(\omega)+N_v(Q)\); equality holds since for a maximizing set H for Q the coordinate of \(\nu\) at \(I\cup H\) is just \(\pm\omega_I Q_H\).

For \(\zeta\), expand any determinant on s new coordinates \(J_1,\ldots,J_s\) by multilinearity. Each term, up to sign, has the form
\[
               \prod_{a=1}^s\omega_{J_a\setminus\{j_a\}}\,
                              Q_{\{j_1,\ldots,j_s\}},
                     \qquad j_a\in J_a,
\]
with repeated \(j_a\)'s giving zero. The budgets add exactly. This bounds its weighted maximum by \(sN_v(\omega)+N_v(Q)\). Equality is achieved on the s coordinates \(I\cup\{j\}\) for \(j\in H\), which give \(\pm\omega_I^s Q_H\). This proves (2).

The same calculation applies to the **negative order at every irreducible Laurent polynomial**, with all budgets zero. Both \(\omega\) and \(\nu\) have maximum negative order zero at every such divisor. Therefore so does \(\zeta\). Unique factorization first implies all coordinates of \(\zeta\) are Laurent polynomials, and then that they have no nonunit common divisor. This is what permits using (2) without additional content terms at the three arithmetic places.

### Evaluating the quotient

Apply the full-space inequality to the tuple \(z'=\omega\wedge z\). Its row space is the image of V under wedging with \(\omega\), of dimension s and with primitive exterior vector \(\zeta\). Indeed the \(e_i\)'s in \(z=eB\) are independent over K, so all relations on the new tuple are exactly the equations on this image. The coordinates are S-integers after a fixed rational scaling and still have logarithmic height \(O(p)\).

For each J, expansion along z gives the upper cost
\[
             \limsup p^{-1}\log_2|z'_J|_v
                        \le h_{J,v}+N_v(\omega).
\]
Each summand uses one coordinate of z and the complementary coordinate of \(\omega\); the number of terms is fixed. The quoted full-space inequality with these new budgets gives
\[
                 \sum_v \big(N_v(\zeta)-sN_v(\omega)\big)\le0.
\]
Using (2) proves (1).

## Scope

The statement concerns any individual subspace defined over K, and makes no uniform-in-p assertion about independently moving subspaces. One may apply the conclusion to different subspaces of this **same** stabilized field. The bound is useful when a specialization produces a subspace defined over K whose complement would cost more than the full determinant permits. Descent of a subspace from an extension of K is a separate step. No exclusion of an ordinary counterexample follows here alone.
