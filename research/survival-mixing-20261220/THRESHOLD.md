# An exact joining threshold on ordinary integers, even after selecting a target

**PROPOSED.** We adapt [PR 248, Reference][ref], [Single §§2–3][single] and [Renewal §§3,6][renew]. They are written inputs with their stated dependencies, including the rational Subspace Theorem in Reference. In particular this is source-qualified, with no independent formal verification. The two moving slopes here have one common binary input. We need neither the geometric estimate for a delayed bit flip nor a multivariate Brownian web theorem.

## 1. Result

Use $T(x)=(3^e x+e)/2$, $e=x\bmod2$, and $Q_j(x)$ the count of odd departures before date $j$. Put
$$
             \gamma=\log_2 3,\qquad \rho=1-\gamma/2,\qquad L=n/\rho .
$$
Draw an ordinary $X$ uniformly on $[2^n,2^{n+1})$. Fix $b\ge1$ and let $m=\tau_b(X)$ denote the first visit, possibly infinite. At an actual visit set
$$
                    a(X)=3^{Q_m(X)}2^{-m} X \in(0,b].
$$
For fixed $x\ge0$, take integers $d\ge0$ with $d/\sqrt L\to x$, any real $0\le v\le1$, and $Y=3^d X-\lfloor3^d v\rfloor+c$ with $c$ an integer satisfying $\log(2+|c|)=o(\sqrt n)$. Define a match by
$$
                  T^mY=b,\qquad Q_m(Y)+d=Q_m(X).                 \tag{1}
$$
We can require that the first visit from $Y$ be exactly $m$ as well. With $H(x)=2\Phi(-\sqrt2\,x)$, for continuous $g$ on $[0,b]$ and bounded Riemann integrable $w$ on $[1,2]$,
$$
 \mathbb E\,1_{m<\infty}g(a(X))w(X/2^n)
               \big(1_{\rm match}-H(x)\big)\longrightarrow0.        \tag{2}
$$
All claims involving $a$ or a match use zero contribution on a miss. The result holds along every sequence of the indicated parameters.

There is a joint version. For finitely many such launches the probability factor for **all** matches is $H(\max_i x_i)$. Thus on hits of any fixed target of positive density, the pattern of matches on any fixed scaled mesh converges in law to the initial segment cut out by a *single* random threshold $|N(0,1/2)|$. Conditioning can also use any fixed nonnegative continuous weight as in (2) with positive limiting mass. This includes visits to 4, equivalently arrivals at the usual cycle from off the cycle except for the finite starts already on it. Equality in (1) is a simultaneous clock and state test. In particular (2) says much more than agreement about eventual convergence.

We give the joint assertion for the same $v$ with different $c$ and $d$. The proof also allows separate $v_i$ by the positive-time comparison below. It concerns fixed finite lists. [Fibres](FIBRES.md) integrates it over a growing list without assuming uniform simultaneous success.

## 2. How to compare the moving slopes

At a fixed deterministic date $t=\lfloor(1-\kappa)L\rfloor$, $0<\kappa<1/2$, consider the adjusted scaled grades
$$
            U_i={d_i+Q_t(Y_i)-t/2\over \sqrt L},
            \qquad Y_i=3^{d_i}X+b_i,
$$
including $Y_0=X,d_0=b_0=0$. Here $\log(2+|b_i|)=O(\sqrt n)$. The following facts hold.

* Their joint law is within $o(1)$ in bounded-Lipschitz distance of the same experiment on a common Haar binary input. The approximation holds in **mean conditional distance** over cells of $X$ of length $\lfloor2^{(1-\kappa)n-n^{2/3}}\rfloor$, apart from a negligible last cell.
* At the cut, every actual state is within $n^B$ of $3^{d_i+Q_t(Y_i)}2^{-t}X$ with arbitrarily small limiting probability of failure on choosing $B$ large. Before the cut no arm has reached $b$, with probability tending to one.

Here are the details of the extension needed from [Reference §§2–6][ref]. Use its time parameter in units of $n$. On the first short interval, the whole vector is read from the low $h$ bits of the base $X$, since all slopes are odd integers. Those bits are asymptotically uniform on any sample interval of exponentially greater length. For one arm the initial scaling offset $b_i$ is propagated to $3^{Q_u}2^{-u}b_i$, exponentially small at any fixed positive first cut $u/n$ by the fair binomial bound. Its ordinary additive intercept is polynomial with high probability by the square root contraction. These facts apply also to the Haar experiment. Until that first cut the original numbers stay large by the lower bound of half the previous number at every step, taking the cut below $n/2$.

At any later positive cut $u$ with prospective unadjusted grade $k$, the prospective integer can be taken to be
$$
                        \lfloor3^{k+d_i}2^{-u}X\rfloor
