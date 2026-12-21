# Allowing the toggled bit to grow

**PROPOSED, source-qualified.** A second route to the [fixed-bit polynomial test](README.md) lets the bit move with the octave. It avoids a uniformity assumption about the fixed-chart limits in [PR 250, Octaves][oct]. We first condition on surviving a small fixed fraction of the steps. The prefix can then be prescribed **exactly**, since each remaining problem is a smooth progression to which the path comparison of [PR 230][co] can be adapted. The [row estimate](ROWS.md) controls all fixed moments even on these prescribed prefixes.

## 1. Result and scope

Use [Kernel](KERNEL.md) throughout for the positive shortcut, the octave of length $2^n$, $Q_t$ the odd count, $\gamma=\log_2 3,\ \mu=1-\gamma/2,\ k=\lfloor n/\mu\rfloor,\ j=k-\lfloor n^{2/3}\rfloor$. Use $\sigma$ for the first equality of state and count at the same date for $X,X'$ differing at bit a. Write $A_a$ for the limiting expected absolute count gap on a fair binary tape with that toggle.

**Every sequence $a=a(n)=o(n/\log n)$ is allowed**, including bounded sequences. More generally assume
$$
       a=o(n),\qquad
       (a+1)\log(2+\sqrt n/A_a)=o(n).                            \tag{1}
$$
Then
$$
  \Pr(\sigma>j)\ \sim\ \Pr(\sigma=\infty)\
                    \sim 2\sqrt{\mu/\pi}\,A_a/\sqrt n .           \tag{2}
$$
The two U positions and negative parts Y of Kernel (2)–(3), conditional on either event, have the same limiting law there with convergence of all fixed polynomial moments. So all the rational polynomial tests (1)–(4) of [the main note](README.md) keep their limits, **irrespective of the choice of bit in this range**. The sensitivity formulas in §5 there hold with $\sqrt n$ replaced by $\sqrt n/A_a$ on the left and the factor $A_a$ deleted on the right.

These claims use the tape estimates of [PR 250, Ties][tie] and [Tail][tail], [Rows](ROWS.md), the terminal and analytic inputs of Kernel and [PR 230, Flow][flow] and [Joint][joint] as specified below. They do not require the active-interval geometry of [Haar §1](../flip_audit/HAAR.md). If one adds that geometry then, outside a set of indices of natural density zero,
$$
                 A_a/\sqrt a\ \longrightarrow\
                           \sqrt{\gamma/(2\pi\mu)}.              \tag{3}
$$
In particular all growing sublinear indices avoiding that set satisfy (1). We do not infer (3) at every index from an averaged geometric estimate.

## 2. Two counts before leaving the fair tape

