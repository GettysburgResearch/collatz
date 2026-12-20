# Sharp ordinary tails and what the remaining time can change

**PROPOSED, SOURCE-QUALIFIED.** Use the shortcut, uniform input X in $[2^n,2^{n+1})$ and the last record $(J,Y)$ for $11/20,L=2$ in [Flux](FLUX.md). The dependencies are [Tilt](TILT.md), [Octaves](OCTAVES.md), [Concentration](CONCENTRATION.md) and, for the very largest deviations, [Pressure](PRESSURE.md). All use the translated comparison from [PR 248, Renewal §7][renew].

## 1. Full moderate deviations for the time before the terminal

Let $T_0=n/\mu+m$ be an integer, $m/\sqrt n\to\infty$ and $m=o(n)$, where $\gamma=\log_2 3,\ \mu=1-\gamma/2$. Rounding a proposed date up is harmless. Put
$$
 p_t=(1-n/t)/\gamma,\quad f_n(t)=t I(p_t),\quad
 I(p)=p\log(2p)+(1-p)\log(2(1-p)),\quad s_*=\gamma/(2\mu^{3/2}).
$$
Then
$$
     \log\Pr(J\ge T_0)\sim-f_n(T_0)
                       \sim-\frac{m^2}{2s_*^2 n}.               \tag{1}
$$
If additionally $m\le n^{1-\epsilon}$ for any fixed $0<\epsilon<1/2$, we have the relative asymptotic
$$
 \boxed{\displaystyle
 \Pr(J\ge T_0)\sim
   \frac{s_*\sqrt n}{m\sqrt{2\pi}}\,\exp(-f_n(T_0)).}             \tag{2}
$$
Moreover the law of Y conditional on this rare event still converges in total variation to $H(y)/c$ on $\mathcal T=\mathcal B\cup\mathcal U$, $c=\mu\log 2$. Use the full function f in (2). The quadratic approximation in its exponent need not have vanishing absolute error.

All J events are finite ordinary computations. Running up to $\lceil(n+1)/\log_2(1/\kappa)\rceil$ suffices by Flux (5), whether or not the orbit ever hits 1. In particular (2) has no unknown factor involving successful inputs.

## 2. Summing the relative local estimates

Assume $m\le n^{1-\epsilon}$. Discard terminal values $\log_2 y>n^{1-\epsilon/2}$ by Flux (3) and Octaves (1), and times $t>n/\mu+2n^{1-\epsilon/2}$ by Concentration (2). Their total cost is at most $C\exp(-c_1n^{1-\epsilon})$, negligible on the scale of (2) since $f_n(T_0)=O(n^{1-2\epsilon})$. In the remaining range every contributing grade j in Octaves (4) has $|j-t/2|\ll n^{1-\epsilon/2}$. Use Tilt (1), for example with $\eta=\epsilon/3$.

Define
$$
                   k(t)=\frac{\exp(-f_n(t))}
                                {\sqrt{2\pi t p_t(1-p_t)}} .
$$
Uniformly in the retained range, at each t and y there are only boundedly many relevant grades and all have $j\ge t p_t-O(1)$ by the support of the real correction. By monotonicity of the binomial weights above the middle and Stirling, each has $K_t(j)\ll k(t)$. Thus the probability contribution at t and y is $O(k(t)/y)$. The constants are uniform in y. For any **fixed** y all these grades differ from $tp_t$ by a bounded amount depending on y and $K_t(j)=(1+o_y(1))k(t)$ since $p_t\to1/2$. With $g(z)=2^z1_{[0,1)}(z)$, Octaves (4) and Tilt (1) give, at this fixed terminal,
$$
 \Pr(J=t,Y=y)=\frac{k(t)}y\left[
        \int \sum_{j\in\mathbb Z}
            g(t-n+\log_2 y+r-\gamma j)\,d\nu_y(r)+o_y(1)\right].  \tag{3}
$$
The sums in j are locally finite and only relevant grades occur for large n. The norm in Tilt suffices since the test has uniformly bounded variation on the correction interval.

