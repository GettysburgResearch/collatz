# A single parity date recovers the signed boundary spectrum

**PROPOSED, conditional on the two binary pair bounds (P) and (2) of [Arcsine](ARCSINE.md).** The finite Fourier spectrum of the actual shortcut parity at one date, after the adjacent difference and normalization, tends to the capacity measure $\mu$ of [Gradient](GRADIENT.md). The errors tend to zero uniformly even for the Fourier tests of subexponential degree specified below. No trit equidistribution or ordinary-label theorem is needed here. The Fourier expansion of the parity itself is classical, as discussed in [paper 101, introduction](https://rstation.ai/problems/collatz/papers/101) with references there.

## 1. The finite arithmetic table

Write $p_j(X)$ for the number of odd departures through $j$ shortcuts on a binary Haar input. Put
$$
       u_n(x)=(-1)^{T^n x},\qquad P=2^{n+1},\qquad
       \widehat u_n(k)=P^{-1}\sum_{x=0}^{P-1}u_n(x)e(-kx/P)
$$
with $e(t)=\exp(2\pi i t)$. The binary parity bijection gives $u_n(x+2^n)=-u_n(x)$, so only odd frequencies occur. Define the finite measures
$$
     \eta_n=\sum_{k=0}^{P-1}|\widehat u_n(k)|^2\delta_{k/P},
       \qquad
     d\mu_n(t)=\frac{\sqrt{\pi n}}4 |1-e(t)|^2\,d\eta_n(t).
$$
Here $\eta_n$ is a probability. With $K(h)=\int e(ht)\,d\mu(t)$ and $A(1)=K(0)\ge1$, the claims are
$$
 \boxed{\quad
  \lim_n\sup_{|h|\le H_n}
      \left|\int e(ht)\,d\mu_n(t)-K(h)\right|=0
            \qquad\text{if }\log(2+H_n)=o(n).
 \quad}                                                         \tag{1}
$$
This includes weak convergence $\mu_n\to\mu$ and convergence of the total masses. The uniformity is for individual characters and their combinations with bounded sum of absolute coefficients.

For each fixed pair of affine arms $X,3^g X+c$, $g\ge0$, let $H(g,c)$ be its capacity as in [Scalar](SCALAR.md). A related statement is
$$
 \boxed{\quad
    \lim_n\sqrt{\pi n}\,\Pr\{u_n(X)\ne u_n(3^gX+c)\}=H(g,c).
 \quad}                                                         \tag{2}
$$
The event in (2) checks one pair of parities **at date $n$**. Counted survival to $n$ also allows pairs with the same next parity.

## 2. The square of a stopped gap

For a pair of arms let $D_j$ be the signed difference of their grades. It is a martingale, with conditional increment variance one on a mixed move and zero on a shared move. Consider an initial absolute gap $g>0$ killed on first return to zero, and write $Y_m$ for the absolute gap after $m$ further steps, set permanently to zero after this killing. Uniformly in the relative intercept,
$$
     \mathbb E Y_m^2\le g\sqrt{g^2+3m},\qquad
     \frac{\mathbb E Y_m^2}{g\sqrt m}\longrightarrow\frac2{\sqrt\pi}
                         \quad\text{if }1\le g=o(\sqrt m).       \tag{3}
$$
Indeed use the law biased by $Y_m/g$ as in Arcsine §2. Under it each mixed move at height $a$ has upward and downward probabilities $(a+1)/(2a),(a-1)/(2a)$, and increases the expected square by three. A shared move leaves the height unchanged. The expected square through $m$ under the biased law is thus at most $g^2+3m$, giving the upper bound.

For the limit, the argument of Arcsine §2 applies uniformly to these starting gaps. If $g<\lceil m^{1/3}\rceil$ use the same bound to reach that height in expected physical time $O(m^{2/3}\log m)$, otherwise start there or higher. The low-height return bound is uniform. At all dates the heights are $O(m)$, so the same block argument gives mixed time $m/2+o_{\Pr}(m)$ under the biased law. For the mixed walk at an integer date $l=\lfloor m/2\rfloor$ the biased point mass at $a>0$ is now
$$
      (a/g)\,[\psi_l(a-g)-\psi_l(a+g)],
$$
where $\psi_l$ is the centered symmetric walk mass. For $a/\sqrt m$ in a fixed positive compact interval and the correct parity, the ratio of the second walk mass to the first is
$$
               \exp[-(2ag/l)(1+o(1))].
$$
Indeed multiply the $g$ successive ratios $(l-y)/(l+y+2)$ for $y=a-g,a-g+2,\ldots,a+g-2$ and take logarithms. Thus the same normalized density $4x^2 e^{-x^2}/\sqrt\pi$ follows on these intervals by Stirling, with mesh $2/\sqrt m$. It integrates to one. The mixed-time replacement in Arcsine §2 still holds since the expected squared martingale increments of the square of the mixed height minus three times the mixed date are $O(g^2+1+l)$ at date $l$. The biased second moment gives uniform integrability after dividing the height by $\sqrt m$. The density has mean $2/\sqrt\pi$, proving (3).

Starting at a fixed canonical pair, the initial killed gap and then each departure from zero decompose the current gap into disjoint excursions. At any one date their squares also sum to its square. The initial height plus the expected number of departures over all dates is $H(g,c)$ by the absolute-gap drift in Gradient §2. Consequently (3) gives
$$
              \frac{\mathbb E D_n^2}{\sqrt n}
                         \longrightarrow \frac2{\sqrt\pi}H(g,c) \tag{4}
$$
by summable domination over the departure dates. This argument also applies to a zero initial gap by omitting its initial excursion.

## 3. Summing the temporal covariances

Write
$$
    G_n(X)=p_n(X+1)-p_n(X),\quad d_n(X)=G_{n+1}(X)-G_n(X),
       \qquad B_n(h)=\mathbb E[d_n(X)d_n(X+h)] .
$$
By the finite Fourier identity $d_n(x)=(u_n(x)-u_n(x+1))/2$,
$$
 \int e(ht)\,d\mu_n(t)=\sqrt{\pi n}\, B_n(h),\qquad
 \sum_{j<n} B_j(h)=\mathbb E[G_n(X)G_n(X+h)].                    \tag{5}
$$
The second identity uses orthogonality of distinct martingale increments in the common binary filtration. We claim that uniformly under the growth restriction in (1),
$$
       \frac{\mathbb E[G_n(X)G_n(X+h)]}{\sqrt n}
                            =\frac2{\sqrt\pi}K(h)+o(1).          \tag{6}
$$

Take $t\to\infty$, $t=o(n)$ with $H_n+1\le2^{\lambda t-t^{3/4}}$, where $\lambda=1-(\log_2 3)/2$. Let $\tau$ be the counted merger time of $X,X+1$ and $S=\{\tau>t\}$. For $a,b\in\{0,1\}$ set
$$
             D_j^{ab}=p_j(X+h+b)-p_j(X+a).
$$
On $S^c$ the first adjacent gap vanishes from date $t$ onward. Hence we can retain $\mathbf1_S$ when polarizing (6) into the squares of the four cross gaps. For each such gap $D$ we have
$$
  \Pr(S)\ll t^{-1/2},\quad
  \mathbb E[\mathbf1_S D_t^2]\ll\sqrt t,\quad
  \mathbb E[\mathbf1_S |D_t|]\ll1 .                             \tag{7}
$$
Indeed $D_{t\wedge\tau}$ is a stopped martingale with squared expectation at most $\sum_{j<t}\Pr(\tau>j)\ll\sqrt t$. Use Cauchy–Schwarz for the last bound.

Apply (3) conditionally at $t$. The contribution from the initial killed gap $|D_t|$ to $\mathbb E[\mathbf1_S D_n^2]/\sqrt n$ is
$$
                (2/\sqrt\pi)\mathbb E[\mathbf1_S |D_t|]+o(1).
$$
In fact on $|D_t|\le(t/n)^{1/4}\sqrt n$ use (3) and (7). Above this cutoff the contribution is $o(1)$ by the upper bound in (3), since $\mathbb E[\mathbf1_S D_t^2]/\sqrt n\ll\sqrt{t/n}$ and the expected absolute gap on the upper tail is $O((t/n)^{1/4})$.

By [Gradient (6)](GRADIENT.md) the expected number of subsequent departures from zero, with the weight $\mathbf1_S$, is at most $C\sqrt{\Pr(S)\log(2+t)}=o(1)$. To see this take the limit in the absolute-gap increment bound there, using the shift $h+b-a$ and the fact that $S$ is read by time $t$ in either binary coordinate. Each new departure costs $O(1)$ after normalization by $\sqrt n$ by (3). Thus the displayed contribution gives the whole asymptotic. The same absolute-gap bound permits replacing $\mathbb E[\mathbf1_S |D_t|]$ by its limiting value over subsequent dates at cost $o(1)$. Polarizing the four absolute gaps now gives $K(h)$ by Gradient §2, since the first adjacent interval remains zero off $S$. This proves (6).

## 4. Comparing two nearby dates

Let $a_m(g,c)$ denote the probability of a mixed move at date $m$ starting with the given canonical pair. For $m\ge1$, $s\ge0$,
$$
   |a_{m+s}(g,c)-a_m(g,c)|
        \ll\frac{1+\sqrt s+\sqrt g+\sqrt{\log(2+|c|/3^g)}}{\sqrt m}.
                                                                    \tag{8}
$$
Indeed expose $s$ steps, writing $(g_s,c_s)$ for the new canonical state. Then $a_{m+s}(g,c)=\mathbb E a_m(g_s,c_s)$. Compare $a_m(g_s,c_s)$ and $a_m(g,c)$ using a common fresh Haar variable for the lower arm. The mixed indicators agree if the two upper arms, of slopes $3^{g_s},3^g$, have merged at date $m$ with matching grades. Apply (P) to these two arms, since the new lower slope among them is odd and the normalized relative intercept is at most $|c_s|+|c|$. We have
$$
       \mathbb E|g_s-g|\le\sqrt s,\qquad
       \mathbb E\log(2+|c_s|)\ll1+g+\sqrt s+\log(2+|c|/3^g).
$$
For the first use the signed-gap martingale. For the second apply [Scalar §3](SCALAR.md) in its explicit form $|c_s|/3^{g_s}\le |c|M_2+R_1+R_2$, where the multipliers and offsets have bounded half moments. These inequalities imply (8).

For every fixed $0<\delta<\lambda$ this yields
$$
 \sup_{|h|\le 2^{(\lambda-\delta)n}}\sqrt n\,
        |B_{n+s}(h)-B_n(h)|
           \ll_\delta\sqrt{s/n}+n^{-1/4}\qquad(s\ge0).            \tag{9}
$$
To prove it expose the first $t=\lfloor (1-\delta/(2\lambda))n\rfloor$ bits and keep the event $S$ of §3. Use polarization as there, this time on the increments, whose squares are mixed indicators. On each of the four pairs apply (8) to the state at $t$ with $m=n-t$. Write $V_t$ for its relative intercept divided by three to the power of the gap. We have $\mathbb E\log(2+V_t)\ll_\delta1$ uniformly. Indeed
$$
            V_t\le (|h|+1)\max(M_t,M'_t)+R_t+R'_t
$$
as in Gradient §4. The logarithmic positive part of each displacement term has exponentially small expectation by the fixed linear margin in the binomial tail. The offsets have bounded half moments. Combining (7) with Cauchy–Schwarz gives
$$
        \mathbb E[\mathbf1_S(\sqrt{|D_t|}+\sqrt{\log(2+V_t)})]
                                               \ll_\delta n^{-1/4}.
$$
This proves (9).

For a single fixed affine pair the same argument, using its own counted survival and $t=\lfloor n/2\rfloor$, gives $\sqrt n\,|a_{n+s}-a_n|\ll_{g,c}\sqrt{s/n}+n^{-1/4}$. The bounds then use (3) of Scalar for the expected gap and (7) there for the relative intercept.

## 5. Removing the time average

For $0<\epsilon<1$ fixed average the second identity in (5) by taking its difference between $n$ and $n+\lfloor\epsilon n\rfloor$, divided by $\lfloor\epsilon n\rfloor$. Equations (6) and (9) give
$$
       \sqrt{\pi n}\,B_n(h)
         =\frac{2(\sqrt{1+\epsilon}-1)}{\epsilon}\,K(h)
                         +O(\sqrt\epsilon)+o_\epsilon(1)
$$
uniformly over the range in (1). Let $\epsilon$ decrease to zero to prove (1). Use (4) and the same argument for $\mathbb E D_n^2=g^2+\sum_{j<n}a_j$ to prove (2).

This singles out a frequency measure of finite arithmetic tables, independent of unknown orbit labels. In particular [Arcsine (1)](ARCSINE.md) holds for the mass of the same dyadic tubes under $\mu_n$ when $r\to\infty$ with $r=o(n)$ and the full circle as test set. Indeed use the two finite kernels in Arcsine §6. Their degrees are $2^{O_D(r)}$ and their Fourier coefficients are nonnegative with sum one, so (1) here applies. A fixed continuous weight can be included by approximation with a fixed polynomial. Weak convergence alone would not justify this conclusion at varying radii. Neither the assertion nor its proof supplies a bound on every particular launch.
