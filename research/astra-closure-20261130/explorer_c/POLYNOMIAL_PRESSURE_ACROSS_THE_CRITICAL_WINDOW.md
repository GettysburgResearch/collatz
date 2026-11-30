# A polynomial additive-count test on opposite sides of the critical window

Write \(L=\log X\), \(G=\sqrt{L\log(2+L)}\), and \(\mu=2/\log(4/3)\). Use the [conditional finite split count](FIXED_TOTAL_RESET_MARKERS.md) at ordinary \(w\in[X,2X]\). The following statements are written, with the ordinary-orbit inputs sourced below.

1. For fixed \(A>0\) and \(0<\delta<\mu\), there are \(B,K>0\) such that, outside \(O_{A,\delta}(X/L^A)\) starts, **every** integer date \(\delta L\le N\le \mu L-BG\) has \(p_w(N)\ge L^{-K}\).
2. There are absolute constants \(K_*,B_*>0\) such that for **any fixed** \(K\ge K_*\), and all sufficiently large fixed \(B=B(K)>0\) (or any larger fixed value), at \(N=\lfloor\mu L+BG\rfloor\) full positive Collatz convergence is equivalent to
\[
                         \Pr_{[X,2X]}(p_w(N)\ge L^{-K})\to1.           \tag{1}
\]
The existence of even one unbounded octave subsequence on which the proportion tends to one suffices. Thus for \(A=1\), \(\delta=1\), a single fixed exponent can be chosen on both sides by enlargement. The positive and negative window coefficients need not coincide; they too may be made equal by enlargement. The earlier [subexponential theorem](CRITICAL_ORDINARY_PRESSURE.md) gives a weaker quantitative lower bound throughout the intervening window.

