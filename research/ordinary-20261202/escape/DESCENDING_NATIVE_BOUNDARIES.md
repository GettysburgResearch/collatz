# A smaller true boundary on an original trajectory

Write \(T(n)=n/2\) at even \(n\), and \(T(n)=(3n+1)/2\) at odd \(n\). Let \(b\) be a binary mark invariant under \(T\) on the positive integers. Call \(m\) a boundary when \(b(m)\ne b(m+1)\). Fix an odd cofactor class modulo \(2^K3^D\) eligible for a native tripling in [the two-arm theorem](ONE_TRIPLING_ON_EACH_NATIVE_ARM.md). In particular the class is a ternary unit if \(D>0\), and \(T^K(q),T^K(3q)\) are distinct affine functions on the binary cylinder. One may also leave odd cofactors unrestricted.

There are absolute \(a,c>0\) such that, with an exceptional set \(E\) satisfying \(\sum_{m\in E}1/m<\infty\), every boundary \(m\notin E\) has a **smaller actual boundary** \(3q\), where \(q\) belongs to the required class and occurs on an ordinary forward trajectory from \(m\) or \(m+1\). For all sufficiently large such \(m\),
\[
              m^{1/3}<3q < m\,2^{-c(\log_2 m)^a}.
\tag{1}
\]
The visited \(q\) and \(3q+1\) have the same mark, opposite that of \(3q\). The visit uses fewer than \(\frac12\log_2m+1\) shortcut steps and at least \(\lfloor(\log_2 m-1)^a\rfloor\) up to rounding the octave. The exceptional set can be chosen independently of the mark. Any fixed finite collection of eligible classes can be required for the same original pair. Cofactors in distinct classes of a common modulus give distinct smaller boundaries. The conclusion also applies above any finite set of ordinary edge exceptions, with finitely many additional low ranks.

There is a directed form for every ternary residue, as in the one-step chart of the two-arm theorem. It prescribes either ordered pair of marks at \((3q,3q+1)\), while requiring an actual visit on one of the original trajectories to \(T(q)\) or \(T(3q)\). The one-step predecessor \(q\) or \(3q\) need not itself be visited in this directed form.

## A moment strictly greater than one

The native two-arm proof extends from siblings to starting forms \(m,m+1\). Their initial grades are both zero and their initial offset is one. The first immediate grade contact simply offers the ordinary merger test. All later states, packets and restarts are the same as in that proof. Any adaptive start at which the unmodified arms have already fused certifies equal marks on that prefix.

Use the signed native grade separation \(H\), the two nonnegative reflected margins \(u,w\), and their expected square increments \(r_H,r_u,r_w\) from that proof. Let \(0<\gamma<1\), say \(1/2\), and \(B(t)=(2+t)^{1/4}\). In the grade-contact phase use
\[
 F=(1+\gamma)(H+3)^2-u^2-w^2.
\]
Before and at the stopping step \(H+3\ge u+w\), so \(F\ge\gamma(H+3)^2\). Its conditional drift is \((1+\gamma)r_H-r_u-r_w\), since the native gap is a martingale. Add the moving-window correction
\[
 (1+\gamma)\phi_{B(t)}(r_H)-\phi_{B(t)}(r_u)-\phi_{B(t)}(r_w)+3B(t).
\]
Its smoothed drift with \(F\) is at most \(-(1-\gamma)/2+o(1)\) uniformly over reachable states at time \(t\). The onset may depend on the prescribed class. Add \(c_0t+C_0\), with \(c_0>0\) sufficiently small and a fixed large constant \(C_0\), to obtain \(W\). Up to and including contact,
\[
 W\asymp 1+t+H^2,\quad |\Delta W|\le C\sqrt W,\quad
 \mathbb E[\Delta W\mid\mathcal F_t]\le-c_1
\tag{2}
\]
for the drift from sufficiently late times. Indeed, raw gaps and margins change by at most one and the corrections have absolute value \(O(B(t))\) at each end. The term \(c_0t\) covers \(B(t)^2\). The comparison constants and the limiting drift margin are independent of the class; its packet length changes the onset.

