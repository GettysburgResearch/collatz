# Missing ordinary bits and missing trits have the same posterior curve

**PROPOSED, source-qualified.** We use [BINARY](BINARY.md), [DEGREE](DEGREE.md), [FLIPS](FLIPS.md), their proposed inputs and [PR 239, FORK][F]. The curve below is the one in [PR 239, DISTORTION §1][D] and [PR 250, DIAGONAL][R]. The experiments here concern direct access to ordinary binary or ternary digits. The rank models in those references impose different access rules.

## 1. Two experiments

Let p be the limiting mean of a Boolean mark and $V=p(1-p)$. Define $P_\theta$ as in DISTORTION, $0<\theta<1$. One convenient construction of its law uses moments. For the r-th moment start r independent standard Brownian motions at zero through time $1-\theta$. Then let them coalesce on meeting through time 1. If L distinct positions remain, put
$$
                      \mathbb E P_\theta^r=\mathbb E p^L .        \tag{1}
$$
Equivalently, color the distinct outputs of a duration-$\theta$ coalescing map on the line independently with Bernoulli(p) labels. Integrate the resulting function against $N(0,1-\theta)$, keeping the map and colors fixed. FORK uses twice these times, equivalent by Brownian scaling. Put $P_0=p$ and $P_1\sim\operatorname{Bernoulli}(p)$. The reflection principle for two motions gives
$$
       \operatorname{Var}(P_\theta)=V A(\theta),\qquad
       A(t)=2\arcsin(\sqrt t)/\pi .
$$

Consider either of these digit experiments. Outside the indicated band **all** digits are shown.

* **Binary.** Use an ordinary uniform integer on $[2^n,2^{n+1})$ and a fixed Boolean mark invariant above a fixed cutoff with natural mean p, or a Boolean table differing from it on a vanishing fraction, as in BINARY. Hide the free positions $an\le i<bn$, where $0\le a<b\le1$. Put $\mu=1-\log_2(3)/2$.
* **Ternary.** Use any of the unit landing marks in DEGREE §1. Hide the positions $an\le i<n$ with $0\le a<1$.

Denote the table by $F_n$ and its conditional expectation given all shown digits by $P_n$. We claim
$$
                  P_n\ \Longrightarrow\ P_\theta,\qquad
        \boxed{\quad
         \theta=\begin{cases}
                 (1-b)/(1-\mu a)&\text{binary},\\
                 a&\text{ternary}.
                \end{cases}\quad}                                \tag{2}
$$
The binary case applies, for instance, to predicting whether the full word leads to 5 by time $5n$. Thus the **same** curve as in the trit calculation measures the cost of concealing the middle of an ordinary binary word, with a change of parameter. The curve depends on p. No equality of the two underlying means is required.

**Sparse holes and additional access.** In either experiment we can show many more digits. Choose deterministic sets $J_n$ inside the hidden band such that the empirical measures $n^{-1}\sum_{i\in J_n}\delta_{i/n}$ converge to a measure having the full closed band as support. One example is every seventh digit there. Hide just $J_n$, or even just a uniformly random subset S of $J_n$ of any size $k_n\to\infty$, independent of the input and with positions disclosed. Use $k_n=|J_n|$ for the deterministic version. The posterior is still $P_n+o_{L^2}(1)$.

Even with $o(k_n)$ expected **additional** probes to these hidden digits, classical or quantum, the optimal limiting probability of error and the optimal limiting mean squared error are respectively
$$
       \boxed{\quad\mathbb E\min(P_\theta,1-P_\theta),\qquad
                         V[1-A(\theta)].\quad}                    \tag{3}
$$
The same holds with squared loss and output mesh $2^{-c}\mathbb Z$ for a fixed nonnegative integer c, adding $\mathbb E\operatorname{dist}(P_\theta,2^{-c}\mathbb Z)^2$ to the second value. Optimality here allows nonuniform unrestricted processing of shown digits. For example, even if only $\lceil\log\log n\rceil$ uniformly random positions in the middle third remain hidden, the prediction error cannot asymptotically beat that from hiding the entire middle third without reading order $\log\log n$ hidden digits.

