# Individual smooth progression rows by monotone limits of the grade maps

**PROPOSED. Written argument with named analytic inputs.** Let \(S\) be a fixed finite set of primes containing 2 and 3. Let \(V\to\infty\), \(L=\log V\), and let \(a\le V^C\) be a positive odd integer with part outside \(S\) equal to \(V^{o(1)}\). Use
\[
               x=a v+r,\qquad 0\le v<V,
\]
where \(V,v,r\) are integers, \(v\) is uniform and \(r\ge1\) is arbitrary. For \(T(2n)=n\), \(T(2n+1)=3n+2\), let \(Q_j\) be the number of odd departures in \(j\) steps and \(\nu=\log2-\frac12\log3\).

1. Suppose \(\log a/L\to A\). Through each fixed \(t_*<(1+A)/\nu\) the finite-dimensional laws of
\[
         (Q_{\lfloor tL\rfloor}(x)-\lfloor tL\rfloor/2)/\sqrt L
\]
converge to those of Brownian motion with variance rate \(1/4\). This holds for **every sequence of translations**, with no size restriction on \(r\).
2. If \(f\) is a fixed bounded mark of ordinary mean \(d\) satisfying \(f(Tn)=f(n)\) above a fixed bound, then
\[
      \frac1V\sum_{V\le v<2V} f(av+r)\longrightarrow d
                       \quad(0\le r<a) .                               \tag{1}
\]
This applies to **each individual residue**, including the residue zero. It requires no rate of convergence of the ordinary mean. For complete invariant marks existence of the mean follows from [PR215, equation (4) at trivial twists](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/NATIVE_MELLIN_RIGIDITY.md).

The [PR225 large smooth progression proof](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md) already gives tight grades and a positive lower floor for every positive-density invariant mark, including when the part outside \(S\) is as large as \(V^{1-\epsilon}\). Our assumption on that part is stronger. The questions here are an actual normal law and equality with the ordinary mean, for arbitrarily large **fixed** exponents of the smooth part. The ingredients from the earlier argument are the prospective grids, the \(S\)-adic Subspace Theorem and the counted-merger estimates for common-input families. We prove that the limiting maps on disjoint intervals are independent by a low-degree projection argument. Independence of the entire binary tapes would violate the source entropy and is not used.

## 1. Independent increments from independence on short total times

Here is the probability argument separately. Suppose on a bounded time interval there are random nondecreasing maps \(F_{s,t}:\mathbb R\to\mathbb R\) for short time intervals \([s,t]\), measured by their values on the rationals and extended by right limits. A countable set of endpoints closed under the subdivisions used below suffices. We allow the first map starting at time zero to be defined only at input zero. Assume the following for some \(\lambda>0\).

* On each interval of length at most \(\lambda\), for deterministic \(z\) in the domain,
\[
             \mathbb E F_{s,t}(z)=z,\qquad
             \mathbb E|F_{s,t}(z)-z|^2=(t-s)/4 .
\]
* A finite collection of intervals with disjoint interiors and **total length** at most \(\lambda\) gives independent maps.
* On an interval of length at most \(\lambda\), the map at each deterministic input agrees almost surely with the composition over any subdivision into equal parts.

Then the maps on any fixed number \(b\) of intervals of lengths at most \(\lambda\) with disjoint interiors are independent, with no condition on their total length.

