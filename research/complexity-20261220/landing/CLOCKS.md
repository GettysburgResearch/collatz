# Reading a first-arrival clock, down to its parity

**PROPOSED, source-qualified.** This extends [BINARY](BINARY.md) and [FLIPS](FLIPS.md) using the proposed inputs there. For the character result we also extend the band argument of [PR 230, SPECTRUM][S] and [ANGLES][A]. We use the ordinary density and tightness inputs of [PHASE §§1–4](../orbit/PHASE.md). All statements concern one ordinary random integer and queries to its bits.

## 1. Clocks and results

Choose a fixed class C of natural density $p>0$ from the following.

* Integers reaching a fixed target y under $T(2v)=v,\ T(2v+1)=3v+2$. Write $l(x)$ for the number of steps to the first arrival and $g(x)$ for the number of odd departures up to that arrival. This includes $y=1$ under the cited inputs, whether or not every integer reaches 1.
* A single escaping component, if one exists. Fix reference z in it. For $T^t x=T^s z$ use $l=t-s$ and $g=Q_t(x)-Q_s(z)$, where $Q$ counts odd departures. The reference orbit has no repetition, so any two meetings give the same differences by advancing the earlier one to the later date.

Membership and both clocks propagate above a fixed cutoff. With $L=(l,g)$ we have
$$
              L(x)=(1,x\bmod2)+L(Tx) .
$$
The only possible exceptional edge is at the arrival target. Put $\gamma=\log_2 3$, $\mu=1-\gamma/2$ and $e(v)=\exp(2\pi i v)$.

On the octave $[2^n,2^{n+1})$ set $F_n=0$ off C. On C choose any of these tables.

1. A unit coordinate vector indexed by **either clock or the pair**. One may first map the chosen clock into bins of diameter $o(\sqrt n)$, using arbitrary partitions at each n.
2. The scalar $e(\alpha l+\beta g)$ with $\alpha,\beta\in[-1/2,1/2]$, possibly varying with n, such that for **each fixed** $j\in\mathbb Z$,
$$
                 \sqrt n\,\|(j+\alpha)\gamma+\beta\|_{\mathbb R/\mathbb Z}
                                    \longrightarrow\infty .       \tag{1}
$$

Every fixed nontrivial rational character is covered by irrationality of $\gamma$. Examples include $(-1)^l$, $(-1)^g$ and $(-1)^{l+g}$, the last for parity of the full unshortened path length along these edges. In case 1 one can also use the length $l+g$, with the same bin allowance.

**Theorem.** Choose a Walsh subset B with weight $\|\widehat F_n(B)\|^2$ divided by $\Pr(x\in C)$, **including** the empty set. The resulting random measures and degrees have the very same limit as in [BINARY §§1–4](BINARY.md). In particular, writing W for standard Brownian motion started at zero,
$$
 \begin{aligned}
      n^{-1}\sum_{i\in B}\delta_{i/n}&\Longrightarrow
             \tfrac12\mathbf 1_{\mathcal H}(z)\,dz,\\
      |B|/n&\Longrightarrow \tfrac12|\mathcal H|,\\
      \mathcal H&=\{z\in(0,1):W\text{ has a zero in }(1-z,1-\mu z)\}.
 \end{aligned}                                                     \tag{2}
$$
Thus the constant coefficient tends to zero. These conclusions still hold for an arrival deadline of $5n$, with missing labels set to zero and normalization using the probability of meeting that deadline. Indeed the changed probability is $o(1)$ by [PHASE (6)](../orbit/PHASE.md), and the total variation comparison of squared Walsh coefficients in BINARY §3 uses only the Hilbert norm.

**Query consequences.** Even given all but the highest $\lfloor\delta n\rfloor$ free bits, for any fixed $0<\delta<1$, each of the following requires $\Omega(n)$ expected probes on members of C, classically or with a quantum bit oracle.

* Predict $l$, $g$, or $l+g$ within any $o(\sqrt n)$ additive error with fixed positive conditional success.
* Predict the parity of any one of these with conditional success $1/2+\epsilon$ for fixed $\epsilon>0$.
* More generally, predict $L$ modulo a fixed sublattice of finite index m with conditional success $1/m+\epsilon$. This includes either clock alone modulo a fixed integer by taking the corresponding kernel.

