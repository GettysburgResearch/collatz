# Checkpoint 15: one parameter at different degrees and exact arithmetic limits

**Status: active written research. Collatz remains open.** The first addition below concerns the same actual prime at different degrees. It resolves a relative-selection issue that the earlier independent product and common-degree polynomial theorems did not address.

## 1. One prime and a bounded different-degree power

Source: explorer B, `4f2144760211aaa6592d2450424bb146bf142f4c`, [complete proof](../../research/astra-unbounded-20261130/explorer_b/ONE_PRIME_AND_A_DIFFERENT_DEGREE_POWER.md).

For every fixed positive odd target \(y\) prime to three, there are finite constants \(J_y,c_y>0\) such that on every sufficiently large prime octave \((P,2P]\), some \(1\le j\le J_y\) has at least \(c_yP/\log P\) primes \(p\) for which **both** \(p\) and \(p^{2^j}\) first enter \([1,y]\) at \(y\). The finite degree list is chosen before all native-tail and tiny binary-mask parameters; \(J_y\) can be chosen of order the reciprocal of the ordinary first-entry density. One fixed degree therefore works on infinitely many octaves.

This is one prime parameter with two different degrees. The successful exponent may change with the octave. Neither the exact square degree nor independently prescribed destinations for the root and its square is proved. The full conditional square criterion and the parallel all-even-power criteria still need universal ordinary comparison premises.

### Relative comparison on each pair of microscopic residues

For a fixed degree \(d\), the core comparison uses
\[
v=\lfloor X2^u\rfloor,\qquad
w=\lfloor X2^{\{du\}}\rfloor,\quad u\in\mathbb R/\mathbb Z.
\]
On each of the finitely many smooth charts, put \(z=2^u\) and
\(\phi(z)=2^{-l}z^d\). Both derivatives needed below are positive and uniformly bounded above and below by degree-dependent constants.

Let \(M=2^b\), \(b=\lfloor\eta\log_2X\rfloor\). If residues \(r,s\bmod M\) have native grades within \(\delta\sqrt{\log X}\) of the same integer \(J\), put \(Z=3^JX/M\). For two fixed ordinary marks invariant above a fixed exceptional height, the normalized integral on **each** pair of residue cells is
\[
M^2\!\int_{\substack{v\equiv r\\w\equiv s\ (M)}}f(v)g(w)\,du
 =
 \int_0^1 F_Z(u)G_Z(\{du\})\,du
 +O_d(\sqrt\gamma+\delta)+o(1),
\]
where \(\eta<\gamma/100\) and \(F_Z(u)=f(\lfloor Z2^u\rfloor)\). The coordinator reconstructed the following steps, including all relative costs.

First refine either one of the two moduli by \(2^h\), with \(h=\lfloor.10\log_2X\rfloor\), and put \(A=M2^h\). Nonnegative trigonometric majorants for each grid cell have bounded total absolute Fourier coefficient sum. A nonzero curved frequency has integral \(O_d(\sqrt{A/X})\) by the second derivative; a purely linear frequency costs \(O(A/X)\). Since \(AM\sqrt{A/X}=o(1)\), every refined pair has measure \(O_d((AM)^{-1})\). After normalization by \(M^2\), the true native endpoint on either arm consequently has binary-residue domination \(O_d(2^{-h})\).

Smooth each endpoint mark over forward translates of length \(H=X^\gamma\). Counted fusion costs \(O_d(\sqrt\gamma)+o(1)\), using the just-derived domination **within that same residue pair**. All states before fusion remain above the fixed defect by the halving bound. Exact endpoint offsets are \(O(3^b)\), negligible against \(H\).

