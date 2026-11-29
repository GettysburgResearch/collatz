# Matching the odd and raw clocks of an ordinary product and its two factors

Let \(T(n)=n/2\) for even \(n\), \(T(n)=(3n+1)/2\) for odd \(n\), and let \(Q_t(n)\) count the odd departures before date \(t\). Put
\[
 m(n)=\min_{t\ge0}T^t n,\qquad \tau(n)=\min\{t:T^t n=m(n)\},\qquad k(n)=Q_{\tau(n)}(n).
\]
Sample \(p,q\) independently with harmonic weights on the balanced boxes \((P,Pe^W],(Q,Qe^W]\), where \(L=\ln(PQ)\), \(\ln P,\ln Q\ge\eta L\) for fixed \(\eta>0\), and \(W=L^d,\ 2/3<d<1\). Both factors run through all positive integers in their boxes. Write \(b\) for the ordinary natural density of the basin of \(1\), \(c\) for the sum of the densities of the basins of *other* positive cycles, and \(e=1-b-c\). The proper first-minimum law gives these densities, and the positive-predecessor theorem gives positive density to each nonempty component. [Ordinary minimum and phase results with source details](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-critical-rigidity-20261128/ordinary/SYNCHRONOUS_PHASE_DISPERSION.md)

**Source-qualified written theorem.** Fix \(1/2<\theta<1\) and set \(H=\lfloor\mu\ln(pq)+L^\theta\rfloor,\ \mu=2/\ln(4/3)\). Test the following two events by finite positive-integer iteration.

* \(E_H\): there are \(s,t\ge0,\ s+t\le H\), with \(T^s p=T^tq=1\) and \(Q_{s+t}(pq)=Q_s(p)+Q_t(q)\).
* \(N_H\): the two factors first reach \(1\) at \(s,t\) with \(s+t\le H\), and \(Q_{s+t}(pq)<Q_s(p)+Q_t(q)\).

Then
\[
                 \Pr(E_H)\longrightarrow b^2c/2,\qquad
                 \Pr(N_H)\longrightarrow b^2(b+c)/2.                 \tag{1}
\]
Removing the deadline gives exactly the same two limits. A positive limit of the first test is equivalent to the existence of another positive cycle. In particular that test does not require witnessing a repetition in the product. No estimate here establishes the numerical values of the two frequencies without knowing the basin masses.

## Diffusive defect of product clocks