## 2. Variance and stability of the posterior

For V zero all conclusions follow from convergence to a constant. Otherwise choose a random nonconstant spectral support B as in BINARY or DEGREE and put $D_n(J)=|B\cap J|$. For the binary case the weighted moment argument of BINARY §3 gives
$$
          D_n(J_n)/n\ \Longrightarrow\tfrac12\int \mathbf1_{\mathcal H}(z)\,d\lambda(z),\qquad
          \mathcal H=\{z:W\text{ has a zero in }(1-z,1-\mu z)\},
                                                                    \tag{4}
$$
where $\lambda$ is the limiting empirical measure and W is ordinary Brownian motion started at zero. For clarity, weak convergence of the spectral measures alone would not justify testing a varying digit set. Instead in each moment sum insert $\prod_j\mathbf1_{i_j\in J_n}$, so the averaged absolute errors of FLIPS (2) still tend to zero. The remaining deterministic integrals converge against the product of the empirical measures. Their discontinuity sets have zero limiting mass since $\lambda$ is dominated by Lebesgue measure. This gives (4).

The set $\mathcal H$ is open in $(0,1)$, so the right side vanishes precisely when there is no Brownian zero in the union of the intervals over $a<z<b$. This union is $(1-b,1-\mu a)$. The probability is $A(\theta)$ by the reflection principle, including zero probability at $b=1$. Thus
$$
                 \lim_{\epsilon\downarrow0}\limsup_n
                     \Pr(D_n(J_n)\le\epsilon n)\le A(\theta).
                                                                    \tag{5}
$$
There is a matching lower bound even for **zero** selected digits from the full hidden band. We prove this by a direct replica argument in §3. Weak convergence of rescaled degree alone would not suffice, since a negligible but growing number of selected digits could otherwise destroy the zero atom.

In the ternary case the same insertion of $\mathbf1_{i\in J_n}$ in [DEGREE §§2–3](DEGREE.md) gives $D_n(J_n)/n\Longrightarrow(2/3)\lambda([0,X])$ with X of distribution A. Indeed the empirical cumulative measures converge uniformly by continuity of the limiting one and the first and second moment errors there are averaged absolutely. The limiting zero probability is $A(a)$. FORK gives (2) when $0<a<1$ and at zero nothing is shown. In particular the variance of $P_n$ tends to $V A(\theta)$. Rounding the trit cutoff by one does not change this conclusion by sandwiching the projection energies between nearby levels, then using continuity of A. Nested projection gives vanishing squared distance between the two roundings. A varying table with vanishing squared discrepancy changes any posterior by at most that discrepancy in squared norm.

## 3. Direct replicas with a common low and high word

For the binary experiment with $b=1$, the full posterior variance tends to zero already by (5) applied to the full band. Suppose $b<1$. For the r-th moment of $P_n$ take r conditionally independent replicas with the common shown digits. Put $A_n=\lceil an\rceil$, $B_n=\lceil bn\rceil$ and write
$$
      x_i=L+2^{A_n}V_i+2^{B_n}H,\qquad i=1,\ldots,r,
$$
where L is uniform on the low $A_n$ bits, the $V_i$ are independent uniform $(B_n-A_n)$-bit words and H consists of a leading one and $n-B_n$ uniform bits. All sampled words are independent. We may use the exact fixed mark by the marginal discrepancy bound.

The limiting centered count paths have a particularly simple coupling. In the time units of [FLIPS §7](FLIPS.md), up to $\mu a$ all motions agree. From $\mu a$ to b they are independent motions from the common starting position. From b onward they coalesce on meeting. Here and below use the same variance rate on every segment. Distinct final positions receive independent Bernoulli(p) colors, shared on equality. We give the details of the comparison, which for a full band requires no displacement estimates from FLIPS §§4–5.

