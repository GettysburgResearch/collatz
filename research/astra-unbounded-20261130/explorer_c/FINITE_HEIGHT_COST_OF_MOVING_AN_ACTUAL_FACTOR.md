# How far a calibrated product orbit must drop when a physical factor moves

Use the ordinary positive shortcut map. For a source \(v\), let \(Q_s(v)\) count its odd departures in the first \(s\) raw steps and put
\[
 R_v(s)=\frac{2^s T^s v}{3^{Q_s(v)}v}
       =\prod_{0\le d<s,\ T^d v\ {\rm odd}}
         \left(1+\frac1{3T^d v}\right).
\]
The finite product formula and its use for matching product and factor terminal clocks precede this note. PR224 also bounds the raw deadline for a genuine calibrated single-factor edge by the additive intercept it must cover. The estimates below instead locate an actual low odd state before the meeting, including in complete bad-component rows. [PR224 terminal clock test](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/PRODUCT_CLOCK_SYNCHRONIZATION.md) · [PR224 one-edge intercept deadline](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NATIVE_PRODUCT_CLOCK_STRIPS.md).

**Finite theorem.** Let \(u=T^i x\), \(v=T^j y\) for any positive integers \(x,y\). Suppose the products \(xy\) and \(uv\) reach a common ordinary endpoint in \(t\) and \(t-i-j\) raw steps, respectively, with the first path using \(Q_i(x)+Q_j(y)\) more odd departures. Then
\[
 R_{xy}(t)=R_x(i)R_y(j)R_{uv}(t-i-j). \tag{1}
\]
Indeed both sides equal \(2^t\) times that common endpoint divided by \(3^{Q_t(xy)}xy\). If \(D=\log R_x(i)+\log R_y(j)>0\), the first product path contains a departing odd integer at most
\[
                 \frac{Q_t(xy)}{3D}\le\frac{t}{3D}.                 \tag{2}
\]
This follows from \(D\le\log R_{xy}(t)\le\tfrac13\sum_{d<t,\ T^d(xy)\ {\rm odd}}1/T^d(xy)\). It works for repeated paths as well. For a single update of an odd factor \(y\), (2) gives the explicit upper bound \(Q_t(xy)(y+1/3)\), since \(\log(1+h)\ge h/(1+h)\) for \(h\ge0\). This is a statement about the actual product orbit before the displayed meeting. In particular a calibrated comparison across that update on a product path whose departing odd states are all at least \(B\) needs at least \(B/(y+1/3)\) odd departures. Many odd updates on either factor accumulate through the sum \(D\) in (2).

This applies to adjacent rows of a larger ordinary product table. For instance if the cells \((i,j)\) and \((i,j+1)\) both have the same credited terminal state and odd count in the [consecutive-prime product theorem](../explorer_b/CONSECUTIVE_PRIME_PRODUCT_TARGETS.md), use the theorem at the physical sources \(T^i(x)T^j(y)\) and \(T^i(x)T^{j+1}(y)\). All row lags and credits subtract exactly. Consequently a table tracking an odd factor state \(v=o(B/\log P)\) cannot simultaneously have all lower-row odd departures at least \(B\) and a terminal deadline \(O(\log P)\), even on a sparse set of positive inputs.

## An absolute grade obstruction on an actual escaping component

Let \(C\) be a positive ordinary escaping component. Write \(H(z)=\lim_s 2^s 3^{-Q_s(z)}T^s z\) for its finite corrected height, and \(F(z)=z/H(z)\). On one fixed \(C\), choose any integer odd grade \(b\) increasing at odd departures. The known uniform reciprocal bound for simple paths implies that \(F(z)\to1\) uniformly as \(b(z)\to+\infty\). It also gives an absolute function \(E(B)\to0\) such that if every departed odd state is larger than \(B\), every finite or complete simple log correction is at most \(E(B)\). These inputs have an elementary packing proof. [PR222 grade order](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GRADE_ORDERED_REAL_SPECTRA.md) · [Uniform simple-path tail](https://github.com/GettysburgResearch/collatz/blob/aa6868996f6f30b12d91c367f7c6edcfd93784b2/research/astra-unconventional-20261126/boundary/TILTED_TRACE.md).

If \(xy\in C\) and the row in (1) exists, the exact common suffix gives
\[
 \frac{F(uv)}{F(xy)}=R_x(i)R_y(j),\qquad
 b(uv)=b(xy)+Q_i(x)+Q_j(y).                                         \tag{3}
\]
For the one-step update at an odd \(y\), necessarily \(F(xy)<3y/(3y+1)\). In fact all such lower-row products, as \(x\) ranges freely, must pass through an odd state at most \(B_y\) **before their credited meeting**, where any \(B_y\) with \(E(B_y)<\log(1+1/(3y))\) works. Their absolute odd grades have an upper bound depending only on \(C\), its chosen grade origin and \(y\). This follows either from (3) and uniform high-grade convergence, or by taking the largest grade of the finitely many possible low states in \(C\) and using monotonicity along the actual lower row. For bounded odd \(y\), both conclusions are uniform in \(x\).

In particular, on any fixed ordinary escaping forward ray all sufficiently late states admitting a factorization with an odd factor \(y\le K\) fail this credited one-step comparison for every such \(y\). Also, for fixed \(x,y\) with odd \(y\), there cannot be an unbounded sequence of indices \(i\) for which both physical columns \(T^i(x)y\), \(T^i(x)T(y)\) are calibrated to \(xy\) in \(C\). Their lower-row grades would be \(b(xy)+Q_i(x)\to\infty\), since every ordinary positive orbit has infinitely many odd departures, contradicting the upper bound. This last assertion is independent of the fate of \(x\). For the particular donor \(y=1\), matching \(x\) and \(2x\) at dates \(t,t-1\) with credit one gives \(T^t x=T^{t-2}x\) for \(t\ge2\), hence an eventual period dividing two. At \(t=1\), the same comparison forces \(x=1\). This elementary case does not need the escaping height.

A product can reach an arbitrarily large target after having first passed through the fixed low floor. What the finite obstruction excludes is a definite combination of a high-floor route, credited movement of the small physical factor, and a short total clock. The existing joint product constructions allow physical factors to decrease to power-smaller moving heights, with ordinary positive comparison proved there. The obstruction above gives no lower bound on the supply of calibrated rows at a bounded nontrivial factor state.
