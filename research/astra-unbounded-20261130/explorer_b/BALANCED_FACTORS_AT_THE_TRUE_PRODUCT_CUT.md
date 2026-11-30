# Splitting the two native minimum clocks at a balanced physical cut

Use the shortcut map, \(A_B\), \(\Lambda_B\), \(\mu\), \(\sigma\), and the auxiliary prime band \(\mathcal S=\{s\text{ prime}: e^{L^{.70}}<s\le e^{L^{.73}}\}\) from [the ordinary divisor law](FACTORIZATIONS_OF_ONE_ORDINARY_INTEGER.md), with \(L=\ln X\). Fix \(0<\theta_1<\theta_2<1/2\). An anchor is a prime \(u\mid N\) in \((X^{\theta_1},X^{\theta_2}]\). On each such pair \((N,u)\), use all the divisors and actual complements
\[
             p=us,\quad q=N/(us),\qquad s\in\mathcal S,\quad s\mid N/u.
\]
Both factors have logarithm comparable to \(\ln N\) with constants depending only on \(\theta_1,\theta_2\). The small auxiliary prime varies and the balanced anchor is fixed throughout the factorization list of that integer.

**Source-qualified written theorem.** Under uniform sampling of the incidences \((N,u)\), \(X<N\le2X\), the list contains \((1+o_{\Pr}(1))\lambda_S\) distinct factorizations and the empirical joint law of \((A_B(p),A_B(q))\) converges in probability to \(\Lambda_B\otimes\Lambda_B\). The separate terminal-correction version of the ordinary divisor law holds too. For all but \(o(X)\) ordinary \(N\), **every** balanced prime anchor it possesses passes each fixed accuracy test, since an exceptional integer with an exceptional anchor creates at least one exceptional incidence. Existence of an anchor is a separate condition.

Write \(s_p\) for the first raw date with \(T^{s_p}N<2p\). Fix any two positive-mass minimum labels \(a,b\) and a modulus \(B\). Outside an arbitrarily small exceptional proportion of the anchor incidences, there are \(\gg\lambda_S\) distinct factorizations with \(m(p)=a,m(q)=b\) and both errors
\[
       t(q)-s_p,\qquad t(p)-(t(N)-s_p)                                 \tag{1}
\]
within any fixed tolerance times \(\sqrt L\). The implicit lower proportion may depend on that tolerance and the permitted exceptional proportion. The sign of **each** error may be chosen independently. The four individual first-minimum clock residues of the two factors may be prescribed, even as functions of \((N,u)\). Thus the sum of each clock may in particular be made congruent to the product's corresponding clock. The result splits the actual product orbit, with \(T^{s_p}N\in[p,2p)\), and uses genuine first minima of both factors. It does not use RH.

## Concentration for a fixed anchored integer

Let \(V_A(N)\) count anchors and \(\lambda_A=\sum_{X^{\theta_1}<u\le X^{\theta_2},\ u\ \mathrm{prime}}1/u\to\ln(\theta_2/\theta_1)>0\). The total number of incidences is \((\lambda_A+o(1))X\) by the elementary multiple count. Compute the second moment of a bounded empirical tensor test under this incidence measure, normalizing the sum over \(s\) by \(\lambda_S\). Repeated small primes cost \(O(1/\lambda_S)+o(1)\). For distinct marked primes \(s_1,s_2\) one has literally
\[
 N=r u s_1s_2,\qquad (p_1,q_1,p_2,q_2)=(u s_1,r s_2,u s_2,r s_1).
\]
Divide the three prime variables into cells of ratio \(1+\xi\) and freeze the two endpoints of the \(r\)-interval as in the ordinary divisor proof. The rounding error in all intervals, summed over the tuples and normalized, is \(O(X^{\theta_2-1+o(1)})\), and the deleted boundary strips cost \(O(\xi)+o(1)\). At the outer band endpoints the harmonic loss in each end cell is \(O_\xi(1/\ln P)\) for its height \(P\). Thus each variable in a cell tuple is sampled independently inside its own fixed-ratio interval. The two long variables \(r,u\) have log sizes comparable to \(L\) and the other two variables are primes of log size between \(L^{.70}\) and \(L^{.73}\). Every one of the four marks is therefore eligible for the unconditional prime/ordinary or two-prime rectangle lemma of the companion proof. After fixing the variables outside any chosen mark, all three remaining marks are functions of at most one of its two free variables. Center and remove the four tests one at a time, then let \(\xi\downarrow0\). This gives the squared limiting mean. Using a dummy second test and the first and second unweighted multiple counts gives the first limiting mean, exactly as there. The number of switches has normalized variance tending to zero. These arguments prove the stated empirical convergence including its clock residues.

