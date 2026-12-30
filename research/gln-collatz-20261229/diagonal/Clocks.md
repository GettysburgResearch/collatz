# Distinguishing all cycle ratios in one real and ternary sample

**Explore · PROPOSED, source-qualified.** One scalar sampled once per
ordinary lap detects both failure modes of positive integer Collatz.
A new cycle forces persistent oscillation. Escape lowers the mean.
In fact the sequence determines the total basin density at **each**
ratio of shortcut length to odd count. We give exact no-cancellation
and independence statements, including coincident ratios. The missing
step is a lower bound for the scalar. None of the GL claims is used.

**Priority and overlap.** In the archive, PR 237 already has
[weighted traces](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/TRACE.md),
[cycle-slope separation](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/LATTICES.md) and
[recovery of densities and independence](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/INVERSION.md).
In particular even the use of Gelfond–Schneider for the last point
has a precedent there. Read those files first for the general theory.
This note gives a variant sampled on the **fixed arithmetic progression**
$kD$, where precise aliasing matters, and Fejér inversion using only
this sampled, box-averaged sequence. The companion rational statistic
adds a pointwise estimate before averaging. These are not claims of
priority for the aggregate trace or for independence of its phases.

## 1. What is sampled

Use the shortcut $T(2m)=m$, $T(2m+1)=3m+2$. Use natural logs and put
$$
 D=\log(4/3),\qquad \nu=D/2,\qquad b_y=\log(1+1/(3y)).
$$
Let $G_i$ be independent with $\Pr(G_i=g)=2^{-g}$ on positive integers,
let $Z_n=\sum_{i=1}^n 3^{i-1}2^{-G_1-\cdots-G_i}$ and use the same
rational variable in the real and ternary places. At a positive
odd integer $y$ take the finite real measure
$$
 F^y=\lim_{n\to\infty}3^n\Pr(Z_n\in\cdot,\ Z_n\equiv y\bmod 3^n)
$$
in the weak topology. Define
$$
 B(t)=\sum_{y\ge1\ {\rm odd}} b_y
      \frac{F^y([y(1-e^{-t}),y])}{y e^{-t}},
 \qquad
 R_k=\frac1D\int_{kD}^{(k+1)D}B(t)\,dt.                         \tag{1}
$$
Only sufficiently large $k$ matter. The sample makes no restriction
on the starting value or terminal period and does not single out
the address 1. For each address the integrand can equivalently be
integrated in $t$ first. For $0\le z<y$ its kernel before the
factor $b_y/(Dy)$ is
$$
 \left(\min\{e^{(k+1)D},(1-z/y)^{-1}\}-e^{kD}\right)_+ .
$$
Use the continuous extension at $z=y$. In particular this integral
uses a continuous bounded function on $[0,y]$ at each fixed $k$.
This is an **iterated** construction, not a uniform finite-depth
error estimate.

Write $\rho$ for the natural density of all escaping starts, those
whose shortcut orbit tends to infinity. Write $d_C$ for the natural
density of the whole basin of a primitive positive cycle $C$.
Let $(p_C,q_C)$ count steps and odd departures in one lap, and
$r_C=p_C/q_C$. The conclusions are

* The limiting mean of $R_k$ is $\nu(1-\rho)$.
* $R_k$ converges if and only if there are no cycles besides
  $1\leftrightarrow2$. In that case it is constant for all
  sufficiently large $k$, even if there is escape.
* For every nonstandard ratio $r$ the sequence determines
  $\sum_{C:r_C=r} d_C$ from its nonconstant frequencies alone.
  The constant frequency then gives the remaining information.
* In particular a **single one-sided inequality**
  $\liminf_{k\to\infty} R_k\ge\nu$ is equivalent to the full
  positive integer conjecture. A strict deficit, if present,
  recurs on a set of bounded gaps with some fixed positive size.

The question of the lower bound is open. [PR 229, Annulus][annulus]
already has a sharp scalar criterion at **one address**. Its
oscillation is at the standard period even when other cycles exist.
Our aggregate distinguishes the causes of a deficit.