$$
with polynomial residual. This is literally **one** prospective family in Reference (5)–(7) with grades in an enlarged compact range on the scaled axis. The offset has already been absorbed at the first cut. Thus its joint records are the same single-slope records used there. For the time-zero part of their independence argument one uses inward intervals missing time zero, as in Reference §4. Inward approximation and subdivision to prove independence for adjacent pieces work as in Reference §4. For the inward comparison from zero, the initial offset is again exponentially suppressed by the first deleted interval of fixed positive duration. The unadjusted grade change on the deleted piece has the fair marginal bound and the initial adjusted grade includes the deterministic shift. A first piece has continuous marginal normal limits by uniform low bits, with mean shifted by $d_i/\sqrt L$ in adjusted coordinates. No assertion of independence between arms on that piece is needed.

The simultaneous polynomial residual and near-order bounds are those of Reference §3 on the common family after the first cut. Hence the same subsequence, rational bracketing and tightness argument of §§4–5 applies, including arbitrary translations of the sample interval under the strict slack condition. In applying the bracketing, the incoming grades at a positive cut have continuous marginal limits and are independent of the next limiting map, as there. Until $t$, the predicted sizes on the full octave after the first cut are at least $2^{\kappa n-O_{\Pr}(\sqrt n)}$ by tightness, so the polynomial residuals suffice. Finally apply §6 by freezing just before the cut. On each cell the comparison for the earlier date has strict slack. Tightness for the full sample bounds the averaged cost of the frozen piece and proves the claimed conditional comparison. In this step we compare counts, not equality events.

## 3. A tie in the limiting experiment

Extract any subsequence on which the joint cut vector converges in distribution. The same limit applies on the long tape. Its marginals are translated normals. In the limit the vector is ordered by the initial scaled grades. Indeed each pair starts with that order and at its first tie the log size of its displacement is $O(n^{2/3})$ with high probability. The birth offsets have log size $O(\sqrt n)$. The proof is the stopping-prefix argument of [Collisions §3](COLLISIONS.md), using [Pair (P)][pair] after a tie. More explicitly the pair joins within $n^{5/6}$ more steps with probability tending to one, extending the tape if necessary. During that delay the maximum grade change relative to the common drift is $o_{\Pr}(\sqrt n)$ by a maximal fair-walk estimate at the stop. Equal initial scaled grades thus stay together in the limit, also by Pair (P) directly.

For the two extremes the difference divided by $\sqrt L$ at time $t$ has limiting law of a Brownian motion of variance rate $1/2$ started at $\max_i x_i$ and stopped upon hitting zero, read at time $1-\kappa$. Indeed up to the first tie (6) of Collisions gives half-speed simple walk, and after the tie the scaled difference is negligible as just proved. This follows by the walk invariance principle and continuity of the first hitting operation for a Brownian path starting above zero, with starting value zero covered by Pair (P). Therefore the probability that **all** entries of the limiting vector coincide is
$$
                     H\big(\max_i x_i/\sqrt{1-\kappa}\big).        \tag{3}
$$
This uses only the extremes and order. Weak convergence to this law alone would not prove (1).

## 4. Exact replacement at the cut

For a fixed large compact range partition the scaled grade axis into bins of width at most $\xi$, with a fixed representative integer grade $k$ in each occupied bin. Exceptional probability from the compact truncation can be made arbitrarily small. For each arm selected into this bin replace its state at time $t$ by
$$
                      Z_k=\lfloor 3^k2^{-t} X\rfloor
$$
and start the replacement with adjusted grade $k$. Except on a set of limiting upper probability $O(\xi/\sqrt\kappa)$ per arm plus the earlier truncations, this preserves the entire future **including adjusted grades** from time $t+\lfloor\kappa n/3\rfloor$ onwards. We may redraw $X$ uniformly in the same cell for the representative, independently of the actual grades.

