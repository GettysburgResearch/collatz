# Physical Collatz restarts on large smooth progressions and prescribed parity cylinders

**Source-qualified written theorem.** Let \(S\) be any fixed finite set of primes containing 2 and 3. Write \(a_{S'}=\prod_{p\notin S}p^{v_p(a)}\). Fix \(C>0\) and \(0<\epsilon<1\). Consider, uniformly as \(V\to\infty\), all sources
\[
 x=av+r,\quad a\ \text{odd},\quad 1\le a\le V^C,\quad
 a_{S'}\le V^{1-\epsilon},\quad 0\le r<a,\quad V\le v<2V.             \tag{1}
\]
Use either all integer parameters \(v\) or only prime parameters, with uniform probability on that set. For every fixed binary mark \(f\) invariant on edges of the shortcut map \(T\) above a fixed barrier, with ordinary lower octave density \(d_-(f)>0\),
\[
  \liminf_{V\to\infty}\inf_{a,r}\Pr(f(av+r)=1)
                 \ \ge c_{C,\epsilon,S}\,d_-(f),\qquad c_{C,\epsilon,S}>0. \tag{2}
\]
In particular the smooth factor can be as large as any fixed power of the number of sampled cofactors. For every positive target \(y\le V^\xi\) with \(3\nmid y\), at least a fraction \(c/y\) of each parameter population has first entry into \([1,y]\) precisely at \(y\), at a date \(j\) satisfying
\[
 |j-\nu^{-1}\log(x/y)|+|Q_j(x)-j/2|\le K\sqrt{\log V},\qquad
 \nu=\log2-\tfrac12\log3.                                               \tag{3}
\]
Here \(Q_j\) counts odd departures, and \(c,\xi,K>0\) and the common large-\(V\) onset in (3) depend on \(C,\epsilon,S\) only. Equations (2)–(3) concern genuine positive integer orbits. The Subspace Theorem input makes our onset ineffective.

## The terminal fibres

Put \(L=\log V\), \(\beta=\epsilon/10\), \(X_0=aV\). For a fixed large \(R\) to be chosen set
\[
 t=\lfloor(\log X_0-\beta L)/\nu\rfloor,\quad
 k_*=\lfloor t/2-R\sqrt L\rfloor,\quad \alpha_*=3^{k_*}/2^t,\quad
 Y=\alpha_*X_0=V^{\beta+o(1)}.
\]
On a full terminal cell \(I_b=\{v:b\le\alpha_*(av+r)<b+1\}\) the real length is
\(M=(a\alpha_*)^{-1}=V/Y=V^{1-\beta+o(1)}\). All integers \(Y+2\le b<2Y-2\) give such cells wholly inside the parameter octave. The normalized starting shift \(\alpha_*r<Y/V=o(1)\). The cells omitted at the ends together contain \(O(M)\) parameters. Each full cell contains \((1+o(1))M/L\) primes uniformly. If its length exceeds the upper end of the short-interval theorem, subdivide into intervals of equal lengths between \(V^{0.8}\) and \(2V^{0.8}\). These lie strictly inside its range. [Guth and Maynard, Corollary 1.3 and §13.2](https://doi.org/10.4007/annals.2026.203.2.6)

The new ingredient is the following comparison for all preassigned grid tests. Suppose \(L/5\le s\le t,\ |k-s/2|\le3R\sqrt L/4,\ h\le c_0\min(L,t-s)\) are nonnegative integers. Put
\[
 P=2^h,\quad \alpha=3^k/2^s,\quad A=a\alpha,\quad z(v)=\lfloor A v+\alpha r\rfloor .
\]
For any \(F\subset\mathbb Z/P\mathbb Z\) of uniform mass \(w\), and either parameter population restricted to any full \(I_b\),
\[
   \Pr(z(v)\bmod P\in F\mid I_b)\le K_0 w+O_{R,B}(L^{-B})             \tag{4}
\]
for each fixed \(B\). Constants \(c_0,K_0\) may depend on \(C,\epsilon,S\) and can be chosen independently of \(R\). All comparisons below hold for sufficiently large \(V\), uniformly in all listed parameters with fixed \(R\).

## The two-dimensional arithmetic estimate

Take \(\zeta=\epsilon/1000\), \(\eta=1-\epsilon/2\), \(\delta_0=1/10\), and \(c_0>0\) so small that \(c_0\log2<\min(\zeta,\nu/2)\). If \(A\ge V^{-\delta_0}\), then, uniformly for integers \(1\le m\le V^{4\zeta}\),
\[
                       \|m A/P\|\ge V^{-\eta}.                         \tag{5}
\]
Here \(\|\cdot\|\) denotes distance to an integer. Indeed the nearest integer \(u=0\) already gives (5), since \(mA/P\ge V^{-\delta_0-\zeta}\). Otherwise \(1\le u\le2mA/P\). Suppose the inequality fails and set
\[
       X=m a3^k,\qquad Z=u2^{s+h}.
\]
Use the two forms \(X-Z,Z\) at infinity and the coordinate forms \(X,Z\) at all \(p\in S\). They are independent at each place, and their local product is at most
\[
 |X-Z| Z\,\frac{a_{S'}}{a3^k2^{s+h}}
  =\|m A/P\|\,\frac{Z a_{S'}}{a3^k}
  \le 2m a_{S'}\|m A/P\|
  \le 2V^{1-\epsilon+4\zeta-\eta}.                                    \tag{6}
\]
The exponent is strictly negative. The sup height is \(V^{O_C(1)}\), uniformly for these dates and grades. Schlickewei's rational \(S\)-adic Subspace Theorem puts all violating large vectors on finitely many rational lines. If a primitive-vector formulation is used, division by the gcd \(G\) divides the product by \((G\prod_{p\in S}|G|_p)^2\ge1\) and decreases the height. Bounded normalized heights give only finitely many more lines. Every line with both coordinates nonzero has a fixed 2-adic valuation for their quotient, whereas
\[
 v_2(X/Z)=v_2(m)-v_2(u)-s-h\le 4\zeta L/\log2-L/5\longrightarrow-\infty
\]
because \(a\) is odd. This proves (5), including when the nearest integer varies by a power of \(V\). [Evertse, *On the quantitative Subspace Theorem*, qualitative equation (2.2), printed p. 5, and quantitative Theorem 2.1](https://pub.math.leidenuniv.nl/~evertsejh/08-subspace.pdf)

For every integer \(q\le V^\zeta\), count the multiples \(v=q n\) in the true parameter fibre passing the grid test. For \(A\ge V^{-\delta_0}\) apply Erdős–Turán to \(\{(Aqn+\alpha r)/P\}\) at frequencies \(1\le j\le\lfloor V^{3\zeta}\rfloor\). By (5) the absolute value of each geometric sum is \(O(V^\eta)\), uniformly in its endpoints and its translated phase. The union of the successful cells \([i/P,(i+1)/P)\) consists of at most \(P\) intervals. Relative to \(M/q\) its discrepancy is
\[
 O\!\left(P(V^{-3\zeta}+\log V\cdot qV^\eta/M+q/M)\right)=O(V^{-\kappa})
\]
for some fixed \(\kappa>0\) because \(\eta+\beta+2\zeta<1\). This is the one use of the \(S'\)-part restriction.

For \(A<V^{-\delta_0}\) the continuous image of the fibre is a real interval of length
\[
 W=AM=\alpha/\alpha_*,\qquad \log W\ge\nu(t-s)+(R\log3/4)\sqrt L-O(1).
\]
Its success proportion differs from \(w\) by \(O(P/W)\) by deleting partial end periods. The preimage of all successful unit subintervals has at most \(O(W+1)\) components. Counting multiples of \(q\) separately in each, the additional relative error is \(O(q(A+1/M))\). Altogether in both regimes the count on multiples of every \(q\le V^\zeta\) is
\[
              (M/q)(w+O(e^{-\gamma_R\sqrt L}))+O(1)                   \tag{7}
\]
with a fixed positive \(\gamma_R\).

For integers take \(q=1\). For primes use the exact Selberg weights in [the prime-square fibre proof, §2](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md), at level \(D=\lfloor V^{\zeta/3}\rfloor\), so every \([d,e]\le V^\zeta\). They have \(|\lambda_d|\ll L\), \(\sum_{d,e\le D}1/[d,e]\ll L^3\), and the signed main quadratic form is \(1/H_D\ll_\epsilon 1/L\). Expanding their nonnegative majorant and using (7) yields
\[
   wM/H_D+O(ML^5 e^{-\gamma_R\sqrt L}+D^2L^2).
\]
The two errors are \(O_{B,R}(M L^{-B-1})\) for every fixed \(B\). Divide by the full-cell prime count to obtain (4). In particular the error from arbitrary residue sets or sieve weights is paid before any grade is selected.

## Actual paths through the deterministic date

The induction in [the prime-square fibre proof, §§3–4](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) now applies, with (4) as its prospective-binary-test input. Here are details of the substitutions. The initial \(s_0=\lfloor L/4\rfloor\) bits of \(av+r\) are fair up to a bounded likelihood ratio on each cell. Indeed \(a\) is odd, so multiplication and shift permute the residue classes, and the interval length greatly exceeds \(2^{s_0}\). For prime parameters Brun–Titchmarsh on any odd class of \(v\bmod 2^{s_0}\) gives \(O(M/(2^{s_0}L))\), since \(M/2^{s_0}\ge V^{0.7}\) for large \(V\). Initial maximal Hoeffding and intercept bounds therefore transfer in both cases.

While \(t-s>\sqrt L\), use \(h=\lfloor c_0\min(L,t-s)\rfloor\). Group candidate grades in the \((R/2)\sqrt L\) centered band into at most \(J_i=O(1+R\sqrt{L/h})\) intervals of width \(\lceil\sqrt h\rceil\), at the \(i\)-th cut. If the grade is \(k+e\) from the group's least grade \(k\), and the physical intercept \(E_s=T^s(x)-3^{Q_s(x)}x/2^s\le L^{D_0}\), the state is exactly a member of
\[
  3^e\lfloor 3^k x/2^s\rfloor+d,\quad 0\le e\le\lceil\sqrt h\rceil,\quad
  0\le d\le3^{\lceil\sqrt h\rceil}+L^{D_0}+1\le\exp(3\sqrt h).
\]
The last bound holds uniformly since \(h\gg_{c_0}\sqrt L\). The [whole-family subGaussian grade estimate](SUBGAUSSIAN_GRADE_SCAN.md) and (4) pay the Haar bad mass \(O(\exp(-cB_i^2))\) for each group, plus a negligible log-power. Set \(B_i=C_1\sqrt{1+\log(1/\delta)+\log(i+1)+\log(2+J_i)}\) to keep the total failure below any fixed \(\delta>0\). The total grade tolerance is
\[
 \sum_i O(B_i\sqrt h)\le C_{C,\epsilon,\delta}(1+\sqrt{\log(2+R)})\sqrt L.
\]
Indeed there are \(O_{C,c_0}(1)\) blocks before the remaining time drops below \(L\), since \(t=O_C(L)\), followed by geometric decay of \(h\). Initial and terminal costs are \(O_\delta(\sqrt L)\), the last at most \(\sqrt L\) dates deterministically. A fixed sufficiently large \(R\) closes the grade induction with bound \((R/2)\sqrt L\) through all times.

Simultaneously the [actual-intercept reset test](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md#4-the-intercept-on-the-same-fibres), at each separate prospective grade and full range of integer shifts \(0\le d\le L^{D_0}+1\), has Haar failure \(O(L^{-14})\) for fixed large \(D_0\). It restores the previous intercept bound after each of these blocks. Its Haar test is a subset of the same \(2^h\) residue grid, and the source-specific substitution is again exactly (4). The initial intercept bound follows from the fair first moment \(\mathbb E E_j=j/4\). The last \(\sqrt L\) ticks give \(E_t\le (3/2)^{\lceil\sqrt L\rceil}(L^{D_0}+1)\). The reset and grade bad events are united over all prospective groups, grades and dates before selecting an actual path. Thus for every fixed \(\delta>0\), every full \(I_b\) has fraction at least \(1-\delta\), in either parameter population, with
\[
 \max_{0\le j\le t}|Q_j(x)-j/2|\le(R/2)\sqrt L,\qquad
                       E_t(x)\le\exp(K_1\sqrt L).                      \tag{8}
\]
All intermediate true states there exceed \(\exp(\beta L-O_R(\sqrt L))\), by the positive main affine term. Formula (8) applies conditionally on the *real terminal parameter cell*, without conditioning on the unknown terminal grade.

## Reading the terminal component and target

For (2)–(3) fix \(\delta=1/2\). On a good parameter put \(e=Q_t(x)-k_*\), so \(0\le e\le2R\sqrt L+2\) and the physical state is \(3^e b+d\) with \(0\le d\le3^e+\exp(K_1\sqrt L)\). This is inside \(e\le A_0\sqrt{\log Y},\,d\le\exp(A_0\sqrt{\log Y})\) with a fixed \(A_0\). By [local progression comparison, (5)](LOCAL_TERNARY_PROGRESSION_LAWS.md), at least \((p_{A_0}d_-(f)-o(1))Y\) bases \(b\in[Y,2Y)\) have every arm marked. Discarding \(O(1)\) endpoint cells leaves enough whole cells. Each supplies at least half its parameters by (8). Because the genuine initial path remains above the fixed barrier, the original mark is one for those parameters. This proves (2).

For (3) use [the target-uniform simultaneous-arm theorem, (3) and its final two sections](../explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) instead: for \(3\nmid y\le Y^\lambda\) at least \(c_{A_0}Y/y\) bases have the complete rectangle fused and delivered to \(y\), with the central grade, shortcut clock, and first-entry control proved there. Choose fixed \(0<\xi<\beta\lambda/2\). The initial part of every path counted in (8) stays above \(y\). The remaining steps from the selected rectangle to \(y\) give precisely (3), since \(\log Y=\log X_0-\nu t+O_R(\sqrt L)\), \(\log x=\log X_0+O(1)\), and \(\log X_0=O_C(L)\). The selected base count tends uniformly to infinity, so deletion of the end cells costs a vanishing relative fraction even at the largest allowed \(y\). This proves (3) for both parameter populations.

For completeness there is also uniform upper absolute continuity at zero on these fixed marks. Let \(d_+(f)\) be their ordinary upper octave density. For each fixed \(\delta>0\), (8) removes at most a \(\delta+o(1)\) fraction of the parameter octave. Every terminal cell carries \(O(1/Y)\) of its parameter probability. The [whole-rectangle rare-mark bound, (2)](../explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md) bounds the upper chance that any allowed arm has mark one by a function \(\omega_{A_0}(d_+(f))\) tending to zero as its argument goes to zero. Thus fixed marks with upper octave densities tending to zero have uniformly vanishing corresponding upper parameter densities, taking first \(V\to\infty\), then \(d_+(f)\to0\), then \(\delta\to0\). This order permits \(A_0=A_0(\delta,C,\epsilon,S)\) to diverge. It does not give pointwise uniformity of the onset over moving marks. Applied to the fixed marks \(1_{\{\min_{j\ge0}T^j n>B\}}\) and then \(B\to\infty\), it gives tight all-time minima on the sources (1).

## All prescribed binary cylinders with polynomially many unread cofactors

Fix \(C_1>0\), \(0\le H\le C_1\log V\) and any \(0\le u<2^H\). All starts \(n=2^H v+u\) have the prescribed first \(H\) bits of the shortcut parity code corresponding to \(u\). Their physical states at the end are exactly
\[
                  T^H(n)=3^g v+b,\qquad g=Q_H(u),\quad b=T^H(u),
                  \qquad 0\le b<3^g.                                  \tag{9}
\]
Use \(T(0)=0\). To see the strict upper bound, the negative integer \(u-2^H\) has the same first \(H\) parities and stays negative under the signed shortcut map. Its final state is \(b-3^g<0\). All physical states from \(n\) before (9) are at least \(V\). Apply (1)–(3) to the pure power \(3^g\), with \(3^g\le V^{C_1\log3}\), and to either integer or prime unread cofactors. Every such dyadic cylinder retains lower proportion at least \(c_{C_1}d_-(f)\) of the given mark and at least \(c_{C_1}/y\) of first entries at every ternary-unit \(y\le V^{\xi(C_1)}\). For the clock, add \(H\) to the central date for \(3^g v+b\) and add \(g\) to the postprefix odd count. An arbitrary prescribed grade \(g\) cannot be replaced by \(H/2\). Equivalently, parity prefixes occupying any fixed fraction strictly below one of the source's available binary scale are allowed. In particular the count still averages over a growing interval of unread cofactors.

## Resonant multipliers see the original ordinary orbit

Any extension of the diffusive conclusion (8) to **all** odd \(a\le V^C\) for every fixed \(C\), without controlling \(a_{S'}\), would settle full convergence. In fact fix \(D>1/\nu\), put \(H=\lfloor D\log V\rfloor\), and choose \(a=2^H+1,\ r=0\). It suffices to prove the weak one-time upper law
\[
             \Pr_{V\le v<2V}\!\big(Q_H(av)>H/2+cH\big)\to0
                   \quad\text{for every fixed }c>0.                   \tag{10}
\]
The time \(H\) lies strictly below the physical cut \(t\) used above for \(X_0=aV\). The first \(H\) parity bits of \(av\) agree exactly with those of \(v\).

Here are the ordinary-orbit details of this obstruction. Write \(m(v)\) for its all-time minimum and \(\tau(v)\) for its first date. These minima are tight and \(\tau(v)/\log V\to1/\nu\) in octave probability. Also \(Q_\tau(v)=\tau/2+o_{\Pr}(\log V)\). For the last fact, on the unrepeated prefix strictly before its minimum the accumulated log correction is bounded by \(\sum_{i\le\tau}\log(1+1/(3i))=O(\log(1+\tau))\), by distinct positive heights. Take logs of the physical product at \(\tau\), use tight \(\log m(v)\), and substitute the date law. [Leen, *Brownian motion in Collatz orbits*, v2, Theorem 1](https://doi.org/10.5281/zenodo.23269488)

If some positive source misses one, the nonstandard sector has positive lower octave density by the positive precursor floor at any ternary-unit state of such an orbit. On positive mass one may therefore assume in addition \(m(v)\) lies in a fixed finite set of nonstandard states. For each such state \(m\), every odd iterate is at least 3, and positivity gives
\[
        1\le T^i(m)\le m2^{-i}(10/3)^{Q_i(m)},\qquad
        Q_i(m)\ge i\,\frac{\log2}{\log(10/3)}-O_m(1).
\]
The displayed proportion exceeds \(1/2\). As \(H-\tau\) is a positive fixed fraction of \(H\) in probability, adding this estimate to the preminimum grade contradicts (10) for some \(c>0\). In the other direction, under full convergence almost all ordinary starts have reached the \(1,2\) cycle by \(\tau=(1/\nu+o_\Pr(1))\log V\), and its exact alternating grade proves (10). Thus (10) is an equivalent ordinary boundary test. The proven result (5) cannot certify it: \(v_p(2^H+1)=O_p(\log(2+H))\) for each fixed prime \(p\) by the elementary lifting-the-exponent identity (or the valuation of \(2^{2H}-1\)). Consequently \((2^H+1)_{S'}=2^{H-o(H)}\), far beyond (1). No positive mass on a growing cofactor cylinder decides its individual boundary point.

The universally quantified extension of (8) to *every* odd multiplier is in fact false, independent of positive Collatz. As the coordinator observed, take \(a=2^H-1\) instead. Then its first \(H\) bits coincide with those of the signed input \(-v\). All those signed states are strictly negative, and their absolute values obey \(S(w)=w/2\) for even \(w\) and \((3w-1)/2\) for odd \(w\). Hence
\[
  1\le S^H(v)\le 2^{-H}3^{Q_H(-v)}v,\qquad
  Q_H(av)/H\ge \frac{\log2}{\log3}-\frac{\log(2V)}{H\log3}.
\]
For the same fixed \(D>1/\nu\), the last expression exceeds \(1/2\) by a fixed amount for every parameter at all sufficiently large \(V\). It is specifically the **plus** sign in (10) that probes the positive-integer conjecture.

**Source and priority scope.** The first source-specific step here is (5) for large affine slopes with a bounded rough part. The low-slope monotone count, whole-family Haar scan, physical grade induction, intercept reset, prime majorant and terminal fusion/target supply are the linked earlier arguments. The prior [Paper 87](https://rstation.ai/problems/collatz/papers/87), in particular (23), uses a fixed-term \(S\)-unit small-sum estimate in long excursions; it does not assert (4) or the large-modulus physical transfer above. [PR215's arithmetic progression floor](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) and our [small-modulus local comparison](LOCAL_TERNARY_PROGRESSION_LAWS.md) remain stronger in their range for equality of whole state laws. No Lean verification of these analytic assertions is claimed.
