# A single grade per trit address and a transition for every fixed difference

**PROPOSED written theorem.** The positive shortcut map is
$T(2u)=u,\ T(2u+1)=3u+2$. Let $N_n(k,y)$ count the binary words of
length $n$ with $k$ ones for which starting at zero and applying

\[
               r\longmapsto(3^b r+b)/2\bmod 3^k
\]

in chronological order for each bit $b$ yields $y\bmod 3^k$. Use inverse
two, the unique class at $k=0$ and zero counts for $k\notin[0,n]$.

## 1. One special case

Take **any** sequence $X\to\infty$, $\log X=o(n)$. For each positive
integer $y$ take the unique integer $k=k(y)$ with
$X\le 2^n y/3^k<3X$. Then

\[
 \boxed{\displaystyle
 \frac{\log X}{X}\sum_{y\ge1}
    |3N_{n+2}(k+1,y)-4N_n(k,y)|
       \longrightarrow 32\nu\varphi(1)\bar U .}                      \tag{1}
\]

Here $\varphi$ is the standard normal density,
$\nu=\log 2-\frac12\log3$, and

\[
 U_j(x)=\prod_{0\le i<j:\ T^ix\text{ odd}}
        \frac{3T^ix}{3T^ix+1},\qquad U(x)=\lim_j U_j(x),\qquad
 \bar U=\lim_{Y\to\infty}\frac1{\log Y}
                \sum_{x\le Y}\frac{U(x)}x.
\]

The right side of (1) is positive exactly if there exists an escaping
positive orbit. The left side uses ordinary integers, absolute values,
no endpoint exclusions and a finite sum. For example $X=n$ works.
An upper bound $o(n/\log n)$ for the unscaled sum on even one
unbounded subsequence at $X=n$ would rule out escape. **This bound
is open.** Extra cycles are a separate question, as in
[the two-coordinate spectrum](PRESSURE.md).

