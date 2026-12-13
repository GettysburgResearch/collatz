# A power error for the exact angular clock atom

**PROPOSED written theorem, source-qualified.** Use the notation
and inputs of [PAIRTIME](PAIRTIME.md). The two-point limit in
that note follows also from the more general convergence theorem
[FLOW (2)](../flow/FLOW.md). Here we quantify the exact atom,
with an estimate uniform in the tested integer difference and
both integer marks. The main steps are to integrate the
**twisted** energies before estimating the low conductors and
to invert the resulting finite Abel sums with an averaged error.

For $0\le b\le n$ put
$$
    Y_{n,b}(u)=S^{n-b}x,\qquad
    \pi_{b,*}=\begin{cases}
             \pi_* & (b=0),\\
             \nu_b &(b\ge1),
             \end{cases}
$$
where $\nu_b$ is the unit-conditioned stationary odd grid
law of [TRIADIC §2](TRIADIC.md), of mass $3f_{\rm real}(y)/3^b$
at each $y=a/3^b>0$ with a prime to six, using the stationary
real density $f_{\rm real}$. The clock $T_n$ still runs through
**all n gaps**. Thus the observed value $Y_{n,b}$ determines
the landing integer and the last b forward gaps exactly.

There exist absolute $c,C>0$ such that for $n\ge2$,
$|j|\le n^{1/2+c}$, and any $d\in\mathbb Z$,
$$
 \boxed{\displaystyle
    \left\|\Pr\{(Y_{n,b}(u),Y_{n,b}(2^j u))\in\,\cdot\,,\ \Delta=d\}
        -1_{d=0}P(j/\sqrt n)\,\operatorname{diag}_*\pi_{b,*}\right\|
                         \le C\left(\frac{1+b}{n}\right)^c.}                 \tag{1}
$$
The norm is the sum of absolute masses. Thus the probability
at $b=0$ of $0<|\Delta|\le n^{c/2}$ is $O(n^{-c/2})$, while the atom
at zero has the indicated order-one profile. For $d=0$ the
bound holds with **no restriction on j**. This is a power
error in n and does not approximate an individual off-center
lattice probability relative to its size.

## 1. Twisted conductor coefficients

Fix $|f|\le1$, possibly complex. In the proof f may be chosen
arbitrarily but is kept the same across all depths, as is b. Use
$H_n^\theta=e^{i\theta T_n}f(Y_{n,b})$, $E_r,D_r,G_r^\theta$ and
$c_j^\theta$ as in PAIRTIME, with
$h=h(r)=\lceil r^{1/512}\rceil$. Write $D_0=E_0$ for the
constant projection and use normalized Lebesgue measure
$d\lambda=d\theta/(2\pi)$ throughout. Set
$$
 \begin{split}
 C_{n,r}^\theta(l)&=
   e^{i\theta l}\mathbb E (D_rH_n^\theta)(u)
                  \overline{(D_rH_n^\theta)(2^l u)},\\
 a_r^\theta&=\frac1{\sqrt{8\pi}}
              \sum_{|j|\le r^{1/8}}e^{i\theta j}c_j^\theta,
           \qquad
 a_r(d)=\int e^{i\theta d}a_r^\theta\,d\lambda\quad (r\ge1).
 \end{split}
$$
In particular $a_r^\theta$ is real. No exclusion of resonant
angles is needed in the finite estimates below.
Define $a_r^\theta=0$ for $r<4b$, with $a_r(d)=0$ there
as well. For the other conductors, the estimates of PAIRTIME
apply unchanged. Indeed in the twisted transport with
target projection at $r\ge b$, the intermediate cut at
depth r still has to perform $r-b$ odd steps to observe
the mark, followed by b for the full clock. Both quantities
are read from the retained time and value. For DETAIL
at depth $r+h$, counted joins tested through $\lfloor r/3\rfloor$
still occur before this mark is read if $r\ge4b$. This
also applies to DETAIL (2) at depth n whenever $n\ge 8b$,
since the test there uses fewer than $n/2$ raw steps for
large n. These observations cover the additional dependence
of the mark throughout the proof.

