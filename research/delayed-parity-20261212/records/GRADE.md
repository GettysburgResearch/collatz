# An ordinary count and persistent differences between adjacent grades

**PROPOSED written theorem.** Use the ordinary shortcut map
$T(2v)=v$, $T(2v+1)=3v+2$. Let $q_i$ count the odd departures
from a positive start x in its first i steps. Read a binary
word of length n and report just **one integer**,
$$
 t=\min\operatorname{argmax}_{0\le i\le n}(11i-20q_i),
                  \qquad
 K_n=\begin{cases}q_t&t\le n-2,\\-1&t>n-2.\end{cases}
$$
Reserve the last two positions for testing the maximum.
There is no target condition. Sample x uniformly on the
integers in $[X,2X)$ and set
$$
 \gamma=\log_2 3,\quad\kappa=2-\gamma,\quad
 L=\log_2 X,\quad k_*=L/\kappa,\quad T_*=2k_*,
 \qquad p_k=\Pr(K_n=k).
$$
Take $n=\lfloor T_*\rfloor$ unless stated otherwise.
Let $d_E$ be the logarithmic density of starts missing 1
and $\nu=(\log 2)\kappa/2$. Both the ordinary index and
the sample interval are fixed **before** seeing the paths.

## 1. Three forms of the result

* **One grade.** Put $k=\lfloor k_*-\log_2 L\rfloor$.
  With $\phi$ the standard Gaussian density,
  $$
     \boxed{\displaystyle
      \nu d_E\le\liminf\frac{\sqrt{T_*}\,p_k}{2\phi(0)}
            \le\limsup\frac{\sqrt{T_*}\,p_k}{2\phi(0)}
            \le2\nu d_E.}                                        \tag{1}
  $$
  Thus a zero lower limit would suffice for Collatz.
* **Local smoothness in the reported count.** Let $I_X$ be
  **any** consecutive integer block of length tending to
  infinity with $\min_{k\in I_X}(k_*-k)\to\infty$ and
  $\max_{k\in I_X}(k_*-k)=o(\sqrt L)$. Then
  $$
     \boxed{\displaystyle
         \frac{\sqrt{T_*}}{|I_X|}\sum_{k\in I_X}|p_{k+1}-p_k|
                         \ \longrightarrow\ D.}                   \tag{2}
  $$
  The constant D is independent of these choices. It is
  zero under positive convergence and strictly positive
  under even one failure. In particular a translation
  estimate on this distribution, with no predicted value
  for the individual probabilities, would suffice.
* **One sequence testing only existence of a limit.**
  For positive integers m let $k=\lfloor m\gamma/2\rfloor$,
  $X=3^{m-k}$ and take $n=\lfloor m\gamma\rfloor+h_m$
  with any integers $h_m\to+\infty$. Then
  $$
                 \sqrt m\,\Pr(K_n=k)
                       \quad\text{converges iff Collatz holds}.    \tag{3}
  $$
  Under failure its cluster set is a nondegenerate
  interval bounded away from zero. With the simple choice
  $n=3m$ one may even take $K_n=q_t$ without a cutoff,
  as shown below.

We use [SHARP](SHARP.md) and its inputs. For (2) and
(3) the key additional input is **singularity**, proved
for a fixed target in [TARGET §§1–2](../trace/TARGET.md)
using Weaver's interval argument and the fusion estimate
cited there. For the continuous profile we also use the
interval estimate [INTERVALS (1)](../renewal/INTERVALS.md)
with the elementary exponent. Its analytic input is Tao's
Proposition 7.3. The conclusion is not a proof of any of
the needed upper bounds.

## 2. Marking the strict row

We give the more general formula for $|k-k_*|=O(\sqrt L)$,
$$
       R=L+\gamma k,\qquad n-R\longrightarrow+\infty .
$$
At $y\ge3$ let $\mathcal B_{t,q,y}$ be the measure giving
weight $y/x$ to
$$
         V=\frac{x3^q}{2^t y}
$$
on each strict path to y at date t and grade q. By
SHARP §1 all V are in $[c_*,1]$ with absolute $c_*>0$
and the weights summed over all q are bounded uniformly.
There is a finite measure $\mathcal B_y$ of mass $B(y)$
such that, for fixed y, as $t\to\infty$,
$$
     \sqrt t\,\mathcal B_{t,q,y}
        = 2\phi((2q-t)/\sqrt t)\mathcal B_y+o(1)                  \tag{4}