In ordinary sampling \(V_A(N)\le 2/\theta_1\) for large \(X\). The marks in its zero set have a useful independent check. The indicator of *no* balanced prime factor is a bounded completely multiplicative function of \(N\) at the given source scale. PR224's uniform multiplicative-function orthogonality therefore gives
\[
  \Pr(N\in C,\ V_A(N)>0)=d_C\Pr(V_A(N)>0)+o(1)
\]
for any fixed ordinary component \(C\) with density \(d_C\). In particular every positive-density component has a positive proportion of anchor-eligible members: \(\Pr(V_A>0)\ge(\theta_1/2)(\lambda_A+o(1))\). One can also avoid any component test and make the missing-anchor fraction small in advance. Since \(2\theta_2<1\), pairwise multiple counting has total rounding error \(O(X^{2\theta_2-1})\) and gives \(\operatorname{Var}(V_A)\le\lambda_A+o(1)\). The missing fraction is at most \(1/\lambda_A+o(1)\). Keep \(\theta_2\) fixed and choose \(\theta_1>0\) sufficiently small before taking the source limit. [Prior ordinary multiplicative-function theorem, equation (2)](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/MULTIPLICATIVE_UNIFORMITY.md)

## Local fluctuations at all the relevant thresholds

With probability tending to one in the ordinary octave all the indicated crossings exist and precede the first minimum. Uniformly in \(X^{\theta_1}<u\le X^{\theta_2}\) and \(e^{L^{.70}}<s\le e^{L^{.73}}\), including real parameters, one has
\[
          s_{us}=s_u-\mu\ln s+o_{\Pr}(\sqrt L).                        \tag{2}
\]
Here the date notation always uses the threshold twice its subscript. The ordinary-octave proof gives (2) in the incidence measure too, by its bounded density \(V_A/(\lambda_A+o(1))\).

We give the local estimate needed for the smaller error. In the part of the preminimum path whose first passages lie between \(X^{\theta_1}/2\) and \(3X^{\theta_2}e^{L^{.73}}\), the centered odd count on **every** subinterval of at most \(L^{.75}\) raw ticks is \(o_{\Pr}(\sqrt L)\) in absolute value, provided both endpoints are between the bounding passage dates. Take fixed geometric log-height cuts \(B_{j+1}=B_j^{1/1.001}\), starting above the upper end and continuing below the lower end, with a fixed-fraction margin at both ends in log height. They may, for instance, start at \(X^{.9}\) and finish below \(X^{\theta_1/2}\). Their number is fixed in \(X\). The global preminimum chord and grade bounds of Leen, as detailed in PR225, put each first odd passage at \(\mu(\ln N-\ln B_j)+O_{\Pr}(\sqrt L)\). Consecutive odd-cut clocks are separated by between \(.003\ln B_j\) and \(.011\ln B_j\) with probability tending to one. All the raw passage dates under consideration lie in the interior of this grid with probability tending to one. This follows from the same global chord, the bounded log-width of a raw halving overshoot, and the log-height margins.

