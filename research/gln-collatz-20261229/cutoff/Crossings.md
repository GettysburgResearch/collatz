# Separating all cycles from escape in a common frequency window

**Explore · PROPOSED · source-qualified.** Use
[Records](Records.md), [Third](../critique/Third.md)
and the nonperiodic first-arrival result from
[PR 246, Diagonal (7)][diag], with its inputs. Neither
of the required zero estimates below is known.

Let $d_1,d_N,d_E$ be ordinary natural densities of starts
in the standard cycle basin, all other positive cycle basins,
and all escaping components respectively. They sum to one,
and a nonempty class has positive density by the inputs of
[Components](Components.md). Take a smooth nonnegative
probability density $\psi$ supported compactly in $(1,4/3)$.
For $0\le r\le a=\log2$ put
$$
         F_r(u)=\frac1u\int_u^{e^r u}\psi(w)\,dw \quad (u>0),
                \qquad F_r(u)=0\quad(u\le0).
$$
The functions are supported in $[1/2,4/3]$, have all fixed
derivatives $O_j(r)$, and have integral r by reversing
integration. Write
$$
         G_r=\mathbf1_{r=a} F_r,\qquad
         J_r=\mathbf1_{0<r\le.18} F_r.
$$
For $r_\infty$ the limit drop computed on one infinite
fair tape, put $c_G=a\Pr(r_\infty=a)$ and
$c_J=\mathbb E[r_\infty\mathbf1_{0<r_\infty\le.18}]$.
With the notation of Records, $R_n=\log(n+7)$ and
$\nu=a-\tfrac12\log3$,
$$
\begin{aligned}
 \lim_n\mathcal K_n(F,R_n)&=-\nu d_E,\\
 \lim_n\mathcal K_n(G,R_n)&=\nu d_1-c_G,\\
 \lim_n\mathcal K_n(J,R_n)&=\nu d_N-c_J.                         \tag{X1}
\end{aligned}
$$
In each case one may discard words of length greater than
$8n$. Thus collapse to the standard cycle would follow from
the two inequalities $\limsup\mathcal K_n(F,R_n)\ge0$ and
$\liminf\mathcal K_n(J,R_n)\le-c_J$. Section 4 eliminates
the unknown reference constants by a calibration on a
forbidden interval of drops.

## 1. What a finite word counts

Use $R_j=x3^{Q_j}2^{-j}$ for the nominal orbit as in
[Halving](Halving.md), unrelated to the frequency cutoff
$R_n$ in (X1). At a positive odd launch x with last site
$u=R_t$ of grade n, the contribution to
$\mathcal I_n(F)$ is
$$
          \frac1x\int\psi(w)
               \mathbf1_{\{R_t<w\le\min_{0\le j<t} R_j\}}\,dw .
                                                                    \tag{X2}
$$
This follows from $M2^{-t}=u/x$ and the definition of r.
There is at most one such crossing along the entire path
at each threshold w. Signed negative launches contribute
zero.

For $x>1$ converging to one, the first crossing is exactly
at the first visit to one. Indeed any state before that
visit is at least two, so by (C60) its nominal value is
greater than $4/3$. The hit is a full halving. An escaping
path likewise never crosses. The launch 1 starts below all
the thresholds and never contributes.

On a nonstandard cycle basin every trajectory eventually
crosses, since each lap multiplies the nominal value by
$e^{-P}<1$. Any crossing must end at a repeated vertex,
by the same simple-path estimate. Thus the suffix contains
a whole lap, so $0<r\le P<.17819$ by Third. This is the
entire contribution from J, with no standard crossings.
In particular for all n,
$$
                    \mathcal I_n(F-G-J)=0 .                      \tag{X3}
$$

## 2. One fixed nonstandard basin

Fix its cycle and the finite list of off-cycle predecessors z
whose next step enters the cycle. For launches reaching z,
write $m$ for the grade at z and $w_0=R_{\text{at }z}$.
Then $.6676 z<w_0\le z$. Starting at z, write
$B_j=3^{Q_j(z)}2^{-j}$, including $B_0=1$.
Throughout this section the subscript j is the elapsed
time from z. Set
$$
  L_j(w_0)=\int\psi(w)\mathbf1_{\{w_0 B_j<w\le
                                  w_0\min_{i<j}B_i\}}\,dw ,
                       \qquad j\ge1 .
$$
These are continuous functions of $w_0$ and sum to one
on $[.6676z,z]$. Only finitely many j are needed for this
fixed z, since $z B_j$ eventually stays below one. The
prehistory through z stays above all thresholds and does
not affect the crossing. The finitely many launches starting
on the cycle itself cease to contribute as n tends to infinity.

At a given j take $m=n-Q_j(z)$. For n large this is
positive. By Diagonal (6)–(7), as $m\to\infty$ the measure
on $w_0$ counting odd arrivals of grade m at z with weight
$1/x$ converges weakly to a single measure of mass $\nu p_z$,
where $p_z$ is the density of starts visiting z. Indeed
$w_0=z-Z_m$, and $1/x=A_m/(z-Z_m)$ with denominator bounded
away from zero. Sum the limiting integrals of $L_j$ for
all the finitely many j. This gives $\nu p_z$ in total.
The incoming branches partition the basin up to the cycle,
so its limiting contribution is $\nu$ times its density.

## 3. The infinite union

One cannot automatically sum fixed-cycle limits. However,
every nonstandard contribution has a periodic integer
endpoint y. Cycles meeting $[1,Y]$ form a finite list, and
the contribution of all cycles outside it tends to zero
uniformly in n as Y grows by (R4), since $|F_r|\ll r$.
Thus $\mathcal I_n(J)\to\nu d_N$. For the standard cycle
use [Components (4)](Components.md) at one, or the same
argument on its incoming branch. This gives
$\mathcal I_n(G)\to\nu d_1$ and (X3) gives the limit for F.

The fair $r_n$ stabilizes almost surely since the gap walk
has strictly positive drift, so the two reference terms for
G and J tend to the stated constants. For F the reference
limit is $\mathbb E r_\infty=\nu$. Indeed consider the
running maximum of partial sums of $a-e\log3$ over fair
bits e. Its mean divided by time tends to $\nu$ by the
strong law and bounded increments. The last increment is
distributed as the positive part of the minimum of the
nonempty partial sums through that time by reversal.
These minima, truncated below at zero, decrease on the tape
to $r_\infty$. Summing expectations gives the assertion.
Now apply (R5), proving (X1).

## 4. A reference with no ordinary crossings

Let $L=F-G-J$. Then $c_L=\nu-c_G-c_J>0$.
Indeed $g_1=2$ followed by an independent tape with all its
partial log drops positive gives $r_\infty=\log(4/3)$,
strictly between $.18$ and a, with positive probability.
All three constants are approximable by fair bit counts
with exponentially small error from the remaining tape
by binomial tails. No ordinary trajectory is needed to
choose them. For clarity we can use the two normalized tests
$$
   U=J-\frac{c_J}{c_L}L,\qquad
   V=G-\frac{c_G}{c_L}L .
$$
By (X1) and (X3),
$$
    \lim_n\mathcal K_n(U,R_n)=\nu d_N,\qquad
    \lim_n\mathcal K_n(V,R_n)=\nu d_1 .
$$
The first and last expressions of (X1) distinguish escape
from a nonstandard cycle even if both are present. The
calibration absorbs the additive zero-mode terms into
the test weights. In particular the test for escape
in (X1) uses no adjustment and no cycle parameters.
It gives a necessary sign in one direction. Its reverse,
even along a subsequence, is not proved.

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
