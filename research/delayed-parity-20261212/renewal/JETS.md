# A relative local expansion on almost the whole sublinear range

**PROPOSED written theorem.** The proof uses the trit comparison
[TAO (1)](../harmonic/TAO.md), hence
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7),
and the strict cells in [INTERVALS](INTERVALS.md).
It uses no supplied-state or dimension hypothesis.
Normalized inverse counts in strict cells have a binomial
profile to arbitrary **relative** polynomial precision, on
an interval of grades extending to every power below linear.
The main point is to apply an exact renewal identity to a finite
Taylor polynomial. This avoids requiring exponentially accurate
mixing in arithmetic progressions.

## 1. Result

For $T(2x)=x,\ T(2x+1)=3x+2$, let $q_i(x)$ count odd
departures on i steps. Fix $1/2<\beta<\log_3 2$ and define
$$
 D_i(x)=\beta i-q_i(x),\qquad R(t,k)=2^t3^{-k},\qquad
 \pi_t(k)=2^{-t}\binom tk.
$$
A cell at any positive integer z consists of the $x\ge1$ with
$T^tx=z$, $q_t(x)=k$ and $D_i(x)<D_t(x)$ for every $0\le i<t$.
On this cell put
$$
  B_{t,k}(z,I)=\frac1{R(t,k)}
       \#\{x\text{ in the cell}:z-x/R(t,k)\in I\}
$$
for any interval I, allowing infinite, empty and single-point
intervals and arbitrary endpoint conventions. Extend by zero
off the grade range. The limit
$\Lambda_z(I)=\lim_{t\to\infty}\sum_k B_{t,k}(z,I)$
is the measure in [MOMENTS §1](MOMENTS.md).
In particular it is uniformly bounded over z. Write
$$
 \Delta f(k)=f(k-1)-f(k),\qquad
 g_t(w;z,I)=\left(\frac2{1+w}\right)^t
                       \sum_k w^k B_{t,k}(z,I).
$$

There are bounded real functions $c_m(z,I)$ for $m=0,1,\ldots$
such that for **any** $\epsilon>0$, $A>0$ and a sufficiently
large fixed integer $M=M(\epsilon,A)$,
$$
 \boxed{\displaystyle
  B_{t,k}(z,I)=\sum_{m=0}^M c_m(z,I)\,\Delta^m\pi_t(k)
                     +O_{\beta,\epsilon,A,M}(t^{-A}\pi_t(k))
    \quad\text{if}\quad |k-t/2|\le t^{1-\epsilon}.}              \tag{1}
$$
This holds uniformly in z, I as $t\to\infty$. The coefficients are
$$
       c_m(z,I)=\lim_{t\to\infty}\frac{\partial_w^m g_t(1;z,I)}{m!},
          \qquad c_0(z,I)=\Lambda_z(I).
$$
In particular on this whole range
$$
                 B_{t,k}(z,I)
     =\pi_t(k)\big(\Lambda_z(I)+O_{\beta,\epsilon}
                      (|k/t-1/2|+t^{-1/2})\big).                 \tag{2}
$$
The error is relative to the binomial probability, which may
be as small as $\exp(-t^{1-o(1)})$ in the sense of fixed
powers arbitrarily close to one. An interval with tiny or zero
limiting mass need not have a small relative error compared
to its own mass. There is no claim of uniform relative error
out to a fixed noncentral slope.

The [Gaussian tails](TAILS.md) covered linear deviations as
well, with a weaker constant in the exponential rate. Here we
use **two different splittings**. Adding one step at the
source gives all derivatives at the center. Adding a whole
first-record piece at the target transports the resulting
polynomials to a positive tilt.

## 2. Source increments

Put $\lambda(w)=(1+w)/2$. Uniformly over all z and I,
$$
 \begin{split}
 E_{t,k}&=B_{t+1,k}-\tfrac12(B_{t,k}+B_{t,k-1}),\\
          \sum_k |E_{t,k}|&\ll_{N,\beta} (1+t)^{-N}
                                  \qquad(N>0).                   \tag{3}
 \end{split}
$$
Indeed each nonempty suffix of a strict segment has its
odd fraction below $\beta$. Its inverse multiplier exceeds
$e^{\gamma j}$ at length j with $\gamma=\log2-\beta\log3>0$.
Consequently the displacement b at any strict target lies in
$[0,C_\beta]$ by summing the odd shifts on suffixes. For a
single earlier grade h, the interval restriction on x is
$x/R(t,h)\in z-I$. The trit error on this interval is
$O_N((1+t)^{-N})$ by [INTERVALS (3)](INTERVALS.md).
The odd predecessor changes the displacement to
$b+1/(2R(t,h))$, crossing at most two endpoint bands
with $O(1)$ integers in each. This costs $O(e^{-\gamma t})$.
These observations give the two-sided difference except
for the new full-length strict check on prepending a step.
If this fails the old cell had $D_t\le1$. On any such
grade the number of old starts divided by $R(t,h)$ is
exponentially small. For instance take a small fixed
$\alpha_0>0$ with $\alpha_0\log2<\gamma/2$. At
$j=\lfloor\alpha_0 t\rfloor$ we must have
$q_j>\beta j-1$. The starts lie in an interval of length
$O_\beta(R(t,h))$. On periods of $2^j$ the initial j parities
are uniform, and the binomial tail and the last incomplete
period both give exponential savings. Summing the bounds
over grades, with room to increase N, proves (3).
This is the argument of INTERVALS §1 without dropping the
terms from the last strict check.

