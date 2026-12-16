# Where the binary arcsine law starts in a finite parity spectrum

**PROPOSED, under the same pair inputs and classical Subspace Theorem as [Arcsine](ARCSINE.md).** This is a joint limit, with both scales allowed to grow proportionally. A transition at a definite ratio separates a vanishing part of the finite spectrum from a positive fraction of its limiting singular measure. We do not infer control at an individual integer launch.

## 1. Statement

Use $\alpha=\log_2 3$, $\lambda=1-\alpha/2$ and the exact finite parity spectrum $\eta_n$ from [Parity](PARITY.md). Recall that $\eta_n$ puts the squared Fourier coefficients of $(-1)^{T^n x}$ on the grid of denominator $2^{n+1}$, and
$$
     d\mu_n(t)=\frac{\sqrt{\pi n}}4|1-e(t)|^2d\eta_n(t),
        \qquad e(t)=\exp(2\pi i t).
$$
Write $\mu$ for the limit in [Gradient](GRADIENT.md) and Parity. Fix $D>0$, put $\tau=(1+D)/\lambda$ and let $n\ge r\to\infty$ be integers with $n/r\to c\in[1,\infty]$. Then, weakly on the circle,
$$
 \boxed{\quad
       \mathbf1_{\|2^r t\|\le2^{-Dr}}\,d\mu_n(t)
                     \ \longrightarrow\ \Phi_D(c)\,d\mu(t),
 \qquad
 \Phi_D(c)=
 \begin{cases}
   0 & 1\le c\le\tau,\\[2pt]
   \displaystyle\frac2\pi\arctan
                 \sqrt{\frac{c-\tau}{c(\tau-1)}} & \tau<c<\infty,\\[6pt]
   \displaystyle\frac2\pi\arcsin\sqrt{\lambda/(1+D)} & c=\infty .
 \end{cases}
 \quad}                                                         \tag{1}
$$
Here $\|t\|$ is distance to the nearest integer. The case $c=\infty$ follows from Parity §5 and Arcsine. For $1<c<\infty$, let $Q=\lfloor2^{Dr}\rfloor$ and choose $q$ as the difference of two independent uniform integers in $[0,Q)$. Put $h=q2^r$. First test with
$$
       F_Q(2^r t)=\mathbb E_q e(ht),
       \qquad F_Q(t)=\left|Q^{-1}\sum_{j=0}^{Q-1}e(jt)\right|^2 .
$$

## 2. A killed gap on the square-root scale

For a binary pair start at absolute grade gap $g$ and kill the gap on first reaching zero, using the convention of [Parity (3)](PARITY.md). Write $Y_m$ for the killed absolute gap. If $g/\sqrt r\to |x|$ and $m/r\to v>0$, uniformly in the relative intercept,
$$
     \frac{\mathbb E Y_m^2}{r}\longrightarrow J_v(x),\qquad
 J_v(x)=\int_0^\infty y^2\big[\varphi_v(y-|x|)-\varphi_v(y+|x|)\big]\,dy,
   \quad \varphi_v(y)=\frac{e^{-y^2/v}}{\sqrt{\pi v}} .          \tag{2}
$$
For $x=0$ this is the upper bound of Parity (3). For $x\ne0$, under the law biased by $Y_m/g$, the same block argument as in Parity §2 gives mixed time $m/2+o_{\Pr}(r)$, since the starting height already exceeds $m^{1/3}$. In the mixed-time reflection formula there, Stirling gives the limiting density
$$
           \frac y{|x|}\big[\varphi_v(y-|x|)-\varphi_v(y+|x|)\big],
                        \qquad y>0 .
$$
It integrates to one. The replacement of mixed time by $m/2$ and uniform integrability still follow from the same bounds, now with $g^2=O(r)$. Multiplying its mean by $|x|$ gives (2). The result is uniform on compact ranges of scaled gaps by taking subsequences. We will use
$$
        J_v(x)=x^2+\tfrac12\int_0^v
                     \operatorname{erf}(|x|/\sqrt w)\,dw.        \tag{3}
$$
Indeed $\partial_v\varphi_v=\tfrac14\partial_y^2\varphi_v$. Integrate twice by parts in (2) and use $J_{0+}(x)=x^2$.

## 3. Integrated covariance above the transition

