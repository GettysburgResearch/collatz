# One Fourier cutoff separates escape from the cycle question

**PROPOSED, SOURCE-QUALIFIED.** Use [Law](LAW.md) with [its arithmetic input][erase]. Let $t=2n+1,\ q=n+1,\ N=2^t,\ b=3^q,\ R=N/b$, and keep the $A_n$ words first reaching centered height one at time t. Write x for their positive launch representative as in Law. Put
$$
         Z_t=P_t(1)\log 2,\qquad
         P_t(1)=2^{-t}\binom tq .
$$
Thus $Z_t\asymp t^{-1/2}$. For each integer $1\le l\le N$ define the signed statistic
$$
       S_t(l)=-\frac{2\pi}{N Z_t}
          \sum_{a=1}^{l-1}(1-a/l)\sum_w\sin(2\pi a x(w)/N).
$$
Let $p_E$ and $p_C$ be the natural densities of positive escapes and of inputs eventually on nontrivial cycles. As in [Split](../records/SPLIT.md) the natural means use [PR 248, Renewal (2)][renew]. We obtain
$$
       \boxed{\displaystyle
       S_t(3^q)\longrightarrow 2\mu(1-p_E),\qquad
       S_t(3^q)-S_t(N)\longrightarrow 2\mu p_C .}                \tag{1}
$$
The specified cutoff is a single rational power scale. A limsup reaching $2\mu$ in the first formula would exclude escape. Showing the difference tends to zero on a subsequence would exclude all other cycles. No bound doing either is established here.

## 1. The narrow region at the lower end

For the plus rule the contribution from $J<t$ in Law, divided by $Z_t$, separates as follows. Escape contributes $2\mu p_E$ with $x/R\to\infty$ in mass. The nontrivial cycles contribute $2\mu p_C$ with $x/R\to0$ in mass. For the minus rule the corresponding contribution is $2\mu$ with $(N-x)/R\to\infty$ in mass. All assertions refer to the signed launch of that rule. In each case the other endpoint is exponentially far away relative to the contributing launch.

To check these claims, keep a fixed terminal y and $\epsilon\sqrt t\le k\le A\sqrt t$ as in Law §3. The final state is $T_\pm^{s_k}y$ with $s_k\ge k$. In the plus rule a trajectory with no repetitions has uniformly bounded multiplicative correction by [Split §3](../records/SPLIT.md). Thus on escape $x/R$ tends to infinity uniformly over this range at fixed y. On a nontrivial cycle the final state stays bounded for this y while the positive correction grows exponentially in $s_k$ by multiplying full laps. Hence $x/R\to0$. For the minus rule, $T_-^t(N-x)\le(N-x)/R$. On a nonrepeating orbit its left side tends to infinity. On a cycle the multiplicative correction is a product with a fixed factor strictly below one on each full lap, so $(N-x)/R$ tends to infinity in that case too. The contributions of successful plus terminals vanish. The summable bounds and the fixed-y kernel calculation of Law give the stated masses by [Flux §4](../records/FLUX.md) applied separately to the invariant colors.

The large launch contribution in Law §2 lies beyond any constant multiple of R for both signs. Its normalized value is $1-\mu$ on each side. It follows, for example, that
$$
     \lim_t\frac1{Z_t}\sum_{x(w)<R/t}1/x(w)=2\mu p_C.             \tag{2}
$$
For the moving threshold $R/t$ use the exponential growth of the cyclic correction through at least $\epsilon\sqrt t$ terminal steps. Every such word already certifies a nontrivial cycle by the elementary argument of Split §1. There is no such finite guarantee for escape.

## 2. Evaluation of the triangular weights

For $0<x<N$, geometric summation gives the exact identity
$$
    F_l(x)=\frac{2\pi}N\sum_{a=1}^{l-1}(1-a/l)\sin(2\pi ax/N)
       =\frac{\pi}N\cot(\pi x/N)
            -\frac{\pi\sin(2\pi l x/N)}{2Nl\sin^2(\pi x/N)} .
$$
At $l=N$ the second term vanishes. The cotangent differs from $1/x-1/(N-x)$ after the indicated rescaling by $O(1/N)$, so the total normalized error is $O(1/t)$ by $A_n/N=P_t(1)/t$. Law (2) gives $S_t(N)\to2\mu p$.

At $l=b$ let $r=\min(x,N-x)$. We have $|F_b(x)|\ll\min(1/R,1/r)$ and the error from the cotangent kernel is $O(R/r^2)$ by the exact formula. Thus only mass with $r/R$ tending to zero is lost relative to the full signed statistic. More explicitly, on $r\le\epsilon R$ bound the truncated kernel by $C\epsilon/r$. On $r\ge A R$ bound the difference by $C/(A r)$. The middle band has normalized mass tending to zero by §1. Both endpoint masses are bounded, the only small-side mass removed is the **positive-launch cycle mass**, and it has a negative sign in $S_t(N)$. Send $\epsilon$ to zero and A to infinity. Adding $2\mu p_C$ to $2\mu p$ gives (1).

## 3. A positive formula for the same cycle mass

The proof also gives
$$
       \lim_t\frac1{Z_t}\sum_w\frac1{x(w)}
            \left(\frac{\sin(\pi x(w)/R)}{\pi x(w)/R}\right)^2
                               =2\mu p_C.
$$
This follows directly by continuity at zero and decay at infinity. Bounding an unsigned character sum at a single multiple of $3^q$ would not by itself justify the required bound on this positive kernel.

[erase]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/ERASE.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
