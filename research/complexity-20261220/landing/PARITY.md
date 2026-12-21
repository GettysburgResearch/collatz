# The entire input-degree distribution of parity at the bit horizon

**PROPOSED, source-qualified.** This combines the [terminal cancellation argument](../prediction/TERMINAL.md) and [active displacement estimates](FLIPS.md) with the Brownian zero calculation of [BINARY §2](BINARY.md). It uses the short common binary tape only. In particular §§2–4 below do **not** require the prospective-grid extension beyond the binary horizon, a density statement about Collatz components or an independence assertion about arbitrary terminal colors. The key written inputs needing review are [PR 232, TOWERS][T] with its dependencies and [PR 233, RATES][R] and [WIENER][W]. The arithmetic thresholds are ineffective.

Use $T(2v)=v,\ T(2v+1)=3v+2,\ \gamma=\log_2 3,\ \mu=1-\gamma/2$. On a uniform positive n-bit integer x study the **sign** $f_n(x)=(-1)^{T^n x}$. Equivalently fix the top two digits in the native period $0\le x<2^{n+1}$ to $0,1$ in descending order. Draw a subset B of the free bits with probability the squared probability-normalized Walsh coefficient of $f_n$ at B. This time include the empty set. Write $D=|B|$.

## 1. Limit and two thresholds

Let $Y$ be the Brownian variable from [BINARY](BINARY.md),
$$
   Y=\tfrac12|\{z\in(0,1): W\text{ has a zero in }(1-z,1-\mu z)\}|
$$
for standard Brownian motion W started at zero. Then
$$
 \boxed{\displaystyle \frac Dn\Longrightarrow Z
                  =\frac{1-\mu}{2}+\mu Y .}                       \tag{1}
$$
This also holds on the full period and on any fixed prescription of a bounded number of leading bits of that period. As consequences,
$$
   \operatorname{ess\,inf} Z=\frac{\log_2 3}{4}=0.3962406\ldots,
   \qquad \mathbb E Z=\frac{\sqrt{1-\mu}}2=0.4451070\ldots,
   \qquad \operatorname{ess\,sup} Z=\tfrac12 .
$$
The mean follows from BINARY (1) and the upper edge and absolute continuity from BINARY §4. The lower edge uses that W has positive probability of no zero after any fixed $\epsilon>0$, by conditioning on its position at $\epsilon$ and using reflection. Then the set in Y has length at most $\epsilon$.

The minimum mean-square error for polynomials in the **actual free input bits** of degrees $d/n\to\rho$ tends to $\Pr(Z>\rho)$ by orthogonal projection. Thus the centered and uncentered correlations of any unit-$L^2$ polynomial of degree at most $(\gamma/4+o(1))n$ tend to zero, whereas degree $\lfloor n/2\rfloor$ suffices for vanishing mean-square error. In particular the bias of the sign tends to zero. For unrestricted polynomial approximants this identifies the two sharp endpoints. Existence in mean square says nothing here about circuit size, uniformity or the range of the approximant.

By the [query polynomial argument](DEGREE.md), a **worst-case cap** on the number of bit probes giving fixed positive advantage requires liminf probes divided by n at least $\gamma/4$ classically and $\gamma/8$ quantumly. For **expected** probes at advantage at least $\epsilon>0$ over a fair coin the corresponding lower bounds are $\epsilon\gamma/2$ and $\epsilon\gamma/4$. Indeed truncate at the respective degree thresholds in probes and toss a fair coin on truncation. The loss in success probability is at most half the truncation probability. These bounds use only correlations. They do not claim a sequential time lower bound in a general arithmetic model.

## 2. A final pair comparison allowing fixed leading bits

We need a strengthened version of [TERMINAL §§1–3](../prediction/TERMINAL.md). Let
$$
    m=\lfloor n^{1/3}\rfloor,\qquad L=\lfloor(\log_2 n)/8\rfloor .
$$
Take a uniform source u modulo $2^{m+1}$ and two affine integer inputs $3^{a_i}u+b_i$ with nonnegative exponents, $2m<|a_1-a_2|\le Cn$ for fixed C, and arbitrary offsets. Conditioning on any fixed bounded number of leading digits of u, we claim
$$
         \left|\mathbb E\prod_{i=1}^2 f_m(3^{a_i}u+b_i)\right|
                                  \ll n^{-c_0}                    \tag{2}
$$
for some $c_0>0$. This conditioning is needed for the full distribution on the n-bit input rather than a one-sided projection bound.

