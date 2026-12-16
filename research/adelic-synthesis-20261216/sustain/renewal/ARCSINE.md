# The covariance of local means on power-length windows

**PROPOSED, conditional on the diffusive limit (1) below.** We use [Diffusion](../dual/DIFFUSION.md), [High pass](../dual/HIGHPASS.md), [Weighted](../dual/WEIGHTED.md), [Harmonic](../dual/HARMONIC.md), [Square-root rotation](SQRTROTATION.md) and their stated outside inputs. In particular, the affine pair estimate used below is [Two groups (2)](../dual/TWOGROUP.md). The argument converts a rotation law to a law on **ordinary source windows**. It gives a covariance, without specifying the distribution of the local mean.

## 1. Statement

Let $T$ be the shortcut map, $\alpha=\log_2 3$, $d=2-\alpha$. For two real invariant labels $|f_i|\le1$ write $p_i,p_{12}$ for the natural means of $f_i,f_1 f_2$, and use
$$
 F_i(s)=f_i(\lfloor 2^s\rfloor),\quad G_{i,R}(t)=F_i(R+[t]_d),\quad
 A_{i,\delta}(s)=\frac1\delta\int_0^\delta F_i(s+w)\,dw.
$$
Here $[t]_d$ means reduction to $[0,d)$. At negative arguments extend $F_i$ by zero. Our input from Diffusion is, for some absolute $\kappa>0$, uniformly for integer $|u|\le C\sqrt R$ at any fixed C and even for varying labels invariant above $B\le R^\kappa$, 
$$
 \int_0^d G_{1,R}(t)G_{2,R}(t+u)\,\frac{dt}{d}
     =p_1p_2+(p_{12}-p_1p_2)
                \operatorname{erfc}\!\left(|u|\sqrt{d/(8R)}\right)+o(1).
                                                                            \tag{1}
$$

