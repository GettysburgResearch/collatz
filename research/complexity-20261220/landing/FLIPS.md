# Coupling two ordinary orbits after sparse changes of input bits

**PROPOSED written theorem, source-qualified.** This is the analytic input for [the ordinary binary degree law](BINARY.md). It uses the proposed comparison theorems in [PR 230][P], the slicing and fresh displacement argument in [PR 232][T], and their dependencies. The rational Subspace Theorem is used ineffectively. The two trajectories considered here are deterministic functions of **one ordinary random integer**. The limiting independence on specific time intervals needs a proof, since separation of the trajectories on those intervals alone says little about their parity correlation.

## 1. Statement

Use $T(2x)=x,\ T(2x+1)=3x+2$, write $Q_k$ for the first k odd departure count, and set $\gamma=\log_2 3,\ \mu=1-\gamma/2$. Let $f$ be a Boolean mark of natural mean p on positive integers satisfying $f(Tx)=f(x)$ above some fixed cutoff. Put $V=p(1-p)$. Let x be uniform on $[2^n,2^{n+1})$ in the integers. Its n free bits have indices $0,\ldots,n-1$. Write $x^I$ for toggling each bit in I.

For a finite list $0<z_a<1$ define
$$
       E(z)=\bigcup_a (\mu z_a,z_a)\subset(0,1).
$$
For a finite union E of intervals run two Brownian motions from zero to time 1 as follows. On each interval of E use independent motions, even when starting together. On each complementary interval use independent motions until they meet, then a common motion until the interval ends. Use fresh randomness at each cut. Let $C(E)$ be the probability of equality at time 1. Values of the membership test at isolated cut points do not matter. For a single nonempty interval $(a,b)$ one has
$$
            C((a,b))=\frac2\pi\arcsin\sqrt{\frac{1-b}{1-a}}        \tag{1}
$$
by the reflection principle after b, averaging the normal difference at b. For the empty set put $C=1$.

**Claim.** For any fixed integer $r\ge1$,
$$
 \frac1{n^r}\sum_{0\le i_1<\cdots<i_r<n}
  \left|
      \mathbb E_x[(f(x)-p)(f(x^I)-p)]-V C(E(i_1/n,\ldots,i_r/n))
  \right|\ \longrightarrow\ 0,\quad I=\{i_1,\ldots,i_r\}.           \tag{2}
$$
A zero position gives an empty time interval. The result still holds inside the expectation conditional on any specified original values of those r bits, with the error in (2) uniform over these finitely many prescriptions. We use all sets together. We do not infer the same for an exceptional sequence of fixed locations.

To see the two ends of an interval, a term $2^i$ of the displacement is invisible modulo the binary tape before date i. At a typical grade near date k, its real contribution is about $2^{i-\mu k}$. It fades at date $i/\mu$. Rescaling k by the contraction time $n/\mu$ gives precisely $(\mu i/n,i/n)$. Different bits can have overlapping intervals. Independent resampling in **time** applies on their union.

## 2. Reduction to a translated pair and the relevant limits

Fix the original digits, so $x^I=x+b$ on this event, with $b=\sum_a\epsilon_a2^{i_a}$, $\epsilon_a=\pm1$. We may suppose the indices are at distances at least $\alpha n$ from each other and from 0 and n. The excluded tuples cost $O_r(\alpha)$ in (2). Fix $\alpha>0$ until the end.

Group by offsets $i_a=i+g_a$, $g_1=0$. We will average the errors over i divided by n, uniformly for all choices of these offsets satisfying the separation. This suffices by summing over $O(n^{r-1})$ choices of offsets. Along a subsequence of retained tuples write $i_a/n\to z_a$. Work initially in time units of n shortcuts. We will show that the two centered counts
$$
      \frac{Q_{\lfloor ns\rfloor}-\lfloor ns\rfloor/2}{\sqrt n}   \tag{3}
$$
through any fixed $s_*<1/\mu$ have the joint limit of motions of variance rate $1/4$, with the rule of §1 on
$$
                         \bigcup_a(z_a,z_a/\mu).                 \tag{4}
$$
More precisely this holds after exclusion of zero-density sets of i as specified in §6. We need the comparison on arbitrary translated cells of length $2^{\rho n+o(n)}$ in the octave whenever
$$
                      \rho>\max(\mu s_*,\max_a z_a).              \tag{5}