Assume $\tau<c<\infty$ and fix an integer $b$. Use $G_j(X)=p_j(X+1)-p_j(X)$ from Parity §3, with $X$ binary Haar and independent of $q$. Write
$$
 S_n(u)=\mathbb E[G_n(X)G_n(X+u)],\quad
 n_0=\lceil\tau r+r^{4/5}\rceil,\quad
 n_-=\lfloor\tau r-r^{4/5}\rfloor,\quad
 u_0=\tau-1,\quad v=c-\tau .
$$
We prove
$$
 \frac{\mathbb E_q S_n(h+b)}{\sqrt r}\longrightarrow K(b)\,\mathcal J(c),
 \qquad
 \mathcal J(c)=\frac4{\sqrt\pi}\int_0^\infty
      x e^{-x^2}\big[L(x)-L(0)\big]\,dx,
 \quad L(x)=\int_{\mathbb R}J_v(x+z)\varphi_{u_0}(z)\,dz.         \tag{4}
$$

For $i,j\in\{0,1\}$ put $D_l^{ij}=p_l(X+h+b+j)-p_l(X+i)$. Restrict to the event $S$ of no counted merger by $r$ at $X,X+1$. It has probability $O(r^{-1/2})$ and is read by the prefix. Off $S$ the first adjacent gap is zero from $r$ onward. Thus
$$
 S_n(h+b)=\tfrac12\mathbb E[\mathbf1_S
       ((D_n^{01})^2+(D_n^{10})^2-(D_n^{00})^2-(D_n^{11})^2)] . \tag{5}
$$
In the next estimates $D_l$ denotes any one of the four cross gaps. We can replace the future after $n_0$ by the gap killed on first reaching zero. The expected number of new departures from zero after $n_0$ on $S$ is at most $C\sqrt{\Pr(S)\log(2+n_0)}=o(1)$ by [Gradient (6)](GRADIENT.md), because
$$
                  |h+b+j-i|\le2^{\lambda n_0-n_0^{3/4}}
$$
eventually, uniformly in $q$. Each new departure contributes at most $O(\sqrt n)$ to the expected square by Parity (3), which is bounded after division by $\sqrt r$. Hence this replacement costs $o(1)$ in (4).

For the retained killed gap we have
$$
       \mathbb E[\mathbf1_S |D_{n_0}|^3]=O_b(r).
$$
Indeed $D_r$ is the gap at the fixed shift $b+j-i$ by binary periodicity. Its expected cube of absolute value is $O_b(r)$ since its one-step drift is at most $3|D_l|+1$ and $\mathbb E |D_l|\le A(b+j-i)$ through time $r$. The later increment has conditional third absolute moment $O(r^{3/2})$ by bounded martingale jumps, and is charged only on $S$. These same bounds hold with $n_0$ replaced by $r$. In particular (2), with its quadratic growth bound from Parity (3), shows that the normalized contribution of one term of (5) after averaging over $q$ is
$$
          \sqrt r\,\mathbb E_{q,X}[\mathbf1_S
                        J_v(D_{n_0}/\sqrt r)]+o(1).             \tag{6}
$$
For a direct justification truncate $|D_{n_0}|/\sqrt r$ at $R>1$. The third moment bounds the normalized tail by $O_b(1/R)$, and the error on the compact interval is $o(1)$ times $\sqrt r\Pr(S)=O(1)$.

The conditional comparison in [Arcsine §§3–4](ARCSINE.md) gives
$$
              (D_{n_0}-D_r)/\sqrt r\Longrightarrow N(0,u_0/2)
$$
over $q$ and the unread bits, uniformly on the retained prefixes of that proof. Include all the fixed shifts $0,1,b,b+1$ in its prefix test. In the shared-run exclusion, replacing the initial bounded displacement by $b+j-i$ only changes a fixed constant in the approximation. That comparison first applies at $n_-$. The additional $O(r^{4/5})$ moves have conditional second moment of the increment $O(r^{4/5})$, giving the same limit at $n_0$. The normalized increments have bounded conditional fourth moments by the martingale tail. Hence for $|D_r|\le R\sqrt r$ the conditional expectation in (6) replaces $J_v(D_{n_0}/\sqrt r)$ by $L(D_r/\sqrt r)$ with uniform error $o_R(1)$. Use the third moment bounds to remove the truncation. Prefixes excluded in Arcsine have probability $O_b(r^{-10})$ and cost $o(1)$ by the deterministic $O_b(r)$ bound on the grades.

In the signed combination we may subtract $L(0)$ from every term. We may also omit $\mathbf1_S$, since off $S$ the terms with the two values of $i$ cancel for each fixed $j$. As $L$ is even, each resulting term has limit
$$
        \sqrt r\,\mathbb E[L(D_r/\sqrt r)-L(0)]
                     \longrightarrow A(b+j-i)\,\mathcal J(c).