For \(p=1+\delta\) with sufficiently small absolute \(\delta>0\), Taylor's theorem in (2) gives
\[
 \mathbb E[W_{t+1}^p-W_t^p\mid\mathcal F_t]\le-c_2 W_t^{p-1}.
\]
In fact a large enough \(C_0\) makes both endpoints lie in \([W_t/2,3W_t/2]\); the quadratic remainder is at most \(C'p(p-1)W_t^{p-1}\). Take \(p<2\). Optional stopping bounds both the expected \((1+t+H^2)^p\) at grade contact and the expected sum of \((1+j)^{p-1}\) up to it by \(C(1+t_0+H_{t_0}^2)^p\) at a sufficiently late attempt start \(t_0\).

The scalar rescue lasts \(s=\lceil B(t)\rceil\) ticks at most. Its cost in the same weighted sum is \(O((1+t)^p)\). On a nonexceptional contact the conditional failure probability \(\rho(t)\) tends to zero. Bounded martingale increments give \(\mathbb E|H_{t+s}-H_t|^{4p}\ll s^{2p}\). Thus Cauchy–Schwarz bounds the expected restart weight times its failure indicator by
\[
 C\sqrt{\rho(t)}(1+t+H_t^2)^p.
\]
For late contacts the resulting coefficient on the starting weight is less than \(1/2\). At an exceptional-offset contact, time \(t\) costs \(O((2+t)^{2p})\); by (2) of the two-arm proof it occurs with unconditional probability \(O((2+t)^{-6})\), uniformly when deterministic initial waiting is introduced. The sum is finite. The finitely many early clock values contribute a constant as before. Summing over attempts and absorbing the restart factor bounds the expected total weighted clock. This is the only place an unconditional exceptional-event estimate is needed.

Now wait \(r\) ordinary ticks from the original roots before beginning any attempt, and denote its final absolute stopping clock by \(\sigma_r\). We obtain
\[
         \mathbb E(1+\sigma_r)^p\le C(1+r)^p.
\tag{3}
\]
Indeed \(H_r\) is a sum of bounded native martingale increments, so \(\mathbb E|H_r|^{2p}\ll (1+r)^p\). All offset candidates in a delayed attempt are still among the one-substitution pairs enumerated from time zero. Formula (3) therefore uses an absolute bound on exceptional restarts independent of \(r\). The expectation and constants concern binary input bits, with the fixed class allowed in the constant \(C\).

## Actual physical decrease

For \(2^N\le m<2^{N+1}\), take \(r=\lfloor N^a\rfloor\) with \(0<a<1-1/p\). By (3), the chance of failing to obtain a certificate by \(\lfloor N/2\rfloor\) is \(O(N^{-(1-a)p})\), summable in \(N\). Within this horizon every rank in the octave samples a complete period of each binary test exactly.

For either original native let \(J_t\) count its ordinary odd departures. Its bits are IID fair in each complete binary period, without any independence between the two arms. Choose \(\xi>0\) so that \((1/2+\xi)\log_2 3<1\). Except on probability \(O(e^{-c_3r})\), summably small over the octaves, both natives satisfy \(J_t\le(1/2+\xi)t\) throughout \(r\le t\le N/2\). The elementary affine formula gives
\[
    2^{-t}x\le T^t(x)\le 2^{-t}3^{J_t}x+(3/2)^t
\]
for each positive \(x\), since the added constants are dominated by the geometric sum with largest multiplier \(3/2\). Every visited state in this interval is at least \(2^{N/2}\) and at most \((m+1)2^{-c_4r}+(3/2)^{N/2}\). This also bounds the predecessor in the directed one-step chart up to absolute constant factors. Hence the eventual tripling boundary lies in (1), after reducing \(c\). Different initial marks and equal final states force at least one genuine native discrepancy \(b(q)\ne b(3q)\). For odd \(q\) the two numbers \(q,3q+1\) both flow to \(T(q)\), establishing the true boundary at \(3q\). Summability of the octave exceptions is precisely finite harmonic sum over the exceptional ranks.

A finite harmonic exception can include a prescribed minimum. Moreover the same estimate applies to the actual mark “eventually visits 5,” with its single ordinary defect. Thus (1) supplies no pointwise descent at the least exceptional boundary and does not assert the absence of a nonstandard component.