Now partition a chart into real cells of length \(h_0/X\), \(h_0=X^{\gamma/2}\). The smoothed product varies by \(o(1)\) on each cell because \(3^bh_0/H=o(1)\). To remove the two initial masks, discard cells where the derivative slope \(a=\phi'(z_0)\) has
\(\|ja\|<e_0=X^{-\gamma/8}\) for some \(j\le K_0=X^{\gamma/16}\). The slope is a smooth diffeomorphism. The discarded length is
\[
O_d(K_0e_0+K_0^2h_0/X).
\]
A single-mask fraction is \(O(1/M)\) on every full cell, so even after normalization the discarded cost is \(O(MK_0e_0+MK_0^2h_0/X)=o(1)\). Clipped chart endpoints cost \(O_d(M^2h_0/X)=o(1)\).

On each retained cell, writing \(Xz=Mk+r+\lambda\) gives the second phase
\(ak+\theta_\lambda+O_d(h_0^2/(MX))\). Rotation discrepancy is bounded by
\[
O\!\left(K_0^{-1}+\frac{M\log(2K_0)}{h_0e_0}\right)=o(1/M).
\]
The Taylor error is also \(o(1/M)\). Thus every individual residue pair fills each retained cell with proportion \((1+o(1))/M^2\), uniformly against any bounded cell-constant weight. This is the step that permits tiny chosen masks without subtracting an unrelated global error.

Finally remove smoothing in the unmasked physical integrals and compare the scales \(3^{j_r}X/M,3^{j_s}X/M\) to \(Z\). Their ratios are powers \(3^l\) with \(l\le\delta\sqrt{\log X}\). The previously sourced resonant affine counted-fusion bound gives \(O(\delta)+o(1)\) in \(L^1\). Telescoping the bounded product needs no independence of the two actual orbits. The resulting common-scale correlation is unselected.

### Choosing the degree before paying for the masks

If the mark has ordinary mean \(\rho>0\), its log-circle mean tends to \(\rho\). The doubling map preserves Haar measure. For \(J_y>16/\rho\), a second-moment calculation on
\(\sum_{i=0}^{J_y}F_Z(2^iu)\) shows that at least one \(1\le j\le J_y\) satisfies
\[
\int F_Z(u)F_Z(\{2^ju\})\,du\ge \rho^2/16.
\]
This is finite recurrence and holds for every large \(Z\), with no uniform mixing claim for arbitrary moving circle functions. The density here is the **first-entry** density when that conclusion is requested; it is not silently replaced by the full predecessor-cone density.

Let \(D=2^{J_y}\), choose a small fixed \(\beta<1/(30D)\), and use auxiliary integers
\[
t_d=dt_0+t_1,\qquad k_d=dk_0+k_1,
\]
where \(t_0\) is a central clock for one power of the prime scale, \(t_1\) is a negative auxiliary offset of order \(-\beta\log P\), and \(k_d=t_d/2-\lceil R\sqrt{\log P}\rceil\). Every actual cut \(t_d\) is positive. With
\[
\lambda_0=3^{k_0}2^{-t_0},\qquad X=3^{k_1}2^{-t_1},
\]
the physical leading base is **exactly**
\(X(\lambda_0p)^d\). Since \(1\le\lambda_0P<2\), the prime octave traverses one whole log circle, with continuous physical density bounded above and below.

Unwrapping a folded base costs only a bounded number of actual raw ticks. Its exact affine identity puts all candidate-degree endpoints in one fixed diffusive rectangle \(3^gv+h\). The per-fibre prime scan controls both actual grade and actual intercept on every retained interval of length comparable to \(P/X\), with main failure constants independent of a later fixed lower length fraction. Positivity keeps all these earlier states above the target.

Choose the curve tolerances \(\gamma,\delta\) after the finite degree list, then choose \(\eta\), then obtain a positive all-arm fusion mask. Its mass may be extremely small. Trim only a controlled half by the binomial grade tail and retain a grade band of width \(\delta\sqrt{\log X}\). Its center \(J=J(X)\) sets the common \(Z\). The finite recurrence is applied at **this** scale; its degree bound did not depend on the mask mass. Summing the pairwise normalized comparison over the selected residues retains a lower mass proportional to the square of that mass.

The physical selected region is a union of \(O_D(X)\) grid intervals. Only now discard intervals shorter than \(\epsilon P/X\), choosing \(\epsilon\) relative to the already fixed positive mass. Uniform long-interval prime counts and the two per-interval native scans leave a positive prime fraction on every surviving interval. This produces the actual joint first entries. Both marked bases and the two true prime inputs have their intervening high paths explicitly retained.

The coordinator checked the parameter order, all power margins in the two-grid comparison, the exact fold, the grade-band selection, and the per-interval prime-error pricing. This is written analysis using the cited counted-fusion, prime-supply and first-entry inputs. No finite sample is presented as verification of the asymptotic comparison, and no new Lean root is claimed.

## 2. Exact prime squares support a stationary flow of ordinary minima

Source: explorer B, `d4621409e537e4df9e2f68cbae60d51d7d8b71a0`, with the independent tightness argument added at `49e9c4e7fe6abccbd9532d8411329ad5a765f9f4`; [complete proof](../../research/astra-unbounded-20261130/explorer_b/EXACT_PRIME_SQUARE_MINIMUM_CYCLES.md).

Write \(m(n)=\min_{t\ge0}T^t(n)\), let \(\pi_i\) be its ordinary natural law, and let \(b_{ij}(P)\) be the fraction of primes in \((P,2P]\) with \(m(p)=i,m(p^2)=j\). From any unbounded sequence of prime octaves, extract entrywise limits \(b_{ij}\). There is a probability flow \(s\) with both marginals \(\pi\), whose positive edges are positive edges of \(b\):
\[
 \sum_j s_{ij}=\pi_i,\qquad \sum_i s_{ij}=\pi_j,
 \qquad s_{ij}>0\Longrightarrow b_{ij}>0.
\]
This is a support theorem. The actual observed prime weights are not asserted stationary, and their two marginals are not asserted equal.

The relative curve estimate of section 1 at the exact degree two gives a finite-test implication. For any fixed finite list of marks invariant above a fixed height and any tolerance \(\epsilon>0\), choose one set of native calendars and positive masks. A reference-circle correlation exceeding \(\epsilon\) then gives a physical prime fraction at least a fixed \(c_\epsilon>0\), uniformly for large octaves. The choices depend on the finite list and tolerance. They are made before discarding physical slivers; the slivers and native errors are priced against the selected mask mass. This implication does not assume a positive reference correlation.

Apply it to the predicates \(m=i\), invariant above \(i\). The two reference coordinates are \(u\) and \(2u\bmod1\), so their minimum laws have the same marginal \(\pi^{(Z)}\). Fixed ordinary natural densities imply the marginal limits by partial summation. Their total mass one is essential. Pointwise finiteness of each integer's minimum would not suffice. Besides the explicitly cited ordinary minimum law, the added proof obtains total mass from Tao's theorem: if every fixed tail \(m>j\) had density at least \(\delta\), choose successive harmonic blocks where that tail has normalized weight at least \(\delta/2\), and put an increasing step function \(b(n)=j\) on those blocks. Then \(b(n)\to\infty\) but \(m(n)>b(n)\) has positive upper logarithmic density, contradicting Tao's Theorem 1.3. The shortcut and original maps have the same minimum because an omitted value \(3n+1\) exceeds its preceding \(n\).

The coordinator checked Tao's published theorem directly at [the primary journal source](https://doi.org/10.1017/fmp.2022.8), and checked the explicit ordinary-law tightness input in [Weaver 18](https://rstation.ai/problems/collatz/papers/18). The fixed-cell natural density theorem remains an attributed written input; Tao alone does not supply it.

Enumerate the zero entries of the limiting physical matrix. At stage \(k\), apply the finite-test implication to the first \(k\) zero edges at tolerance \(1/k\). Far enough along the original subsequence their physical frequencies are below the relevant fixed threshold, forcing the reference frequencies below \(1/k\). Choose the octave also so that the reference marginal is within \(1/k\) of its limiting probability law on an expanding finite set. Marginal tightness then makes the joint laws tight. An entrywise subsequential limit has marginals \(\pi\) and zeros at every physical zero, as required. No uniform theorem for a growing collection of marks, nor a joint limiting ordinary prime law, is used.

Every vertex of positive stationary mass lies on a finite directed cycle. If a vertex \(i\) did not, the set reachable from its successors would be closed under positive arrows and exclude \(i\); it would have zero outgoing mass but incoming mass at least \(\pi_i\), contradicting equality of the two marginals. This argument remains valid on the countable graph. A second diagonal compactness argument yields a finite list of cycles through each fixed positive-mass minimum, with a uniform positive lower fraction on every edge of some listed cycle in every sufficiently large prime octave. Different edges may use different primes.

A nonconvergent orbit contains a nonconvergent odd unit modulo three. Its positive-density predecessor cone has all minima greater than one; tightness therefore supplies some \(i>1\) of positive \(\pi_i\). Consequently the full conjecture is equivalent to
\[
\liminf_{P\to\infty}
\Pr_{P<p\le2P}\{m(p^2)>1,\ m(p^2)\ge m(p)\}=0.
\]
Under this proposed estimate every limiting positive edge into a vertex above one strictly decreases its label. No cycle through such a vertex is possible, contradicting the flow if any nonconverger exists. The estimate itself is open. This criterion permits nonconvergent primes and squares when the square has a strictly smaller minimum; it is not the earlier universal equality premise in different notation.

## 3. Deterministic sparse towers and a finite power dictionary

Sources: explorer A, `5018687e0512b7b33fdfda3be3c49424da93280d`, `29e1c9c739a339b949136c90f875afe3025d32e7`, and finite witness/clarifications at `b152eec0`; [fixed-base towers](../../research/astra-unbounded-20261130/explorer_a/FIXED_BASE_DYADIC_POWERS_AND_FERMAT_COFACTORS.md), [finite dictionaries](../../research/astra-unbounded-20261130/explorer_a/FINITE_POWER_DICTIONARIES_AND_BOUNDED_RETURNS.md).

For every fixed ordinary odd \(n>1\), set \(N_j=n^{2^j}\). On every interval of \(K\) indices, all but \(O(K/\sqrt{\log(2+K)})\) have an actual counted common future for \(N_j,3N_j,N_j+1\) at date at most \(v_2(N_j-1)+\lfloor\log_2K\rfloor+O(1)\). The three effective odd counts have initial offsets zero, one, zero. Constants are uniform in the ordinary base and the initial index. The quantities \((N_j+1)/2\) are pairwise coprime ordinary members of that same component on the successful indices.

The coordinator checked the exact rotation that replaces an unjustified random-digit assertion. If \(h_j=v_2(N_j-1)\) and \(u_j=(N_j-1)/2^{h_j}\), then
\[
h_j=j+v_2(n^2-1)-1,
\qquad u_{j+1}=u_j(1+2^{h_j-1}u_j).
\]
Hence \(u_j\bmod2^\ell\) freezes for \(h_j\ge\ell+1\). At date \(h_j\), every pilot arm \(3^g(N_j-1)+b\), where \(b\) reaches one within \(B\) ticks and \(0\le g\le B\), is precisely
\(T^{h_j}b+3^{g+Q_{h_j}(b)}u_j\). On either parity of \(h_j\), subtract the least common effective grade. The resulting distinct family is a subset of
\(\{v+3^sX_j:v\in\{1,2\},0\le s\le3B+2\}\).

The already credited simultaneous family bound has numerator
\(1+G+\log(2+\sum_i|c_i|^\eta)\). Here \(G\le3B+2\) and there are only \(O(B+1)\) distinct intercept-grade pairs, with intercept one or two. Its cost is therefore \(O(B+1)\), not a quadratic union cost in \(B\). On each index parity \(X_{j+2}=3X_j\bmod2^\ell\); the exact period is \(2^{\ell-2}\). With \(\ell=\max(3,\lfloor\log_2K\rfloor)\), each possible residue is visited only a bounded number of times. The family failure bound follows, including the \(O(B+\log K)\) preliminary indices. The older exponent-sampled rotation and PR222 simultaneous fusion are credited explicitly.

For a fixed finite family \(P_i(n)=A_i n^{d_i}+b_i\) of positive even degrees, assume the finitely many explicit positive pilots \(P_i(5),P_i(15)\) converge. There is one odd binary cylinder on which every pair \(P_i(n),P_i(3n)\) truly coalesces, while the two linear branches \(n,3n\) remain distinct. At the signed pivot \(-5\), those linear grades separate at rate \(h/3\), while the positive polynomial pilots have bounded grade differences after reaching the standard cycle. Dividing the polynomial increment by \(2^{h+v_2(A_id_i)}\) gives a binary permutation with odd linear coefficient. Each polynomial pair is thus a fixed member of a finite collection of resonant affine relations on a Haar input. Choose a common additional clock with failure below \(1/(2m)\) on each pair, then choose \(h\) larger than that clock. A union bound gives a joint successful cylinder; separate positive-probability claims would not have done so.

The primary [directed comparison theorem, Paper 225](https://rstation.ai/problems/collatz/papers/225/v1), was opened and checked directly. Its prescribed-class formulation accepts distinct affine functions, including equal slopes with different offsets. It supplies both orientations of any nonconstant invariant coloring on the selected positive lifts, with a quantitative subsequential lower bound. Therefore no decoder of that finite vector of polynomial components can determine the original nonconstant invariant label everywhere. The conclusion is uniform over decoders allowed to vary with the cutoff.

For the reach-one label \(R\), full convergence is consequently equivalent to the existence of a finite \(J\) such that every positive odd \(n\) has a single \(j\le J\), \(d=2^j\), with
\[
(R(n),R(3n),R(5),R(15))
=(R(n^d),R((3n)^d),R(5^d),R(15^d)).
\]
Discard the indices whose pilot coordinates fail. The simultaneous cylinder for the retained dictionary contradicts a directed split of the two original labels. The same argument permits exceptions bounded by \(O(X/(\log X)^L)\) for every fixed \(L\), with one common finite \(J\). Such recurrence is not proved. In particular, \((3n)^{2^j}=3^{2^j}N_j\) is different from the \(3N_j\) in the tower theorem.

There is also a fixed-family obstruction with arbitrary positive degrees when each positive constant term \(b_i\) converges. Put \(n=2^uv\), with \(u\) even. After the native prefix of length \(d_i u\), the two polynomial endpoints have fixed form \(w_i+A_i3^{a_i}w^{d_i}\) and \(w_i+3^{d_i}A_i3^{a_i}w^{d_i}\), where \(w=3^{u/2}v\), \(w_i\in\{1,2\}\), and \(a_i\) has stabilized. A negative \(a_i\) is harmless in the binary units and the actual endpoint remains integral. Each polynomial carries Haar on sufficiently small odd balls to Haar on an open image ball: the normalized Taylor increment is again a binary permutation. Thus the pullback of its full-measure open fusion event has full measure on the open closure of \(-5\cdot3^{u/2}\). A finite intersection contains a cylinder attained by a large positive exponent. Fix that exponent, then refine \(v\) near \(-5\). The signed linear trajectories stay distinct at every date, so the primary comparison theorem applies to positive lifts. A decoder can additionally see their common fixed valuation. This does not cover arbitrary valuation-dependent formulas such as \(3\cdot2^{-v_2(n)}n+1\).

## 4. Positive synchronized pairs at every real and binary split

Source: explorer C, `964d928663a1d654d55facd0c513ad9eb5b70413`; [complete same-target proof](../../research/astra-unbounded-20261130/explorer_c/SYNCHRONOUS_POSITIVE_PAIRS_AT_EVERY_REAL_BINARY_POINT.md).

For any positive ordinary sum \(S\), positive target \(n\), binary source and real location inside \((0,S)\), there are positive \(u,v\in\mathbb Z[1/3]\) with \(u+v=S\) approximating that source and location, whose two true paths first visit \(n\) at the same raw date and odd grade. The common reduced denominator is the largest possible, \(3^{K-\delta}\), where \(\delta=1\) for a ternary-unit target and zero for a target divisible by three. Exactly \(\delta\) ordinary odd departures occur before each first visit.

For equal nonzero terminal residues modulo three, integral sum forces the two starting numerators to lose at least one ternary factor: the carry numerators are units, and their sum forces each to equal the common nonzero terminal residue. Otherwise the maximal exponent is \(K\). The two explicit seed constructions attain these maxima. The coordinator checked both carry pairs, the mod-nine condition for the unit target, and the assertion that every proper ordinary-tail state exceeds the target.

The previously replayed high/low sum-steering blocks give bounded-ratio terminal templates. Assigning the smaller intercept to the larger coordinate increases the split's deviation from one half by a factor greater than one, with jumps \(O(1/B)\). Swapping coordinates covers the other half. Given an arbitrary binary prefix, the exact inverse relation has positive integral weighted sum \(A+3^jB=M\). After capped grade balancing and a long legal high-block tail, the common inverse scale tends to zero and both accumulated corrections converge. Their limits determine a template ratio strictly between zero and one for any requested interior real split. High-block interval coverage followed by common even ticks attaches the template, with total extra correction uniformly bounded by a constant times the already small scale. Proper denominators prevent new earlier visits.

At midpoint \(a\), one can force exact binary distance \(v_2(u-a)=t\). Then
\[
|u-a|=\frac{2^t|h|}{3^{K-\delta}},\quad 3\nmid h,\quad h\text{ odd},
\qquad K\ge\delta+\frac{t\log2+\log(1/\epsilon)}{\log3}
\]
whenever the real error is below \(\epsilon\). Both arms have the true midpoint's first \(t\) parity bits. At their first disagreement with it, the next arithmetic midpoint is a half-integer; integral midpoint invariance has failed. Requiring an integral midpoint at every date would instead force identical parity choices, and distinct arms with identical choices cannot coalesce. Thus a fixed real/binary approximation alone cannot supply an ordinary midpoint orbit identity.

The concrete pair \(25/27,29/27\) around one first visits three after four ticks at grade three. This refutes transfer of an exact visit to three to the midpoint. It does not refute transfer of convergence to one: both ordinary one and ordinary three converge. A general principle transferring convergence of the constructed target-one brackets to every ordinary midpoint would itself be equivalent to full Collatz.

## 5. Separate destinations and all finite places except the ternary valuation

Source: explorer C, `58f75a84d5018adac76a4d8842d509e7ad965515`; [complete proof](../../research/astra-unbounded-20261130/explorer_c/TWO_INDEPENDENT_TARGETS_AT_ALL_FINITE_PLACES.md).

The stronger construction allows two separately specified positive destinations \(n_1,n_2\). It prescribes the real split, arbitrary binary precision, every finite modulus coprime to six, independent raw/grade residue classes, and the normalized ternary unit up to its exact local compatibility condition. The common denominator is \(3^{K-\delta}\), with \(\delta=1\) exactly when \(n_1,n_2\) have the same nonzero residue modulo three. The two starts remain positive and have integral sum \(S\), and both arrivals are first arrivals at equal raw date and grade.

Here the terminal-template argument is independent of the earlier reverse high/low table. Backward odd gaps \(0<h_1<\cdots<h_K\le s\) give
\[
u=2^s3^{-K}(n-I),\qquad
I=\sum_{i=1}^K3^{i-1}2^{-h_i}.
\]
Choose a short initial list with negligible real contribution and the desired ternary congruence. Powers of two generate every unit modulo \(3^l\), so a discrete logarithm chooses the first gap; widely separated later gaps are zero modulo the unit period. Appended gaps preserve that congruence. To approximate any larger prescribed real correction, let the largest permitted next term grow by the factor \(3/2\) until comparable to the remaining deficit, then choose a dyadic halving in the upper half of the deficit. After that choice the next largest term is at least the next deficit; repeated halving of the deficit reaches any precision while gaps strictly increase.

On the second arm take the same number of gaps but put them arbitrarily far out, imposing the complementary ternary correction by the first gap's logarithm. Its real correction tends to zero while the sum of the two endpoint errors vanishes modulo \(3^K\). A common raw length clears all dyadic denominators, giving an integral starting sum. The first arm's correction tunes the desired real ratio; exchange labels for the other range of ratios. The initial congruence gives exact ternary valuation \(\delta\), so the denominator assertion is exact. Nonintegral earlier states and an arbitrarily large final odd gap ensure first visits, even for the one ordinary odd departure when \(\delta=1\).

At a balanced sum congruent to three modulo four, two length-two, grade-one words with carries one and two can be exchanged. All later sums and calendars are unchanged, while the first initial coordinate changes by a unit \(\pm2^a3^{-b-1}\) modulo every modulus coprime to six. A sequence of \(m-1\) such switches reaches every residue modulo \(m\): adjoining zero or a unit translate strictly grows every nonempty proper subset of the cyclic group. The finite real correction is \(O_m(\sigma)\) at the already small inverse scale. This argument does not assert that all arbitrary nonunits would have the same subset-sum property.

Equal-grade eleven-tick blocks of grades six and seven set any fixed grade residue. Afterwards restricting the number of high blocks to a multiple of that modulus preserves it. Attachment to a template sum \(B\) asks for a value \(2^hB\) inside the high-block attainable interval. Prescribing the final raw date reduces to an irrational rotation with increment \(14b\log_2 3/c'\), where \(c'\) includes the requested raw modulus and the ternary unit period. Infinitely many late attachments exist. A preceding inverse tick multiplies the normalized ternary numerator by two modulo \(3^L\) once its denominator exponent is at least \(L\). This makes the ratio \(2^{-s}3^du\) invariant under all preceding attachments and switches, so the selected raw class sets the desired final angular mark.

The only angular constraint is that both
\(n_1-3^\delta2^{-s}\omega\) and
\(n_2+3^\delta2^{-s}\omega\)
be units modulo three for some allowed raw residue. It is automatic for equal targets. For free angle it is always soluble. The ternary valuation itself necessarily tends to minus infinity in an approximating sequence of growing precision. The proof therefore establishes very strong simultaneous local and real approximation, but not an ordinary member of the limiting family and not transfer of its prescribed destination to the midpoint.

## 6. A stationary process supported by powers of the same prime

Source: explorer B, `20df5aeea8cbd562961efadcf052f257f8f97d62`; [complete higher-dimensional proof](../../research/astra-unbounded-20261130/explorer_b/ALL_POWERS_OF_THE_SAME_PRIME.md).

The pair flow extends to a probability law on the entire coordinate list \((m(p^d))_{d\ge1}\), with ordinary marginal \(\pi\) and invariance under every index dilation \(d\mapsto kd\). More precisely, along any subsequence of prime octaves with convergent frequencies for every exact finite-coordinate cylinder, a dilation-invariant probability law exists whose every positive cylinder has positive limiting physical prime frequency. Every finite physical pattern uses one actual prime. The prime laws themselves need not be stationary or tight; no infinite list is claimed to be realized on one prime.

The coordinator reconstructed the extra finite-dimensional estimate. For distinct degrees up to \(D\), refine the binary modulus on one of \(t\) coordinates from \(M\) to \(A=M2^h\), with \(h=\lfloor(20D)^{-1}\log_2X\rfloor\). Every nonzero Fourier term is a polynomial phase with some nonconstant coefficient at least \(c_D/A\). Taylor inversion and subdivision by derivative thresholds give the uniform oscillatory bound \(O_D((A/X)^{1/D})\). Nonnegative cell majorants have bounded sums of absolute coefficients; choose the small mask exponent so \(AM^{t-1}(A/X)^{1/D}=o(1)\). Each refined tuple then has mass \(O((AM^{t-1})^{-1})\), supplying fresh-digit domination for each marginal even after fixing all other residues.

The smoothing here uses the earlier **two-source** growing-additive-gap bound, of order \(\sqrt{\log H/h}\), separately on each marginal and each averaged shift. It does not apply the weaker whole-interval simultaneous bound \(\log H/\sqrt h\). This distinction is necessary when \(H=X^\gamma\).

On real cells of length \(H_0/X\), with \(H_0=X^{\gamma/2}\), the remaining \(t-1\) masks become a multidimensional rotation with derivative vector \((\phi'_2,\ldots,\phi'_t)\). For any nonzero bounded integer combination this is a polynomial with a nonconstant coefficient bounded away from zero, because the monomial degrees are distinct. Its distance-to-integer sublevel sets have total length
\(O_{D,t}(K^t e^{1/(D-1)})\), plus the corresponding cell-thickening term. The elementary sublevel bound follows by polynomial interpolation at separated points in a set of the proposed length. Choose \(e=X^{-\gamma/8}\), \(K=X^\kappa\), \(\kappa<\gamma/(100Dt)\), then \(\eta<\kappa/(100t)\) for \(M=X^{\eta+o(1)}\). Even the normalized discarded mass \(M^{t-1}\) times that length tends to zero.

On retained cells the geometric-series bound on every frequency through \(K\), with product Fejér approximations to small boxes, gives discrepancy
\[
O_{D,t}\left(K^{-1/4}
+\frac{M(\log(2K))^{t-1}}{H_0e}
+\frac{H_0^2}{MX}\right)=o(M^{-(t-1)}).
\]
Each power margin was checked with the declared order of parameters. It yields a relative estimate on every individual residue tuple; smoothing can then be removed and grade scales aligned as in section 1. The finite physical degree list is fixed before the native prime-tail rectangles, correlation tolerance, and rare all-arm mask. The physical partition still has only \(O_{D,t}(X)\) intervals. Later short-sliver removal and per-fibre native errors retain a positive actual prime proportion.

Apply this finite-test implication to all limiting-zero finite cylinders by a diagonal argument. At each stage require the reference height also to give its common marginal close to \(\pi\). Finite-coordinate tightness, consistency, and countable product extension then yield a probability process. Every reference law is already exactly invariant under each dilation because \(u\mapsto ku\bmod1\) preserves Haar, so invariance passes to its cylinder limits. This avoids any unsupported passage from separate prime pairs to a single prime pattern.

Finally, finite Szemerédi applied to the positive-density visits of a circle orbit under doubling gives a bounded-step arithmetic progression in exponent indices. For each fixed target \(y\) and length \(s+1\), some bounded \(j\) in every large octave has a positive fraction of primes for which
\[
p,\ p^{2^j},\ p^{2^{2j}},\ldots,p^{2^{sj}}
\]
all first enter \([1,y]\) at \(y\). In detail choose a finite orbit length \(L\) from the ordinary first-entry density and the finite-density progression theorem. A positive measure of circle points has enough visits in that length; pigeonholing the at most \(L^2\) progressions gives a correlation lower bound independent of the moving reference height. Haar invariance removes the progression's initial index. The full candidate degree list is fixed before invoking the relative prime comparison. Szemerédi's theorem is an external published input, not a new formalization; its [primary publication record](https://doi.org/10.4064/aa-27-1-199-245) and the exact finite-density corollary in the [original paper, page 244](https://matwbn.icm.edu.pl/ksiazki/aa/aa27/aa27132.pdf), were checked directly. The journal download endpoint returned 403, but the primary archival copy was accessible. The theorem does not force \(j=1\), a favorable direction of minimum change, or convergence of those primes.

## 7. Independent finite execution and limits of verification

The coordinator read all three new Python programs before running them from the integrated tree. Each uses explicit runtime checks that remain active under optimization. Normal and `-O` execution agreed exactly:

* The same-target constructor checked 512 targets and 8,172 asymmetric seeds, ten nearest-lattice positive brackets at the ordinary center one, and the four additional exact brackets recorded in the execution receipt.
* The two-target compressed constructor checked 384 synchronized templates, maximum grade 92, with stored odd-gap integers up to 152 bits, plus all 67 tested unit-subset-sum moduli below 200. Huge odd gaps are kept compressed; the program does not claim to execute exponentially long raw trajectories.
* The power-dictionary replay checked 540 native tower prefix identities, one common binary cylinder for degrees 2, 4, 8, 16, 32, the whole-cylinder counted identities, and the actual positive native trajectories at its explicit zero-parameter lift. Respective paired dates are 8,874, 8,439, 8,847, 9,427, and 9,666. The two linear branches remain distinct at their common exposed depth 9,661.

These checks and source hashes are in [the coordinator execution receipt](COORDINATOR_CHECKPOINT_15_REPLAY.json). They verify the stated finite arithmetic; they do not formalize the infinite density, measure, prime, directed-cut, or approximation arguments. No new Lean root is added at this checkpoint. The cumulative distinction remains 55 locally replayed finite arithmetic standard-axiom roots, three local universal signed roots, three separately attributed and locally rebuilt parallel universal square roots, and the separately disclosed native-decision cover.

## The outstanding comparison

At degree two, the same comparison reduces positive joint supply for two specified marks to the moving-scale correlation
\(\int F_Z(u)G_Z(\{2u\})\,du\).
The general hypotheses used above do not bound that individual correlation away from zero. Measure preservation alone gives a return somewhere in a finite list, not at one specified step. Nor does positive supply in every large octave establish the needed fate comparison for every fixed ordinary source or on the rare directed split pairs. Those are separate remaining tasks.