The earlier [one-source parity test at a late clock](https://github.com/GettysburgResearch/collatz/blob/aea80e35b6fc23cc909252a23e1ef5c945e1ca7e/research/astra-full-proof-20261128/mass/MODERATE_PARITY_AT_ONE.md) detects failure to reach one through an upper grade tail or a signed first moment at shifts much larger than the square-root-logarithmic window. The [prior postminimum comparison](https://github.com/GettysburgResearch/collatz/blob/c23f820a1c2a1b9a6ab109e8bd47c6d3d6f49a0d/research/astra-open-range-20261130/explorer_b/ORDINARY_POSTMINIMUM_GRADE.md) uses a strip wider than the diffusive scale. The probability in (1) measures the fixed-total split with exact endpoint addition.

## Two prospective tests before the critical clock

Retain the high-rank ordinary grade band and first prospective test in the proof of [the critical ordinary theorem](CRITICAL_ORDINARY_PRESSURE.md), with \(J=0\) and its first backward window coefficient denoted by \(B_0\). Use the longer fixed template from the [grade bridge](ENTROPY_COST_OF_A_TWO_ARM_GRADE_BRIDGE.md). Outside the specified exceptional set, for each \(N\) the first test finds a date \(j\in[N-B_0G-O(1),N-(1-b)B_0G+O(1)]\) with genuine third intercept at most a fixed \(K_0\). At this stage only that bound is needed. For every candidate date \(j\), ordinary grade \(q\) in its band, and integer \(d\le K_0+1\), the candidate physical state is \(z=\lfloor\alpha w\rfloor+d\), \(\alpha=3^q2^{-j}\). The true state at the chosen date belongs to this list since its intercept is bounded.

Fix the desired terminal date range with upper endpoint \(\mu L-BG\). The new \(B\) can be arbitrarily large relative to \(B_0\). Thus \(\alpha\le1\) and
\[
        \log(\alpha X)\ge (\nu B-C_A)G
                     \ge (N-j)\log2
\]
for every such candidate; the second inequality follows from \(N-j\le B_0G+O(1)\) and a sufficiently large \(B\). The ordinary source distribution is consequently bounded above by an absolute constant times uniform on ANY prescribed test of \(z\bmod 2^{N-j}\), by the same image-interval counting argument.

Start the fresh one-arm intercept at \(K_0\). Test for a bounded-intercept reset marker in the **last** \(h=\lceil D\log(2+L)\rceil\) bits of this duration. The one-arm small-power moment at the start of that last window is uniformly bounded by its contraction, regardless of the preceding duration. Its unconditional fair failure probability is therefore \(O(e^{-ch})\) by the marker-avoidance lemma. Unlike the first scan there are now only polynomially many candidates (dates \(N,j\), grade \(q\), bounded offset \(d\)). Choose \(D\) to pay for all of them with \(O(L^{-A})\) remaining. This is a union of prospective tests under the original source measure, without conditioning a uniform distribution on the actual first marker. Monotonicity transfers the large starting intercept to the actual smaller one.

For the resulting late marker \(i=N-O_A(\log L)\) the physical grade band gives \(|Q_i-i/2|\le C_A G\), and \(i\ge\delta L/2\). The simultaneous-grade bridge and subsequent actual even-total repair, inequality (3) of the [bridge proof](ENTROPY_COST_OF_A_TWO_ARM_GRADE_BRIDGE.md), cost at most \(C(\log i+G^2/i+N-i)=O_{A,\delta}(\log L)\) in the negative log probability. This proves part 1.

## A finite test a square-root-logarithmic window past the critical date

Only ordinary first-minimum tightness and the tight diffusive preminimum grade are used here. If \(m\) is the global minimum, \(\tau\) its first date, the required outside statements are
\[
        m=O_{\Pr}(1),\qquad \tau/L\to\mu,\qquad
        (Q_\tau-\tau/2)/\sqrt L=O_{\Pr}(1).
\]
Here \(O_{\Pr}(1)\) denotes tightness in ordinary octaves. See the prior [one-arm first-minimum path result and its source scope](../../astra-unbounded-20261130/explorer_b/TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md), PR226 head `659b2cd58306ef98ba78571a73402f7da55d4107`, especially the tightness proof and specialization to the endpoint, and its underlying [Leen v2](https://doi.org/10.5281/zenodo.23269488). No independence conditional on a Collatz component is required. The simple preminimum height product has logarithmic correction \(O(1+\log(1+\tau))\); substituting its endpoint \(m\) and the three quoted estimates shows \(\tau-\mu L=O_{\Pr}(\sqrt L)\).

If all starts converge, the first minimum is one. With probability tending to one the cycle already runs at the last possible fixed-template date before \(N\), for any \(B>0\), since \(G/\sqrt L\to\infty\). Choose its even phase within a bounded number of ticks of the deadline. Its grade deviation is \(O_{\Pr}(\sqrt L)\). Inequality (3) in the bridge gives \(-\log p_w(N)\le C\log L+O_{\Pr}(1)\); enlarging the absolute exponent proves (1).

If some start is bad, the [positive lower ordinary precursor fraction](https://github.com/GettysburgResearch/collatz/blob/def68702d650c69f778c8e043defcf243273691f/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md) gives positive bad mass in every large octave. By the quoted tightness choose a fixed positive fraction of bad starts with \(m\le M\), \(|\tau-\mu L|\le C_1\sqrt L\), and \(|Q_\tau-\tau/2|\le C_1\sqrt L\). These constants may depend on that fraction. For \(a=\log2/\log(10/3)>1/2\) the positive path from bad \(m\) has \(Q_l(m)\ge al-O_M(1)\). At the prescribed date the third-arm grade therefore exceeds \(N/2+(a-1/2)BG/2\) on this positive mass for all sufficiently large \(X\). Hoeffding on the free Haar arm gives
\[
                 p_w(N)\le\exp(-c B^2G^2/L)\le L^{-cB^2}
\]
for an absolute \(c>0\). The bad mass affects the onset but not this \(c\). Choose \(cB^2>K\). This contradicts (1) along every unbounded subsequence, proving the reverse implication.

The resulting open step is the propagation of a **polynomial**, density-one lower bound from \(\mu L-BG\) to \(\mu L+BG\). The even-extension identity permits passage across the interval at loss exponential in \(G\). The entropy-controlled grade bridge pays only logarithmic cost for a grade deviation of order \(G\), but it still needs the actual terminal intercept and reset template (or another arithmetic realization of the endpoint sum). A positive proportion of physical starts may already have passed their first all-time minimum by the negative side if its coefficient is zero; no unrestricted Haar input is available after that minimum.
