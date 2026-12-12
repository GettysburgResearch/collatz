# From the first k bits of a fixed integer to independent terminal labels

**Proposed written theorem.** Keep the notation of [VISIBILITY](VISIBILITY.md). For a fixed positive integer n, a cofactor v uniform on \([V,2V)\), \(m=\log_2 V\), and \(k\to\infty\), use the two inputs
\[
                   X_1=2^k v+1,\qquad X_n=2^k v+n.
\]
Suppose \(k=O(m)\). For any fixed binary mark f invariant above a fixed bound and with ordinary mean p, we claim
\[
  \boxed{\ \Pr\{f(X_1)\ne f(X_n)\}
     =2p(1-p)\operatorname{erf}
        \left(\frac{\sqrt\mu\,|Q_k(n)-Q_k(1)|}{\sqrt m}\right)+o(1).\ }  \tag{1}
\]
Here \(\operatorname{erf}(s)=2\pi^{-1/2}\int_0^s e^{-u^2}\,du\). In particular take f to indicate ever visiting 5. This has \(0<p<1\) unconditionally by the natural densities and positive supply for 5 and 85, which are odd ternary units with disjoint first-hit basins. Both move directly to powers of two. These density inputs are the ones in [INDEPENDENCE §5](../marks/INDEPENDENCE.md#5-what-is-observed).

* If n visits 1 the two marks agree with probability tending to one.
* If n avoids 1 and \(m=o(k^2)\), the two marks become **independent** with their ordinary laws. In particular one may take \(V=2^k\).
* At \(m\sim c k^2\), \(0<c<\infty\), a nonconverging n forces a limiting lower disagreement probability of at least \(2p(1-p)\operatorname{erf}(\sqrt{\mu/c}/14)>0\). If \(m/k^2\to\infty\) the test loses all separation.

These follow since \(Q_k(1)=k/2+O(1)\), a converging n has the same asymptotic up to \(O_n(1)\), and any other n has \(Q_k(n)\ge4k/7-O_n(1)\) by the fourth-power comparison in VISIBILITY. In the independent case, on **any fixed finite list of n**, use the same r independent v samples for the whole list, declaring a separation if at least one sample gives different labels. The limsup probability of any wrong declaration is at most the list size times \((p^2+(1-p)^2)^r\), by a union bound. Thus one can send r to infinity after the scale limit. No independence of the errors between different n is assumed. These statements concern actual terminal labels. The bounded-clock test in VISIBILITY needs no observation of a possibly infinite future.

## 1. Two statements on smooth slopes

For clarity we prove both underlying joint results for any **fixed** number of arms \(Y_i=3^{g_i}v+r_i\), with nonnegative integer exponents, \(0\le r_i\le C3^{g_i}\). The labels can be a fixed finite coloring f of ordinary law p, invariant above a fixed cutoff. We allow as part of it the indicator of ever visiting a fixed site b. When visited, let \(q_b\) be the number of odd departures before first hit. Consider these regimes.

1. Suppose \(g_i/m\to a_i\) with finite **pairwise distinct** limits. The colors are asymptotically independent with law p. On hits of b the centered positions
\[
         \frac{g_i+q_b(Y_i)-m/(2\mu)-g_i/\mu}{\sqrt m}                \tag{2}
\]
have independent normal limits of variances \((1+\gamma a_i)/(4\mu^3)\), observed only on their hit coordinates. Before the censoring these normals are independent of the colors.
2. Suppose \(\max_i g_i=o(m)\). Pass to any subsequence where every pairwise difference divided by \(\sqrt m\) converges in the extended reals. Group the indices by finite limiting difference. In a group choose \(g_\circ\) to be its least exponent, and write \((g_i-g_\circ)/\sqrt m\to u_i\). In (2) use \(g_\circ/\mu\) in the centering in place of \(g_i/\mu\). The limiting positions within the group are coalescing Brownian motions started at \(u_i/\mu\), of variance rate \(1/(4\mu^3)\), observed at time one. Distinct groups are independent. Attach independent p-colors to the distinct surviving positions and censor the misses as before.

In both regimes equality of the exact integers \(g_i+q_b(Y_i)\) on hit coordinates converges jointly to equality within a limiting cluster, with distinct groups never identified. The same statements on colors alone hold for countably many colors by truncation whenever the probabilities sum to one.

To see that these statements give (1), remove k steps from the tested inputs. Their exponents are \(Q_k(1), Q_k(n)\), and their intercepts are the corresponding actual states. They meet the intercept bound by VISIBILITY §2. For \(k=o(m)\), use the second statement. Reflection gives common-position probability \(1-\operatorname{erf}(\sqrt\mu\,|u_i-u_j|)\) within one group. For a positive limiting ratio \(k/m\), if n avoids 1 use the first statement after further subsequences. If n visits 1 the exponents differ by \(O_n(1)\) and the intercepts are bounded. Taking \(3^{\min g_i}v\) as base, the two arms therefore merge with probability tending to one by the [fixed mixed-family estimate](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) on the next \(\lfloor m/3\rfloor\) dates, since the common slope is odd. Every sequence admits the required further subsequences. All peeled prefixes stay above any fixed bound since their states are at least V.

## 2. Distinct exponents at linear scale

The key is that the simultaneous grid argument works even at **one common starting date** for powers of three with linearly separated exponents. We give the arithmetic proof. As in [FLOW §§2–4](FLOW.md), consider dates \(n_s=\lfloor sm\rfloor\). For each i fix a time horizon \(s_i^*\) with
\[
                  1+\gamma a_i-\mu s_i^*\ge\kappa>0 .
\]
One may use any subinterval of the v population with length \(2^{\rho m+o(m)}\) for \(0<\rho\le1\), provided
\[
                  \rho+\gamma a_i-\mu s_i^*\ge\kappa'>0
\]
for each i. Fix \(s_0>0\). Take a fixed list of strictly separated time intervals \([s,t]\) with \(s\ge s_0\), total length at most \(\lambda\), and include any active arms there. Put \(h_s=n_t-n_s\) and \(k_{i,s}=n_s/2+O(\sqrt m)\) integral. The torus coordinates divided by the respective binary periods have slopes
\[
                 \alpha_{i,s}=3^{g_i+k_{i,s}}2^{-n_t}.
\]
Translations from \(r_i\) are immaterial. For sufficiently small fixed \(\lambda\) the records of [FLOW (3)](FLOW.md), binary lengths \(h_s\) and fractional precisions \(3^{-O(\sqrt m)}\), are simultaneously within \(o(1)\) in total variation of independent uniforms **over arms and dates**.

Indeed write l for a pair \((i,s)\), take \(|b_l|\le2^{h_s+\xi m}\), and choose \(\xi>0\) so small that the number of coordinates times \(\xi\) is below \(\lambda\), with \(2\xi\) smaller than each positive gap. For any nonzero frequency vector we need
\[
           \left\|\sum_l b_l\alpha_l\right\|
                          \ge 2^{(-\rho+\kappa''/4)m},                \tag{3}
\]
where \(\kappa''=\min(\kappa',\rho)\). The norm is distance to the nearest integer. Restrict to the nonzero support and write \(b_0\) for that integer, \(N=\max n_t\), \(Y_l=2^N b_l\alpha_l\), including \(Y_0=2^N b_0\) only if nonzero. The product of the frequency magnitudes other than \(b_0\) is at most \(2^{(b+1)\lambda m+O(1)}\) where b here denotes the number of arms. Use the rational Subspace Theorem with coordinate forms at 2 and 3, and at infinity the difference from \(Y_0\) in place of its coordinate. When \(Y_0\) is omitted, replace a nonzero coordinate by the sum. Exactly as in FLOW the product bound under violation of (3) is
\[
    2^{(-\rho+\kappa''/4)m}\prod_l |b_l|,
\]
in the second case divided by a factor \(|b_l\alpha_l|\ge 2^{(-\rho+\kappa''-\lambda+o(1))m}\). It is exponentially small, with all heights at most exponential. Dimension one follows directly from the lower bound on a term. In all other cases a violation along a sequence would yield a fixed rational relation among the displayed integer coordinates along a subsequence.

### Eliminating a fixed relation

Take a relation with the fewest nonzero terms possible along any infinite further subsequence. If it avoids \(Y_0\) and uses only one arm, the separated binary intervals
\[
                   N-n_t\le v_2(Y_l)\le N-n_s+\xi m
\]
give a unique smallest valuation, impossible. Otherwise there are two terms of the relation whose valuations at a prime \(p\in\{2,3\}\) differ by at least \(c m\), for fixed \(c>0\) independent of the list length.

* If \(Y_0\) occurs, use it as the term of higher valuation at 2. The separation is at least \(s_0m-\xi m-O(1)\).
* Otherwise take two different arms and put \(\Delta=\min_{i\ne j}|a_i-a_j|>0\). If the two end times differ by at least \(\Delta/2\), use 2 and the preceding binary bounds, taking \(\lambda,\xi\) small in terms of \(\Delta\). If they differ by less, the starting times differ by at most \(\Delta/2+\lambda\), and
\[
          v_3(Y_l)=g_i+n_s/2+O(\sqrt m)+v_3(b_l)
\]
  gives the required separation at 3, since \(v_3(b_l)\le(h_s+\xi m)/\gamma\).

Omit the higher-valuation term from the vector. Its fixed rational expression in the other terms has nonzero coefficient at the lower-valuation term. At p replace that lower coordinate form by the expression for the omitted term. Keep the remaining coordinate forms there, at the other prime, and at infinity. These systems are nonsingular. The new product is at most
\[
                         2^{-cm}\prod_l |b_l|,
\]
because every remaining coordinate is a power product in 2 and 3 times its frequency, and the potentially large \(Y_0\) was omitted whenever present. Taking \((b+1)\lambda<c/2\) yields a second application of the Subspace Theorem, producing a relation with fewer terms, a contradiction. In dimension one the valuation gap itself contradicts the fixed ratio. The constant c can for instance be taken as \(\min(s_0,\Delta,1)/10\) after decreasing \(\lambda\), ignoring \(\Delta\) if there is only one arm.

This proves (3). Fejér smoothing as in FLOW §2, with frequency counts \(2^{(b+1)\lambda m+O(1)}\), proves the joint grid assertion on decreasing \(\lambda\) once more. All dimensions are fixed before the scale limit. No simultaneous estimate for a growing family of arms is used.

## 3. Exponents below linear scale

In the second regime take a common horizon \(s^*<1/\mu\), again allowing any subinterval of log length \(\rho m+o(m)\) in base two with \(\rho>\mu s^*\). At every fixed positive starting date s the contribution of \(r_i\) to the prospective floor is \(2^{-\mu sm+o(m)}\). In place of separate grids, use the **single** grid for v with the minimal total prospective grade at that date, where total grade means \(g_i\) plus the prospective departure count. Its required grade spread E is now \(o(m)\). This is allowed in the proof of FLOW §2: the smallest grade is \(n_s/2+o(m)\) and the factor \(3^E=2^{o(m)}\) in the fractional record is absorbed by the fixed smoothing margin. The projection of any fixed menu arm has asymptotically uniform fractional part, to accuracy \(o(1)\) even after a polynomial union over the menu. In detail, include an additional \(\lceil\sqrt m\rceil\) fractional trits and compare to a uniform phase on the corresponding fine cell. Under the ideal uniform record a perturbation of size \(2^{-\mu sm+o(m)}+3^{-\sqrt m}\) crosses an integer boundary with probability of this order up to an absolute factor. Thus the intercepts may be dropped from all these floors, keeping the bounded residual allowance.

The resulting arms at the common date, relative to integer and fractional parts w and \(\theta\) of the base, are
\[
                   3^e w+\lfloor3^e\theta\rfloor+c,
                        \qquad 0\le e\le E.
\]
For the order and residual bounds of FLOW §3 on **one** arm's menu we can instead use its own single grid, with spread \(O(\sqrt m)\). For the finite joint evaluations, inside a group absorb its minimum e into w, replacing it by the integer part at that grade. That variable is Haar conditionally on the phase, and the remaining exponents are \(O(\sqrt m)\). Thus [PR212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md) applies within the group.

Across groups the initial grade gaps divided by \(\sqrt m\) tend to infinity, so the chance of a tie on this short tape tends to zero by the individual maximal binomial bounds. Up to the first tie the normalized cross-bracket vanishes in probability, uniformly for these gaps and offsets, by [BRACKET §1](../noether/BRACKET.md#1-a-stopped-bracket-estimate). The initial exponents are \(O(m)\), as required. Thus all the groups become independent in the joint evaluation limit. Explicitly the centered counts are martingales in the common binary filtration with bounded raw increments. The within-group limits have the coalescing brackets by their path law and the cross-group products remain martingales after centering, by the vanishing brackets and the marginal fourth moment bounds. Lévy's characterization up to the next within-group collision gives independent drivers, iterated over the finitely many possible identifications as in [POLYNOMIAL §3](POLYNOMIAL.md). This proof is uniform over phases by subsequences. Grid independence at distinct separated dates now gives the required small-total independence for these vectors of maps.

## 4. Completing the trajectories and labeling the clusters

Here are the details tying these two grid computations to the ordinary conclusion. In regime 1 use a group of size one for each i, with \(g_\circ=g_i\). For either regime follow
\[
 Z_i(j/m)=\frac{g_i-g_\circ+Q_j(Y_i)-j/2}{\sqrt m}
\]
by linear interpolation, using the assigned horizon in each group. Through the strictly precritical times of §§2–3 the limiting paths have variance rate \(1/4\), independent across groups and coalescing within groups, with starts \(u_i=\lim(g_i-g_\circ)/\sqrt m\). The actual states are within a fixed polynomial in m of \(3^{Q_j}2^{-j}Y_i\) with high probability simultaneously over the paths.

Indeed on intervals starting after fixed \(s_0>0\) use the menu of [FLOW (5)](FLOW.md) separately at each \(Y_i\), with initial grades in the coordinates of \(Z_i\). This changes the centering of the departure count by only \(O(\sqrt m)\). The hypotheses of the one-coordinate order and residual comparisons hold, and §§2–3 give the joint short-tape evaluations and independence for strictly separated intervals of small total duration. Inward deletion and rational brackets as in FLOW §4 give independence on touching intervals and composition at each cut. Apply the low-degree projection proof to whole vectors of submaps as in [JOINT §3](JOINT.md). Thus all maps on a fixed short partition are independent. For time zero each arm has odd slope, hence a fair marginal initial tape on a sufficiently short fixed fraction of m dates, with exponentially small sampling error. Start lower and upper comparisons at \(s_0\) within \(O(s_0^{1/4})\) of the deterministic starts as in [COALESCENCE §1](../marks/COALESCENCE.md). Their expected gap stays unchanged throughout the remaining pieces by the mean and order identities. Sending \(s_0\downarrow0\) gives the path limits without requiring independence between the unknown initial segment and the maps. Tightness and residuals follow marginally from JOINT, using the individual's own slope, with a slightly larger horizon if needed.

Fix small \(0<\kappa<1/4\), put \(N=\lfloor\kappa m\rfloor\), and take horizons
\[
                       s_i^*=(1+\gamma a_i-\kappa)/\mu
\]
using \(a_i=0\) in regime 2. The preceding limits hold conditionally in expected bounded-Lipschitz distance over cells of v of length \(\lfloor2^{m-N-\sqrt m}\rfloor\) with the last incomplete cell discarded. Indeed stop each path slightly earlier so the strict subinterval conditions above hold uniformly on every such cell. The mean cost of restoring the deleted path ends is then controlled by unconditional tightness as in JOINT §4.

Stop at first strict crossing below \(2^N\) by the linear part \(3^{Q_j}2^{-j}Y_i\), and denote the total grade there by \(G_i=g_i+Q_j\). The crossing date divided by m tends to \(s_i^*\) in probability by the path result on a slightly longer horizon. In the crossing formulas of [COALESCENCE §2](../marks/COALESCENCE.md) use nominal base \(v+r_i/3^{g_i}\) and total grade G. Then
\[
  \frac{G_i-(m-N)/(2\mu)-g_\circ/\mu}{\sqrt m}
                 = Z_i(s_i^*)/\mu+o_{\Pr}(1).                       \tag{4}
\]
Indeed \(j=m-N+\gamma G_i+O(1)\) at the crossing. This is the reason for centering by the actual exponent rather than its linear approximation. The nominal bases of all arms differ by \(O(1)\), costing \(O(2^N/V)\) after projection inside the stopping octave, with the possible one-step seam handled by allowing the different integer clocks.

For each group, bin (4) identically across its arms, with width \(\eta\) on a fixed large range. The common-anchor proof of COALESCENCE §2 applies: the earliest listed total grade and latest candidate time give an integer anchor of order \(2^{N-O(\eta\sqrt m+1)}\). Over the full v interval its probabilities are dominated by a constant times the reciprocal of that order, with only a bounded number of possible latest times. Candidate states have the form \(2^e3^l z+c\) in that anchor z, with \(e,l\ll1+\eta\sqrt m\) and \(\log(2+|c|)\ll\eta\sqrt m+\log m\). Peeling e dates and using the mixed-family estimate on the next \(\lfloor N/3\rfloor\) dates gives identical colors and equal values of \(G+q_b(\text{state})\) on hits throughout the bin, except on a set of cells of mass \(O(\eta/\sqrt\kappa)+o(1)\). No candidate has yet visited b. The conditional law in (4) charges this cost times the corresponding bin probability up to \(o(1)\) for the fixed bins. Consequently the crossing grades can be replaced in these tests by the rounded limiting positions, independent of v.

Use [COALESCENCE §§3–4](../marks/COALESCENCE.md#3-how-many-odd-steps-remain) to pass to the final positions and colors. In detail, on hit coordinates the remaining odd count, measured first on the representative and then corrected within the bin, equals \(N/(2\mu)+O_{\Pr}(\sqrt N+\eta\sqrt m)\), by the fixed-target clock law there and the anchor domination. This supplies (2) from (4) in the successive limits \(m\to\infty,\eta\downarrow0,\kappa\downarrow0\). On each cluster event the distinct Brownian positions have a joint density converging in total variation as the observation times tend to the final times, by independent continuation on short last pieces. Approximate by boxes and apply [SPECTRUM](../marks/SPECTRUM.md) to the grade averages on each box side. Here the phase base \(\{\log_2 v\}\) has bounded continuous-sampling density and discrepancy \(O(1/V)\) on intervals against that law. Shifting the grade centers separately does not affect the multiplier bounds, and the discretization cost on the octave is \(O(2^N/V)\). Thus distinct positions get independent colors. A common cluster has identical rounded bin, giving exact equality of total hitting grades on hits. Distinct clusters in a group have vanishing probability of arbitrarily close unequal positions in the final limit, and centers from different groups are separated by \(\gg\sqrt m\) with a factor tending to infinity. This proves the claimed joint equality indicators and completes both regimes.
