# Subgaussian bounds at a translated primitive shell

**PROPOSED written theorem.** Use the continuous primitives
$\mathcal P$ and $W(u)=\mathcal P(u)-\mathcal P(3u)/3$
of [PROFILE](PROFILE.md) and [PRIMITIVE](PRIMITIVE.md).
Write
$$
     D_v g(u)=\frac{g(u+v)-g(u)}v,\qquad
     b=\lfloor\log_2(1/v)\rfloor,\qquad B=1+b,\quad 0<v\le1 .
$$
For every subinterval I of a period of length $0<|I|\le1$,
and $a=\lceil\log_2(1/|I|)\rceil$,
$$
 \boxed{\displaystyle
  \left(\frac1{|I|}\int_I |D_v W|^p\right)^{1/p}
                         \ll a+\sqrt{p B}\qquad(p\ge1).}          \tag{1}
$$
In fact there is **one nonnegative majorant at each b** for
all these v, with the same estimate. In particular on the
period, the fraction where any of the quotients at a given b
exceeds $t\sqrt B$ in absolute value is $O(e^{-ct^2})$.
The logarithmic growth set
$$
  \left\{u:\limsup_{v\downarrow0}
          |D_v W(u)|/\log_2(1/v)>\lambda\right\}
$$
has Hausdorff dimension at most $1-c'\lambda^2$ for
$0<\lambda\le1$ and contains **no binary normal number**.
These are upper estimates. At a random point the root mean
square is on the smaller scale $B^{1/4}$ by
[PROFILE_ENERGY](../trace/PROFILE_ENERGY.md) and (1) of
PRIMITIVE. At the original phase zero the unconditional
bound is $O(1)$ by PRIMITIVE. None of these estimates forces
the required cancellation there between two adjacent scales.

The new step is to telescope the fluctuation of the odd
periodization of f under doubling. It lets us pay only for
failures to get the same terminal parity on two affine arms.
We use PROFILE (4), [GRIDS (6)](GRIDS.md) and the survival
estimates in [FUSION §1](../probe/FUSION.md) with their inputs.

## 1. A bounded doubling coboundary

Let $F(t)=\sum_{z\in\mathbb Z} f(z-t)$ and
$H(t)=\sum_{x\ {\rm odd}} f(x-2t)$ on the circle of
length one. For functions on that circle set
$$
       Lg(t)=\frac13\sum_{l=0}^2 g((t+l)/3).
$$
All densities vanish on the nonpositive axis. There is a
bounded periodic function $\Theta$ with
$$
  H(t)=\tfrac12+\Theta(2t)-\Theta(t),\qquad
                    \Theta=\sum_{d\ge0}(L^d F-1).                \tag{2}
$$
Indeed the series converges absolutely uniformly by GRIDS
(6) and the variation bound there for the smoothed density,
applied to the full shifted mesh at $D=3^d$.
The pointwise stationary equation gives
$$
 \begin{split}
   H(t)&=F(2t)-\sum_{z\in\mathbb Z} f(2z-2t)\\
       &=F(2t)-F(t)+\tfrac13\sum_z f((2z-2t-1)/3)
        =F(2t)-F(t)+LH(t).
 \end{split}
$$
Here $3x-2l$ as x runs over odd integers and $0\le l\le2$
lists each odd integer once. The operator L commutes with
doubling, and $L^d H\to1/2$ uniformly by the same odd-mesh
argument. This proves (2).

## 2. An explicit majorant

For signed integer x use $E_j(x)=2(T^jx\bmod2)-1$.
For $h=0,1$ and $c\ge0$ integers, let $\sigma_{h,c}(x)$
be the first time when the starts $x,3^h x+c$ have the
same state and the same number of odd departures, with
h added to the second count. The only property needed at
a fixed x is that
$$
      |E_j(x)-E_j(3^h x+c)|\le2\mathbf1_{\sigma_{h,c}(x)>j}.
$$
This indicator depends only on x modulo $2^j$, since the
parity prefixes are known there and the input terms cancel
at every tie of the adjusted counts. Write
$$
 \begin{split}
     x_j(u)&=\lfloor2^j u\rfloor,\qquad Z_j(u)=E_j(x_j(u)),\\
     d_j(u)&=\sum_{h=0}^1\sum_{c\ge0}
          (1+c)^{-2}\mathbf1_{\sigma_{h,c}(x_j(u))>j}.
 \end{split}
$$
We show the pointwise bound
$$
      \boxed{\displaystyle
       |D_v W(u)|\ll \sqrt B+\sum_{j=1}^b d_j(u).}                 \tag{3}
$$

