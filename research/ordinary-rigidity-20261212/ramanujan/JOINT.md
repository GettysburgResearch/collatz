# Independent grades for several slopes up to the real contraction time

**Proposed theorem.** Write \(T(2n)=n,\ T(2n+1)=3n+2\), \(Q_j(x)\) for the number of odd departures through the first \(j\) steps, and \(\nu=\log2-\tfrac12\log3\). Choose fixed positive rationals \(\lambda_1,\ldots,\lambda_d\) with
\[
       \lambda_i/\lambda_j\notin 2^{\mathbb Z}3^{\mathbb Z}\qquad(i\ne j).
\]
Let \(v\) be uniform on \(V\) consecutive integers, \(L=\log V\to\infty\). The main case is \(a=1\). More generally let \(a=a_V\) be odd and positive, \(\log a/L\to A<\infty\), and let its part outside a fixed finite set of primes be \(V^{o(1)}\). Suppose the positive integer inputs satisfy
\[
      x_i(v)=\lambda_i a v+r_i+O(1).
\]
The translations \(r_i\) can depend arbitrarily on the population, with no size bound. Even the bounded errors may be selected after seeing \(v\).

For each fixed \(0<t_*<(1+A)/\nu\), linearly interpolate the processes
\[
     Z_i(j/L)=\big(Q_j(x_i(v))-j/2\big)/\sqrt L .
\]
Then
\[
      (Z_i)_{i\le d}\Longrightarrow (B_i/2)_{i\le d}
                   \quad\text{in } C([0,t_*])^d,                         \tag{1}
\]
where the \(B_i\) are **independent standard Brownian motions**. Also with probability tending to one, simultaneously for every arm and \(0\le j\le\lceil t_* L\rceil\),
\[
         0\le T^j x_i-3^{Q_j(x_i)}2^{-j}x_i\le L^D                      \tag{2}
\]
for some fixed \(D\). Both assertions hold along every sequence of translations and choices of errors with the same bound.

Here are two localization consequences. Suppose \(\beta=\nu t_*-A\in(0,1)\).

* For any fixed \(\delta>0\), (1) and (2) hold **uniformly on each interval** of length at least \(\exp((\beta+\delta)L)\) in the population.
* For **any** partition into intervals of lengths at least \(\exp((\beta-o(1))L)\), up to discarded cells of total probability \(o(1)\), the conditional law in (1) converges to that same law in probability over the cell containing \(v\). More precisely the expected bounded-Lipschitz distance tends to zero. The same holds for probabilities of any fixed continuity set. This includes lengths \(\exp((1-\kappa)L-C\sqrt L)\) at \(a=1,\ t_*=(1-\kappa)/\nu\) for any fixed \(0<\kappa<1\) and \(C\). It allows testing a path event against any bounded, population-dependent function of the cell.

The second statement does not assert convergence on each individual cell at the boundary. Conditioning on the identity of the cell gives (2) in probability there by averaging.

## 1. A short common tape

We use the [PR214 distinct multipliers argument](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md), specifically its compact stationary classification and the proof of vanishing cross-covariation. We record precisely the version needed here. For fixed positive odd integers \(c_i\) with ratios outside \(3^{\mathbb Z}\), let \(0\le e_i=O(\sqrt h)\) and \(d_i\in\mathbb Z_2\) be arbitrary. For Haar \(w\) on \(\mathbb Z_2\),
\[
       \left(\frac{Q_h(c_i3^{e_i}w+d_i)-h/2}{\sqrt h}\right)_{i\le d}
                \Longrightarrow N(0,I_d/4).                             \tag{3}
\]
In particular there is **no size restriction on the translations** in (3). The stronger real-height and within-class meeting conclusions in PR214 are not needed.

Indeed the centered grades are martingales in the common binary filtration since the slopes are odd. Each step of a pair has conditional covariance \(1/4\) or \(-1/4\) according as the two parities always agree or always disagree given the past. Taking the first arm as the binary base, the second is of the form \(\alpha 3^s z+D\) with \(\alpha=c_j/c_i\), initial \(s=e_j-e_i\), and \(D\) an arbitrary binary integer. The raw kernel of PR214 updates this state, with disagreement exactly when \(D\) is odd. The empirical occupation law tends to product Haar in probability, uniformly over these initial states. Thus the predictable cross-covariances divided by \(h\) vanish in probability, the diagonal entries divided by \(h\) are \(1/4\), and (3) follows by the martingale central limit theorem for bounded increments and linear combinations.