### Independent prospective records in the middle

Use the prospective short intervals in [FLIPS §§2–3](FLIPS.md) with times s measured in **n shortcuts**, prior to the final rescaling by $\mu$. Stop the path comparison at $s_*=(1-\kappa)/\mu$ with $0<\kappa<1-b$. First work on any aligned binary cell of length $2^{\rho n+o(n)}$ with $\rho>1-\kappa$, fixing only leading bits of H. All replicas remain uniform on this cell marginally. The three time regions are
$$
           0<s<a,\qquad a<s<b/\mu,\qquad b/\mu<s<s_*.
$$
Use finitely many strictly separated short intervals strictly inside these regions, of sufficiently small total duration. For an interval beginning at date $k_0=\lfloor sn\rfloor$ of length h take the same finite list of deterministic incoming grades on every arm, padding lists when necessary. With k the minimum grade, $k=k_0/2+O(\sqrt n)$, the record reads
$$
             3^k 2^{-k_0} x_i = w+\phi,\qquad
             w\bmod 2^h,\quad \lfloor 3^{D+\lceil\sqrt n\rceil}\phi\rfloor
$$
where $0\le\phi<1$ and D is the grade spread $O(\sqrt n)$. Equivalently this partitions the phase of $3^k2^{-k_0-h} x_i$ into $2^h$ times a subexponential number of cells. As in FLIPS §3 it gives every proposed evaluation with vanishing probability of floor errors. We claim that all these records have asymptotically the independent uniform law in total variation, using just one shared record per interval in the first and third regions, and **one per replica per interval** in the middle.

In the first region the interval ends before $A_n$, so the record depends only on L exactly. At the initial date zero one uses the actual parity tape for a sufficiently short first interval. When $a>0$ it too depends only on L. In the third region changing $L+2^{A_n}V_i$ to zero changes the real start by at most
$$
                3^k 2^{-k_0+B_n}\le 2^{-c n}
$$
for some $c>0$ by the strict margin. The chance of crossing a record boundary is $o(1)$, by marginal uniformity with subexponential extra precision as in FLIPS §3. More explicitly, refine the fractional record by a further factor $3^{\lceil\sqrt n\rceil}$, still covered there. Only the outermost refined cells at each original boundary need be charged. Thus we may use common third-region records depending only on H. The joint first- and third-region records already have the required law by the **one-arm** comparison on $x_1$, since the replacements cost $o(1)$. Joint assertions involving date zero will follow by inward approximation below, as in PR 230.

In the middle region condition on L and H. The record slopes in the independent variable $V_i$ are
$$
                     3^k2^{A_n-k_0-h}.                            \tag{6}
$$
The conditioning supplies arbitrary translations of the grids. We verify the Fourier separation of FLIPS §3 directly. Put $V_0=2^{B_n-A_n}$. With the total duration sufficiently small relative to the positive margins $s-a$ and $b-\mu s$, each bare slope has absolute value at least $2^{3c n}/V_0$ for a sufficiently small $c>0$. For frequencies bounded by $2^{h+\xi n}$ at each date, take $\xi$ smaller than the time separations and the margins $s-a$, and the sum of all $h+\xi n$ below $cn/10$. The two-orders of nonzero terms lie in
$$
                   [A_n-k_0-h,\ A_n-k_0+\xi n].
$$
These are strictly negative and linearly separated from one another for fixed strictly separated intervals. Exactly as in FLIPS §3 any nontrivial sum of such terms has distance at least $2^{cn}/V_0$ from an integer. For completeness, clear denominators by a common power of two and use the coordinate forms at 2 and 3. At infinity replace the nearest integer coordinate by the difference. A violation gives product at most $(2^{cn}/V_0)2^{cn/10}$. For nearest integer zero omit that coordinate and replace one nonzero term by the sum, dividing this bound by the replaced term's original absolute size, at least $2^{3cn}/V_0$. The products are exponentially small at at most exponential heights. The rational Subspace Theorem would therefore give a fixed linear relation on a subsequence, excluded by the separated two-orders including nonnegative order for any nonzero nearest integer. A single term against zero is excluded by size alone.