Use [LAW (4)](../angle/LAW.md) with the changes in PAIRTIME.
Uniformly in $\theta$, for $r\ge4b$, at $l=0$, $t=n-r-h$ with
$r\le t\le r^{5/4}$, we have
$$
        C_{n,r}^\theta(0)=a_r^\theta/\sqrt t+O(r^{-1-\epsilon})
                                                                    \tag{2}
$$
for some absolute $\epsilon>0$. The proof there uses only
absolute values of the short correlations, together with
the geometric kernel and rapidly small transport error. Thus
its constants are uniform in f and $\theta$. Since the left
side is nonnegative, and sums to at most one over r for
fixed n, this gives
$$
 (a_r^\theta)_-\ll r^{-1/2-\epsilon},\quad
 \sum_{R\le r<2R}|a_r^\theta|\ll\sqrt R,\quad
 |a_r(d)|\le a_r(0)+O(r^{-1/2-\epsilon}).                            \tag{3}
$$
Take $t=r$ for the first estimate and $n=5R$ in the
second for sufficiently large integral R. The last estimate
is integration of the first.

We give details of a small enlargement of (2). Choose
$0<\delta<1/100$ sufficiently small, depending only on the
positive exponent $\eta$ of [DETAIL (1)](../angle/DETAIL.md).
Throughout
$$
       \max(4b,n^{1-\delta})\le r\le n-n^{1-\delta},\qquad
       |l|\le n^{1/2+\delta}
$$
there is $\epsilon_1>0$ with
$$
  C_{n,r}^\theta(l)=\frac{a_r^\theta}{\sqrt{n-r}}
                       e^{-l^2/(8(n-r))}
                           +O(n^{-1-\epsilon_1}).                 \tag{4}
$$
Indeed PAIRTIME §2 reduces to the convolution with kernel
$p_t(j-l)$ at rapidly small error in r. Here
$t\ge n^{1-\delta}/2$. For $|j|\le r^{1/8}$ the local
Gaussian estimate, its derivative and
$|c_j^\theta|\ll h/\sqrt r$ give an error
$$
      O\big((r^{1/8}t^{-3/2}+r^{1/4}/t)h/\sqrt r\big).
$$
For the remaining shifts restrict to $|j|\le 3n^{1/2+\delta}$
at rapidly small cost by the exponential moments of the
geometric differences. The range fits DETAIL (1).
On each dyadic interval with $|j|$ of order J the cost
is at most
$$
         C\frac{J r^{-\eta}}
                 {\sqrt t\sqrt r\min(J,\sqrt r)} .
$$
Since $J/\min(J,\sqrt r)\ll n^{2\delta}$, the sum is
$O(n^{-1+3\delta-(1-\delta)\eta}\log n)$.
Finally replacing t by $n-r$ in the leading kernel costs
$O(h t^{-3/2}|a_r^\theta|)$ by differentiation in t,
uniformly in l. The trivial bound
$|a_r^\theta|\ll r^{1/8}h/\sqrt r$ suffices. These
bounds prove (4) with room after decreasing $\delta$.

## 2. Removing the two ends

Take $n\ge 32(1+b)$, $m=\max(4b,\lfloor n^{1/10}\rfloor)$
and $R_n=\max(4b,n^{1-\delta})$. For some $\gamma>0$ we have
$$
       \sum_{r<R_n}\int C_{n,r}^\theta(0)d\lambda
         +\sum_{r>n-n^{1-\delta}}\int C_{n,r}^\theta(0)d\lambda
                                               \ll n^{-\gamma}+\sqrt{b/n}.   \tag{5}
