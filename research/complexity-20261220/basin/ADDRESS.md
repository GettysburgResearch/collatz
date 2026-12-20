# Which part of an earlier entrance does the exact clock reveal?

**PROPOSED, with [Readout](READOUT.md) and [pair absorption (P)](../logspace_audit/PAIR.md) as inputs.** A lower readout of date and state recovers the earlier real position to vanishing error. The low ternary digits retain a nonuniform conditional distribution. Low binary digits are asymptotically independent of both. We give the joint law for a growing number of digits, and calculate the optimal prediction error for the logarithm of the entrance mass. Rounding the time to fixed bins on its central limit scale strictly increases this error.

## 1. Real position and low digits

Use $M,N,R,L,U,V,D,O$ from Readout §1, so $R=M/N\to\infty$, $N\to\infty$, $L=\log_2R$. Put
$$
   S=2U/M,\qquad Z=2U\in\mathbb Z_3,\qquad
   I_M=\log(M e_M(U)).
$$
On unavailable states choose $S=1$, $Z=0$, and use $I_M=0$ whenever the finite positive mass is unavailable. These exceptions have vanishing probability. Given $O=(D,V)$, let $\widehat S$ be $2B/M$ clipped to $[1,2]$, using $B$ of Readout (3), or one on misses. Then $\widehat S-S\to0$ in probability by Readout (4).