The inputs are the following written arguments from PR 237.
[TRIT §§1–3](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TRIT.md)
gives the inverse interpretation, the existence and positivity criterion
for $\bar U$, and the signed mass identity used below. The same signed
comparison with the mark of any union of components gives the individual
component masses, as in
[ENERGY](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/ENERGY.md).
[TAO (1)](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md)
supplies a translated interval comparison with both time and grade,
based on [Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
We do not assume Collatz, any growth law on escaping orbits or a
uniform bound on putative periods. The new step below is to take a
fixed-width band in the variable $\log(2^n y/3^k)$, with a matched
time and grade difference, and follow it right through the central
window.

## 2. The general formula

Fix $B>1$ and a finitely supported complex array $c_{a,b}$ on
$\mathbb Z_{\ge0}\times\mathbb Z$. Let $\pi_a$ be the fair binomial
mass of length $a$, extended by zero for negative length or grades
out of range. Put

\[
 L_s(t)=\sum_{a,b}c_{a,b}\pi_{s+a}(t+b),\quad
 h_d=\frac1{d!}\sum_t t^d L_0(t).
\]

Let $d\ge0$ be the first index with $h_d\ne0$. For $L_0=0$ one may
take any $d\ge0$ with $h_d=0$. Write $\operatorname{He}_d$ for the
probabilists' Hermite polynomial, so that
$\varphi^{(d)}=(-1)^d\operatorname{He}_d\varphi$.
Take $n,X\to\infty$ at **arbitrary relative rates**, and put
\[
 H=\log X,\quad M=\min(H/\nu,n),\quad
 z_*=\frac{2(\nu n-H)}{(\log3)\sqrt n},\quad
 I(z)=|\operatorname{He}_d(z)|\varphi(z).
\]
Then
\[
 \begin{split}
 &\frac{M^{d/2}}{(B-1)X}
 \sum_{\substack{k\in\mathbb Z,\ y\ge1\\ X\le 2^n y/3^k<BX}}
      \left|\sum_{a,b} c_{a,b}2^{-a}3^b N_{n+a}(k+b,y)\right|\\
 &\quad =
 2^d|h_d|\left(\int_{z_*}^\infty I(z)\,dz+
             \bar U\int_{-\infty}^{z_*} I(z)\,dz\right)+o(1).
                                                                    \tag{2}
 \end{split}
\]

For (1) use $B=3$, $c_{2,1}=4,\ c_{0,0}=-4$. Then $L_0$ has
coefficients $1,-2,1$ at $-1,0,1$, so $d=2$, $h_2=1$ and
$\int I=4\varphi(1)$. For $c_{0,0}=1$ alone, (2) gives the
undifferenced count, with limiting fraction $\bar U$ in the late
regime. The case $L_0=0$ gives savings of every power of $M$
for the unscaled expression divided by $X$.

## 3. Source expansion and local estimates

Write $Q_j(x)$ for the number of odd departures through $j$ steps.
Set
\[
 D(x)=\frac{3\mathbf1_{x\equiv2\bmod3}-1}{2x},\quad
 A_n(k,y)=\frac{3^k}{2^ny}N_n(k,y).
\]
By inverse legality and telescoping, $A_n(k,y)$ is the sum of
$U_n(x)/x$ over $T^nx=y,\ Q_n(x)=k$. The one-step expansion of
ENERGY (2), applied to every translate, gives
\[
 \begin{split}
 \mathcal G_n(k,y)&:=\sum_{a,b}c_{a,b}A_{n+a}(k+b,y)\\
 &=\frac{L_n(k)}y+
   \sum_{x>0}D(x)\sum_{j\ge0}\mathbf1_{T^jx=y}
             U_j(x)L_{n-1-j}(k-1-Q_j(x)).                            \tag{3}
 \end{split}
\]
All sums at fixed $n,k,y$ are finite. The quantity in (2) is
$M^{d/2}/(B-1)$ times the sum over the band of $e^\theta|\mathcal G_n|$,
where $\theta=\log(2^ny/3^k)-H\in[0,\log B)$.

For $s\ge0$, $L_s=\pi_s*L_0$. Put $m=(d+1)/2$. With
$z=(2t-s)/\sqrt s$ when $s>0$ one has
\[
 |L_s(t)|\ll (s+1)^{-m}\exp\!\left(-c\frac{(2t-s)^2}{s+1}\right),
 \qquad
 L_s(t)=2^{d+1} h_d s^{-m}\operatorname{He}_d(z)\varphi(z)
                              +o(s^{-m}) .                         \tag{4}
\]
The second estimate is uniform for bounded $z$. For details, the
Laurent polynomial $\sum_t L_0(t)w^t$ is divisible by $(w-1)^d$.
For the first inequality use the coefficient integral on
$|w|=e^\lambda$ with $\lambda=\epsilon(2t-s)/(s+1)$ and $\epsilon$
a sufficiently small positive constant. On the support $|\lambda|$
is bounded. The binomial factor divided by $|w|^t$ is bounded by
$\exp(-c(2t-s)^2/(s+1)-csu^2)$ at angle $|u|\le\pi$,
using $\log\cosh(\lambda/2)\le\lambda^2/8$ and
$|1+e^{\lambda+iu}|/(1+e^\lambda)\le e^{-c u^2}$.
The remaining factor costs $O((|\lambda|+|u|)^d)$.
Integrate and absorb polynomial factors in the Gaussian. The second
estimate follows on the unit circle at $u=2v/\sqrt s$ by dominated
convergence. The centered binomial tends to $e^{-v^2/2}$ and the
remaining factor to $h_d(2iv)^d$ after multiplication by $s^{d/2}$.
This also proves stability of (4) under bounded shifts in $s,t$.

Put $s=n-1-j,\ t=k-1-Q_j(x)$ at a source term in the band. The
exact height constraint is
\[
 \theta=(s+1)\log2-(t+1)\log3+\log x-\log U_j(x)-H.                 \tag{5}
\]
At most a bounded number of $t$ occur for each $x,j$. Write
$\Delta=\nu s+\log x-H$ and $v=1+\max(s,0)$.
Then
\[
 U_j(x)|L_s(t)|\ll v^{-m}
                 \exp[-c\min(\Delta^2/v,|\Delta|)].               \tag{6}
\]
Indeed put $\lambda=-\log U_j(x)\ge0$. If $\lambda\ge|\Delta|/2$
use $U_j$ itself. Otherwise $|\Delta+\lambda|\ge|\Delta|/2$
and apply (4), absorbing bounded shifts. There are only finitely
many possible negative $s$ and those have bounded support, giving
the same estimate.

## 4. Uniform removal of the long tail

The treatments of very early and later source dates must be
different at the transition in (2). Write $j$ for date, $l$ for
the octave $2^l\le x<2^{l+1}$ and $r_l=\lfloor l/4\rfloor$.
On one octave or any subinterval thereof, grouping $D(x)U_r(x)$
by $(Q_r(x),T^r x)$ with $0\le r\le r_l$ gives total absolute mass
\[
                          \ll_A(1+r)^{-A}                         \tag{7}
\]
for any $A>0$. To see this, $1-U_r(x)\ll2^r/2^l$ by $T^i x\ge x/2^i$.
Divide into intervals of length $2^{4r}$ with at most two short end
pieces, apply TAO (1) at time $r$ and use partial summation with
$1/(2x)$. Subintervals of length below $2^{2r}$ can use the trivial
estimate. This proves (7) also on the pieces of smaller length.
After grouping, all later grades and states agree within a group and
$U_j(x)/U_r(x)$ is common. Thus (6) applies to the common factors up
to an absolute constant, since $U_r$ is bounded below. In estimates
on one octave we can replace $\log x$ by $l\log2$ in (6).

Fix $J\ge1$. For dates $j>J$ with $j<r_l$ group at $r=j$.
At fixed $s$ the sum of the exponentials in (6) over all
$l\ge0$ is $O(\sqrt v)$ by comparison with a Gaussian and an
exponential series. Hence the total error in the scaled norm from
these early dates is at most
\[
 \ll_A M^{d/2}\sum_{J<j\le n+O(1)}
          (1+j)^{-A}(1+\max(n-1-j,0))^{-d/2}.
\]
For $j\le n/2$ use $M\le n$, and beyond use $A>d/2+2$ or
arbitrarily larger. The upper limit of the error tends to zero as
$J\to\infty$.

For $j>J$ with $j\ge r_l$ group at $r=r_l$, paying (7) **once** for
each octave and summing (6) over the dates. The sum over
$s\ge-O(1)$ in (6) is $O((1+H-\log x)^{-d/2})$ if $\log x\le H$,
and $O(1)$ otherwise. Indeed for $W=H-\log x\gg1$ only
$s\asymp W/\nu$ matters up to exponentially small tails, and the
Gaussian there has width $O(\sqrt W)$. For bounded or negative $W$
there is an exponential tail in $s$. Thus the scaling $M^{d/2}$
costs only a bounded factor overall if $\log x\le H/2$. For
$\log x>H/2$ use (7) with $A>d/2+2$ and $M\le H/\nu$.
Consequently, **after retaining dates through $J$ in full**, the
remaining sources may be cut to finitely many whole octaves with
arbitrarily small upper limiting error as first the cutoff and then
$J$ grow. These bounds apply to the norm itself by the reverse
triangle inequality.

## 5. Dates through J

For each fixed $J$, in the terms $0\le j\le J$ replace
$L_{n-1-j}(k-1-Q_j(x))$ by $L_n(k)$. By (4) the $\ell^1$ error
over $k$ in each of the finitely many translations is
$o(n^{-d/2})$. The inverse weights at each $y$ for fixed $j$ are
$O_J(1/y)$ in absolute sum, by $U_j(x)/x=3^{Q_j(x)}2^{-j}/y$.
And for each $k$, $\sum_y 1/y=O_B(1)$ over the band.
This justifies the replacement in the scaled norm.

Combining with the first term of (3) gives
$R_{J+1}(y)L_n(k)/y$ where
\[
       R_{J+1}(y)=y\sum_u A_{J+1}(u,y).
\]
Indeed sum the unfiltered source expansion over the grade at
time $J+1$. This factor is nonnegative, periodic in $y$ of period
$3^{J+1}$, and has mean one over a period by counting the words.
Hence, writing $Y=X3^k/2^n$,
\[
 \sum_{Y\le y<BY} R_{J+1}(y)e^\theta/y
                 =(B-1)+O_{B,J}(1/Y)\quad(Y\ge1).
\]
For $Y<1/B$ the sum is zero. Since $\log Y=(k-n/2)\log3-(\nu n-H)$,
the total error in replacing the sum by
$(B-1)\mathbf1_{(2k-n)/\sqrt n\ge z_*}$ is
$O_{B,J}(n^{-1/2})$ in the scaled norm. Use (4) and sum a geometric
tail, allowing boundedly many grades in the transition.
The Gaussian Riemann sum in (4) gives the first integral of (2)
with a factor $(M/n)^{d/2}$. That factor may be dropped, since
either $M/n\to1$ or the upper integral tends to zero on subsequences
bounded away from this ratio.

## 6. The finite sources after J

A fixed nonescaping $x$ has $U_j(x)\to0$. Its contribution vanishes.
For example split off finitely many $j$ first, each costing
$O_x(n^{-1/2})$ after scaling by (4). On the rest use the same
bound (6) with $U_j^{1/2}$ in place of $U_j$ and take the supremum
of the other half. The sum estimate in §4 for fixed $x$ applies.

For escaping $x$, $U_j(x)\to U(x)>0$. Then the height offset
$\log(x/U_j(x))$ in (5) is bounded and converges. Endpoints
$T^j x$ are distinct and have summable reciprocals by the
simple-path estimate of
[CURRENT §4](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/CURRENT.md).
Thus the contribution from §5 on the support of any fixed finite
list of escaping sources is $O_J(n^{-1/2})$ in the scaled norm,
with a constant depending on the list.

Within each escaping component of that list choose one ray.
All sites on each other ray, apart from a finite initial part, agree
with sites on it after a fixed time shift, and the corresponding
$Q_j$ differ by a fixed integer. At the **same physical cell**,
$s,t$ for the different contributions thus differ by bounded shifts.
Using (4), (6) and $U_j(x)\to U(x)$, the common packet may be
factored with signed coefficient $\sum_x D(x)U(x)$ over the list
in that component. To see the error bound explicitly, put $S=H/\nu$.
If $n<S/2$ all these packets are exponentially small by (6).
Otherwise only $|s-S|\le C\sqrt S$ matters up to a bound tending
to zero as $C\to\infty$, by §4. On this window (4) gives uniform
error $o(S^{-m})$ for bounded shifts, and there are $O_C(\sqrt S)$
sites with boundedly many grades each. Finitely many missing initial
or final dates cost $O(S^{-1/2})$ or less. The same count justifies
replacing $U_j$ by its limit after dropping bounded $j$.

## 7. The moving band on one ray

On $|s-S|\le C\sqrt S$ put
$z_s=2\nu(s-S)/((\log3)\sqrt S)$. The $z$ in (4) equals
$z_s+o(1)$ uniformly for the boundedly many grades in the band by
(5). Their weights add to the periodization
\[
   \sum_{t\in\mathbb Z} e^{w_s-t\log3}
                \mathbf1_{0\le w_s-t\log3<\log B},\qquad
   w_s=(s+1)\log2-\log3+\log(x/U_j(x))-H .
\]
Its mean over a period is $(B-1)/\log3$. We can replace it by its
mean in the Riemann sum. Indeed the rotation by $\log2$ modulo
$\log3$ is irrational, and averages over any interval of integers
of length tending to infinity converge uniformly in the initial
phase for a bounded periodic function with finitely many jumps.
This follows by continuous upper and lower approximations and the
finite geometric sum for nonconstant Fourier modes. Replacing
$\log(x/U_j(x))$ by its limit is allowed by the same argument with
a small enlargement of each discontinuity interval, discarding
bounded $j$ first. For the continuous weight $I(z_s)$ use a fixed
fine partition of the bounded $z_s$ interval. The last incomplete
piece can be made arbitrarily short in $z_s$.

Along a subsequence on which $z_*$ tends to an extended real limit,
the upper endpoint $s=n-1-J$ gives the same limiting cutoff in
$z_s$ as $z_*$. If the lower integral of (2) has nonzero limit then
$M/S\to1$. The mesh $2\nu/((\log3)\sqrt S)$ and (4) therefore give
the scaled contribution of one unit packet as
\[
             \frac{2^d|h_d|}{\nu}\int_{-\infty}^{z_*} I(z)\,dz+o(1).
\]
This also holds for zero limiting integral by the Gaussian bound.
All extended limits were allowed, so this proves the assertion
without a convergence hypothesis on $z_*$.

Different components have disjoint supports. In the order of cutoffs
of §4 the sum of the absolute values of the finite signed coefficients
in §6 tends to $\nu\bar U$. Indeed (7) with $r=r_l$ gives summable
octave bounds after grouping by component and multiplying by the
remaining factor $U(T^r x)$. By TRIT §3 with the invariant component
indicator, each limiting coefficient is nonnegative, and their sum is
$\nu\bar U$. Combining §§5–7 proves (2).