For clarity the occupation argument here can use just the same rational \(S\)-adic Subspace Theorem as [FLOW](FLOW.md), in place of a logarithmic forms bound. As in PR214 each limit of the empirical laws is almost surely stationary by compactness and martingale telescoping. The only possible exceptional stationary mass is an atom at \((s_*,0)\) with \(\alpha3^{s_*}=1\) in the compact level group \(\mathbb Z_2\). At ordinary integer \(s\) one has
\[
                 E(s)=v_2(\alpha3^s-1)=o(|s|)\qquad(|s|\to\infty).
\]
For \(s\ge0\) write \(\alpha=u/v\) with odd positive integers \(u,v\), and use \((u3^s,v)\) with the coordinate forms at infinity and at 3 and the forms \(X-Y,Y\) at 2. The product is \(O_{\alpha}(2^{-E(s)})\). A fixed positive linear lower bound on \(E(s)\) along a subsequence would put those vectors in finitely many rational lines, impossible by their distinct ratios. For negative \(s\) invert \(\alpha\) and reverse the exponent.

To see sufficiency of the weaker estimate, use the simple symmetric direction walk of PR214. A visit at level \(s\) has conditional expected duration at most \(E(s)+2\), uniformly over incoming offsets. Before \(h\) directions the expected local time of each level is \(O(\sqrt h)\) by the binomial bound. The probability that the walk leaves \([-M\sqrt h,M\sqrt h]\) within \(h\) directions tends uniformly to zero as \(M\to\infty\), since its initial level is \(O(\sqrt h)\). On that range, for each fixed \(r\ge1\), the sum of \(E(s)+2\) over \(s\equiv s_*\bmod 2^r\) is
\[
       O_M((r+1)2^{-r}\sqrt h)+o_M(\sqrt h).
\]
This follows by summing the layers of \(E(s)=2+v_2(s-s_*)\) there, using \(O(M2^{-j}\sqrt h+1)\) representatives per layer and maximum layer \(o_M(\sqrt h)\). Charge the complete expected duration of each such visit up to \(h\) directions, conditioning only on the incoming state. Divide by \(h\), then send \(h\to\infty\), \(r\to\infty\) and \(M\to\infty\). This excludes the atom in every stationary limit, as claimed.

## 2. One grid per starting date

First take \(v\in[0,V)\) integral and \(x_i=c_i a v+b_i\) with positive integer intercepts and fixed odd \(c_i\) as in (3). Use the countable array of short-interval maps of [FLOW §§2–4](FLOW.md), one copy per arm. In particular for a short interval \([s,t]\) write \(n_s=\lfloor sL\rfloor\), \(h=n_t-n_s\). At \(s>0\) and deterministic real input \(z\) the prospective starting grade is \(g=\lfloor n_s/2+z\sqrt L\rfloor\) and the output is
\[
    F^{(V)}_{i;s,t}(z)
     =\frac{g+Q_h(\lfloor3^g2^{-n_s}x_i\rfloor)-n_t/2}{\sqrt L}.
\]
At \(s=0\) use only input zero and the actual starting point. Take a common short-duration bound \(\ell<\min(1,1+A-\nu t_*)/100\). All the marginal comparisons of FLOW apply to each arm, since its fixed multiplier only enlarges the finite set of primes.

For finitely many tested evaluations at a **single** positive starting date, let \(k\) be their least starting grade and \(E=O(\sqrt L)\) their grade spread. Write
\[
     3^k2^{-n_s}(av+1)=w+\theta,\qquad w\in\mathbb Z,\quad 0\le\theta<1.
\]
The projected start at \(g=k+e\) is exactly
\[
       c_i3^e w+
       \left\lfloor3^e\big(c_i\theta+3^k2^{-n_s}(b_i-c_i)\big)\right\rfloor .
                                                                         \tag{4}
\]
Use [FLOW §2, (3)](FLOW.md) at this date with grid precision \(D=E+\lceil\sqrt L\rceil\) and the **single baseline** \(av+1\). Across strictly separated positive-date intervals of total duration at most \(\ell\), the pairs
\[
          \left(w\bmod2^h,\ \lfloor3^D\theta\rfloor\right)
\]
are within \(o(1)\) in total variation of independent uniform pairs. In each floor in (4) at most \(O(1+c_i3^E)\) of the \(3^D\) phase cells can contain a jump, uniformly in \(b_i\). Their total probability tends to zero. Thus all evaluations can be read from the one pair for their date with total error \(o(1)\). This proves independence of the limiting **vectors of maps** on such separated intervals. It does not require independence of the binary tapes across slopes at the same date.

