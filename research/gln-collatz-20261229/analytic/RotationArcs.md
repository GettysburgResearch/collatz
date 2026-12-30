# Uniform local spectral limits at every rotation center

**Explore · PROPOSED · source-qualified.** The inputs are
[Spectrum](Spectrum.md), [Nominal](Nominal.md) and
[Dilation](Dilation.md), including the two-pair estimate
and the angular argument there. We keep track of the
finite Fourier ranges in the latter argument. At center
zero for fixed power scales the previously known local
formula is [PR 239, Wider (1)][wider] for the nominal profile
and [Twist (2)][twist] at twist zero for the step residual.
We obtain a uniform local limit with the density at the
actual center, on moving arcs at arbitrary locations including
all slowly shrinking scales. The allowed power above one half
here can be very small.

## 1. Result

Write $A(n)=C(n)$ from Spectrum or $A(n)=c_n$ from
Nominal, with the corresponding assumptions on the
Boolean mark F. Let $g=b_*$ or $g=d_*$ be the continuous
density of Dilation respectively. Put
$K_0=2\sqrt{(1-\gamma/2)/\pi}$, $\gamma=\log_2 3$,
$V=p(1-p)$ with p the ordinary mean of F.
For $n\ne0$ let $m_n=\lfloor\log_2 |n|\rfloor$,
and write $\langle v\rangle$ for reduction to
$[-1/2,1/2)$. There exists $\tau>0$ such that whenever
$H\to\infty$ and $H\le M^{1/2+\tau}$ we have
$$
 \boxed{\begin{split}
  \frac H{\sqrt M}\sum_{n\ne0}|A(n)|^2
    \Phi\big(m_n/M,H\langle n\gamma-u\rangle\big)
   &=K_0 V g(u)
       \int_0^\infty\int_{\mathbb R}\Phi(x,z)\,
                                   \frac{dx\,dz}{\sqrt x}
          +o(1)
 \end{split}}                                                     \tag{A6}
$$
uniformly in the circle point u. Here $\Phi$ is continuous
and compactly supported on $(0,\infty)\times\mathbb R$,
extended by zero. The statement includes indicators of
fixed rectangles in that domain with any endpoint
conventions. The coefficient at zero is
$V\sqrt{(1-\gamma/2)/\pi}$ by (D6).

For **all** $M,H\ge1$ we have
$$
    \sup_u\sum_{\substack{1\le |n|<2^M\\
                         \|n\gamma-u\|\le1/H}}|A(n)|^2
                              \ll 1+\sqrt M/H.                   \tag{A7}
$$
Here $\|\cdot\|$ is distance to the nearest integer.
For $H=o(\sqrt M)$ one can consequently use (A6)
for continuous compactly supported tests on
$[0,\infty)\times\mathbb R$, including boxes touching
$x=0$. At $H/\sqrt M\to t\in(0,\infty)$ and **fixed** u
the formula on this enlarged domain for continuous tests
must include the following extra term if
$u=n_0\gamma\bmod1$ for a nonzero integer $n_0$,
$$
                        t |A(n_0)|^2\Phi(0,0).                   \tag{A8}
$$
There is no such term otherwise. These statements do not determine whether the variance vanishes.

## 2. A finite version of the two-shift estimate

For either signal Q, equal to R or $R'$ above, define
$$
   b_l(h,k)=\sqrt l\int_0^1 Q(l+v)Q(l+h+k\gamma+v)\,dv
                       \qquad (l\in\mathbb N,\ l\ge1).
$$
For some $\omega,\eta>0$ with $\omega<1/10$, uniformly
over large dyadic K and $l\ge K^{2-\omega}$,
$$
      \sum_{K\le k<2K}\sum_h |b_l(h,k)|\ll K^{-\eta}.             \tag{A9}
$$
To verify this, put $\sigma$ as in (D13) and take
$0<\omega<\min(1/10,\sigma/10)$, keeping the choices
$\delta<\min(1/100,\sigma/40)$ and $\epsilon<\sigma/8$
there. The proof of (S8) works at finite l with at most
an extra factor $O((1+|h+k\gamma|)^{1/4})$, by
$l\le(1+|l+h+k\gamma|)(1+|h+k\gamma|)$.
Below the lower support the integral is zero. This
handles $|h+\lfloor\gamma k\rfloor|> K^\delta$.

