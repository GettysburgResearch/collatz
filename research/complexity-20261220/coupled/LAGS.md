# What a one-bit change does to the lag of a merger

**PROPOSED, source-qualified.** The inputs are [FLIPS](../landing/FLIPS.md), [CLOCKS](../landing/CLOCKS.md), [PHASE](../orbit/PHASE.md) and their stated dependencies. The result below is conditional on those analytic arguments. It uses ordinary positive integers throughout. Neither a vanishing upper bound for the lag event nor a solution of Collatz is claimed.

## 1. A test with no distinguished target

Use the shortcut $T(2a)=a,\ T(2a+1)=3a+2$. Sample x uniformly on $[2^n,2^{n+1})$ and flip one bit i uniformly among $n/3\le i\le 2n/3$, with bit 0 the least significant. Call the result y. Set $k=5n$. Measure
$$
 \mathcal L_n=\{a-b:\ 0\le a,b\le k,\ T^a x=T^b y\},\qquad
 D_n=\min\{|h|:h\in\mathcal L_n\}
$$
with the empty minimum equal to infinity. A signed lag, when present, can always be read at the final edge of this square. Indeed one advances both arms equally until one date reaches k.

Call two integers members of one component if they ever meet, allowing different dates. Write $p_F$ for the natural density of component F, and put $p=p_{\{1,2\}}$ where the subscript designates the component of that cycle. A cycle component has minimal shortcut period $L_F$. An escape component has no periodic trajectory. Write
$$
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 C=3\int_{1/3}^{2/3}\frac2\pi\arcsin\sqrt{\frac{1-z}{1-\mu z}}\,dz .
$$
The constant $2(1-C)=0.927511604\ldots$ is the multiplier of $p(1-p)$ for changes in the hit-1 label.

**Lag criterion.** With these inputs,
$$
 \boxed{\displaystyle
  \Pr(2\le D_n<\infty)\longrightarrow
  (1-C)\left(\sum_{\rm escape} p_F^2+
     \sum_{\rm other\ cycles}p_F^2(1-3/L_F)\right).}               \tag{1}
$$
Thus *even along one subsequence*, vanishing probability of a meeting by the deadline with no meeting within one date of synchrony is equivalent to positive Collatz. The test does not need C, p, the observed terminal state, or the discovery of a new component. The special feature of the actual $1\leftrightarrow2$ cycle is that its two phases exhaust the possible lags within one date. Visiting 5 has no analogous effect.

The deadline can be replaced by any integer $k$ with $(k-n/\mu)/\sqrt n\to+\infty$. The location band can be replaced by any fixed nondegenerate closed subinterval of $(0,1)$ with C changed to the corresponding average. This gives no guarantee on a single chosen sequence of locations.

## 2. The whole lag law

There is a more informative description. In any fixed window of signed lags the limiting random set is generated as follows.

* With probability C choose one component F with probabilities $p_F$. Take $L_F\mathbb Z$ on a cycle and $\{0\}$ on an escape.
* With probability $1-C$ choose two components independently with these probabilities. Distinct components give the empty set. Two copies of the same cycle component give the congruence class $r+L_F\mathbb Z$ for a uniform residue r. Two copies of the same escaping component contribute **no fixed lags**, but the actual set is a singleton escaping the window with probability tending to one on this part of the law.

The assertion includes joint observation of component labels, equality of components, and whether $\mathcal L_n$ is empty. For the last escape case the absolute lag divided by $\sqrt n$ has limit $\gamma |W-W'|$, where $(W,W')$ are the two limiting terminal grade positions from FLIPS §7 in units of variance rate $1/(4\mu^3)$, mixing over a uniform bit location z in the band and **conditioning the mixture** on $W\ne W'$. In particular any increasing window $[-b_n,b_n]$ with $b_n=o(\sqrt n)$ has the same escape contribution as a fixed window containing zero. Only the escape case contributes to
$$
              \lim_n\Pr(b_n<D_n<\infty)=(1-C)\sum_{\rm escape}p_F^2
                    \qquad (b_n\to\infty,\ b_n=o(\sqrt n)).       \tag{2}
$$
The probability of some meeting, and the probability of a synchronous one, therefore have limits
$$
  A=C+(1-C)\sum_F p_F^2,\qquad
  S=C+(1-C)\sum_{\rm cycles}\frac{p_F^2}{L_F}.                    \tag{3}
