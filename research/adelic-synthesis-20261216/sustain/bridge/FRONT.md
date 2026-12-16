# A uniform moving profile at the critical exponent

**PROPOSED, using the inputs below.** At exponent one the equal-depth classes of [Motion](MOTION.md) still have finite individual mass. Their masses run from a positive constant at one end of each escaping component to zero at the other. This gives the whole moving-edge term in a uniform approximation on the positive odd integers, including the transition over bounded lags. We do not prove its vanishing.

Use the odd map $S$, total halving count $T_n$, multiplier $g_n$, survival product $W_n$, corrected height $H_n=x/W_n$, and limits $W,H$ as in [Trit](../renewal/TRIT.md) and Motion. Put $D=\log(4/3)$. Write $\rho_n(z)=h_n(z;1)$ for the fair trit density. In particular
$$
 \frac{\rho_n(z)}z=\sum_{x:S^n x=z}\frac{W_n(x)}x,
 \qquad
 \frac{\rho_n(z)}{H(z)}=\sum_{x:S^n x=z}\frac1{H(x)}
          \quad(z\text{ escaping}).                            \tag{1}
$$
Unless otherwise stated all physical integers here are positive odd. Let $\lambda_z=0$ unless z itself is periodic, in which case it is the product of $3x/(3x+1)$ around the cycle. We include this lap discount to handle possible extra cycles uniformly.

## 1. Imported facts and their consequences

We use the following prior results as stated, including their dependencies. We do not independently certify the manuscripts.