On one interval take only one evaluation per arm at arbitrary deterministic inputs \(z_i\). Conditional on the idealized phase cell all offsets in (4) are fixed and \(w\) is uniform through \(h\) bits. By (3), uniformly in those offsets,
\[
         \big(F^{(V)}_{i;s,t}(z_i)-z_i\big)_{i\le d}
                   \Longrightarrow N(0,(t-s)I_d/4).                      \tag{5}
\]
For the initial interval use that \(av\bmod2^h\) is uniform up to \(O(2^h/V)\), with all \(e_i=0\).

## 3. Independence through arbitrary precritical times

Take any subsequential limit of the countable array as in FLOW §4. Its order, continuity at deterministic inputs almost surely, convergence under inward deletion of small endpoint pieces and composition on short intervals all hold coordinate by coordinate. In particular inward deletion gives independence of vectors of maps on **touching** intervals as well whenever their total duration is at most \(\ell\). Equation (5) passes to deterministic real inputs by rational brackets.

Apply the low-degree argument of FLOW §1 to one whole vector of maps per interval. For detail, a test of one vector can involve finitely many evaluations in each component. When the interval is divided into \(m\) pieces, resample one vector of submaps jointly. For each evaluation the expected absolute change just after resampling is \(O(m^{-1/2})\) by the one-coordinate variance. Every subsequent vector is independent of the pair of intervening inputs to that coordinate. The mean and order identities preserve its expected absolute change. A bounded Lipschitz test therefore has squared resampling cost \(O(m^{-1/2})\). The product projections in FLOW §1 are now indexed by the \(m\) **dates**, with the whole vector at a date one random variable. Truncation at degree \(m^{3/4}\) and the calculation for products and squares apply verbatim, proving independence of the vectors across any fixed partition into short intervals.

Use the actual grade and state in each component at the end of each piece. The simultaneous order and residual bounds [FLOW (6), (7)](FLOW.md) apply at these random states by the same rational-bracket argument as in FLOW §4. Continuity of each next map at the incoming grade holds almost surely by independence from all preceding vectors. This proves convergence at any fixed list of times. Conditional on all preceding vectors, (5) gives independent centered normal increments across the arms, of variance \((t-s)/4\). The conditional law is the same at every incoming grade vector. Thus (1) holds in finite-dimensional distributions. The residual bound (2) follows on a fixed short partition from FLOW (6) as there, since the grades at its cuts are tight and its number of pieces is fixed.

### Control between observations

The order comparison (7) of FLOW holds simultaneously at every intermediate date in a short piece with the same \(o(\sqrt L)\) allowance. Indeed during the initial burn of \(m=\lfloor L/(\log L)^2\rfloor\) steps, Hoeffding and the polynomial union over dates and arms bound every centered change by \(o_{\Pr}(\sqrt L)\). After the burn, for each remaining pair use its first tie as in FLOW. On successful fusion within \(\lceil L^{1/3}\rceil\) further dates the reversed gap never exceeds that bound, and the same holds for a tie closer to the end than this many dates.