For arrivals the conditioning can instead be on success by $5n$. Only success and the expected number of probes on the promised inputs matter. These statements address a different resource from the size of a list of likely values in [PHASE](../orbit/PHASE.md). Even the one-bit answer can require reading a positive fraction of the input. They do not measure parallel depth or arithmetic running time and do not prove that any orbit escapes.

## 2. What the terminal coupling must preserve

Use [FLIPS §§1–7](FLIPS.md) with r toggles at i and limiting scaled locations $z_a$. Write $E=\bigcup_a (\mu z_a,z_a)$ and $C(E)$ for its terminal Brownian equality probability. We prove the averaged absolute error conclusion of FLIPS (2) with the covariance and limiting constant there replaced by
$$
                 \mathbb E\langle F_n(x),F_n(x^I)\rangle
                            \quad\text{and}\quad p C(E).           \tag{3}
$$
For complex numbers use the first factor times the conjugate of the second. As in FLIPS it suffices to work along every retained sequence after removal of the exceptional locations.

At $N=\lfloor\kappa n\rfloor$ use the common x in the cut for both arms. For each model position w at time $1-\kappa$ use
$$
 q=\left\lfloor\frac{n-N}{2\mu}+\sqrt n\,w\right\rfloor,
 \quad t=\lfloor\log_2 x+\gamma q-N\rfloor+1,\quad
 v=\{\log_2 x+\gamma q\},\quad u=\lfloor2^{N-1+v}\rfloor .
$$
Here w is in the units of FLIPS §7, a Brownian motion of variance rate $1/(4\mu^3)$ after time rescaling. Use the membership of u and the **whole** clock $(t,q)+L(u)$ when present. The two model positions are independent of x and have the coupled law of FLIPS §7. We can replace the original tables in (3) by these model tables with $o(1)$ error for fixed sufficiently small $\kappa$.

Indeed the bin argument there preserves both clocks. In [COALESCENCE §2 (6)][C], use first grade $q_0$ and latest possible absolute time $t_0$ in the cell and grade bin. For the common integer anchor a, every candidate at grade q and time t has the form $2^{t_0-t}3^{q-q_0}a+c$. After $d=t_0-t$ steps its state is
$$
                 3^{q-q_0+Q_d(c)}a+T^dc .
$$
All arms are now at the same absolute time. The mixed-family join used there gives the same state **and** the same effective grade at a common further date, above the fixed cutoff throughout. This preserves the total pair $(t,q)+L(u)$, including the membership test, also for escapes. The join cost at bin width $\eta$ is $O(\eta/\sqrt\kappa)+o(1)$ per bin. As in FLIPS §7 we sum against the bin probabilities by mean conditional convergence on cells, then remove the bin width and range truncations. The argument applies uniformly to norm-bounded functions of these labels. Although the count comparison was conditional on the toggled digits, its model law is independent of their values. The model tables use the same x for both arms and the displacement no longer enters. Summing over those prescriptions returns the full uniform octave.

When the model positions coincide, the product in (3) is exactly the membership of u. Its mean tends to p uniformly in the fixed grade q used to read it. Indeed the distribution of $\{\log_2 x+\gamma q\}$ in the continuous octave is a rotation of a fixed bounded density of bounded variation. The natural mean gives the limit with this weight uniformly in rotations by partial summation. Replacing the continuous octave by the discrete one costs $O(2^{N-n})$ by counting interval boundaries. Thus the coincident part contributes the required mass as $\kappa\downarrow0$.

On distinct surviving positions, for case 1 use [PHASE (6)](../orbit/PHASE.md) at the remaining octave. The sampled integer u for each fixed grade has point weights $O(2^{-N})$ by the same interval calculation. Therefore, on membership, in the sense of tight errors after discarding nonmembers,
$$
 \begin{aligned}
      (q+g(u)-n/(2\mu))/\sqrt n &= w+O_{\Pr}(\sqrt\kappa)+o(1),\\
      (t+l(u)-n/\mu)/\sqrt n &=\gamma w+O_{\Pr}(\sqrt\kappa)+o(1).
 \end{aligned}