$$
This is [Arcsine (3)](ARCSINE.md) at the fixed shift $b+j-i$, whose proof works unchanged because the initial gap is zero and the expected total departures are $A(b+j-i)$. At shift zero the assertion holds identically. The test $(L(x)-L(0))/x$ extends continuously at zero and has at most linear growth, allowed by the third moment bound above. Taking the four signed terms gives $K(b)$ and proves (4).

## 4. One parity date above the transition

With $B_n$ the increment covariance of Parity, (5) of that note gives $S_n=\sum_{l<n} B_l$. Since $(1+D)r<\lambda n$ by a fixed linear margin, [Parity (9)](PARITY.md) applies uniformly at $h+b$. Taking the difference of (4) between $n+\lfloor\epsilon r\rfloor$ and $n$, then letting $\epsilon\downarrow0$, gives
$$
     \sqrt{\pi n}\,\mathbb E_q B_n(h+b)
                 \longrightarrow K(b)\sqrt{\pi c}\,\mathcal J'(c).
$$
Indeed the scaled one-date value differs from the corresponding average by $O_{c,D}(\sqrt\epsilon)+o(1)$. Differentiation in (4) is justified by (3) with $v>0$. Put
$$
               R(x)=\int_{\mathbb R}
                    \operatorname{erf}(|x+z|/\sqrt v)\varphi_{u_0}(z)\,dz .
$$
Then
$$
   \sqrt{\pi c}\,\mathcal J'(c)
       =2\sqrt c\int_0^\infty x e^{-x^2}(R(x)-R(0))\,dx
       =\sqrt c\int_0^\infty e^{-x^2} R'(x)\,dx.
$$
Taking the derivative and completing the square gives
$$
 R'(x)=\frac{2 e^{-x^2/(u_0+v)}}{\sqrt{\pi(u_0+v)}}
       \operatorname{erf}\left(x\sqrt{\frac v{u_0(u_0+v)}}\right).
$$
Integrating as in Arcsine §6 yields $(2/\pi)\arctan\sqrt{v/(c u_0)}=\Phi_D(c)$. Thus for every fixed $b$,
$$
      \int e(bt)F_Q(2^r t)\,d\mu_n(t)\longrightarrow K(b)\Phi_D(c).
                                                                    \tag{7}
$$
This proves weak convergence for the kernel tests in this range.

## 5. No mass before the transition

Suppose $1<c<\tau$. We prove (7) at $b=0$ with limit zero, sufficient by positivity. Put $m=n-r$ and choose a small fixed $\epsilon>0$ such that
$$
   m>2\epsilon r,\qquad D-(3+\alpha)\epsilon>0,\qquad
             1+D-\lambda c>4\epsilon
$$
for all large $r$. We first record an estimate for the **unweighted** probability measure $\eta_m$:
$$
       \sup_{|p-r/2|\le r^{2/3}}
          \int F_Q(3^p t)\,d\eta_m(t)\longrightarrow0 .          \tag{8}
$$

For the proof it suffices to bound the probability of the set
$$
                        E=\{\|3^p t\|\le2^{-(D-\epsilon)r}\}
$$
since $F_Q(3^p t)$ is exponentially small outside. The exact dilation identity is
$$
        (T_{2^s})_*\eta_m
              =\mathbb E_{P_s}(T_{3^{P_s}})_*\eta_{m-s},
         \qquad P_s\sim\operatorname{Bin}(s,1/2),\quad
                                  T_a(t)=at\bmod1 .             \tag{9}
$$
Indeed the Fourier coefficient at integer $j$ on the left is the parity correlation at shift $2^s j$. The two parity paths have identical first $s$ bits, then their inputs differ by $3^{P_s}j$ and the lower coordinate is Haar given those first bits. This proves equality of the coefficients.

Take $M=\lfloor\epsilon r\rfloor$. For every $0\le s\le M$, (9) gives
$$
 \begin{aligned}
  \eta_m(E)
    &\le \mathbb E_{P_s}\eta_{m-s}
           \{\|3^{p+P_s}t\|\le2^{-(D-2\epsilon)r}\}\\
    &\le \eta_{m-s}\{\|3^{p+M}t\|\le 2^{-(D-(2+\alpha)\epsilon)r}\}.
 \end{aligned}