Let $\beta=1/100$, $m=\lfloor\beta n\rfloor$, and let $\nu$ be the probability on $u<v$ of density $\sqrt\pi(v-u)\phi(u)\phi(v)$, with $\phi$ standard normal. We first show
$$
  \Pr(\sigma>m)\sim 2A_a/\sqrt{\pi m},\qquad
 \mathcal L\left(\operatorname{sort}\left[
  \frac{2Q_m(X)-m}{\sqrt m},\frac{2Q_m(X')-m}{\sqrt m}
                       \right]\ \middle|\ \sigma>m\right)
                       \ \Longrightarrow\ \nu .                  \tag{4}
$$
All prefix computations are exact on the integer octave. Equality at equal counts is determined by the low bits since the coefficients of the common unread part cancel, also before the toggle by the nonzero initial translation of the two inputs. We may extend the tape independently beyond these dates for estimates. Let $d_t=Q_t(X')-Q_t(X)$.

### A cut after the toggle

At $t\ge a+1$ order the charts as $y,3^{|d_t|}y+D_t$ and set $V_t=|D_t|/3^{|d_t|}$. Relative to the common real reference $3^{Q_t}2^{-t}X$ each arm starts with absolute error at most $2^a$. Its residual updates by $e\mapsto(3^\eta e+\eta)/2$ at parity $\eta$. Each arm has marginally fair independent parities. Even though the sign of the initial offset can depend on the tape, its magnitude has a deterministic bound. The sum of the absolute residuals dominates $V_t$, so
$$
              \mathbb E\sqrt{V_t}\ll 1+2^{a/2}\chi^t,
                  \qquad \chi=(1+\sqrt3)/(2\sqrt2)<1 .
$$
Use any sufficiently long real truncation of the tape in this calculation, as in [PR 251, Octave §3][col]. By [Tail §1][tail] the expected future increase of the absolute gap given a prefix is between zero and
$C\mathbf1_{\sigma>t}(1+\sqrt{V_t})$.
At $t=C_0(a+1)$ with a sufficiently large fixed integer $C_0$, the binomial marginals therefore give $A_a\ll\sqrt{a+1}$. The gap at $a+1$ is one, giving $A_a\ge1$.

Set $L=\log(2+\sqrt n/A_a)$ and $s=\lfloor\sqrt{n(a+1)/L}\rfloor$. Then $s/(a+1)\to\infty$ and $sL=o(n)$. At $a+1$ the logarithm of $2+V$ is $O(a+1)$ deterministically. Thus by Ties (1) survival to $\lfloor s/2\rfloor$ costs $O(\sqrt{(a+1)/s})=o(1)$. Iterating the residual contraction conditionally from that date, keeping only survival to that date, shows
$$
  \mathbb E[\mathbf1_{\sigma>s}(1+\sqrt{V_s})]=o(1),\qquad
                 \mathbb E|d_s|= A_a+o(1).                       \tag{5}
$$
For $t\ge2s$, restarting Ties (1) also gives $\Pr(\sigma>t)\ll A_a/\sqrt t$.

### A small initial gap

Start a fresh pair in grade order with gap $1\le h=o(\sqrt m)$, both initial centered grades $o(\sqrt m)$, and arbitrary integral intercepts. Run $m-s$ steps. On the event of **no grade tie**, the endpoint measure in the normalization of (4), multiplied by $\sqrt m/h$, tends to $(2/\sqrt\pi)\nu$.

Here is a derivation. When $h/\sqrt m\to r>0$, with converging starting positions in these coordinates, the no-tie kernel is that of two independent standard Brownian motions killed on meeting. Indeed the jump clock of [Ties §3][tie] runs at half speed up to a vanishing relative error. Before a tie use separate independent queues of fair signs for equal and unequal parities, as in [Haar (6)](../flip_audit/HAAR.md). After the tie use the independent lazy clock extension there in Ties and the same queues to continue the signed walks. Each next sign is fresh since the move type before a tie is known from the prefix. The functional central limit theorem and uniform clock convergence give two independent standard Brownian motions before killing, since the two queue clocks have equal limiting speed. The no-tie event is a continuity set of the extended paths by reflection. This works on any remaining time tending to a positive constant in units of m, uniformly over intercepts along every sequence.

For the small gap stop at zero or $J=\lceil\rho\sqrt m\rceil$ for fixed small $\rho>0$. The upper exit probability is $h/J$ and the expected duration is $O(hJ)$ by Ties §2. Exits later than $\sqrt\rho\,m$ have probability $O(\sqrt\rho\,h/\sqrt m)$. The same bound holds for either centered grade moving by more than $\rho^{1/4}\sqrt m$ at exit, by the stopped second-moment identity for its fair increments. On the remaining upper exits the two starting positions are $O(\rho^{1/4})+o(1)$, separated by $2J/\sqrt m$, and the remaining time is between $1-\sqrt\rho-o(1)$ and 1. Use the preceding killed limit conditionally on these prefixes. With $\phi_t$ the centered normal density of variance t the killed density from positions $x<y$ is
$$
   p_t(x,y;u,v)=\phi_t(u-x)\phi_t(v-y)-\phi_t(v-x)\phi_t(u-y),
                      \qquad u<v .                               \tag{6}
$$
As $\rho\downarrow0$, with $y-x=2\rho,\ x=O(\rho^{1/4}),\ t=1+O(\sqrt\rho)$, the density divided by $\rho$ tends in $L^1$ to $2(v-u)\phi(u)\phi(v)$, by Gaussian differentiation. Compactness of these parameters for each fixed $\rho$ justifies the conditional comparison by subsequences. Multiplication by $h/J$ and removal of the exit errors proves the claimed limit. At $h=0$ use zero mass for no tie.

### Finishing the prefix estimate

Apply this comparison at s, taking only prefixes surviving there. The two centered grades divided by $\sqrt m$ are uniformly small off a set of probability $o(A_a/\sqrt n)$, by the binomial tails and $sL=o(n)$. The expected gap on that exceptional set is $o(A_a)$ by Cauchy–Schwarz and the same tails, choosing the vanishing tolerance sufficiently slowly. Thus (5) gives (4) on the no-tie event from s. Ties by $(1-\epsilon)m$ followed by survival to m cost $o(1)/\sqrt{\epsilon m}$ by (5) and the stopped displacement and uniform nonfusion bounds of Ties (1). The remaining ties cost at most the difference of the no-tie tails at $(1-\epsilon)m$ and m. The same proof for both lengths bounds this by $(O(\epsilon)+o(1))A_a/\sqrt m$. Send $\epsilon$ to zero.

Under the conditioning in (4) all fixed absolute moments of both positions are bounded. For the first $2s$ steps, the maximal Hoeffding bound at threshold $B\sqrt n$ multiplied by $O(\sqrt n/A_a)$ is $O(e^{-c B^2})$ for $B\ge1$ by $sL=o(n)$. Divide the remaining dates into blocks with endpoints $\lfloor m2^{-l}\rfloor$ truncated at $2s$. On the block ending at $\lfloor m2^{-l}\rfloor$ allow a centered change $B\sqrt n\,2^{-l/4}$. The probability of survival to its start divided by $\Pr(\sigma>m)$ is $O(2^{l/2})$ by (5), and the conditional maximal failure probability is $O(\exp(-c B^2 2^{l/2}))$. Sum over l and integrate. Finally [Rows (1)](ROWS.md) on each prescribed prefix of length m yields bounded moments of every fixed order also for the two signed readings at j and k under the conditioning in (4).

## 3. Continuing from the prescribed prefix

The next point concerns a **conditional** integer law. We give the details since the leading word is still fresh, but the slopes of the two progressions have exponentially large powers of three.

Fix the m low bits r of X. Write $X=2^m(Z+\theta)$ with $\theta=r/2^m$ and Z uniform on the integers $[2^{n-m},2^{n-m+1})$. Both residuals at date m relative to the common X are bounded by $n^{10}$ outside an event of probability $o(1)$ even after conditioning on $\sigma>m$, by the square-root estimate above and (4). For a retained prefix, order the grades $q_0<q_1$ at m. Consider any sequence with
$$
              (2q_i-m)/\sqrt k\to z_i,\qquad z_0<z_1 .
$$
By (4) these sequences on compact separated position sets suffice. The two states at m are
$$
             Y_i=3^{q_i}(Z+\theta)+E_i,\qquad |E_i|\le n^{10}.
$$
The errors are independent of Z, and both states are integers. We claim the aligned grade paths from m in units $t/k$ and $(2Q_t-t)/\sqrt k$ converge on every compact time interval before 1 to coalescing standard Brownian motions from $z_i$ at time $\tau=\mu\beta$. As usual when sampling at a fixed time use the nearest earlier integer date, with constant extension to the left as necessary.

### Verification of the prospective map hypotheses

Use the smooth progression
$$
                x=3^{q_0} Z+\lfloor3^{q_0}\theta\rfloor
$$
as the reference in [Flow §§2–4][flow], with time counted from m. The odd multiplier is supported on the fixed prime 3. On a Z interval of log-base-two length $\rho n+o(n)$ the allowed future time in units of n is any fixed value below
$$
                      (\rho+\gamma\beta/2)/\mu .
$$
This follows by inserting $\log_2(3^{q_0})/n\to\gamma\beta/2$ in Flow. The translation of the interval is unrestricted. For the full interval $\rho=1-\beta$ the upper endpoint is precisely $1/\mu-\beta$. Each arm separately has tight paths and polynomial additive residuals by [Joint (1)–(2)][joint] for one slope, with multiplier $3^{q_i}$ and its own translation. Relative to $3^{Q_t-q_0}2^{-(t-m)}x$ the states at positive macroscopic times after m have at most polynomial errors. Indeed the difference between the initial integer and $3^{q_i-q_0}x$ is $O(n^{10}+3^{q_i-q_0})$. Its multiplier after $l=t-m$ dates is $2^{-\mu l+O_{\Pr}(\sqrt n)}$ on the tight paths, uniformly for l bounded below by any fixed positive fraction of n. The same reasoning works with the real reference $3^{Q_t}2^{-t}X$.

For an initial short piece the low bits of Z are uniform up to exponentially small error by complete periods. The two affine charts have grade difference $q_1-q_0$ and normalized displacement at most $2n^{10}$. The killed comparison above applies, and at a tie the probability of failing to fuse within any fixed positive fraction of n further steps tends to zero by Ties (1), using its logarithmic displacement cost and square-root expectation at a tie. Tightness supplies the same limit for the intervening short delay. This gives the coalescing transition on the initial piece. For later positive-time pieces use the prospective maps of Flow on this one reference x. Their finite evaluations have the coalescing transitions by the single-baseline fractional record calculation of [Coalescence §1][co]. In those evaluations the initial grade is the effective grade relative to $q_0$, and the fixed centering shift $(2q_0-m)/\sqrt k$ is restored at the end. Flow (6)–(7) give the uniform residual and order comparisons at positive starts. The independent-map argument of Flow §§1,4 thus applies on each finite partition strictly after m. To dispense with dependence on the initial piece, start those maps a small positive scaled time h after m with deterministic brackets about each $z_i$ of radius between $2h^{1/4}$ and $3h^{1/4}$. The initial short piece puts the actual grades inside the brackets with probability tending to one as h decreases. The bracket propagation in Coalescence §1 applies because of the polynomial offsets at every positive cut. The expected limiting gap of each bracket pair is at most $6h^{1/4}$ by the mean of the maps. Let h decrease. This proves the asserted joint paths, also on any of the Z intervals just specified with strict time slack.

### Crossing and using an ordinary representative

Take small fixed $\kappa>0$ and $N'=\lfloor\kappa n\rfloor$. As in [Coalescence §2][co] stop when $3^{Q_t}2^{-t}X$ first drops below $2^{N'}$. The crossing date for grade g and phase $v=\log_2(X)-n$ is
$$
  t(g,v)=\lfloor n+v+\gamma g-N'\rfloor+1,\qquad
          w=\frac{g-(n-N')/(2\mu)}{\sqrt n}.
$$
The scaled crossing positions $2\mu^{3/2}w$ converge to the two motions at time $1-\kappa$ by the path result and the same algebra as Coalescence (5). The joint bin comparison holds in mean conditional error over Z cells of length $2^{n-m-N'-\sqrt n}$ up to rounding. Indeed with $\rho=1-\beta-\kappa$ the horizon above approaches exactly the crossing horizon. First use a slightly earlier cut on each cell, uniformly by the subsequence criterion, then freeze and use the unconditional modulus bound as in Coalescence §1. The crossing position differs from the centered grade at the deterministic cut by $o_{\Pr}(1)$ by tightness. Its truncated conditional error therefore also tends to zero in mean.

Use a representative for each cell and crossing-grade bin, taking the first grade $g_*$ of the bin and a fixed phase $v_*$ of the cell. Start the representative at $t_*=t(g_*,v_*)$ in state
$$
             y=\lfloor 2^{N'-1+\{n+v_*+\gamma g_*\}}\rfloor
$$
with grade $g_*$. As in Kernel §2, by the **joining** argument of Coalescence (6), the selected actual arm agrees with this representative in state and grade by $j-\lfloor n^{3/5}\rfloor$, except on an event of arbitrarily small probability. The needed hypotheses hold here for the following reasons.

* The variation of X in a cell is $O(2^{n-N'-\sqrt n})$, so nominal states there vary by $o(1)$ at a fixed grade and date. Actual errors are polynomial by the positive-time comparison. The bin width $\eta\sqrt n$ gives the same $O(\eta\sqrt n+1)$ date range as in that joining proof.
* The only sampling requirement for its bad-cell bound is domination of the integer anchors by a bounded multiple of the uniform interval laws there. For each possible fixed latest date and grade the affine real anchor on Z has exponentially small mesh and ranges over an interval of length comparable to its height $2^{N'-O(\eta\sqrt n)}$ up to bounded factors. There are boundedly many dates at the extreme grade. Thus each anchor atom has probability at most a constant divided by its height, by direct counting. The selected-bin cost is $O(\eta/\sqrt\kappa)+o(1)$ by the conditional comparison above. The same argument bounds the representative y for any fixed bin by a constant times uniform on its octave. Cell rounding at a seam may split a real interval in two, and the cell width in phase is $O(2^{-N'-\sqrt n})$.
* The latest date plus $\lfloor N'/3\rfloor$ is before the indicated date by the same fixed-$\kappa$ inequality as in Kernel. These estimates refer to a fixed large compact box, followed by enlargement and successively finer bins.

For these representative states we can now apply the **ordinary one-input** estimates of [Window §§2–3](../flip_audit/WINDOW.md). For clarity,
$$
       k-t_* = N'/\mu-\gamma\sqrt n\, w_*+O(1),\qquad
       (2g_*-t_*)/\sqrt k=2\mu^{3/2}w_*+o(1),
$$
where $w_*$ uses $g_*$. The own sampled floor date from y is $N'/\mu+O_{\Pr}(\sqrt{N'})$, and the centered counts up to that floor have maxima $O_{\Pr}(\sqrt{N'})$ on the retained sample. The endpoint is on a fixed finite list outside arbitrarily small exceptional cost. These estimates transfer to the selected representative because its bin and cell law has been replaced by the product of the bin law and the ordinary cell sampling law, and the preceding domination holds uniformly for each bin. In particular $j-t_*$ is earlier than the sampled floor with probability tending to one at fixed $\kappa$ as the floor errors are removed. Thus U differs from $2\mu^{3/2}w_*$ by $O_{\Pr}(\sqrt\kappa)+o_{\Pr}(1)$. The time from the floor to k in units $\sqrt k$ is $-\gamma U/(2\mu)+O_{\Pr}(\sqrt\kappa)+o_{\Pr}(1)$. The cyclic count computation and the one-sided escape bound of Kernel §2 give $Y=H(-U)_++o_{\Pr}(1)$ in the successive limits. The finite-list comparison there also proves that separated limiting positions cannot fuse even at an arbitrarily late common date.

The representative labels are averaged as in [Coalescence §4][co]. The continuous phase density here is $(\log 2)2^v$ on the octave. Replacing integer Z by continuous uniform in its interval changes phase by $O(2^{-(n-m)})$ under a coupling, and hence any fixed representative state by zero except on a vanishing fraction after rounding. This last estimate follows by summing the short boundary intervals over $O(2^{N'})$ possible states, with the same bound for changing the cell phase by $O(2^{-N'-\sqrt n})$. The partial summation for one mark is uniform in a rotation of this density by bounded variation. Under the two-color spectrum input the separated-position product estimate still holds by its $L^2$ comparison and bounded density. Send n to infinity, $\eta$ to zero, and then $\kappa$ to zero as in that proof. The probability of a fresh collision of the two limiting motions in the last $\kappa$ time goes to zero by the continuous hitting-time law. Consequently the limiting mass of actual simultaneous fusion before j is the mass of the Brownian diagonal, and that of never fusing is the mass off it. The latter assertion uses the finite-list argument after (5) of Kernel with the aligned dates and grades from the representatives, which have the same relation (5) up to $O_{\Pr}(\sqrt\kappa)$ in scaled units.

## 4. Combining the two parts

Under (4) the ordered positions at m normalized by $\sqrt k$ have limiting law $\nu_\tau$, the dilate of $\nu$ by $\sqrt\tau$. These positions are tight and the limiting measure gives no mass to ties. All conditional comparisons in §3 apply on every sequence of retained prefixes with converging separated positions, so they may be averaged using (4) after restricting to compact separated sets and then removing the restriction.

The off-diagonal output of $\nu_\tau$ under (6) for time $1-\tau$ is exactly $\sqrt\tau\,\nu$. Indeed differentiate the killed semigroup from the two starting points $0,z$ at $z=0$ on the positive side. At time t the derivative of (6) is
$$
              (v-u)\phi_t(u)\phi_t(v)/t
$$
of mass $1/\sqrt{\pi t}$ and normalized law $\nu_t$. Gaussian domination permits the derivative in the semigroup identity. Comparing at times $\tau$ and one gives the assertion. Multiply (4) by $\sqrt\tau$ using $\tau=\mu\beta$ to obtain (2) with the claimed conditional law. The moment bounds at the end of §2 apply after this further conditioning since the retained fraction tends to $\sqrt\tau>0$.

## 5. The coefficient at most bit locations

Assume the extra averaged geometric input of [Haar §1](../flip_audit/HAAR.md). Its dyadic averaging argument gives expected occupation of count ties between dates a and $\lfloor a/\mu\rfloor$ equal to $o(a)$ off a set of indices of density zero. More explicitly use a slowly decreasing Markov tolerance on each dyadic block, then sum the exceptional sizes geometrically. Conditioning the lower input's bit a to zero costs at most two for this estimate. On that conditional tape the additive shift equals the toggle and the first $a+1$ steps leave a fresh tape. The disagreement-clock argument of Haar §§2–4 applies from then on. Its estimates for additive shifts before conditioning transfer as probability bounds at cost two. In the two sign queues omit the single prescribed departure at date a, which changes centered counts by $O(1)$, and use fresh signs subsequently. Thus $d_{\lfloor a/\mu\rfloor}/\sqrt a$ tends to a centered normal with variance $(1/\mu-1)/2=\gamma/(4\mu)$. After that time the limiting difference is the same Brownian motion absorbed at its first zero. Either initial orientation gives the same absolute-value law.

At any fixed later scaled time $C_0>1/\mu$ the limiting expected absolute value is unchanged, by stopping separately for each starting sign at the cutoff. The binomial marginal bounds give uniform integrability. For sufficiently large fixed integer $C_0$ the remaining increase in $\mathbb E|d_{C_0(a+1)}|$ up to $A_a$ is $O(1)$ by the residual estimate at the start of §2. The absolute normal mean gives (3).

## 6. Other perturbations of the low digits

The same conclusion (2) and polynomial ratios hold with each of the following rules, replacing $A_a$ by the limiting mean absolute tape gap A for the rule at that n. The same limit as the tape length increases is taken with the rule fixed. Use the size condition (1) with A in place of $A_a$. Here $b=a+1$ and in the randomized case each sum over the octave includes averaging over the resampled word.

* Apply any nonzero XOR mask supported on the first b bits.
* Add an integer D with $0<|D|<2^b$, allowing carries and without wrap.
* Replace the first b bits by an independent uniform b-bit word. For this rule **all $1\le b=o(n)$ work**, without any exceptional indices or geometric input.

Indeed the two tape marginals are still fair, the initial absolute displacement is at most $2^b$, and after b bits both states are affine in the same unread variable with the usual odd slopes. For addition, a carry $0,1$ or $-1$ is known from the prefix. The resulting change of the uniform high-word interval for the second marginal in Rows costs at most two endpoint atoms, negligible even for polynomial moments. In the redraw case condition on both original and replacement low words. The residual argument at the start of §2 works with this deterministic displacement bound and gives $A\ll\sqrt b$.

For a mask or shift the signed gap is a martingale already from date zero, since both next input bits are individually fair given the past, with the carry or mask known. The first different parity is forced at the lowest modified bit, so $A\ge1$. For a redraw the two b-step counts are independent fair binomials, by the parity bijection, and the subsequent signed gap is a martingale. Hence
$$
   A\ge\mathbb E|\operatorname{Bin}(2b,1/2)-b|
              =b4^{-b}{2b\choose b}\gg\sqrt b ,
$$
where the identity follows by telescoping the upper half of the binomial sum. Thus (1) holds for every sublinear b by $x\log(1/x)\to0$ at zero. This also gives nonfusion at the critical date of order $\sqrt{b/n}$ for independent redraws. The proof of §§2–4 uses only these marginal, common-prefix-chart and gap bounds after b, so it carries over directly. Formula (3) was specific to the single toggle.

[Finite checks](check_moving.py) cover the common-prefix identities with carries and redraws, the killed Gaussian convolution and the residual update on prescribed low words.

[oct]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/OCTAVES.md
[tie]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/TIES.md
[tail]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/TAIL.md
[col]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/OCTAVE.md
[co]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[joint]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md