$$
weakly, uniformly on $|2q-t|\le C\sqrt t$ for fixed C.
Also $\sup_{t,q,y}\sqrt{1+t}\,\|\mathcal B_{t,q,y}\|<\infty$
with mass norm.

Indeed use [DETUNE (3)](DETUNE.md) with a Lipschitz
test function of V of absolute value and Lipschitz
constant at most one. Prepending an even step preserves
V, an odd step changes it by at most $1/(2x)$.
The signed partial summation on a cell in SHARP §1
still applies, since V is linear increasing in x on the
cell, with range in $[0,1]$. Thus the same error array
has summable norms with every polynomial weight in date,
uniformly for these tests. Summing over grade first gives
weak convergence of the full rows, by Lipschitz
approximation on the fixed compact domain. Their limits
are the measures $\mathcal B_y$. In a given grade, use
the local central limit theorem for a finite list of
shifts of the binomial law. The errors beyond this list
through date $t/2$ cost at most a constant times their
tail mass after the multiplication by $\sqrt t$, using
the uniform binomial bound. Later errors are negligible by
their polynomial weights. This proves (4) and the norm bound,
the latter without centrality.

Every strict path to $y\ge3$ is a **first** visit there.
Otherwise a nonempty suffix is a lap at y, incompatible
with the strict decrease to y over that suffix in
SHARP §1. By INTERVALS (1) these limiting measures have
no atoms, taking $q=\lfloor t/2\rfloor$ in (4) and
testing small open intervals. For multiples of three
the limiting mass is zero anyway.

For singularity let $\omega_y$ be the ordinary
first-visit measure of TARGET (2) for a ternary unit y.
For every nonnegative continuous f, the harmonic sum
over strict paths to y with source $x\le X$, of $f(V)/x$,
divided by $\log X$, tends to
$\mathcal B_y(f)/(\nu y)$. This follows by the same
truncation as SHARP §2, by boundedness of f and weak
convergence of full rows. For **all** first visits the
corresponding limit is $\omega_y(f)$ by partial summation.
Hence $\mathcal B_y\le\nu y\omega_y$ as measures. This
proves singularity by TARGET.

## 3. The phase on the octave

On the circle of length one define the measure and function
$$
  \sigma=\sum_{y\in\mathcal R}
            \frac1y\,(\{\log_2(yV)\})_* \mathcal B_y,\qquad
         f(a)=\int 2^{\{v-a\}}\,d\sigma(v).
$$
The star denotes pushforward and braces mean fractional
part. By [SHARP (5)](SHARP.md) the measure has mass
$W=\nu d_E$. It is atomless and singular, since the maps
are piecewise bi-Lipschitz for each fixed y and the
sum is countable. Hence f is continuous and
$W\le f\le2W$. **It is constant only for $W=0$.**
Indeed the periodic function $2^{\{v\}}$ has nonzero
Fourier coefficient $1/(\log2-2\pi i j)$ at each integer j.
A constant would force $\sigma$ to be proportional to
Lebesgue measure. By SHARP even a single failure gives
a unit root with positive mass.

The claimed local formula is
$$
      \boxed{\displaystyle
        \sqrt{T_*}\,p_k
          =2\phi\big(\kappa(k-k_*)/\sqrt{T_*}\big)\,f(R)+o(1).}    \tag{5}
$$
To see this, split at the first maximum. By definition
$t\le n-2$ on the event counted. This forces $y=T^t x\ge3$,
since the next two steps from either 1 or 2 gain two in
score. For given $t,k,y$
sum the harmonic measure $\mathcal B_{t,k,y}/y$ with weight
$$
        \frac{x}{X}=2^{t-R}yV
$$
restricted to $1\le x/X<2$, and impose
$y\in\mathcal R_{n-t}$. This gives the probability up to
the interval normalization $1+O(1/X)$. On the support,
$t=R-\log_2 y+O(1)$, so only a bounded number of t
contribute for each y. Here $t\ge k\asymp T_*$.
For $y\in[2^j,2^{j+1})$ the remaining test has length
at least j for large X.
By (4)'s norm bound and RADIAL (3) this whole range
costs $O(2^{-0.007j})$ after normalization by $\sqrt{T_*}$.