$$
We always sample x on the cell with the prescribed initial bits, and have asymptotic probability $2^{-r}$ for that prescription before conditioning.

We detail the changes to [FLOW §§1–4][F], [JOINT §§2–4][J] and [COALESCENCE §1][C] in PR 230. The term “grade” below is the odd count, possibly with an initial offset. Use the proposed short-interval maps of FLOW (8) on both arms. At positive starting time s, set $k_0=\lfloor sn\rfloor$, and for input w use initial grade $K=\lfloor k_0/2+w\sqrt n\rfloor$. The starting integer for the short calculation on arm $a=0,1$ is
$$
                      \lfloor 3^K2^{-k_0}(x+ab)\rfloor .          \tag{6}
$$
Through $h=\lfloor tn\rfloor-k_0$ further steps, the map's output is the final effective grade centered at $(k_0+h)/2$ and divided by $\sqrt n$. We need only intervals $[s,t]$ within a single segment of (4) or its complement, first strictly inside these segments. Their lengths are small relative to the slack in (5). We can choose a positive duration bound so that all uses of FLOW and JOINT on the original and shorter populations are strictly within their short-time limits.

## 3. Prospective grids with specified bits

Take finitely many disjoint strictly separated short intervals at positive times, of sufficiently small **total** duration, also separated from every $z_a$. At each starting date use the minimum prospective grade k of a finite list of evaluations and its spread $D=O(\sqrt n)$. Write
$$
        3^k2^{-k_0}x=w_0+\theta,\qquad w_0\in\mathbb Z,\quad0\le\theta<1 .
$$
The records $(w_0\bmod 2^h,\lfloor3^{D+\lceil\sqrt n\rceil}\theta\rfloor)$ are within $o(1)$ in total variation of independent uniform records, even given the prescribed initial bits. A finite collection of evaluations on **both** arms at the same date uses this one record. Indeed for $K=k+e$ the input to the map is
$$
                 3^e w_0+\lfloor 3^e\theta+ab3^{k+e}2^{-k_0}\rfloor .
$$
The chance that the phase cell contains any floor jump is $O(3^{-\lceil\sqrt n\rceil})$ per evaluation, exactly as in JOINT §2, irrespective of b.

For the record assertion apply the proof of FLOW §2, adjoining the coordinates $x/2^{i_a+1}\bmod1$ with a two-cell partition to read the bits. Here are the changes in that proof using n as the logarithmic scale. Let $V_0$ denote the cell length, so $\log_2 V_0/n\to\rho$. Choose $c>0$ much smaller than $\rho-\max(\mu s_*,\max z_a)$. The torus slopes are $3^k2^{-k_0-h}$ for a record and $2^{-i_a-1}$ for a bit. In FLOW's separation argument use coefficients bounded by $2^{h+\xi n}$ and $2^{\xi n}$ respectively, with the sum of all h and all $\xi n$ below $cn/10$, and $\xi$ smaller than one quarter of each time separation.

Any nontrivial such sum of slopes with coefficients has distance at least $2^{cn}/V_0$ to the nearest integer for n large. Indeed use the same rational Subspace Theorem argument as FLOW (4), multiplying the terms and the nearest integer by the common power of two clearing the denominators. Use coordinate forms at two and three. At infinity replace the nearest-integer coordinate by the difference if the integer is nonzero. The product bound under a violation is at most $2^{cn}V_0^{-1}2^{cn/10}$. If the integer is zero, replace one nonzero term by the sum instead. Divide that bound by the absolute value of the replaced term before clearing denominators, at least $2^{-\rho n+3cn}$ by (5) with c sufficiently small. Both products are exponentially small at heights at most exponential. A fixed relation on any subsequence is excluded by the separated two-orders. Before denominator clearing their ranges are $[-k_0-h,-k_0+\xi n]$ or $[-i_a-1,-i_a-1+\xi n]$, and the integer has nonnegative order if included. Thus a unique least order persists for any fixed nonzero relation. In dimension one with zero nearest integer the lower bound on the term already suffices.

The Fejér smoothing argument in FLOW §2 now has exponentially small total Fourier error, since each tested average is $O(2^{-cn})$ by geometric summation. The extra bit partitions have only two boundaries, and the record precisions beyond h bits are subexponential. This proves the record assertion and small-total-duration independence of the limiting **vectors** of evaluations, as in JOINT. None of this requires independent binary tapes between the two arms at one date.