From
$$
       g_{t+1}(w)-g_t(w)
             =\lambda(w)^{-t-1}\sum_k w^k E_{t,k}                 \tag{4}
$$
all derivatives of every fixed order at $w=1$ converge with
error $O_{m,N}((1+t)^{-N})$ for each N. Indeed an m-th
derivative costs $O_m((1+t)^m)$ in (3). This proves existence
and uniform boundedness of the coefficients. For $m=0$ the
identity with $\Lambda_z(I)$ follows also from weak convergence
and the absence of atoms in MOMENTS. Write $J_{t,M}(w)$ for
the Taylor polynomial of $g_t$ at 1 through degree M. For a
fixed M these polynomials and any fixed number of derivatives
are bounded on $|w-1|\le1/2$ independently of $t,z,I$.

## 3. The target renewal

A primitive segment has positive length h, $D_h>0$ and
$D_i\le0$ for all $0\le i<h$. Every strict segment splits
uniquely into a concatenation of primitives, by cutting at
each strict new record of D. Conversely any concatenation
of primitives ends at a strict new record. The record dates
remain the same internal boundaries under concatenation,
by additivity of scores on consecutive segments.

We describe the operator at the target end. On bounded
functions f of $(z,I)$, let $\mathcal R_t(w)$ sum over all
strict paths from x to z of length t, writing $k=q_t(x)$ and
$b=z-x/R(t,k)$. Its summand is
$$
          \lambda(w)^{-t} w^k R(t,k)^{-1}
                    f\big(x,R(t,k)(I-b)\big).                   \tag{5}
$$
For $h\ge1$ use $\mathcal P_h(w)$ for the same sum on
primitive paths only. In particular $\mathcal R_0$ is the
identity and $g_t=\mathcal R_t f_0$ with
$f_0(z,I)=\mathbf1_{0\in I}$. The composition rule for (5)
follows because the combined displacement is that of the
terminal segment plus that of the initial segment divided by
the terminal inverse multiplier. Thus, using the last
primitive,
$$
      \mathcal R_t(w)=
         \sum_{h=1}^t\mathcal P_h(w)\mathcal R_{t-h}(w)
                                      \qquad(t\ge1).              \tag{6}
$$
The ordering here has the terminal segment on the **left**.

On a fixed small complex disk $|w-1|\le r_0$ we have the
operator norm estimate
$$
               \|\mathcal P_h(w)\|_{\infty\to\infty}
                                      \ll e^{-c h}.               \tag{7}
$$
At 1 this is the exponential count above with $D_h\le1$,
since a primitive reaches its first strict record in a step
of size $\beta$. Taking $r_0$ small absorbs the factor
$|\lambda(w)^{-h}w^k|$. This bound also holds on the circle
$|w|=r$ for the sums with normalization $\lambda(r)^{-h}$
when r is real and sufficiently near one. For real $r>0$,
positivity gives the exact identity
$$
          \|\mathcal R_t(r)\|_{\infty\to\infty}
                    =\sup_z g_t(r;z,\mathbb R).                  \tag{8}
$$
In particular no lower bound on a harmonic function or
division by a possibly small mass is needed.

## 4. Transporting the Taylor polynomial

Suppress M in $J_t=J_{t,M}$. For $t\ge1$ set
$$
              e_t(w)=J_t(w)-\sum_{h=1}^t
                                 \mathcal P_h(w)J_{t-h}(w).
$$
This function vanishes through order M at 1 by (6), applied
to $f_0$. By (7) the sum is uniformly bounded on a disk of
fixed radius. Thus on half that disk,
$$
                          \|e_t(w)\|_\infty\ll_M |w-1|^{M+1}.    \tag{9}
$$
The identity (6) inverts the renewal difference, giving
exactly
$$
        g_t(w)-J_t(w)=-\sum_{i=0}^{t-1}
                            \mathcal R_i(w)e_{t-i}(w).            \tag{10}
$$
This follows by substitution or finite induction from $J_0=f_0$.