$$
The upper end is [DETAIL (2)](../angle/DETAIL.md), applicable
as in PAIRTIME. For $m<r<R_n$ use (2)
when $t\le r^{5/4}$ and sum using (3). This costs
$O(n^{-\delta/2}+n^{-\epsilon/10})$. For larger t,
the norm is bounded by its value at $t=\lfloor r^{5/4}\rfloor$
plus a rapidly small error, by the twisted transport and
contraction. The squares cost
$O(|a_r^\theta|r^{-5/8}+r^{-1-\epsilon})$ and their sum
has a power saving by (3) on dyadic intervals.

It remains to estimate the projection at m. By [SIGNED (7)](../angle/SIGNED.md)
as twisted in PAIRTIME,
$$
         E_m H_n^\theta
           =K_\theta^{n-2m} E_m H_{2m}^\theta
                              +O_{L^2,A}(m^{-A}).                  \tag{6}
$$
For any character $\chi$ of the unit group at depth m,
the integral over $\theta$ of the squared multiplier of
$K_\theta^{n-2m}$ is $O(n^{-1/2})$, by the maximum atom
bound for the difference of two independent geometric totals.
Also
$$
 \sum_\chi\sup_\theta
      |\widehat{E_m H_{2m}^\theta}(\chi)|^2\ll \sqrt m .
$$
To see this expand by elapsed times $s=T_{2m}$ and use
Cauchy–Schwarz with weights $[1+(s-4m)^2/m]^{-1}$ of sum $O(\sqrt m)$.
The remaining sum of squares over characters and dates with
reciprocal weights is at most
$\mathbb E[1+(T_{2m}-4m)^2/m]=O(1)$ by projection and Parseval.
The moment estimate follows from
[TRIADIC (5)](TRIADIC.md), since the initial compact grid
law is dominated by a constant times the stationary grid
law by positivity of the real density on $(0,2]$.
Thus integrating (6) costs $O(\sqrt{m/n})$ in squared
norm, including the constant character. This proves (5).
In particular this argument never needs a quantitative
lower bound on distance from a resonant angle.

## 3. Averaged inversion

Decrease $\gamma>0$ in what follows whenever needed.
For every d put $V_d=1_{d=0}\pi_{b,*}(|f|^2)$. At l zero the
sum over all r of
$\int e^{i\theta d} C_{n,r}^\theta(0)d\lambda$ is
$V_d+O_A(n^{-A})$ for $n\ge32(1+b)$. Indeed the total energy before integration
does not depend on the phase. The single-input marginal
converges in sum norm with such an error by summing
[FLOW (4)](../flow/FLOW.md) after dropping the time, and
identifying the limit as there for $b=0$. For $b\ge1$,
use [JOINT (5)](JOINT.md) with
$\phi=\frac12 1_{(0,2]}$ at $n-b$ gaps and grid denominator
$3^b$. The unit condition persists on the numerators up to
this cut. Restrict to them and multiply both laws by $3/2$.

Use (4) at zero and (5). For the **full** discrete Abel
transform
$$
             B_n(d)=\sum_{1\le r<n}\frac{a_r(d)}{\sqrt{n-r}},
$$
we obtain
$$
            \sum_{n\le N}|B_n(d)-V_d|\ll N^{1-\gamma}+\sqrt{b N}.             \tag{7}
$$
For $n<32(1+b)$ use (3) and reverse summation in
$B_n$ to bound their whole contribution by $O(\min(N,1+b))$.
For larger n, the extension to $r<R_n$ costs
$O(n^{-\delta/2}+\sqrt{b/n})$ by (3) for each n. The other extension
costs in total at most
$$
      \sum_{r<N}|a_r(d)|\sum_{1\le j\le N^{1-\delta}} j^{-1/2}
                                      \ll N^{1-\delta/2}
$$
by (3). We do not assert a pointwise small error for this
second extension.

Write $A_m(d)=\sum_{1\le r\le m} a_r(d)$. Applying the
same kernel a second time gives
$$
    \sum_{m\le N}
       \left|\pi A_m(d)-2V_d\sqrt m\right|\ll N^{3/2-\gamma}+N\sqrt b.     \tag{8}
