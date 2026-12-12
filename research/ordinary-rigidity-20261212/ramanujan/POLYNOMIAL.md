# Independent terminal labels on polynomial inputs

**Proposed written theorem with named analytic inputs.** Use the positive shortcut \(T(2n)=n,\ T(2n+1)=3n+2\), write \(Q_j\) for the number of odd departures during the first \(j\) steps, and use natural logarithms except as indicated. Let \(P_i\in\mathbb Q[u]\), \(1\le i\le b\), be fixed polynomials with degrees \(d_i\ge1\) and positive leading coefficients \(a_i\). Assume
\[
    i\ne j,\quad d_i=d_j\quad\Longrightarrow\quad
          a_i/a_j\notin2^{\mathbb Z}3^{\mathbb Z}.                   \tag{1}
\]
For each i take a fixed bounded mark \(f_i\) on positive integers, of ordinary mean \(p_i\), with \(f_i(Tx)=f_i(x)\) above a fixed bound. For any positive integer inputs
\[
               x_i(v)=P_i(v)+O(1),\qquad V\le v<2V,
\]
with integral V and v, the errors may be chosen arbitrarily as functions of v and V subject to a fixed bound. Then
\[
       \boxed{\quad\frac1V\sum_{V\le v<2V}\prod_{i=1}^b f_i(x_i(v))
                     \longrightarrow\prod_{i=1}^b p_i.\quad}         \tag{2}
\]
For example, the density of any fixed first-hit target on the squares equals its ordinary density. The actual components of \(v,v^2,v^3,5v^3\) become independent with the ordinary component law. This applies also to each prescribed progression of the parameter by substitution. The same result holds on any interval \([cV,CV)\), \(0<c<C\) fixed, with its own normalization, and hence in initial segments by summing dyadic pieces. The existence and positivity inputs for these examples are those in [INDEPENDENCE §5](../marks/INDEPENDENCE.md#5-what-is-observed).

For earlier work on the square grids and lower bounds, see [PR225, matched square states](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/MATCHED_SQUARE_STATES_FROM_EVERY_ROOT.md) and [its large smooth progression proof](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md). The ingredients for (2) are the map construction and product projections of [FLOW](FLOW.md), a polynomial version of [JOINT](JOINT.md) proved below, and the spectral theorem [SPECTRUM](../marks/SPECTRUM.md) used in the final passage as in [INDEPENDENCE](../marks/INDEPENDENCE.md). We work on positive-density parameter intervals. No assertion about sampling primes is needed.

## 1. The path and localization claims

Write \(L=\log V,\ D=\max_i d_i,\ \nu=\log2-\tfrac12\log3\). Choose a small fixed \(0<\kappa<1/(8D)\) and put
\[
     t_i^*=(d_i-\kappa)/\nu,\qquad
     Z_i(j/L)=(Q_j(x_i(v))-j/2)/\sqrt L .
\]
Linearly interpolate the paths up to their respective times \(t_i^*\), with v uniform. We claim convergence in the product of the spaces of continuous paths,
\[
     (Z_i)_{i\le b}\Longrightarrow(B_i/2)_{i\le b},                     \tag{3}
\]
with independent standard Brownian motions \(B_i\). With probability tending to one, for every i and \(0\le j\le\lceil t_i^* L\rceil\),
\[
        0\le T^j x_i-3^{Q_j(x_i)}2^{-j}x_i\le L^M                       \tag{4}
\]
for a fixed M. We can always take a slightly smaller \(\kappa\) to increase the path lengths.

Partition the parameter interval into cells of consecutive integers, each of length between \(V^{1-\kappa-o(1)}\) and V, ignoring leftover parts of total probability \(o(1)\). Then the conditional law of the entire vector in (3) given the cell converges to the indicated law in **expected bounded-Lipschitz distance**. This includes cells of length \(\lfloor V^{1-\kappa}\exp(-\sqrt L)\rfloor\). Only a mean over cells is claimed. The power is the same for every degree. Applying a theorem about an unshifted polynomial to a new interval of parameter length \(V^{1-\kappa}\) with degree \(d>1\) would generally stop too early.

We prove this first on cells of length \(U\ge V^{1-\kappa+\delta}\), \(0<\delta<\kappa\) fixed, allowing U to vary by cell. Select the cell by its probability and then take **two** conditionally independent samples on it. It suffices to prove that the two vectors jointly converge to two independent copies in (3). Indeed for each bounded Lipschitz test the squared error of its conditional expectation is determined by these one- and two-sample laws. Tightness in the original law controls the expected conditional mass outside a compact set. On that compact set the unit bounded-Lipschitz class has finite uniform nets, giving the asserted mean-distance result. One cell equal to the whole population gives the unconditional claim. For the shorter lengths in the statement stop each path a fixed small amount earlier and use this longer-cell result with \(\kappa\) slightly increased. Then let the time deletion tend to zero, using the unconditional tightness in (3) exactly as in [JOINT §4](JOINT.md#4-rational-slopes-bounded-errors-and-localization).

## 2. A polynomial grid calculation

Write \(n_s=\lfloor sL\rfloor\). Work at dates \(s\ge s_0>0\) with \(s_0\) fixed for now. For a fixed finite list of strictly separated intervals \([s,t]\), of total length at most \(\ell\), write \(h_s=n_t-n_s\), and take any integers \(k_s=n_s/2+O(\sqrt L)\). Let q be a common positive denominator of all the coefficients of the polynomials. Consider the torus coordinates
\[
      W_{s,j}=\alpha_s v^j\pmod 1,\qquad
      \alpha_s=3^{k_s}/(q2^{n_t}),\qquad 1\le j\le D .                    \tag{5}
\]
Call a coordinate retained if \(j-\nu s\ge\kappa\). This always retains the leading monomial of any arm used at that date. Some of the remaining coordinates can have too little variation to model by uniform variables.

For sufficiently small \(\ell>0\) depending only on the fixed parameters (including \(s_0,\delta\)), the following replacement is valid on average over cells. Perturb the torus coordinates by independent noises whose circle distances from zero are at most \(2^{-h_s} V^{-\xi/2}\) except with probability \(o(1)\), where \(\xi>0\) may depend on the finite list. The resulting joint law conditional on the cell is within \(o(1)\) in **mean total variation** of the product of independent uniforms on the retained coordinates and the joint marginal of the remaining perturbed coordinates. The same replacement therefore applies independently to both samples in the selected cell. We give details of the exponents since the relative lengths enter at this step.

### Arithmetic separation

For integer frequencies \(|b_{s,j}|\le 2^{h_s}V^\xi\) let \(\beta_j=\sum_s b_{s,j}\alpha_s\). Use \(m\) for the number of intervals and take \(m\xi<\ell/10\), with \(2\xi/\log2\) also smaller than the positive gaps between intervals. For sufficiently small \(\ell\),
\[
 \begin{split}
    &|\beta_j|\le V^{-\nu s_0/2} \quad\text{for all j},\\
    &|\beta_j|\ge V^{-j+\kappa-\delta/4}
       \quad\text{if some retained }(s,j)\text{ has }b_{s,j}\ne0 .
                                                                    \tag{6}
 \end{split}
\]
The first follows from the size of each term. For the second, on the nonzero support in that j take \(N=\max n_t\) and integer coordinates \(Y_s=2^{N-n_t}3^{k_s}b_{s,j}\). With \(S=\{2,3\}\), use the coordinate forms at the two primes and at infinity replace one coordinate of largest magnitude by \(\sum_s Y_s\). The product of the absolute values of the forms is at most
\[
       \frac{|\beta_j|}{\max_s |b_{s,j}\alpha_s|}
                  \prod_s |b_{s,j}| .
\]
All products here omit zero coordinates. The denominator is at least \(V^{-j+\kappa-\ell\log2+o(1)}\) if a retained coordinate occurs, and the product of frequencies is at most \(V^{\ell\log2+m\xi+o(1)}\). Choose \(\ell<\delta/100\). A violation gives a negative power of V. As in [FLOW §2](FLOW.md), the rational \(S\)-adic Subspace Theorem puts such integer vectors of polynomial height into finitely many proper rational subspaces. Dimension one is immediate. No fixed relation can persist since
\[
       N-n_t\le v_2(Y_s)\le N-n_s+\xi L/\log2,
\]
and those intervals have gaps tending to infinity. This proves (6).

### Cancellation averaged over the cells

For frequencies involving a retained coordinate we claim, for a fixed \(c_1>0\) independent of the number of intervals,
\[
     \mathbb E_{\rm cell}
       \left|\mathbb E_{v\mid\rm cell}\exp(2\pi i B(v))\right|
                     \ll V^{-c_1},\qquad
                  B(u)=\sum_{j=1}^D \beta_j u^j.                        \tag{7}
\]
Fix numbers \(3/4>\tau_1>\cdots>\tau_D>1/2\). If there is an index with \(|\beta_j|V^j\ge V^{\tau_j}\), take the largest such j. Then
\[
                   |B^{(j)}(u)|\asymp_D |\beta_j|
                         \qquad (V\le u\le2V),
\]
since all higher terms have strictly smaller thresholds. By (6) this derivative is bounded above by a fixed negative power of V, and its magnitude times \(U^j\) is at least a fixed positive power, since \(\tau_j-j\kappa>1/4\). The elementary derivative estimate below gives (7) on every cell.

For clarity, on an interval of U integers suppose a real polynomial P of degree at most D satisfies \(|P^{(j)}|\asymp\lambda\) throughout, \(\lambda\le V^{-c},\ \lambda U^j\ge V^c,\ U\ge V^c\) for a fixed positive c. Its normalized exponential sum is \(O(V^{-c'})\) for some \(c'>0\) depending on D and c. For \(j=1\) split into boundedly many intervals of monotonicity of the derivative. Summation by parts with the reciprocals of \(\exp(2\pi i(P(n+1)-P(n)))-1\) costs \(O(1/\lambda)\) before normalization, since the phase increments are monotone of magnitude comparable to \(\lambda\) on each piece. For \(j\ge2\) take
\[
           H=\lfloor V^{-c/4}\min(U,1/\lambda)\rfloor .
\]
For \(H V^{-c/4}\le h\le H\), \(P(u+h)-P(u)\) has derivative of order \(j-1\) of magnitude comparable to \(h\lambda\), by constant sign. This is \(\le V^{-c/4}\) in scale, and \(h\lambda(U-h)^{j-1}\gg V^{c/2}\). Apply induction with a decreased c and use the van der Corput inequality, which bounds the square of the original normalized sum by a constant times \(H^{-1}\) plus the average absolute normalized differenced sums. The shorter shifts cost \(O(V^{-c/4})\). This proves the estimate.

In the other case \(\sup|B'|\ll V^{-1/4}\). Replacing each normalized sum by its integral on the corresponding interval costs \(O(V^{-1/4})\). Put \(M_1=\max_j j|\beta_j|V^{j-1}\), so \(M_1 U\ge V^{3\delta/4}\) by (6). Outside a set of relative length \(O_D(V^{-c_2})\) we have
\[
                            |B'(u)|\ge M_1 V^{-\delta/4}
\]
for some fixed \(c_2>0\). Indeed on scaling to \([1,2]\) the polynomial \(B'(Vx)/M_1\) has maximum absolute coefficient one. If its small-value set has length w, interpolate at D points of that set with spacings \(\gg_D w\). This gives \(1\ll_D V^{-\delta/4}w^{1-D}\) for \(D\ge2\), with the constant case immediate. On the complement, split into boundedly many monotonicity pieces and use the first derivative integral bound on each intersection with each cell. After normalization this costs \(O_D(V^{\delta/4}/(U M_1))\) per cell. The exceptional length is paid only once in the mean. This proves (7) in both cases, with an exponent depending only on \(s_0,\delta,D,\kappa\).

### The smoothed law

Use normalized Fejér kernels of orders \(\lfloor2^{h_s}V^\xi\rfloor\) in every torus coordinate. The kernel tail bound gives the stated displacement probability. By (7) the mean total variation error of the product replacement is bounded by a constant times
\[
          V^{-c_1} V^{D(\ell\log2+m\xi)+o(1)}=o(1)
\]
on decreasing \(\ell\) before fixing the list. Indeed only Fourier terms with some retained frequency survive the subtraction of the product law, and the displayed second factor counts those terms. No regularity or small-cell condition is imposed on the marginal of the other coordinates.

## 3. From grids to maps on short intervals

For a short interval \([s,t]\subset[s_0,t_i^*]\) define the map at deterministic input z as in [JOINT §2](JOINT.md#2-one-grid-per-starting-date):
\[
 F^{(V)}_{i;s,t}(z)=\frac{g+Q_{h_s}(\lfloor3^g2^{-n_s} x_i(v)\rfloor)-n_t/2}{\sqrt L},
              \qquad g=\lfloor n_s/2+z\sqrt L\rfloor .
\]
We record the joint law of these maps at finitely many evaluations, allowing both samples. The larger menu of starts
\[
         \lfloor3^g2^{-n_s} x_i(v)\rfloor+c,\quad
                 |g-n_s/2|\le K\sqrt L,\quad |c|\le L^B              \tag{8}
\]
will also be used for uniform order and residual comparisons, for arbitrary fixed K and B.

At date s take \(k_s\) equal to the least grade needed in the menu, so \(e=g-k_s\) lies in \([0,O(\sqrt L)]\). Let \(c_{ij}\in\mathbb Z\) denote the coefficient of \(u^j\) in \(qP_i(u)\). Up to its constant term the projected start before flooring is, modulo \(2^{h_s}\),
\[
          3^e\,2^{h_s}\sum_j c_{ij} W_{s,j} .                          \tag{9}
\]
The constant term and the bounded errors cost \(V^{-\nu s_0+o(1)}\) in this expression. Perturbation of (5) costs at most \(V^{-\xi/2+o(1)}\) outside the exceptional noise event. In the ideal product law (9) is continuous uniform modulo \(2^{h_s}\), since it uses the retained leading coordinate with a nonzero integer coefficient. Consequently with probability \(1-o(1)\) simultaneously at all the polynomially many menu starts, these changes do not cross an integer boundary. More precisely use the original and smoothed coordinates on the noise coupling, excluding a neighborhood of the boundaries for the smoothed law by its total variation comparison. Thus events on all the required parity prefixes transfer from the idealized model with vanishing error.

Condition in the product model on every unretained coordinate and on the fractional parts of \(2^{h_s} W_{s,j}\) in the retained coordinates. At each date the remaining integer parts form a vector w of independent uniform binary residues through \(h_s\) bits, independently for both samples and all dates. Extend them by fresh higher bits to Haar whenever convenient. The starts at that date and in one sample have the exact form modulo \(2^{h_s}\)
\[
          3^e(C_i\cdot w)+\lfloor3^e\theta_i\rfloor+c ,                 \tag{10}
\]
where \(C_i=(c_{ij})_{j\text{ retained at }s}\) and \(\theta_i\) is a fixed real, possibly large, the same across all e for that i. The vector \(C_i\) is nonzero. If \(r_i\) is the minimum 2-adic valuation of its nonzero entries, then \(C_i\cdot w\) has the law of a uniform binary multiple of \(2^{r_i}\). There are only finitely many choices of all these coefficient vectors and valuations.

### Uniform order and residuals

For a single i in (10) absorb \(\lfloor\theta_i\rfloor\) into its binary variable. Its law is dominated by \(2^{r_i}\) times Haar, and the remaining phase is in \([0,1)\). Hence the proof of [FLOW §3](FLOW.md#3-order-at-macroscopic-grade-separations) gives both of its conclusions on the entire menu, with order at **all** intermediate dates as in [JOINT §3](JOINT.md#3-independence-through-arbitrary-precritical-times). In detail the residual for an actual input in (8) after u dates is computed against \(3^{g+Q_u}2^{-n_s-u}x_i(v)\). Its initial absolute value is at most \(1+L^B\). At all subsequent dates its absolute value is dominated by the recurrence
\[
              R_0=1+L^B,\qquad R_{j+1}=(3^{b_j}R_j+b_j)/2,
\]
using the actual departure bits \(b_j\). This bound is read from those bits alone. The contracting half-moment estimate on a fair tape, multiplied by the fixed coset cost and summed over the menu, bounds every such residual by \(L^{B'}\) with probability tending to one, for a fixed \(B'\) independent of K. For order use the entire-menu comparison directly under (10). The short burn, compression of the label list, and pairwise merger at the first tie in FLOW are uniform over the common fractional phase. Thus two arms of the same i whose initial grades differ by at least \(\alpha\sqrt L\) in a specified order, for fixed \(\alpha>0\), preserve that order to within \(o(\sqrt L)\) through the piece with probability tending to one, simultaneously over all such pairs. These assertions transfer by the noise comparison. They involve no independence of the unretained phases.

### The conditional law of all tested evaluations

There is a distinction from the linear case of JOINT. The unretained phases in (10) can couple different dates. We show that on a single date the joint limit at any fixed finite list of evaluations is **uniform in the phases**. It is one coalescing Brownian system at each i, independent across i, of variance rate \(1/4\), observed at duration \(t-s\) from the given inputs z. This identifies the limiting vector of maps regardless of the distribution of the unretained variables.

Here use \(c=0\). Write \(C_i=2^{r_i}C'_i\) and \(\theta_i=2^{r_i}u_i+\xi_i\) with \(u_i\in\mathbb Z\), \(0\le\xi_i<2^{r_i}\). Put \(w_i=C'_i\cdot w+u_i\). Each \(w_i\) is Haar. Peel \(r_i\) steps from each test arm. With \(p_{i,e}=\lfloor3^e\xi_i\rfloor\) the remaining input is
\[
       3^{e+Q_{r_i}(p_{i,e})}w_i+T^{r_i}p_{i,e}.                       \tag{11}
\]
The offset is \(O(3^e)\), uniformly, and the effective initial grade shift from e is bounded. The change of each remaining clock by a bounded number of dates is harmless for the normalized grades. All estimates can use the same number \(h_s\) of dates after peeling, on the extended Haar variables.

Within one i use the [PR214 coalescing path result](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md). The fixed number of offsets in (11) have bounded magnitude after division by the indicated powers of three. This is the one-group Haar situation in its proof. One can also deduce the Haar conclusion from its interval statement by using a positive interval of exactly \(2^{h_s}\) consecutive values of \(w_i\). The starting levels divided by \(\sqrt{h_s}\) have limits for a fixed menu range K with the least grade chosen at its lower edge. Only differences matter, since \(k_s\) is added back to every grade. Hence the within-group limiting system is the indicated one.

For clarity about the independence across groups, all the centered counts after peeling are martingales for the common binary filtration on the vector w. Each primitive coefficient row has at least one odd entry, so each individual next bit is conditionally fair. For two groups with rows linearly independent over \(\mathbb Q\), the pair \((w_i,w_j)\) has Haar law on a translate of an open subgroup of \(\mathbb Z_2^2\). Indeed multiplication by a nonzero two-by-two minor sends \(\mathbb Z_2^2\) into the image by the adjugate formula, so the density is bounded by a fixed constant. Under independent Haar, each pair of parity tapes in (11) consists of independent fair bits. Their raw sign products thus have partial sums \(o_{\Pr}(h_s)\) uniformly through the piece, also under the bounded density. In the common filtration subtracting the predictable versions changes those sums by a martingale with bounded differences, again \(o_{\Pr}(h_s)\) uniformly. This proves vanishing normalized cross-brackets.

If the two rows are proportional, they have the same highest nonzero degree since the leading coefficients are retained. Their primitive ratio is a fixed odd rational unit outside \(3^{\mathbb Z}\) by (1). The initial affine relation between any two test arms has this ratio times \(3^{O(\sqrt{h_s})}\), with arbitrary binary offset. The pair argument [JOINT §1](JOINT.md#1-a-short-common-tape) gives vanishing cross-brackets again, uniformly over the offsets. The uniform-in-time version follows by using a fixed mesh of positive fractions and bounded increments.

These bracket conclusions and the within-group limits give the joint limit. Explicitly, along a joint path limit all individual centered coordinates remain continuous martingales in the joint filtration, and cross-products from different groups are martingales after the initial values are subtracted. This follows by testing bounded continuous functions of the past and passing to the limit with the uniform fourth moment bounds for the centered fair walks at bounded times. The within-group quadratic covariations are determined by their joint marginal path law. They vanish up to meeting and increase at rate \(1/4\) after meeting. Until the next within-group meeting, continue the distinct representatives after that stop by fresh independent Brownian increments. Lévy's characterization gives independent Brownian drivers until the stop. Identify the within-group meeting coordinates and repeat, as in PR214. There are finitely many identifications. This determines the law uniquely, with no identification at an inter-group crossing. The argument applies along every sequence of the conditioning values in (10), proving the required uniformity.

It follows by conditioning that on the strictly separated short-total list the limiting map vectors are independent across dates and across the two samples. Only the retained integer parts are needed for this conclusion. In particular we have put no smoothness or distribution hypothesis on the other phases.

## 4. Passing from the short maps to the complete paths

On the region of dates at least \(s_0\), take a countable array of maps as in FLOW §4. Use common cuts including every \(t_i^*\), and on each piece keep the coordinates whose horizon includes it. The time set includes all rational subdivisions and inward deletions used there. No piece for composition needs to cross a terminal cut. On any subsequential limit the maps are nondecreasing by the order bound. Each evaluation at a deterministic z has law \(N(z,(t-s)/4)\). Right extensions are almost surely continuous at each deterministic input by the mean identity. Inward deletion of arbitrarily short pieces costs \(o_{\Pr}(1)\) in each limiting evaluation, using the fair-tape bounds with fixed coset cost at either end, the residual estimate, and the rational brackets in the proof of [FLOW (9)](FLOW.md). Thus the short-total independence holds also for touching intervals. The same brackets at a cut and the resulting independence from the incoming limiting grades prove composition on a short interval, exactly as in FLOW §4.

Apply the low-degree projection argument [FLOW §1](FLOW.md) to the vectors as in JOINT §3. Each piece has a fixed finite set of active coordinates throughout its subdivisions. The product decomposition uses whole submap vectors, now including both samples. Resampling one such vector in an m-part subdivision changes each evaluated output in expected absolute value by \(O(m^{-1/2})\), since each later submap preserves expected absolute gaps. Thus truncating the group of submaps used by any factor at degree \(m^{3/4}\) has vanishing marginal \(L^2\) error. Products of these projections and their squares use only total time \(O(m^{-1/4})\) in each term. Consequently the vectors of limiting maps are independent on **all** pieces of the partition, with no total-length restriction. Following a deterministic grade input in each coordinate at \(s_0\) through this independent sequence gives independent Brownian grades on the remaining time intervals, also independent across samples. At each step this uses just one evaluation per coordinate, conditional on the preceding maps. The comparisons for a trajectory actually run from a prospective floor use the simultaneous residual and order bounds as in FLOW §4.

### Getting past time zero

No fairness assumption on the initial parity of a square or any other polynomial has been made. For a fixed denominator class of v, each possible input after rounding is an integer polynomial of the new parameter plus one of finitely many integer shifts. Its degree is positive and its coefficients are fixed. For any such polynomial P the image of Haar binary measure under P is absolutely continuous with respect to Haar. To see the needed uniform absolute continuity, discard the set \(v_2(P'(u))>J\) whose Haar probability tends to zero as \(J\to\infty\), since \(P'\) has only finitely many zeros in \(\mathbb Z_2\). On a retained class \(u=u_0+2^{J+1}w\) where \(v_2(P'(u_0))=j\le J\),
\[
 \frac{P(u)-P(u_0)}{2^{J+1+j}}
\]
is a polynomial in w with odd linear coefficient, zero constant and even higher coefficients. It permutes every binary residue ring by one-bit lifting. The image on this class has density at most \(2^{2J+1}\). This proves the assertion. In the rounding reduction take v modulo the common denominator q, expand \(P_i(qw+r)\), and absorb the floor of the constant term into the finite list.

For any sufficiently small fixed \(s_0>0\), the marginal input on either sample uses an ordinary interval of length comparable with V, up to discarded mass \(o(1)\). Through \(n_{s_0}\) bits its parameter on each denominator class can therefore be replaced by Haar with error \(O_q(2^{n_{s_0}}/V)\). The absolute continuity argument applies to each option of the finite menu. By the fair binary maximum inequality,
\[
  \lim_{s_0\downarrow0}\limsup_{V\to\infty}
     \Pr\!\left(\max_{i,\,0\le t\le s_0}|Z_i(t)|>\epsilon\right)=0
                              \qquad (\epsilon>0).                   \tag{12}
\]
Indeed one may first fix J large and then take \(s_0\) small. The same argument with the fair half-moment estimate gives a polynomial residual uniformly throughout this prefix with probability tending to one for a fixed small \(s_0\).

For any fixed \(s_0\), limiting independence of the maps from the **actual** grade at \(s_0\) has not been shown and is unnecessary. On the event that this grade in normalized units lies inside \((-\epsilon,\epsilon)\), start prospective comparison trajectories there at \(-2\epsilon\) and \(2\epsilon\) in each coordinate. The actual states differ from their own predicted floors by polynomial offsets. Sandwich the actual grades between the comparison trajectories in the limit. To justify this through multiple pieces, one can take a joint subsequential limit of the maps and actual cut grades. These grades are tight, since the prefix is tight and on each new piece deterministic outer brackets at sufficiently large fixed grades give tight endpoints by order. The residual bound propagates across the fixed number of pieces with a fixed polynomial exponent as in FLOW. On a coupling with coordinate convergence, at the first piece the strict initial bracket gives the claimed limiting inequalities. At each subsequent cut use rational brackets just **outside** the two limiting comparison grades, leaving positive margins even when a comparison grade equals the actual one. The next map is independent of the two comparison inputs, hence almost surely continuous there. Passing the outer brackets to those inputs preserves the inequalities. This only uses independence for the deterministic-start comparison trajectories. The same argument with any sufficiently large deterministic starting bracket proves (4) without restricting to the small-grade event.

At each fixed observation the expected difference of the two limiting comparison outputs is exactly \(4\epsilon\) by order and preservation of means. This estimate costs no factor depending on the number of pieces as \(s_0\downarrow0\). For any finite set of positive observations, (12), the bracket comparison and Markov's inequality now give the asserted independent Brownian laws by sending \(s_0\downarrow0\) then \(\epsilon\downarrow0\). The arbitrary choice of subsequences at fixed \(s_0\) causes no issue, since both comparison laws and the error bounds hold on every such further subsequence.

For tightness away from zero use the small-piece argument of [JOINT §3](JOINT.md#control-between-observations). On a fixed fine partition of \([s_0,t_i^*]\) the limiting normalized grades at all cuts are bounded with high probability uniformly in the mesh by the Brownian maximum bound. Use a fixed finite mesh of grades on that bounded range to bracket each actual trajectory on each piece. Each deterministic prospective arm has the marginal maximum bound \(O(\exp(-c\epsilon^2/\eta))+o(1)\) for centered variation exceeding \(\epsilon\) on a piece of length at most \(\eta\), by the fixed coset bound in (10). Summing over \(O(1/\eta)\) pieces and the finite mesh costs vanishing probability as \(\eta\downarrow0\) after the scale limit. The all-dates order comparison sandwiches the actual paths there. Equation (12) handles the remaining initial interval. This proves (3) in path space for the two samples and completes the localization argument of §1.

## 5. Reading the terminal labels

We give the substitutions needed in [INDEPENDENCE §§1–4](../marks/INDEPENDENCE.md), since the slots can have different physical heights. Normalize the marks by \(|f_i|\le1\). Write
\[
 N=\lfloor\kappa L/\log2\rfloor,\quad y_i=P_i(v),\quad
 q_{*,i}=\frac{d_iL-N\log2}{2\nu},\qquad \gamma=\log_2 3.
\]
Stop each path on first strict crossing \(3^{Q_j(x_i)}2^{-j}y_i<2^N\), and write \(q_i\) for its grade there. As in that proof, by (3) applied to a slightly longer horizon the stopping times divided by L converge in probability to \(t_i^*\). Earlier states exceed \((1-o(1))2^N\), so the mark is retained. At stopping the time and predicted state at grade q are
\[
    t_i(q,v)=\lfloor \log_2 y_i+\gamma q-N\rfloor+1,\qquad
    Y_i(q,v)=2^{N-1+\{\log_2 y_i+\gamma q\}} .
\]
By (4) the actual state differs from \(Y_i(q_i,v)\) by a fixed polynomial in L with high probability. Since \(\log y_i=d_i L+O(1)\), the crossing identity gives
\[
      (q_i-q_{*,i})/\sqrt L=(\log2/\nu) Z_i(t_i^*)+o_{\Pr}(1).
\]
On cells of length \(\lfloor V2^{-N}e^{-\sqrt L}\rfloor\), the joint conditional grade law therefore tends in mean bounded-Lipschitz distance to the product of centered normals of variances \(\sigma_i^2=(\log2/\nu)^2t_i^*/4\). The uniformly bounded truncations of the displayed errors are negligible also in mean over cells.

Fix a bounded normalized grade interval and divide it into fixed bins of width at most \(\eta\). For a bin and i let \(q_0\) be its least listed integer grade and \(t_0\) the greatest time \(t_i(q,v')\) in the bin and cell. For the sampled v use anchor
\[
                       z=\lfloor3^{q_0}2^{-t_0}P_i(v)\rfloor .
\]
Uniformly on the parameter interval,
\[
      P_i(v)\asymp V^{d_i},\qquad P_i'(v)\asymp V^{d_i-1}.             \tag{13}
\]
Thus the inner quantity in the floor varies by \(O(2^N V^{-1} V2^{-N}e^{-\sqrt L})=o(1)\) in the cell. The number of possible \(t_0\)'s over the full population is bounded since the maximum occurs at the greatest grade and \(\log P_i(v)\) varies by \(O(1)\). For any fixed candidate t the corresponding anchor floor has size comparable to \(J=3^{q_0}2^{-t}V^{d_i}=2^{N-O(\eta\sqrt L+1)}\) up to fixed factors, and each integer has probability \(O(1/J)\) by (13) and \(J\ll V\). This proves both anchor estimates used in INDEPENDENCE.

Specifically, all possible terminal integers in the bin and cell within the residual tolerance are of the form \(2^e3^g z+c\), where \(0\le e,g\ll1+\eta\sqrt L\) and \(|c|\le\exp(O(\eta\sqrt L+\log L))\). Peel e dates on each and use [PR222, mixed families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) for \(\lfloor N/3\rfloor\) more dates on the anchor, transferring by the preceding domination over a bounded number of ordinary intervals. All states remain high. Except on cells of probability \(O(\eta/\sqrt\kappa)+o(1)\) the entire bin has a common mark. The conditional grade comparison charges this cost times each bin's normal probability, up to \(o(1)\) for the fixed partition. We can therefore replace the selected grades by independent discretized normals in the product. Explicitly, for \(p_{i,L}(q)\) the probability of rounding \(q_{*,i}+\sigma_i\sqrt L\,G\) down to q with G standard normal,
\[
      \mathbb E_v\prod_i f_i(x_i(v))
       =\mathbb E_v\prod_i
             \left[\sum_q p_{i,L}(q) f_i(\lfloor Y_i(q,v)\rfloor)\right]+o(1).
\]
Here one first fixes \(\kappa\), sends V to infinity, then takes \(\eta\) to zero and the normalized grade window to the line.

The continuous phase \(\{\log_2 P_i(v)\}\) has bounded density by (13) and a bounded number of wraps. Its discrete version differs in interval discrepancy by \(O(1/V)\). Each squared difference of a bracketed average from \(p_i\), as a function of this phase, has total variation \(O(2^N)\). The discretization cost is therefore \(o(1)\). The Gaussian widths divided by \(\sqrt{N-1}\) tend to \(\sigma_i\sqrt{\log2/\kappa}\), tending to infinity as \(\kappa\downarrow0\). Thus [SPECTRUM, consequences](../marks/SPECTRUM.md#consequences) sends the limsup mean-square difference of each bracket from its ordinary mean to zero. Telescope the bounded product and let \(\kappa\downarrow0\). This proves (2).

The size of the fixed parameter and degree can affect the onset in the grid estimates. The theorem allows neither a growing degree nor an arbitrary zero-density selection of the parameter. In particular it does not determine a preassigned exceptional integer's trajectory.