**Two count probabilities.** At date $m-L$ the updated exponents are $A_i=a_i+Q_{m-L}(3^{a_i}u+b_i)$, where $Q_k$ counts odd departures in the first k steps. For every fixed $\tau>0$,
$$
           \max_{v,w}\Pr(A_1=v,A_2=w)\ll_\tau n^{-1/3+\tau}.       \tag{3}
$$
These counts use none of the conditioned bits. In TERMINAL §2 use a square in place of an interval. In detail, [RATES (3)][R] over h steps from any prefix with initial gap between h and $h^{C'}$ and **strictly** greater than h gives the following upper bound for a square of side r on the two final counts:
$$
                     O_{C'}(r^2/h+h^{-\xi})
$$
for some $\xi>0$. The coupling uses independent Gaussian increments up to a tie, impossible on that short block. Enlarge the square by the coupling errors and add the exceptional probability.

Use $r_0=m-L,\ r_{j+1}=\lfloor r_j/(\log n)^B\rfloor$ through the last $r_J\ge n^\beta$, with $\beta>0$ small and B large. To end at a given pair the two exponents at $r_0-r_j$ must be within $\sqrt{r_j}\log n$ of the target **minus $r_j/2$ in each coordinate**, except at total cost $O(J\exp(-c\log^2 n))$ by the two marginal fair tapes. Each test conditional on the preceding one costs
$O_\beta((\log n)^2r_j/r_{j-1})$ by the square estimate, since the full gap remains greater than m throughout and the tested block lengths exceed $n^\beta$. Thus the joint probability is at most
$n^{-1/3+\beta+2/B+o(1)}$ plus the negligible exceptions. This proves (3).

**Conditioning the suffix.** Put $P=2^{L+1}$ and $F(k)=\widehat f_L(k)$ on this period in the ordinary cyclic Fourier basis. Only odd k occur and
$\sum_k |F(k)|\ll\rho_0^L\sqrt P$ for some $\rho_0<1$ by [WIENER (1)][W]. Conditional on the prefix, the two inputs to the final L steps are $3^{A_i}v+c_i$ on one residual word v modulo P. The prescribed digits are a fixed leading pattern of v. Its probability-normalized mask has cyclic Fourier one-norm $O(L+1)$ by geometric summation over an interval, allowing a bounded union of such intervals. For each frequency b of this mask the absolute correlation against its character is bounded by
$$
           \sum_{k\ {\rm odd}}
               |F(k)|\ |F(-3^{A_2-A_1}k-b3^{-A_1})| .             \tag{4}
$$
This follows by Fourier expansion and is uniform in $c_i$. For fixed $A_1$ the average of (4) over a period of $A_2$ is $O(\rho_0^{2L})$. Indeed the odd k is a unit and $3$ generates a subgroup of index two in the units at these moduli, so each second frequency has probability at most $4/P$. This gives the bound even with the translated argument.

Both exponents lie within $\sqrt m\log n$ of their marginal centers except with negligible probability. Sum (4) over these ranges, using a period of length at most $P\ll n^{1/8}$, and then (3). The total is at most
$$
        O_\tau\left(n^{-1/3+\tau}
              (\sqrt m\log n+P)^2 (L+1)\rho_0^{2L}\right)
$$
plus negligible errors. Small enough $\tau$ proves (2).

## 3. The joint counts on a single tape

We prove (1) first on the native period with the allowed leading digits fixed. We also allow the sign $f_n(3^A x+b)$ with integer $0\le A=O(n)$, $A/n\to a\ge0$, and any integer b, since the proof costs little more. Negative inputs here use the same parity rule, equivalently evaluation modulo the native period. For a fixed number r of distinct toggles I at positions $i_l$ write $z_l=i_l/n$. Use the active intervals
$$
           E_a(z)=\bigcup_l\left(z_l,\frac{z_l+\gamma a}{\mu}\right)
                        \cap(0,1).
$$
Let $C(E)$ be the Brownian equality probability of [FLIPS §1](FLIPS.md), including zero if E contains a terminal interval. We claim
$$
   \mathbb E_x[f_n(3^A x+b)f_n(3^A x^I+b)]
                           = C(E_a(z))+o(1)                       \tag{5}
$$
in mean absolute error over all such sets at each n. One may fix the original bits being changed in taking this expectation. All positions are among the free bits.

Here is the count comparison behind (5). Use separation by $\alpha n$ from the endpoints and other digits as in FLIPS §2. Also exclude scaled endpoints of active intervals within $\alpha$ of 1 or each other, except for endpoints truncated to 1. More precisely impose the separation on all untruncated switching times within the observed range and from time 1 if within a small neighborhood on either side. These exclusions cost $O_{a,r}(\alpha)$ in normalized counts, since all switching times are affine functions with fixed nonzero slopes and the two endpoints belonging to a given positive digit are separated by a positive multiple of its location. As there, group by the offsets $i_l-i_1$ and pass to subsequences with fixed limiting scaled positions. Work up to $k=n-m$, before the reserved high bits.

At a given date use the previous toggles only. Future toggles do not affect departures up to that date. Outside the finitely many prescribed bits the current pair consists of odd-slope affine functions of the same unread source with slopes $3^{A+Q_t}$ and $3^{A+Q'_t}$ for the respective departure counts. On the fixed bits the centered martingale increment may fail to have mean zero. Their entire contribution is $O_r(1)$, negligible at scale $\sqrt n$. One can equivalently split the observation at every prescribed bit. Before imposing bit conditions the one-arm parity tapes are fair, also under every fixed additive shift, and prescribing the bits costs only a bounded density factor in the probability of exceptional events.

Consider an interval strictly inside one segment cut out by all switching times. On a positive-length **active** segment the total expected fraction of ties of the two counts tends to zero, in the same spatial averaging as FLIPS §5. For detail, drop the digit constraints for this upper bound and work with any fixed signs on the toggles. At a tie at date t of common count K, the difference of the two states from the already switched digits, after changing its sign if necessary, has the form
$$
             3^{K+A}B_0\,2^{-(t-i_*)}+O(n^{10}),                 \tag{6}
$$
where $i_*$ is the lowest currently active position and $B_0>0$ is the signed sum of the active powers of two after factoring $2^{i_*}$. Terms from positions switched on but already past their upper endpoint have exponentially small scaled magnitude on the usual event $|K-t/2|\le n^{2/3}$. The intercepts are polynomial with high probability from the fair-tape half-moment estimate of FLIPS §5. Because future toggles were omitted, the difference in (6) is an integer determined by the prefix. The main term is exponentially large.

Apply the board estimate of FLIPS §5 with row $K+A$, bit $p=t-i_*$ and $d=\lfloor\log_2 B_0\rfloor$. As in [TERMINAL §6](../prediction/TERMINAL.md), increase the row bound to $100(C+1)n$ if $A\le Cn$. Both $p-d$ and $\gamma(K+A)-p+d$ exceed positive multiples of n in the interior of the active segment. The rounded Subspace Theorem test has the same separated two-orders, since adding A to the row introduces no factor of two. For fixed offsets the band centers $K+A-(p-d)/2$ are translates with the same half-integer spacing in $i_1$ as in FLIPS, and the unconditional marginal $Q_t$ is binomial. Thus the discarded-band cost, the fresh-shift lower bound on retained ties and the sum of drifts in FLIPS §5 hold on the interior interval, using the unrestricted tape with the same fixed list of past toggles. In particular the sum of drift increments is bounded by its terminal expected absolute gap $O(\sqrt n)$ times the overlap factor. The exceptional locations are discarded by the same diagonal argument over rational interiors and margins as in FLIPS §6. Reimposing the originally fixed bits transfers the negligible tie fraction.

On each such interior interval the centered counts scaled by $\sqrt n$ consequently evolve by independent Brownian increments of variance rate $1/4$. For example at its left endpoint apply [RATES (1)][R] on the fresh bit tape. The off-tie bracket is negligible uniformly in the two affine offsets and the initial count gap of size at most n. Tied dates contribute a vanishing fraction. The bounded martingale increments now give that transition. This holds jointly with any convergent incoming grades. Indeed for typical prefixes the conditional probability of a nonnegligible tie fraction vanishes by Markov, and RATES is uniform on all prefixes.

On an **inactive** segment every already switched summand has exponentially small real contribution from the start of a strict interior interval. At the first equality of counts there, the integer displacement is polynomially bounded on the same good events by the intercept estimates. Up to that first equality the centered counts evolve independently in the limit by [RATES (3)][R], applied conditionally on the prefix. At a tie the counted merger tail used in [RATES §3][R] makes the states exactly equal at equal counts within $o(n)$ further steps with high probability. This use is on the *observed* bounded displacement, with the fresh tape. Explicitly, on a tie with displacement at most $O(n^{10})$ and at least $\lceil\sqrt n\rceil$ steps left in the interval, its failure probability at that delay is $O(\sqrt{\log n}/n^{1/4})$ by the same scalar estimate. A tie closer to the right end has negligible remaining scaled variation by the fair marginal tapes. Thus the limiting transition is independent until meeting and coalescing afterwards. The first-tie comparison follows from the uniform coupling and the fact that an integer gap with jumps of at most one cannot change sign without hitting zero. Brownian minima on a positive time interval have continuous distributions, including when the scaled starting gap tends to zero. The post-merger common increments use the fresh tape at a stopping time.

These statements on strict interiors give the claimed pair of count paths by composing finitely many transitions. To detail the boundary passage, delete fixed-width strips in scaled time at the switches and at 0 and 1. The two rescaled paths are marginally tight on $[0,1]$ by the fair tape comparison at bounded density. Hence deleting a strip changes their two positions by $o_{\Pr}(1)$ as its width decreases after n increases. Each limiting transition depends continuously on incoming positions and positive duration. For the inactive transition this follows by coupling the two independent paths up to meeting and using Brownian crossing immediately after a hit. Positions from the starts of the next retained intervals may depend on the intervening strips, but conditional convergence on typical prefixes identifies each retained transition. Taking subsequential joint limits, then letting the strip width decrease, gives the successive independent and coalescing transitions starting at zero. This also applies at the terminal date $k/n\to1$.

## 4. Exact ties at the end and the Walsh law

For a terminal active segment the limiting difference at 1 has a density and the equality probability is zero. For a terminal inactive segment the probability of an **actual** counted merger before k tends to the model equality probability. Indeed start at a fixed small scaled distance after the beginning of that segment, past all toggles and with the linear displacement exponentially small at a tie. From this date the first equality and subsequent merger comparison above applies through k, without the leading-bit restriction affecting any tape read by k. Its crossing probability converges to the probability of meeting in the remaining interval, averaged over the two incoming positions. Sending the initial distance to zero gives $C(E_a(z))$ by continuity. Conversely any counted merger by k forces scaled gap zero there, so weak convergence supplies the same upper bound. Here a merger means equality of both state and count at k. Earlier mergers before a later prescribed toggle would not suffice.

On a counted merger at k the final signs agree. This event is measurable on the prefix, since the affine slopes there agree. Apart from these mergers, the probability of absolute count gap at most $2m$ tends to zero: use weak convergence at the terminal time and subtract the matched atom just established. Conditional on any other prefix, (2) bounds the sign correlation on the remaining tape, with all leading bits respected. This proves (5) by the same averaging and subsequent $\alpha\downarrow0$ as in FLIPS. No assumption that terminal parities are random at an exact equality has been used.

Apply [BINARY §§2–3](BINARY.md) to (5), using all Walsh coefficients including the constant and normalizing by the squared sign norm one. The zero-set event for $C$ extends to a terminal active segment because its reverse contains an initial interval and W has zeros arbitrarily near zero. We obtain the full affine law
$$
 \frac{D}{n}\Longrightarrow \frac12\left|\left\{z\in(0,1):
      W\text{ has a zero in }
       \big(\max(0,1-(z+\gamma a)/\mu),1-z\big)\right\}\right| .     \tag{7}
$$
Indeed the moments of $1-2D/n$ are the averaged flip correlations, up to $o(1)$ from repeats and the bounded number of fixed digits. The same weighted calculation as in BINARY gives convergence of the spectral measures over digit locations. For $a=0$, every $z>\mu$ occurs almost surely. Substitution $z=\mu u$ on the remainder gives (1). For $a\ge\mu/\gamma$ the limiting degree fraction is the constant $1/2$.

The local and global conclusions are compatible. On any fixed subinterval above $\mu$ half the bits belong to a typical Walsh term up to a sublinear error. The remaining fraction below $\mu$ has a nontrivial random contribution. Concentration on the entire range at the value $1/2$ would give an incorrect prediction for unscaled inputs.

## 5. Small exact checks

[check_native.py](check_native.py) uses integer Walsh transforms to test the flip identity, projection mass and degree mean on the full period, the ordinary slice and one family of affine inputs. The default goes through n equal to 13 with every one- and two-bit flip checked through 11. The following values use `python3 -B check_native.py --depth 16`.

| n | Full-period mean $D/n$ | Ordinary slice mean $D/n$ | Ordinary slice mass $D\le n/3$ |
|---|---:|---:|---:|
| 12 | 0.545492 | 0.415853 | 0.39979 |
| 14 | 0.534249 | 0.426095 | 0.21298 |
| 16 | 0.525562 | 0.432770 | 0.23112 |

The two means differ substantially at these sizes. The exact tests do not verify the limiting distribution or any speed of convergence.

[T]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[R]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATES.md
[W]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/WIENER.md

## 6. Full degree law past the input length

This extension **additionally** uses the proposed [HORIZON §§1–2,7](../prediction/HORIZON.md) final-record comparison and the full prospective grid construction of [FLIPS §§2–6](FLIPS.md). Let x be an ordinary uniform n-bit integer and $N\ge n$ with $N/n\to\tau<1/\mu$. Draw B from the squared Walsh spectrum of $(-1)^{T^N x}$ on the free digits, including the constant. Then
$$
             \boxed{\displaystyle
             \frac{|B|}n\Longrightarrow
                         \frac{1-\mu\tau}{2}+\mu\tau Y .}           \tag{8}
$$
In particular the lower support edge decreases linearly to zero as the horizon fraction approaches $1/\mu$ from below. The proof requires a fixed positive margin from this endpoint. It gives no law there or beyond. At $N=n$ the shorter proof of §§2–4 avoids the extra inputs.

To see this take a fixed number of toggles, excluding the negligible boundary neighborhoods as in §3, also separating their changing times from the observation time $\tau$. For limiting scaled locations $z_l$ put
$$
             E=\bigcup_l (z_l,z_l/\mu)\cap(0,\tau).
$$
By FLIPS §§2–6 the two centered count paths on the $\sqrt n$ scale converge to the motions independent on E and coalescing off E, with variance rate $1/4$ in time units of n. Here and below convergence of comparisons with the locations is in averaged absolute error in the sense of FLIPS (2). Indeed the cell length exponent is 1 on the ordinary n-bit slice and $\mu\tau<1$. One may work up to a slightly larger precritical horizon. The finite fixed bit prescriptions are those of FLIPS §3.

Use a short final interval of length $H=\lfloor\lambda n\rfloor$, starting at $u=N-H$, with $\lambda$ small enough that the interval is after all toggled positions by a positive linear margin and strictly in the final active or inactive segment. Apply [HORIZON (7)](../prediction/HORIZON.md) to the pair of translates given the original toggle digits. Its independence argument applies with the finitely many bit coordinates, cutting the earlier intervals at every prescribed bit as in HORIZON §7. The required positive grid slack follows from $1-\mu\tau>0$ and $1-\max z_l>0$. In particular one can make $\lambda$ smaller than the small-total-duration budget. There is no need for the active-band condition (13) of HORIZON in §§1–2 there. That condition enters its particular application to separating the grades. Here their entire incoming law is supplied by FLIPS.

Use common bins and common representatives for the two grades at u. Their limiting bin probabilities are those of the two motions at $\tau-\lambda$. If the time segment is inactive, at equal representative grades the two linearized launches in HORIZON (5) differ before flooring by $3^g 2^{-u}\Delta=o(1)$ exponentially, uniformly for $g=u/2+O(\sqrt n)$, where $\Delta$ is the signed sum of the toggled powers. Their ideal floors therefore agree except with exponentially small probability by the uniform fractional phase in that formula. Thus the ideal product at coincident grades has expectation tending to one. In an active terminal segment the model at $\tau-\lambda$ has no diagonal mass.

For representatives whose gap is at least $c\sqrt n/2$, the last-tape argument of HORIZON §7 bounds the absolute ideal correlation by $O(\exp(-c'c^2/\lambda))+o(1)$ with absolute $c'>0$. Indeed conditional on the phase the common tape has odd slopes and the effective grade gap is a martingale with steps bounded by one. Apply Azuma up to $H-\lfloor H^{1/3}\rfloor$, then [TERMINAL (3)](../prediction/TERMINAL.md) on the fresh suffix except where the gap fell below twice the suffix length. The effective gap remains at most $2H$ for large n on bounded representative ranges. All these estimates allow arbitrary floor offsets.

Now take n large, then remove the grade-bin width and the truncation error at fixed $c,\lambda$ as in HORIZON (7). The remaining error in comparison to the model equality probability at $\tau-\lambda$ is bounded by that exponential term and the probability of a model gap strictly between zero and c in absolute value. As $\lambda\downarrow0$, the laws on the coincident and distinct strata converge in total variation separately. This follows on a final active segment by independent Gaussian convolution, on a final inactive segment by the meeting comparison of FLIPS §7. Send c to zero. We have proved the terminal sign correlation equals the model equality probability at $\tau$ up to the stated averaged error. Parameters can be taken along countable sequences on each retained subsequence of FLIPS §6.

Rescale time by $\tau$ in the Brownian zero formula of BINARY §2. The corresponding intervals for W are
$$
                  (\max(0,1-z/(\mu\tau)),1-z/\tau).
$$
Every $z>\mu\tau$ enters the zero-set union almost surely. For $z<\mu\tau$ set $z=\mu\tau v$ to get the defining interval for Y. The Walsh moment argument of §4 proves (8), including convergence of the corresponding measures over bit locations.