Use the function $K$ of [Profile (3)](PROFILE.md), with the strict test at $s=1$ as in [Tangent §1](TANGENT.md#1-the-incoming-and-receiving-weights). Put
$$
     W(s,z)=K(s,z)/(\nu s),\quad b(s)=\int W(s,z)\,dm(z),\quad
     \pi_s(dz)=W(s,z)\,dm(z)/b(s).
$$
Here $m$ is ternary Haar probability and $\nu=\log 2-\tfrac12\log3$. The distribution
$$
          \Pi(ds,dz)=\tfrac12 W(s,z)\,ds\,dm(z)
$$
is a probability. Under it write $I=\log W(s,z)$. The weight vanishes on multiples of three up to null sets, since there only even inverse words are legal. On units it is bounded below by a positive constant by the empty remainder in Profile (7) and the lower bound for $\Lambda$ there. It has all positive moments uniformly in $s$ by Profile (4). In particular $b$ is bounded above and away from zero. Under the ordinary experiments, $(S,Z,I_M)$ converges to $(s,z,I)$ under $\Pi$ by Profile (2)–(6), including under the finite laws there by their sum-norm comparison.

Let $k,l\ge0$ be integer sequences with $k+l=o(L)$. Denote uniform probability modulo $2^l$ by $u_l$, and reduction of $\pi_s$ modulo $3^k$ by $\pi_s^k$. Then
$$
 \boxed{\displaystyle
    \mathbb E\left\|
      \mathcal L(U\bmod 2^l,\ 2U\bmod 3^k\mid O)
                  -u_l\otimes\pi_{\widehat S}^{k}\right\|_{\rm TV}
         \longrightarrow0.}                                     \tag{1}
$$
Missing states can be assigned any fixed digits. The choice of $2U$ for the trits reflects the pre-halving state at first landing. In particular even after revealing all the binary digits in (1), the same conclusion holds for the conditional trit law in expected total variation, by the triangle inequality and marginalization.

### Proof

Write $W_d(s,z)=K_d(s,z)/(\nu s)$ using a fixed finite table of Profile. Define $b_d$ and $\pi_{d,s}$ accordingly. For sufficiently large fixed $d$, $b_d$ is bounded away from zero, since by Profile (3)
$$
        \int\sup_s|W_d(s,z)-W(s,z)|\,dm(z)\to0 .
$$
The strict extension to $s=1$ follows also from the absence of a nonempty multiplier exactly one. Consequently $\sup_s\|\pi_{d,s}-\pi_s\|_{\rm TV}\to0$. The finite table laws $\pi_{d,s}$ are constant on each of finitely many real intervals apart from their endpoints. By Profile (2) and the convergence for finite sources, the law of $U$ can be replaced in bounded expectations by weights $M^{-1}W_d(2y/M,2y)$ on $y\in J_M$, with error tending to zero as first $M,N,R$ and then $d$ grow. The octave version of the comparison follows by subtraction of the two initial intervals just as in Profile §5.

For fixed $d$ test (1) against an arbitrary function $F$ of $O$ and the two residues of absolute value at most one, varying with all the scales. For a uniform site $y\in J_M$ introduce an independent displacement $a$ uniform in
$$
                 0\le a<2^l3^{\max(k,d)} .
$$
The upper bound is $R^{o(1)}$. Replacing the site by $y+a$ in the sum changes the uniform law by $o(1)$, and the table weights are bounded at fixed $d$. On all but $o(1)$ of the pairs the observation $O$ for a launch at $y+a$ equals that for $y$. Indeed keep $t=\lfloor L/2\rfloor$ steps. Neither trajectory can have hit $N$ by then since $y>M/2$. The probability of failure to synchronize states and grades by then is
$$
      O\left((1+\sqrt{\log(1+a)})/\sqrt L+2^t/M\right)=o(1)
$$
uniformly, by pair absorption on complete periods of the low $t$ bits. Equality at that date with equal grades is a low-bit event since the high-bit contributions cancel. Thus the elapsed times to the next threshold agree too. Changing the real coordinate of $W_d$ back to $2y/M$ costs $o(1)$ by its bounded piecewise smoothness.

Now average over $a$ exactly by the Chinese remainder theorem. Writing $s=2y/M$, the result inside the sum is
$$
          b_d(s)\int F(O(y),a',z')\,du_l(a')\,d\pi_{d,s}^k(z').
$$
The same averaging holds for a test independent of the low digits. In that version we may take the test to be the displayed integral with $s$ replaced by $\widehat S(O(y))$. The substitution costs $o(1)$ since the estimates of Readout (3) are uniform on finite observations, misses at uniform sites have vanishing probability by Entrance (1), and there are only finitely many real breakpoints at fixed $d$. We have therefore proved the conditional comparison for every such $F$, uniformly. Letting $d$ grow gives (1) by duality for total variation.

## 2. Exact and rounded times give strictly different prediction errors

Let $O_0$ consist of $V$ and the bin of $(D-L/\mu)/(\sigma\sqrt L)$ in any fixed partition of the real line into finitely many intervals, with a separate outcome on misses. The constants $\mu,\sigma$ are those of [Finite §1](FINITE.md#1-date-and-landing-label). One may omit the bin entirely. For squared error with arbitrary real predictors,
$$
 \begin{aligned}
   \lim_{N,R\to\infty}\ \inf_g\mathbb E(I_M-g(O))^2
             &=\mathbb E_\Pi\operatorname{Var}_\Pi(I\mid s),\\
   \lim_{N,R\to\infty}\ \inf_g\mathbb E(I_M-g(O_0))^2
             &=\operatorname{Var}_\Pi(I),                         \tag{2}\\
   0&<\mathbb E_\Pi\operatorname{Var}_\Pi(I\mid s)
                          <\operatorname{Var}_\Pi(I)<\infty .
 \end{aligned}
$$
The limits are over the scales of §1. The infimum at each scale is over all functions of the stated data. In both lines one can also reveal $U\bmod 2^l$ with $l=o(L)$.

**Moment control.** The positive entrance masses satisfy $M e_M(y)\gg1$ on units by Entrance (7), and $e_M(y)=0$ off units. The finite source law $p_y$ and the limiting law both satisfy the moment bound of Entrance (6) for some $p>1$. Therefore $\sum_{y\in J_M}p_y (M e_M(y))^\delta=O(1)$ for $0<\delta<p-1$ by Hölder on the uniform site law. This yields uniform integrability of every fixed power of $|I_M|$, including under finite sampling. The same holds at $N$.

**Exact time.** Put $a(s)=\int \log W(s,z)\,d\pi_s(z)$, a bounded function. We claim that the conditional mean of $I_M$ given the exact observations differs from $a(\widehat S)$ by $o(1)$ in mean square. First replace log by a bounded continuous truncation, constant near zero and at infinity. For this fixed truncation, replacing $M e_M(U)$ by $W_d(S,Z)$ costs $o(1)$ in the iterated limit. Indeed the mean absolute approximation at uniform sites follows from Profile (2), and a set of small relative size has small actual landing probability by Entrance (1). Then replace $S$ by $\widehat S$ in the table at fixed $d$ as above. The table depends on finitely many trits, so (1) gives the desired conditional comparison with their $\pi_{\widehat S}$ average. Bounded errors tending to zero in mean absolute value also do so in mean square.

The table average for a fixed truncation converges to the true one uniformly in $s$ by the integrated supremum bound and uniform integrability of the weights. The log truncation can then be removed by the moment control, also uniformly under $\pi_s$. This proves the claim by contraction of conditional expectation. The same argument shows $a$ is the uniform limit of bounded functions continuous on finitely many intervals with one-sided limits. In particular its discontinuities have zero Lebesgue measure. The first line of (2) follows by orthogonal projection since $\widehat S$ converges to the real marginal of $\Pi$.

**Rounded time.** For a uniform launch $y$ on any fixed positive-length subinterval of $J_M$ in units of $M$, the law of $O_0$ differs by $o(1)$ in total variation from the product of $e_N$ and the binned standard normal. Use [Finite (2)](FINITE.md) on this interval by the same endpoint subtraction in the proof there. The two centers change by bounded amounts, and the missing probability tends to zero. The comparison also holds with any fixed continuous real weight integrated over that subinterval by step approximation.

Apply the averaging proof of (1) with bounded tests of $O_0$, the revealed low binary digits, and a truncated table approximating $I_M$. After averaging the residues, the remaining fixed table factors are bounded piecewise continuous functions of the real variable. The preceding interval comparison removes dependence on the real variable, uniformly in the tests of $O_0$ and binary digits. As a result the conditional mean for rounded time converges in mean square to $\mathbb E_\Pi I$, by the same truncation argument. This proves the second line.

**Strictness.** For each $s>1$ the lower tail construction of [Profile (10)](PROFILE.md#6-large-atoms-at-every-sufficiently-large-threshold) makes $K(s,z)$ unbounded in essential supremum. Its conditional log variance is therefore positive. To see why the two variances differ, write
$$
       a(s)=\frac{\int K(s,z)\log K(s,z)\,dm(z)}
                      {\int K(s,z)\,dm(z)}-\log(\nu s).
$$
By [Tangent §4](TANGENT.md#4-accounting-for-every-jump-in-the-real-coordinate) the variation in $s$ of $K(s,z)$ is purely atomic, supported on a common countable set of slopes, for almost every $z$. The same holds for $K\log K$ because on units the argument stays between a positive constant and $K(2,z)$. The total variations are integrable by Profile (4). The two integrals therefore have zero derivative almost everywhere. The denominator stays positive, giving $a'(s)=-1/s$ almost everywhere. Thus $a$ is not almost everywhere constant, proving strictness by the law of total variance.

## 3. A consequence along the record process

Define $I_N=\log(N e_N(V))$ with the same zero convention as at $M$. The rounded-time proof works for any fixed bounded continuous test of $I_M$, with $V$ observed exactly. Thus $(I_M,I_N)$ tends in distribution and all fixed joint moments to independent copies of $I$. On finite entrances of positive mass the accumulated log gain in the probability of the observed site as the threshold drops is
$$
  \sum_{r=N+1}^M\log\frac{e_{r-1}(Y_{r-1}(x))}{e_r(Y_r(x))}
                  =\log R+I_N-I_M .
$$
Each summand is nonnegative by [Flow (1)](FLOW.md) and the whole sum telescopes. Positivity along this segment follows from positive mass at its upper end. Outside the finite positive event assign the centered gain value zero. The exceptional probability goes to zero and the moment estimates above apply. The centered gain has limiting variance $2\operatorname{Var}_\Pi(I)$, strictly positive and finite even across arbitrarily many octaves.

[check_readout.py](check_readout.py) tests finite identities for these readouts. Neither digit mixing nor a limiting prediction error follows from finite tests alone.

## 4. A positive fraction of trits, with an exact entropy deficit

Here use the additional analytic input [PR 225, Local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md). In this section the binary digits are part of the **observations**, since a linear number of them can affect the elapsed time. Put
$$
       A=(O,U\bmod 2^l),\qquad C_k=2U\bmod3^k .
$$
For some absolute $c>0$, uniformly for $k+l\le cL$,
$$
          \mathbb E\|\mathcal L(C_k\mid A)-\pi_{\widehat S}^k\|_{\rm TV}
                             \longrightarrow0 .                   \tag{3}
$$
Moreover if $k\to\infty$ in this range then
$$
 \boxed{\displaystyle
       k\log3-\mathcal H(C_k\mid A)
        \longrightarrow
         \int\log\frac{W(s,z)}{b(s)}\,d\Pi(s,z).}                 \tag{4}
$$
The constant is finite and at least $\log(3/2)$ since only units have positive weight. This sharpens the logarithmic error of Readout (7) for a fixed positive fraction of low trits, using a stronger input. The binary digits alone are not asserted to be independent of the exact clock in this range.

### The uniform benchmark

Let $Q$ be uniform on $J_M$. For a sufficiently small absolute $c>0$ we first show
$$
       \|Q_{A,C_k}-Q_A\otimes\operatorname{Unif}(3^k)\|_{\rm TV}
                                    \ll L^{-6} .                  \tag{5}
$$
Partition $J_M$ into integer intervals of length $H=\lfloor R^{1/2}\rfloor$, with a remainder of relative size $O(R^{-1/2})$. Work inside one such interval. Conditional on a particular low binary word of length $l$, the first $l$ parities and their odd count $j$ are fixed. The image after $l$ steps is an arithmetic progression of spacing $3^j$ in an integer interval of length $H'$ comparable to $3^j H/2^l$. Imposing $C_k$ selects a single class modulo $3^{j+k}$ in this same interval, because $2^l$ is a ternary unit. The conditional laws are uniform on these progressions.

Choose $c$ so small that $3^{j+k}\le (H')^{c_6}$ with $c_6$ from the cited comparison at exponent six. This is possible since $\log_2 H'\ge (1/2-c)L-O(1)$. Also $l+\lfloor(\log_2 H')/4\rfloor<L-1$, so neither population can reach $N$ before that many total steps. By the progression comparison both populations have the same law of the state and further grade, up to $O(L^{-6})$ in total variation, at that additional time. This controls the whole later observation $O$, including misses. The trit frequencies conditional on the binary word alone differ from uniform by $O(2^l3^k/H)$ by counting, exponentially small for small $c$. Averaging proves (5), also separately on every full source interval of the partition.

For (3), repeat the table approximation of §1. On each interval replace the real coordinate by its left endpoint, dropping intervals meeting one of the finitely many breakpoints at fixed depth $d$. They have vanishing relative size. Apply (5) with $\max(k,d)$ trits on each interval, decreasing $c$ once if needed. Weighting the uniform trits by $W_d$ leaves total mass factor $b_d$ and normalized conditional law $\pi_{d,s}$. Nothing in this step needs independence of the low binary digits from $O$. As before replace $s$ by $\widehat S$ for the conditional law, and let $d$ grow. This proves (3).

### Why the entropy error is small even for growing alphabets

Condition the actual law $P$ of $U$ on $U<\infty$ here. The discarded probability $O(M^{-\eta})$ times $k$ and the entropy of that conditioning bit both tend to zero, so this changes the conditional entropy by $o(1)$. By Entrance (6), $dP/dQ$ has uniformly bounded $p$-moment under $Q$ for some $p>1$. The same is true after projection to $(A,C_k)$ by Jensen. To see uniform integrability under $P$ of the positive part of
$$
                  \log(3^k P(C_k\mid A)),
$$
split it as the sum of the joint log likelihood ratio against $Q$, the negative marginal log likelihood ratio at $A$, and $\log(3^k Q(C_k\mid A))$. The first positive part has an exponential tail by the moment bound, and the second does too since $P(P_A/Q_A<e^{-u})\le e^{-u}$. For the third, by (5) the event $3^k Q(C_k\mid A)>2$ costs $O(L^{-6})$ under $Q$. Under $P$ its cost is $O(L^{-3}+M^{-\eta})$ by Entrance (1) applied to the corresponding set of launches. The logarithm is at most $k\log3$, so this exceptional part is negligible. Negative tails of the full log ratio have the same universal exponential bound as above, comparing with $P_A\otimes\operatorname{Unif}(3^k)$.

One can now replace the conditional law by the kernel of (3) in the entropy deficit. Indeed write the deficit as the integral of $u\log u$ of the joint density relative to $P_A\otimes\operatorname{Unif}(3^k)$. The two densities are close in $L^1$ by (3). For the proposed kernel the conditional densities have bounded moments of every positive order greater than one by Jensen from the corresponding moments of $W/b$. Thus first truncate the integrand on a bounded interval and then remove the truncation by the preceding bounds.

Finally the kernel density at $k$ trits is the trit-cylinder average of $W(s,\cdot)/b(s)$. These averages approach the full density in $L^1(m)$ uniformly in $s$ by approximating first with $W_d/b_d$ at fixed depth. The same truncation argument gives uniform convergence of the conditional entropy deficits to the integral against $\pi_s$. This last function of $s$ is the uniform limit of the corresponding finite-table functions, each with only finitely many discontinuities. Since $\widehat S$ tends in law to the absolutely continuous real marginal of $\Pi$, taking expectations gives (4).

### Optimal trit lists

The same conditional law gives a success curve. In the range of (4), if a list of $a_k$ residues based on $A$ is allowed, with $a_k/3^k\to\theta\in[0,1]$, the best success probability tends to
$$
          P(\theta)=\frac12\int_1^2
                   \sup_{m(E)\le\theta}\int_E W(s,z)\,dm(z)\,ds .
$$
The supremum is over measurable subsets of the ternary integers. Indeed (3) lets us maximize separately under the kernel at each observed $\widehat S$. For a finite row at depth $d\le k$, take the largest table entries first. Each depth-$d$ address has $3^{k-d}$ refinements, so this prescription allows any integer number of refinements up to that bound in the last included address. In the continuous fraction limit it attains the supremum for the finite row, since Haar probability has no atoms. The errors of replacing $W$ by the finite row and normalizing it are uniform in $s$ by the integrated supremum bound. The finite probabilities as functions of $s$ have only finitely many discontinuities, so averaging over $\widehat S$ gives the formula.

In particular $P(0)=0$ and $P(2/3)=1$. As $\theta\downarrow0$,
$$
            \theta\log(1/\theta)\ll P(\theta)
                    \ll \theta\log^{2-\eta}(e/\theta).
$$
For the lower bound choose a level proportional to $\log(1/\theta)$ with sufficiently small coefficient in Profile (10), then select a subset of measure $\theta$ above that level. For the upper bound integrate the smaller of $\theta$ and the stretched exponential tail of Profile (4), splitting at a sufficiently large constant times $\log^{2-\eta}(e/\theta)$. Thus fixed positive success in predicting $C_k$ from $A$ still needs order $3^k$ candidates. In particular any further classical binary decision tree reconstructing these trits with such success needs at least $k\log_2 3-O(1)$ answers in the worst case. This last deduction uses the possible outputs at its leaves and allows randomization by fixing the coins.

## 5. Revealing only the initial grade

There is a stronger way to state the linear-range result. Let $J=Q_l(U)$ and write $B_l=U\bmod2^l$. For each $0\le j\le l$ let $u_{l,j}$ be uniform on the binary residues whose $l$-step parity word has $j$ ones. This set has cardinality $\binom lj$ by the parity bijection. Use a separate dummy observation when $U$ is missing. With the inputs of §4, for a sufficiently small absolute $c>0$ and $k+l\le cL$,
$$
  \mathbb E\left\|
     \mathcal L(B_l,C_k\mid O,J)-u_{l,J}\otimes\pi_{\widehat S}^k
          \right\|_{\rm TV}\to0 .                                 \tag{6}
$$
On the dummy observation the comparison can use any fixed law. Thus the earlier binary word retains no detectable information about the lower observation beyond its initial grade, in this averaged sense.

To prove (6) it suffices by (3) to handle $B_l$ given $O,J$, since $J$ is determined by $B_l$ on finite launches. Use the same partition as in (5). Fix a full initial interval of length $H$ and a binary residue of grade $j$. At date $l$ its image progression lies in the scaled initial interval of length $3^j2^{-l}H$ translated by its affine correction. The correction is bounded by $(3/2)^l$, by summing the successive odd additions. Thus the **unrestricted** uniform distributions on the image intervals for any two residues of the same grade differ in total variation by
$$
              O\big(((3/2)^l+1)2^l/H\big)=o(1)
$$
uniformly for small $c$, including rounding errors. All intervals stay above $N$ through the extra comparison time. By the progression comparison each prescribed image class has the same later observation law as its unrestricted interval up to $O(L^{-6})$, even imposing any fixed number of initial trits. Hence within this source interval the law of $O$ differs by $o(1)$ uniformly between any two binary residues of the same grade, including each joint choice with fixed trits. The initial joint frequencies are uniform up to relative error $O(2^l3^d/H)$ at fixed trit depth $d$. Weight by the finite table exactly as in §4. It depends only on the interval and the trits up to negligible error, so after summing over trits the conditional binary law is $u_{l,j}$ up to vanishing average error. This comparison retains the same $u_{l,j}$ in every interval, so removing the interval label preserves it. Taking $d$ to infinity proves the stated binary claim, and hence (6).
