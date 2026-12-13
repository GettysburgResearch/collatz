# How often a cycle near fourfold spread must divide by eight

**PROPOSED written theorem with integer checks.** Consider distinct primitive positive odd cycles with minimum \(s\to\infty\), least odd period \(p\), and
\[
             2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1.
\]
Suppose that \(\#\{i:x_i\ge 4s\}=o(p)\). This also covers the hypothesis that only \(o(p)\) visits exceed \((4+o(1))s\). Let \(f=\#\{i:a_i=3\}/p\) and \(d=\log p/\log s\). Then
\[
 \boxed{\quad d\le \min\{0.3231+2.9 f,\quad 0.5913-1.41 f\}+o(1).\quad}       \tag{1}
\]
If \(f=o(1)\), the estimate improves to \(d\le 0.32+o(1)\). Here and below the principal arithmetic input is the classical rational Subspace Theorem at the places \(\infty,2,3\).

**Source-qualified corollary.** With the additional external input \(\mu(\log_2 3)\le3\) as stated by [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11), one necessarily has
\[
           \liminf f>1/300,\qquad \limsup f<0.183.                    \tag{2}
\]
Indeed for \(A=\sum_i a_i\), multiplication gives \(0<A/p-\log_2 3\le1/s\), so \(d\ge1/3-o(1)\). The external result was not independently checked here. Within \([s,4s)\) a valuation three starts at \(x_i\ge(8s-1)/3\) and returns below \(1.5s\). Larger valuations are impossible there. The conclusion allows a positive density of these returns and leaves unrestricted excursions open.

### Method and prior work

* [PR 234, Fourfold](https://github.com/GettysburgResearch/collatz/blob/a2a9f86386104868e86467ff9da79f3a6c3ed86f/research/integer-fibres-20261212/cycles/Fourfold.md) gives \(0.3325\) in the sparse-valuation case. We use its recursion on arbitrary restricted alphabets, folding and two return words.
* [PR 229, Directions](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/DIRECTIONS.md) uses four Fourier segments with a weighted zero difference. We use its arithmetic separation mechanism with a different length ratio, supplied below.
* Here the weight of a signed difference is the **square of its actual multiplicity in an arbitrary block alphabet**. The fourth Fourier moment of these weights satisfies a hereditary ninth-power bound. Applied to the legal transitions in all sixteen bit tracks, this gives both the exponent improvement and the two frequency bounds. This estimate counts launches with their real restrictions. It does not require independence of different launches or of the two prime directions.

## 1. A hereditary fourth-moment estimate

All logs are binary unless a base is given. On a block of \(h\) dates fix positive integer windings \(b_i\) and \(B_i=\sum_{j<i}b_j\) starting at zero in the block. For signed vectors define
\[
       C(d)=\sum_{0\le i<h}3^{h-1-i}2^{B_i}d_i
                     \pmod {3^h}.
\]
On \(\{-1,0,1\}^h\) this is a bijection by successive reductions at three, starting from the last digit. For any nonempty \(B\subseteq\{0,1\}^h\), let \(F_B(C(d))=\#\{(x,y)\in B^2:x-y=d\}\). Thus \(F_B\) is also the group autocorrelation of the indicator of the embedded set. Write
\[
 \mathcal E(B)=\sum_{z_1+z_2+z_3+z_4=0}\prod_{j=1}^4 F_B(z_j)^2
                              \le |B|^9 .                         \tag{3}
\]
To prove the inequality, work with unnormalized Fourier transforms on a finite cyclic group, using normalized counting on its dual. For a function \(V\), write \(N(V)=\|\widehat V\|_4\). For two embedded sets \(D,E\) write \(F_{DE}=1_D*1_{-E}\), \(F_D=F_{DD}\). We need
\[
    N(F_D F_E),\quad N(F_{DE}^2)
                   \le\big(N(F_D^2)N(F_E^2)\big)^{1/2}.            \tag{4}
\]
For the second expression, \(|\widehat{F_{DE}}|=(\widehat F_D\widehat F_E)^{1/2}\). Apply Cauchy to the normalized convolution giving the transform of the square, then to the fourth powers. For the first expression, put \(g=\widehat F_D\), \(h'=\widehat F_E\), both nonnegative and even. The fourth power of the \(L^4\) norm of their normalized convolution equals
\[
  \mathbb E_{v_2,v_3,v_4}
    \left(\mathbb E_x\prod_{i=1}^4g(x+v_i)\right)
    \left(\mathbb E_y\prod_{i=1}^4h'(y-v_i)\right),\qquad v_1=0.
\]
Cauchy on the three shifts and evenness give (4).

Split \(B\) by its last bit into prefix sets \(D,E\). Put \(a=N(F_D^2)^{1/2}\), \(b=N(F_E^2)^{1/2}\) in the shorter group. In the three residue classes at the last digit, the squared weights are translates of \((F_D+F_E)^2,F_{DE}^2,F_{ED}^2\) on that group. Their \(N\) norms are bounded by \(u=(a+b)^2,v=ab,v\), respectively, by (4) and the triangle inequality. The four residues must sum to zero modulo three. For any fixed choice of them, the remaining congruence on the shorter group has a fixed target, so Fourier inversion and Hölder bound its mass by the product of the four norms. Enumerating the residues gives
\[
          \mathcal E(B)\le u^4+12u^2v^2+8uv^3+6v^4.
\]
By induction \(a\le |D|^{9/8}\), \(b\le |E|^{9/8}\), since \(N(F_D^2)^4=\mathcal E(D)\) by symmetry. The empty and length-zero cases are immediate. Assuming \(|D|\ge|E|\), divide by \(|D|^9\) and put \(t=(|E|/|D|)^{1/8}\). The required polynomial inequality is
\[
 P(t)=(1+t^8)^9-(1+t^9)^8-12(1+t^9)^4 t^{18}
                      -8(1+t^9)^2t^{27}-6t^{36}\ge0 .
\]
The coefficients of \((1+x)^{72} P(1/(1+x))\) through degree 64 are positive and the higher ones vanish, checked by integer binomial sums in [check_frequencies.py](check_frequencies.py). This proves (3).

## 2. A counting inequality for common calendars

Set \(\gamma=\log_2 3\), \(N=\lfloor\log_3 s\rfloor\). On an interval \(I\) of \(LN\) dates take a family of \(M\) paths, with distinct integer states at each date including the final output, all in \([-8s,8s]\). Each path has one bit \(w_i\) per departure. Require for every pair of paths
\[
       2^{b_i}(X_{i+1}-Y_{i+1})=3(X_i-Y_i)+w_i(X)-w_i(Y),          \tag{5}
\]
where the common \(b_i\in\{1,2\}\) have sum \(\gamma |J|+O(1)\) on every subinterval \(J\) with an absolute discrepancy bound. Partition dates into blocks of size at most \(\sqrt{N}\), each with an arbitrary nonempty allowable alphabet \(B\). Charge \(u=\log |B|\), \(e=\log\mathcal E(B)\) on the first date of each block and zero on the others, and denote date averages by bars.

For every \(\eta>0\) and sufficiently large **fixed** integer \(L\), uniformly as \(s\to\infty\),
\[
        \frac{\log M}N\le \eta+\frac45\bar u+o(1),\qquad
        \frac{\log M}N\le \eta+\frac{7\bar u+\bar e}{20}+o(1).       \tag{6}
\]
A cut inside a block can use the projected alphabet on either side. Its log size and log energy are \(O(\sqrt N)\), by (3), so any bounded number of cut blocks costs \(o(N)\).

### Separating four pieces of a past window

At date \(t\) group paths with identical bits on the next \(k=\lfloor 7N/10\rfloor\) dates. Differences \(H=X_t-Y_t\) in these groups satisfy
\[
         H=Qz,\quad Q=2^{\sum_{[t,t+k)} b_i}\asymp 3^{7N/10},
                            \qquad |z|\ll3^{3N/10}.                 \tag{7}
\]
The entire past sequence of signed differences is determined by \(H\), by (5) modulo three. On a past window \(J\) of length \(n=4\ell\), \(\ell=\lfloor N/10\rfloor\), followed by a gap \(G\) of length \(2N\le T\le C N\) up to \(t\) with C fixed, split \(J\) into four equal segments. For every block in these segments put \(V_B=F_B^2\). Let \(W_J(H)\) be the product of these weights at the actual signed differences. We claim
\[
                  \sum_{H\text{ distinct}} W_J(H)
                     \le 2^{o(N)}\prod_{B\subset J}\mathcal E(B)^{1/4}.   \tag{8}
\]

For an interval \(D\), write \(B_D\) for its winding sum, and \(C_D\) for the integer version of its carry evaluated on the signed bits. The discrepancy assumption gives \(|C_D|\ll |D|3^{|D|}\). Iteration gives
\[
         2^{B_G}Qz\equiv C_G+3^T2^{-B_J}C_J\pmod{3^{T+n}}.           \tag{9}
\]
Consider the same congruence with \(C_G\) replaced by an arbitrary \(E\) of size \(O(N3^T)\) and the final term replaced by the contribution \(3^{T+j}2^{-B}D\) of one segment. Here \(j=0,\ell,2\ell,3\ell\) counts newer dates, \(B\) is the clock on that segment and the newer dates, and \(|D|\ll N3^\ell\). For any fixed constants in the bounds, there are at most \(2^{o(N)}\) possibilities for \(D\), each with at most one \((z,E)\).

To see this, subtract any two solutions, keeping the notation. For \(D=0,z\ne0\) the integers \(2^{B_G}Qz\) and \(3^{T+n}v\) differ by \(E\), have ratio tending to one and cannot be equal by divisibility at three. The product of absolute values of the first coordinate and difference at infinity and both coordinates at two and three is \(O(N3^{3N/10-n})\). This contradicts the [rational Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1), since their heights are at most exponential in N and no fixed rational line can occur along a subsequence. If \(D=z=0\) then \(E=0\) by size.

Suppose \(0<|D|<3^{\ell-\epsilon N}\) for some fixed \(\epsilon>0\). Put
\[
 U=3^{T+j}D,\quad V=2^{B+B_G}Qz,\quad W=3^{T+n}v,\quad
                 V-U-W=2^BE .
\]
If \(z=0\) and \(j>0\), divisibility requires \(3^{T+j}\mid E\), so \(E=0\) and \(3^{n-j}\mid D\), impossible. For \(z=j=0\), size forces \(W=0\), but \(2^B\nmid D\). Thus \(z\ne0\). Also \(E\ne0\) by divisibility at three, and \(W/V\to1,U/V\to0\). Use the forms \(U,V,V-U-W\) at infinity and two, and the coordinates at three. As \(2^B\asymp3^{j+\ell}\), their product is
\[
   \ll N3^{3(T+j+\ell)+N-\epsilon N}
           3^{-(T+2(j+\ell)+7N/10)}3^{-(2T+j+n)}
       \ll N3^{-\epsilon N}.
\]
As in the two-variable application, primitive scaling cannot increase this product. A fixed additional rational relation on a subsequence would give \(2^BE\) a fixed nonzero rational ratio to \(U\), impossible since \(v_2(D)\le\log |D|<B-\epsilon\gamma N+O(1)\). This proves separation by \(3^{\ell-o(N)}\) and the list bound.

For (8), in the group of (9) use triangular weights \((1-|m|/(2R+1))_+\) for each auxiliary integer \(z,E\), with radii covering their required ranges. Their transforms after multiplication by the respective coefficients are nonnegative by interval autocorrelation. They give each allowed tuple at least a quarter of its weight. For the four segments use the measures of their contributions, summing over all words of signed differences independently with the stated block weights. The convolution at zero bounds the left of (8) up to a factor four. Fourier inversion followed by Hölder on the four transforms against the product of the auxiliary transforms gives four fourth moments, each taken to the power \(1/4\). Each moment counts solutions of the one-segment congruence, with signed total \(D\) from four copies of that segment. The list bound applies. At fixed \(D\) the newest block has a prescribed residue for the four carries modulo \(3^h\), where h is its length. Its weight is bounded by \(\mathcal E(B)\) by Fourier inversion and symmetry of \(V_B\). Removing its four chosen carries, the same argument applies to the previous block and so on. Multiplying proves (8).

### Iteration

The first inequality of (6) holds with \(\eta=2\) by counting integer states. Suppose it holds with an error \(\eta\) for all sufficiently large fixed \(L\). Consider a longer family on \(L'N\) dates with \(L'>2L\), and take any t with \(LN\) preceding dates \(I_t\) and the required k following departures. For fixed \(H\) among the ordered equal-prefix pairs, let \(m_H\) count its representations. Their first members are distinct, because the second member is recovered at t. At any block of \(I_t\), their letters belong to
\[
               \{x\in B:x-d\in B\},\qquad d=d_B(H).
\]
Apply the induction hypothesis there, on the entire \(I_t\), with these smaller alphabets. This gives
\[
       \log m_H\le (\eta+o(1))N+\frac{4}{5L}
                   \sum_{B\subset I_t}\log F_B(C(d_B(H))).
\]
For the last term use the uniform average of \(\log W_J(H)\) on all windows J as above in \(I_t\), with error \(O(N/L)+o(N)\). Indeed an interior block is covered for \(n+O(\sqrt N)\) choices, out of \(LN-O(N)\), and \(2n/N=4/5+O(1/N)\). The end margins of \(O(N)\) dates contribute \(O(N/L)\), and split blocks contribute \(O(\sqrt N)\) per window. Applying Hölder to the geometric mean, then (8), gives
\[
   N^{-1}\log\sum_H m_H\le \eta+ \tfrac1{10}\bar e(I_t)
                      +O(1/L)+o(1).
\]
Cauchy bounds \(M^2\) by the number of prefixes times \(\sum_H m_H\). Average the logarithm over t, bounding the log number of prefixes by the sum of u over the k dates up to \(O(\sqrt N)\). The two end margins give
\[
         2N^{-1}\log M
         \le \eta+\tfrac7{10}\bar u+\tfrac1{10}\bar e
                       +O(1/L+L/L')+o(1).
\]
Here \(\bar e\le9\bar u\) by (3). Choosing first L sufficiently large, then all sufficiently large fixed \(L'\), proves the first inequality with any error greater than \(\eta/2\). Iterate a finite number of times and use the last display once more, retaining the energy term. This proves (6) with arbitrary positive error.

## 3. Transition counts in the actual block alphabets

On a block of h bits take windings from a rotation word
\(b_i=\lfloor u+(i+1)\gamma\rfloor-\lfloor u+i\gamma\rfloor\). Require the bits to be nondecreasing on each winding-one edge. Let \(m(x)\) count **rises** \(01\) on winding-two edges internal to the block, and let \(B_j\) consist of all legal words with \(m(x)=j\). Define
\[
 U(v)=\sum_x v^{m(x)},\quad F_w(d)=\sum_{x-y=d}w^{m(x)+m(y)},\quad
 E(w)=\sum_{\sum_i C(d_i)=0\bmod 3^h}\prod_{i=1}^4 F_w(d_i)^2 .
\]
The sums run over legal words, using \(0^0=1\). At \(v,w>0\) we have
\[
       |B_j|^7\mathcal E(B_j)
              \le v^{-7j}w^{-16j}U(v)^7E(w).
\]
For \(j=0\) the prefactor can be omitted at zero weights. We use the following uniform rates.
\[
 \begin{array}{c|c|c}
 v&w&R\text{ in }U(v)^7E(w)\ll3^{20Rh}\\\hline
 0&0&0.3200\\
 1/40&1/10&0.3231\\
 7&3&0.5913
 \end{array}                                                       \tag{10}
\]

Here are the exact transfer and verification details for (10). For \(U(v)\) start at \((1,1)\), and update the two counts of words ending in 0 or 1 by
\[
       (l,h')\longmapsto
        \begin{cases}(l,l+h')&b=1,\\(l+h',v l+h')&b=2.\end{cases}
\]
For \(E(w)\) use columns of sixteen bits. In each of four groups a quadruple \((x,y,x',y')\) has \(x-y=x'-y'\), leaving six choices. Let \(D(a)\) be the sum of the four differences in column a. For a pair of columns \(a,c\) let \(T_1(a,c)\) be the indicator of coordinatewise nondecrease, and \(T_2(a,c)=w^{\#\{i:a_i<c_i\}}\). Start with the all-ones vector and apply
\[
          (P_b z)(c)=\max_{r\bmod3}
                   \sum_{a:D(a)\equiv r\bmod3}T_b(a,c) z(a).
\]
To justify this bound, for a prefix ending in c count the weight at any prescribed total carry residue modulo three to the prefix length. Given c, the preceding total carry residue is fixed by subtracting the contribution of c and dividing by three, or the target was impossible. Its last digit fixes \(D(a)\bmod3\), since the power of two is invertible. The displayed update thus bounds every target by induction. The sum of the final vector bounds \(E(w)\). Permutation of the four groups preserves the recursion. The implementation sorts each four-tuple of six-valued groups to index 126 coordinates, summing over **all** ordered previous columns.

For completeness set \(U_0=29\gamma-45\), \(V_0=20-12\gamma\). As in PR 234, the two subintervals \([U_0,V_0)\), \([V_0,1)\) have fixed words of lengths 12 and 41. Their endpoint phases lie again in \([U_0,1)\), by translation by \(12\gamma-19\) and \(41\gamma-65\), respectively. Any phase below \(U_0\) enters in bounded time by taking twelve steps at a time. The script checks all prefix floors at both endpoints, using the left limit at each upper endpoint. For each tilt it applies the 41-step word to the all-ones vectors, obtaining positive vectors. It checks that the two maps on these vectors have componentwise growth factors bounded by \(m,e\) with
\[
              m^7 e\le 3^{20Rj}\qquad (j=12,41).
\]
The maps are monotone and positively homogeneous, so concatenation and the bounded end fragments give (10). The code uses integer matrices scaled by the respective denominators and exact rational comparisons. The transfer proof covers arbitrary block length.

## 4. Applying the bounds to cycles

Use the normalization of PR 234. Fold \(Z_i=2^{g_i}x_i\in[4s,8s)\) and set \(\phi_i=\log_2(Z_i/(4s))\). Then
\[
       b_i=\lfloor\phi_i+\gamma+\log_2(1+1/(3x_i))\rfloor,
       \quad a_i=b_i+g_{i+1}-g_i,
       \quad 2^{b_i}Z_{i+1}=3Z_i+2^{g_i}.
\]
The circular phases advance by \(\gamma+O(1/s)\) and their empirical distributions converge to the uniform law by the Fourier criterion. Indeed shifting by one date leaves the cyclic mean of every fixed exponential unchanged and multiplies it by \(\exp(2\pi i h\gamma)\) up to \(O_h(1/s)\), where \(h\ne0\) is its integer frequency. This also shows that a shrinking relative margin at four may be added to the hypothesis. The discrepancy assumption in (5) holds on intervals of any fixed multiple of N dates.

Use length \(LN\) windows starting at each of the p odd dates, wrapping if needed. Mark \(x_i\ge4s\). By averaging, all but a vanishing fraction of starts have low endpoints and \(o(N)\) marks. For any fixed \(\epsilon>0\), a positive fraction of starts also have at most \((f+\epsilon)LN\) departures of valuation three, by Markov. Separately, a positive fraction have at least \((f-\epsilon)LN\) by the same argument on the complement. Use one of these two selections as appropriate.

The cost in bits of specifying the following data is \(o(N)\).
* The windings. On intervals of length at most \(N/2\) they agree with a rotation calendar, since the cuts are separated by \(\gg3^{-N/2}\) by the difference of unequal powers of two and three. The cumulative error is nonnegative and \(O_L(N/s)\), so it can cross at most one cut, realized by a slight increase of the starting phase. The cut at zero cannot cause wrapping, since the error starts at zero. There are \(O_L(1)\) such intervals with \(O(N)\) possibilities each.
* Mark locations and their grades. The sparse locations cost \(o(N)\) by the binomial bound. Each run of r marks starts at grade zero, since the previous grade was 1 or 2 and can fall by at most one per edge. Internally the nonnegative increments \(1+g_{i+1}-g_i\) total at most \(r-1\), giving at most \(4^r\) lists.
* On unmarked dates use the bits \(w_i=2^{g_i-1}-1\), and put zero at marked dates. Cut into blocks of length at most \(\lfloor\sqrt N\rfloor\), also cutting at each mark to isolate it and at the calendar boundaries just described. Record the number of winding-two rises per unmarked block. Starting with equal blocks before these extra cuts gives \(o(N)\) blocks in total, so these records cost \(o(N)\) by concavity of the logarithm.

Take a largest common class, of size at least \(p2^{-o(N)}\). Subtract a reference trajectory from each folded sequence and divide by two. The resulting states are dyadic and are integers at the final low endpoint. Their recurrence has integer forcing equal to the bit minus the reference bit. Backwards at each step their triples are integral, so all are integers. Distinctness at every date follows from distinct odd states and unique odd parts. The state bound in (5) holds. The bit restriction and transitions of §3 hold within each unmarked block by the grade law. Indeed the winding-two rises are exactly the departures of valuation three there. The number of departures omitted by block boundaries is \(o(N)\).

Apply (6) with the corresponding \(B_j\) in each block, and only the fixed zero bit at each mark. From (10) we obtain
\[
            d\le R-\frac{7\log v+16\log w}{20\gamma}f
                              +O_{v,w}(\epsilon)+O(\eta)+o(1).
\]
Use the upper frequency selection for tilts less than one, and the lower selection for tilts greater than one. Letting the two arbitrary errors tend to zero and rounding the coefficients outwards gives (1). If \(f=o(1)\) isolate the \(o(N)\) winding-two rises as additional cuts, at cost \(o(N)\) bits, and use the zero tilts. Such a sparse window selection follows directly by averaging as for the marks. This proves the 0.32 bound.

## Checks and limits

Run `python3 -B check_frequencies.py` here. Its finite checks concern the polynomial, return words, tilted transfer rates and final inequalities. The analytic proof and cycle reduction are written mathematics. No Lean rebuild or exhaustive cycle search is part of this argument. The next missing step for the narrow-spread case is to exclude the intermediate frequency interval or bring its period exponent below one third. The estimates leave both cycles with frequent high states and divergent orbits open.
