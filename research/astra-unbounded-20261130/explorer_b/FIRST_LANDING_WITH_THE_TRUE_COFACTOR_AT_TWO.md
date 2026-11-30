# A genuine first product landing with the cofactor exactly at two

Let $T$ be the positive shortcut map, $J_i(x)$ its number of odd departures before raw date $i$, $m(x)$ its global minimum and $t(x)$ the first date attaining it. Write
$$
  C_i(x)=\sum_{j<i,\ T^j x\ {\rm odd}}\ln(1+1/(3T^jx)),\qquad
  \nu=\ln2-\tfrac12\ln3.
$$
An integer allocation of powers of two adjusts a split raw date. Allocating powers of three as well selects the exact odd grade of a strict physical record. This produces equality of both ordinary grades at an actual first landing with cofactor state two. The product state is just below twice its unrounded factor.

**Source-qualified written theorem.** Fix $0<\theta_1<\theta_2<1/2$, a positive-mass factor minimum label $a$, and any $\epsilon,\delta>0$. Use the ordinary anchored incidences $X<N\le2X$, $u\mid N$ prime in $(X^{\theta_1},X^{\theta_2}]$, with $L=\ln X$. There are deterministic $K=\lfloor L^{1/4}\rfloor$, $R=\lceil C\sqrt L\rceil$ for a sufficiently large fixed $C$, and a single padded product
$$
                         N'=2^R3^K N .
