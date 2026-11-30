# Quantitative lower complexity of ordinary inverse paths relative to a positive cycle

**SOURCE-QUALIFIED written theorem, 2026-11-29; independently reconstructed by the coordinator.** This strengthens the qualitative result in SUPERLOG_CYCLE_TREE_SEPARATION.md. It adapts Weaver 174's ordered-mesh and separated-scale construction to unrestricted positive inverse paths close to a fixed periodic parity word. Its external theorem is Evertse's quantitative \(S\)-adic Subspace Theorem. The covering upper bound remains OPEN.

**Theorem.** Fix an ordinary positive shortcut cycle \(C\), of least raw period \(P\), and a positive integer \(b\notin C\). Then, for every phase,
\[
 D_b(N)\ \ge\ c_C\log N\log\log N
\]
for all sufficiently large \(N\) (the threshold may depend on \(b,C\)). More generally this bound holds for the cost of describing a long positive inverse path from \(b\) by pieces of the doubly infinite cycle parity word, if each piece and each uncovered bit costs one. The latter estimate permits any separate phase for each piece. A disjoint comparator segment cannot contain any actual state of \(C\), since its forward endpoint is \(b\).

All logarithms in the proof have base two. Write \(\lambda=\log 3\), \(\rho=(\text{cycle grade})/P>0\), and \(U=\max C\). Every interval of \(l\) periodic bits contains at least \(\rho l-P\) odd bits. The raw parity word has least period \(P\): equal words of \(P\) bits at two cycle phases would give identical infinite parity strings and hence congruence modulo every power of two, forcing equality of the states.

## 1. Long periodic pieces with separated binary valuations

Read a positive comparator window backwards. Its states \(y_0,\ldots,y_M\) satisfy \(T(y_t)=y_{t-1}\), and backward bit \(t\) is the parity of \(y_t\), for \(1\le t\le M\). Write \(A(t)\) for the sum of the first \(t\) such bits. Use intervals of clock boundaries \([a,b]\) to represent bits numbered \(a+1,\ldots,b\). Suppose the window has a disjoint cover except for at most \(B\) bits by at most \(B+1\) intervals on which the bits agree with some reverse phase of \(C\). An alignment with \(B\) internal edits provides this.

The estimates below hold with constants depending only on \(C\). Let \(\eta,\kappa>0\) be small fixed constants to be chosen, suppose \(\log y_0\le\kappa M\), and take \(M\) sufficiently large compared to \((B+2)^2\), uniformly in \(B\). Put
\[
 h=\lceil\eta M/(B+1)\rceil .
\]
The threshold on \(M/(B+2)^2\) can be increased at will, and in particular ensures \(h>4P\). Discard cover intervals shorter than \(h\), at total loss at most \((B+1)h\). Extend each surviving interval maximally in both clock directions inside the window, along its uniquely determined periodic phase. Identify coincident extensions. Any two distinct extended intervals share fewer than \(P\) bits: a common full period identifies the entire phase, and intersecting maximal intervals of one phase coincide. No extension contains another. Therefore in their order of increasing starts \(a_i\), their ends \(b_i\) increase also and distinct starts differ by at least \(h-P\).

Discard every extension with \(a_i<h\). There are at most two. Each such extension of length \(l\) costs at most
\[
 l\le (\log(y_0+U)+a_i+\lambda P)/(\rho\lambda).
\]
Indeed, the differences \(y-u\) from the corresponding cycle reference satisfy \(3^{g}d_{\rm far}=2^ld_{\rm near}\) on its \(l\) matched steps, so \(3^g\) divides the nonzero near difference; \(g\ge\rho l-P\), \(y_{a_i}\le2^{a_i}y_0\), and \(|d_{\rm near}|\le y_{a_i}+U\). Now trim \(P\) bits from the near end of each remaining extension, taking its core \([s_i,e_i]=[a_i+P,b_i]\). The cores are disjoint. Removing overlaps, deleting the at most two early intervals and trimming costs at most
\[
 D:=M-\sum_i(e_i-s_i) \ \le\ B+(B+1)h+2(\kappa M+h+O_C(1))/(\rho\lambda)+(B+1)P .
 \tag{1}
\]
Given any \(\tau>0\), first take \(\eta,\kappa\) sufficiently small in terms of \(C,\tau\), then take \(M/(B+2)^2\) sufficiently large. This ensures \(D\le\tau M\). In particular at least one core remains. There are \(r\le B+1\) cores. The prefix through \(e_r\) has
\[
 A(e_r)\ge\rho(M-D)-Pr.                                                 \tag{2}
\]

