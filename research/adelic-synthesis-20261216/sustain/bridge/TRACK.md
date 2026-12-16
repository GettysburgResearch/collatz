# A joint moving-target profile and its displaced clock

**PROPOSED, conditional on the same literature as [Front](FRONT.md) and [Clock](CLOCK.md).** We keep the total number of halvings. Fixed targets have the ordinary geometric clock asymptotically. Every escaping component would instead produce a moving trit cylinder with a displaced clock. The crossover for the moving date is on the square-root scale of the sampled depth. The result determines the exact limiting worst discrepancy after normalization by the target.

Use the notation of Front and Clock, and $\|\cdot\|_1$ for the sum of absolute values of masses, twice probabilistic total variation distance for two probability laws. For an escaping component E take the ray $z_m=S^m y$ and its classes $C_k$, $k\in\mathbb Z$. Write $t_m=T_m(y)$. Define
$$
     v(x)=\log_2\frac{H(x)}{3^kH(y)}\quad (x\in C_k),\qquad
     B_{E,k}=\sum_{x\in C_k}H(x)^{-1}\delta_{v(x)} .
$$
These are finite measures on the **integer** clock, of total mass $b_{E,k}$. Indeed whenever $S^n x=z_m$ one has $k=m-n$ and $v(x)=T_n(x)-t_m$ by the exact ratio of corrected heights. Every x in the class has such a meeting. This also shows that $H(x)$ is constant for all x in one clock cell of one class.

## 1. All lags on one ray

For all $m\ge0,n\ge1$ we have the measure domination and norm bound
$$
 \boxed{\quad 0\le \delta_{t_m}*B_{E,m-n}-\frac{Q_{n,z_m}}{H(z_m)},
 \qquad \left\|\delta_{t_m}*B_{E,m-n}-\frac{Q_{n,z_m}}{H(z_m)}\right\|_1
              \le K(p_E-p(z_m)).\quad}                            \tag{1}
$$
In fact the terms in $Q_{n,z_m}/H(z_m)$ from (1) of Clock are exactly the terms on the left from those x already merged with this ray at date m. The omitted mass is bounded by [Front (6)](FRONT.md). The bound tends to zero uniformly over the whole range of n as m grows. Replacing $H(z_m)$ by $z_m$ therefore costs $o(1)$ uniformly as well.

The negative end of the class profile admits a full distributional asymptotic
$$
             \boxed{\qquad \|B_{E,-a}-p_E\pi_a\|_1\to0
                 \qquad(a\to+\infty).\qquad}                     \tag{2}
$$
Take $n=m+a$ first with fixed m. By [Clock (2)](CLOCK.md), after translating back by $t_m$ the second measure in (1) is within $o(1)$ of $p(z_m)\delta_{-t_m}*\pi_{a+m}$. The latter clock differs from $\pi_a$ by a random translation with distribution independent of a. Its normalized $\ell^1$ error tends to zero by unimodality and the vanishing maximum of $\pi_a$. Now let m tend to infinity in (1), using $p(z_m)\to p_E$. This proves (2).

In particular (2) describes positive ordinary launch counts on a single equal-depth class. For $k=-a$ and integer s the number in the cell with $H(x)=2^s3^{-a}H(y)$ is $2^s3^{-a}H(y) B_{E,-a}(s)$. Equation (2) estimates the normalized counts in aggregate. It does not assert a uniform relative local limit for the class counts.

## 2. Conditional clocks and the transition scale

Take $m\to\infty$, $n=m+a$ with $a\to+\infty$ at any rate. Then (1)–(2) imply
$$
   \left\|\frac{Q_{n,z_m}}{z_m}-p_E\delta_{t_m}*\pi_a\right\|_1\to0,
   \qquad \left\|\mathcal L(V_n\mid Y_n=z_m\bmod3^n)
                          -\delta_{t_m}*\pi_a\right\|_1\to0,       \tag{3}
