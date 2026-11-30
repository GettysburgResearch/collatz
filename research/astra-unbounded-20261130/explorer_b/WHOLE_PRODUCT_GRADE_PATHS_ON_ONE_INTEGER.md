# Two entire factor count paths at a true product landing

Write \(J_i(x)\) for the number of odd departures on the first \(i\) shortcut dates and extend it to real \(i\ge0\) by linear interpolation. Let \(t(x)\) be the first date attaining the global minimum \(m(x)\), and \(k(x)=J_{t(x)}(x)\). Write \(W_x(v)=2(J_{vt(x)}(x)-vt(x)/2)/\sqrt{\mu\ln x}\), for \(0\le v\le1\), with \(\mu=1/(\ln2-(\ln3)/2)\). All time comparisons use the ordinary shortcut trajectory, including its even steps.

**Source-qualified written theorem.** Fix \(0<\theta_1<\theta_2<1/2\), and mark a prime anchor \(u\mid N\) in \((X^{\theta_1},X^{\theta_2}]\) of an ordinary integer \(X<N\le2X\). Put \(L=\ln X\). Use its distinct actual factorizations
\[
       p=us,\qquad q=N/(us),\qquad
       e^{L^{.70}}<s\le e^{L^{.73}},\qquad s\mid N/u\text{ prime}.
\]
Their number is asymptotic in incidence probability to \(\lambda_S\sim .03\ln L\). For \(d>0\), let \(s_d\) be the first raw date with \(T^{s_d}N<2d\). On the nonexceptional anchored integers all relevant dates precede the first minimum and satisfy \(d\le T^{s_d}N<2d\). Fix any two positive-mass ordinary minimum labels \(a,b\) and any clock modulus \(B\). Outside an arbitrarily small exceptional proportion of the anchored integers, there are \(\gg\lambda_S\) factorizations with \(m(p)=a,m(q)=b\) for which the same two factors satisfy all the following conditions to arbitrarily small fixed tolerance \(\epsilon>0\):
\[
\begin{split}
 |t(q)-s_p|+|t(p)-(t(N)-s_p)|&<\epsilon\sqrt L,\\
 \max_{0\le j\le\min(t(q),s_p)}|J_j(q)-J_j(N)|&<\epsilon\sqrt L,\\
 \max_{0\le j\le\min(t(p),t(N)-s_p)}
 |J_j(p)-(J_{s_p+j}(N)-J_{s_p}(N))|&<\epsilon\sqrt L .
\end{split}                                                            \tag{1}
\]
Each one-sided choice for either of the two signed clock differences is possible simultaneously. The four residues \((k(q),t(q),k(p),t(p))\bmod B\) can be prescribed as functions of \((N,u)\). The implicit lower proportion can depend on these fixed parameters and the permitted exceptional proportion. A standard slow diagonal makes the tolerance and exceptional proportion tend to zero, while retaining arbitrarily many choices on each remaining anchored integer. The anchored theorem and its unbalanced empirical variant below use no RH.

## Empirical path measures before target selection