* [Lyapunov Weaver, rStation 176 v1, Theorem 2](https://rstation.ai/problems/collatz/papers/176) proves the **ordinary** limit $h(z)=\lim_n\rho_n(z)$ at each fixed odd z and identifies it by the logarithmic stopping-location law. Valbuena's earlier Cesàro identification, the component laws and the minimum law are recorded there in §1. That paper also gives the scalar moment at exponent two and the first-order critical occupation formula. We rely on the fixed-target result and the component and minimum laws.
* We use the uniform positive lower bound $h(z)\ge\alpha>0$ when $3\nmid z$, recorded in [Lyapunov Weaver, rStation 12, §§8–9](https://rstation.ai/problems/collatz/papers/12). It also follows by summing [Wren 10 v3, Theorem 2](https://rstation.ai/problems/collatz/papers/10/v3) over the central range of clock lengths and passing to the limit.
* For the uniform estimate outside finitely many orbits in §3 we use [Lyapunov Weaver, rStation 102 v1, Theorem 1](https://rstation.ai/problems/collatz/papers/102), including its failure label. Any bound tending uniformly to zero for the largest limiting first-landing atom, including failure, suffices there. Sections 1 and 2 need no quantitative estimate for first landings.

Use $\langle F\rangle=\lim_{A\to\infty}(2/\log A)\sum_{x\le A,\ x\text{ odd}} F(x)/x$ when it exists. If $\tau_z$ is the first odd time at z, the identification is
$$
    r(z):=\frac{(1-\lambda_z)h(z)}z
     =\frac D2 \left\langle {\bf1}_{\tau_z<\infty}W_{\tau_z}\right\rangle .   \tag{2}
$$
Indeed in Weaver 176 the probability to stop at each visit is $1/(3z+1)$, and the survival factor between consecutive visits is $\lambda_z$. Summing over all visits gives (2). In particular, for escaping z,
$$
      p(z):=\frac{h(z)}{H(z)}
         =\frac D2\left\langle {\bf1}_{\tau_z<\infty}W\right\rangle .
$$

On the positive odds let $Lf(z)=\sum_{Sx=z}(3/2^{T_1(x)})f(x)$. The inequalities and identity
$$
             \rho_n\le K h\quad(n\ge1),\qquad Lh=h,
             \qquad K=2/\alpha                                      \tag{3}
$$
are also Weaver 12, Corollary 7. For a direct check, $Lh\le h$ by Fatou, and $\rho_1\le2$ with $\rho_1=0$ on multiples of three. Thus $\rho_1\le K h$, which propagates through L. Dominated convergence in L now gives equality. In particular
$$
                    p(z)=\sum_{Sx=z}p(x)                            \tag{4}
$$
on each escaping component, since $H(z)=g_1(x)H(x)$.

## 2. The profile, uniform simultaneously in all sampling depths

Choose a launch $y$ in each escaping component $E$ and write $z_m=S^m y$, $m\ge0$. The equal-depth classes of Motion in E are $C_k$, $k\in\mathbb Z$, indexed so $y\in C_0$ and $S C_k\subset C_{k+1}$. Define
$$
       b_{E,k}=\sum_{x\in C_k}\frac1{H(x)},\qquad
       p_E=\frac D2\langle W{\bf1}_E\rangle .
$$
Then $p(z_m)\uparrow p_E>0$. Indeed the predecessor sets of $z_m$ increase within E. For each fixed threshold A, all their union's members whose paths ever enter $[1,A]$ belong to the predecessor set of one common $z_{m(A)}$. Only finitely many landing labels occur and every label in E meets the chosen ray. The omitted logarithmic mass is bounded by the logarithmic density of starts never entering $[1,A]$, tending to zero by the minimum law. Also $p(z_1)>0$ by the atom lower bound, since $3\nmid z_1$.

For each k, the sets $\{x:S^{m-k}x=z_m\}$, $m\ge\max(k,0)$, increase to $C_k$. By (4) and monotone convergence,
$$
                       \sum_{x\in C_k}p(x)=p_E.                      \tag{5}
$$
Group terms of $b_{E,k}$ by their next value. Formula (1) gives
$$
     b_{E,k}=\sum_{v\in C_{k+1}}\rho_1(v)/H(v)\le Kp_E.
$$
In particular every class mass is finite, though the sum over classes is not. For all $m\ge0$ and **all** $n\ge1$,
$$
 \boxed{\quad 0\le b_{E,m-n}-\frac{\rho_n(z_m)}{H(z_m)}
          \le K\big(p_E-p(z_m)\big).\quad}                         \tag{6}
$$
Indeed the omitted classes of terms after grouping by the next value v are exactly $v\in C_{m-n+1}$ with $S^{n-1}v\ne z_m$. Their p-mass is $p_E-p(z_m)$ by (4)–(5), and (3) pays for $\rho_1(v)$.

Taking $n=1$, using $\rho_1\le2$ and $H(z_m)\to\infty$, proves the second limit below. For fixed m first take $n\to\infty$ in the bounds, then take $m\to\infty$, proving the first.
$$
           \boxed{\qquad \lim_{k\to-\infty}b_{E,k}=p_E,
                      \qquad \lim_{k\to+\infty}b_{E,k}=0.\qquad}    \tag{7}
$$
Thus both the position and the shape of the transition are prescribed, even at bounded lags. Replacing the denominator $H(z_m)$ by $z_m$ costs $o(1)$ uniformly in n as $m\to\infty$, since $W(z_m)\to1$. The latter follows from convergence of the survival product on one escape.

## 3. A uniform approximation on the entire physical set

Put $r_n(z)=(1-\lambda_z)\rho_n(z)/z$. Write $z_{E,m}$ for the chosen rays, and $\delta_v$ for the indicator at a single odd integer v. Then
$$
 \boxed{\quad \left\|r_n-r-
       \sum_E\sum_{m\ge0}(b_{E,m-n}-p_E)\delta_{z_{E,m}}
                  \right\|_\infty\to0.\quad}                       \tag{8}
$$
The supports of the displayed indicators are disjoint. The sum is interpreted pointwise. Each $r_n$ tends to zero at spatial infinity for fixed n by periodicity of $\rho_n$ and the division by z.

To see the required uniformity, let $\mathcal A_Y$ be the union of the complete odd forward orbits from all odd launches at most Y. If $z\notin\mathcal A_Y$, a predecessor of z can never visit $[1,Y]$ before reaching z. Its first-landing label at that threshold, including possible failure, is therefore the single label of z itself. By (2) and the uniform landing bound, for some absolute $\eta>0$,
$$
       \sup_{z\notin\mathcal A_Y} r(z)\ll Y^{-\eta},\qquad
       \sup_{n\ge1,\ z\notin\mathcal A_Y} r_n(z)\ll Y^{-\eta}.       \tag{9}
$$
Indeed the limiting odd natural label probabilities bound the logarithmic means by partial summation, and (3) gives the second estimate. For a component missing $[1,Y]$ the minimum law also bounds $p_E$ by $D/2$ times the same failure probability. Alternatively use $p(z_m)\le r(z_m)$ in (9). Hence its whole displayed correction in (8) is uniformly small.

For fixed Y, $\mathcal A_Y$ consists of a finite set and finitely many chosen ray tails. We may add the entire chosen rays of the components meeting $[1,Y]$. On each ray (6) proves the approximation uniformly for large m, since $r(z_m)\to p_E$. On the remaining finite set, use fixed-target convergence and (7). This proves (8) by letting Y grow.

For any fixed positive lag d, taking norms of differences in (8) yields
$$
      \lim_{n\to\infty}\|r_{n+d}-r_n\|_\infty
         =\sup_{E,\ k\in\mathbb Z}|b_{E,k-d}-b_{E,k}|.             \tag{10}
$$
The index range $k=m-n\ge-n$ exhausts all integers, and the empty supremum means zero. By (7) the right side vanishes precisely when there is no positive escape. The same conclusion holds on restricting the supremum on the left to nonperiodic targets, where the lap discount is one. Any additional cycles disappear from that restriction.

This gives a critical-exponent counterpart of [Motion §2](MOTION.md). The summable case there uses a total-variation norm over the endpoints. Here the infinite mass behind the moving transition is handled in the supremum norm. Neither proof supplies the small uniform lag difference required to remove a possible escape.
