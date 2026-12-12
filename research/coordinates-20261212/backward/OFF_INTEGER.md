# A prime trace at noninteger points with a superlinear escape signal

**PROPOSED written theorem, conditional on (S) in
[DENOMINATORS §1](DENOMINATORS.md).** Use the centered
harmonic folds \(B_d\) of
[UNSMOOTHED §1](UNSMOOTHED.md), and put
\[
   L=3^d,\qquad U_d=B_d-B_0,\qquad
   \omega(u)=1-\cos(2\pi u),\qquad V_d(u)=\omega(u)U_d(u).
\]
Here d is a positive integer. The functions are viewed on the
real circle of length \(2L\). In full,
\[
 U_d(u)=\lim_{Y\to\infty}
     \sum_{\substack{m\in\mathbb Z\ {\rm odd}\\0<m+u\le Y}}
       \frac{K^{[d]}(m+u,m)-G(m+u)}{m+u+1/3}.
\]
For q prime to six let
\[
 R_d(q)=\frac1q\sum_{a=0}^{q-1} V_d(2La/q).
\]
The equivalent arithmetic formula, with increasing height
cutoff, is
\[
 R_d(q)=\frac1q\sum_{\substack{m>0\ {\rm odd}\\q\nmid m}}
      \omega(m/q)\,
          \frac{K^{[d]}(m/q,m/q)-G(m/q)}{m/q+1/3}.                \tag{1}
\]
Indeed the translates give all odd numerators since
\((q,6)=1\), with their trit arguments unchanged at depth d.
The periodic weight is zero on every integer. In particular
each sample at a prime denominator uses only its **primitive**
lattice. There are no unweighted integer samples left.

We have a uniform individual bound
\[
                  R_d(q)\ge -C                                  \tag{2}
\]
for all d and q. Nevertheless, if an integer escapes with
odd states \(y_i=S^i y_0\), then for some constants depending
at most on the escape,
\[
 \boxed{\displaystyle
   -\sum_{\substack{p\ge5\ {\rm prime},\ a\ge1\\
                     p^a\le L^2(1+d)^4}}(\log p)R_d(p^a)
       \ \ge\ c\sum_{i=0}^d \log y_i - C'd
                   \ \gg\ d\log(2+d).}                          \tag{3}
\]
The same conclusion holds for the absolutely convergent
infinite prime-power sum. For the last inequality use
distinctness of the positive integers \(y_i\).
This gives a signed test in which **every fixed denominator**
contributes at most a constant to the left side before its
\(\log p\) factor. Proving an upper bound of order d, or even
a zero lower limit at the scale \(d\log d\), would exclude
integer escapes. No such upper bound is proved here.

## 1. A uniform lower bound for the whole real fold

We first show
\[
                      U_d(u)\ge-C\qquad(u\in\mathbb R).          \tag{4}
\]
Write \(v=m+u\) for an odd integer m. In a large octave
\(2^l\le v<2^{l+1}\) use
\(n=\min(\lfloor d/2\rfloor,\lfloor l/8\rfloor)\).
When n is sufficiently large there is a nonnegative function
g using at most n trits with
\[
 \begin{split}
    K^{[d]}(v,m)&\ge g(m),\qquad
    \sup g\le3^n,\\
    1-O((1+n)^{-3}+2^{-c l}) &\le \int g\le1 .                  \tag{5}
 \end{split}
\]
This is the short-column comparison of
[THREE_FACTORS (10)](THREE_FACTORS.md) with the stationary
real tail included. In detail, keep the last-minimum prefixes
of grade at most \(n/2\). Their marks and slopes followed
by a strict suffix are at most \(C(3/2)^{n/2}\), so
each real preimage before the independent stationary tail
is at least \(c 2^l(3/2)^{-n/2}\). The square-root moment
of B gives the \(2^{-cl}\) loss from G. By (S), the strict
masses after such a prefix of grade i dominate their
grade-\(n-i\) counterparts relatively up to
\(O((1+n)^{-3})\). Both vanish on nonunits and have a
uniform positive lower bound on units for these large grades.
Use the shorter terms times the common reduction factor.
The discarded pieces have exponentially small trit mean by
the binomial tail in DENOMINATORS, proving (5).

The odd progression of m has period \(3^n\) in its index for
this test. The complete-period mass estimate and summation
by parts show that the contribution of the octave to
\(U_d(u)\) is at least
\[
             -C((1+n)^{-3}+2^{-cl}+3^n/2^l),
\]
using \(G\le1\) in the subtracted part. This bound is
summable uniformly through \(l<4d\). The bounded range
near zero costs at most a constant by nonnegativity and the
denominator \(v+1/3\). At \(v\ge2^{4d}\) use
\[
    K^{[d]}(v,m)=\rho_d(m)+O(L/\sqrt v),\qquad
                  G(v)=1+O(1/\sqrt v).
\]
The integrated error in the sum is \(O(L/2^{2d})\)
and the remaining harmonic difference costs
\(O(L/2^{4d})\) by periodicity. This also covers bounded d
by adjusting the constant in the low range. All estimates are
uniform in the translation, proving (4) and then (2).
Since \(U_d\) has mean zero, (4) gives the uniform bound
\[
                (2L)^{-1}\int_0^{2L}|U_d(u)|du\le2C.            \tag{6}
\]

## 2. The extra terms over a growing interval of translations