## 4. The two possible transitions

On a short interval strictly within a segment, consider the set of **active** indices satisfying $i_a<k_0$ and $i_a>\mu(k_0+h)$, with margins at least $\eta n$ for a fixed $\eta>0$. Every other index satisfies either $i_a>k_0+h$ or $i_a<\mu k_0$, also with positive linear margins. We use intervals and locations for which these alternatives cover the whole list. In the limit this condition holds for every interval strictly inside a segment obtained by cutting at all endpoints of (4).

The terms after the block start that correspond to $i_a>k_0+h$ contribute integer multiples of $2^h$ in (6). They do not affect the parity words in the block. Terms with $i_a<\mu k_0$ contribute exponentially small displacements before the floor. The record estimate of §3 lets us delete them at a vanishing error cost in every finite list of evaluations. If no indices are active we thus have the **same map** on both arms. Its finite-list law is the coalescing transition by COALESCENCE §1, using the same prospective record.

Suppose instead that the active set is nonempty. We need just one evaluation per arm on this short interval, at arbitrary fixed deterministic grades as in (6). We will prove the following.

**Transition claim.** Except for $o(n)$ locations i, the centered increments on the two arms have independent centered normal limits of variance $(t-s)/4$, with convergence in the sense of vanishing averaged bounded-Lipschitz error. The assertion holds uniformly over the fixed gap lists, fixed bounded scaled grade ranges and fixed margins above.

Condition on a phase cell of the ideal record of §3. The binary variable $w_0$ through h bits is uniform. In estimating the ideal record we can take any representative $\theta$ of its cell and use exact floors there. The two arms are odd-slope affine functions of one Haar input, with effective grades $K_1,K_2=k+O(\sqrt n)$. Marginal parities are fair and each centered count is a martingale in the binary filtration. At step l in the block call the slopes tied if their effective grades $K_1+Q_l$, $K_2+Q'_l$ agree. If the expected number of tied dates is $o(n)$, the argument of [BLOCK §§4–5][B] gives independent Brownian limits. On nonzero gaps, the affine congruence for successive matches and the simple random walk of the gaps at jumps give the occupation bound BLOCK (4). The zero-gap part here is negligible by hypothesis. The entropy comparison and martingale bracket argument there are unchanged. Equivalently one can use the uniform off-diagonal covariance estimate [PR 233, RATES (1)][R] followed by the bounded-increment martingale limit. It is important to bound **all** ties, including returns after a first equality.

## 5. Occupation of ties on an active interval

We prove the required $o(n^2)$ bound after summing expectations over i. Take the same fixed set of active bit labels in the list, splitting into the finitely many possibilities. Use $a=i+g_{a_0}$ for the lowest active bit and $a+g'_l$ for the active positions with $g'_1=0$. After possibly exchanging the two arms the active displacement is $2^a B_0$, where
$$
     B_0=\sum_l \epsilon'_l2^{g'_l}>0,\qquad
     d=\lfloor\log_2 B_0\rfloor .
$$
This multiplier is independent of i and can itself have exponentially large size. Use only this displacement in the prospective calculation, having removed the inactive terms. At a tie at step l, let K denote the common effective grade, $u=k_0+l,\ p=u-a$. The integer difference $D^*$ of current states, in the order making the displacement positive, satisfies
$$
                  D^*= B_0\,3^K2^{-p}+O(n^{10}).                 \tag{7}
$$
Indeed the projected real starts have this scaled difference at equal grade. The initial floor error has size at most one. Its affine evolution has bounded expected square root by the one-arm contraction in FLOW §3, so the bound holds with high probability simultaneously for all dates on each pair. This argument uses the ideal record with $\theta$ fixed. The errors at a tie and the integer difference are prefix quantities, since the dependence on the unread binary input cancels. At a retained tie the main term is exponentially large by the margins and $K=u/2+O(n^{2/3})$, the latter with high probability. The current first state on the fresh binary tail is Haar, since its slope is odd.

Here is the arithmetic argument to apply [TOWERS §§1–3][T]. Drop $l<\zeta n$ and $l>h-\zeta n$, with $\zeta$ small. Use $H=\lfloor \theta_0 n\rfloor$, $\theta_0>0$ small compared with $\zeta,\eta$. On the board for $X=B_0/2^d\in[1,2)$ use $100n$ rows. As in TOWERS, the horizontal coordinate is bit position divided by $\gamma$ and the vertical coordinate w is row minus half the bit position. For a tied prefix the bit position near which to sample is $p-d+O(H)$ and the vertical band of width $\sqrt H$ is centered at
$$
                       w_K=K-(p-d)/2 .                           \tag{8}