On the remaining indices repeat Dilation §§2–4 with
physical octave $m=l$. We detail the uniformity checks.

* Both physical log sizes are $l+O(K^\delta)$. All shifts
  and block sizes in (D9) have logs $O(K^\delta)$.
  Thus the same proof gives its bounds before the
  limsup, with constants independent of K. The binary
  period errors in Window and Nominal are exponentially
  small in l, the short blocks occupy a vanishing fraction
  of either octave, and the estimates for changes inside
  one unit cell are uniform in the physical size.
* In (D11) use the same $m_0=K^2$ for the block theorem,
  but take
  $d=\min(\lfloor K^2/(\log(2m_0))^4\rfloor,\lfloor l/20\rfloor)$.
  Then $u_*\gg K^{2-\omega}$ for large K, since the block
  multiplier is fixed. All scales still exceed the
  minimum in Pairs (4). The alignment and initial costs
  use $O(K)$ dates and at least $l/6$ dates remain.
  The scaled survival cost after the block product is
  bounded by
  $C(B^2/j)(\log K)^2(j/u_*)^{1-\xi}\sqrt{u_*}$,
  with $j\asymp K$. This is
  $O_\epsilon(B^2 K^{-1+\omega/2+\epsilon})$
  by exactly the choice of $\xi$ there. The discarded
  prefix cost $O(K^{-18})$ still holds. The records
  and survival indicators are computed with
  $l/3+O(K)$ binary digits, so the actual complete-period
  errors, even after summing lists of length
  $\exp(O(K^\delta))$, are exponentially small in l.
* The averaging and list estimates in (D12)–(D13) have
  no dependence on l. The sole new loss $K^{\omega/2}$
  fits the final calculation since
  $5\delta+\epsilon+\omega/2<\sigma/2$.

The proof uses only boundedness of labels and their agreement
on counted joins above the fixed cutoff. Thus (A9) holds for
the actual F including $V=0$, without dividing by its variance.

## 3. Weighted coefficients over a range of octaves

For integers $1\le J<M$ put
$$
     W_{J,M}(k)=\sum_{J\le m_n<M}|A(n)|^2 e(nk\gamma).
$$
For large dyadic K and $J\ge K^{2-\omega}$ we claim
$$
       \sum_{K\le k<2K}|W_{J,M}(k)|
             \ll K^{-\eta}\sqrt M+K/\sqrt J .                   \tag{A10}
$$
Use $S(v)=\sum_{J\le l<M} Q(l+v)$ on the circle.
The replacement of the spectral expression by
$\int_0^1 S(v)S(v+k\gamma)\,dv$ costs $O(J^{-1/2})$
uniformly in k. Here is a more precise version of (S9)
giving this order. On band m the coefficient vector
$\mathbf1_{J\le m_n<M}A(n)$ and the vector $\widehat S(n)$
have norms $O((1+m)^{-1/4})$ by (W1) or (N7) and (N9).
Use zero at frequency zero in the first vector.
Their difference has norm at most
$$
  C_D (1+m)^{-1/4}
       \big((1+|m-J|)^{-D}+(1+|m-M|)^{-D}\big)
$$
for every D. Indeed sum (W1) or (N7) on the discarded
side of the two time cuts for that band, using
$(1+m)/(1+|l|)\le1+|m-l|$ and a larger exponent.
The coefficient correction (N9), including the
$O(1/|n|)$ term to match $c_n$, has arbitrary power
decay in the band index and enters only within the cuts.
Multiply the difference norm by the sum of the two
norms and sum m to prove the replacement cost.

