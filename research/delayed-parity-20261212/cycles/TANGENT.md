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

## 3. Outside primes and truncation

One gets more than (1). Take any fixed finite family \(\mathcal B\) of bases of integral linear forms on \(\mathbb Q^n\), including the coordinate basis. Off a computable finite union of proper rational linear subspaces,
\[
 \boxed{\displaystyle
 \prod_{v\in S}\prod_{i=1}^n|L_{v,i}(x)|_v
 \ \ge\ H^{-\epsilon}
       \prod_{p\notin S} p^{\,\max_{B\in\mathcal B}
                   \sum_{b\in B}(v_p(b(x))-n+1)^+}.}               \tag{7}
\]
Here \(u^+=\max(u,0)\). Add the hyperplanes \(b(x)=0\) to the list and all b to \(\mathcal L\) in §1. The maximum in (7) is taken **separately at every prime**.

Indeed at every good prime, \(pv\in T_p^0\) in (6) and (5) give
\[
               v_p(b(z))\ge v_p(b(X_j))-1
\]
for each new row. At an omitted prime there is no loss at all. A zero predecessor value stays zero, with the convention \(v_p(0)=+\infty\). Integrality gives the additional lower bound zero. Hence on the i-th row of Z each b has order at least \((v_p(b(x))-i+1)^+\). For any B factor these powers, with i replaced by n, out of the columns of \(Z B^{\mathsf T}\), identifying B with its coefficient matrix. Thus
\[
    v_p(\det Z)\ \ge\
    \sum_{b\in B}(v_p(b(x))-n+1)^+-v_p(\det B).
\]
The losses from the last term over varying B and p are bounded in product by \(\prod_{B\in\mathcal B}|\det B|\). Use \(\prod_{v\in S}|\det Z|_v=\prod_{p\notin S}p^{v_p(\det Z)}\) in §2, absorbing this fixed constant and \(C_*\) by the remaining \(\epsilon/2\) and adding the finite box of small vectors to the exceptional list. This proves (7). In fact determinant expansion allows the sum inside the maximum to be replaced by
\[
                   \min_{\pi}\sum_{i=1}^n(v_p(b_{\pi(i)}(x))-i+1)^+
\]
over permutations of each basis.

### Exact charge for sums

For a nonzero rational a integral outside S put
\[
 c_S^{[k]}(a)=\sum_{p\notin S}\min\{k,v_p(a)\}\log p.
\]
Here is a version of [joint cancellation at several places](../height/PLACES.md) under the tangent input. Let \(y_1,\ldots,y_d\) be rational, integral outside S, with **no nonempty vanishing subsum**, and put \(F=\sum_i y_i\). For any rational \(\eta>0\) one has
\[
 \boxed{\displaystyle
 \sum_{v\in S}\left(\log\frac{\max_i |y_i|_v}{|F|_v}\right)^+
 \le\sum_i c_S^{[d-1]}(y_i)+\eta\sum_i h(y_i)+C(d,S,\eta).}          \tag{8}
\]
The height is \(h(a/b)=\log\max(|a|,|b|)\) in lowest terms. The constant is computable. **Each term is charged just once** and no unspecified factor multiplies its truncated charge. In particular a free summand can be included by bounding its truncated charge by its full outside log.

First consider m independent coordinates \(t_i\), integral outside S, and \(g=\sum_i a_i t_i\) with fixed nonzero rational coefficients. Assume all \(t_i,g\) nonzero. For \(m\ge2\), at each place of positive loss replace a largest coordinate form by g, using all coordinate forms elsewhere. These are bases. There are finitely many choices. Apply (7) with just the outside coordinate basis, clearing denominators by a common S-unit, for example the product of the individual denominators. This changes neither the S-product nor outside orders and gives \(\log H\le \sum h(t_i)\). The log S-product before the replacements is \(\sum_i\sum_{p\notin S}v_p(t_i)\log p\) by the product formula. Subtracting the outside orders in (7) proves
\[
 \sum_{v\in S}\left(\log\frac{\max_i |t_i|_v}{|g|_v}\right)^+
 \le\sum_i c_S^{[m-1]}(t_i)+\eta\sum_i h(t_i)+O(1)                 \tag{9}
\]
off computable proper rational linear subspaces. For \(m=1\) this holds everywhere with an effective coefficient-dependent constant.

To account for all exceptions without repeating charges, recurse on rational linear subspaces W of the y-space, starting with the whole space. Discard W if a nonempty subsum vanishes identically. Write \(f_i\) for its coordinate forms. Partition the indices by the following procedure in \(W^*\).

* Begin with \(U=\langle F\rangle\).
* Among the unused indices choose a minimal nonempty set J whose span of forms meets U nontrivially. Such a set exists because the sum of all unused forms lies in U and is nonzero as long as any remain.
* Choose a nonzero \(g\in U\cap\operatorname{span}\{f_i:i\in J\}\). The forms in J are independent since otherwise a redundant form could be removed. Every coefficient of g in them is nonzero by minimality. Enlarge U by these forms and mark J used.

For each block J, (9) applies to its coordinates \(t_i=f_i(y)\) off proper subspaces of W since the coordinate map to the block is surjective. Include \(g=0\) among the exceptions. At each v, \(|g|_v\) is bounded by a fixed multiple of the maximum of \(|F|_v\) and the magnitudes of all earlier coordinates. Thus adjoining the block increases the log of this running maximum by at most the positive local loss in (9) plus a fixed constant. Sum over the blocks and places. The blocks are disjoint and \(m\le d\), so this proves (8) on W off the exceptions. Continue on those proper subspaces, decreasing dimension strictly. This accounts for every admissible point and proves (8).

The same block argument with the classical S-adic Subspace Theorem gives an unconditional version with each truncated charge replaced by the full outside log and with an ineffective constant.

## Use and limits

This gives a conditional route to **actual equations** for the exceptional rational linear subspaces, even when the dimension is greater than two. A count of exceptional scales would not by itself give those equations. To deduce an effective last exceptional scale in a particular application one still has to handle the solutions inside the computed spaces. Nor does this argument apply a fixed-dimension estimate with constants uniform in a growing list of forms. The new ingredient beyond [the one-free-summand argument](../height/ONE_FREE.md) is to differentiate a full tuple at a point, then work with the resulting longer tuple as a new input.