The geometric sum and Fejér smoothing of FLIPS §3 now give the claimed joint uniformity of the middle records, uniformly in the conditioned words. The translations do not change a Fourier magnitude. In the case $a=0$ there is no first region. A short initial tape at date zero within the middle region uses only the low h bits of each independent $V_i$. This gives the needed initial marginal comparison.

### Assembly and terminal colors

Apply the short-map construction of [FLIPS §6](FLIPS.md) and [PR 230, COALESCENCE §1][C]. To specify the application, each individual arm has the usual one-arm residual, monotonicity and order estimates since it is marginally uniform on the cell. On first- and third-region intervals, all finite evaluations on the replicas have the common record, giving the common coalescing transition of COALESCENCE §1. In the middle, the records conditional on the shared words give independent transitions. The vector replacement argument of FLIPS §6 applies to r maps just as to two, by summing the resampling cost over the fixed number of coordinates and using monotonicity only within an arm. In particular the small-total-duration independence just proved extends to consecutive intervals by the product decomposition there. The resulting transitions apply at random incoming grades by deterministic brackets as in that proof.

There is a detail concerning the total duration bound near the two region boundaries. First leave strips of fixed width $\delta$ around those boundaries and at zero. For the trimmed regions the total duration bound in the record comparison is a fixed positive number depending on $\delta$, the cell slack and the region lengths. The small frequency slack $\xi$ may depend further on the gaps and the number of intervals, as in FLIPS §3. This suffices to obtain independence and the stated transition of the composed maps on the finitely many trimmed regions by FLIPS §6, including arbitrary subdivisions within them. The number of regions stays bounded as $\delta$ decreases.

For clarity, to remove the strips one may work on any subsequential joint limit of actual paths and all rational evaluations of the trimmed maps for a sequence of widths tending to zero. Marginal tightness and the modulus bound on actual paths hold by the one-arm theorem. Within each trimmed region, paths started at deterministic rational grades bracket the actual path whenever separated at the start, using the marginal simultaneous order and residual comparisons of FLIPS §6 on a finite subdivision. Equivalently use the composition there at each of two deterministic rational bracket inputs. Start the ideal trimmed process at zero and pass it through the independent trimmed maps, keeping its grade unchanged on deleted strips. The actual displacement across the strips tends to zero in probability as $\delta$ decreases. If the incoming actual and ideal grades differ by at most $\eta$, enclose both with slack by rational grid points at distance at most $4\eta$ apart, using the **ideal** input only to choose the bracket. On a bounded range this uses a finite grid. Since the ideal input is independent of the next trimmed map and each marginal map preserves the mean, the expected output gap is at most $4\eta$. Tightness removes the range bound. Markov's inequality and induction over the fixed number of regions let $\eta$ tend to zero, so the actual and ideal outputs differ by a quantity tending to zero in probability. This argument does not assume independence of the deleted strips. The trimmed Brownian transitions converge to those of the full regions by continuity, using the reflection principle for incoming grades tending together on a coalescing interval. The same argument allows finitely many extra observation dates. This gives the claimed joint paths up to $s_*$.

For localization at the cut take aligned cells of length $2^{n-N-\lceil\sqrt n\rceil}$ with $N=\lfloor\kappa n\rfloor$. They fix only common bits by $1-\kappa>b$. Through $s_*-\epsilon$ their length gives the strict margin required in the record comparison. The extension to $s_*$ in mean conditional distance follows by the marginal modulus estimate as in FLIPS §6. At the crossing of the linear part below $2^N$, use the common baseline $x_1$ for every replica. All relative displacements are $O(2^{B_n-n})$ and their real effect at the cut is $O(2^{N+B_n-n})=o(1)$. The selected grades therefore use the same landing formula and polynomial error allowance as in FLIPS §7.

