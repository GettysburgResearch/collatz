# Normal integral bounds for the middle-third toggle

**PROPOSED, with a finite integer enclosure.** This appendix proves the numerical inequalities used in [Window (4)](WINDOW.md). Run [check_window.py](check_window.py) with Python 3.10+ and assertions enabled. No simulation or orbit classification enters the check.

## 1. A density and two constants

Fix the scaled bit $z\in[1/3,2/3]$, put $\rho=\mu z$, $v=z-\rho$ and $c^2=v/[4(1-\rho)(1-z)]$. The distinct-position part of $(-Z,-Z')$ is the free standard bivariate normal law of correlation $\rho$ multiplied by
$$
                   e(u-u')=\operatorname{erf}(c|u-u'|).           \tag{1}
$$
Indeed in [Single (9)](../flip_audit/SINGLE.md) rescale to terminal variance one. The free difference at time z given the terminal difference d is normal of mean $vd/(1-\rho)$ and variance $2v(1-z)/(1-\rho)$. Subtracting the probability of opposite signs from the probability of equal signs gives (1) by reflection. The remaining mass lies on the diagonal. All unindexed values below average over z uniformly.

Write $U=(1-\rho)/2,\ a=\sqrt{v/(1-\rho)},\ d=\sqrt{v/2}$. The constants of Window are the z averages of
$$
\begin{aligned}
 I_*(z)&=\frac2\pi\left[(1-\rho)(\arcsin a+a\sqrt{1-a^2})
                    +\rho\arcsin d-d\sqrt{1-d^2}\right],\\
 K(z)&=\frac1\pi\left[\rho(\arcsin a-\arcsin d)-Ua\sqrt{1-a^2}
                               +d\sqrt{1-d^2}\right].             \tag{2}
\end{aligned}
$$
To check, write $u=A+D,u'=A-D$ under the free law. The independent coordinates D,A have variances U,$1-U$. Averaging over the sign of A gives for squared positive-part difference and positive-part product respectively
$$
             2D^2-(D^2-A^2)_+,\qquad (A^2-D^2)_+/2 .
$$
Both use the off-diagonal factor (1), since the difference vanishes at equality and K explicitly excludes it. Standardize the coordinates and use first-quadrant polar angle $\theta$ from the D axis. Radial averaging $R^2\operatorname{erf}(hR)$ at $h=2c\sqrt U\cos\theta$ gives $3g-g^3$, $g=h/\sqrt{1/2+h^2}$, by integration by parts against $R e^{-R^2/2}$. For $x=\sin\theta$ the antiderivatives of $(3g-g^3)d\theta$ and $x^2(3g-g^3)d\theta$ are
$$
 2\arcsin(ax)+\frac{a(1-a^2)x}{\sqrt{1-a^2x^2}},\qquad
 \arcsin(ax)-\frac{ax(1-x^2)}{\sqrt{1-a^2x^2}} .
$$
Split at $x=\sqrt U$, where $a x=d$, to obtain (2). The script bounds these integrals by ranges on 2048 equal z cells, giving
$$
                        I_*<.472,\qquad K>.06 .
$$

## 2. Two one-variable bounds

For $w>0$ let $D\sim N((1-\rho)w,s^2)$ with $s=\sqrt{1-\rho^2}$. This is now the **full** free difference conditional on $u=w$. Then
$$
 P_z=\mathbb E e(D),\qquad
 M_z=\mathbb E[(w-D)_+e(D)]
    =\rho wP_z-(1+\rho)P_z'+J,\qquad
 J=\mathbb E[(D-w)_+e(D)] .                                     \tag{3}
$$
Here $P_z'$ differentiates in w. The identity follows by Gaussian integration by parts. Write $\alpha^2=v/[2(2-v)]$, $\beta^2=(1-z)/[(1+\rho)(2-v)]$. Differentiating the folded error function in (3) and completing the square gives
$$
 P_z'=\frac{2\alpha}{\sqrt\pi}e^{-\alpha^2w^2}\operatorname{erf}(\beta w).
$$
For the unfolded function the expectation is $\mathbb E\operatorname{erf}(cD)=\operatorname{erf}(\alpha w)$ by normal convolution.

Set $C(x,s)=s\phi(x/s)-x\overline\Phi(x/s)$ for standard normal density $\phi$. This is the expected positive part of a normal with mean $-x$ and standard deviation s. Write $x=(1-\rho)w$, $y=\rho w$, $h=7/5$, $B=C(y,s)$. Concavity of the error function on the positive half-line gives
$$
\begin{aligned}
 P_z &\ge \operatorname{erf}(\alpha w)+\frac{2\operatorname{erf}(ch)}h
                   [C(x,s)-C(x+h,s)],\\
 J &\le B\operatorname{erf}\big(c[x+s^2\overline\Phi(y/s)/B]\big). \tag{4}
\end{aligned}
$$
For the first line add twice the negative-side correction, bounding $\operatorname{erf}(cu)$ below by $\operatorname{erf}(ch)\min(u/h,1)$ on $u\ge0$. For the second line use Jensen with weight $(D-w)_+/B$. In this weighted law the mean of D is the bracket by integration by parts.

## 3. Enclosing the whole continuum of losses

For a candidate loss $\delta$ as in Window (3), write
$$
                 F=\delta[2M-(P-I_*)(2w-\delta)] .
$$
By (3) the coefficient of $P_z$ inside the averaged bracket is $\delta-2(1-\rho)w\le0$. Thus replace $P_z$ by its **same lower bound** in both places, use a lower bound for $P_z'$ and an upper bound for J. An upper bound for $M_z$ alone need not follow from this substitution.

The computation uses 128 z cells and w cells of width $1/384$ from $2/3$ to 4. In (4) the difference of C terms decreases in x and increases in s, as is immediate from the derivatives $-\overline\Phi(x/s),\phi(x/s)$ of C. The Jensen bound increases in B even holding the other arguments fixed, by concavity and $\operatorname{erf}(0)=0$. This justifies the directed substitutions in the script. After z averaging let A denote the lower replacement for $P-I_*$ and m the upper replacement for M with reduced P. Use the lower w endpoint in $2m-A(2w-\delta)$ if $A\ge0$, the upper otherwise.

* For $2\le w\le4,\ L\ge2$ the check gives $A>0$ and $A(2w-\delta)-2m>1/5$ even with $\delta$ as large as $\min(w,4(w-2))$.
* For $w\ge4$ one has $P_z\ge\operatorname{erf}(4\min_z\alpha)$ and $M_z\le\rho w P_z+.4$ by (3). Therefore $(P-I_*)-2M/w\ge (1-\mu)\operatorname{erf}(4\min_z\alpha)-.472-.8/4>1/50$. Here $\alpha$ is smallest at $z=1/3$. In both ranges $F\le-\delta w/50$ when $L\ge2$.
* For $6/5\le L\le 2$ and speed bound 3.82, or $2/3\le L\le2$ and speed bound 1, take L cells of width $1/120$. Bound the full interval of $\delta$ in Window (3) on each w and L rectangle. The quadratic $\delta[2m-A(2w-\delta)]$ with the directed w endpoint has its maximum at an endpoint in $\delta$. For $A\ge0$ it is convex. For $A<0$ and $m\ge0$ it is increasing through $\delta\le w$ with w taken at its upper endpoint. The script checks $m\ge0$ in this case. Multiply the maximum by the directed bound for $\phi(w)$ according to its sign, sum the cell integrals and discard the nonpositive tail beyond 4. In both cases the resulting upper integral is below $-1/2000$ for every L cell.

The replay uses integers scaled by $9\cdot10^6\cdot2^{22}$ with outward division and square roots. It bounds $\mu$ by integer powers, $\pi$ by Machin's formula and the alternating arctangent series, and arcsines by 40 positive terms and a geometric remainder. The normal table propagates density at grid spacing $1/16384$ from zero by the ratio $\exp(-(2i+1)/(2\cdot16384^2))$ bounded by its linear and quadratic truncations. Left and right sums bound the tail from $1/2$ at zero. Monotonicity suffices between grid points. The calculation certifies the inequalities for this kernel only. Transfer to ordinary launches uses the separate analytic inputs in Window.
