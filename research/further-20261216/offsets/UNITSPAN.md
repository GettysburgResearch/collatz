# A necessary separation of the first date and the last clock

Assume rational-point Vojta as in [Triples](TRIPLES.md). We also use the published geometric inputs of [Kodaira §3](../words/KODAIRA.md) from §3 onwards. Take five comparable dates
\(0<n_0<\dots<n_4=N\) on distinct trajectories, with notation as in
[Diagonal §§1–2](DIAGONAL.md). Write \(H_*=\gamma N\), where \(\gamma=\log_2 3\).
Use generic sequences selected across launches as in that note, so the locus of the five coordinates \(Y_i\) contains the diagonal and \(\log X=o(N)\). We can and do strengthen that selection slightly:
\[
     \log_2 |F(Y_0,\ldots,Y_4)|=o(N)
     \quad\text{if } F\in\mathbb Q[Z_0,\ldots,Z_4]
        \text{ is nonzero on the generic diagonal}.              \tag{1}
\]
Indeed add each such polynomial to the enumeration in Diagonal §1. For each chosen launch the evaluation eventually stays within a factor two in absolute value of its nonzero limiting value at \((B_X,\dots,B_X)\). Choose the dates sufficiently late to absorb these finitely many log constants at each stage. This argument requires arbitrarily late tests at each of infinitely many launches.

Suppose the limiting normalized log weight J of the primes occurring once across all five offsets is zero. We prove two necessary conditions:
\[
      \boxed{\quad K_4-L_0\ge1/1900 .\quad}                      \tag{2}
\]
Also, the rational function field of the locus contains **at most one multiplicatively independent unit modulo constants**, where a unit means that the log radical weight of its evaluated numerator and denominator is \(o(N)\). In particular the conclusion concerns units with varying prime support. The first assertion only uses genericity and containment of the diagonal, without the rate in (1).

## 1. A single extra pair

Put \(M_i=1-Y_i\) and \(R=M_0M_1/(M_3M_4)\). The pair \((R,M_2)\) is generic in the plane. In fact its locus contains the line \((1,t)\) by the diagonal condition. Its first coordinate is strictly less than 1 at every sample, so an irreducible curve cannot contain the image. As in [Torus §3](../words/TORUS.md), count the log weight W of the union of the supports of the prime orders of R and \(M_2\). Then
\[
                        W\ge K_0+K_2+m_{04}.
\]
Use the product of the two projective lines with \(0,1,\infty\) on each. The two orders of approach to 1 at two are exactly \(A_{n_0}, A_{n_2}\) by strict increase of the clock. At infinity \(|R-1|\le 2^{o(N)}(Y_4-Y_0)\). The product of the two one-variable section lists of Torus §3 gives these gains simultaneously. All other contacts with 1 outside the support pay their own truncated counts.

For \(d=37/100\) and \(t_i=dL_i-H_i\ge0\) this gives, together with Diagonal §2,
\[
 \begin{split}
 W&\ge L_0+.63L_2+t_0+t_2-t_4,\\
 G_{ij}&\le L_j-L_i-t_i+t_j,\qquad E_{ij}\le d L_j-t_i.
 \end{split}                                                     \tag{3}
\]
Here G is the gcd weight and E the excess of the pair above its radical. At primes outside \(6X\), let \(a_i=v_q(C_{n_i})\). Then the local contributions to \(G_{ij}, E_{ij}, W\) are
\[
 g_{ij}=\min(a_i,a_j),\quad e_{ij}=(a_i+a_j-1)_+,\quad
 w={\bf1}_{\{a_2>0\text{ or }a_0+a_1\ne a_3+a_4\}} .
\]
Use g and e on primes dividing X as well. Replacing the true indicator for W by w there changes the total by \(o(1)\).

## 2. A local inequality

