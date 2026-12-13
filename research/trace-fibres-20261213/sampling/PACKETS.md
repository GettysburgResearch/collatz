# Localizing the residual from an ordinary invariant mark

**PROPOSED written theorem, source-qualified.** This is the
analytic estimate used in [RIGID](RIGID.md) to read the
variance of an ordinary mark. Use [PR 231, PAIR (1)][C],
[PR 237, TAO (1)][T], [LOCAL (2)](LOCAL.md) and
[RESIDUAL §1](RESIDUAL.md), with their inputs.

Write $\gamma=\log_2 3$. Suppose $|F|\le1$ is an invariant
mark on the positive integers, so $F(Tx)=F(x)$. Write p for
its natural mean and $b=2\sum_{y>0\ {\rm odd}}F(y)f(y)$ with
the real density f of RESIDUAL. Unless otherwise indicated
y in a sum ranges over the positive odd integers.

Use a smooth nonnegative compactly supported function w of
integral one with $2\sum_{k\in\mathbb Z}w(2k+1-s)=1$.
For example convolve the uniform density on $[-1,1]$ with
a smooth compactly supported probability density. Put
$$
 \begin{aligned}
 A(t)&=2\sum_y F(y)f(y-2^t)-b\mathbf1_{t<0}-p\mathbf1_{t\ge0},\\
 B(t)&=\mathbf1_{t\ge0}\left(2\sum_y F(y)w(y-2^t)-p\right),\\
 E(t)&=A(t)-B(t),\\
 R(t)&=B(t)-\tfrac12 B(t-1)-\tfrac12 B(t-1+\gamma).
 \end{aligned}                                                    \tag{1}
$$
The Fourier sign is positive, $\widehat g(\xi)=\int g(t)e(\xi t)\,dt$
with $e(v)=\exp(2\pi i v)$. All four transforms are smooth
functions in the sense specified below. We prove the following.

* The residual has vanishing energy and two vanishing derivatives
  after centering in each high frequency band. With
  $I_m=[2^{m-1},2^{m+2}]$ and m a positive integer,
  $$
   \sum_{j=0}^2 \left\|\partial_\xi^j
           (e(-m\xi)\widehat R(\xi))\right\|_{L^2(I_m)}
                     =o(1).                                      \tag{2}
  $$
* The interpolation error E has bounded norms in (2). More
  importantly, its samples have no limiting concentration
  at the resonances of $\gamma$,
  $$
   \boxed{\displaystyle
   \lim_{\delta\downarrow0}\limsup_{m\to\infty}
      \sum_{\substack{n\in I_m\cap\mathbb Z\\
                 \|n\gamma\|_{\mathbb R/\mathbb Z}<\delta}}
                           |\widehat E(n)|^2=0.}                  \tag{3}
  $$
  Both results hold on the reflected bands too.

## 1. Slow changes and short intervals

For each fixed $r\ge0$, integer c and $X\to\infty$,
$$
 \frac1X\sum_{X\le x\le 2X}|F(3^r x+c)-F(x)|^2=o(1).               \tag{4}
$$
Indeed the two binary arms have initial grade difference r
and fixed integer offset. They merge with probability tending
to one in the first $\lfloor(\log_2 X)/2\rfloor$ bits by PAIR,
whose binary Haar comparison transfers to this interval by
counting periods. Invariance gives (4). Thus
$f_0(s)=F(\lfloor s\rfloor)$ changes by $o(1)$ in mean square
on $s\asymp X$ under any bounded additive displacement, even
one depending on s. The same holds under multiplication by
$2^i 3^r$ for any **fixed** integers i,r. For positive powers
use (4), $F(2x)=F(x)$ and bounded displacements. For negative
powers change variables. Thus on log intervals $l\le t\le l+1$
as $l\to\infty$, in $L^2(dt)$,
$$
  B(t)=f_0(2^t)-p+o(1),\quad R(t)=o(1),\quad
               E(t)=f_0(2^t)h(2^t)+o(1),                        \tag{5}
$$
where $h(s)=2\sum_{k\in\mathbb Z} f(2k+1-s)-1$ is bounded,
two-periodic and has mean zero. In the sum using f first
truncate at fixed distance from $2^t$, use (4), and remove
the truncation by the inverse-square bound.