Put $\theta=\{k\gamma\}\in[0,1)$. In the second S
sum use $Q(l'+v+\theta)$ without circle reduction.
This changes the sum only for $v\ge1-\theta$ by
the difference of two terms from the ends. Their
integrated products with the first sum cost
$O(J^{-1/2})$ by (W1) or (N7) on partial intervals,
multiplying the band norms as above. It is important
to unwrap only $\theta$, independent of the size of
the integer part of $k\gamma$.

The correlation now has terms
$l^{-1/2} b_l(h,k)$ with
$h=l'-l-\lfloor k\gamma\rfloor$. Sum absolute values
over the second dates and over k using (A9), then sum
$l^{-1/2}$ over the first dates. Including the two
replacement costs gives (A10).

## 4. Every center

Take $J/M_0\to a,\ M/M_0\to b$ with $0<a<b<\infty$.
Choose $\tau>0$ so small that
$(1/2+2\tau)(2-\omega)<1$.
For $|k|\le M_0^{1/2+2\tau}$,
the coefficients $M_0^{-1/2}W_{J,M}(k)$ converge in
sum norm on this increasing range to the corresponding
coefficients of
$$
                    2K_0 V(\sqrt b-\sqrt a)\,g(u)\,du .
$$
Indeed at each fixed k this follows by subtracting
the limits in (S1) or (N1). Above a large fixed index
the uniform sum is small by (A10) summed dyadically and
by symmetry, since $M_0^{1/2+2\tau}/M_0\to0$.
The limiting series is absolutely summable by (D7).

For a fixed compactly supported smooth test f on the
real line, the circle test $H f(H\langle s-u\rangle)$
has coefficients of absolute value $|\widehat f(k/H)|$
for H large. Above $M_0^{1/2+2\tau}$ their total absolute
sum tends to zero for $H\le M_0^{1/2+\tau}$ by rapid decay.
All the normalized measures have bounded mass. Hence the
test integrals converge uniformly in u to the indicated
density evaluated at u times $\int f$, by the preceding
sum norm convergence and uniform continuity. By smooth
majorants and minorants one gets the same result on
intervals, including any endpoints. Step approximation
on compact rectangles and positivity now give (A6),
since $2(\sqrt b-\sqrt a)=\int_a^b x^{-1/2}\,dx$.
This argument uses integer-rounded log-frequency cuts,
allowing either rounding direction.

## 5. Keeping the low end and the fixed harmonics

For H large use $J(H)=\lceil H^{2-\omega}\rceil$.
On the part $J(H)\le m_n<M$, the sum in (A7)
is bounded uniformly in u by
$$
                       C(\sqrt M/H+1/\sqrt{J(H)}).               \tag{A11}
$$
If this range is empty we may use zero. Otherwise
majorize the indicator of $\|s-u\|\le1/H$ by an
absolute constant times
$|\sum_{j=0}^{L-1}e(j(s-u))|^2/L^2$ with
$L=\lfloor H/4\rfloor$. The coefficients have modulus
at most $1/L$. Apply (A10) to the dyadic ranges up to L,
using the total bound $O(\sqrt M)$ for bounded indices,
including zero. Real M can be rounded upward.

For the rest, replace H by $H^{1-\omega/4}$ and M by
$\min(\lceil M\rceil,J(H))$. This only enlarges the
remaining test. Iterate until H falls below a fixed large
threshold B. At each step after the first the bound in
(A11) costs $O(H_{\rm prev}^{-\omega/4})$ where $H_{\rm prev}$
denotes the preceding width parameter. These costs sum
to $O(B^{-\omega/4})$ because the logs decrease in a fixed
geometric ratio. At the end M is at most
$\lceil B^{(2-\omega)/(1-\omega/4)}\rceil$. This proves
(A7) for large H on fixing B. For bounded H use the
total bound.

We give the endpoint details to distinguish weak limits
on $x>0$ and $x\ge0$. For $H=o(\sqrt M)$, the mass in
(A6) from $m_n<\epsilon M$ and bounded z is
$O(H/\sqrt M+\sqrt\epsilon)$ by (A7). For
$H/\sqrt M\to t>0$, apply the iteration instead of its
final bound, starting at $\lceil\epsilon M\rceil$
and at H divided by a fixed constant to cover the z
support. Beyond the final fixed cutoff depending on B
the **scaled** contribution is
$O_t(\sqrt\epsilon+B^{-\omega/4})$. For a fixed u the
finitely many indices through that cutoff eventually
miss the z support except at $n\gamma=u\bmod1$, and
there is at most one such n. This gives (A8) on sending
$\epsilon$ to zero and B to infinity. At varying centers
the bound (A7) remains valid but the fixed-harmonic
term can depend on the motion of the center.

[wider]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/WIDER.md
[twist]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TWIST.md
