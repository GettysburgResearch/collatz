# Effective Subspace Theorem for rational points from short logarithmic tangent vectors

**PROPOSED, CONDITIONAL written proof.** We assume the effective assertion (2) of the theorem **Short logarithmic tangent vectors** in [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, December 11, 2026 version](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5316-L5339), together with the [Euler-vector property](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5248-L5266) and the [norm conventions there](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5293-L5314). This is a separate input from the headline height inequality alone. We have not verified the external preprint or its proof-search argument. We also use standard effective computations with algebraic varieties over number fields, including resolution of singularities in characteristic zero.

## Statement

Let \(n\ge2\) and let S be a finite set of places of \(\mathbb Q\) containing infinity. For each \(v\in S\) take n linearly independent linear forms \(L_{v,1},\ldots,L_{v,n}\) in n variables with algebraic coefficients, together with a choice of the absolute value at v on their number field. Use the normalization extending the usual absolute value or \(|p|_p=p^{-1}\). For each rational \(\epsilon>0\) one can compute a finite list of proper **rational linear subspaces** of \(\mathbb Q^n\) covering every nonzero integer vector x with
\[
                 \prod_{v\in S}\prod_{i=1}^n |L_{v,i}(x)|_v
                         < \|x\|_\infty^{-\epsilon}.                 \tag{1}
\]
Here \(\|x\|_\infty=\max_i |x_i|\). In particular this specializes to rational forms at infinity, 2 and 3. The algorithmic conclusion concerns computability, with no useful size estimate asserted.

The idea is to **extend a tuple of integer rows one row at a time**. Differentiate one row in a short logarithmic tangent direction of a variety of tuples. Its derivative is another integer row, and is simultaneously small under every required form. If differentiation cannot increase rank generically, the original row space is constant, giving an actual rational exceptional subspace. After appending the row we work on the space of larger tuples. The new row need not be a prescribed rational function of the old tuple.

## 1. The row extension lemma

Use any fixed finite list \(\mathcal L\) of algebraic linear forms including all coordinate functions, and specify the places on a common number field extending those in S. If necessary use its normal closure and extend the choices. Let \(1\le r<n\) and \(\tau>0\) rational. We can compute \(C\ge1\) and a finite list of proper rational linear subspaces of \(\mathbb Q^n\) such that the following holds.

For any rank-r matrix X of r integer rows \(X_1,\ldots,X_r\) put \(M=\max_{i,j}|X_{ij}|\). Either its row space is contained in a listed subspace, or there is a row \(z\in\mathbb Z^n\) outside its row space and an index j with
\[
 \begin{split}
       |L(z)|_\infty &\le C M^\tau |L(X_j)|_\infty,\\
       |L(z)|_v &\le |L(X_j)|_v
                    \qquad(v\in S,\ v\ne\infty),\qquad L\in\mathcal L.
 \end{split}                                                       \tag{2}
\]
These bounds include the case \(L(X_j)=0\). All bounds use the same predecessor row j.

### Rank growth on a variety of tuples

Start with the full affine space of \(r\times n\) matrices over \(\mathbb Q\). It suffices on each irreducible closed subvariety W to handle a computable dense open set, then recurse on the finitely many components of the complement. Components with generic rank below r can be discarded. If W is irreducible over \(\mathbb Q\) but not geometrically irreducible, its rational points lie in the proper closed subset given by the union of the pairwise intersections of geometric components, since a rational point belongs to every conjugate of the component containing it. We can therefore suppose W geometrically integral, working with reduced subvarieties throughout.

At the generic point, write \(R_1,\ldots,R_r\in K^n\) for the rows over \(K=\mathbb Q(W)\). Suppose that for every derivation \(\partial:K\to K\) over \(\mathbb Q\) and every j the row \(\partial R_j\) is in the K-span of the rows. The span is then stable under all such derivations by the product rule. In a reduced row echelon basis the derivative of every row is zero on the pivot columns. Since it lies in the same span it must vanish. In characteristic zero a rational function killed by every derivation is algebraic over \(\mathbb Q\), as follows by extending any transcendental element to a separating transcendence basis. Geometric integrality makes the constant field exactly \(\mathbb Q\). Thus this basis is rational. Its row space gives a proper rational linear subspace containing the rows throughout W, by the vanishing of fixed linear equations. This includes the zero-dimensional case.