At each lower first odd landing form the bounded test of whether any window of length at most \(L^{.75}\) inside the next \(.02\ln B_j\) raw dates has centered odd count exceeding \(C\sqrt{L^{.75}\ln L}\) in absolute value. For a smooth moderate odd source at \(B_j^{1.01}\) its passage is before \(.20\ln B_j\) dates with probability tending to one, and the first \(.23\ln B_j\) raw bits have variation distance \(o(1)\) from a fair tape with prescribed first odd bit. On the whole tape Hoeffding's inequality and a union over \(O(L^2)\) windows prove the desired bound, by choosing the fixed \(C\) large enough. This argument does not condition the tape on the selected passage. Transport the single failure test from the moderate source to the original ordinary source using Wren's stopped-scale telescope. Its error is \(o(1)\) at each fixed grid cut. Fixed smooth majorants and then the geometric initial-even decomposition treat ordinary octave sampling. A short interval meeting a grid boundary may also be split into its two pieces, since neighboring grid dates are separated by \(\gg_{\theta_1} L\). We obtain the simultaneous local bound stated above. [Wren, Proposition 6](https://rstation.ai/problems/collatz/papers/7/v3) · [PR225, actual first-minimum path and stopped transfer, §§2–3](https://github.com/GettysburgResearch/collatz/blob/c23f820a1c2a1b9a6ab109e8bd47c6d3d6f49a0d/research/astra-open-range-20261130/explorer_b/TRUE_PREMINIMUM_PAIR_WORDS.md)

By the global chord and the first raw landing in \([p,2p)\), all differences \(s_u-s_{us}\) are \(\mu\ln s+O_{\Pr}(\sqrt L)\) uniformly, hence at most \(L^{.75}\) with probability tending to one. On each such subinterval the logarithmic height change equals \(-(s_u-s_{us})/\mu\) plus \(o_{\Pr}(\sqrt L)\), by the just established uniform grade bound and the bounded positive correction on a simple preminimum segment. Comparing the two actual landing heights gives \(-\ln s+O(1)\) for the same change. This proves (2).

## Both clocks split at the same actual cut

The two normalized anchor-dependent targets
\[
 x_{N,u}=\frac{s_u-\mu\ln(N/u)}{\sigma\sqrt{\ln(N/u)}},\qquad
 y_{N,u}=\frac{t(N)-s_u-\mu\ln u}{\sigma\sqrt{\ln u}}
\]
are uniformly \(O_{\Pr}(1)\), by the global chord and the product's tight centered clock. On bounded \(Z(p),Z(q)\), (2) gives
\[
 \frac{t(q)-s_p}{\sigma\sqrt{\ln(N/u)}}=Z(q)-x_{N,u}+o_{\Pr}(1),\qquad
 \frac{t(p)-(t(N)-s_p)}{\sigma\sqrt{\ln u}}=Z(p)-y_{N,u}+o_{\Pr}(1),
\]
with errors uniform across the divisors at those anchors. The cancellations use \(\ln p=\ln u+\ln s\), \(\ln q=\ln(N/u)-\ln s\). The two empirical Gaussian coordinates are independently available. The finite interior mesh argument of the companion proof, now in a compact square, yields both one-sided choices and the four finite residue constraints at every retained anchor. The conditional targets are functions of the anchor and its product, with the individual switch prime removed by (2).

For arbitrarily many selected factorizations on the usual diagonal of shrinking tolerances, both errors in (1) are \(o(\sqrt{\ln p})\) and \(o(\sqrt{\ln q})\). Also
\[
  J_{s_p}(N)-J_{s_p}(q)=o(\sqrt{\ln q}),\qquad
  k(N)-J_{s_p}(N)-k(p)=o(\sqrt{\ln p}).                                \tag{3}
\]
The first is the exact gain comparison at the real landing from the companion proof. For the second use \(\alpha\Delta k-\Delta t=S(N)-S(p)-S(q)=O_{\Pr}(1)\) on fixed factor minima, with product-minimum truncation. If the exceptional proportion needs to tend to zero also over integers without a balanced anchor, choose smaller fixed \(\theta_1\) at each diagonal stage while imposing correspondingly smaller tolerances before increasing \(X\). The log sizes of both factors are still fixed positive fractions of \(L\) at each separate stage. Neither a uniform lower fraction nor quantitative rates are asserted on this final diagonal.

In (3) a rounded quotient is one, while the unrounded source is the integer \(T^{s_p}N\in[p,2p)\). The ratio to \(p\) can retain the multiplicative correction of the terminal path of \(q\). The argument supplies neither exact equality of the two residual clocks nor a subpower absolute offset attaching \(T^{s_p}N\) to the physical orbit of \(p\). A separate estimate at that size would be needed for an ordinary merger. The incidence and passage estimates are written mathematics, with the indicated number-theoretic and one-source inputs.
