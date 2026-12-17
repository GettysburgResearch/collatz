# Removing an extra parameter of negligible height

**Proposed written result.** Assume the rational-point Vojta inequality in [Triples](TRIPLES.md). Let five dates \(0<n_0<\dots<n_4=N\) be comparable to N on trajectories of distinct states. The odd launch X may vary with \(\log_2 X=o(N)\). Suppose the normalized coordinates
\[
                  Y_i=2^{A_{n_i}}x_{n_i}/(3^{n_i}X)
\]
are generic in the plane for each pair. Let \(\theta\) be any fixed-length list of rational numbers varying with the tuples, with log height \(o(N)\). On the irreducible locus where \((\theta,Y_0,\ldots,Y_4)\) is generic suppose the relative dimension over the parameter locus is one.

Then the primes occurring exactly once across the five offsets have total binary log weight \(\gg N\). That is, (1) of [FiveCurves](FIVECURVES.md) is impossible. In particular on any remaining two-dimensional locus of the five coordinates which is generic for a proposed violation, every rational function of the coordinates having height \(o(N)\) must be constant.

This strengthens the single-curve step when some coefficients move. We give the details because the three uses of the parameter field have different roles.

## 1. A line over the parameter field

Let B be the closure of the parameter values. Write K for the algebraic closure of \(\mathbb Q(B)\) inside the full function field of the locus. As in [SmallCluster §2](../words/SMALLCLUSTER.md), K is a finite extension of the base field. Each of its elements specializes to rational values of height \(o(N)\) along the sequence by the height bound for polynomial roots. Incorporate finitely many generators in the base. Over K the generic curve is geometrically integral. We use binary logs throughout, \(\gamma=\log_2 3\).

Let P be the reduced union of the poles of all five coordinates on the smooth proper generic curve. Its truncated count outside two, three and infinity is \(o(N)\), since every finite denominator is supported there or on primes of X. More precisely take smooth projective models and a resolution as in [Moving](../states/MOVING.md) with the coordinate maps extended. Any extra vertical components over the base have height \(o(N)\) by the base hypersurface comparison there. Away from fixed primes of bad reduction, a reduction meeting a horizontal component of P maps to infinity in at least one coordinate. The moving-parameter argument of that note gives genus zero and \(\deg P\le2\).

For genus zero, divisors on the smooth total space with the same degree on the generic fiber have heights differing by \(o(N)\) on the sequence. Their difference is linearly trivial on the generic fiber, by Riemann–Roch for degree zero and genus zero. Extend a rational trivialization, and compare its vertical zeros and poles to pullbacks of fixed hypersurfaces on the base. In particular the generic degree of the canonical divisor is \(-2\). For any fixed resolution used below the pullback of the original product polarization is big, with height \(O(N)\). All proper closed exceptions in Vojta for a fixed error are avoided eventually by genericity.

Let E be the reduced zeros of \(Y_4\) outside P, and put \(b=\deg Y_4\) on the generic fiber. The local height of E at two is at least \(A_N/b-o(N)\). In fact the pullback of zero has local height \(A_N\) up to a bounded error. Any of its components on P contributes only \(O(1)\) there since the corresponding coordinate takes a two-adically integral value. Vertical contributions are \(o(N)\), and every remaining multiplicity is at most b. Use the reduced boundary \(P+E\) in Vojta. If P had degree two the log canonical height would be \(h_E+o(N)\), but the count is at most \(h_E-A_N/b+o(N)\), an impossibility. Thus the pole is unique and rational over K.

Move the pole to infinity in a parameter t on the line over K. We now have \(Y_i=P_i(t)\), with polynomials over K and t rational on the sampled points. Then
\[
           H=h(t)=\gamma N/b+o(N).
\]
Indeed the height of \(Y_4\) is \(\gamma N+o(N)\), and heights of all fixed coefficients are negligible. Outside two and three the total denominator weight of t with multiplicity is \(o(N)\), by the pole-height comparison with the polynomial \(P_4\) or the leading coefficient test.