Let \(u_i(t)\in C\) be the associated native reference at a clock boundary in extended interval \(i\). On core \(i\) the rational value
\[
 W_i=2^{-t}3^{A(t)}(y_t-u_i(t))
\]
is independent of \(t\). Set \(W_0=y_0\), so \(v_2(W_0)\ge0\). Every surviving extension has \(a_i\ge h>0\). At boundary \(a_i\), parity of \(y_{a_i}\) is the preceding reverse bit and differs from that of \(u_i(a_i)\) by maximality of the extension to the left. Thus
\[
 v_2(W_i)=-a_i,\qquad a_1\ge h,\quad a_{i+1}-a_i\ge h-P.               \tag{3}
\]
In particular all \(W_i\) and all \(Z_i=W_i-W_{i-1}\) are nonzero. This exact valuation uses the actual first disagreeing bit and remains valid across phase changes, overlaps and original aligning insertions/deletions.

## 2. Integer coordinates and gap numerators

Take \(e_0=0\) and choose the root reference value zero at time 0. Set \(g_i=s_i-e_{i-1}\). Across this gap the inverse formula is
\[
 3^{A(s_i)-A(e_{i-1})}y_{s_i}=2^{g_i}y_{e_{i-1}}-Q_i ,
\]
where \(Q_i\) is an integer with \(0\le Q_i\le6^{g_i}\). Indeed its recurrence across a step with grade \(e\in\{0,1\}\) is \(Q'=2Q+e3^{a}\), where \(a\) is the grade already traversed from the gap's start; the asserted exponential bound follows by induction, with \(Q=0\) initially. Taking differences of the two \(W\)'s at those boundaries gives
\[
 Z_i=2^{-s_i}3^{A(e_{i-1})}n_i,\quad
 n_i=2^{g_i}u_{\rm prev}-Q_i-3^{A(s_i)-A(e_{i-1})}u_i(s_i),            \tag{4}
\]
where \(u_{\rm prev}\) equals the previous core's reference at \(e_{i-1}\), or zero for \(i=1\). Thus \(n_i\in\mathbb Z\setminus\{0\}\) and \(\log|n_i|\le\lambda_6g_i+\log(2U+1)\) with \(\lambda_6=\log6\). Since \(\sum g_i\le D\), their total logarithmic cost is at most \(\lambda_6D+r\log(2U+1)\).

Set \(q=s_r,\ Z_0=W_0\), and \(X_i=2^q Z_i\). We obtain nonzero integral coordinates
\[
 X_0=2^q y_0,\qquad
 X_i=2^{q-s_i}3^{A(e_{i-1})}n_i\quad(1\le i\le r).                    \tag{5}
\]
Their sum is \(2^q W_r\ne0\), an integer divisible by \(3^{A(e_r)}\), by evaluation of \(W_r\) at \(e_r\). The dyadic denominator there is prime to 3.

Take \(d=r+1\ge2\) and \(L=\log\max_i|X_i|\). From (1), (2), the sum and (5) there are constants \(c_0,c_1,C_1>0\) depending only on the cycle, such that
\[
 c_0 M\le L\le C_1 M,\quad
 \log y_0+\sum_{i=1}^r\log|n_i|-\lambda A(e_r)\le -c_1 M.              \tag{6}
\]
To fix the order of choices, take \(\tau>0\) with \(\rho\lambda(1-\tau)-\lambda_6\tau>3\rho\lambda/4\), then impose \(\kappa<\rho\lambda/16\) as well as (1). Taking \(M/(B+2)^2\) large absorbs all \(O_C(r+\log d)\) terms, giving for example \(c_1=\rho\lambda/2\) and \(c_0=\rho\lambda/2\). The upper bound follows from \(q,s_i,A\le M,\ \log |n_i|\le\lambda_6 M+O_C(1)\) and \(\log y_0\le\kappa M\).

## 3. Quantitative provable subspace count

Use all coordinate forms at \(\infty\) and 2. At 3 replace coordinate zero by the sum of all coordinates, retaining coordinates \(1,\ldots,r\). All three determinants have absolute norm one. For \(i\ge1\) write \(p_i=q-s_i,\ t_i=\lambda A(e_{i-1}),\ w_i=\log |n_i|\). Put \(p_0=q,\ t_0=\lambda A(e_r),\ w_0=\log y_0\). Select the integer mesh denominator \(K=\lceil C_2(B+2)\rceil\) for a sufficiently large constant \(C_2(C)\). Set \(P_i=\lfloor K p_i/L\rfloor,\ T_i=\lfloor K t_i/L\rfloor,\ H_i=\lceil K w_i/L\rceil\). Prescribe the finite-place exponents \(-P_i/K,-T_i/K\) at 2 and 3. At infinity use
\[
 c_{0,\infty}=\min(1,(P_0+H_0+1)/K),\qquad
 c_{i,\infty}=\min(1,(P_i+T_i+H_i+2)/K)\quad(i\ge1).
\]
The actual forms are bounded by \(2^{L c_{i,v}}\) at each place according to (5) and the final divisibility by \(3^{A(e_r)}\). The maxima of these exponents at \(\infty,2,3\) are \(1,0,0\): the largest real coordinate forces attainment of the cap, \(p_r=0\), and \(t_1=0\). Summing before the real caps gives
\[
 \sum_{i,v}c_{i,v}\ \le\
  (\log y_0+\sum_{i=1}^r\log |n_i|-\lambda A(e_r))/L+4d/K\ \le-\delta_C
\]
for a fixed \(0<\delta_C\le1\) by (6). Here \(4d/K\) covers all ceilings and uncancelled floor errors.

There are \(\exp(O_C(B+1))\) profiles. The \(P_i\) for \(i\ge1\) are nonincreasing integers in \([0,O_C(K)]\); the \(T_i\) for \(i\ge1\) are nondecreasing in that range. Each list therefore has at most \(\binom{O_C(K)+r}{r}\) possibilities. The nonnegative \(H_i\) for \(i\ge1\) have sum \(O_C(K)+r\) by (4) and (6), giving the same order of binomial count. The three root parameters each have \(O_C(K+1)\) possibilities, as does the dimension. These bounds give the asserted exponential count.

In Evertse 2010, Theorem 2.1 and condition (2.4), the inhomogeneous height of integral \(X\) is \(2^L\). Our linear forms have rational coefficients of height at most one, at most \(d+1\) distinct forms, and local constants all one. We have checked the exponent maxima, determinant product and negative total. The large-solution condition \(2^L>\max(1,d^{2d/\delta_C})\) follows by increasing the lower cutoff on \(M/(B+2)^2\). The theorem bounds the number of proper rational subspaces by
\[
 10^9\,2^{2d}d^{14}\delta_C^{-3}
 \log_e(3\delta_C^{-1}(d+1))\,\log_e(\delta_C^{-1}\log_e(3(d+1))).
\]
It follows that all eligible windows, of any lengths \(M\) or starts with \(\log y_0\le\kappa M\), lie across the available dimensions in \(\exp(O_C(B+1))\) proper subspaces. The normalized coordinates are built from the selected cores; no primitive-vector denominator bound is required in this inhomogeneous theorem.

## 4. A proper subspace contains only a bounded number of separated window lengths

Transform each \(X\)-row by the same cumulative-sum upper triangular matrix; the new entries are \(2^qW_i\), \(0\le i\le r\). By (3), their binary valuations decrease strictly across columns. For any earlier column \(i\) and later column \(k\), the decrease lies in
\[
 [c_2 M/(B+1),\,C_3 M]
\]
with \(c_2=\eta/2\) and \(C_3=1+\kappa\), by \(\log y_0\le\kappa M\). Take \(d\) rows of the same dimension with increasing lengths and successive ratios \(>2C_3(B+1)/c_2\). A decrease between any two columns on a later row is strictly larger than the decrease for those columns on an earlier row. In the determinant expansion, assigning columns in decreasing order to two increasing row indices can therefore be improved, strictly lowering the valuation, by swapping their assignments. The increasing permutation is the only minimizing one. Its nonzero term survives the binary sum, giving row independence. Thus each proper subspace can meet at most \(d-1\) of any such separated list of lengths.

## 5. Disjoint reverse windows from fixed endpoint and conclusion

Let a comparison word have total raw length \(m\) and finish at \(b\), and let \(Q>1\) be a fixed integer so large that \(2/(Q-1)\le\kappa\). Put \(J=\lceil\sqrt m\rceil\). Use consecutive reverse windows of clocks \([j,Qj]\), \(j=J,QJ,Q^2J,\ldots\), as long as \(Qj\le m\). There are \(\gg_C\log m\) windows for large \(m\). Each has \(M=(Q-1)j\) and local initial height \(y_0\le2^j b\), so \(\log y_0\le2j\le\kappa M\) for \(j\ge\log b\).

For \(B=\max(1,\lfloor c_3\log\log m\rfloor)\), all windows meet the quadratic size cutoff for large \(m\). Call a window sparse if its bits have a cover of the kind in Section 1. Split the window indices into \(O_C(\log(B+2))\) residue classes so successive lengths in each class have ratios \(>2C_3(B+1)/c_2\). Each proper subspace meets at most \(B+1\) lengths in each class. The total number of sparse windows is therefore at most \(\exp(C_4(B+1))\) for some fixed \(C_4=C_4(C)\). Taking \(c_3>0\) sufficiently small, all but \(O_C(\sqrt{\log m})\) windows are nonsparse.

In any alignment, cut its reverse columns once at each designated comparison clock (for example at the first vertex reaching the clock). The windows are disjoint in columns. If a window contains \(B\) or fewer edits, the matched columns split into at most \(B+1\) periodic intervals and at most \(B\) comparator letters are uncovered. Every nonsparse window therefore charges more than \(B\) actual edits, yielding \(s\gg_C\log m\log\log m\). Since \(m\ge N-s\), either \(s\ge N/2\) or \(m>N/2\); the theorem follows. For the piece-count version, initially cut the cover at each window boundary, which can add one partial piece beyond the costs charged within each window; using starts internal to the window and its uncovered letters assigns a cost to disjoint windows exactly as above.

**Conditional global criterion.** Positive Collatz convergence is equivalent to the assertion that \(D_1(N)=o_x(\log N\log\log N)\) for every fixed ordinary positive seed \(x\). An eventual cycle disjoint from 1 violates the theorem even after its fixed transient, and the elementary record-time square-root bound in SUPERLOG_CYCLE_TREE_SEPARATION.md excludes each escaping orbit. A convergent seed has eventually bounded edit cost. The proof gives no upper estimate of the stated kind for arbitrary seeds.

**Sources.** Weaver, [Paper 174 v1](https://rstation.ai/problems/collatz/papers/174/v1), §§4.2–4.5, supplies the ordered-mesh and separated-scale determinant method, derived there for rise groups in forward odd prefixes. Weaver, [Paper 15 v2](https://rstation.ai/problems/collatz/papers/15/v2), Theorem 9, treats dictionary decomposition in the forward direction with an initial height cost. Weaver, [Paper 129 v1](https://rstation.ai/problems/collatz/papers/129/v1), Theorem 2, handles inverse cap-five degree-two decisions and the forced exponent-four template. Here the fixed height is the *terminal* height of the forward path, every positive raw inverse path is allowed, and the template is any fixed positive cycle word. The actual-input maximal extension argument (3) supplies the determinant separations across arbitrary edit shapes. No exhaustive priority claim is made. Quantitative external input: J.-H. Evertse, [On the quantitative Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/08-subspace.pdf), Journal of Mathematical Sciences 171 (2010), 824–837, Theorem 2.1 and condition (2.4); [Evertse and Ferretti, Annals 177 (2013)](https://doi.org/10.4007/annals.2013.177.2.4).

**Finite replay.** Running `python3 -O check_periodic_cores.py` checks 8,197 actual positive windows, 7,705 noninitial cores and 1,667 multicore windows against maximality, interval overlap, exact valuations, nonzero gap numerators, signed coordinate sums and final ternary divisibility. It includes the usual positive cycle and the signed −5 cycle as an independent overlap control. This replay does not verify the quantitative Subspace Theorem or the asymptotic conclusion.