Otherwise on a computable nonempty smooth open subset there is at least one row j for which the linear map
\[
       T_X W\ \longrightarrow\ \mathbb Q^n/\operatorname{span}_{\mathbb Q}\{X_1,\ldots,X_r\},
                \qquad v\longmapsto (dR_j)_X(v)\bmod\operatorname{span} X       \tag{3}
\]
is nonzero at every rational X there. Indeed this is an open rank condition, checked by the Jacobian and a nonzero minor at the generic point. One may work in a chosen pivot chart. Shrink further to remove the zero loci of all \(L(R_i)\) which are not identically zero, together with their conjugates. The identically zero forms on individual rows will differentiate to zero.

### Model and metrics

Take a smooth projective model V of W over \(\mathbb Q\), isomorphic on a retained open, with all coordinate maps \(R_{ij}\) extended to morphisms to \(\mathbb P^1\). Include the supports of the divisors of every nonzero \(L(R_i)\) and their conjugates in a reduced strict normal crossings boundary D. For example take the projective closure of the graph of the coordinate maps, then resolve the pair with these divisors and the complement of the smooth open. Shrink the retained open so its image avoids D. The tangent and logarithmic tangent fibers there agree.

Fix a projective embedding of V. Its logarithmic height at the lift of X is bounded by
\[
                              h_V(X)\le c\log M+c'                 \tag{4}
\]
with effective constants, using natural logs in this note. Indeed on a smaller open the rational inverse to the model map has projective coordinates given by polynomials after a common denominator is cleared. Evaluating these at an integer matrix of size M gives (4) by degrees and coefficient sums. All open complements are reserved for the dimension recursion.

For each nonzero function \(f=L(R_i)\), the form \(d\log f\) is a global regular section of \(\Omega^1_V(\log D)\) after scalar extension. Locally this follows by factoring f into a unit times integral powers of equations of boundary components. Choose a basis \((\alpha_k)\) of the coefficient field over \(\mathbb Q\) consisting of algebraic integers, containing 1. Write
\[
                        d\log f=\sum_k\alpha_k\omega_{f,k}
\]
with rational global sections \(\omega_{f,k}\). This uses scalar extension for global sections, or equivalently expansion of the coefficients on a finite affine cover. The basis need only be a vector-space basis.

Use the norm data of the cited tangent theorem. In its notation take a sufficiently positive line bundle P, sections \(a_l\) generating P and the two lists generating \(\Omega^1_V(\log D)\otimes P\) and its logarithmic tangent counterpart. Enlarge the first bundle's generating list by **all** \(a_l\omega_{f,k}\). The tangent norm defined by that list and the \(a_l\)'s then satisfies
\[
                   |\omega_{f,k}(v)|_w\le\|v\|_w
\]
at every place w, directly by the quotient of maxima defining the norm. Consequently
\[
 |d\log f(v)|_w\le
 \begin{cases}
 C_0\|v\|_w& w=\infty,\\
 \|v\|_w& w\text{ finite},
 \end{cases}                                                       \tag{5}
\]
with computable \(C_0\), since all \(\alpha_k\) are integral at finite places.

Take good primes as in the source, omitting the finite primes of S and enough further primes that the model is smooth with the stated boundary properties, the generating lists work integrally and the coordinate maps extend to the integral model. These operations involve only fixed equations. Good reduction and generation on a cofinite set can be certified by spreading out the equations, maps and covering identities over a localization of \(\mathbb Z\).

### A derivative is again integral

Apply the effective short tangent theorem to \(V,D\) over \(\mathbb Q\) with degree bound one. Choose a rational \(\delta>0\) with \(c\delta\le\tau\) in (4). Outside a computable proper closed subset there is a rational basis of the tangent space with
\[
 \|v\|_\infty\le\exp(\delta h_V(X)+C_\delta)\le C_1 M^\tau .
\]
At every omitted finite prime the norm is at most one. At good p each basis vector satisfies
\[
           pv\in T_p^0,\qquad pv\bmod p\ \in\mathbb F_p\,\theta_p, \tag{6}
\]
where \(T_p^0\) is the integral logarithmic tangent lattice and \(\theta_p\) the Euler vector of the source. Its image in the **ordinary** tangent fiber modulo p is zero. In local boundary parameters the logarithmic normal generators are \(t_j\partial/\partial t_j\), and only branches through the special point can have nonzero Euler weight. This is the rational-point case of the cited Euler-vector lemma.