$$
The two-position law on the distinct stratum has a density converging in $L^1$ as $\kappa\downarrow0$, as in FLIPS §7. Thus the chance on that stratum of the two scaled positions differing by less than $a$ tends to zero in the successive limits $\kappa\downarrow0$, $a\downarrow0$. This proves (3) for case 1, including binning, since each clock tested has nonzero coefficient of w.

## 3. A rotation estimate for clock characters

For case 2 use $f(x)=\mathbf 1_C(x)e(\alpha l(x)+\beta g(x))$, interpreted as zero off C. Set
$$
    H(w)=e(-\alpha w)f(\lfloor2^w\rfloor),\quad
    H_M(v)=H(M+v)\quad(0\le v<1),\quad
    \theta=\alpha\gamma+\beta,\quad R_\theta h(v)=e(\theta)h(\{v+\gamma\}).
$$
We show, uniformly for bounded $\alpha,\beta$ as in §1, for every fixed $A\ge1$ and sufficiently large fixed dyadic $m_0$,
$$
 \limsup_{M\to\infty}
    \sum_{\substack{|j|\ge2^{m_0}\\\|j\gamma+\theta\|\le1/(A\sqrt M)}}
                |\widehat H_M(j)|^2\ \ll\ A^{-1}+m_0^{-c}           \tag{4}
$$
for some $c>0$. Here are the details of the extension of [SPECTRUM][S].

* For [ANGLES][A] replace the input $F(w)$ there first by $f(\lfloor2^w\rfloor)$. Every use of equality of labels in its local expansion and window bound follows from equality at the same date with equal odd counts. Indeed [PAIRS §1][P] uses precisely these counted joins, including in the definition of its h-bit classes. The mixed-family window bound also uses equal grades after a common initial block. The trajectories remain above the cutoff there. Thus the proof of both bounds in ANGLES (1) applies, with absolute constants independent of the character. To pass to H pull $e(-\alpha w)$ outside a band integral at w. Its variation across the kernel is $O(2^{-m})$, where m is the frequency annulus index. The outside factor is absorbed in the allowed bounded-variation weight. Both bounds persist. The top-annulus window averaging in SPECTRUM §4 works for the same reason, with an exponentially small additional variation.
* In the smoothed recurrence SPECTRUM (2), define $B_m$ with H. For each prescribed P and $w\ge m+2$ it becomes
$$
     B_m(w)=\tfrac12 B_m(w-1)+\tfrac12 e(\theta)B_m(w+\gamma-1)
                        +O_P((1+w-m)^{-P}).                       \tag{5}
$$
  Indeed $f(x)=e(\alpha+\beta(x\bmod2))f(Tx)$ above the cutoff. The even phase cancels, and at an odd step the second multiplier is $e(\alpha+\beta+\alpha(\gamma-1))$. The physical weight argument in SPECTRUM §1 still has variation and supremum $O(2^{m-w})$, including the smooth phase. In removing the trit condition one needs the comparison for $(Q_h,T^h)$, since the phase depends on both. This is the joint input in [PHASE §1](../orbit/PHASE.md), applied at the local subinterval lengths before partial summation as there. All current heights during this comparison are above the cutoff by the worst halving bound.
* In SPECTRUM §§1–2 the stopped walk now accumulates a factor $e(q\theta)$ at grade q. Its overshoot calculation and error bounds are unchanged because this factor has modulus one. Thus in its (4) replace every rotation R in $P_D$ by $R_\theta$, and form $G_m$ with the bands of H. The translation by D is still untwisted. The smooth annulus multipliers and Parseval bound in §1 there apply to the circle function $H_M$.
* In SPECTRUM §3 replace R by $R_\theta$ in **both** the short average and the reference operator. The correlation at separation k acquires just a unit factor. The comparisons of the two real coefficient lists, including cancellation of the near terms in its (7), are unchanged, and the estimates of the far terms use the absolute bounds in ANGLES. The common-height Parseval argument uses the same character at all intermediate heights, which is allowed even when it changes between applications. Consequently its (6) holds with the twisted average. Its §4 now tests $\|j\gamma+\theta\|$ since this is the phase distance in the geometric sum. Summing the dyadic bounds from $m_0$ gives (4), omitting the low frequencies altogether.