For \(\sum a_i\ge2\) put
\[
\begin{split}
 D(a)={}&100(9g_{01}+4g_{02}+6g_{12}+9g_{23}+9g_{34})\\
        &+100(7e_{03}+9e_{13}+2e_{14}+2e_{24}+e_{34}-5w) \\
        &-100a_0-300a_1+215a_2-592a_3+112a_4.
\end{split}
\]
Then \(D(a)\ge a_4\). Indeed g and e are superadditive and w is subadditive, so it suffices to check sums of two or three. For pairs the entries of D, with row i starting at column i, are
\[
 \begin{array}{c|rrrrr}
 0&0&0&15&8&12\\
 1&&0&15&8&12\\
 2&&&130&23&27\\
 3&&&&16&20\\
 4&&&&&224
 \end{array}
\]
For triples the minimum D for given smallest label \(0,1,2,3,4\), respectively, is \(108,124,438,632,836\). These small integer checks are reproduced in [check_unitspan.py](check_unitspan.py).

Sum against the normalized prime weights. Singletons cost \(o(1)\) by assumption. Substitution of (3) gives
\[
  1\le\operatorname{wt}D\le1900(K_4-L_0)
                    -100(25t_0+8t_1+6t_2+t_3+5t_4).
\]
This proves (2).

## 3. Two units force a torus

By [Fold](FOLD.md) and pair genericity the locus has dimension two. By [MovingFive](MOVINGFIVE.md), each rational function in its function field F having height \(o(N)\) belongs to \(\mathbb Q\). We take subsequences or an ultrafilter throughout. Suppose two units U,V in F are multiplicatively independent modulo constants. Then they are independent modulo the field of negligible-height sequences, so algebraically independent by [Kodaira §2](../words/KODAIRA.md). Alternatively apply the same logarithmic wedge argument there over \(\mathbb Q\), since ratios of log canonical sections of negligible height are constant in F.

Take a smooth proper resolution of the affine locus of
\(U,U^{-1},V,V^{-1},Y_0,\ldots,Y_4\), compactified with reduced normal crossings boundary of the coordinate poles. Here “proper resolution” means proper over the affine locus. Its logarithmic Kodaira dimension is zero. The upper bound follows by Kodaira §1 over \(\mathbb Q\) using the same negligible-height observation in F. All truncated pole counts are negligible, and the lower bound follows from \(d\log U\wedge d\log V\).

As in Kodaira §3 over \(\mathbb C\), the normalization Z of \(\mathbb G_m^2\) in F becomes a torus with its finite map an isogeny up to translation, and every \(Y_i\) is regular on that torus. Indeed the quasi-Albanese torus there is finite over the target torus and has the given function field, so is precisely this normalization after base change. The geometric locus is integral by generic rational points. Here the torus also splits over \(\mathbb Q\). To see this, choose a rational point of Z, available on the open birational image of our samples. Over \(\overline{\mathbb Q}\) the units of its coordinate ring normalized to 1 at that point form a rank-two lattice. One can descend the complex torus description to \(\overline{\mathbb Q}\) by writing down the isomorphism and inverse on the finitely many ring generators and matching coefficients, using the Nullstellensatz. The normalized U and V span a finite-index sublattice fixed by Galois. Hence the entire torsion-free lattice is fixed. Any basis gives rational coordinates \(T=(T_1,T_2)\) with
\[
                Y_i=P_i(T),\quad
                P_i\in\mathbb Q[T_1^{\pm1},T_2^{\pm1}].
\]
Each \(T_j\) is a unit since a fixed power is a monomial in U,V times a rational constant. The T-samples are generic of height \(O(N)\).

## 4. Simultaneous local estimates on this torus

We record the following consequence of the same rational-point Vojta assumption. Write \(S_T\) for two, three, infinity, and the primes in the supports of the \(T_j\). For any fixed nonzero Laurent polynomial \(P=\sum_a c_a T^a\) with distinct exponents,
\[
 \sum_{v\in S_T}\log_2
       \frac{\max_a |c_aT^a|_v}{|P(T)|_v}=o(N).                 \tag{4}
\]
The finite-place terms are nonnegative and the real term is bounded below by a fixed constant. A single monomial is immediate.