$$
In detail the convolution kernel at integer $l\ge2$ is
$$
          \sum_{j=1}^{l-1}\frac1{\sqrt{j(l-j)}}
                                   =\pi+O(l^{-1/2})
$$
by comparison to the integral on each monotone half, charging
the first and last mesh intervals separately. The endpoints
$l=0,1$ are covered by $O((1+l)^{-1/2})$ for the difference
from $\pi$. The resulting total error in (8) is
$O(\sqrt N\sum_{r\le N}|a_r(d)|)=O(N)$.
The transform of the constant is $2V_d\sqrt m+O(1)$ and
the cost of (7) is $O(N^{3/2-\gamma}+N\sqrt b)$.

In fact for some $\beta>0$, uniformly in d,
$$
             A_m(d)=\frac{2V_d}{\pi}\sqrt m+O(m^{1/2-\beta}+\sqrt m(b/m)^{1/4}).      \tag{9}
$$
Set $w=m^{-\gamma/2}+(b/m)^{1/4}$. We need only consider
$w<1/4$, using (3) otherwise. For $d=0$ choose one index
on either side of m at distances in $[mw,2mw]$ with error
$O(\sqrt m\,w)$ by (8) through $2m$. Between these
indices the total negative part is $O(m^{1/2-\epsilon})$
by (3). Sandwiching proves (9) at zero. For any other d
choose one such index. The sum of absolute values of
$a_r(d)$ between it and m is bounded by the increment
of $A(0)$ plus the same negative-part error by (3).
This proves (9) in general.

## 4. Restoring the angular shift

Take $0<\delta'<\min(\delta,\beta)$. We may suppose $n/(1+b)$
is sufficiently large, using the trivial bound otherwise.
Put $z=n^{-\delta'}+(b/n)^{1/4}$.
Use (4) through $r\le n(1-z)$, with the same lower endpoint
$R_n$.
The omitted upper end costs $O(\sqrt z)$ by DETAIL (2).
The lower end is covered by (5), since
$|C_{n,r}^\theta(j)|\le C_{n,r}^\theta(0)$ by Cauchy–Schwarz.
Thus
$$
  \int e^{i\theta d}\sum_r C_{n,r}^\theta(j)d\lambda
    = \frac{V_d}{\pi}\int_0^n
           \frac{e^{-j^2/(8(n-x))}}{\sqrt{x(n-x)}}\,dx
                                                   +O(((1+b)/n)^{c_0})    \tag{10}
$$
for some $c_0>0$. Indeed on the retained range partial
summation using (9) costs
$O((n^{-\beta}+(b/n)^{1/4})/\sqrt z)$.
The kernel in $n-x$ has at most one interior turning point
and supremum $\le (nz)^{-1/2}$ there. The removed
pieces of the limiting integral cost
$O(n^{-\delta/2}+\sqrt z)$. The integral divided
by $\pi$ is $P(j/\sqrt n)$ by LAW (9).

The left side of (10) is exactly the mass at $\Delta=d$
tested by $f(Y)\overline{f(Y')}$ at the indicated b. By polarization we may
use two different marks with unchanged power error.
For $d\ne0$ take constant marks to bound the entire mass.
At $d=0$ take f to have independent random signs on the
countable grid and average the estimate. This tests equality
of Y and $Y'$ at the same cost. Comparing with constant marks
shows off-diagonal mass $O(((1+b)/n)^{c_0})$. Test the first
coordinate alone by any bounded mark to conclude in sum norm.
For $|j|>n^{1/2+\delta}$ a tie at zero requires a deviation
of at least $|j|/2$ from $2n$ for one of the clocks, costing
every inverse power by TRIADIC (5) and domination. The proposed
main term there is rapidly small as well. Decrease c to fit
all exponents. This proves (1).
