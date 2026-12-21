# Reconstructing cycle frequencies from normalized sensitivity alone

**PROPOSED.** Keep the shortcut, octave, one-bit toggle, notation and analytic dependencies of [Window](WINDOW.md). This extends its comparison uniformly through **all** dates after k. In particular the values obtained at integer multiples of the arrival standard deviation after k determine the escape density and the mass at every cycle frequency. This avoids taking arbitrarily high moments as in [Shortfall §4](../response/SPECTRUM.md). It is an identifiability statement. Extracting small Gaussian tails from finite data could be very ill-conditioned.

## 1. A uniform approximation at every later date

Group the positive scales $g=H_C$ by value, writing $p_g$ for the total mass at g. Put $p_1=p$, and use scale zero on escapes. For $a\ge0$ define
$$
 R_a(g,w)=\begin{cases}
      g(w-\lambda_g a)_+,\quad \lambda_g=(1-g)/g &g>0,\\
      0 &g=0 .
 \end{cases}
$$
Use $W_n=V_j(X)/\sqrt k$, $G=H_{C(X)}$. For every fixed finite $r\ge1$ we claim
$$
 \left\|\sup_{t\ge k}\left|V_t(X)/\sqrt k-
             R_{(t-k)/(b\sqrt k)}(G,W_n)\right|\right\|_r \to 0. \tag{1}
$$
At the fixed floor endpoint y at date S in Window §2, for all $u\ge0$ simultaneously,
$$
  2Q_u(y)-u=(1-G)u/b+O_y(1)
$$
on cycles and their basins. On escapes use the lower bound $u/b-O_y(1)$ by [Two counts (4)](../response/TWO_COUNTS.md), since the states are distinct and above 4096. For dates $k\le t\le S$ the centered count agrees with its value at j up to $o_{\Pr}(\sqrt k)$ uniformly. Here $W_n=o_{\Pr}(1)$ on $S\ge k$. At $t\ge\max(k,S)$ apply the displayed bound from y with $u=t-S$, using
$$
       \frac{2Q_S-S}{\sqrt k}=\frac{S-k}{b\sqrt k}+o_{\Pr}(1)
                             =\frac{2Q_j-j}{\sqrt k}+o_{\Pr}(1).
$$
The resulting error after positive part is uniform even in unbounded t. Remove the fixed floor exceptional cost as in Window. For moments, [Record (2)](RECORD.md) bounds the full supremum of $V_t$ by $1+\max_{s\le k}V_s$. Now [Uniform (1)](../response/UNIFORM.md) gives bounded higher moments after division by $\sqrt k$.

Write $J(a)=1-\mathbb E[R_a(G,w)R_a(G',w')]/\mathbb E[R_a(G,w)^2]$ under the limiting labels and positions of Window §2. Extend $R_\infty=1_{\{g=1\}}w$. Then
$$
             \sup_{t\ge k}\big|I_n(t)-J((t-k)/(b\sqrt k))\big|\to0.
                                                                    \tag{2}
$$
Indeed along a sequence of scaled dates tending to any finite a use (1), the joint label and position law, and continuity. At infinity the nontrivial terms vanish since $\lambda_g>1599$ for $0<g<1$ and $W_n$ has bounded higher moments. Every limiting denominator is at least $p/2$. The same argument makes J continuous including infinity. Compactness proves (2).

In particular $J(\infty)=I_*+2K(1-p)$, with $I_*,K$ from [Normal](NORMAL.md). This value can be read from **any** sequence $t-k\gg\sqrt k$ with $(t-k)/\sqrt k\to\infty$. By Shortfall (8),
$$
     J(\infty)-J(0)=2K\left[\frac{(\mathbb E G)^2}{\mathbb E G^2}-p\right].
$$
This is positive exactly when a nontrivial positive cycle exists, since $\mathbb E G^2\le\mathbb E G$ and every cycle has positive mass. In the remaining case J is constant on the entire late half-line, even allowing escapes.

## 2. Reading off the next positive scale

There are finitely many distinct scales above any fixed positive threshold. Indeed $g$ is the average per-step log correction on its cycle divided by $\mu$, so a large g bounds the minimum integer on the cycle from above. Thus one can list all positive scales in strictly decreasing order, possibly tending to zero.

Read p from $J(\infty)$ and suppose a finite initial segment F of the positive scales, including 1, and their masses are known. Write $J_F$ for the same formula keeping only the scales in F and assigning all remaining mass to zero. If any positive scales remain, let h be the largest of them. We claim
$$
 J_F(a)-J(a)\ \sim\
 \frac{4p_h h}{p}\left(\sum_{g\in F}p_g g
         \ \mathbb E_z[(\mu z-\lambda_g/\lambda_h)_+]\right)
                              \overline\Phi(\lambda_h a)
                           \qquad (a\to\infty),                    \tag{3}
$$
where z is uniform on $[1/3,2/3]$. The coefficient is positive from the term $g=1$. Hence equality at arbitrarily large integer a finishes the list. Otherwise $-2a^{-2}\log(J_F(a)-J(a))\to\lambda_h^2$, and (3) then recovers $p_h$. Iteration determines every group with positive mass. The remaining mass at zero is the escape density. Distinct cycles of the same frequency stay grouped.

For the proof write $u=\lambda_h a$. The added second moment is at most $\mathbb E[(w-u)_+^2]=O(\overline\Phi(u)/u^2)$ by a Gaussian tail integral. The paired product with both arms added has the same bound by Cauchy–Schwarz. A product with one known and one added arm only occurs off the diagonal. For $r\ge0$ fixed the required asymptotic is
$$
 \frac{\mathbb E[(w-r u)_+(w'-u)_+1_{\{Z\ne Z'\}}]}
                 {\overline\Phi(u)}
         \ \longrightarrow\ \mathbb E_z[(\mu z-r)_+].            \tag{4}
$$
Indeed use [Normal (1)](NORMAL.md) and set $-Z'=u+s/u$, $s>0$. The free conditional partner is $\mu z(u+s/u)+\sqrt{1-\mu^2z^2}\,N$ with N standard normal. Its positive part above $r u$, divided by u, tends to $(\mu z-r)_+$. The error-function factor tends to 1. Multiplying by $s$ and the rescaled normal density gives an integrable majorant $C s(1+s+|N|)e^{-s}$ against $ds$ and the normal probability of N, since $\overline\Phi(u)\sim\phi(u)/u$. This proves (4).

Apply (4) for the added scale h. Every smaller fixed scale contributes $o(\overline\Phi(u))$ by its strictly larger argument. The sum over possibly infinitely many of them has the same order by domination using (4) at $r=0$ and summable masses. There are two orientations of the mixed product and the limiting denominator is $p/2$. The second moment error above is negligible, proving (3).