We record the endpoint Laplace estimate. Let $r_0=f'_n(T_0)$. Direct differentiation gives
$$
   f_n'(t)=I(p_t)+(1/\gamma-p_t)I'(p_t),\qquad
   f_n''(t)=t(p_t')^2 I''(p_t),\qquad
   r_0\sim 4\mu^3m/(\gamma^2 n).
$$
Consequently $r_0\to0$, $nr_0^2\to\infty$. On $0\le t-T_0\le C_2/r_0$ for fixed $C_2$ the ratio $k(t)/k(T_0)$ is $(1+o(1))\exp(-r_0(t-T_0))$ by Taylor's theorem, since $f_n''=O(1/n)$ there. On the entire retained range it is at most a constant times that exponential by convexity. Thus the sum of k over this range is asymptotic to $k(T_0)/r_0$.

The periodization of g in (3) has period $\gamma$, mean $1/(\gamma\log 2)$ and is bounded and piecewise continuous. Its average over consecutive integral times tends to that mean uniformly in the translate, by irrational rotation as in Octaves §2. On each fixed small subinterval of the scaled time $r_0(t-T_0)$ the number of terms tends to infinity. Approximate the exponential weight by step functions there and then discard the exponentially small scaled tail. It follows that the sum of (3), divided by $k(T_0)/r_0$, tends to $H(y)/(\gamma\log 2)$. This argument includes nonunits with zero limit. The uniform $O(k(t)/y)$ bound and Flux (3) allow summation over **all** terminals, and give the asserted total variation convergence. Equation (1) of Flux gives the constant $c/(\gamma\log 2)=\mu/\gamma$. Substitution of $r_0$ proves (2).

For (1), on $m\le n^{3/4}$ take logarithms of (2), where $\log(m/\sqrt n)=o(m^2/n)$. On $m>n^{3/4}$ apply Pressure §3. The two statements cover arbitrary sequences, without a regularity condition on m.

## 3. The true first hit

Always $\tau(X)\ge J$. For the same power range as (2), a version of the exact relative asymptotic **with $\tau$ replacing J for every such power range** is equivalent to
$$
 \forall\delta>0\quad
            \tau(x)=O_\delta((1+\log x)^{1+\delta})
                             \quad\text{for every }x.            \tag{4}
$$
In particular the implication from (4) to the relative asymptotic does not presume that every terminal has short time compared with the reciprocal slope $1/r_0$.

Here are the details. If (4) holds then for every $0<\beta<1$ the V of [Deadlines](DEADLINES.md) satisfies $V(u)\ll_\beta\exp(-c_\beta u^\beta)$. Conversely, upper bounds of this form on V imply (4) by the individual argument in Deadlines §3. If the proposed relative asymptotic holds for $\tau$, apply it at $m\sim n^\alpha$ for each $1/2<\alpha<1$. The lower inequality of Deadlines (3) yields $V(2n^\alpha)\ll\exp(-c_\alpha n^{2\alpha-1})$. Rounding and monotonicity give every $\beta<1$ since $(2\alpha-1)/\alpha\uparrow1$. This proves necessity.

For sufficiency let $b_n=\lfloor n^{\epsilon/2}\rfloor$. If $\tau(Y)\le b_n$, then $\tau(X)\ge T_0$ implies $J\ge T_0-b_n$, whose probability is asymptotic to (2) since $r_0 b_n=o(1)$ and $b_n=o(m)$. Terminals with $\tau(y)>m/2$ have probability $O(\exp(-c_\beta m^\beta))$ by Octaves (1), Flux §3 and the size implication of (4). This includes multiples of three by the size bound. Choose $\beta<1$ sufficiently close to 1 that $m^{2-\beta}/n=o(1)$ uniformly in the power range. That probability is negligible relative to (2).

For each intermediate terminal with $u=\tau(y)\in(b_n,m/2]$ use (3)'s **uniform upper bound** in the proof, now with start time $T_0-u$. We have already discarded the large y and large J tail as in §2. The sum in t costs at most
$$
           \frac{C}{y}\frac{k(T_0)}{r_0}\,\exp(r_0 u)
$$
by convexity, since $f_n'(T_0-u)\gg r_0$. Meanwhile
$\sum_{y\in\mathcal T:\,\tau(y)\ge u}1/y\ll\exp(-c_\beta u^\beta)$ by (4) and Flux (3), with a changed constant for integer rounding. We have $r_0 u=o(u^\beta)$ uniformly here by the choice of $\beta$. The sum over all these intermediate u is therefore $o(k(T_0)/r_0)$. The lower bound follows from $\tau(X)\ge J$, proving sufficiency.

The comparison does not establish (4). In particular the clock law (2) counts trajectories headed into a hypothetical failed component with the same normalization as every other trajectory.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