Suppose an integer escape exists. Start sufficiently late
on it that \(y_0\) is an odd trit unit far above the
strict mark bound. We claim there are constants
\(c_0,\epsilon>0\) and \(d_0\) such that
\[
       U_d(u)\ge -C+
          c_0\sum_{i=0}^{d-d_0}1_{|u|\le\epsilon y_i}.            \tag{7}
\]
In the fold at m equal to \(y_i\), use the actual i
odd transitions from \(y_0\) as the outer piece, followed
by a strict suffix of grade \(d-i\) at \(y_0\).
The slope \(A_i=y_i c_i(y_0)/y_0\) satisfies
\(A_i\ge b y_i/y_0\) by reciprocal packing on the escape.
At \(v=y_i+u\) the real argument at the cut is
\(y_0+u/A_i\), at least \(y_0/2\) for a sufficiently
small fixed \(\epsilon\). The trit argument is unchanged.
All strict suffix marks are bounded and their slopes are
at most one. Thus for sufficiently large \(y_0\) the G
factor at every retained term is at least one half, and the
strict mass is bounded below by (S) for \(d-i\ge d_0\).
It follows that
\[
           K^{[d]}(y_i+u,y_i)/(y_i+u+1/3)\ge c_1>0
                             \qquad(|u|\le\epsilon y_i).
\]
The background paid in (5) at such an m is \(o(1)\) as
\(y_i\to\infty\) by \(3^n/2^l\to0\).
These points are all below the high cutoff \(2^{4d}\)
for large d since \(y_i+1\le(3/2)^i(y_0+1)\).
At distinct m the improvements add. Dropping finitely many
initial terms or changing the constant covers all small
heights and grades, proving (7).

## 3. The multiplier has only two remaining terms

The function \(V_d\) has zero mean. In fact averaging
\(U_d\) over the L translates by multiples of two gives
zero identically by trit conditioning. Multiplication by
\(\omega\) preserves this property. Write
\(V_d\langle n\rangle\) for the n-grid average on period
\(2L\), now allowing all n. We have
\[
              V_d(0)=0,\qquad V_d\langle3^j\rangle=0
                                                    \quad(j\ge1).
\]
For \(j\le d\) the samples are integers, and for \(j>d\)
the average includes the preceding L translates.

The Fourier series of \(V_d\) is absolutely summable
with a logarithmic weight at fixed d. Indeed the bound
in UNSMOOTHED (8) applies to \(U_d\) as well, by the
same proof using the two derivative measures for
\(B_d\) and \(B_0\). For the latter its normalized
derivative is copied onto L subintervals with weight \(1/L\)
per copy. Equivalently one may use its Fourier coefficients
at indices divisible by L. Multiplication by \(\omega\)
only adds shifts by \(\pm2L\) in the integer indices.
In particular the prime tail in absolute value beyond any
\(Q\ge4L\) costs at most
\(C L(1+d+\log Q)^{3/2}/\sqrt Q\) by UNSMOOTHED §3.

Use the divisor identity of PRIME_TRACE, with the preceding
vanishing at zero and at powers of three. It gives exactly
\[
   -\sum_{p\ge5\ {\rm prime},\ a\ge1}(\log p)R_d(p^a)
      = \int_0^\infty (P_s*V_d)(0)\,\frac{ds}s
                    +(\log2)\sum_{k\ge1} V_d\langle2^k\rangle.   \tag{8}
\]
Here \(P_s(u)=s/(\pi(s^2+u^2))\). In particular the sign
in front of the integral is positive. The multiplier
\(\log(2\pi |t|)\) at a centered function vanishing
at zero is **minus** this integral, as follows directly
from LOG_MULTIPLIER (1).

## 4. Lower bounds for both terms

For \(s\le1\) use (4) and
\((P_s*\omega)(0)=1-e^{-2\pi s}\) to bound the negative
contribution by a constant. For \(s\ge L\) use (6) and
the zero mean of \(V_d\). Its Fourier coefficients are
bounded uniformly by (6), so the convolution is
\(O(e^{-\pi s/L})\) there. This end also costs a constant.

For \(1\le s\le L\) the background in (7) costs
\(O(\log L)=O(d)\). For each extra term the integral of
\(P_s(u)\omega(u)\) over \(|u|\le\epsilon y_i\) is
bounded below by an absolute positive constant whenever
\(1\le s\le\epsilon y_i\). Indeed use \([-s,s]\)
where the kernel is at least \(1/(2\pi s)\) and the
periodic weight has mean one. All these upper limits
are below L for large d. Hence the integral in (8)
is at least
\[
                   c_2\sum_{i=0}^{d-d_0}\log y_i-O(d).
\]
The bounded number of discarded dates at either end cost
\(O(d)\) in this estimate, including any fixed shift of
the initial state, by the upper growth bound on \(y_i\).

For the dyadic sum use (4) through \(2^k\le L\), at cost
\(O(d)\). The total variation of \(U_d\) over its period
is \(O(L)\) by UNSMOOTHED (6). The same is true for
\(V_d\) by (6) here and the bounded derivative of
\(\omega\). Ordinary grid quadrature for a zero-mean
function gives a summable \(O(L/2^k)\) error for the rest.
This proves (3) by (8) and the absolute prime tail bound.

The harmonic reference subtracted in (1) is essential.
Its cancellation after summing many growing denominators is
an additional problem, even with all the integer points removed.