First take w real, $w=r$ near one. With
$U_t=\|\mathcal R_t(r)\|_{\infty\to\infty}$ use (8)–(10)
to get
$$
 U_t\le C_M+C_M|r-1|^{M+1}\sum_{i<t} U_i,\qquad
 U_t\le C_M\exp(C_M t |r-1|^{M+1}) .                              \tag{11}
$$
The second estimate follows by induction with a geometric
sum. In particular when $|r-1|\le 6t^{-\epsilon}$,
$(M+1)\epsilon>1$, all $U_i$ with $i\le t$ are bounded.
For any complex $w$ with $|w|=r$ in the small disk, multiply
(10) by $(\lambda(w)/\lambda(r))^t$. The operator
$(\lambda(w)/\lambda(r))^i\mathcal R_i(w)$ is majorized
in absolute value by $\mathcal R_i(r)$. The other factor
$\lambda(w)/\lambda(r)$ has modulus at most one. Therefore
$$
 \left\|\left(\frac{\lambda(w)}{\lambda(r)}\right)^t
                  (g_t(w)-J_t(w))\right\|_\infty
                        \ll_M t |w-1|^{M+1} .                    \tag{12}
$$

## 5. The rest of the frequency circle

We may suppose $0<\epsilon<1/2$. Take $|r-1|\le6t^{-\epsilon}$
and write $w=r e^{iv}$, $-\pi\le v\le\pi$.
Use tildes on (5) and $g_s$ for normalization by
$\lambda(r)^{-s}$ at length s instead of $\lambda(w)^{-s}$.
This makes sense also at $w=-1$. Put
$L_0=\lfloor t^{\epsilon/2}\rfloor$.
For $|v|\ge t^{-\epsilon/8}$ we claim
$$
                     \|\widetilde g_t(w)\|_\infty
                                    \ll_{N,\epsilon} t^{-N}
                               \qquad(N>0).                     \tag{13}
$$
For $L_0/2\le s\le L_0$ this bound holds with
$\widetilde g_s$ on the left. In fact the recurrence (4)
in this normalization reads
$$
 \widetilde g_{j+1}
   =\frac{\lambda(w)}{\lambda(r)}\widetilde g_j
       +\lambda(r)^{-j-1}\sum_k w^k E_{j,k}.
$$
Up to $j=L_0$ the added term is $O_B((1+j)^{-B})$ for
every B by (3) since $|r-1|L_0=O(1)$. The multiplier is
bounded in modulus by $\exp(-c v^2)$ with an absolute
$c>0$. Iterate to s, using $s v^2\gg t^{\epsilon/4}$ for the
initial term and the errors with $j<s/2$, and summing
the other errors with B sufficiently large. This proves
the short estimate.

For the full length, split at the last primitive boundary
at or before $L_0$ steps from the source and at the next
boundary. The first boundary may be at zero. This gives
$$
 \widetilde g_t=
  \sum_{0\le s\le L_0}\ \sum_{L_0-s<h\le t-s}
       \widetilde{\mathcal R}_{t-s-h}
             \widetilde{\mathcal P}_{h}\widetilde g_s .           \tag{14}
$$
The first operator costs $O(1)$ by positivity at r and
(11), choosing one fixed M large enough. The second costs
$O(e^{-c h})$ by (7). The final factor is bounded by
positivity, and is $O_{N,\epsilon}(t^{-N})$ for
$s\ge L_0/2$ by the short estimate. The other terms have
$h>L_0/2$. Summing proves (13).

## 6. Coefficients at the saddle

For k in (1) put $r=k/(t-k)$ so $|r-1|\le6t^{-\epsilon}$
for t large. On $|v|\le t^{-\epsilon/8}$ use (12) with
$(M+1)\epsilon/8>A+3$. The coefficients in $J_t$ differ
from the corresponding $c_m$ by $O_{M,N}(t^{-N})$ for
arbitrary N. On the rest of the circle the error is also
$O_{\epsilon,A,M}(t^{-A-1})$ by (13) and the bound
$|\lambda(w)/\lambda(r)|^t\le e^{-c t v^2}$. We obtain
uniformly
$$
  \widetilde g_t(w;z,I)=
     \left(\frac{\lambda(w)}{\lambda(r)}\right)^t
      \sum_{m=0}^M c_m(z,I)(w-1)^m+O(t^{-A-1}).
$$
Integrate against $e^{-ikv}\,dv/(2\pi)$ and multiply
by $\lambda(r)^t r^{-k}$. The polynomial terms give
exactly the differences in (1). The multiplier is
$\asymp\sqrt t\,\pi_t(k)$ by Stirling at the mean of a
binomial with parameter $k/t$, so the error suffices.
For each fixed m the same integral bounded in absolute
value gives
$$
       |\Delta^m\pi_t(k)|
          \ll_m\pi_t(k)(|r-1|+t^{-1/2})^m,
$$
using $|w-1|\le |r-1|+O(|v|)$ and the Gaussian bound on
the multiplier. This proves (2).