$$
In particular $S-C\le (A-C)/2$, with equality exactly under positive Collatz. Counting all meetings as synchronous would give a false prediction **even if every integer reaches 1**. In that case $A=1$ and $S=(1+C)/2$.

To see why (1) singles out this cycle, any cycle of length L with u odd inputs must have $3^u<2^L$ by its positive affine intercept. An all-even cycle is impossible. For $L\le3$ this forces $u=1$, and beginning at that odd input v gives $(2^L-3)v=1$. Only $L=2,v=1$ works. A uniform residue for a larger cycle hits exactly three of its L possibilities at lags $-1,0,1$. All components have positive density under the cited inputs, so every individual counterexample gives a strictly positive term in (1).

## 3. Why the finite deadline sees an escaping component

For the natural means of components and fixed visits use [INDEPENDENCE §5][I] as in [BINARY §5](../landing/BINARY.md). Every component contains an odd number prime to three, by following an odd departure and stripping twos if necessary. The positive mean follows for instance from [TAO (2)][T] on that target or on 5 for success. Here is a useful detail for the truncations. It avoids assuming countable continuity of natural density.

For each $\epsilon>0$ there is a finite cutoff M with this property. Any Boolean label vanishing at every integer at most M and invariant under T except possibly at **one arbitrary edge** has upper octave mean at most $\epsilon$ in the limit, uniformly in the edge and label. Indeed take the unshifted scalar version of [PHASE (1)](../orbit/PHASE.md) on scaled octave intervals J of length H. For the mean b of the label,
$$
 b(J)=\tfrac12 b(J/2)+\tfrac12 b(3J/2)+O_A((\log H)^{-A}).
$$
The comparison of the odd image progression to its full interval uses the law of $(Q_h,T^h)$ for $h=\lfloor(\log_2 H)/10\rfloor$ as there. Reading the label from the resulting state loses at most $\sum_{j<h}2^j$ potential starting values that pass the defective edge, since each node has at most two predecessors. This error and the single original defect cost are absorbed uniformly, even when the defective edge changes with n. Endpoint rounding costs $O(1/H)$.

Stop the comparison when $\log_2 H$ first falls below a fixed large B, so the remaining interval lies below $M=2^{B+1}$, taking B integral. As in PHASE §4 the comparison walk has mean decrement $\mu>0$. After first entrance to any unit strip the expected number of subsequent visits is bounded by the sum of binomial probabilities that the displacement after j steps is at most one, finite uniformly by positive drift. Thus the cumulative error is $O_A(\sum_{j\ge B-1} j^{-A})$, arbitrarily small for $A>1$ and large B. One may first stop after finitely many comparisons, then let that bound grow by the positive drift and bounded labels. This proves the stated property.

Apply it to the union of all components missing $[1,M]$, an invariant set. This permits finite truncation and gives $\sum p_F=1$. For one escaping component F, choose a reference in F and a point v sufficiently far along its forward orbit that **every** integer of F up to M reaches v. This uses only finitely many meetings. The label $\mathbf1_F-\mathbf1_{\rm hits\ v}$ vanishes through M, with only the possible defect at v. Its upper octave mean is at most $\epsilon$. Thus one fixed target v covers all but arbitrarily small mass of F. In a cycle component any fixed cycle vertex covers the component exactly.

For any such fixed target, [PHASE (6)](../orbit/PHASE.md) gives a first-arrival shortcut clock $n/\mu+O_{\Pr}(\sqrt n)$ on hits, in full-population probability. Both arms have uniform marginal octave laws. Consequently after a finite component truncation and choice of targets, except for arbitrarily small mass, both arms in the same component reach a common target by k with any required fixed spare time. In particular, a meeting is then seen in the finite square. No bound on the date of a merger of two prescribed small integers is used.

## 4. Residues and the singleton on an escape

By [FLIPS (2)](../landing/FLIPS.md), on the event of both arms being in a fixed component F, the total limiting mass is
$$
                         C p_F+(1-C)p_F^2.                       \tag{4}
$$
The full pair of component labels has the diagonal-plus-independent law of §2. Indeed use (4) also for unions of two components, subtract and use symmetry under the flip. The band average in FLIPS suffices by its averaged absolute error and Riemann sums.