Fix any finite range of $y\ge3$. The cutoff is now
automatic for contributing dates, the root test stabilizes,
$t/T_*\to1$, and $2k-t=\kappa(k-k_*)+O_y(1)$.
Apply (4) at each possible t. Moving boundaries cost
$o(1)$ because $\mathcal B_y$ has no atoms, by subsequences
on the compact range of phases and offsets. For each V
exactly one integer t makes $1\le2^{t-R}yV<2$. With this
choice the weight becomes $2^{\{\log_2(yV)-R\}}$.
Restoring the tail proves (5).

## 4. Consequences

The bounds on f give (1). For (2) use (5) uniformly
for both k and $k+1$ in the indicated block. The phases
advance by $\gamma$ modulo one. Uniform distribution
of this irrational rotation for continuous functions on
every growing consecutive block gives
$$
       D=2\phi(0)\int_0^1|f(a+\gamma)-f(a)|\,da.
$$
This is positive whenever f is nonconstant. For (3),
$R=m\gamma$, $T_*=m\gamma+O(1)$ and $k-k_*=O(1)$.
The limiting cluster set is
$2\phi(0)f([0,1])/\sqrt\gamma$ by density of the phases.
This completes the proof.

There is a further distinction between fixed congruences
and changes by one. On the blocks in (2),
if $d_E>0$, the law of K conditional on $K\in I_X$
becomes uniform modulo **every fixed integer**. Apply
(5) along each residue class separately, using the
irrational rotation with that multiple of $\gamma$.
Thus fixed-modulus equidistribution alone would still
allow the positive adjacent difference in (2).


## 5. Removing the cutoff for a longer observation

For (3) take $n=3m$. Suppose a maximum on date $t>n-2$
has $q_t=k$. For $y\ge3$ the same strict bound as above
gives $t\le R+O(1)$, impossible. If y is 2 and the
path has never visited 1 then it is simple, and the same
upper bound follows from [BUDGET (1)](../meetings/BUDGET.md).
Otherwise let u be its first visit to 1. By simplicity
through that date the same correction bound implies
$u\le L+1+\gamma q_u+O(1)$. From there every two steps
cost one odd departure, beginning with an odd one. Thus
$$
 t\le u+2(k-q_u)\le L+2k+O(1)
       = (2\gamma-\gamma^2/2)m+O(1)<3m-1
$$
for large m. Hence no such last date contributes. Here
one can replace BUDGET by any uniform bound on the
correction on simple paths, for instance the qualitative
argument of [BOUNDARY](../poles/BOUNDARY.md).

## 6. A formula for the size of the variation

For a fixed integer $r\ne0$ let $D_r$ be the limit in
(2) for $p_{k+r}$ in place of $p_{k+1}$. Write
$h_r=\|r\gamma\|$ for the distance to the nearest integer.
The missing density can actually be recovered from
the variations alone,
$$
      \boxed{\displaystyle
       \lim_{h_r\to0}\frac{D_r}{h_r}=4\phi(0)\nu d_E .}            \tag{6}
$$
The limit in X is taken **first**, for each r. For example
one may use successive continued fraction denominators of
$\gamma$. There is always such a sequence of r.

Indeed $D_r=2\phi(0)\|f(\cdot+h_r)-f\|_1$ by §4
and translation invariance. The distributional derivative
on the circle is
$$
                         df=\sigma-(\log 2) f(a)\,da .
$$
This follows by integrating the derivative of each
kernel, whose upward jump at v has size one. Both
positive measures have mass W by the integral of
$2^{\{v\}}$. They are mutually singular by §3, so
$\|df\|_{\rm TV}=2W$. The forward difference quotient
is the convolution of this derivative with a uniform
kernel on an interval of length h. Its $L^1$ norm
is bounded above by $2W$, and its weak limit as a
measure is $df$, so the lower limit is at least $2W$
by testing on continuous functions of norm at most one.
This proves (6). In particular an upper bound of smaller
order than $h_r$ along one such sequence would suffice.

[check_grade.py](check_grade.py) compares the split into
strict prefixes and remaining tests with direct enumeration
of the first maximum on 2,988 inputs across 48 choices
of interval and horizon. It also evaluates (3) with
$n=3m$ through $m=40$ using integer powers. For example
$m=39$ gives 57 selected starts out of $3^9=19683$.
These finite counts test the definition and split only.
