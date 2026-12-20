# A uniform upper bound up to 1.2 arrival standard deviations early

**PROPOSED.** Use the positive shortcut $T(2v)=v,\ T(2v+1)=3v+2$. For $X$ uniform on the integers in $[2^n,2^{n+1})$, let $X'$ toggle one independently uniform bit from $[n/3,2n/3)$, numbering from zero. Write $Q_t$ for the number of odd departures before date t and use the [Shortfall §5](../response/SPECTRUM.md) statistic with **raw** second moment in the denominator,
$$
 V_t=(t-2Q_t)_+,\qquad
 I_n(t)=\frac{\mathbb E[(V_t(X)-V_t(X'))^2]}{2\mathbb E[V_t(X)^2]}.
$$
Set
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad b=\gamma/(2\mu),
 \quad k=\lfloor n/\mu\rfloor,\quad j=k-\lfloor n^{2/3}\rfloor,
 \quad L_t=\frac{k-t}{b\sqrt k}.
$$
Positive L means an **earlier** observation. Let p be the natural density of reaching 1, $q=1-p$, and $\overline\Phi$ the standard normal upper tail.

## 1. Two opposite signs on the same octave

Under the written inputs in §2, for the actual integer dates, with uniform $o(1)$,
$$
\begin{array}{ll}
 I_n(t)-I_n(j)\le -\dfrac{q}{1000}\overline\Phi(L_t)+o(1)
            & (j\le t\le k,\quad L_t\ge 6/5),\\[4pt]
 I_n(t)-I_n(j)\ge \dfrac{3pq}{100}+o(1)
            & (0\le L_t\le p/20).
\end{array}                                                       \tag{1}
$$
In the first line one can replace the tail factor by 1 for $6/5\le L_t\le 2$. If every orbit is bounded, the same upper bounds hold starting at $L_t=2/3$. No escape speed assumption is used for the $6/5$ cutoff.

Thus the proposed nonincrease through date k holds up to $k-(6/5)b\sqrt k$. Every counterexample forces a **strict dip followed by a rise above the initial value** on this final scale. For instance at $t=k-\lceil(3/2)b\sqrt k\rceil$ even a subsequential lower bound $I_n(t)\ge I_n(j)-o(1)$ would imply Collatz. The opposite sign is the useful one at k. Neither sufficient bound is proved. If every launch reaches one, $I_n(t)-I_n(j)=o(1)$ uniformly throughout $[j,k]$.

The upper bound uses the allowable range of losses on one trajectory and the paired law at the earlier date. In particular an escaping component can gain altitude quickly, then slow down arbitrarily. The calculation keeps the probability of **equal** positions in the coupled limit.

## 2. Profiles allowed by an ordinary trajectory

Use [Shortfall §§1,2,5](../response/SPECTRUM.md) and the sources there, in particular [Window (4)–(7) and §5](../flip_audit/WINDOW.md), [Single §§2–4](../flip_audit/SINGLE.md) and [Uniform (1)](../response/UNIFORM.md), as in [PR 248 at 0c42c2a](https://github.com/GettysburgResearch/collatz/tree/0c42c2a4bb18fbc5a1ec7d61919f593be9763edb/research/complexity-20261220). These analytic inputs await review. Define a component by eventual meeting allowing different dates. Write $p_C$ for its natural density and
$$
 H_C=\frac{1-\gamma m/P}{\mu}
$$
on a cycle of period P with m odd departures, and $H_C=0$ on escape. The inputs give $\sum p_C=1$, each $p_C>0$, $H_C=1$ on success and $0<H_C<1/1600$ on every other cycle.

Choose one $y_C$ per component. Interpolate $Q_u$ linearly in real $u\ge0$ and set
$$
 B_{n,C}(s)=\frac{2Q_{b\sqrt k\,s}(y_C)-b\sqrt k\,s}{\sqrt k},
 \qquad s\ge0 .
$$
Along any subsequence pass to a further common subsequence with $B_{n,C}\to B_C$ locally uniformly for every C. The functions vanish at zero and are b-Lipschitz. For cycles $B_C(s)=(1-H_C)s$. For escape $s\le B_C(s)\le bs$. Indeed distinctness gives log correction $O(\log(u+2))$ by summing reciprocal states. Thus $\gamma Q_u-u=\log_2 T^{\lfloor u\rfloor}y_C+O_C(\log(u+2))\ge -O_C(\log(u+2))$, and $b(2/\gamma-1)=1$. Compare [Signed law §2](../signed/LAW.md).

Let $(Z,Z')$ have the standard-marginal paired limit in Shortfall §5. Use component labels of law $(p_C)$ independent of the positions on each arm. Conditional on the positions, use the same label on the diagonal and independent labels elsewhere. This is the component version of that section's calculation, first for finite sets of labels and then by omitted mass. Set $w=(-Z)_+$, $w'=(-Z')_+$. If $L_t\to L\ge0$ finite, the joint limits on the two arms for $V_j/\sqrt k,V_t/\sqrt k$ are given by
$$
    w,\qquad Y_L=\big[w-B_C((w-L)_+)\big]_+ .                    \tag{2}
$$
To verify this use the terminal date S at the fixed large floor in Shortfall §2. Outside an arbitrarily small exceptional cost, $(S-k)/(b\sqrt k)$ and $(2Q_S-S)/\sqrt k$ agree up to $o_{\Pr}(1)$ with the same normal proxy there. Until S the centered changes after j are $o_{\Pr}(\sqrt k)$ uniformly by Window (7). Beyond S replace the count on the remaining steps by the count from $y_C$. Two fixed members of C have counts differing by $O(1)$ at equal times by aligning their tails. The bound is uniform on the finite endpoint list at fixed floor. Now use the Lipschitz bound before removing the floor error. When $L_t\to+\infty$ with $t\ge j$, the limit is just w. Uniform moments permit taking second moments throughout. The argument works jointly for any finite list of dates. Denominators stay positive since $\mathbb E Y_L^2\ge p/2>0$.

Write $\Delta=w-Y_L$. The success component has $\Delta=0$. On every other component
$$
 (1599/1600)(w-L)_+\le\Delta\le\min(w,3.82(w-L)_+).               \tag{3}
$$
For cycles replace 3.82 by 1. Also $Y_0=H_C w$ and $0\le Y_L-Y_0\le L$.

## 3. Keeping the coincident part of a toggle

Put $I_*=1-2\mathbb E[ww']$, the limiting value at j. At each $w>0$ let
$$
 P(w)=\Pr(Z\ne Z'\mid -Z=w),\qquad
 M(w)=\mathbb E[w'1_{\{Z\ne Z'\}}\mid -Z=w],\qquad
 K=\mathbb E[ww'1_{\{Z\ne Z'\}}].
$$
For any allowed profile write $I(L)=1-\mathbb E[Y_LY_L']/\mathbb E Y_L^2$. Expanding, with $r=1-I_*$, gives
$$
 (I(L)-I_*)\mathbb E Y_L^2
 =2\mathbb E[\Delta(w'-r w)]+r\mathbb E\Delta^2-\mathbb E[\Delta\Delta'].
$$
On the diagonal $\Delta=\Delta'$. Elsewhere $\Delta\Delta'\ge0$. The conditional mean of $w'$ is $(1-P)w+M$. Since the first label has the same law given both positions, we obtain
$$
 (I(L)-I_*)\mathbb E Y_L^2
 \ \le\ \mathbb E\{\Delta[2M(w)-(P(w)-I_*)(2w-\Delta)]\}.        \tag{4}
$$
The integrand is set to zero for $w=0$. In particular the bound applies separately to each possible first label.

The [normal integral estimate](NORMAL.md) gives $I_*<.472,\ K>.06$ and bounds the right side **per failure label** for every measurable choice satisfying (3). From the applicable cutoff to $L=2$ it is at most $-1/2000$. For $L\ge2$ the bracket is at most $-w/50$ on $w>L$. Then use $\mathbb E[w(w-L)_+]=\overline\Phi(L)$. Since $\mathbb E Y_L^2\le1/2$, these imply the first line of (1).

For the other direction, Shortfall (8) gives
$$
 (I(0)-I_*)\mathbb E Y_0^2
    = K\operatorname{Var}(H_C)\ge Kpq(1599/1600)^2.
$$
As L increases from zero, $\mathbb E Y_L^2\ge\mathbb E Y_0^2$ and the cross moment exceeds its value at zero by at most $2q L/\sqrt{2\pi}$. Indeed $Y_L-Y_0\le L1_{\{\text{failure}\}}$, each partner is bounded by its w, and the first label is independent of both positions. Thus
$$
 (I(L)-I_*)\mathbb E Y_L^2\ge
 q\big[.06p(1599/1600)^2-.8L\big].
$$
For $L\le p/20$ this exceeds $.015pq$ when $q>0$. Success everywhere gives (2) with $Y_L=w$. These arguments prove (1) for every extracted limit. Any violation of uniformity would give a violating subsequence, using compactness of the extended interval $[0,\infty]$ and §2.

**Open step.** All inequalities here allow a failure component. Proving that ordinary counts cannot make this dip and rise still needs information beyond (2)–(3). In particular a numerical dip at finite n gives no guarantee of a genuine gap at the limit.
