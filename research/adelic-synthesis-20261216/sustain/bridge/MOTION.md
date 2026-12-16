# How a nonzero limiting mass would have to move

**PROPOSED theorem.** The positive-integer masses of [Mass](../dual/MASS.md) have a complete limiting profile up to the motion of their atoms. Its classes, one bilateral shift for each escaping component, also describe the limiting magnifications of the stationary ternary law. This supplies a new variation test and an exact obstruction to proving it by simple pointwise monotonicity. We do not establish the required decay.

Use odd time $S(y)=(3y+1)/2^{v_2(3y+1)}$ on positive odd integers. For $u>1$ take $\sigma_u$, $\lambda=3^u/(2^u-1)$ and $h_q(z;u)=\lambda^q\sigma_u(z+3^q\mathbb Z_3)$ as in Mass. Write $H_q(y)=2^{T_q(y)}3^{-q}S^q y$, where $T_q$ is the total number of halvings. Define a positive summable vector
$$
             m_q(z)=h_q(z;u)/z^u\quad(z>0\text{ odd}).
$$
Its limiting total mass $M$ is the sum of $H(y)^{-u}$ over escaping odd $y$, where $H(y)=\lim_q H_q(y)$ is finite there by [Edge §2](../rigid/EDGE.md).

## 1. A countable class space with an invertible shift

Among escaping odd launches let $y\sim y'$ mean $S^k y=S^k y'$ for some **equal** depth $k$. Let $\mathcal C$ be the resulting classes. The induced map $U$ of $S$ on $\mathcal C$ is injective by definition, and it is also surjective. In fact $4y+1$ has the same next odd value as $y$, and iteration of this affine map cycles the three residues modulo three. Thus every class has a representative $z$ prime to three. It has an odd predecessor $(2^a z-1)/3$ by choosing $a\ge1$ with $2^a z\equiv1\pmod3$.

There are no periodic classes because a return would imply an eventually periodic orbit. Hence $\mathcal C$ is a disjoint union of bilateral shifts, one for each component under eventual meeting at possibly different depths. Put
$$
                 b_C=\sum_{y\in C}H(y)^{-u},
      \qquad \sum_{C\in\mathcal C}b_C=M .
$$
Every $b_C$ is positive. Within a class all corrected heights differ by powers of two: once two paths meet at equal depth, $H(y')/H(y)=2^{T_k(y')-T_k(y)}$ and this exponent is unchanged thereafter.

Choose one representative $y_C$ in each class. Then
$$
   \boxed{\quad
      \left\|m_q-\sum_C b_C\,\delta_{S^q y_C}\right\|_1\to0 .\quad} \tag{1}
$$
Indeed by [Mass (2)](../dual/MASS.md), $m_q$ is the sum of $H_q(y)^{-u}\delta_{S^q y}$ over all positive odd $y$. A nonescaping launch has weight tending to zero. An escaping launch eventually has the exact representative endpoint, and its weight tends to $H(y)^{-u}$. The individual norm errors are bounded by $2y^{-u}$, so the claim follows by summable domination. Distinct representatives in (1) always have distinct endpoints.

## 2. A variation criterion with no unknown classes in the finite test

For fixed $d\ge1$ define
$$
     V_q(d;u)=\sum_{z>0\text{ odd}}
                        \frac{|h_{q+d}(z;u)-h_q(z;u)|}{z^u}.
$$
Then $V_q(d;u)$ is nonincreasing in $q$, and
$$
       \boxed{\quad \lim_q V_q(d;u)
                   =\sum_C|b_{U^{-d}C}-b_C|.\quad}               \tag{2}
$$
The same limit holds for a finite linear combination of lags with the corresponding linear combination on the right. For monotonicity note that
$$
           m_{q+1}=P m_q,\qquad
         P\delta_y=(y/(y+1/3))^u\delta_{Sy}.