The two-adic and real log absolute values of t are bounded above by \(o(N)\), by the leading term of \(P_4\) if they grow. At two, t must approach one root of \(P_4\) to positive order on the scale N. The roots have bounded degree and height \(o(N)\) after specialization. Distinct roots therefore have two-adic separation of log size at worst \(-o(N)\), using the nonzero discriminants of the reduced factors. For the approached root of multiplicity m, the order of proximity is \(A_N/m+o(N)\). The same count with \(P+E\) now yields
\[
                            A_N/m\le H+o(N),
\]
since the log canonical height is \(h_E-H+o(N)\). Thus \(m\ge b/\gamma>b/2\). After taking a subsequence fixing the irreducible factor, this root must be rational over K, as any distinct conjugate would have the same multiplicity. Translate it to zero. All the \(P_i\) vanish there since their sampled two-orders are \(\gg N\), whereas any nonzero constant coefficient would have height \(o(N)\).

## 2. Orders and the moving factors

Use \(d_i,m_i,e_i\) as in FiveCurves, and let \(k=\lim v_2(t)/H\), taking a subsequence. As before
\[
    n_i/N\to d_i/b,\qquad A_{n_i}/H\to k m_i,\qquad
    1/\gamma\le k\le1,\qquad k m_i\ge d_i/\gamma .
\]
In particular degrees and orders are nondecreasing. We still have, for \(i<j\),
\[
      k e_j+(1-k)m_i\le(1-1/\gamma)(d_j-d_i).                   \tag{1}
\]
Here are the details for moving coefficients. After translation, \(\log|t|=o(N)\) at the real place, since \(1<Y_4\ll1\) and \(P_4(0)=0\). If \(Y_j-Y_i\) is exponentially small on scale N, t must approach a nonzero root of \(P_j-P_i\) to that scale. Its multiplicity is at most \(d_j-m_i\). The roots are separated up to log error \(o(N)\), as at two. On the t-line use the boundary at zero, infinity and all roots of the corresponding irreducible factor over K. With that factor of degree f, the log canonical height is \(fH+o(N)\). The zero costs at most \((1-k)H+o(N)\), infinity costs \(o(N)\), and the count on the factor is at most \(fH\) less the real proximity to the approached root, up to \(o(N)\). Thus the real proximity is at most \((1-k)H+o(N)\). In all cases this gives
\[
        -\log(Y_j-Y_i)\le(d_j-m_i)(1-k)H+o(N).
\]
Using the lower bound from the positive trajectory, as in [SmallCluster §4](../words/SMALLCLUSTER.md), yields (1). Consequently \(e_j\le0.4(d_j-d_i)\) by FiveCurves §1.

For a proposed violation, form the product F of the monic irreducible factors of multiplicity one in the product of the \(M_i=1-P_i\) over K. The moving factor argument in SmallCluster §3 applies with the single change that the t-zero may now cost \((1-k)H+o(N)\). Indeed all bad coefficients, resultants and discriminants have negligible height. At other primes an order-one contact gives a prime occurring exactly once across the five offsets. If \(f=\deg F\), the count with boundary zero, infinity and the roots of F thus gives
\[
                     fH\le(1-k)H+fH/2+o(N).
\]
Since \(k>1/2\), we must have \(f=0\). Thus every geometric root of the product has multiplicity at least two.

## 3. Specializing again

For each sampled tuple, specialize the coefficients of the five polynomials to rational numbers using the parameter values, and then evaluate at \(T=2^s\) for a new large integer s. For a given pair the image curves of the specialized polynomials have an infinite subsequence of distinct curves. Otherwise the original pair would lie on a fixed finite union of plane curves, contrary to the genericity hypothesis. We can do this successively for every pair. Root multiplicities and shared root counts are unchanged outside a fixed proper closed subset of the base, by the same discriminant and resultant exclusions. Thus [Uniform §2](UNIFORM.md) gives (4) of FiveCurves, now even without the error since the degrees are fixed.