$$
The first line multiplies the original angle by $2^s$. In the second line multiplication by $3^{M-P_s}$ costs at most $3^M$ in distance. Thus with $Q'=\lfloor 2^{(D-(3+\alpha)\epsilon)r}\rfloor$,
$$
       \eta_m(E)\le(1+o(1))\int F_{Q'}(3^{p+M}t)\,d\eta_{m-s}(t)
                                           \qquad(0\le s\le M). \tag{10}
$$
A single large value would therefore persist under a common test for a linear number of earlier dates.

Take $q'$ with the triangular law at $Q'$. The right-hand integral of (10) is the expected product of the two parity signs at date $m-s$ of
$$
                          X,\qquad X+3^{p+M}q'.
$$
Over the dates from $m-M$ to $m$ the fraction of mixed steps for this pair tends to $1/2$ in probability, uniformly in the range for $p$. We justify the reuse of Arcsine §§3–4 here. At each date $0\le j\le m$ the individual counts are within $r^{2/3}$ of $j/2$ and the offsets are at most $r^{20}$, outside an event of probability $o(1)$ by the same binomial and half-moment bounds. A shared run of length $\ell=\lceil128\log_2 r\rceil$ from gap zero, with common count $a$, requires
$$
            \|q'\beta\|\ll r^{20}2^{-\ell},
                          \qquad \beta=3^{p+M+a}/2^{j+\ell}.
$$
The exponents are $O_{c,D}(r)$ and
$$
  \log_2(Q'\beta)\ge(1+D-3\epsilon)r-\lambda n-O_{c,D}(r^{2/3})
                                   \gg_{c,D,\epsilon} r .
$$
For $k\le r^8$, if the nearest integer to $k\beta$ is zero this lower bound suffices. Otherwise the two-dimensional Subspace Theorem argument of Arcsine §3 applies verbatim with the exponent of $Q'$ in place of $D$. It gives $\|k\beta\|\ge 2^{-(D-(3+\alpha)\epsilon)r/2}$ eventually. The kernel bound and union over the dates and counts exclude all the indicated runs with probability tending to one. Positive-gap waits have the same logarithmic bound. The three-level visit estimate and the short-block argument of Arcsine §4 now apply on $[m-M,m]$, a fixed positive fraction of the horizon. This proves the mixed-step assertion.

The average of the integrals in (10) over $s$ thus tends to zero, since the product of signs is one minus twice the mixed indicator. This proves (8).

Return to the weighted measure. With $d_n=(u_n(\cdot)-u_n(\cdot+1))/2$ from Parity, the exact formula is
$$
       \int F_Q(2^r t)\,d\mu_n(t)
          =\sqrt{\pi n}\,\mathbb E_X
               \left|Q^{-1}\sum_{j=0}^{Q-1}d_n(X+2^r j)\right|^2 .
$$
Only the event $S$ of §3 contributes because all translations preserve the counted partition through $r$. Conditional on that prefix, a single arm of count $p$ gives, after $r$ steps, a Haar input and its translates by $3^p j$. Thus the conditional expectation of the squared average of its parity signs is $\int F_Q(3^p t)\,d\eta_m(t)$. On prefixes with both counts in the range of (8), use that estimate for each arm and the square-of-a-difference inequality. This gives $o(1)$ conditionally, multiplied by $\sqrt{\pi n}\Pr(S)=O(1)$. The other prefixes cost $o(1)$ by the binomial tail. Hence the claimed integral tends to zero.

## 6. Removing the kernel

For $1<c<\infty$ and $D$ with $c\ne\tau$, apply the two bounds of Arcsine §6 with the kernel exponents $D\pm\delta$, for small fixed $0<\delta<D$. For a nonnegative continuous test, (7) and §5 give the corresponding upper and lower limits. The total masses of $\mu_n$ are bounded by [Parity (1)](PARITY.md), so the uniform kernel errors vanish. Letting $\delta$ decrease to zero proves (1), and the same comparison at $c=\tau$ works since $\Phi_D(c)$ is continuous across that boundary. At $c=1$ the grid itself has distance at least $2^{-(n+1-r)}$ from zero after dilation by $2^r$, since its numerators are odd and $r\le n$. This exceeds $2^{-Dr}$ eventually. The case $c=\infty$ was noted in §1.

The transition is thus visible before passing to a limiting measure on the circle. It gives an averaged table of conditional parity correlations with controlled binary and ternary scales. Its proof requires an exponentially growing family of shifts. It does not bound the parity of an individual positive integer at these dates.