Apply [COALESCENCE §§2,4][C] to these grades. The bin estimate sums against the bin probabilities on each of the r arms. On each terminal stratum with a specified equality pattern the law has a density in the remaining distinct positions, converging in total variation as $\kappa$ decreases to zero. Indeed after b the system is precisely the finite coalescing system of that reference, with a random initial configuration independent of the following transitions. Condition on the configuration and integrate the bounded total variation errors. The angular box approximation and grade averaging of FLIPS §7 then give independent Bernoulli(p) labels at distinct positions, using the same label for each group meeting. The common log angle need only have bounded density in the continuous octave and interval discrepancy $O(2^{-n})$ from it, both as in FLIPS §7.

The r-th posterior moment consequently tends to $\mathbb E p^L$ for this experiment. Translation by the common position at time $\mu a$ is irrelevant to meetings. Rescale the remaining duration $1-\mu a$ to one. Its fraction spent coalescing is $(1-b)/(1-\mu a)$ as claimed. All moments determine the law on $[0,1]$. This proves (2), including the required variance lower bound.

## 4. Few probes among random holes

Use S as in §1 and set $d=o(k_n)$. For either experiment the expected nonconstant spectral mass available to a projection of degree at most d **in S alone**, allowing arbitrary dependence on all the other digits, is
$$
        \operatorname{Var}(F_n)\Pr_{B,S}(|B\cap S|\le d).
$$
If $D_n(J_n)>\epsilon n$, the conditional probability is uniformly $o(1)$ by the hypergeometric mean and variance, at least $\epsilon k_n$ and at most $k_n$ respectively. For the remaining terms use (5) or its ternary version and let $\epsilon$ decrease to zero. The limsup of the displayed mass is at most $V A(\theta)$. But the full-band posterior $P_n$ is already available at degree zero in S and has limiting variance exactly $V A(\theta)$ by (2). By nested orthogonal projection the expected squared norm of the projection of $F_n-P_n$ at degree d in S is $o(1)$, including at degree zero. This proves the posterior assertion.

For a capped probe algorithm returning $Y\in[0,1]$, its mean output given the input and S has degree at most twice the cap in one-hot digit variables by the quantum polynomial method, or the cap classically. In either case it belongs to the corresponding product degree space. Under a sublinear cap the preceding estimate and Cauchy–Schwarz give $\mathbb E[(F_n-P_n)Y]=o(1)$. Expand $\mathbb E(F_n-Y)^2$ and replace the mixed term using this identity. The result is
$$
               \mathbb E[P_n(1-P_n)+(P_n-Y)^2]+o(1).
$$
All output alphabets in §1 permit clipping to $[0,1]$. Rounding $P_n$ to the nearest allowed output is optimal for this expression and requires no additional probes. For Boolean Y the squared loss is the error probability. Convergence in (2) and continuity of the minimized pointwise costs prove (3). Expected sublinear algorithms can be stopped after a sublinear cap at vanishing loss by Markov's inequality.

## 5. Finite check

[check_bands.py](check_bands.py) compares direct cell averages with the hypergeometric spectral formula, hiding every possible subset of a band. For the visit-to-five table through $5n$ the band is the middle third of the free bits. For the unit landing miss table the band is the upper two thirds of the trits. With `--bits 15 --trits 9`, the last binary and ternary full-band optimal bit errors are 0.408447 and 0.162247 respectively. Hiding only two random band positions instead gives errors 0.300677 and 0.151887. Fixed hole counts lie outside the diverging-count assertion. This check tests finite probability and spectral identities only.

[F]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/FORK.md
[D]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/DISTORTION.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[R]: https://github.com/GettysburgResearch/collatz/blob/4096b9104ff4caa53de70abfef88ad98bca37cbe/research/tate-20261220/DIAGONAL.md