Here is the justification following [Single §3][single]. In one bin let $l$ be the smallest included integer grade and set $Z=\lfloor3^l2^{-t}X\rfloor$. The real number being rounded ranges over length $2^{\kappa n+O(\sqrt n)}$ on the octave. Over a single cell the variation is $O(2^{O(\sqrt n)-n^{2/3}})=o(1)$. All candidates for the bin over the whole cell including polynomial perturbations have form
$$
          3^j Z+c',\qquad 0\le j\le \xi\sqrt L+2,\quad
          \log(2+|c'|)=O_B(\xi\sqrt n+\log n),
$$
with adjusted starting grade $l+j$. This is because replacing the anchor by its real value costs at most one before multiplication and variation inside the cell. Each actual candidate and each representative is large enough to stay above $b$ for the next $h=\lfloor\kappa n/3\rfloor$ steps by the elementary halving bound.

For this entire family [Single (7)][single] applies on a uniform $h$-bit anchor. It gives probability $O_B(\xi/\sqrt\kappa)+o(1)$ of failing to join in both state and grade by $h$. The actual unconditioned anchor modulo $2^h$ is asymptotically uniform by its real range and $3^l2^{-t}=o(1)$, by comparison with rounding a continuous uniform sample. A cell in which the candidates fail this joining test is bad for every anchor in the cell. Consequently this unconditioned bound controls the fraction of bad cells for each fixed bin. Since all bin boundaries have zero limiting marginal mass, §2 lets us charge the bad cells with the limiting probabilities of the selected bins, whose sum is at most one per arm. There is no factor equal to the number of bins. Equivalently, after discarding the stated errors one can sample the joint bins from the limiting law independently of $X$, and compute the replacements on this independent $X$. Resampling within a cell changes the factor $w$ negligibly in mean. This argument uses a finite list of bins at fixed $\kappa,\xi$ before taking limits.

For the first arm, a first visit from the representative at date $s$ now means a first visit from $X$ at $m=t+s$. In that case
$$
                 a(X)=a(Z_k)\,{3^k2^{-t} X\over Z_k}
                     =a(Z_k)+o(1).                               \tag{4}
$$
With cell resampling the numerator uses the original $X$, and the same estimate holds by the cell variation. Formula (4) is why the gap weight can be retained, even though the true grade need not equal the representative grade.

The function $1_{\tau_b<\infty}g(a)$ has an ordinary mean $p_g$. For a nonperiodic $b$ this is [PR 246, Diagonal (6)–(7)][diag] using a circle longer than the bounded correction range. In fact
$$
              p_g={1\over\nu}\int {g(b-B)\over b-B}
                           \,d\mathcal F^b(B),\quad
                       \nu=\rho\log 2 .                            \tag{5}
$$
For periodic $b$ split by the off-cycle predecessor of the first entry on the cycle. Each such predecessor is nonperiodic, and the remaining fixed path to the first visit to $b$ multiplies the gap by a fixed constant. The finite starts on the cycle are negligible. Also $a$ at a first hit is bounded below by a positive constant depending on $b$, by the simple-path correction bound there. The expectation of the replaced first-arm weight in any fixed bin is
$p_g\int_1^2w(u)\,du+o(1)$ by ordinary density, since $Z_k$ is the rounded linear image of the octave at scale $2^{\kappa n+O(\sqrt n)}$, with mesh tending to zero. First take step functions for $w$ and then use Riemann approximation.

## 5. Excluding late accidental matches

If all arm bins agree they have the same representative. Hence on a hit they really match. For the converse, even when a first hit from a second launch is not required, its first visit to $b$ can precede the match by only $O_b(1)$ on a first-arm hit. Indeed at a match the second gap equals $a(X)Y/(3^d X)$, bounded below by (4) and the first-hit lower bound, or directly by the simple-path bound. On a periodic target each additional lap multiplies the gap by a fixed factor strictly below one. A nonperiodic target has just one visit.

Under the independent bin draw each representative has ordinary first-visit clock concentration on hits, by [Renewal §3.1][renew]. Explicitly for any $\delta>0$ outside unconditional probability $\delta+o(1)$ on each arm its subsequent first-hit time, when finite, is
$$
        {n-t+\gamma k\over \rho}+O_\delta(\sqrt{\kappa n}).
$$
Indeed the real range is a single octave up to rounding. At most two usual dyadic octaves cover it at bounded density cost. The constants are independent of the fixed bin and of $\kappa$ for sufficiently large $n$ in this order of limits. We weight the estimates by the independent bin probabilities. Therefore a match on all arms requires representative grades within $O_\delta(\sqrt{\kappa n})+O_b(1)$ of each other.

First take $n$ large along the subsequence, then let $\xi$ decrease to zero at fixed $\kappa$. The lower estimate uses the whole diagonal mass (3). The upper estimate adds at most the probability that the limiting extreme grade gap is positive and at most $O_\delta(\sqrt\kappa)$ on the scaled axis, plus the clock error. This probability vanishes as $\kappa\downarrow0$ since the positive part of the stopped normal law has bounded density for $1-\kappa\ge1/2$, by reflection. Then send $\delta$ to zero and remove the arbitrarily small range and residual tails. These bounds first apply to nonnegative weights. The bin-independent expectation from (4)–(5) gives (2), and linearity handles signed weights. The estimates hold on every subsequence. Inclusion-exclusion on finite lists proves the asserted threshold law.

[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/logspace_audit/PAIR.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