Fix \(\epsilon>0\). On a partition into equal short pieces of length \(\eta=t_*/m'\), the chance that some normalized grade at a cut lies outside \([-K,K]\) is small as \(K\to\infty\), uniformly in **fixed** \(m'\) after taking the scale limit, by the Brownian finite-dimensional laws and the Brownian maximum bound. At each interior cut take brackets from a deterministic mesh of step \(\epsilon/10\) on a slightly larger range, with each bracket endpoint between \(\epsilon/10\) and \(3\epsilon/10\) away from the actual incoming grade. For large \(L\) the initial gaps exceed \((\epsilon/20)\sqrt L\). The simultaneous order bound and (2) sandwich the whole piece between the corresponding prospective trajectories up to normalized error \(o(1)\). For each deterministic mesh trajectory the marginal fair binary tape and the maximal Hoeffding inequality bound the chance of a centered variation exceeding \(\epsilon/2\) by
\[
                   O(\exp(-c\epsilon^2/\eta))+o(1).
\]
At the first piece use the actual initial trajectory directly. The union over \(O_{K,\epsilon,d}(m')\) trajectories costs vanishing probability as \(L\to\infty\) then \(m'\to\infty\). Bounding the centered variation from the left endpoint on every piece controls the modulus of continuity at distances at most \(\eta\), up to a fixed factor. This proves tightness and hence (1). One may take a slightly larger fixed horizon throughout to include the last interpolating step.

## 4. Rational slopes, bounded errors and localization

Translate the original interval to start at zero, and fix \(v\) modulo a common denominator \(q\) of the slopes. For fixed integer adjustments to the floors, the inputs on each such class have integer slopes \(q\lambda_i a=2^{u_i}c_i a\), with fixed \(u_i\) and odd \(c_i\). The intercepts may be arbitrary integers. For a finite menu of adjustments discard a bounded number of left endpoints if necessary so that every option is positive, using positivity of the selected inputs and the fixed positive lower bound on each slope. On writing the cofactor on this class as \(w\) starting at zero, each option is \(2^{u_i}c_i a w+b_i\). Its first \(u_i\) parities are fixed. The state after them is
\[
        3^{Q_{u_i}(b_i)}c_i a w+T^{u_i}b_i .
\]
These odd fixed factors admit finitely many possibilities and remain pairwise distinct modulo \(3^{\mathbb Z}\). The result above applies on the cofactor interval of log length \(L+O(1)\). Bounded clock shifts and initial grades make \(o(1)\) difference on the normalized path. For (2), the bounded prefix carry is multiplied at subsequent dates \(j\) by \(3^{Q_j}2^{-j}\) on the new input. This factor is polynomially bounded with high probability throughout the first short piece, by the fair-tape half-moment bound in FLOW §3. Thereafter (1) makes it exponentially small uniformly.

The original bounded errors allow finitely many integer adjustments to \(\lfloor\lambda_i av+r_i\rfloor\). For two adjustments in a single class and arm, the peeled slopes need not agree. To compare these options, use the **original inputs before peeling**. Their difference is bounded and their common residue modulo \(2^h\), for \(h=\lfloor\eta L\rfloor\) and small fixed \(\eta>0\), is uniform on a coset modulo \(2^{u_i}\) up to \(o(1)\). The [scalar counted-merger estimate](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) gives failure probability \(o(1)\) by \(h\) on Haar and hence on that coset, at cost a fixed factor \(2^{u_i}\). A counted merger means equality of state and departure count, so all later grades agree. Before \(h\) the maximum normalized difference is small in probability as \(\eta\downarrow0\) by tightness at zero of the individual fixed options. Taking a finite union proves (1) under arbitrary selection, and (2) follows by the same finite union on the fixed options. Mixing the finitely many denominator classes preserves the common limit.

Finally on subintervals of log length \(L'\) with \(L'/L\to\rho>0\), the spacing exponent becomes \(A/\rho\), time scales by \(1/\rho\), and the path normalization gains \(\sqrt\rho\). If \(\rho>\beta\) we are strictly inside the new horizon, and Brownian scaling proves the first localization claim by subsequences. For the second, stop every path at \(t_*-\sigma\), extending it constantly to \(t_*\). At this earlier time the first localization claim applies on every retained cell for fixed small \(\sigma>0\). The bounded-Lipschitz distance from the original conditional law to its stopped version is bounded by the conditional expectation of the uniform path difference truncated at 2. Averaged over cells this is just the corresponding unconditional cost, tending to zero as \(L\to\infty\) then \(\sigma\downarrow0\) by (1) and Brownian continuity. The Brownian stopping cost vanishes too. The triangle inequality gives the asserted convergence in mean. Approximation of a continuity set by bounded Lipschitz functions, or subsequential almost sure weak convergence of the conditional laws, gives the stated event version.