$$
This is a contraction of $\ell^1$, including on signed vectors. For the limit, apply (1) at each depth. For a fixed $C$, $S^{q+d}y_C$ eventually equals $S^q y_{U^d C}$, so summable domination aligns the endpoints of all the terms with vanishing norm error. Now take the norm on the common support.

Consequently absence of positive escapes is equivalent to
$$
                           \inf_q V_q(1;u)=0.                     \tag{3}
$$
Indeed a summable vector invariant by a nonzero shift on bilateral infinite chains vanishes. Also
$$
                 \lim_{d\to\infty}\inf_q V_q(d;u)=2M
$$
by approximation of $b$ with finite support. Equation (2) makes clear why proving the ordinary signed mass loss tends to zero does not suffice. The signed loss tends to zero in either case by monotonicity of the total mass. If an escape exists, positive and negative changes at different integers persist separately.

At $u=2$ even pointwise monotonicity at the first child of a trit cylinder fails. For example $h_3(5;2)-h_2(5;2)=67245552/509033161>0$ by the rational recursion of Mass. Thus it is essential to estimate a weighted sum of the rises or of the absolute changes.

## 3. Exact limiting magnifications at a moving positive endpoint

For an escaping $y\in C$ set $z_q=S^q y$, $g_q=3^q/2^{T_q(y)}$ and define a probability on $\mathbb Z_3$ by
$$
       \tau_{q,y}(B)=
          \frac{\sigma_u(z_q+g_q B)}
               {\sigma_u(z_q+3^q\mathbb Z_3)} .
$$
For $w\in C$ put $c_w=H(y)/H(w)$, a power of two. Then
$$
       \boxed{\quad
       \tau_{q,y}\longrightarrow
       \tau_y=\frac1{b_C}\sum_{w\in C}
        H(w)^{-u}\big(\xi\mapsto c_w(\xi-w)\big)_*\sigma_u
                       \quad\text{in total variation}.\quad}     \tag{4}
$$
To see this, decompose $\sigma_u$ into the affine images for all $q$-step words. An image containing $z_q$ corresponds to precisely one positive odd $w$ with $S^q w=z_q$, since reversing each valid step at an odd positive representative returns an odd positive integer. Its weight is $\lambda^{-q}g_q(w)^u$. In the displayed coordinates the affine image becomes $\xi\mapsto[g_q(w)/g_q(y)](\xi-w)$, with that ratio exactly $c_w$. Thus the finite-depth probability is the normalized sum in (4) restricted to the increasing family $C_q=\{w:S^q w=z_q\}$. Their union is $C$, and the weights are summable. In particular the conditional probability of the **entire prescribed history** of $y$ among these words has positive limit $H(y)^{-u}/b_C$.

For each fixed $k\ge0$ the central cylinder in this limiting magnification satisfies
$$
          \lambda^k\tau_y(3^k\mathbb Z_3)
                         = b_{U^{-k}C}/b_C .                     \tag{5}
$$
Indeed the finite expression on the left is $h_{q+k}(z_q;u)/h_q(z_q;u)$, and (1) applied at the two depths gives the stated ratio as in §2. Hence the weighted sum of the central cylinder probabilities in (5) is finite at every such tangent. At $u=2$ this gives
$$
                  \int |v|_3^{-1}\,d\tau_y(v)<\infty.
$$
For example use $3^a=1+\sum_{j=1}^{a}2\cdot3^{j-1}$ at order $a=v_3(v)$ and monotone convergence. Yet these integrals are unbounded along every forward escaping path. The normalized sum $\sum_{k\ge0}b_{U^{-k}C}/b_C$ tends to infinity as $C$ moves forward since its numerator tends to the positive mass of the component while its denominator tends to zero.

The conclusions force a very specific failure of uniformity if there is one escape. They give no independent upper bound on the variation in (3) or on the last family of integrals. An estimate for typical ternary points would not by itself control these moving integer cylinders.