## 2. Inputs and finiteness

We use these proposed Collatz results from PR 246, with their
dependencies and review boundaries unchanged.

1. [Diagonal §§1–2][diag] gives the limit above, support on $[0,y]$
   and an **absolute** threshold $t_0$. For $t>t_0$, the ratio in
   (1) is zero at nonperiodic $y$. At $y$ on a cycle $C$ it equals
   a positive continuous function $g_y(t)$ of period
   $P_C=p_C\log 2-q_C\log3$. In distributions on the circle of
   length $P_C$,
   $$
       g_y-g_y'=\nu\mu_y,\qquad
       0<g_y(t)\le\frac{\nu d_C}{1-e^{-P_C}},
       \qquad \int_0^{P_C}g_y(t)\,dt=\nu d_C,                   \tag{2}
   $$
   where $\mu_y$ is a singular measure of mass $d_C$. This uses
   [Gauge][gauge]. The finite-sum measure here is the limit of
   the measures denoted $M_n^y$ in Diagonal.
2. [Flux §2][flux] and Gauge give positivity of each component
   density and countable additivity across the components for
   these particular densities. Thus $\rho+\sum_C d_C=1$, and
   $\rho>0$ if any single start escapes.

For clarity the elementary bounds needed on cycles follow here.
Take the product of the step ratios around one primitive lap. Then
$$
             P_C=\sum_{y\in C,\ y\ {\rm odd}} b_y>0.             \tag{3}