The following **signed interval estimate** is complementary
to (5). For $G=E,R$, any fixed positive constants $a_0,a_1$,
and an interval J of length L in $[a_0 X,a_1 X]$, for large X,
$$
     \left|\int_J G(\log_2 s)\,ds\right|
            \ll_C (1+L)(1+\log(1+L))^{-C}                         \tag{6}
$$
for every C. The implied constant may depend on the two
fixed bounds. For E, integration of the two kernels f,w
over J gives twice the sum of F on odd sites of J up to
$O(\log(2+L))$. To check the error for f, at distance v
shift the interval by v, costing $O(\min(v+1,L+1))$ sites.
Integrate using the quadratic tail.

For R let $U(J),V(J)$ be the averages formed by summing
twice F over odd sites, respectively F over all sites,
dividing in both cases by L. For $L\ge2$ we have
$$
 U(J)=V(3J/2)+O_C((\log L)^{-C}),\qquad
 V(J)=\tfrac12 U(J)+\tfrac12 V(J/2)+O(1/L).
$$
The first is the odd shortcut, taking odd sites to the
single class $2\bmod 3$ in an interval with bounded endpoint
changes. Apply TAO there to the invariant mark. The second
follows by separating the even sites. Consequently
$U(J)=\tfrac12 U(3J/2)+\tfrac12 U(J/2)$ up to the same log
error. Averaging the w interpolant changes each expression by
$O(1/L)$. This proves (6), including the bounded lengths
by boundedness.

## 2. Localization in t

At negative infinity E decays faster than any power of
$|t|$ by [ASYMMETRY (2)](ASYMMETRY.md). R and B vanish there.
At positive infinity all four functions integrated on
$l\le t<l+1$ against a fixed smooth test of $t-l$
are $O_C((1+l)^{-C})$ for tests supported **inside**
the interval, by (6) for E,R and LOCAL for B, which also
gives the same assertion for A. Here for B replace the
integral by its odd sum with exponentially small error
by compactness of w and smoothness of the test, and remove
the even sites using invariance. The argument applies to any
fixed compact support in $t-l$. Thus with a smooth partition
into translates all transforms are smooth functions on every
compact frequency interval, agreeing there with the
distributional Fourier transforms. For derivatives include
the corresponding powers of t and use extra decay. In
using LOCAL uniformly on compact smooth test families one
can either track the seminorm bounds in its proof or apply
uniform boundedness to the smooth tests on a common compact
support. For E,R the same conclusion holds with sharp
unit cuts in t by (6) and partial summation.

For $G=E,R$ restrict to $l\le t<l+1$, $l\in\mathbb Z$.
The contribution of this restriction to the norm in (2)
for any of the three derivative orders is
$$
                   O_C((1+|l-m|)^{-C}).                          \tag{7}
$$
Here and below estimates for derivatives after centering
amount to multiplying in t by $(2\pi i(t-m))^j$.
For $l>m$ put $D=l-m$. On any subinterval of this unit
interval of length at most $2^{-m}$ the integral of the
restricted function is $O_C(2^{-m}(1+D)^{-C})$.
Indeed its physical length is at most $O(2^D)$, so apply
(6) and partial summation with the factor $1/(s\ln2)$.
For physical lengths below $2^{D/2}$ one can simply use
boundedness. The same bound holds with the derivative
weights, increasing C. To see the asserted $L^2$ consequence,
replace the function on successive cells of length $2^{-m}$
by its cell averages. Their $L^2$ norm is $O_C((1+D)^{-C})$.
The difference has a primitive vanishing on cell boundaries
of norm $O_C(2^{-m}(1+D)^{-C})$. Plancherel on $I_m$,
where differentiation costs $O(2^m)$, proves (7).

For $0\le l\le m$ use translation by $u=2^{-m-4}$ in t,
whose Fourier difference multiplier is bounded away from
zero on $I_m$. A smooth w interpolant changes in supremum
by $O(2^{l-m})$, away from cutoffs. For f its mean absolute
change is $O_C((1+m-l)^{-C})$ by the integral version of
[RESIDUAL (4)](RESIDUAL.md). In detail, the displacement
of $s=2^t$ is nonnegative and $O(2^{l-m})$. At each y
use the supremum over these displacements of the change
in $f(y-s)$ and integrate in s. The intervals of integration
in $y-s$ have overlap $O(2^l)$, absorbed by the log-coordinate
Jacobian. The change on the negative arguments is zero.
Boundedness gives the $L^2$ assertion with any power.
The two end strips and any fixed cutoff cost $O(\sqrt u)$
in norm. The derivative weights again cost only polynomial
factors in $1+m-l$.