$$
Here $p-d\gg_\eta n$ because the highest active bit lies below $k_0-\eta n$, up to harmless fixed rounding. Also $\gamma K-p+d\gg_\eta n$ by the other margin in the active definition. These inequalities put the rectangles below inside the open board with horizontal coordinate exceeding $2H$, once $\theta_0$ is small enough.

We verify normality, in the terminology of [SLICES][S]. For a tile of side greater than H meeting a rectangle of width H, height $H/32$ in these ranges, the rounding step of [PR 239, TRANSLATE §3][T2] gives integers $p'=p+O(H), K'=K+O(H)$ with
$$
                      \|2^{-p'} B_0 3^{K'}\|\le 2^{-cH}.
$$
Here and below the constants in rounding are fixed, so we retain the above linear margins. The argument is to move inside the tile by a small constant times H near the contact, then round row and bit and use the center bounds [QUADRATIC (3)][Q]. At that interior point the two-order of the center on the new row exceeds the rounded bit, while its real error divided by that bit scale is exponentially small.

The nearest integer z is nonzero since the main term is exponentially large. Use the vector of terms $3^{K'}2^{g'_l}$ and $2^{p'}z$. At infinity replace the last coordinate by the signed difference, and at two and three use coordinates. The product of the local absolute values is at most $2^{-cH}$, and the height is $2^{O(n)}$. By the rational Subspace Theorem a failure on an infinite sequence would force a fixed rational linear relation on a subsequence. The two-orders of the terms are separated by at least $\alpha n$, and the last coordinate has order at least $p'>\max_l g'_l+\eta n/2$. This excludes every such relation. Thus all required rectangles are normal. No subexponential-size assumption on $B_0$ is needed.

At fixed l, group locations i in consecutive bins of length at most $H/100$ (using a regular partition with a possible shorter last bin). In one bin use a common horizontal interval of width H starting at $(p_0-d+2H)/\gamma$, with $p_0$ the value of p at the first location. This ensures sampled bit positions $p'$ on the normalized board obey $H<p'-(p-d)<5H$, allowing bounded coordinate errors. Since $|K-u/2|\le n^{2/3}$ on the good event, the centers (8) lie in a vertical interval of length $O(H)$ in each bin. Use a bounded stack of consecutive rectangles, including one spare at either end. By [TOWERS §2 (5)][T], except on bands crossing the cuts or with more than half their length bad, the changed bits sampled on the band have the rectangular probability bound there. The centers lie on the half-integer lattice. Per bin, at most $O(\sqrt H)+O(\delta H)$ possible center values fail, for arbitrary fixed loss $\delta>0$. For the second term sum the bad lengths, using that every vertical point is in $O(\sqrt H)$ candidate bands. Constants here are independent of $\theta_0$.

The latter count is before conditioning on a tie. For each fixed candidate center w,
$$
       \sum_{i\ \text{in bin}}\Pr(K_1+Q_l-(p-d)/2=w)
                     =O_{\zeta,C}(1),
$$
since the marginal count is binomial, $l\ge\zeta n$, and the centers of its translates have spacing $1/2$ up to $O_C(\sqrt n)$ deterministic perturbations. This follows by summing the Gaussian binomial bound over i. Thus the bad bands at this l cost $O_{\zeta,C}(\delta n)+o(n)$ after summing over all bins. This is the sole averaging over the varying bit locations in the tie estimate.

Translate each retained changed bit $(p',K')$ to $m=p'-(p-d), q=K'-K$. Then
$$
 H<m<5H,\quad |q-m/2|=O(\sqrt H),\quad
     \operatorname{dist}(B_0\,3^{K+q}2^{-p-m},2\mathbb Z)\ge1/2 .
$$
Replacing this last argument by $3^q D^*/2^m$ costs at most $O(n^{10}3^q/2^m)=o(1)$ by (7). The rectangular estimate on $(m,q-m/2)$ is precisely TOWERS (2). Consequently by TOWERS (3) and its §3 the conditional expected increase in the absolute grade gap over $6H$ further steps is $\gg_\delta\sqrt H$ at each retained tie. Other prefixes have nonnegative conditional drift. We impose the retained-prefix conditions themselves, without conditioning on future good events. The marginal binomial laws bound the terminal expected absolute gap by $O_C(\sqrt n)$. Each one-step drift gets counted at most $6H$ times. Thus the total expected fraction of ties, summing also over i and dividing by $n^2$, is at most
$$
      O(\zeta)+O_{\zeta,C}(\delta)+O_{\delta,C}(\sqrt{\theta_0})+o(1).
$$
Taking n large and then $\theta_0,\delta,\zeta$ small in this order finishes the transition claim.

## 6. Assembling the grade paths

For each fixed pair of rational interior times, rational incoming evaluations and positive rational margins, the transition claim has a set of $o(n)$ exceptional locations, uniformly over gap lists. This follows from Markov's inequality with a slowly decreasing tolerance. The bound on the ideal tapes was independent of the cell and of the choice of the initial phase. For any given sequence of gap lists discard $o(n)$ locations by a diagonal choice over these countably many tests. It suffices to prove the required convergence on every remaining sequence after passing to limits of the scaled positions. If the asserted uniform normalized sum failed, choose a sequence of gap lists with positive normalized error and apply this argument to that sequence.

For clarity, the assembly uses the following precise features of the cited proofs.

1. On an arbitrary sequence of cells obeying (5), the simultaneous residual and order comparisons FLOW (6),(7) apply separately on the two arms, since each has a translate of a uniform consecutive input before digit conditioning. The digit event has bounded density cost. Each finite list of limit maps is monotone coordinate by coordinate and almost surely continuous at a fixed input by the one-point normal law. Here monotonicity is only **within** an arm. No relative order between the arms on active intervals is assumed.
2. Form a countable array of short intervals contained within the successive segments cut at the endpoints of (4). Include cut endpoints, the required observation times, and subdivisions and inward approximations. Include rational interior times. By FLOW §4 its marginal limits have the inward continuity (9). Indeed the fair-tape modulus bounds at the two deleted ends survive by bounded density and the two deterministic brackets at the new start have expected gap equal to their input gap. For intervals with endpoints at a cut, approximate from inside by strictly separated rational intervals. To justify the marginal mean and order for endpoints first, the unrestricted marginal limits give order, and the conditional inward bracket uses only the bounded density cost and the **unrestricted** expected bracket gap. Thus no assertion of independence at the cut is presupposed. At time zero only the actual input is used and the initial short tape is fair before conditioning. These comparisons extend §3 and §4 from strictly interior times to touching intervals, and apply the transition claim at all required times by continuity. In an inactive interval the joint transition is the coalescing one. In an active interval, for one input per arm, it is the independent one.
3. The vector argument of JOINT §3 and FLOW §1 now gives independence across the entire finite partition, with no restriction on its total duration. In detail, the compositions within each short interval follow by rational brackets at intermediate grades, continuity of the next map at an independent argument, and the simultaneous polynomial residuals in step 1. This first uses small-total-duration independence only. Subdivide each short interval into m pieces. For a bounded Lipschitz test of finitely many map evaluations, resampling one vector of submaps changes each incoming evaluation after that piece by expected absolute distance $O(m^{-1/2})$. Later **individual** monotone maps preserve expected absolute distances by their means, with independence across the subintervals of this short interval. The mean-square replacement cost of the bounded test is therefore $O(m^{-1/2})$. The product decomposition of FLOW §1 truncated at degree $m^{3/4}$ has vanishing $L^2$ error. Products and products of squares of the truncated tests on a fixed list of short intervals involve only $O(m^{3/4})$ pieces per term, so §3 and touching-interval continuity factor their expectations exactly in the limit maps. Cauchy-Schwarz and telescoping then factor the original tests. It suffices to subdivide within individual segments, so no block with a crossing of an activation boundary enters the argument.
4. Propagate the actual trajectories through the independent vectors of maps by FLOW §4. Conditional on the incoming pair of grades the next vector has its indicated transition since the vector is independent of the past. This identifies (3) at finite lists of times on the entire precritical range. Tightness follows marginally from JOINT §3 by bounded density. The polynomial error from $3^{Q_k}2^{-k}$ times the corresponding launch holds uniformly on the same range, by FLOW (6) on a fixed partition.

We also need the conditional law on cells of the limiting critical length $2^{\mu s_*n-o(n)}$ when $\mu s_*>\max z_a$. For any fixed small $\epsilon>0$, apply the result on every such cell through $s_*-\epsilon$ uniformly by subsequences. Extend constantly through $s_*$. The averaged conditional cost is bounded by the full-population modulus of continuity in probability, using bounded-Lipschitz distance. This tends to zero as $\epsilon\downarrow0$ by tightness. This is the localization argument of JOINT §4. Discarding a final incomplete cell of negligible mass does not matter.

## 7. From counts to the same or different terminal labels

We record precisely the use of [COALESCENCE §§2,4][C] and [INDEPENDENCE §§2–4][I]. Choose $\kappa>0$ small with $1-\kappa>\max z_a$, take $N=\lfloor\kappa n\rfloor$ and $s_*=(1-\kappa)/\mu$. On **both** arms stop the linear part at the first k with
$$
                      3^{Q_k}2^{-k}x<2^N,
$$
using the common x as baseline, even for the displaced arm. Each actual orbit up to this stopping time stays above the boundary of invariance with high probability since $(x+b)/x\to1$. At the cut the extra term $3^{Q_k}2^{-k}b$ is exponentially small by the choice of $\kappa$. The uniform count and residual bounds in §6 apply on a slightly larger precritical horizon. Thus the physical states differ by at most a polynomial from the respective predicted states
$$
        Y(q,x)=2^{N-1+\{\log_2 x+\gamma q\}},\qquad
        k=\lfloor\log_2 x+\gamma q-N\rfloor+1
$$
at the selected grades q. The last step is a halving. The selected centered grades
$(q-(n-N)/(2\mu))/\sqrt n$ have the limits in (3) at $s_*$ divided by $\mu$, by the stopping-time calculation of COALESCENCE (5). They have these limits in mean conditional distance on cells of length $\lfloor 2^{n-N-\sqrt n}\rfloor$ by §6. In particular this holds for fixed grade bins since the two marginal normal laws have no atoms.

On bins of width at most $\epsilon$ in a fixed bounded scaled range, the mixed-family comparison in COALESCENCE (6) makes the mark of every polynomially perturbed $Y(q,x')$ in the cell and bin the same, except on a set of cells of probability $O(\epsilon/\sqrt\kappa)+o(1)$ per bin. To recall the essential estimate, use the first grade in the bin and last possible clock in the cell to form an integer anchor as in INDEPENDENCE (8). The cell contributes $o(1)$ real variation there. All candidates lie in the family $2^e3^g z+c$ with $e,g=O(\epsilon\sqrt n+1)$ and $\log(2+|c|)=O(\epsilon\sqrt n+\log n)$. The anchor is dominated by a bounded number of uniform interval laws on lengths $2^{N-O(\epsilon\sqrt n+1)}$. The mixed-family joining estimate cited in INDEPENDENCE yields the stated probability. Digit conditioning preserves the bound by a fixed factor. Mean conditional convergence charges bad cells with their bin probabilities, so one may sum without a loss proportional to the number of bins.

Consequently replace the joint selected grades by the rounded model positions independent of x and read the two marks at $\lfloor Y(q,x)\rfloor$, first taking n large then removing bin width and range truncations as in COALESCENCE §4. A single cluster then uses the same mark exactly. After the last active interval the motions coalesce. The terminal law on each stratum of distinct surviving positions has a Lebesgue density in those positions. This follows by starting at the end of the last positive-duration active interval, which adds independent Gaussians, and using fresh independent motions until the next meeting. A one-point cluster is dominated by a one-arm marginal. The subprobabilities converge in total variation on the respective strata as $\kappa\downarrow0$, by truncating before the endpoint, dropping the small chance of a meeting in the remaining interval and then using Gaussian kernels, as in COALESCENCE §4. A first meeting has no atom at the endpoint.

Approximate each such density in $L^1$ by sums of indicators of bounded boxes. Within a box each distinct position gives a grade average of width comparable to $\sqrt n$. By [SPECTRUM (1)][A] as used in COALESCENCE §4, this average of the assigned mark on the circle tends in $L^2$ to its ordinary mean in the successive limits $n\to\infty,\ \kappa\downarrow0$. This also holds under the prescribed bits. On the full octave the logarithmic phase has bounded density in the continuous version and discrepancy $O(2^{-n})$ relative to that version for interval tests. The squared error has total variation $O(2^N)$, as in INDEPENDENCE §4. Then use bounded density for the digit event. Telescoping products gives independent marks of mean p at distinct terminal positions. This argument also treats a single cluster with one mark.

Rescaling time to $[0,1]$ and space by a common positive factor does not affect equality. The last probability of equality is therefore $C(E(z))$. The finite composition of independent and coalescing transitions is continuous in the separated endpoints away from coincident cut times, by Brownian continuity and the reflection principle. If desired one may discard tuples with $|i_a-\mu i_b|\le\alpha n$ for any two different bits at an additional cost $O_r(\alpha)$ before grouping. This avoids all coincidences of cut times in the argument. On passing to the limit this establishes (2) after sending $\alpha$ down to zero. There is no independence conclusion for maliciously selected single tuples, nor a convergence rate.

## 8. A shorter consequence for parity prediction

This part uses just the displacement argument in §§4–5 on a single Haar binary tape. It needs no ordinary density, angular mixing or extension beyond the tape. Let $k=n-\lfloor\sqrt n\rfloor$ and $x$ be uniform in the binary integers (equivalently uniform in any period of length $2^m$ with $m\ge k$). For one or two positions I let
$$
               D_k=Q_k(x^I)-Q_k(x).
$$
For every fixed $0<\eta<1/20$, take either $I=\{i\}$ with $.80n\le i\le .95n$, or $I=\{i,i+g\}$ with both in that interval and $g\ge\eta n$. Then for fixed $0<c<1$,
$$
    \boxed{\displaystyle
     \frac1n\sum_{i\text{ allowed}}\Pr(|D_k|\le c\sqrt n)
                 \ \ll_\eta c+o(1).}                             \tag{8}
$$
The two-bit estimate is uniform in g. Thus it also holds averaged over all such ordered pairs after renormalization, and allows the small-gap pairs to be discarded at a further cost $O(\eta)$ in a normalized sum over all pairs. Here $n\to\infty$ precedes $c\downarrow0$. Large-gap tails satisfy $\Pr(|D_k|\ge C\sqrt n)\ll 1/C^2$ uniformly by the two binomial marginals.

For the small-gap event it suffices to treat each additive translation $b=\pm2^i$ or $\pm2^i\pm2^{i+g}$ on an unrestricted Haar x and then sum bounds over the at most four sign choices. Stop both arms at $s=\lfloor .96n\rfloor$. On the prefix up to s the remaining states are affine functions with odd slopes of the fresh binary tape. On $s\le u\le k$ every bit of b is active, with margins at least $.009n$ for n large. A tie at date u, of common cumulative grade K, has integer state difference as in (7) with $a=i,\ p=u-i$ and $B_0=|b|/2^i$. The difference is determined by the prefix. Indeed this time both initial inputs are integers so the errors are just the usual affine intercepts. Except with vanishing probability they are at most $n^{10}$ throughout by the fair-tape square-root contraction. Both marginal grades have exactly the binomial law at u. In particular $K=u/2+O(n^{2/3})$ on the good prefixes.

Apply §5 directly to the ties in this final block of length $k-s\sim .04n$. The center sum over i uses the unconditional binomial $Q_u$ with the same spacing $1/2$ from p. The terminal expected absolute gap is $O(\sqrt n)$ by the binomial marginals. Thus the expected fraction of tied dates in this block vanishes averaged over locations. No subdivision or prospective grid is needed. For clarity, one may now condition on the s-bit prefix. For all but a vanishing fraction of (location, prefix) in the normalized sum, the conditional expected tie fraction tends to zero by Markov with a slowly shrinking threshold. The off-diagonal covariance estimate [RATES (1)][R] applies uniformly to the two affine arms, with effective initial grade gap at most n. It also applies to all initial portions of this block. Terminal centered increments divided by $\sqrt n$ therefore converge conditionally to independent normals of variance $.04/4$ along every retained sequence. This follows from the bounded-increment martingale limit as in BLOCK §5, since the omitted tied dates have vanishing scaled bracket in conditional probability. The difference of the increments has a limiting normal density bounded by an absolute constant. The conditional starting gap is just a translate, and convergence of distribution functions to this continuous law is uniform in the argument. This proves (8) by averaging, with no independence assumption about the gap at s and the fresh transitions.

[P]: https://github.com/GettysburgResearch/collatz/tree/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[J]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[I]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[B]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/BLOCK.md
[R]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md
[T2]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/flow/TRANSLATE.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md
