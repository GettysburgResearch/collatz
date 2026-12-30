# A line of complex zeros at the transition

**Explore · PROPOSED.** Use any family of [Pressure (P3)](Pressure.md)
for which (P4) holds. In particular (P1) is entirely finite and
(P4) follows from any failure of positive Collatz. Write
$\sigma=P'_+(a_*)\ge\kappa/a_*>0$ and $X=2^L$.

The result here is a local zero count, distinct from the
count-polynomial test of [Zeros](Zeros.md). For **every**
sequence $r_j\downarrow0$ of positive radii one can select
arbitrarily large increasing $L_j$ with $r_j L_j\to\infty$
such that the measures
$$
  \boxed{\displaystyle
     \frac{1}{r_j L_j\log 2}
        \sum_{Z_{L_j}(s)=0}\delta_{(s-a_*)/r_j}
             \ \longrightarrow\ \frac{\sigma}{2\pi}
                             \int_{\mathbb R}\delta_{iy}\,dy .}    \tag{P8}
$$
Zeros are counted with multiplicities. The convergence is against
compactly supported continuous functions in the complex plane.
The choice $L_j$ can be required to exceed any prescribed sequence
of lower bounds. In particular the number of zeros within
$r_j$ of $a_*$, divided by $r_j L_j\log2$, tends to $\sigma/\pi$
along the selection. For every fixed positive angle, all but a
vanishing proportion in this disk lie within that angle of the
two vertical directions from $a_*$.

## 1. Selecting the finite sums

Set $p_L(a)=\log Z_L(a)/(L\log2)$ on the nonnegative real axis.
The limsup defining P gives for every fixed compact interval and
$\epsilon>0$ the eventual simultaneous bound $p_L\le P+\epsilon$
there. Indeed the functions are uniformly Lipschitz by
$1\le w_L\le C2^L$, so a finite mesh suffices.

Choose $L_j$ so large that $p_{L_j}\le P+r_j/j$ on $[0,3]$,
$r_j L_j\ge j$, and
$$
         p_{L_j}(a_*+r_j)\ge P(a_*+r_j)-r_j/j .
$$
Only sufficiently large j matter. Define
$$
  u_j(z)=\frac1{r_j}
     \left(\frac{\log|Z_{L_j}(a_*+r_j z)|}{L_j\log 2}-1\right),
  \qquad B(z)=\sigma\max(0,\Re z).
$$
Since the weights are positive, the modulus at a complex
exponent is bounded by the moment sum at its real part.
Using $P(a_*+x)=1+\sigma\max(0,x)+o(|x|)$ gives
$u_j(z)\le B(z)+o(1)$ uniformly on each compact set.
We have $u_j(1)\to\sigma$ and $u_j(0)\to0$. On the real line
$u_j$ is convex. Thus for fixed $T\ge1$,
$$
    u_j(T)\ge T u_j(1)-(T-1)u_j(0),\qquad
                      u_j(T)\longrightarrow \sigma T.
$$
Also $u_j(-T)\to0$ since for large j the real exponent there
is positive and each summand is at least one.

## 2. Controlling the logarithms across the imaginary axis

We prove $u_j\to B$ in local area $L^1$. This includes the
logarithmic singularities. Take a fixed disk $|z|\le R$.
For $T\ge1$, the disk D of center T and radius
$\sqrt{T^2+R^2}$ contains the whole right half of $|z|\le R$.
By the subharmonic mean inequality,
$$
       \limsup_j\int_D(B-u_j)\,dA
        \le \int_D (B(z)-\sigma\Re z)\,dA .
$$
The right side is supported on the negative cap, of horizontal
width at most $R^2/(2T)$ and vertical extent at most $2R$.
It is $O_R(T^{-2})$. For fixed T the integral of
$(u_j-B)_+$ on D tends to zero by the compact upper bound.
Consequently $\limsup_j\int|B-u_j|$ on the right half of
the original disk is $O_R(T^{-2})$. Let T increase. For the
left half use the disk centered at $-T$ of the same radius
and the harmonic function zero. This proves the claimed
local integral convergence without any uniform lower estimate
on a complex modulus.

## 3. Counting zeros

For a nonzero holomorphic function the distributional Laplacian
of the log modulus is $2\pi$ times the zero measure. Locally
factor out the zeros and use $\Delta\log|z|=2\pi\delta_0$.
Applying this identity to $u_j$ and passing to the limit proves
(P8) on smooth compactly supported tests, since
$\Delta B$ is $\sigma$ times length measure on the imaginary
axis. Positivity gives uniform bounds on compact sets by a
smooth majorant, hence convergence on continuous tests. The
circle boundary and the indicated angular boundaries have zero
limiting mass, which gives the stated counts.

A complementary bound works without choosing a subsequence.
Let $n_L(r)$ count the zeros of $Z_L$ in $|s-a_*|\le r$. Then
$$
 \frac{\sigma}{\pi}\ \le   \liminf_{r\downarrow0}\limsup_L\frac{n_L(r)}{rL\log 2}
 \ \le\
   \limsup_{r\downarrow0}\limsup_L\frac{n_L(r)}{rL\log 2}
 \ \le\ \frac{e\sigma}{\pi}.
$$
For the lower bound, apply (P8) to any sequence approaching the
outer lower limit, choosing $L_j$ large enough also to respect
the upper bound from each fixed-radius limsup up to $1/j$.
For the upper bound use Jensen's formula on radius $er$
around $a_*$. Each counted zero contributes at least one.
The center has $p_L(a_*)\ge1$, and on the circle use the
compact upper estimate at the real part and the first-order
expansion of P. The mean of $\max(0,\cos t)$ is $1/\pi$.

## 4. Scope of the obstruction

For (P1) a proof of zero density $o(rL)$ in this order of
limits at every $a\in[\kappa,1]$ would settle ordinary Collatz.
For (P2) the line phenomenon is equivalent to escape, since
without escape all its sums are the constant $2^L$. For the
minimum weight, when all minima are bounded by B, the strip
$|\Im s|\log B<\pi/2$ is zero free by positivity of the real
part of each summand.

No general bound of the required kind follows from the count
and range of the weights. For example $X-1+X^s$ has exactly
the zeros
$$
       s=\frac{\log(X-1)}{\log X}
                 +\frac{(2k+1)\pi i}{\log X},\qquad k\in\mathbb Z.
$$
It has the predicted line density at exponent 1. Ruling out
the transition requires additional information specific to the
ordinary trajectories.