Set \(\alpha=\log_2 3,\ \gamma=1/\ln(4/3),\
\sigma^2=2(\ln3)^2/\ln^3(4/3),\ v=\sigma/\alpha\). For \(n\) write
\[
 S(n)=\log_2 n+\alpha k(n)-\tau(n).
\]
It equals \(\log_2 m(n)\) less the sum over odd departures \(x\) before the minimum of \(\log_2(1+1/(3x))\). The departed states are distinct. Uniform simple-orbit sparsity bounds these losses by an absolute constant even on arbitrary finite simple prefixes: sum the bound \(O(M^{1-\delta})\) on distinct states in \([M,2M]\) against \(O(1/M)\) over dyadic \(M\). Thus \(S\) is bounded on each fixed minimum. The imported one-source theorem gives, on \(m(n)=a\), the standard Gaussian limit of \((\tau(n)-\mu\ln n)/(\sigma\sqrt{\ln n})\) with unnormalized mass \(p_a\). The same holds for \((k(n)-\gamma\ln n)/(v\sqrt{\ln n})\), by the definition of \(S\) and \(\alpha\gamma=\mu-1/\ln2\). Natural prefix laws give the analogous laws in macroscopic subintervals by subtraction and on harmonic log boxes by partial summation. [Leen, *Brownian motion in Collatz orbits*, original minimum-time law](https://doi.org/10.5281/zenodo.23269488) · [Uniform simple-prefix reciprocal estimate](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/arithmetic/CRITICAL_GRADE_TAIL.md)

Let \(\Delta\) of any mark denote its value at \(pq\) minus its values at \(p,q\). For every fixed triple of minima \((a_1,a_2,a_3)\), in this order \(p,q,pq\),
\[
 \left.\frac{\Delta k}{\sqrt L}\ \right|\ (m(p),m(q),m(pq))=(a_1,a_2,a_3)
     \quad\Longrightarrow\quad {\mathcal N}(0,2v^2)                   \tag{2}
\]
with unnormalized mass \(p_{a_1}p_{a_2}p_{a_3}\). Zero-mass triples mean convergence of the corresponding subprobability measures to zero.

Here the factor and product Gaussian clocks require joint independence at *moving* characters, which does not follow by substituting moving parameters into an assertion for fixed characters. Fix a real \(u\), set \(z_L=\exp(iu/\sqrt L)\), and define
\[
 G_L(n)=1_{m(n)=a_3}\,z_L^{k(n)},\qquad
 B_L(n)=G_L(n)n^{-iu\gamma/\sqrt L}-p_{a_3}\exp(-u^2v^2/2).
\]
Above \(a_3\), \(G_L(x)=z_L^{x\bmod2}G_L(Tx)\). Indeed a trajectory whose minimum is \(a_3\) cannot attain it at its initial \(x>a_3\), and membership is preserved at that edge for the same reason. Uniformly on product shells \(X\) with \(\ln X/L\to1\), the two conditions of [the balanced factor proof](BALANCED_FACTOR_SYMMETRY.md) hold for \(B_L\) in the following form.

1. For every fixed smooth compactly supported \(\chi\) on \((0,\infty)\), the supremum over \(\xi\in\mathbb R\) of the continuous-shell Mellin coefficient of \(B_L(\lfloor x\rfloor)\chi(x/X)\) tends to zero (measure \(dx/x\)). At bounded frequencies use the one-source law above on each fixed macroscopic subinterval of the shell, since \(\ln n/L\to1\) uniformly there. Finite step approximation transfers it to compact frequency families, after removing the harmless constant phase \(X^{-i\xi}\). At unbounded frequencies the PR219 moving-band estimate applies to \(G_L\) with constants uniform over **all** unit branch twists at the fixed defect cutoff \(a_3\). Pass from circle modes to real frequencies by absorbing a bounded residual modulation into the cutoff and taking a fixed trigonometric approximation on each log octave. In the demodulating factor one may replace \(\lfloor x\rfloor\) by \(x\) at cost \(O_u(1/(X\sqrt L))\) on the shell; the resulting frequency shift is bounded. The subtracted constant also has high-frequency decay. [PR219, including uniform unit branch twists](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md)
2. On smoothing gaps \(h=X^{o(1)}\), a same-date equal-grade merger before \(\tfrac14\log_2X+O(1)\) preserves \(G_L\) exactly, since both traces remain above the fixed cutoff up to this time. It preserves the demodulated observable up to \(O_u((h+1)/(X\sqrt L))\). Hence it costs \(o(1)\) in the absolute normalized smoothing budget of the balanced factor proof.

At each fixed number of prime marks, all product shells used in that proof have \(\ln X=L+O(W)+O_k(L^b)=(1+o(1))L\), where \(2/3<a<b<d\) are its marking exponents. The other estimates do not depend on \(B_L\) apart from its uniform boundedness. Thus its correlation against arbitrary separated bounded factor weights tends uniformly to zero. Taking factor weights to be their own centered-clock characters with minimum indicators proves the joint Gaussian formula: on subsequences \(\ln P/L\to\lambda\), the three centered grades divided by \(\sqrt L\) have independent normal limits of variances \(v^2\lambda,v^2(1-\lambda),v^2\) respectively, with the displayed triple mass. Formula (2) is independent of \(\lambda\). Also \(\Delta\tau=\alpha\Delta k-\Delta S\) exactly, with \(\Delta S=O_{a_1,a_2,a_3}(1)\).

## The integer lap equation

Both tests require \(m(p)=m(q)=1\). Set \(s_0=\tau(p),\ t_0=\tau(q)\). The eligible dates are \(s_0+2i,t_0+2j\), with odd counts \(k(p)+i,k(q)+j\), since \(1\to2\to1\). Only the nonnegative sum \(l=i+j\) matters. In discussing each possible product component fix its global minimum \(a=m(pq)\).

Suppose the product reaches an additional cycle. Choose any fixed cycle phase reached from \(a\) after \(h_0\) steps and \(k_0\) odd departures. Put \(d_t=\Delta\tau+h_0,\ d_k=\Delta k+k_0\). Let one lap from that phase have length \(U\) and \(K\) odd steps, write \(K_r\) for the odd count through \(r\) steps, \(0\le r<U\), and put \(D=2K-U\). Every extra cycle has all states at least \(3\). Its exact product formula gives
\[
  K\ln3<U\ln2=\sum_{x\ {\rm odd\ in\ lap}}\ln(3+1/x)
      \le K\ln(10/3)<2K\ln2.
\]
Thus \(D>0,\ \alpha K-U<0\). After \(h\ge0\) full laps and \(r\) more steps the two raw and odd clocks agree precisely when
\[
              Dh=d_t-2d_k+r-2K_r,\qquad l=d_k+Kh+K_r,\quad l\ge0.   \tag{3}
\]
The walk \(2K_r-r\) goes from \(0\) to \(D\) in steps of size one. Each residue modulo \(D\) has a representative among its values for \(0\le r<U\). Choose \(r\) to make \(h\) in (3) integral. Uniformly over the finitely many phases,
\[
                h=\frac{(\alpha-2)d_k+O_{a,U}(1)}{D},\qquad
                l=\frac{(\alpha K-U)d_k+O_{a,U}(1)}{D}.              \tag{4}
\]
As \(\Delta k\to-\infty\) both quantities are nonnegative, and \(i=l,j=0\) supplies actual factor dates. As \(\Delta k\to+\infty\), \(h<0\) for every choice. One can take the chosen phase to be the first cycle entry after \(a\). If \(a\) itself is cyclic, any earlier cyclic visits preceding its first attainment occupy at most one lap. They have bounded offsets from that first attainment and give only bounded defects in a witness. On the standard cycle \(D=0\); its two phases give at most two possibilities for \(d_t-2d_k\), likewise forcing bounded \(\Delta k\). This treats cyclic witnesses on all product fates.

For a witness at a nonperiodic product vertex \(y=T^{s+t}(pq)\), write \(C_j(x)=\sum\ln(1+1/(3w))\) over its odd departed states with multiplicity up to date \(j\). Subtract the three exact logarithmic orbit identities, using \(pq=p\cdot q\), \(T^s p=T^t q=1\), and the matched clocks. We obtain \(\ln y=C_{s+t}(pq)-C_s(p)-C_t(q)\le C_{s+t}(pq)\). Every state departed by the product is distinct, since a repetition would already put it on a cycle. The simple-prefix bound gives \(y\) in an absolute finite set. At fixed \(a\), a visit to such a nonperiodic \(y\) has bounded time and odd-count offsets from the first attainment of \(a\): if \(y\) occurs first, follow its deterministic path to that first \(a\); otherwise follow \(a\) to the unique occurrence of \(y\). At the witness the two factor offsets are \(2l,l\), so \(\Delta\tau-2\Delta k\) belongs to a finite set. The bound on \(\Delta S\) then bounds \(\Delta k\). By (2) this costs zero in the limit on each fixed triple. In fact [the ordinary escape loss estimate](https://github.com/GettysburgResearch/collatz/blob/0fdfe90e5183338fea86d80f8f05497b3900846f/research/astra-open-horizon-20261129/explorer_c/JOINT_ESCAPE_AND_CYCLE_LOSS_BUDGET.md) gives \(C_{s+t}(pq)<\ln2\) on an escaping product, forcing \(y=1\) and ruling out such a witness altogether. Formula (1) only needs the preceding nonnumerical bound.

By (2), an additional-cycle triple contributes half its mass, and all other triples contribute zero. The selected witness in (4) has \(s+t=s_0+t_0+O_{a,U}(|\Delta k|+1)=\mu\ln(pq)+O_{\Pr,a,U}(\sqrt L)\). Hence the proposed finite deadline retains each contribution. Truncating the proper law of the product minimum at finitely many \(a\) and then releasing the truncation proves the first limit in (1).

## The strict sign at the first two visits

At \(n_0=s_0+t_0\) set \(J=Q_{n_0}(pq)-k(p)-k(q)\). A negative \(J\) gives
\[
                  \ln T^{n_0}(pq)=J\ln3+C_{n_0}(pq)-C_{s_0}(p)-C_{t_0}(q).
\]
If the product endpoint there is nonperiodic, a negative \(J\) bounds its height by an absolute constant. On an escaping product the global loss bound even gives \(T^{n_0}(pq)<1\) for \(J<0\), which is impossible. Without this numerical input, at fixed \(a\) the finite-height endpoint has bounded offsets from \(\tau(pq)\) as above, so \(\Delta\tau\), hence \(\Delta k\), is bounded. This suffices to discard that case.

If the product is in the basin of a fixed cycle and \(\Delta k\to+\infty\), then \(\Delta\tau\to+\infty\). At date \(n_0\) it is still before its minimum; any possible cyclic part before the first minimum has bounded length. Thus the negative sign is negligible in that half. If \(\Delta k\to-\infty\), then \(n_0\) is after the minimum and cycle entry, by a diverging number of dates. The periodic odd count at the remaining time \(-d_t\) is \((-d_t)K/U+O_U(1)\). Consequently
\[
                     J=(1-\alpha K/U)\Delta k+O_{a,U}(1)<0
\]
eventually, since every positive cycle has \(\alpha K<U\), including \(1,2\). Formula (2), fixed-minimum truncation and \(s_0+t_0=\mu\ln(pq)+O_\Pr(\sqrt L)\) now give the second limit.

## Verification

The [local Lean kernel](ProductLapClock.lean) proves the equivalence of the two integral clock constraints with their cleared lap equation, the fixed-grade necessity on the standard cycle, and a discrete crossing lemma for the phase walk. The [finite replay](check_product_lap_clock.py) checks these arithmetic identities on abstract lap schedules and tests the two ordinary clocks directly for a finite positive-integer range. Neither finite verification checks the number-theoretic limiting arguments, the analytic source inputs, or the existence of an additional ordinary cycle. [Receipt](../../../reports/astra-open-horizon-20261129/explorer_b/product-lap-clock-replay.txt)

## A finite cyclicity certificate from the four-thirds residue bound

There is a stronger pointwise conclusion for both finite tests. Whenever either test succeeds, its product endpoint \(T^{s+t}(pq)\) is already cyclic. This conclusion also applies to any number of positive factors \(a_1,\ldots,a_r\) with prescribed dates \(s_i\) satisfying \(T^{s_i}a_i=1\). Put \(n=\prod_i a_i,\ s=\sum_i s_i,\ J=Q_s(n)-\sum_i Q_{s_i}(a_i)\). If \(J\le0\), then \(T^sn\) is cyclic.

Indeed a nonperiodic endpoint \(y=T^sn\) forces every departed product state to be distinct and greater than one. Departure from \(1\) would already put the product on the standard cycle. The finite-path residue bound of Nikzad, Frinkle and Bagherzadeh gives \(\exp C_s(n)<4/3\) for exactly these hypotheses. Subtracting the finite multiplicative identities gives
\[
  y=3^J\exp\!\left(C_s(n)-\sum_i C_{s_i}(a_i)\right)<(4/3)3^J.
\]
For \(J\le0\) this yields \(y=1\) or an impossible positive height below one. Either contradicts a nonperiodic endpoint. The finite tests use the genuine endpoint equality of all factors and the positive product identity. Verification in this packet is a written deduction from the cited external bound. Its published finite computations have not been independently replayed here. The limiting formulas (1) and (2) retain their separate proofs above. [Nikzad, Frinkle and Bagherzadeh, *On Bounds for Reciprocal Sums and Residues in Collatz Orbits, and Their Consequences*, Theorem 2.22, printed pp. 35–36](https://hexagonmath.org/pdf/2611.00033v1)