$$
For all sufficiently large scales, outside an incidence proportion at most $\delta+o(1)$, there are $\gg_{\epsilon,\delta} \sqrt{\ln L}\,\#\mathcal D(M(N))$ distinct ordered factorizations $N'=p'q'$, with the divisor notation in [the smooth factor theorem](MANY_SMOOTH_DIVISOR_SWITCHES.md). Each has $m(p')=a$, $m(q')=1$. At the **first** raw date $w$ with $T^wN'<2p'$ one has
$$
    T^w q'=2,\qquad J_w(N')=J_w(q'),\qquad
                    (2-\epsilon)p'<T^wN'<2p'.                         \tag{1}
$$
The statement includes the genuine window $p'\le T^wN'<2p'$ for any tolerance. Moreover at the next date $q'$ hits its minimum one for the first time. The product at that next date depends on its own parity. Except on a vanishing incidence fraction $m(N')=m(N)$. Consequently these matched first landings occur within every positive-density ordinary product component having positive anchor incidence, even when that component differs from the factor's. One may choose the incidence error smaller than its mass. The construction uses no RH. Its padded products form thin families; they are not asserted to exhaust an ordinary octave. The powers of two and three used in the allocations are part of the exact factors $p',q'$.

## A fixed cofactor terminal cone and an early gain surplus

Given a small $\eta<\min(\nu/8,\ln2)$, take one of the fixed nonperiodic odd units $c=(4^e-1)/3$, $e\ge2$, whose full predecessor cone misses $[1,M_0]$, with $M_0$ chosen sufficiently large. Such units exist by deleting the finitely many direct last odd states visited by starts up to $M_0$. On every precursor $q$ of $c$ the first minimum is one and
$$
       0<c_0=\ln(1+1/(3c))\le C_{t(q)}(q)<\eta .                      \tag{2}
$$
Indeed the odd path before first visiting $c$ is simple, and its reciprocal sum is uniformly $O(M_0^{-\gamma})$ for an absolute $\gamma>0$ by the cited simple-orbit interval bound. After $c$ the sole odd departure on the way to one is at $c$, and $c$ itself is arbitrarily large. The precursor cone has positive density. The constants $c,c_0$ are held fixed while $X\to\infty$; the lower bound in (2) is needed for the strict upper endpoint in (1). [Frozen high-floor cone construction and references](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/TARGETED_LEAST_ANCESTOR_ARMS.md)

The smooth divisor and path law admits the extra requirement $q\to c$. In the [dated signed-trit proof](TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md) replace the first-minimum indicator on this arm by $1_{q\to c}$. The exact dated edge holds above the fixed cutoff $c$, the minimum on the cone is one, and at the lower renewal boundary its mean tends to the fixed positive predecessor density. All prefix failures, modulus estimates, characteristic and tightness arguments there apply with the enlarged fixed cutoff. The factor terminal clocks on this cone are consequently available with the same independent Wiener path limit. Precursors of $c$ without any upper cut still have the ordinary one-source clock bound by domination. No assertion uniform in the growing cutoff $M_0$ is needed.

Use the orientation flexibility of the conditional target mesh in the [physical split proof](WHOLE_PRODUCT_GRADE_PATHS_ON_ONE_INTEGER.md) to choose many original rows $p=u d s$, $q=N/p$ satisfying $m(p)=a$, $q\to c$, and
$$
          c_1\sqrt L\le s_p-t(q)\le c_2\sqrt L                       \tag{3}
$$
for fixed $0<c_1<c_2<\infty$ depending only on the compact bounds and the selected fixed open path cells. To see the interval, shift the first segment's endpoint target by a small negative constant and use a strictly smaller uniform error. The scale $\sqrt{\ln q}$ is bounded above and below by fixed multiples of $\sqrt L$. The same finite mesh supplies a positive lower proportion of the full divisor list, outside any requested small exceptional incidence mass. All original $p=u d s$ are odd. One may carry fixed compatible open path tolerances as in that proof.

Set $t=t(q)$ and $D_0=J_t(N)-k(q)$, $k(q)=J_t(q)$. Then uniformly on these rows
$$
         D_0=(\nu/\ln3)(s_p-t)+o_{\Pr}(\sqrt L).                       \tag{4}
$$
In fact every raw subwindow of length $O(\sqrt L)$ in the balanced-height zone has centered count $o_{\Pr}(\sqrt L)$ by the ordinary stopped-window estimate below or by the local form of the balanced-cut theorem. The log-height change from $t$ to $s_p$ is $-\nu(s_p-t)+o_{\Pr}(\sqrt L)$ and $T^{s_p}N/p\in[1,2)$. Compare the exact gains of $T^tN$ and $T^tq=1$ to get (4). The physical correction on the $N$ prefix is $O(L/p)$, since no such state before $s_p$ is below $2p$. Thus (3) gives $D_0\asymp\sqrt L$ on the retained rows.

## A strict new record in every relevant grade band

Here are details of the ordinary estimate used to select the first crossing, since an arbitrary equal-grade date need not be one. Enlarge the log-height zone of the balanced cuts at both ends by a fixed positive fraction of $L$, staying above a positive power of $X$ and below $X^{1-o(1)}$. With probability tending to one it contains the first raw dates with grades $k(q)$ from (4), together with the next $K$ ticks and all dates in (3). To verify this, $t=s_p-O(\sqrt L)$ and the global preminimum chord traps the balanced dates strictly inside such a fixed raw-time zone. By the local subwindow estimate on all intervals $O(\sqrt L)$, the first date $r_0$ with $J_{r_0}N=k(q)$ lies $2D_0+o_{\Pr}(\sqrt L)$ ticks before $t$: one can bracket it first between $t-C_3\sqrt L$ and $t-c_3\sqrt L$ using (4), then apply the local estimate across the actual interval. All constants are uniform over the original retained rows. In particular $t-r_0$ dominates $K$.

The log of the current ordinary height exceeds the log of its entire prior running minimum by at most $O(\ln L)$ throughout that inner zone, with probability tending to one. Also every full length-$K$ window there drops in log height by at least $(\nu/2)K$. For a detailed proof cover the slightly larger zone by the fixed number of first odd cuts on the $1.001$ geometric log-height grid from the [balanced local estimate](BALANCED_FACTORS_AT_THE_TRUE_PRODUCT_CUT.md). At each cut the actual subsequent $0.02\ln B$ raw dates are covered by a moderate-source binary tape of length $0.23\ln B$ via Wren's bounded-test stopped passage; the first landing on that source lies before $0.20\ln B$ except on $o(1)$. For any fixed $\zeta>0$ and sufficiently large fixed $A$, Hoeffding and a union over all $O(L^2)$ tape windows show that every length $v\ge A\ln L$ on the tape has centered count at most $\zeta v$ in absolute value, outside probability $o(1)$. Shorter windows have deterministically $O(\ln L)$ discrepancy. Likewise all tape windows of length $O(\sqrt L)$ have discrepancy $O(L^{1/4}\sqrt{\ln L})$. These single full-tape tests transfer without conditioning on a selected grade. True grid dates in the fixed expanded zone are separated by $\gg L$ in probability, using the global chord with fixed margins. Splitting at the fixed boundaries gives for every inner-zone interval
$$
     |J_b(N)-J_a(N)-(b-a)/2|\le\zeta(b-a)+O(\ln L).
$$
The high physical states make the log toll along any such interval $o(1)$. Take $\zeta$ sufficiently small compared with $\nu/\ln3$. All preceding states outside the expanded zone and before an inner-zone date are higher by an exponential-in-$L$ factor, by the uniform ordinary preminimum chord with those fixed margins. The two record estimates follow. For the small-window bound an interval of length $O(\sqrt L)$ meets at most one boundary on the good grid event. The same argument applies on anchored incidences by bounded marginal domination. [Wren, stopped passage, Proposition 6](https://rstation.ai/problems/collatz/papers/7/v3)

Write $H_i=\min_{0\le j\le i}T^jN$. At $r_0$ the bound just proved gives $\ln H_{r_0}\ge\ln T^{r_0}N-O(\ln L)$. At $r_0+K$, one has $\ln H_{r_0+K}\le\ln T^{r_0}N-\nu K/2$. Summing the $K$ single running-minimum decrements proves that some $r\in(r_0,r_0+K]$ satisfies
$$
   T^rN=H_r,\qquad \ln H_{r-1}-\ln H_r\ge\nu/4,\qquad
     k(q)\le J_r(N)\le k(q)+K .                                        \tag{5}
$$
This argument works simultaneously for all retained original factorizations. It uses a true global running minimum of the ordinary numerator, including its earlier raw dates.

## Redistributing two and three without moving the late numerator orbit

Fix a small $\kappa>0$ depending on $\theta_1,\theta_2$, and let $n_0=\lfloor\kappa L\rfloor$. For a binary Haar source $x$ the whole family $3^i x$, $0\le i\le K$, with initial effective grades $i$, has common state and common effective grade by $n_0$ outside probability $O((1+K)/\sqrt{n_0})=o(1)$. Apply [PR222, mixed affine families, equation (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) with zero offsets and center zero. The event is a union of complete binary classes of the source modulo $2^{n_0}$. Thus it applies to the ordinary $N$ by period counting, and to all but a vanishing *proportion of the row list* for both $p,q$. Here is the latter normalization. Conditional on the typical $M$ and any $d$ in the smooth divisor proof, the first incidence moment is $N=Murs$, with long sifted $r$ and long prime $u$. For fixed other variables and on the independent cells, $q=(M/d)r$ has an odd coefficient in the sifted variable and $p=dsu$ has an odd coefficient in the long prime. The fundamental lemma on each binary class of $r$, and Brun–Titchmarsh on each possible unit class of $u$, give bounded domination of binary Haar bad fractions. Choose $\kappa$ small enough that $2^{n_0}$ is below a small fixed power of each long scale. The conditional normalization and averaging over $d$ in the smooth divisor proof therefore pay $o(1)$ per arm in mean, then in probability for the row fraction. Remove these bad rows after the fixed positive-mass path cells were chosen. Restrict also to $3\nmid d$, retaining at least half of all candidate $d$; their passing fraction still tends to one since the divisor proof worked uniformly per $d$. This makes the original $p$ coprime to six and prevents output coincidences under reallocation.

The first $n_0$ dates of all these unpadded arms exceed a growing power of $X$, by their initial sizes and the elementary lower bound $T^i z\ge z/2^i$. Reduce $\kappa$ so the initial numerator states all exceed $X^{\theta_2+o(1)}$ by a power margin. Truncate the proper product minimum law on a fixed finite set. Then the first minimum of each arm occurs after fusion, and $t(3^i z)=t(z)$, $k(3^i z)=k(z)-i$ on the required family for $z=p,q,N$. All later states of the $3^i z$ arms equal their base states on the same raw clock.

At the actual record $r$ of (5) set
$$
       h=K-(J_r(N)-k(q)),\qquad j=t-1-r .
$$
These satisfy $0\le h\le K$ and $0<j<R$ simultaneously on the retained rows by the preceding $r_0$ estimate and one sufficiently large fixed $C$. Set
$$
    p'=2^j3^{K-h}p,\qquad q'=2^{R-j}3^h q,\qquad
    w=R+r=R-j+t-1 .
$$
The product is exactly $N'$. At date $w$ its physical state equals $y=T^rN$, and the complementary factor has state $T^{t-1}q=2$. Its first one is at $w+1$. Since the last step $2\mapsto1$ is even, the odds up to $w$ agree, both being $k(q)-h=J_r(N)-K$. Also $m(p')=m(p)$. Distinct $p$ coprime to six cannot produce the same $p'$, by taking the part of $p'$ coprime to six.

Compare $T^rN$ to $T^tq=1$ in the exact gain identity. The equality $J_r(N)-k(q)=K-h$ and $t-r=j+1$ give
$$
           y=2p'\exp\{C_r(N)-C_t(q)\}.                                 \tag{6}
$$
We have $0\le C_r(N)\le O(L/p)<c_0$ since $r<t<s_p$. By (2), $2e^{-\eta}p'<y<2p'$, with $2e^{-\eta}>1$. Choose $\eta$ sufficiently small to obtain the tolerance in (1). Before $R+n_0$ the numerator $N'$ exceeds $2p'$ by the elementary halving margin and $\ln p'\le(\theta_2+o(1))L$. From $R+n_0$ to $w-1$ it traces the actual earlier $N$ states. Each of those is at least $\exp(\nu/4)y>2p'$ by (2), (5) and (6). This proves the strict first-landing assertion, including both inequalities at the boundary. The possible odd/even parity of $y$ at $w$ has never been prescribed.

The [pointwise donor equivalence](PRIME_DONORS_AT_THE_TERMINAL_LANDING.md) permits any positive multiplier for its grade-matched landing condition. It certifies boundedness of this cofactor; here the cofactor is actually one step from one. The product $N'$ can still belong to any of the indicated product components. A new comparison from its unrounded state $y$ to the orbit of $p'$ would be required to transfer the factor's fate to the product.

## The terminal absolute size on the calibrated rows

On a fixed compact path truncation, all the selected original $q$ satisfy
$$
           \max_{0\le i\le t(q)} |J_i(q)-i/2|\le A\sqrt L
$$
for a fixed $A$. The endpoint comparison uses a fixed compact cover of the conditional target curves, so one may retain this truncation in constructing the positive list. A run of $v$ consecutive even bits changes the centered count by $-v/2$ and consequently $v\le4A\sqrt L$. The growing balanced $q$ cannot be a pure power of two under this bound, since that would give $v=\log_2q\gg L$. Its last odd departure $c_*(q)$ before first hitting one leads to $2^v$ for some final even-run length $v$, and $3c_*(q)+1=2^{v+1}$. Therefore
$$
         C_t(q)\ge\ln(1+1/(3c_*(q)))\ge\exp(-O_A(\sqrt L)).
$$
This deterministic bound applies even in a deliberately thin prescribed smooth stratum whenever the full path truncation is retained. For balanced $p$, $C_r(N)=O(L/p)$ is negligible relative to that lower bound. From (6) and the fixed upper bound (2) it follows that
$$
       2p'-y\ge p'\exp(-O_A(\sqrt L)).
$$
In particular its logarithm is $(1-o(1))\ln p'$ on that truncation. The very small relative error in (1) and the global first crossing do not yield a subpower absolute displacement. A cofactor selected for a final evens-only stretch of macroscopic length would require different path targets.

There is also a sieve-free bound for the *entire ordinary divisor family*, even without full-path selection. Fix $0<\gamma<\theta_1/2$, and consider $N\in(X,2X]$ and factors $N=pq$ with both $p,q\ge X^{\theta_1}$. With $B=X^\gamma$, the ordinary proportion of $N$ possessing any such $q$ with $m(q)=1$ and $C_{t(q)}(q)\le1/(8B)$ is $O_A(L^{-A})$ for each fixed $A$. Indeed an odd $v\le B$ strictly before the first one would contribute $\ln(1+1/(3v))\ge1/(3B+1)>1/(8B)$. Thus, after deleting initial powers of two, the first odd passage to $[1,B]$ from $q$ must be exactly one. When the initial odd state is already at most $B$ the same implication holds.

For the ordinary $q$ octave of size $Q=X/p$, use the first-odd-landing telescope to compare this event with a smooth moderate odd source at $B^{1.01}$. The difference is $O_A((\ln B)^{-A})$ uniformly for initial smooth odd scales above $B^{1.01}$, taking a fixed smooth octave majorant and bounded scale adjustments. On the moderate source the first odd crossing occurs before $.20\ln B$ outside probability $O(B^{-c})$ by the initial fair-tape Chernoff estimate. Every earlier actual height is at least a constant times $B^{1.01-.20\ln2}$ by the halving floor, so none can be one. To handle even starts first truncate their initial halving depth at $(\theta_1/4)\log_2 X$, whose exceptional relative mass is $O(X^{-\theta_1/4})$ uniformly in the relevant octaves; integral octave endpoints cost $O(L/Q)$. Every retained odd source remains above the moderate scale by a power margin, since $\gamma<\theta_1/2$ and the smallest relevant $Q$ is at least a fixed multiple of $X^{\theta_1}$. Hence the number of rare $q$ for each $p$ is $O_A((X/p)L^{-A-2})$, with a constant uniform in those $p$. Summing over all integers $p$ using $\sum_{p\le2X}1/p=O(L)$ proves the claim, with room to spare. This last argument concerns ordinary $N$, whereas the preceding deterministic even-run barrier also applies to the path-truncated factorizations on prescribed thin strata. [Source-qualified stopped telescope and direct moderate-source passage error](../explorer_a/REPEATED_PERTURBATIONS_AT_TRUE_FIRST_LANDINGS.md)

The same estimate rules out asymmetric growing donors without a balance condition. Uniformly for real $B\ge 3$ and ordinary octaves $Q<q\le 2Q$, the number of $q$ which are not powers of two, first reach one, and have $C_{t(q)}(q)\le 1/(8B)$ is
$$
                         O_A\bigl(Q(\ln B)^{-A}\bigr).                 \tag{7}
$$
If the count is positive its first odd part exceeds $B$, because an odd start $3\le v\le B$ pays more than the allowed correction before reaching one. Separate $q=2^jv$ with $v$ odd. The relevant octaves $V<v\le 2V$, $V=Q/2^j$, all have $V>B/2$. On each of them it suffices to bound the count of odd $v>B$ whose first odd passage through $B$ is one. For $V\ge B^{1.01}$ the same fixed smooth octave majorant, uniform telescope and moderate-source estimate above give $O_A(V(\ln B)^{-A})$. For $B/2<V<B^{1.01}$ majorize by the full odd octave and expose the first $.20\ln B+O(1)$ raw bits. Their total-variation discrepancy from the odd Haar tape is $O(2^{.20\ln B+O(1)}/V)$. At every date in $[.15\ln B,.20\ln B]$ the count of odds is at most $(.5+.02)i$ outside $O(B^{-c})$ by a union of Chernoff bounds, and some date in this range is odd outside the same error. Until the first crossing of the odd cutoff all odd states exceed $B$, so their accumulated physical correction at these dates is $O((\ln B)/B)$. The log gain at the chosen odd date would then put the state below $B$, since $v\le 2B^{1.01}$ and $\ln2-.52\ln3>.12$. Hence the odd crossing has already occurred by this date. Every state through this date exceeds $(B/2)2^{-.20\ln B-O(1)}>1$, by the deterministic halving bound. The indicated rare first landing at one thus costs $O(B^{-c})$ throughout this scale range. Summing the octave counts over $j$ costs at most $2Q$ in place of $V$. This proves (7), including octaves that meet either side of the moderate scale. Pure powers of two have zero correction and are genuinely excluded.

For any $P=P(X)\to\infty$, the ordinary proportion of $N\in(X,2X]$ admitting **any** factorization $N=pq$ with $p\ge P$, $q$ not a power of two, $m(q)=1$, $C_{t(q)}(q)\le1/(8p)$ is $O_A((\ln P)^{1-A})$ for $A>1$. Such a $q$ exceeds $p$, and hence $p\le\sqrt{2X}$. Apply (7) with $Q=X/p$ and $B=p$ and sum $1/(p(\ln p)^A)$ over all integer donors $p\ge P$. This estimate concerns small cofactor correction itself. A separately substantial numerator correction can still cancel it in a comparison of two trajectories.

The [local arithmetic replay](../../../reports/astra-unbounded-20261130/explorer_b/PADDED_LANDING_REPLAY.md) distinguishes the finite padding and first-crossing checks from the analytic estimates above.