Let \(\mathcal M_B(x)=(m(x),W_x,k(x)\bmod B,t(x)\bmod B)\). Let \(\Gamma_B\) be ordinary minimum law times standard Wiener measure on continuous paths starting at zero times uniform measure on the clock residue pair. The marked list on each anchored integer satisfies
\[
  \frac1{\#\{s\}}\sum_s\delta_{(\mathcal M_B(us),\mathcal M_B(N/(us)))}
  \longrightarrow \Gamma_B\otimes\Gamma_B
\]
in incidence probability for the weak topology. In the unbalanced two-prime divisor sampling of [the ordinary divisor theorem](FACTORIZATIONS_OF_ONE_ORDINARY_INTEGER.md), the full corresponding empirical measure likewise converges in probability on ordinary integers; the latter assertion does not require an eligible anchor. In both cases the list is made on one fixed product before averaging over the outer source.

To see this, apply the [time-weighted prime/ordinary rectangle theorem](TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md) to each factor mark in the first and second incidence moments of the [balanced](BALANCED_FACTORS_AT_THE_TRUE_PRODUCT_CUT.md) or ordinary divisor theorem. In the anchored second moment \(N=rus_1s_2\), and the four marks are at \(us_1,rs_2,us_2,rs_1\). On the independently subdivided rectangle, remove each centered mark against two separate bounded coordinate tests, fixing the remaining variables at that step. The same peeling works for the disjoint four-prime moment of the ordinary divisor theorem. All earlier collision, cell and cardinality estimates apply unchanged. Thus the integral of every fixed bounded continuous tensor test converges in probability to its product-law integral. To obtain weak convergence in the separable path space, use a countable convergence-determining collection on each factor and tightness: marginal empirical tail masses are small in expectation on suitable compact sets by the positive one-rectangle tightness proof. Finite products and compact approximation then suffice. In particular, for any finite list of open cells of strictly positive \(\Gamma_B\otimes\Gamma_B\)-mass, every cell receives a positive lower proportion simultaneously with probability tending to one. One can use nonnegative continuous functions inside the cells, avoiding any condition on their boundaries.

## The two conditional target curves

At the anchor set \(r=s_u\), \(\tau=t(N)\), and define
\[
 G_1(v)=\frac{2(J_{vr}(N)-vr/2)}{\sqrt{\mu\ln(N/u)}},\qquad
 G_2(v)=\frac{2(J_{r+v(\tau-r)}(N)-J_r(N)-v(\tau-r)/2)}
                   {\sqrt{\mu\ln u}}.                                 \tag{2}
\]
Both curves start at zero. Their joint family is tight under the anchored incidence law. Indeed the incidence marginal on ordinary integers has uniformly bounded density, the ordinary \(W_N\) is tight, and the two affine restrictions of a compact set of continuous functions form a compact family after allowing all cut fractions in \([0,1]\) and the bounded normalizing ratios. The [balanced local comparison](BALANCED_FACTORS_AT_THE_TRUE_PRODUCT_CUT.md) gives \(s_u-s_{us}=\mu\ln s+o_{\Pr}(\sqrt L)=o_{\Pr}(L)\) uniformly. The scalar clock satisfies \(\tau/L\to\mu\). Compact equicontinuity thus shows that replacing \(r\) in (2) by \(s_p\), and denominators by \(\sqrt{\mu\ln q},\sqrt{\mu\ln p}\), changes both curves by \(o_{\Pr}(1)\) in uniform norm, simultaneously for all switches. Denote the resulting actual product curves by \(G_{1,p},G_{2,p}\).

The uniform-norm support of Wiener measure is the whole space of continuous functions starting at zero. For instance, a piecewise linear approximation may be covered on a fine partition by open endpoint boxes and independent Brownian bridge tubes with positive probabilities. Cover a compact set of target pairs (2) of incidence probability at least \(1-\delta\) by finitely many small balls around deterministic paths. Their slightly larger factor mark cells, including any assigned discrete labels, have strictly positive limiting mass. The empirical statement therefore supplies a positive proportion of the switches with
\[
                 \|W_q-G_{1,p}\|_\infty+
                 \|W_p-G_{2,p}\|_\infty<\gamma                       \tag{3}
\]
for any fixed \(\gamma>0\) and all retained anchors. The orientation of the factor order is explicit in (3). Fix the compact mass and mesh before taking the source limit. A finite enlargement of the tests covers all choices of clock residues.

## Converting path endpoints and actual raw dates

In natural logarithms let \(C_j(x)=\sum_{i<j,\,T^i x\ {\rm odd}}\ln(1+1/(3T^i x))\). The exact gain equation is
\[
       \ln T^jx=\ln x-j/\mu+(\ln3)(J_j(x)-j/2)+C_j(x).
\]
On the true first-minimum simple path the total positive correction is uniformly bounded by the prior simple-prefix reciprocal estimate. Thus on any fixed minimum label,
\[
 W_x(1)=\frac{t(x)-\mu\ln x}{\sigma\sqrt{\ln x}}
        +O_{m(x)}((\ln x)^{-1/2}),\qquad
 \sigma=\tfrac12(\ln3)\mu^{3/2}.
\]
At \(r'=s_p\), write \(y=T^{r'}N\in[p,2p)\). Applying the gain equation up to this date gives
\[
 G_{1,p}(1)=\frac{r'-\mu\ln q}{\sigma\sqrt{\ln q}}+O(L^{-1/2}),
\quad
 G_{2,p}(1)=\frac{\tau-r'-\mu\ln p}{\sigma\sqrt{\ln p}}
                   +O_{m(N)}(L^{-1/2}).
\]
The second estimate uses the true suffix from \(y\) to \(m(N)\) and \(\ln(y/p)=O(1)\). The ordinary minimum law allows truncation of \(m(N)\) before the argument. The two clock errors in (1) are now \(O(\gamma\sqrt L)+o(\sqrt L)\). Their signs can be prescribed by shifting the two target curves (2) by independent small signed linear functions \(c v\) and choosing the approximation mesh smaller than \(|c|/4\). After this shift (3) and the required small tolerance still hold by reducing \(|c|\) first.

For each shared raw date \(j\le\min(t(q),r')\), take \(v=j/t(q)\) in the first comparison of (3). The corresponding raw product date differs from \(j\) by at most \(|t(q)-r'|\). The centered interpolated count has Lipschitz bound \(1/2\) in raw time. This bounds that count error by \(O(\gamma\sqrt L)+o(\sqrt L)\), uniformly in \(j\). The second comparison works identically on the true suffix. This proves (1). In particular the concatenation of the two actual **parity words** of \(q,p\) has a cumulative odd-count path uniformly close, on this scale, to the product's cumulative path up to its minimum, with the excess word length bounded on the same scale. The arithmetic product \(pq=N\) is exact.

The incidence count is \(O(X)\), so all but \(o(X)\) ordinary integers pass each fixed empirical measure test at all the balanced anchors they possess. The possible exceptional proportion in conditional target selection can separately be made arbitrarily small. Every positive-density forward component has positive ordinary density of anchor-eligible members by the earlier bounded multiplicative no-anchor test. All these conclusions concern chronological counts. They give neither a bound on the edit distance between the two parity words nor a common integer endpoint of their physical trajectories. The unrounded product state at the switch can still differ from \(p\) by order \(p\).