It remains to account for possible ties among orders in FiveCurves §2. If \(m_i=m_j\) for \(i<j\), (1) gives \(d_i=d_j=m_i=m_j\) and \(k=1\). Indeed \(e_j\ge d_j-d_i\) and \(k>1-1/\gamma\). Thus labels tied for the first order are monomials. If all five tie, then all are distinct monomials of the same degree, so their label roots are disjoint and simple, contrary to the multiplicity condition. Otherwise only earlier labels can tie for first order. Their leading coefficients cannot sum to zero because their values at the sampled t are all positive. Hence the logarithmic derivative there still has order exactly \(m_0-1\) at zero. The proofs of FiveCurves §§3–4 now give the contradiction.

As an example of the small-function consequence, take three dates \(i<j<l\) among the five, with \(A_l-A_i=o(N)\). The function
\[
      \frac{Y_j-Y_i}{Y_l-Y_i}
                =\frac{3^{l-j} C_{i,j}}{C_{i,l}}
\]
has height \(o(N)\), since both interval offsets do. If a violation were generic in dimension two, this ratio would be constant. Its three-order is \(l-j\) and the two-order of one minus the ratio is \(A_j-A_i\). Thus the whole date span \(l-i\) is bounded in this case.

## 4. Two small states suffice

Assume also the arithmetic input of [UnitClosure](../words/UNITCLOSURE.md). With the same five comparable dates and all pairs generic in the plane, suppose two of the states have log size \(o(N)\). Then the simple primes have log weight \(\gg N\), **with no restriction on the dimension**. In particular if this conclusion fails, along any sequence of violations with weight \(o(N)\), even the second smallest of the five state log sizes is bounded below by a positive multiple of N.

Indeed [Fold](FOLD.md) proves the result in dimension at least three. Restrict to a generic sequence in dimension two, write \(H_*=\gamma N\), and take limits \(L_i=n_i/N\) in the asymptotic sense. Let the two small states have labels i and j. If \(u L_i=v L_j\) for positive integers u and v, then \(Y_i^u/Y_j^v\) has height \(o(H_*)\). In fact the powers of two and three cancel to this precision since \(A_{n_h}=\gamma n_h+o(H_*)\) at both labels. The ratio is nonconstant by pair genericity. Taking it as the extra parameter gives relative dimension one, already excluded.

Otherwise the two units \(2^{A_{n_h}}/3^{n_h}\), \(h=i,j\), have rationally independent limiting two-orders \(L_i,L_j\), opposite to their normalized logs at three in the sense of UnitClosure. Their heights are \(O(H_*)\). Over the field of rational sequences of height \(o(H_*)\) each differs from its \(Y_h\) by a factor in that field. Every other coordinate is algebraic over these two and the small field, since the pair is a transcendence basis of the original locus. One may pass to an ultrafilter as in UnitClosure. Its conclusion writes every coordinate as a Laurent polynomial over the small field in common rational unit variables after clearing fixed fractional powers.

Every nonzero difference \(Y_l-Y_h\) is therefore a finite sum \(\sum c_j W_j\) of distinct unit monomials with nonzero rational coefficients of log height \(o(H_*)\). The real log absolute values of the monomials are \(o(H_*)\), and their limiting two-orders are distinct. The difference has real log absolute value \(o(H_*)\) as well. For a single monomial this is immediate. Otherwise, exponential smallness would contradict rational EffectiveSubspace from [Simplex §1](../words/SIMPLEX.md). Use the vector of monomials, all coordinate forms at two and three, and at infinity replace one coordinate by the sum. The unnormalized product is exponentially small by the unit property. The vector height is \(\asymp H_*\) by the distinct limiting two-orders and the bounded number of fixed monomials. The resulting linear dependence of log coefficient height \(o(H_*)\) is impossible, since its unique term of least two-order cannot cancel.

Thus all consecutive real gaps have negative log \(o(N)\), contradicting [FiveCurves §5](FIVECURVES.md). This proves the assertion.