$$
The only ratio 2 is that of the ordinary cycle since $b_y\le D$
with equality only at 1. Also $P_C$ is absolutely bounded and tends
uniformly to zero with the least member of $C$. Indeed in
$[X,2X)$ for dyadic $X$ take $n=\log_2 X$ shortcut steps. The number
of starts with at least $0.55n$ odd departures is $O(X^{1-c})$ for
some $c>0$ by the parity permutation and the binomial tail. For the
permutation, adding $2^j$ preserves the first $j$ bits and switches
the next parity by the odd slope numerator. Every other start reaches
a number at most
$2X(3^{0.55}/2)^n+(3/2)^n$, a power saving. This uses the affine
intercept bound by the all-odd word. Their endpoints on cycles are
distinct because $T$ permutes the periodic points. Thus even the union
of all cycles has $O(X^{1-c'})$ members in the octave. Sum $1/(3y)$
over the dyadic tail. In particular $\sum_C P_C<\infty$.
At a fixed rational ratio $r=a/b$ in lowest terms every $P_C$ is a
positive integer multiple of $P_0(r)=a\log2-b\log3>0$. Hence that
ratio has only finitely many cycles.

## 3. Coincident ratios cannot cancel

For fixed $r$ sum $b_y g_y(t)$ over the odd members of cycles
at this ratio to get $B_r(t)$, extended periodically to all real
$t$. Choose a common period $L_r$, for instance the least common
multiple of the integer multiples in §2 times $P_0(r)$. With
$d_r=\sum_{C:r_C=r}d_C$ we have
$$
    \operatorname{mean} B_r=\nu d_r,\qquad
    \|B_r\|_\infty\le C_0 d_r,\qquad
    B_r-B_r'\text{ is a positive singular measure}.              \tag{4}
$$
Indeed (2) and (3) give the first two claims since
$P/(1-e^{-P})$ is bounded for the allowed periods. Repeat each
singular measure on the common circle and add with positive weights.
If $d_r>0$ the measure is nonzero. A constant function would give
an absolutely continuous measure, impossible. In particular this
argument does not need a nonvanishing first harmonic or uniqueness
of the cycle with prescribed $p,q$.

Put $A_r(s)=D^{-1}\int_s^{s+D} B_r(t)\,dt$. At ratio 2 this
function is exactly $\nu d_2$. At every other occupied ratio the
multiplier on the nonzero Fourier mode $m$ is
$$
       M_{r,m}=\frac{\exp(2\pi i mD/L_r)-1}{2\pi i mD/L_r}.
$$
It is nonzero, since $D/L_r$ rational would force $r=2$ by unique
factorization. Thus $A_r$ is nonconstant for every other occupied
ratio, and $R_k=\sum_r A_r(kD)$ for $kD>t_0$, with uniform absolute
convergence by (4).

## 4. Independence across ratios

Put $x=\log3/\log2$. It is irrational by unique factorization
and transcendental by [Gelfond–Schneider][gs], since $2^x=3$.
For any finite list of different nonstandard ratios the numbers
$1$ and $D/L_r$ are rationally linearly independent. The latter
are nonzero rational multiples of $(2-x)/(r-x)$. A rational
linear relation would hold identically in the indeterminate $x$
by transcendence. Take the simple pole at each distinct $r\ne2$.

It follows that for uniformly sampled $k=1,\ldots,N$, as
$N\to\infty$, $R_k$ tends in law to
$$
      \nu d_2+\sum_{r\ne2} A_r(U_r),
           \qquad U_r\ \text{independent uniform on }[0,L_r).
                                                                    \tag{5}
$$
Indeed every nonconstant joint character in any finite list has
mean tending to zero by geometric summation. Approximate continuous
functions by trigonometric polynomials and use (4) for the tail.
The limiting mean follows from (4), and the limiting variance is
the sum of the individual variances. It is positive as soon as
there is any other cycle. The lower limit is exactly
$$
   \nu(1-\rho)-
       \sum_{r\ne2}\big(\nu d_r-\min A_r\big).                    \tag{6}
$$
The lower bound follows by addition. To approach it, choose a
finite list with uniformly small remaining tail, and require the
phases to lie near the individual minima. Returns to this open
box have bounded gaps, since translates by nonnegative multiples
of the rotation cover the finite torus by density and a finite
subcover suffices. This proves the stated recurrence. All terms
subtracted in (6) are strictly positive at occupied ratios.

## 5. Recovering the masses

The frequency with phase $mD/L_r$ modulo 1, $m\ne0$, selects
exactly the $m$-th Fourier coefficient of $A_r$ by (4) and the
independence just proved. Take the limit of averages of $R_k$
times the negative phase. Divide by $M_{r,m}$ to recover the
corresponding coefficient of $B_r$. The period need not be
known. For a candidate ratio $a/b\ne2$ with $P_0>0$, do this
on the trial period $L=j!\,P_0$. For all sufficiently large $j$,
$L$ is a multiple of the common period. For an unoccupied ratio
all the extracted coefficients vanish. The same independence
holds with any such trial period.

On this trial circle form the trigonometric polynomials
$$
 W_n(t)=\sum_{0<|m|\le n}\left(1-\frac{|m|}{n+1}\right)
      \left(1-\frac{2\pi i m}{L}\right)
         \widehat B_r(m)e^{2\pi i mt/L},
$$
where Fourier coefficients use normalized length. Then
$$
                         \lim_n\min_t W_n(t)=-\nu d_r.           \tag{7}
$$
Indeed $W_n+\nu d_r$ is the Fejér convolution of the positive
singular measure in (4), using its periodic extension to length $L$
and normalized convolution. It is nonnegative. Its minimum must
tend to zero, since along any subsequence bounded below by a
positive constant the weak limit would dominate a positive multiple
of length. This contradicts singularity. Thus even without the
constant term the densities are determined. Taking the limiting
mean and subtracting the recovered masses gives $d_2$ after
normalization. This is an inversion with iterated limits, with
no claim of a stopping rule on finite data.

## 6. What to try to bound

The strength of the all-powers idea from [Source routes](../geometry/SourceRoutes.md)
here is exact separation of the actual scales. It supplies no
inequality in (6). In particular an upper bound for the variance
would deal with new cycles alone. A lower bound for the **mean**
would deal with escapes alone. One has to keep the order of limits
in (1) unless a separate quantitative diagonal estimate is proved.
The [finite version](Finite.md) gives rational test functions
and explicit cutoffs for both clocks.

[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[annulus]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ANNULUS.md
[gs]: https://encyclopediaofmath.org/wiki/Gel%27fond-Schneider_method