By (3) some basis vector gives a row \(z=(dR_j)_X(v)\) outside the row span. Since L has constant coefficients,
\[
              L(z)=df_X(v)= f(X)\,d\log f_X(v)
\]
for the retained nonzero functions. The identically zero cases give \(L(z)=0\). Equations (4)–(5) give (2) immediately. At every omitted finite prime, even one outside S, the same finite-place estimate for coordinate forms shows \(z\) integral there.

At a good prime p the lift of X extends to the integral model by properness. Every coordinate morphism \(R_{jl}:V\to\mathbb P^1\) maps this integral point into the affine chart since \(X_{jl}\in\mathbb Z\). Thus \(dR_{jl}\) is an ordinary integral differential along this point. By (6) it sends \(pv\) into \(p\mathbb Z_p\). Hence \(dR_{jl}(v)\in\mathbb Z_p\). This verifies integrality at **all** primes. The rational row z belongs to \(\mathbb Z^n\).

The tangent theorem's exceptional subset is pulled back on the isomorphism open and its preimage closed up in W, still in smaller dimension. All shrinkages above have the same property. Recursive application in smaller dimension terminates and yields (2) after taking a finite maximum of constants and union of linear lists. All decisions in the rank test, resolutions, choice of sections and open restrictions are effective. One can also search for a resolution with a verified birational inverse on a dense open and the required smoothness, normal-crossing, morphism and generation data, using existence in characteristic zero to ensure termination. We never need to determine the set of rational points on an exceptional variety.

## 2. Completing the rows and taking determinants

Take \(\mathcal L\) to contain all prescribed forms at all places and the coordinate projections. Choose \(\tau>0\) rational so small that
\[
                       n\big((1+\tau)^{n-1}-1\big)<\epsilon/2 .
\]
Use the union of the effective lists from the lemma for \(1\le r<n\). If a nonzero x avoids that union, begin with x as the first row and apply the lemma successively. Every enlarged row span still contains x, so the construction reaches an invertible integer matrix Z. The matrices of intermediate rows need not be computed to use this implication.

Let \(H=\|x\|_\infty\). After r rows the largest entry is bounded by \(C_r H^{(1+\tau)^{r-1}}\) by (2) on the coordinate forms. Also the maximum on those rows of each prescribed form at infinity is bounded by \(C'_r H^{(1+\tau)^{r-1}-1}|L(x)|_\infty\), by induction with the same growth factors. At finite \(v\in S\) it is at most \(|L(x)|_v\).

For each v apply its n forms to all the rows. The resulting determinant is \(\det Z\) times the nonzero determinant of the form coefficients. Use determinant expansion at infinity and the ultrametric inequality at the other places. Since \(\det Z\) is a nonzero integer,
\[
       1\le\prod_{v\in S}|\det Z|_v
        \le C_* H^{\epsilon/2}\prod_{v\in S}\prod_{i=1}^n|L_{v,i}(x)|_v .
\]
All constants admit computable upper bounds. Thus any vector satisfying (1) off the list has \(H<C_*^{2/\epsilon}\). Add the rational lines of all nonzero integer vectors in this finite box. These are proper for \(n\ge2\), proving the statement.

## Use and limits

This gives a conditional route to **actual equations** for the exceptional rational linear subspaces, even when the dimension is greater than two. A count of exceptional scales would not by itself give those equations. To deduce an effective last exceptional scale in a particular application one still has to handle the solutions inside the computed spaces. Nor does this argument apply a fixed-dimension estimate with constants uniform in a growing list of forms. The new ingredient beyond [the one-free-summand argument](../height/ONE_FREE.md) is to differentiate a full tuple at a point, then work with the resulting longer tuple as a new input.
