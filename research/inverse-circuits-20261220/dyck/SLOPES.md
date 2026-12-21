# Reading the possible cycle ratios from the launch sizes

**PROPOSED, SOURCE-QUALIFIED.** Use [Law](LAW.md), [Cutoff](CUTOFF.md), and their dependencies. The nearest concurrent result is [PR 252, Catalan §4][other] at 9f4a4f3f3b1e560f7570bc8e2db848f40727fbfb. That note obtains a Rayleigh distribution on **record levels** at a fixed barrier and a comparison of endpoint measures. We instead vary the height and read the real scale of the **launch**, without requiring knowledge of its endpoint. A component of equal-time ratios may contain several cycles, which this measurement groups together.

## 1. A discrete Laplace transform

Use the plus rule. For a primitive nontrivial positive cycle C let $P_C$ be its period, $q_C$ its number of odd departures, $d_C$ its basin density and
$$
                    a_C=\frac{P_C-\gamma q_C}{2q_C-P_C}.
$$
Both numerator and denominator are strictly positive. Over a full lap,
$$
        P_C-\gamma q_C=
                  \sum_{v\in C,\ v\ {\rm odd}}\log_2(1+1/(3v))>0 .
$$
Since all states are at least 3, $P_C\le q_C\log_2(10/3)<2q_C$. Each basin has positive density by [Flux](../records/FLUX.md). The family is countable.

Use $t=2n+1,h=1,q=n+1,R=2^t/3^q$, the positive representatives x of Law and $Z_t=P_t(1)\log 2$ from Cutoff. For every fixed $v>0$, the following limit exists,
$$
       \boxed{\displaystyle
       U(v)=\lim_{t\ {\rm odd}\to\infty}\frac1{2\mu Z_t}
          \sum_{x(w)\le R\,2^{-\sqrt{2vt}}}\frac1{x(w)}
                   =\sum_C d_C\exp(-v/a_C^2).}                   \tag{1}
$$
The right limit $U(0+)$ equals the total density in other cycles. For sufficiently large t each contributing word certifies a nontrivial cycle by [Split §1](../records/SPLIT.md). No knowledge of the primitive period enters the left side.

To prove (1), take a fixed terminal y leading into C, and write $s_k$ for the first date its centered count reaches k. Periodicity after the initial transient gives
$$
          s_k=\frac{P_C}{2q_C-P_C}k+O_y(1),\qquad
             Q_{s_k}(y)=\frac{q_C}{2q_C-P_C}k+O_y(1).
$$
Indeed on the full future the centered count differs from the positive linear function of that slope by a bounded amount. The incoming record of length $t-s_k$ uses $q-Q_{s_k}(y)$ odd departures, so Flux (6) gives
$$
                 \log_2(R/x)=s_k-\gamma Q_{s_k}(y)
                                      -\log_2 y+O(1)=a_C k+O_y(1).
                                                                    \tag{2}
$$
In Law §3 at height one the conditional weight in $u=k/\sqrt t$ is $u e^{-u^2/2}du$, after normalizing the contribution of this fixed terminal by its limiting mass. This follows by dividing the difference of the two Gaussian terms by $1/\sqrt t$ as in that proof. Its upper probability above $\sqrt{2v}/a_C$ is $\exp(-v/a_C^2)$. The threshold is a continuity point and all error and tail bounds in that proof are summable over y after restricting to the central k range. The primitive components contribute $\sum_{y\ {\rm in}\ C\ {\rm basin}}H(y)=c d_C$ with the sum over terminals only. The other contributions vanish by Cutoff §1. This proves (1).

## 2. What information is determined

There are only finitely many C with $a_C\ge\epsilon$ for each $\epsilon>0$. In fact, if $M_C$ is the smallest state of C, then
$$
       a_C\le\frac1{3M_C(\log 2)(2-\log_2(10/3))}.               \tag{3}
$$
Use the lap identity, $\log(1+u)\le u$, and the lower bound on the denominator just given. The minima are distinct positive integers. In particular, if U is nonzero, the largest value $a_*$ occurs and
$$
 \lim_{v\to\infty}\frac{-\log U(v)}{v}=a_*^{-2},\qquad
 \lim_{v\to\infty}e^{v/a_*^2}U(v)=\sum_{a_C=a_*}d_C .
$$
Subtract this term and repeat. This uniquely determines every ratio
$$
                    q_C/P_C=(1+a_C)/(\gamma+2a_C)
$$
and the total basin density at that ratio. The recovery statement assumes the exact limiting function. It is not a stable numerical inversion from finitely many layers. The total mass and the largest possible slope parameter after checking convergence through M are bounded separately. For instance, (3) alone gives
$$
    U(v)\le \exp\!\left(-[3(M+1)(\log 2)(2-\log_2(10/3))]^2 v\right).
$$
This bound is positive at every finite M and v.

## 3. No height-one special case in the mechanism

For compatible heights $h/\sqrt t\to b$ with $0<b<\infty$, normalize the same filtered sum by $2c G(h/\sqrt t)$, using Law's notation. For a fixed cyclic terminal the conditional density of $k/\sqrt t$ now tends to
$$
         \frac{\exp(-(u-b)^2/2)-\exp(-(u+b)^2/2)}
              {\sqrt{2\pi}\,[2\Phi(b)-1]} \,du,\qquad u>0 .
$$
Use $R=2^t/3^{(t+h)/2}$. The same formula (2) for the real scale holds and the limit is the sum of the corresponding upper probabilities above $\sqrt{2v}/a_C$ times $d_C$. The signed difference of the two Gaussians comes from absorption at the barrier. It cannot be replaced by a single free Gaussian at these heights.

[other]: https://github.com/GettysburgResearch/collatz/blob/9f4a4f3f3b1e560f7570bc8e2db848f40727fbfb/research/survival-mixing-20261220/CATALAN.md