In a cycle component let l be the first arrival time at a fixed cycle vertex. Every meeting must have lag congruent to $l(x)-l(y)$ modulo $L=L_F$, by continuing to that vertex. Conversely every fixed lag in this class occurs by k with high probability on the event, using the spare time of §3. For $1\le a<L$, [CLOCKS (3)](../landing/CLOCKS.md) for the character $\exp(2\pi i a l/L)$ gives
$$
  \mathbb E\,\mathbf1_{x,y\in F}\exp(2\pi i a(l(x)-l(y))/L)
                   \longrightarrow C p_F .
$$
The frequency is nonresonant there by irrationality of $\gamma$. The trivial character gives (4). Finite Fourier inversion gives $C p_F$ at residue zero plus $(1-C)p_F^2/L$ at each residue, as claimed.

In an escaping component every meeting of the two trajectories has the same signed lag, since a second distinct lag would force a repeated state. The lag is precisely $l(x)-l(y)$ in the relative shortcut clocks of [CLOCKS §1](../landing/CLOCKS.md). The singleton occurs by the deadline except on the negligible set of §3. CLOCKS (3) for the vector indexed by l gives mass tending to $Cp_F$ at exact zero. For completeness we specify how the remaining continuous law follows from the same proof.

In the replacement of [CLOCKS §2](../landing/CLOCKS.md) take both membership marks and the two real observations $(l-n/\mu)/\sqrt n$. For tests bounded by one and Lipschitz in the real observations, the model positions w give these observations as $\gamma w+O_{\Pr}(\sqrt\kappa)+o_{\Pr}(1)$ on members. This follows from its cut at $N=\lfloor\kappa n\rfloor$ and tightness of the remaining relative clocks there. The bin replacement preserves the entire clock, and each model integer for a fixed selected grade has mass function bounded by a constant times the uniform law on that octave. Hence removal of this error is valid in the successive limits there. With the positions retained as weights, [FLIPS §7](../landing/FLIPS.md) gives membership factor $p_F$ on the equal stratum and $p_F^2$ on the distinct stratum. Indeed that argument approximates an integrable density of distinct positions by boxes in $L^1$, which also works after multiplication by the bounded continuous test. On the equal stratum it uses just the one-arm mean. The distinct stratum has an absolutely continuous law in the two coordinates. Thus the limiting mass at zero of the scaled difference is exactly $C p_F$. All of this mass was already accounted for by exact equality. The probability of a nonzero lag of size $o(\sqrt n)$ therefore vanishes, by first bounding the scaled absolute lag by a fixed positive number and then decreasing it to zero. This proves the claim for one escape. Finite truncation from §3 completes the proof.

## 5. Recovering period information without seeing the vertices

Let $s_h=\lim_n\Pr(h\in\mathcal L_n)$ for fixed $h\ge0$. Let $r_h$ denote the limiting probability that h is the smallest nonnegative lag present. The lag law gives, with $P_j=\sum_{L_F=j}p_F$ and $B_j=\sum_{L_F=j}p_F^2$ summing over cycle components,
$$
 \begin{aligned}
 s_h-s_1&=C\sum_{j\mid h}P_j  &&(h\ge1),\\
 r_h&=(1-C)\sum_{j>h}B_j/j &&(h\ge1).
 \end{aligned}                                                    \tag{5}
$$
Here the sums omit any escaping component. The first line uses the absence of a positive fixed point. Thus $C=s_0-s_1$, $p=(s_2-s_1)/C$, and $B_2=p^2$. More generally successive divisor subtraction in the first line recovers $P_j$, and $j(r_{j-1}-r_j)/(1-C)$ gives $B_j$ for every $j\ge2$. A strict inequality $B_j<P_j^2$ detects more than one cycle of length j. None of these limits has a computable error bound here.

The open issue for (1) is to exclude a positive density of finite meetings with a gap of at least two to all synchronous dates. The precritical coupling explains C. It supplies no upper estimate forcing the remaining collision mass into the two terminal phases. [Replay](check_lags.py) compares exact finite lags against a direct search on small examples and checks the limiting coefficient algebra on synthetic mixtures. These checks do not test any analytic limit.

[I]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