Here are the details for varying support. Use a smooth projective toric compactification of the two-dimensional torus on which the monomial map
\(T\mapsto(c_aT^a)_a\) to projective space extends. For example take a smooth complete fan refining the normal fan of the Newton polygon and the fan of the product of lines, using the walls of equality of weights also when the polygon is a segment. The pullback E of the hyperplane given by the sum of projective coordinates contains no toric stratum. In fact on any orbit the terms of minimal order restrict, after division by one of them, to distinct characters with nonzero coefficients.

Take a fixed resolution of the toric boundary and E. Write D for the reduced inverse image of the toric boundary, B for the reduced inverse image of E omitting the components of D. The pullback of \(d\log T_1\wedge d\log T_2\) has an effective divisor A as a section of \(K+D\). Every component of the pullback of E lying in D occurs in A. Its center on the original surface must be a point of just one boundary component, since E contains no toric stratum. In local coordinates the original form is a unit times \((dx/x)\wedge dy\) with y constant on that center. The residue of the pullback along the component therefore vanishes. This proves that the pullback of E is bounded by a fixed multiple of \(A+B\).

Apply Vojta with boundary \(D+B\). Contacts with D cost \(o(N)\) outside fixed places, because their primes are in \(S_T\); all other primes of \(S_T\) also cost \(o(N)\) in the truncated count. Outside \(S_T\) bound contacts with B by their full local heights. We obtain
\[
          h_A+\sum_{v\in S_T}\lambda_{B,v}\le o(N).
\]
This uses the fixed resolved model, genericity and a big height \(O(N)\) as in [SlowDates §2](../words/SLOWDATES.md). Local heights of effective divisors are bounded below up to summable constants. Hence the sum of local heights of the pullback of E over \(S_T\) is \(o(N)\). By functoriality for the projective map this is precisely (4) up to \(O(1)\).

## 5. The real terms and the diagonal

Write \(u(a),v(a),r(a)\) for the limits of \(v_2(T^a),-\gamma v_3(T^a),\log_2|T^a|\), respectively, divided by \(H_*\). They are linear forms on the exponent lattice. By (4), for each i,
\[
  \min_{a\in P_i}u(a)=K_i,\qquad
  \max_{a\in P_i}v(a)=L_i,\qquad
  \max_{a\in P_i} r(a)=0,                                     \tag{5}
\]
where membership means occurrence in the support. Also for each occurring a, the positive part of \(\log_2|T^a|_p\) summed over primes other than two and three is \(o(N)\). Indeed it suffices to sum on \(S_T\); compare that monomial to \(Y_i\) by (4), and use that its denominator outside two and three divides X. Consequently the product formula gives \(u(a)\le v(a)\) whenever \(r(a)=0\).

If r vanishes identically, apply (4) to each nonzero \(P_j-P_i\). All real gap weights vanish, contradicting [FiveCurves §5](FIVECURVES.md). Otherwise the kernel of r on the exponent lattice has rank one by (5), since every term in \(P_i\) has \(u(a)\ge K_i>0\). Choose a primitive generator a with \(u(a)>0\). The terms of real weight zero in each \(P_i\) are a nonconstant ordinary polynomial \(Q_i(T^a)\) with no constant coefficient. All remaining terms are exponentially small in N at the real place.

In fact all \(Q_i\) coincide. If two differed, their common-parameter plane image would give an irreducible curve different from the diagonal. Evaluate a defining polynomial of that curve at the corresponding pair of \(Y_i\). The result is exponentially small, since their real sizes are bounded and the error terms exponentially small. This contradicts (1). Thus the same exponent h occurs in all five real parts. By (5) we have
\[
                        K_4\le u(h)\le v(h)\le L_0,
\]
contrary to (2). This proves the unit assertion.
