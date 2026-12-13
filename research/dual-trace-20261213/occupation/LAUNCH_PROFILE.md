# A local limit for the launch weights

**Proposed written theorem.** We use the Fourier estimate
[LIFT_FOURIER (2)](LIFT_FOURIER.md) for the integer lifts
$h_s(D)$ of [PHYSICAL_PAIR](PHYSICAL_PAIR.md). For a word w
of length l let $C_w$ and $q(w)$ be its numerator and count.
Put
$$
       B_l(x)=\sum_{|w|=l} h_{q(w)}(x-C_w),\qquad x\in\mathbb Z .
$$
In particular $B_l(x)=B(x)$ on $1\le x\le2^l$ by PHYSICAL_PAIR.
Write $(R,Z)\in\mathbb R\times\mathbb Z_3$ for one stationary
fair endpoint, and $Z'$ for an independent copy of its ternary
coordinate. For
$$
               m=\lfloor l^{1/20}\rfloor,\qquad M=3^m
$$
the profile in our comparison is the joint density of
$$
                         (R,\ 2^l Z+Z'\bmod M)                     \tag{1}
$$
with respect to Lebesgue measure and **uniform probability**
on the ternary grid, with a negligible truncation and a small
smoothing on the real axis specified below. The two coordinates
of the first endpoint in (1) must be kept together.

Write $G_l(u,z)$ for this profile. If $\sigma>0$ is the
constant in LIFT_FOURIER, we have
$$
  \boxed{\displaystyle
     2^{-l}\sum_{x\in\mathbb Z}
     |B_l(x)-G_l(x/2^l,x\bmod M)|^2\ll l^{-2\sigma}.}             \tag{2}
$$
The exponent $1/20$ may be replaced by any fixed positive
number smaller than one here. We use the small choice for
[INTEGER_LAW](INTEGER_LAW.md).

## 1. Real regularity and ternary mixing used here

Write f for the real density of R. Our real inputs from
[PR229, DENSITY (1)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md)
and [OCTAVE (6)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/OCTAVE.md)
are
$$
    f(x)\ll (1+|x|)^{-2},\qquad
    \sup_{|u|\le 2^{-r}}\|f(\cdot+u)-f\|_1\ll_A (1+r)^{-A}
                    \qquad(A>0).                                 \tag{3}
$$
In particular $|\varphi(t)|\ll_A(1+\log(2+|t|))^{-A}$ for
$\varphi(t)=\mathbb E e(t R)$, by shifting by $1/(2t)$ for
large t. Here $e(t)=\exp(2\pi\mathrm i t)$.

For the ternary coordinate write
$$
     \rho_m(z)=3^m\Pr(Z\equiv z\bmod3^m),\qquad
     \psi_m(a)=\mathbb E e(a[Z]_{3^m}/3^m).
$$
We use [Tao, Propositions 1.14 and 1.17](https://doi.org/10.1017/fmp.2022.8),
$$
     \|\rho_j-\rho_m\|_{L^1(\mathbb Z_3)}\ll_A (1+m)^{-A}
                       \quad(j\ge m),\qquad
     |\psi_m(a)|\ll_A (1+m)^{-A}\quad(3\nmid a).                   \tag{4}
$$
Indeed the positions of the successive ones in the outermost-first
fair word are the partial sums of independent positive geometric
gaps, giving exactly the variable in that paper's (1.29).
The symbol $[\cdot]_{3^m}$ denotes any integer lift.

## 2. Definition and bounds for the profile

Choose a nonnegative rapidly decreasing smooth kernel K on the
line of integral one with Fourier transform supported on $[-1,1]$.
For instance use the normalized squared modulus of the inverse
transform of a smooth function compactly supported in
$(-1/2,1/2)$. Put
$$
            K_l(u)=2^{l/20} K(2^{l/20}u),\qquad L=32m .
$$
Retain in (1) only the event that the first L outer letters of
the endpoint $(R,Z)$ contain at least m ones, **without**
renormalizing. Denote the density of this part by $J_l(u,z)$
and take $G_l=K_l*J_l$ in the real coordinate. We have
$$
 \begin{split}
   &0\le J_l,G_l\ll 1+m,\qquad
          |\partial_u G_l|\ll(1+m)2^{l/20},\\
   &0\le M^{-1}\sum_{z\bmod M}G_l(u,z)\le (K_l*f)(u),\qquad
   \int_{\mathbb R}\left|(K_l*f)(u)-M^{-1}\sum_zG_l(u,z)\right|du
                                \ll e^{-c m}.                       \tag{5}
 \end{split}
$$
For the first bound fix the value of $Z'$ and the prefix
count $q\ge m$. At given z the admissible numerators C of
length L are distinct and all in one residue class modulo M
since $Z\equiv C/2^L\bmod M$. Their contribution at u is
$$
                        \frac M{3^q}\sum_C
                     f\left(\frac{2^L u-C}{3^q}\right).
$$
The sampling spacing is at least $M/3^q\le1$, so (3) gives
a constant upper bound. Sum over q and then average over
$Z'$. The derivative bound follows by convolution. The last
line of (5) uses the probability of the discarded event.
In fact that probability is at most
$3^m(2/3)^L$ by the negative generating function of the count,
so even M times the probability is exponentially small in m.

Use the Fourier convention
$$
             \widehat J_l(t,a)=
         \int M^{-1}\sum_z J_l(u,z)e(tu+az/M)\,du .
$$
Let
$$
     W_l(t,a)=\psi_m(a)\,\mathbb E e(tR+2^l a[Z]_M/M),
$$
the transform of (1) before truncation. We claim for every A
$$
     \sum_{a\bmod M}\int_{\mathbb R}
        |W_l(t,a)-\widehat G_l(t,a)|^2\,dt\ll_A l^{-A}.             \tag{6}
$$
For the omitted event, at each frequency a the signed real
density has absolute value bounded by the real density restricted
to this event. Its squared integral is therefore at most
$\|f\|_\infty$ times the omitted probability. Apply Plancherel
and sum over M frequencies. For the real smoothing,
the $L^1$ translation modulus of $J_l$ at shift v is at most
$$
               \sup_{|y|\le 2^L|v|}\|f(\cdot+y)-f\|_1 .
$$
This follows by conditioning on the retained prefix and $Z'$,
since the remaining real law is an affine copy of f and
the ternary digit class is then fixed. For $|v|\le2^{-l/40}$
this is $O_A(l^{-A})$ by (3), since $L=o(l)$. The mass of
$K_l$ outside this interval is smaller than every power of l.
Thus $\|G_l-J_l\|_1\ll_A l^{-A}$, which gives the same saving
in squared norm by (5). Product Plancherel proves (6).

## 3. The Fourier comparison

On the unit frequency circle write
$$
 b_l(\theta)=2^{-l}\sum_x B_l(x)e(\theta x)
       =\sum_q A_{l,q}(\theta)\widehat h_q(\theta),\qquad
 A_{l,q}(\theta)=\mathbb E\,\mathbf1_{Q_l=q}e(\theta C_l).
$$
Thus A uses an ordinary real character of the integer numerator.
Distinctness at fixed q gives exactly
$$
          \int_0^1 |A_{l,q}(\theta)|^2\,d\theta=2^{-l}p_l(q).       \tag{7}
$$
Here $p_l$ is the fair binomial law. Fix a sufficiently small
constant c from LIFT_FOURIER, and put $\gamma=\log_2 3$,
$$
                W=2^{-\gamma l/2+c l/8}.
$$
Consider the M disjoint arcs
$\theta=a/M+v\bmod1$, $|v|\le W$.

On $|q-l/2|\le\sqrt l\log l$ we can replace
$\widehat h_q(\theta)$ by
$$
        \begin{cases}
           \psi_m(a)\varphi(3^q v)&\text{on the arc at }a/M,\\
           0 &\text{off all arcs}
        \end{cases}
$$
with uniform error $O(l^{-1/4-\sigma})$ by LIFT_FOURIER.
Indeed each arc is contained in its corresponding interval
there since $m=o(l)$ and $3^q W\le 2^{c q}$. The discarded
centers of larger ternary depth have smaller than every
inverse power of l by (4). In the remainder of an interval
with retained center but $|v|>W$, the real argument has
absolute value at least $2^{c l/9}$ for large l, so (3)
applies. At the omitted counts use the trivial constant
error for the same replacement, by the bounded masses of
the $h_q$.

By the triangle inequality, (7) and
$\sum_q\sqrt{p_l(q)}\ll l^{1/4}$ this gives error
$O(2^{-l/2}l^{-\sigma})$ in $L^2$ of the circle. Indeed
the omitted counts have smaller than any inverse power
in the square-root sum by binomial tails. The new expression
on each arc is exactly
$$
                 W_l(2^l v,a)
$$
up to an absolute error $O(\Pr(Q_l<m))$. To check this expand
the expectation defining $W_l$ at the first l letters. On
$q\ge m$ we have $2^l Z\equiv C_l\bmod M$, while the
remaining real tail contributes $\varphi(3^q v)$.
The exceptional probability is $2^{-l+o(l)}$.

By (6) we can now replace $W_l(2^l v,a)$ by
$\widehat G_l(2^l v,a)$ with arbitrarily small inverse-power
error times $2^{-l/2}$ in circle $L^2$. Its support ends
within the arc since $2^{l/20}<2^l W$. Fourier inversion
of these disjoint pieces at integer x gives
$$
 2^{-l}\sum_{a\bmod M}e(-ax/M)
       \int_{\mathbb R}\widehat G_l(t,a)e(-tx/2^l)\,dt
                  =2^{-l}G_l(x/2^l,x\bmod M).
$$
Parseval on the circle proves (2).