For the same fixed eventual Boolean label on both arms, [Lean Assurance Lab, rStation 355 v1, C1356–C1357](https://rstation.ai/problems/collatz/papers/355) already gives the required diffusive law, subject to its stated inputs and existence of the mean. To match conventions take $n=\lfloor R/d\rfloor$. In its notation the multiplier at index k is $2^{[\alpha k]_d}=2^{[2k]_d}$. Thus for $u=2k$ the second argument differs by at most one d-wrap from the one used here, at cost $o(1)$ by (4) below. For odd u use (5) to move by one. Its common real factor can be taken as $2^{R-dn+t}$ by approximating the induced log density on a compact interval by step densities, using the interval uniformity there. The scaled index separation is $|k|/\sqrt n=|u|\sqrt{d/(4R)}+o(1)$ for the nearest such k. Subtracting its ordered disagreement probability from the marginal mean gives (1). Thus the equal-label Boolean case of the window calculation can also start from that prior result. The arcsine occupation law for descent trajectories credited to Leen in [rStation 18, Related work](https://rstation.ai/problems/collatz/papers/18) concerns the time spent above a reference path. Here the varying quantity is the width over which **starts** are averaged.

For $0<\delta_i\le1$ depending on N suppose
$$
       -N^{-1}\log_2\max(\delta_1,\delta_2)\longrightarrow a\in[0,1].
$$
Let $u=u_N$ be integers with $u/\sqrt N\to s\in\mathbb R$. Average t with any fixed compactly supported probability density on the real line. Then
$$
 \boxed{\quad
 \mathbb E_t A_{1,\delta_1}(N+t)A_{2,\delta_2}(N+t+u)
       \to p_1p_2+(p_{12}-p_1p_2)\,\Psi_a(s).\quad}             \tag{2}
$$
With Z standard normal, use
$$
   \Psi_0(s)=0,\qquad
   \Psi_a(s)=\mathbb E\operatorname{erfc}\!
       \left(\sqrt{\frac d{8a}}\left|s+2\sqrt{\frac{1-a}d}\,Z\right|\right)
                                                     \quad(0<a\le1).
$$
In particular $\Psi_a(0)=(2/\pi)\arcsin\sqrt a$. At zero shift the covariance depends only on the exponent of the **larger** window. All conclusions also hold as asymptotic identities up to $o(1)$ for varying labels invariant above $B_N\le N^{\kappa/2}$, using their own means on the right. We claim no rate in (2) under the qualitative convergence hypotheses on widths, shifts and the fixed sampling density.

Here is an example on integers. Take uniform integer $x\in[X,2X)$, $0<a<1$, $H=\lfloor X^{1-a}\rfloor$, and a Boolean invariant f of mean p. Then
$$
 \boxed{\quad
      \mathbb E_x\left(\frac1H\sum_{r=0}^{H-1}f(x+r)-p\right)^2
          \longrightarrow p(1-p)\frac2\pi\arcsin\sqrt a .\quad}             \tag{3}
$$
If a nonconstant invariant Boolean label exists, the limiting variance is positive for **every** fixed power loss by the predecessor density input of [Boundary](BOUNDARY.md). Section 5 discusses fixed stopping marks.

## 2. Removing a shift of the base rank by a multiple of d

For a single f write F and G without subscripts. For $R\to\infty$, integer $|j|=o(R)$ and t on any bounded fixed interval, we have
$$
       \int |F(R+dj+t)-F(R+t)|\,dt
                       \ll \sqrt{(1+|j|)/R}.                                  \tag{4}
$$
We prove the claim for positive j, interchanging the ranks for negative j. The larger physical argument y is $2^{R+dj+t}$ and the smaller one is $3^j2^{-2j}y$. On a complete binary block write
$$
                   y=A+2^{2j}U,\quad 0\le A<2^{2j}.
$$
In the residue calculation A is uniform real and U is an independent binary Haar input. Run the larger integer for $2j$ shortcuts, keeping the smaller one at date zero. Their new values have the forms
$$
                 3^q U+B_1,\qquad 3^j U+B_2,
$$
with q the count of the exposed $2j$ parities, $B_1=T^{2j}\lfloor A\rfloor$ and $B_2=\lfloor3^j2^{-2j}A\rfloor$. The intercepts are bounded by $\exp(O(j))$ and $\mathbb E(q-j)^2=j/2$. The two grades are q and j. Apply the conditional merger bound of Two groups (2) with $l=\lfloor R/4\rfloor$ further dates. Its parameter V is at most $|B_1|+|B_2|$. Averaging the conditional upper bound by Cauchy–Schwarz gives $O(\sqrt{(1+j)/R})$ for failure of a merger. A merger suffices for equality of the labels, even with different actual dates.

The failure test is periodic in y with period $2^{2j+l}$ by the common affine formula. Indeed moving U by $2^l$ preserves all parities through l, and moves both endpoints equally whenever the two final grades agree. The interval of integration in y has length comparable to $2^{R+dj}$ with density $O(2^{-R-dj})$ for each fixed nondegenerate t interval. Thus the incomplete periods are negligible. This justifies the full-block calculation and proves (4).

Also
$$
                  \|G_R(\cdot+1)-G_R\|_1\ll R^{-1/2}                          \tag{5}
$$
on the circle of length d. Use the two bounded-word comparisons in Square-root rotation §3 with the ordinary pair bound to control each bounded offset. Consequently a bounded product $G_{1,R}(t)G_{2,R}(t+m)$, for arbitrary m, has the same shift bound up to a constant. Its integral against any fixed compactly supported density differs from its normalized circle integral by $o(1)$ uniformly in m. Indeed every fixed nonzero circle Fourier coefficient tends uniformly to zero by (5) and irrationality of $1/d$. Periodize the density and approximate it in $L^1$ by a trigonometric polynomial. This argument also applies to a single factor or to mixtures of such products.

## 3. From local means to one circle

First take equal widths $\delta=2^{-h}$ with $h/N\to a\in(0,1)$. Put
$$
          n=\left\lfloor\frac{N-h-N^{3/4}}d\right\rfloor,\qquad
          R=N-dn=h+N^{3/4}+O(1).
$$
Use $w=0$ or $w=u$. For $V_n$ the sum of n independent positive geometric letters of probabilities $2^{-k}$, $k\ge1$, set $v=V_n-2n$. We claim, in $L^1$ on each fixed bounded interval of t,
$$
          A_\delta(N+t+w)=\mathbb E_v G_R(t+w-v)+o(1).                      \tag{6}
$$
First iterate the odd-step equation [Pair rotation (6)](PAIRROTATION.md) for n steps. With probability $1-o(1)$ the centered clock stays throughout within $\sqrt N\log N$ by the geometric Chernoff bound. All log widths on these paths are $\gg N^{3/4}$, because $R-h=N^{3/4}+O(1)$ and $|w|=O(\sqrt N)$. Stopping the expansion on a failure and summing the high powers of the inverse width parameter as in Pair rotation §3 gives
$$
           A_\delta(N+t+w)=\mathbb E_v A_\delta(R+t+w-v)+o(1).
$$
For each retained v the last physical width is at most $2^{2N^{3/4}}$. The same-start pair estimate in Boundary §2 removes this averaging at cost $O(N^{-1/8})$ in $L^1(dt)$. More explicitly, on a log interval of bounded length the change from a point value of F to its forward average is bounded in integral by a constant times the mean over all integer displacements up to a constant times the largest physical width, using the smallest physical width in the normalization. These widths are comparable on that interval. For every such displacement the pair bound is $O(\sqrt{(1+2N^{3/4})/N})$ by the binary period at deadline $\lfloor R/4\rfloor$. Partial end cells contribute the same bound by positivity. This also controls a translation of the averaged interval by any log distance $|z|\le\delta$, with the unshifted point still the comparison value, by including backward displacements.

It remains to replace $F(R+t+w-v)$ by $G_R(t+w-v)$. For fixed w and v, splitting the bounded t interval at circle wraps uses a bounded number of pieces. On each apply (4), enlarging to a full period in the reduced variable, with $|j|\ll1+|w|+|v|$. The resulting cost is $o(1)$ uniformly on the retained clocks. This proves (6), including the same comparison with its left side shifted by any $|z|\le\delta$.

To allow unequal widths set $\delta=\max(\delta_1,\delta_2)$. Suppose for example $\delta=\delta_1$. Multiply the first factor by the second in the integral of (2). For fixed $0\le z\le\delta$, translating the second factor by z changes the integral by $o(1)$ uniformly in z. Indeed translate the integration variable back, use the shifted version of (6) on the first factor, and use continuity in $L^1$ of translations of the fixed density. The $L^1(dt)$ errors in (6) also hold with that density by truncation and boundedness. Thus we may average the second factor over translations by $0\le z\le\delta$. By Fubini its new value is an average of $A_{2,\delta}$ over translations up to $\delta_2\le\delta$, so (6) gives the same right side as at width $\delta$. Interchange the factors if the second width is larger. This reduces to equal widths even if the smaller width is extremely short.

## 4. Computing the covariance

In the product of the two right sides of (6) take independent copies $v,v'$. By (5) the integral for each pair differs by $o(1)$ from
$$
            \int_0^d G_{1,R}(t)G_{2,R}(t+u+v-v')\,\frac{dt}{d},
$$
uniformly over translations of the factors. The central limit theorem gives
$$
             \frac{u+v-v'}{\sqrt N}\ \Longrightarrow\
                       s+2\sqrt{(1-a)/d}\, Z .
$$
Truncate the scaled displacement at a large fixed constant, apply (1) uniformly there, and remove the truncation by tightness. Since $R/N\to a$ this proves (2) for $0<a<1$.

If $a=0$ the larger-width mean converges to its constant in $L^2$ on bounded t intervals by Square-root rotation (4), applied also at rank $N+u\sim N$. For varying cutoffs this follows directly from the already proved equal-width case at any fixed exponent $a_0>0$. In fact split the larger interval into subintervals of width $2^{-a_0N}$, omitting a vanishing relative remainder. By Jensen and enlarging the bounded t interval by one at either end, the resulting $L^2$ error squared is at most a fixed constant times $\Psi_{a_0}(0)+o(1)$, using the same label twice. Send $a_0$ to zero. The integral of the other factor against the fixed density tends to its own mean by Harmonic on fixed intervals and approximation of the density in $L^1$. For clarity, if the width varies, pass to a subsequence with a limiting width in $[0,1]$. Translation continuity of the density passes to the limit under its average over this width, including at zero. If $a=1$ both physical widths are at most $2^{o(N)}$. Each averaging can again be removed by the pair estimate, including bounded widths by comparison with the finitely many neighboring integer shifts. Apply (4) to reduce the wraps at rank N and (5) to reduce to circle integration, then use (1). This settles the endpoint cases.

At $s=0$ the expectation in (2) for $0<a<1$ equals
$$
             \Pr\big(|Z'|>\sqrt{(1-a)/a}\,|Z|\big)
               =\frac2\pi\arcsin\sqrt a
$$
for independent standard normals, by the uniform angle of the planar normal distribution. The endpoints agree by continuity. Each marginal mean tends to its global mean by the fixed-density argument above.

For (3) write $X=2^N$, sample the real starting position $2^{N+t}$ uniformly on $[X,2X)$, and use the corresponding fixed density $(\log 2)2^t$ on $[0,1)$. The width in log units for H consecutive units is
$\delta(t)=\log_2(1+H/2^{N+t})$, between two fixed positive multiples of $2^{-aN}$. Formula (6) holds with this varying width and the **same** right side as at $2^{-aN}$. Indeed for any fixed comparable factor the proof of (6) uses the same n and R with a bounded change in log width. Approximate all factors in their compact range by a finite relative mesh and bound the change of a bounded interval mean by twice the relative mesh error. Send that error to zero. Replacing log averaging by ordinary averaging changes the means by $O(H/X)$, and rounding the initial position by less than one costs $O(1/H)$. This proves (3), allowing the negligible partially covered integer cells at the two ends of the source shell.

## 5. What a stopped mark tests

For $B_N\le N^{\kappa/2}$ all terminal applications of (1) at $R\asymp N$ meet its cutoff condition. The same argument covers the endpoint $a=0$ by the fixed-exponent subdivision in §4. The comparisons in §§2–4 take place above $B_N$ for all sufficiently large N, because every shortcut from a positive integer decreases size by at most a factor two. In the odd-step transfer all the retained intervals have large log width. In the proof of Harmonic §1 an initial odd word of total $\le4j$ from a shell of length W uses $j=\lfloor(\log_2 W)/8\rfloor$, so all its states on that shell remain above $B_N$. The initial even extraction can be restricted to powers of two up to $W^{1/2}$ and then applied on the reduced width. This proves the needed single-coordinate transfer, also by Diffusion §2. The fixed-length mean law used in §4 is uniform at ranks $\asymp N$ by the same argument and Harmonic (1).

There is a useful extension by uniform approximation. Suppose $|f(x)|\le1$ and
$$
                  |f(Tx)-f(x)|\le C/x\qquad(x>B)
$$
for some C and cutoff B. For $M>B$ make a new mark $f^{[M]}$ by recording the original f at the first state $\le M$, whenever such a state is reached. On an orbit avoiding this cutoff and reaching a cycle, use f at the smallest point of that cycle. On an escaping orbit avoiding the cutoff, use the limit of f along the orbit. In each case $f^{[M]}$ is invariant at every $x>M$, and
$$
       \|f-f^{[M]}\|_\infty\ll C M^{\theta-1},\qquad
       \theta=h_2(1/\alpha)<1.                                                 \tag{7}
$$
Indeed a finite injective trajectory segment has at most $O(Y^\theta)$ points in $[Y,2Y)$ by [Critical](CRITICAL.md), including segments with the last edge deleted. Sum $C/Y$ over its high points and then the dyadic Y starting at M. The segment until first entry or until first visit to the chosen cycle point has no repeats. The same estimate on an escape gives the existence of the limit by summability. This proves (7). Uniform approximation gives existence of the individual means at each fixed C and B, by taking $M\to\infty$ first for that mark. It passes (2)–(3) also to a varying sequence with, for example, $B\le N^{\kappa/4}$ and $C\le N^{\kappa(1-\theta)/4}$, by setting $M=N^{\kappa/2}$. The uniform error in (7) then tends to zero, including in means and products.

For a fixed target z the indicator of ever visiting z is invariant at every $x\ne z$. The marks in [Stopped](../dual/STOPPED.md) with fixed or sufficiently slowly growing frequency satisfy the conditions via their real and imaginary parts. This argument gives no extension to the frequencies of order $\sqrt N$ in its resonance test. In particular, a large limiting local variance for a stopped set does not certify a second orbit component. A proof of universal convergence would still need an input that distinguishes an actual invariant label from a label with a finite stopping defect.