To prove this, take one bounded Lipschitz test of finitely many deterministic evaluations of each of the \(b\) maps. It suffices to factor the expectation of their product. Normalize the tests to have magnitude at most one. Divide each interval into \(m\) equal pieces. Within any **one** interval its tested value \(Y\) is a function of \(m\) independent submaps. Resample just submap \(i\) independently and use the same other submaps, obtaining a tested value \(Y^{(i)}\). The expected absolute change in each evaluation just after the resampled step is at most \(\sqrt{\lambda/m}\), by the variance hypothesis at the common, independent input. Every later submap preserves this expected absolute gap, since for independent inputs in the sense of independence **from the map**,
\[
   \mathbb E\big(|F(z)-F(z')|\mid z,z'\big)=|z-z'|
\]
by order and the mean identity. Consequently
\[
        \mathbb E|Y-Y^{(i)}|^2\le 2\mathbb E|Y-Y^{(i)}|=O(m^{-1/2}),        \tag{2}
\]
with constants depending on the fixed test.

Use the orthogonal product decomposition \(Y=\sum_{D\subseteq[m]}Y_D\) under this one interval's product law. Explicitly apply the averaging operator in each coordinate outside \(D\), and identity minus averaging in each coordinate inside \(D\). These commuting orthogonal projections sum to the identity. Each \(Y_D\) depends only on coordinates in \(D\), and
\[
     \sum_D |D|\,\|Y_D\|_2^2
       =\tfrac12\sum_{i=1}^m\mathbb E|Y-Y^{(i)}|^2=O(\sqrt m).
\]
For \(Z=\sum_{|D|\le m^{3/4}}Y_D\), we have \(\mathbb E Z=\mathbb E Y\), \(\|Z\|_2\le1\), \(\|Y-Z\|_2=o(1)\). This holds under each actual marginal since that marginal is a product. No assertion about an approximation error under an unknown joint law has been made.

For large \(m\), every term of the expanded \(\prod_j Z_j\), or of \(\prod_{j\in J}|Z_j|^2\) for any subset \(J\), uses at most \(2b m^{3/4}\) submaps. Their total duration is at most \(2b\lambda m^{-1/4}<\lambda\). Thus the expectation of each such product is exactly its expectation under full independence. In particular \(\|\prod_{j\in J}Z_j\|_2\le1\). Telescope the substitution of \(Z_j\) for \(Y_j\) in the original product. The error at step \(j\) is at most \(\|Y_j-Z_j\|_2\) by Cauchy–Schwarz with the preceding product of \(Z\)'s, since the remaining \(Y\)'s are bounded by one. Letting \(m\to\infty\) gives the desired factorization. This argument uses the small total duration only on the **low-degree terms** and their squares.

## 2. Joint equidistribution of prospective binary grids

Fix \(t_*\) as above, write \(n_s=\lfloor sL\rfloor\), and take
\[
      \kappa=\min(1,1+A-\nu t_*)>0,
      \qquad 0<\lambda<\kappa/100 .
\]
Consider any **fixed** finite family \(0<s_1<t_1<s_2<\cdots<s_m<t_m\le t_*\) with \(\sum_i(t_i-s_i)\le\lambda\). Choose integers
\[
      k_i=n_{s_i}/2+O(\sqrt L),\qquad
      h_i=n_{t_i}-n_{s_i},\qquad 0\le D_i=O(\sqrt L).
\]
At the \(i\)-th start take the real grid point
\[
          X_i=3^{k_i}2^{-n_{s_i}}x.
\]
The joint law of
\[
    \left(\lfloor X_i\rfloor\bmod 2^{h_i},
                 \ \lfloor3^{D_i}\{X_i\}\rfloor\right)_{1\le i\le m}           \tag{3}
\]
has total variation distance \(o(1)\) from the product uniform law. Here \(\{\cdot\}\) denotes fractional part. The resolution in the second coordinate lets us test all integer grades between \(k_i\) and \(k_i+D_i\). An interval starting at zero with initial grade zero needs only binary bits, which individually are uniform up to \(O(2^{h_i}/V)\) by oddness of \(a\). Joint statements at zero and touching endpoints will follow later by deleting short end pieces.

To prove (3) consider the torus coordinates \(X_i/2^{h_i}\) with slopes
\[
                \alpha_i=a3^{k_i}2^{-n_{t_i}}.
\]
Choose a fixed \(\xi>0\) so small that \(\xi m<\kappa/100\) and \(2\xi/\log2\) is smaller than each positive gap between the intervals and smaller than \(s_1\). For any nonzero integer vector with \(|b_i|\le M_i=\lfloor 2^{h_i}V^\xi\rfloor\), we claim
\[
                   \left\|\sum_i b_i\alpha_i\right\|_{\mathbb R/\mathbb Z}
                          \ge V^{-1+\kappa/4} .                          \tag{4}
\]
The proof uses the rational \(S\)-adic Subspace Theorem in the form used by [PR225, two-dimensional arithmetic estimate](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md#the-two-dimensional-arithmetic-estimate), now in fixed dimension at most \(m+1\). Fix the nonzero support \(J\) and let \(b_0\) be the nearest integer to the sum. Put \(N=\max_{i\in J} n_{t_i}\), \(Y_i=2^N b_i\alpha_i\) for \(i\in J\), and include \(Y_0=2^N b_0\) only when nonzero.

At all primes in \(S\) use the coordinate forms. At infinity, for \(b_0\ne0\), use \(\sum_{i\in J}Y_i-Y_0\) and all the \(Y_i\) for \(i\in J\). Under a violation of (4) the product of the absolute values of all forms is at most
\[
          V^{-1+\kappa/4}\prod_{i\in J}|b_i|a_{S'}
                \le V^{-1+\kappa/4+\kappa/40+o(1)},
\]
where the product includes the factor \(a_{S'}\) for each \(i\) and \(a_{S'}=V^{o(1)}\) is the part outside \(S\). If \(b_0=0\), use the sum at infinity in place of one coordinate \(Y_j\). The bound is then divided by \(|b_j\alpha_j|\), which is at least
\[
   V^{A-\nu s_j-(t_j-s_j)\log2+o(1)}\ge V^{-1+\kappa-\lambda\log2+o(1)}.
\]
In dimension one this already contradicts a violation. Otherwise the product is a negative power of \(V\) in both cases. All heights are polynomial in \(V\), and passing to primitive vectors does not increase the product. The Subspace Theorem places every violation in a fixed finite union of proper rational subspaces, adding finitely many lines for bounded primitive heights.

No fixed rational relation is possible along infinitely many such violations. Indeed
\[
 N-n_{t_i}\le v_2(Y_i)\le N-n_{s_i}+\xi L/\log2,\qquad
                 v_2(Y_0)\ge N\ \text{when present}.
\]
The intervals for different coordinates are separated by quantities tending to infinity, since \(a\) is odd. A fixed putative relation has one term of strictly smallest valuation. This proves (4).

For completeness, convolve the empirical torus law with independent normalized Fejér kernels of orders \(M_i\). Each nonconstant Fourier coefficient is bounded by \(O(V^{-\kappa/4})\) by (4) and the geometric sum. There are at most \(O_m(\prod_i M_i)\le V^{\kappa/40+o(1)}\) such coefficients. The smoothed density is therefore \(1+o(1)\) uniformly. The Fejér displacement in coordinate \(i\) exceeds \(2^{-h_i}V^{-\xi/2}\) in circle distance with probability \(O(V^{-\xi/2})\), by the bound \(O(1/(M_i\|z\|^2))\) on its kernel. The smoothed coordinate lies that close to a boundary of its partition into \(2^{h_i}3^{D_i}\) equal cells with probability \(O(3^{D_i}V^{-\xi/2})=o(1)\). Thus the original cell law and the smoothed cell law agree up to \(o(1)\) in total variation. These cells encode exactly (3). The argument is uniform in the translation \(r\).

## 3. Order at macroscopic grade separations

Fix a short interval \(0<s<t\le t_*\) of length at most \(\lambda\), and let \(h=n_t-n_s\). For any fixed \(K,D>0\) consider **all** starts
\[
       y_{g,c}=\lfloor 3^g2^{-n_s}x\rfloor+c,\qquad
       |g-n_s/2|\le K\sqrt L,\qquad |c|\le L^D,                          \tag{5}
\]
with integer indices and initial effective grade \(g\). For formal arm comparisons we may extend the shortcut map to all integers by the same parity rule. The actual trajectory uses positive integers. Two properties hold.

* With probability tending to one, simultaneously for all arms and all \(0\le j\le h\),
\[
       \left|T^j y_{g,c}
            -3^{g+Q_j(y_{g,c})}2^{-n_s-j}x\right|\le L^{D'}              \tag{6}
\]
for some finite \(D'=D'(D)\).
* For every fixed \(\alpha>0\), with probability tending to one, every pair of arms with initial grade gap \(g_2-g_1\ge\alpha\sqrt L\) satisfies
\[
       g_2+Q_h(y_{g_2,c_2})\ \ge\ g_1+Q_h(y_{g_1,c_1})-L^{1/3}-1.        \tag{7}
\]

Here are details proving the uniformity in (7), including the possibility of choosing the two arms after seeing the bits. Put \(g_0\) equal to the least grade, let \(E\) be the largest difference \(g-g_0\), and write \(X_0=3^{g_0}2^{-n_s}x=w+\theta\) with integer \(w\) and \(0\le\theta<1\). By (3) we may use a Haar binary \(w\) through \(h\) bits, conditional on \(\theta_0=3^{-E}\lfloor3^E\theta\rfloor\), at total cost \(o(1)\) for events read by this pair. Every arm is
\[
      3^e w+\lfloor 3^e\theta_0\rfloor+c,\qquad e=g-g_0.
\]
Each marginal parity sequence is fair and independent in time, since the slope is odd.

Replace \(\theta\) by either endpoint of \([\theta_0,\theta_0+3^{-E}]\) in the real comparison of (6), holding the actual arms fixed. For either endpoint each signed residual \(R_j\) starts with magnitude at most \(1+L^D\) and updates by \(R_{j+1}=(3^{b_j}R_j+b_j)/2\) with the marginal fair bit \(b_j\). Thus
\[
 \mathbb E|R_{j+1}|^{1/2}\le
 \tfrac12(2^{-1/2}+(3/2)^{1/2})\mathbb E|R_j|^{1/2}+1.
\]
The coefficient is less than one. A union over the polynomially many arms, dates and two endpoints proves (6) for sufficiently large fixed \(D'\). The residuals at the endpoints are read by the prefix alone, since the coefficient of the unread binary tail cancels. The actual comparison follows by linearity, without assuming any independence of finer digits of \(\theta\).

Burn \(m=\lfloor L/(\log L)^2\rfloor\) steps. By Hoeffding and the same polynomial union, the maximum centered grade displacement at that date is \(o_{\Pr}(\sqrt L)\). In particular every ordered pair in (7) still has the same order at the burn with probability tending to one.

There are in expectation \(O_K(1+\sqrt L/\sqrt m)=O_K(\log L)\) distinct surviving labels at the burn. A label means the effective grade and the affine function of the unread binary tail. To see this directly from the [PR222 mixed-family proof](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate), take its center \(\theta_0\) and exponent \(1/2\). Its initial residual weight is polynomial, so after \(O_D(\log L)\) dates its expected sum of adjacent-pair costs in grade order is \(O_K(\sqrt L)\), by the packing recurrence there. For each of those adjacent pairs the scalar remaining nonfusion tail is at most its cost times \(O(m^{-1/2})\). The survivor count is at most one plus the number of such adjacent pairs still unfused. This is also the argument of [PR225, sub-Gaussian grade scan (2)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md). Thus there are at most \((\log L)^2\) survivors with probability tending to one.

Condition on the burn prefix and follow each survivor pair until its first effective-grade tie. This is a stopping time in the common binary filtration. At a tie the two unread slopes agree, and the difference of the two affine functions is an integer, of magnitude at most \(2L^{D'}\) on (6). Whenever the observed tie has that bounded difference and at least \(b=\lceil L^{1/3}\rceil\) steps remain, the [scalar counted-merger tail](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) gives conditional failure probability \(O_{D'}(\sqrt{\log L/b})\) for fusion within \(b\) further steps. Indeed either tied arm is an odd affine of the unread tail. This uses the observed difference, not conditioning on the future event (6). The bound sums to \(o(1)\) over the at most \((\log L)^4\) pairs. When fewer steps remain, the grade difference can grow by at most \(b\) before the end. Since a change of order requires a tie, this proves (7).

At \(s=0\) we need only the actual initial trajectory at grade zero. Its analogue of (6) is the one-arm moment argument on the initial fair binary prefix. Its input \(x\bmod 2^h\) is within \(O(2^h/V)\) of uniform.

## 4. Constructing the maps and composing through random grades

For \(s>0\) define
\[
  g_s(z)=\lfloor n_s/2+z\sqrt L\rfloor,\qquad
  F^{(V)}_{s,t}(z)=
   \frac{g_s(z)+Q_{n_t-n_s}(\lfloor3^{g_s(z)}2^{-n_s}x\rfloor)-n_t/2}
        {\sqrt L}.                                                        \tag{8}
\]
For \(s=0\) use only \(z=0\) and the actual starting point \(x\). The intervals have length at most \(\lambda\). Take a countable set of times containing any desired finite list and the endpoints of a partition into such intervals. Close it under rational subdivisions and shrinking endpoints inwards by rational fractions. Use all rational inputs \(z\).

Each coordinate is tight and converges marginally to \(N(z,(t-s)/4)\), by (3), the parity bijection and the binomial central limit theorem. Equation (3) applies with a single baseline for any fixed finite number of starts at the same date, by taking the least grade and their full grade spread. Thus on any subsequence take a further subsequence with joint weak convergence of the countable collection. Denote the limits by \(F_{s,t}(z)\). We can work on a coupling with almost sure coordinate convergence by the Skorokhod representation theorem for the countable product of real lines. Each finite-\(V\) array has finite support, so the underlying input can be sampled conditionally on that array, retaining its exact law. After a further subsequence the high-probability comparisons (6), (7) hold eventually almost surely simultaneously in the sense of each fixed interval, positive integer \(K,D\) and rational \(\alpha>0\), by diagonal selection with summable failure probabilities.

Equation (7) makes each limit map nondecreasing on the rationals. Extend by right limits. A nondecreasing extension is finite at every real point, bounded between rational evaluations. At any fixed deterministic input its two one-sided limits agree almost surely, since the expected gap between rational evaluations at \(z_-<z_+\) is exactly \(z_+-z_-\). Consequently the extension agrees with the original rational values almost surely and has the stated normal marginals at all deterministic inputs. It is measurable jointly in the input and the array of rational evaluations.

### Independence also when the intervals touch

With strictly positive gaps and strictly positive initial date, independence of maps on intervals of total length at most \(\lambda\) follows from (3), first for finite lists of evaluations, then on the countably generated sigma fields. We show that for every fixed rational \(z\) (zero at time zero)
\[
                  F_{s',t'}(z)\longrightarrow F_{s,t}(z)
                   \quad\text{in probability as }s'\downarrow s,\ t'\uparrow t    \tag{9}
\]
along the indicated inward subdivisions. No independence of touching intervals is assumed here.

Follow the actual arm in (8) from \(s\). Over this whole short interval its marginal binary tape differs by \(o(1)\) in TV from a fair tape. The normalized grade at \(s'\) therefore differs from \(z\) by more than \(\alpha\) with limiting upper probability \(O((s'-s)/\alpha^2)\). Its normalized centered change from \(t'\) to \(t\) exceeds \(\alpha\) in magnitude with limiting upper probability \(O((t-t')/\alpha^2)\). At \(s'\) its state is an arm (5) with polynomial offset by (6). When its grade is within \(\alpha\) of \(z\), (7) bounds its normalized output at \(t'\) between the two values in (8) on \([s',t']\) at \(z-2\alpha,z+2\alpha\), up to an error tending to zero. Use rational \(\alpha>0\) and grade separation \(\alpha/2\) to absorb rounding. The limiting expected spread between these two values is \(4\alpha\). By coordinate convergence and Markov's inequality this proves (9), first taking the inward deletions to zero and then \(\alpha\) to zero. In particular we have not needed to know where inside that bracket the adaptive arm falls.

Shrinking a finite family of intervals with disjoint interiors gives strictly separated intervals of no larger total duration. Passing to the limit by (9) proves the second hypothesis of §1, including time zero.

### The composition identity

For \(s<u<t\) with \(t-s\le\lambda\), fix a rational input \(z\) in the domain. Its normalized effective grade at \(u\) tends almost surely to \(Z=F_{s,u}(z)\). The state there differs from the prospective floor at its actual integer grade by at most a fixed power of \(L\) by (6). For each rational bracket \(z_-<Z<z_+\) the grade gaps from the bracket endpoints are eventually bounded below by some positive rational multiple of \(\sqrt L\). Apply (7) on \([u,t]\) for that multiple and a sufficiently large fixed grade range. The actual trajectory in the definition of \(F_{s,t}^{(V)}(z)\) has the same eventual effective grade as the arm started from that actual state at \(u\), by ordinary addition of departure counts. Passing to the limit yields
\[
                F_{u,t}(z_-)\le F_{s,t}(z)\le F_{u,t}(z_+).
\]
The new map \(F_{u,t}\) is independent of \(Z\) by the preceding paragraph. It is continuous at every deterministic argument almost surely, hence at the independent random argument \(Z\) almost surely. Squeezing by rational brackets proves
\[
                    F_{s,t}(z)=F_{u,t}(F_{s,u}(z)).
\]
The same bracket proof with a deterministic real input is obtained by approximating it from the rationals, or by including it in the original countable family. For several cuts apply the bracket successively to this one original trajectory. At each cut its limiting grade is a function of the preceding submaps, independent of the next one by the small-total-length result. This proves the subdivision hypothesis in §1.

### Beyond a single short interval

We can now invoke §1. On any fixed partition with pieces of lengths at most \(\lambda\), all the limiting maps are independent, regardless of the sum of those lengths. Follow the genuine trajectory from \(x\) successively through the partition. On the first piece its normalized grade has the stated limit and its actual state is within a polynomial offset of its predicted floor. If this holds up to the beginning of a piece, apply (7) there with rational brackets about the limiting grade as above. Independence of the next map from all preceding maps gives continuity at the limiting grade. The next actual grade converges almost surely to the map applied at that grade. Equation (6) propagates a polynomial offset to the next cut. The exponent may increase, but the number of cuts is fixed, and the comparisons are simultaneous for every fixed integer exponent and grade range.

At each transition the centered increment has conditional law \(N(0,(t-s)/4)\), regardless of the preceding grade, by independence and the marginal law of the map. Thus the limiting grades at the cuts have exactly the desired Brownian finite-dimensional laws. Every original subsequence admits such a further subsequence, proving the first assertion. This proof also permits moving observation dates with the same fixed limiting time fractions. For strictly ordered positive limiting times use the actual moving integer cuts and subdivide them at the same fixed fractions. Every positive limiting gap and every strict inequality in the short-interval proof persists. One can choose the short partition with all piece lengths strictly below \(\lambda\), and in §1 the expanded terms use total duration strictly below \(\lambda\) for large \(m\).

## 5. The mark in each individual row

Assume \(|f|\le1\), and write the source as \(x=av+r\), \(V\le v<2V\), \(0\le r<a\). By taking subsequences suppose \(\log a/L\to A\). Put
\[
     s=(A+1/2)/\nu,\qquad n=\lfloor sL\rfloor,
          \qquad Z=(Q_n(x)-n/2)/\sqrt L .
\]
Then \(Z\Rightarrow N(0,s/4)\). With probability tending to one the path through date \(n\) stays above the fixed mark boundary, and
\[
                0\le T^n x-3^{Q_n(x)}2^{-n}x\le L^D                    \tag{10}
\]
for some fixed \(D\). Indeed use a fixed partition with all lengths below \(\min(\lambda,1/8)\) in the proof just given. At each cut the normalized grade is tight and (6) propagates an offset bounded by a fixed polynomial with probability tending to one, by taking the grade ranges large. The exponent in (6) can be chosen independently of the fixed grade range. The projected magnitude at each cut is at least \(V^{1/2-o_{\Pr}(1)}\). The trivial lower bound of halving per step keeps the interior of every piece high. Nonnegativity in (10) follows directly from the actual shortcut recurrence.

Fix a bounded real interval \(I=[u,u+\epsilon)\), \(0<\epsilon<1\), for the grade variable \(Z\). Set
\[
 k=\lceil n/2+u\sqrt L\rceil,\qquad
 W=2^n/(a3^k)=V^{1/2+o(1)},\qquad
 Y=V/W=V^{1/2+o(1)},\qquad
 b(v)=\left\lfloor\frac{v+r/a}{W}\right\rfloor .
\]
Every full \(b\)-cell contains \(W+O(1)\) consecutive values of \(v\). The at most two clipped cells have total probability \(o(1)\), and the distribution of \(b\) differs in TV by \(o(1)\) from the uniform integer population on \([Y,2Y)\).

For **any** \(|H_V|\le1\) on those cells,
\[
           \mathbb E[H_V(b){\bf1}_{Z\in I}]
              =p_I\mathbb E H_V(b)+o(1),\qquad
           p_I=\Pr(N(0,s/4)\in I).                                    \tag{11}
\]
To prove it fix small \(\sigma>0\), and use the centered grade at \(n'=\lfloor(s-\sigma)L\rfloor\) divided by \(\sqrt L\). Conditional on **each full cell**, this converges to \(N(0,(s-\sigma)/4)\). In fact the log of the new cofactor length is \((1/2+o(1))L\), its new spacing exponent tends to \(2A\), and the new time fraction tends to \(2(s-\sigma)<(1+2A)/\nu\). The translation in that shorter population is unrestricted. The convergence is uniform over the full cells, since a sequence of violating cells would itself be covered by the first assertion. This proves the analogue of (11) at \(n'\). On the original full population the difference of the two normalized centered grades converges to \(N(0,\sigma/4)\) by the joint assertion. The membership indicators therefore disagree with upper probability tending to zero as \(\sigma\downarrow0\), by first excluding small neighborhoods of both interval endpoints. This proves (11), including for moving tests.

On \(Z\in I\) and (10), the true terminal state belongs to the family
\[
       3^e b+c,\qquad 0\le e\le \epsilon\sqrt L+1,
           \qquad 0\le c\le 3^{\epsilon\sqrt L+1}+L^D+1 .               \tag{12}
\]
Indeed \(e=Q_n-k\) is nonnegative, and the offset includes the discarded fraction of the base times \(3^e\). For a proportion at least \(1-O(\epsilon)-o(1)\) of the possible \(b\)'s, **every** mark in (12) equals \(f(b)\). Apply the [mixed-family estimate, PR222 (1)](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate) with center zero, exponent \(1/2\), and duration \(\lfloor(\log_2Y)/3\rfloor\). The initial log weight and grade spread are \(O(\epsilon\sqrt L+\log L)\). The unfinished binary period costs \(O(Y^{-2/3})\) and every intermediate state exceeds the mark boundary. Thus failure of simultaneous counted fusion can be tested by a bad-cell indicator with the claimed mean bound.

Take that bad-cell indicator for \(H_V\) in (11). The resulting cost on \(Z\in I\) is \(O(\epsilon)p_I+o(1)\), which is crucial when summing the bins. Taking \(H_V=f\) there gives
\[
            \mathbb E[f(x){\bf1}_{Z\in I}]
                   =p_I d+O(\epsilon)p_I+o(1).
\]
Partition any fixed bounded grade window into finitely many such bins. Sum, then let \(\epsilon\downarrow0\) and enlarge the window using the normal tail. This proves (1).

### Including even spacings for the mark

For (1) the oddness condition on \(a\) can be dropped. Write \(a=2^u a_0\) with \(a_0\) odd, \(r=2^u r_0+p\), \(0\le p<2^u\), \(g=Q_u(p)\). Then
\[
           T^u(av+r)=3^g a_0 v+3^g r_0+T^u p .
\]
All states through this prefix exceed the fixed boundary for large \(V\). The new spacing is odd, still at most a fixed power of \(V\), and has unchanged part outside \(S\). Since \(0\le T^u p<2\cdot3^g\) by the affine recurrence, reducing the intercept modulo the new spacing costs only boundedly many cofactor endpoints. Apply (1) in the odd case. In particular one may prescribe **any** initial binary word of length \(O(\log V)\) at a power-of-two spacing.

## Scope

The Subspace Theorem is used at increasing but individually fixed dimensions, taking the scale limit first. This gives no uniform control as \(C\to\infty\). Nor does (1) include a spacing with an arbitrary exponentially large part outside a fixed set of primes, such as an unrestricted \(2^H+1\) with \(H\) proportional to \(\log V\). At the ordinary endpoint the argument retains a large real cell population. It does not prove descent of the individual completion of a prescribed prefix.

## Machine-checked finite calculation

[LowDegree.lean](LowDegree.lean) proves the finite expectation calculation in §1 over any linearly ordered field. Given orthogonal expansions, zero means of the omitted terms, influence bounds, and factorization of the indicated low-degree terms and their pairs, `independence_error` bounds the product-expectation error by the number of factors times the individual truncation tolerance. This applies directly to finite probability spaces. Lean 4.36.0 with Mathlib and warnings treated as errors reports only `propext`, `Classical.choice` and `Quot.sound`. The construction of the projections and the probabilistic, number-theoretic and limiting arguments in this note are written proofs.