For $G_j(t)=\sum_{x\ {\rm odd}} f(x-2^jt)E_j(x)$, (2)
and the inverse-square envelope imply
$$
 G_j(t)=
   (\tfrac12+\Theta(2^jt)-\Theta(2^{j-1}t))Z_j(t)+O(d_j(t)).
$$
Indeed use $x=x_j(t)+c$, with $c\ge0$, and replace the
sign by $Z_j(t)$. Also
$|Z_{j+1}(t)-Z_j(t)|\ll d_j(t)$ since
$x_{j+1}=2x_j$ or $2x_j+1$ and the two images are
$x_j$ and $3x_j+2$. Summation by parts gives for any $n\ge1$
$$
       \sum_{j=1}^n G_j(t)=\tfrac12\sum_{j=1}^n Z_j(t)
                           +O(1+\sum_{j=1}^n d_j(t)).
$$
The same approximation with $G_j(3t)$ may use **the original**
$Z_j(t)$ throughout, with the same error. Indeed its labels
are $3x_j(t)+c$, $c\ge0$, with weights bounded by
$O((1+c)^{-2})$, and use the $h=1$ terms of $d_j(t)$.
Its multiplier uses $\Theta(3\cdot2^jt)$ and
$\Theta(3\cdot2^{j-1}t)$, and the same summation by parts
works.

Apply PROFILE (4) on $(u,u+v]$ and its triple, taking $b\ge2$
and keeping both date sums through $n=4B$. The later dates
and both alternating sums are $O(1)$ in normalized size by
that proof. The two main $Z_j$ sums cancel. For $j\le b$,
perform both replacements above with reference $Z_j(u)$
for all $u\le t\le u+v$. The possible change in the real
label is bounded by three, so the same weight bound and
summation by parts use only $d_j(u)$. For $j>b$ use $Z_j(t)$
as before. Allow a separate bounded summation endpoint in
each part. This gives
$$
 |D_v W(u)|\ll1+\sum_{j=1}^b d_j(u)
                 +\frac1v\int_u^{u+v}\sum_{b<j\le4B} d_j(t)\,dt .
$$

For $0\le i\le j$ and any dyadic interval J of length $2^{-i}$,
we have
$$
             \frac1{|J|}\int_J d_j(t)\,dt\ll(1+j-i)^{-1/2}.       \tag{4}
$$
Indeed the last $j-i$ bits of $x_j(t)$ are uniform. Survival
to j implies survival through $j-i$, so apply the binary
Haar bound for each offset c. For clarity, by FUSION §1 the
capacity is $O(1+c^{1/2})$ for $h\le1$, by the expected
future tie count bound there with exponent $1/2$.
Use FUSION (3) for $j-i\gg1+\log(2+c)$ with sufficiently
large implied constant, and the trivial bound otherwise,
still $O((1+c^{1/2})/\sqrt{1+j-i})$. These bounds are
summable against $(1+c)^{-2}$. This proves (4).
Cover the last integral in the preceding display by at most
two dyadic intervals of length $2^{-b}$ and apply (4).
Summing costs $O(\sqrt B)$, proving (3), also for smaller b
by boundedness of the quotients there.

## 3. All moments and exceptional points

Under uniform measure on a dyadic interval of length
$2^{-a}$, (4) gives at ordered dates
$a\le j_1\le\cdots\le j_p\le b$,
$$
     \mathbb E\prod_{i=1}^p d_{j_i}
                \le C^p\prod_{i=1}^p(1+j_i-j_{i-1})^{-1/2},
                     \qquad j_0=a .
$$
Condition on the preceding bits from last to first. For
$1\le p\le B$ integer, summing over the nonnegative gaps
with total at most B costs at most
$$
     e^p\left(\sum_{r\ge0}(1+r)^{-1/2}e^{-pr/B}\right)^p
                          \le(C'\sqrt{B/p})^p.
$$
There are at most $p!$ orderings. Earlier dates contribute
$O(a)$ deterministically. With the trivial bound for $p>B$
and rounding p up this proves (1) on dyadic intervals.
A general I is covered by at most three such cells. The
majorant in (3) works simultaneously at all v in this band.
Taking p comparable to $t^2$ with a small constant proves
the stated tail bound.

For the dimension assertion, the majorant in (3) is constant
on each half-open dyadic cell of length $2^{-b}$. At level b
the cells witnessing a quotient larger than $\lambda b$
therefore number $O(2^b e^{-c\lambda^2 b})$ per unit interval.
Summing their s-powers of diameters proves the claim.
Finally for any fixed r and $j\ge r$, bound $d_j$ by the
same weighted survival indicators through r, depending on
only the last r digits of $x_j(u)$. For a binary normal
number their time average tends to the uniform expectation
at that r, which is $O((1+r)^{-1/2})$ by (4). Let r tend
to infinity and use (3). This gives the normal-number
assertion without any rate of normality.