For $M=N-1$ and each fixed $\kappa>0$, (1) removes every fixed j from the near set in (4) as $n\to\infty$. Let $m_0$ grow after that limit. On an interval of q of length $a\sqrt n+O(1)$ for fixed $a>0$, the average of $R_\theta^q H_M$ tends to zero in circle $L^2$ in the successive limits $n\to\infty$, $\kappa\downarrow0$. Indeed outside the near set the multiplier is $O(A\sqrt\kappa/a)$, and inside it the limiting squared energy is $O(1/A)$ for arbitrary fixed A. The starting q of the interval is irrelevant.

The model reading in §2 is exactly
$$
              e(\alpha t+\beta q) f(u)
                =e(\alpha\log_2 x) (R_\theta^q H_M)(\{\log_2 x\}).
$$
On the distinct stratum approximate its limiting joint density in $L^1$ by finite linear combinations of bounded boxes as in FLIPS §7, then use convergence there to use the same boxes for small $\kappa$. Each coordinate average in a box is precisely a grade average as above up to two endpoint contributions of size $O(n^{-1/2})$. The common outside phase cancels. The passage from circle $L^2$ to the discrete octave costs only a fixed density factor and $O(2^{N-n})$ in squared norm, since all averaged profiles and their squared absolute values have variation $O(2^N)$ uniformly. Hence the distinct contribution vanishes. This proves (3) for case 2.

## 4. From the correlation to queries

Parseval gives $\sum_B\|\widehat F_n(B)\|^2=\Pr(x\in C)$. Toggling the bits in I multiplies coefficient B by $(-1)^{|I\cap B|}$. Consequently (3) gives (2) by exactly the weighted moment argument of [BINARY §§2–3](BINARY.md), with no subtraction of a mean.

For either case the squared projection onto polynomials of degree $o(n)$ in the high band alone tends to zero, allowing arbitrary dependence on all other bits. This follows from (2) because $|\mathcal H\cap[1-\delta,1]|>0$ almost surely. A t-query algorithm has output probabilities of degree at most $2t$ in the high band by the quantum polynomial method, or t classically. In case 1 take the vector of probabilities assigned to the possible bins. Its pointwise norm is at most one. Its inner product with $F_n$ averaged over x is the unconditional probability of membership and correct prediction. Cauchy–Schwarz against the indicated projection makes this $o(1)$ when $t=o(n)$. For additive tolerance $r_n=o(\sqrt n)$ use interval bins of width $b_n$ with $1+r_n\ll b_n=o(\sqrt n)$ and $r_n/b_n\to0$, with a common uniformly shifted boundary. Correct estimates coincide in bin with probability at least $1-r_n/b_n$ over the shift. Equivalently one can choose a deterministic shift attaining at least this fraction of the original success.

For case 2 the conditional correlation with the predicted character is $o(1)$ by the same argument with the expected predicted phase, which has modulus at most one. For a fixed quotient sum over its finitely many characters using orthogonality. This gives conditional success at most $1/m+o(1)$, including the parity claims. Finally, if the conditional expected number of probes were $o(n)$ along a subsequence, truncate after $o(n)$ probes with $o(1)$ conditional loss by Markov's inequality. Truncation defines bounded output probabilities on the entire cube, with no performance requirement off the promise. This proves the stated lower bounds.

## 5. Finite check

[check_clocks.py](check_clocks.py) constructs the pair of clocks for first arrival at 1 by $5n$ and the three parity tables. It checks the cut date, additive identities, Parseval normalization and two Walsh moments, including direct single and double flips through 12 free bits. The default depth is 11. Using `--depth 14` gives 9323 hits among 16384 inputs at the last octave and mean normalized degree 0.405135 on the pair table, 0.406361 on $(-1)^l$, 0.409992 on $(-1)^g$ and 0.412827 on $(-1)^{l+g}$. These finite means remain far from the limiting prediction of 0.235480. The check does not certify an asymptotic claim.

[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/PAIRS.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