$$
since $p_E>0$. Thus the new center is $t_m+2a$, displaced below $2n$ by
$$
          d_m=2m-t_m=(2-\log_2 3)m+\log_2(H(z_m)/H(y)).            \tag{4}
$$
In particular $(2-\log_2 3)m\le d_m\le m$ eventually. No growth speed for the escaping ray is required. With $\Phi$ the standard normal distribution function, the conditional discrepancy satisfies
$$
 \boxed{\quad
 \|\mathcal L(V_n\mid Y_n=z_m\bmod3^n)-\pi_n\|_1
       =4\Phi\!\left(\frac{d_m}{2\sqrt{2n}}\right)-2+o(1).
 \quad}                                                           \tag{5}
$$
If $d_m/\sqrt n\to\infty$, the two centers are separated by many standard deviations, so Chebyshev gives norm tending to two. If $d_m/\sqrt n$ stays bounded then $m=O(\sqrt n)$ and $a/n\to1$. For either clock the lattice normal approximation holds in $\ell^1$, by Stirling on bounded standardized intervals and Chebyshev outside them. Specifically $\sqrt{2r}\pi_r(s)=\Phi'((s-2r)/\sqrt{2r})+o(1)$ uniformly on $|s-2r|\le B\sqrt r$ for each fixed B. Translation leaves this error unchanged. Along a subsequence with converging scaled displacement the norm therefore tends to that of the difference of two unit-variance normal densities at this displacement on the $\sqrt{2n}$ scale. Integrating at their crossing gives (5). The subsequence argument covers arbitrary rates.

For fixed k with $m=n+k\to\infty$ the conditional law of $V_n-t_m$ instead converges in $\ell^1$ to $B_{E,k}/b_{E,k}$ by (1). Its unshifted discrepancy from $\pi_n$ tends to two because $2n-t_m\to+\infty$ at least linearly. At the opposite end $m-n\to+\infty$, the unconditioned mass $\rho_n(z_m)/z_m$ tends to zero by (1) and [Front (7)](FRONT.md).

## 3. The global clock discrepancy

For any odd target put $Q^*_{n,z}=(1-\lambda_z)Q_{n,z}/z$ and $r_n(z)=\|Q^*_{n,z}\|_1$, using the lap discount of Front. We get
$$
 \boxed{\quad \lim_{n\to\infty}\sup_z
             \|Q^*_{n,z}-r_n(z)\pi_n\|_1
                   =2\sup_{E,k} b_{E,k}.\quad}                   \tag{6}
$$
The empty supremum on the right is zero. The equality also holds on restricting the left to nonperiodic odd targets, where $\lambda_z=0$. For the upper bound use [Front (9)](FRONT.md) to discard targets off all forward orbits from starts through Y at uniform cost $O(Y^{-\eta})$. The remaining set is a finite set and finitely many ray tails. Fixed targets give zero in the limit by Clock, and for each ray (1) bounds the discrepancy by $2b_{E,m-n}+o(1)$ as $m\to\infty$, uniformly in n. Let Y grow. For the lower bound fix any E and k and take $m=n+k$. Section 2 gives norm tending to $2b_{E,k}$. This proves (6).

More particularly, for each fixed $\log_2 3<\gamma<2$,
$$
   \lim_{n\to\infty}\sup_z Q^*_{n,z}(( -\infty,\gamma n])
                             =\sup_{E,k} b_{E,k}.                 \tag{7}
$$
Use the same upper bound, now without the factor two, and the concentration of $\pi_n$ above $\gamma n$. For the lower bound at $m=n+k$ use $t_m\le m\log_2 3+O_y(1)$ eventually by (4), while the translated conditional law is tight by (1).

The equalities identify the maximal discrepancy and a whole range of one-sided tests. They give no uniform upper bound tending to zero. The mixture in (1) shows precisely why proving a fixed-target local limit, even at every positive integer, leaves the extremum in (6) undecided.