For $l<0$ the same translation argument for the f sum has
an extra factor $O(2^{-l})$ in the mean estimate. If
$|l|\le\log_2(2+m)$ this is harmless. For the other negative
intervals one needs a little more care. In the range
$\log_2(2+m)<|l|\le m$ use the following estimate directly
near the odd integers. Write $q_0=\lfloor m^{1/8}\rfloor$.
If $|l|\ge m^{1/4}$ the rapid negative tail already proves
(7), including the range $|l|>m$. Otherwise use the proof
of RESIDUAL (4) on each interval $y-[2^l,2^{l+1}]$.
At approximation level $\lceil m/2\rceil$ the exceptional
offsets of grade at most $q_0$ have at most $m^{1/4}$ ones.
Their neighborhoods of width $2^{-m/3}$ are covered on
each unit interval by $2^{o(m^{1/2})}$ intervals of length
$O(2^{-\lfloor m^{1/2}\rfloor})$, by the same fractional
digit count. The cost is still negligible after multiplying
by $O(2^{-l})$ and summing over $y\le m^{C+3}$. Outside the
cover the pointwise approximation, including at the shifted
argument, costs every inverse power by RESIDUAL §1, with
the separation in (5) there weakened by at most a factor
two. Use the quadratic tail on the remaining y. This
proves (7) also here.

Now sum (7) over $|l-m|>K$ and use Plancherel and (5)
for the finite set of remaining intervals. Let m grow
first and then K. This proves (2) and boundedness for E.

## 3. Removing a narrow resonance band for E

The sum of squares of samples of a smooth function at
integers in $I_m$ is bounded by a constant times the sum of
squared $L^2$ norms of the function and its derivative on
the band enlarged by one, by the one-dimensional Sobolev
inequality on each unit interval. Apply this after centering,
using (7) also on this slightly enlarged band. Thus, at
arbitrarily small sum-norm cost in $\ell^2$, we may replace
$\widehat E(n)$ by the Fourier coefficients on the unit
circle of
$$
                 Y_m(u)=\sum_{|l-m|\le K} E(l+u),
                           \qquad 0\le u<1 ,
$$
with fixed sufficiently large K. We claim for this K
$$
 \lim_{j\to\infty}\limsup_{m\to\infty}
       |\langle Y_m,Y_m(\cdot+j\gamma)\rangle|=0.                 \tag{8}
$$

Indeed use (5) in each term and approximate h by a fixed
mean-zero trigonometric polynomial in its period two.
The approximation costs $O_K(\|h-h_{\rm poly}\|_2)$ by
changing variables to $2^{l+u}$, uniformly for large m
and for the circle translates. Fix j. In a product integral
split u at the wrap point of $u+j\gamma$. The arguments of
$f_0$ are both fixed $2^i 3^r$ multiples of $s=2^{m+u}$.
They can both be replaced by $f_0(s)$ at $o(1)$ cost by
(4). The two polynomial phases have frequencies in s
of the form $a2^i/2$ and $b3^j 2^{i'}/2$, with a,b nonzero
integers from the fixed list. For all sufficiently large
j they are different, by taking the three-order on each
side of a proposed equality. Their difference c may be
small but is fixed before sending m to infinity.

The integral left is a constant times the integral of
$|f_0(s)|^2 e(cs)\,ds/s$ over a subinterval of
$[2^m,2^{m+1}]$. It tends to zero by translating s by
$1/(2|c|)$, which negates the phase while the other factors
change by $o(1)$ in integrated absolute value by (4).
Remove the polynomial approximation to obtain (8).

Finally on $\|n\gamma\|\le1/(4L)$ the average of the
first L powers of $e(n\gamma)$ has modulus bounded below
absolutely. Parseval bounds the sum in (3) for the truncated
coefficients by a constant times
$$
          \frac1L\sum_{|j|<L}|\langle Y_m,Y_m(\cdot+j\gamma)\rangle|.
$$
Use (8), first sending m to infinity and then L to infinity.
Removing the truncation proves (3).

[C]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
