# One prime and a bounded different-degree power reach the same prescribed root

Fix a positive odd ternary-unit target \(y\). There are \(J_y<\infty\) and \(c_y>0\) such that for every sufficiently large \(P\), some \(j\in[1,J_y]\) satisfies
\[
 \#\{P<p\le2P:\ p\text{ prime},\quad p\to y,\quad p^{2^j}\to y\}
                                  \ge c_y P/\log P.                       \tag{1}
\]
Both paths may make their first entry into \([1,y]\) at exactly \(y\). In particular one fixed degree works on infinitely many octaves. The power and the linear input use the **same prime parameter**. The statement neither puts two independently named destinations on \(p,p^2\) nor guarantees \(j=1\). The proof also identifies an unselected one-dimensional correlation that lower-bounds genuine \(p,p^d\) joint supply at any fixed \(d\ge2\).

Use a binary mark \(f\) invariant above a fixed height, with ordinary natural mean \(\rho>0\). For (1) use the indicator of the stated first entrance, with positive natural mean from the fixed-target landing-cell theorem. One could instead take the full visiting cone. Put \(F_Z(u)=f(\lfloor Z2^u\rfloor)\) for \(0\le u<1\), using the circle argument modulo 1. The large-scale mean of \(F_Z\) converges to \(\rho\) by ordinary partial summation. [Fixed landing source and per-fibre calendar](POLYNOMIAL_VALUES_AT_PRIMES_REACH_MOVING_TARGETS.md) · [Individual landing cells, Weaver 12](https://rstation.ai/problems/collatz/papers/12)

## A normalized curved two-grid comparison

Take fixed \(d\ge2\), \(X\to\infty\), \(b=\lfloor\eta\log_2 X\rfloor\), \(M=2^b\). The two folded integer sites on a uniform real circle parameter \(u\) are
\[
   v=\lfloor X z\rfloor,\quad w=\lfloor X\phi(z)\rfloor,
   \quad z=2^u,\quad \phi(z)=2^{\{du\}}.
\]
On each of \(d\) fixed subintervals \(\phi(z)=2^{-l}z^d\). Its first and second derivatives are positive and bounded above and below by degree-dependent constants. The smooth measure there is \(dz/(z\log2)\).

Fix a small number \(\gamma>0\) and then \(0<\eta<\gamma/100\), with \(\gamma<.01\). Suppose \(r,s\bmod M\) have native \(b\)-step grades \(j_r,j_s\) within \(\delta\sqrt{\log X}\) of a common integer \(J\) in \([0,b]\). Write \(Z=3^J X/M\). For two fixed such marks \(f,g\), uniformly in these residues and \(J\),
\[
 \begin{split}
 M^2\int_{v\equiv r,\ w\equiv s\ (M)} f(v)g(w)\,du
   =\int_0^1 F_Z(u)G_Z(\{du\})\,du
                 +O_d(\sqrt\gamma+\delta)+o(1).                         \tag{2}
 \end{split}
\]
The final error may depend on all fixed parameters. The first error is relative to each **individual pair** of residues. This is essential when its later binary fusion masks have tiny positive density. The details follow.

**Remaining binary digits.** Put \(h=\lfloor.10\log_2 X\rfloor,\ A=M2^h\). For any residues \(u_0\bmod A,s_0\bmod M\),
\[
 \Pr(v\equiv u_0\ (A),\ w\equiv s_0\ (M))\ll_d (AM)^{-1}.             \tag{3}
\]
The same holds with the two moduli interchanged. To see this, majorize the indicator of an interval of length \(1/D\) on the unit circle by a nonnegative trigonometric polynomial of degree \(O(D)\), each coefficient \(O(1/D)\). Convolve its enlargement by \(1/D\) on each side with the Fejér kernel of order \(D\) and divide by its absolutely bounded-below mass in \([-1/D,1/D]\). The two polynomials have absolute coefficient sums \(O(1)\). Their nonzero modes have phases \(X(h_1 z/D_1+h_2\phi(z)/D_2)\) up to the fixed \(2\pi\) factor, where \(\{D_1,D_2\}=\{A,M\}\). If \(h_2\ne0\), the second derivative gives an oscillatory integral \(O_d(\sqrt{A/X})\) by the elementary second-derivative test, also with our smooth weight and finitely many chart boundaries. If only \(h_1\ne0\), integration by parts costs \(O(A/X)\). The constant mode is \(O(1/(AM))\), and \(AM\sqrt{A/X}=o(1)\). This proves (3).

On \(v=Mk+r\), the exact \(b\)-step state is \(D_r k+c_r\) with \(D_r=3^{j_r}\) odd and \(0\le c_r\le2D_r\): each odd contribution to the shortcut intercept is at most the corresponding remaining odd power of three divided by two. Every early state exceeds the fixed exceptional height. With the indicated pair of residues kept, (3) shows that the measure multiplied by \(M^2\) gives every residue of this state modulo \(2^h\) mass at most \(C_d 2^{-h}\). The same holds for the second arm. Separately smooth each mark at its endpoint by averaging translates \(0\le l<H=\lfloor X^\gamma\rfloor\). For fixed \(l\), counted fusion within \(h\) steps of a state and its translate fails on at most \(C\sqrt{(1+\log(2+H))/h}\) of the binary input classes. All pre-fusion states are high by the halving bound and the endpoint scale \(\gg X/M\). Apply (3) separately to each arm and average over translates. Telescoping the bounded product costs \(O_d(\sqrt\gamma)+o(1)\) in the normalized integral. No independence of the two endpoint orbits is needed. [Counted ordinary fusion on growing additive gaps](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

**Removing the two masks after smoothing.** Let \(f_H(n)=H^{-1}\sum_{l<H}f(n+l)\) and similarly for \(g\). They vary by at most \(2/H\) per integer step. Replace the two exact endpoints by \(\lfloor X_r z\rfloor,\lfloor X_s\phi(z)\rfloor\), with \(X_r=D_rX/M,\ X_s=D_s X/M\). Their shifts cost \(O(3^b/H)=o(1)\) uniformly. The factor \(M^2\Pr(v\equiv r,w\equiv s)\) is bounded by (3) summed over the primary refinement. Divide each smooth chart into cells of length \(h_0/X\) where \(h_0=X^{\gamma/2}\), allowing a clipped cell at each end. On a cell the smoothed product varies by \(O_d((3^b h_0+1)/H)=o(1)\). The following elementary rotation comparison permits replacement of the masked normalized cell integrals by their unmasked ones, uniformly against **any** function constant on these cells and bounded by one.

Let \(a=\phi'(z_0)\) at a cell origin, \(K_0=\lfloor X^{\gamma/16}\rfloor,\ e_0=X^{-\gamma/8}\). Discard origins where \(\|j a\|<e_0\) for some \(1\le j\le K_0\). The total length of their cells is \(O_d(K_0 e_0+K_0^2 h_0/X)\). Indeed \(a\) is a diffeomorphism on each chart with bounded Jacobians, and the forbidden set for each \(j\) has length \(O_d(e_0)\) and \(O_d(j)\) intervals. A discarded cell of length \(h_0/X\) has its one-mask \(v\equiv r\) fraction \(O(1/M)\), since \(h_0\gg M\). Thus after multiplication by \(M^2\) the discarded union costs \(o(1)\). The finitely many clipped boundary cells cost \(O_d(M^2h_0/X)=o(1)\).

On a retained cell write \(Xz=n+\lambda\), \(0\le\lambda<1\). With \(n=Mk+r\), at each fixed \(\lambda\) the range of consecutive \(k\)'s has length \(h_0/M+O(1)\). Taylor expansion gives
\[
             X\phi(z)/M=a k+\theta_\lambda+O_d(h_0^2/(MX)),
\]
uniformly in that cell. The second residue requires its fractional part in an interval of length \(1/M\). By the geometric series bound and Erdős–Turán, the discrepancy for this rotation is at most
\[
 C\left(1/K_0+\frac{M\log(2K_0)}{h_0e_0}\right)=o(1/M).
\]
Enlarge and shrink the test interval for the Taylor error, also \(o(1/M)\). Integration in \(\lambda\) gives joint proportion \((1+o(1))/M^2\) on every retained complete cell and each residue pair. The smooth weight has uniform relative variation \(o(1)\) there. This proves the asserted replacement against arbitrary bounded cell weights.

Finally remove smoothing under the unmasked integral by the same fixed-shift counted-fusion test on ordinary sources \(\lfloor X_r z\rfloor\), \(\lfloor X_s\phi(z)\rfloor\). Each has bounded source density on a fixed number of ordinary octaves, with scale at least \(X/M\gg2^h\). Compare the first scale \(X_r\) to \(Z\), and the second \(X_s\) to \(Z\), separately. Their ratios or inverse ratios are \(3^l\) with \(0\le l\le\delta\sqrt{\log X}\). In the smaller physical variable write the continuous input as \(n+\lambda\); the larger integer is \(3^l n+\lfloor3^l\lambda\rfloor\). At each fixed fractional part, the ordinary \(n\)-density is bounded on its octave. The resonant affine counted-fusion bound through \(h\) ticks costs \(O((1+l+\sqrt{\log(2+3^l)})/\sqrt h)=O(\delta)+o(1)\). The same halving lower bound keeps physical paths above fixed defects. This proves (2). [Uniform resonant affine bound and grade convention](POLYNOMIAL_FUSION.md)

## Coherent calendars for every candidate degree

First fix \(\rho\), the ordinary mark mean. Pick \(J_y\) an integer greater than \(16/\rho\), and set \(D=2^{J_y}\). For every large \(Z\), some \(j\le J_y\) satisfies
\[
             \int F_Z(u)F_Z(\{2^j u\})\,du \ge \rho^2/16.              \tag{4}
\]
Indeed the doubling map preserves Haar. With \(n=J_y+1\) sum the \(n\) translates \(F_Z(2^i u)\), \(0\le i<n\). Its squared integral is at least \(n^2(\int F_Z)^2\) by Jensen; the diagonal part is \(n\int F_Z\), and an off-diagonal correlation depends only on the positive difference of the two indices. For large \(Z\), \(\int F_Z\ge\rho/2\), yielding (4). There is no mixing estimate uniform over arbitrary circle functions here, and no assertion that difference one works.

Choose \(\beta>0\) smaller than \(.01\) and \(1/(30D)\). Put \(L=\log P,\ \nu=\log 2-(\log3)/2\), take even integers \(t_0=2\lfloor L/(2\nu)\rfloor,\ t_1=-2\lfloor\beta L/(2\nu)\rfloor\), and define
\[
 k_0=t_0/2,\quad k_1=t_1/2-\lceil R\sqrt L\rceil,\quad
 \lambda_0=3^{k_0}2^{-t_0},\quad X=3^{k_1}2^{-t_1}=P^{\beta+o(1)}.
\]
For \(d=1,2,4,\ldots,D\), the true cut is \(t_d=dt_0+t_1=(d-\beta)L/\nu+O_D(1)\), baseline grade \(k_d=d k_0+k_1=t_d/2-\lceil R\sqrt L\rceil\). Both are positive for large \(P\); the negative auxiliary integers never denote actual times. The leading base for \(p^d\) is exactly \(X(\lambda_0p)^d\). Also \(1\le\lambda_0P<e^{2\nu}<2\), so \(u=\{\log_2(\lambda_0p)\}\) traverses a whole circle on the physical prime octave. Its continuous pushforward from uniform physical parameter has density bounded above and below absolutely.

Take common \(R,A_0\) for the finite list large enough that at each degree all but \(1/8\) of primes in **every** compact-subinterval fibre of length between \(\epsilon P/X\) and \(C_D P/X\) satisfy
\[
 0\le Q_{t_d}(p^d)-k_d\le A_0\sqrt{\log X},\qquad
 E_{t_d}(p^d)\le \exp(A_0\sqrt{\log X}),
\]
and all earlier states exceed \(P^{\beta-o(1)}\). Here \(\epsilon>0\) may be any later fixed number; the onset, not the choice of \(R,A_0\), can depend on it. This is the [per-fibre polynomial prime proof (3) and shrinking-block scan](POLYNOMIAL_VALUES_AT_PRIMES_REACH_MOVING_TARGETS.md). Its initial Brun–Titchmarsh domination is uniform on these long intervals for large \(P\). The low-grid errors depend on \(\epsilon\) only in terms tending to zero, and the high-grid Weyl proof uses \(X^d\le P^{.05+o(1)}\) and any smaller fixed \(\beta\) with \(\log X\asymp L\). Its grade margin is still \(R\sqrt L+O_D(1)\), and its raw date differs from the indicated one by \(O_D(1)\). The common \(R\) may be enlarged beyond the individual thresholds in the proof. Uniform long-interval prime asymptotics also apply on every such interval.

Fold the unscaled base to \(v_d=\lfloor X2^{\{du\}}\rfloor\). If \(l_d=\lfloor d\log_2(\lambda_0p)\rfloor\), then \(0\le l_d\le 2D\), and the unwrapped integer base is \(2^{l_d}v_d+r_d\), \(0\le r_d<2^{l_d}\). On the prime good event, the actual state at \(t_d\) is \(3^e(2^{l_d}v_d+r_d)+h_d\), with \(e\ge0,h_d\ge0\) in the displayed grade and intercept budgets (absorb \(3^e\) from the floor). After \(l_d\) further raw ticks it equals
\[
      3^{e+q'}v_d+T^{l_d}(3^e r_d+h_d),\qquad 0\le q'\le l_d.
\]
Thus all these physical states fall in **one** rectangle of arms \(3^g v_d+h'\), \(0\le g\le A\sqrt{\log X},\ 0\le h'\le\exp(A\sqrt{\log X})\), for a common fixed \(A\). All intervening states remain high. No real phase is rounded across a discontinuous mark in this fold.

## Paying for both binary selections on one prime

For the finitely many candidate degrees, choose \(\gamma,\delta>0\) so the error constant in (2) times \(\sqrt\gamma+\delta\) is smaller than \(\rho^2/64\) at every degree. Then choose \(\eta<\gamma/100\). At \(b=\lfloor\eta\log_2 X\rfloor\) the positive binary supply for the full fixed diffusive rectangle gives a residue mask of density bounded below in \(X\), on which **all** these arms counted-fuse with the corresponding base by time \(b\). Its lower bound may be very small and depend on \(A,\eta\). Source positions and pre-fusion states exceed the fixed defective cutoff by halving. [PR225 binary all-arm mask, equation (3)](https://github.com/GettysburgResearch/collatz/blob/effd0e1a71c3d34f39ef8698316e0d3778ad483b/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md)

The unrestricted grade on a uniform residue is binomial. Discard grades more than a sufficiently large fixed multiple of \(\sqrt b\) from \(b/2\), losing at most half of the preceding lower bound. Divide the remaining range into a bounded number of groups of width at most \(\delta\sqrt{\log X}\). One retains a mask \(S\) of density bounded below in every \(X\) with its grades all within that width of one integer \(J=J(X)\). Its positive lower bound can depend on all previously chosen parameters, and is never used to choose \(D\). The reference \(Z=3^J X/M\ge X/M\) tends to infinity.

Choose the successful \(d=2^j\) by (4) at this very \(Z\). By (2), summing over \(r,s\in S\) gives circle mass \(\gg\rho^2(|S|/M)^2\) on which both folded bases have \(f=1\) and both masks pass. The finite list makes all onsets uniform in the chosen degree. Transferred to the physical real prime interval, the same proportion lower bound holds up to an absolute factor. This region is a union of \(O_D(X)\) intervals: on each folded chart each of the two integer bases traverses only \(O(X)\) grid steps. All pieces have length \(O_D(P/X)\), since the linear grid moves with derivative comparable to \(X/P\). Discard pieces shorter than \(\epsilon P/X\); their total relative length is \(O_D(\epsilon)\). Choose this fixed \(\epsilon\) **after** fixing the positive mask lower bound so at least half of the region remains. If contiguous accepted grid pieces have been combined, partition at every original grid boundary before this operation.

On every retained physical interval, the uniform prime count is asymptotic to its length divided by \(\log P\), and the per-interval grade and intercept failures on the two actual prime arms cost at most one quarter of their primes in total. Every remaining prime follows its actual finite route into the passing all-arm rectangle, then the actual continuation of its folded marked base to the prescribed target. Summing proves (1). Distinct degrees need no shared terminal clock between them. At fixed \(d=2\), (2) gives the same physical conclusion with two fixed possibly different marks whenever the corresponding unselected moving-scale correlation has a sufficient positive lower bound. That specific correlation is open in general. The source-qualified arithmetic comparison (2), the prime transfer and (1) are written proofs without a local formalization.
