# An exact grid identity and a Zygmund upper bound

**PROPOSED written theorem, source-qualified.** Every nominal
profile P of a bounded invariant mark in [WAVELETS](WAVELETS.md)
satisfies
$$
 \boxed{\displaystyle
   \sup_u |P(u+h)-2P(u)+P(u-h)|\ll |h|.}                           \tag{1}
$$
Thus it has the Zygmund bound at the exponent in that note's
local exclusion test. We obtain the estimate by regrouping
**all** offsets near a dyadic center, including the nonzero
integer numerators. This also gives a second and shorter route
to the moving dyadic estimate there, now uniform in the size
of the center without a relation between observation depth and
center. The input is the integral modulus of [RESIDUAL (4)][L]
and the results used in [WAVELETS §§2,4](WAVELETS.md).
The small-o improvement in (1) is open.

Use the notation of WAVELETS and in particular its
$H(s)=2\sum_{y>0\,{\rm odd}} F(y)f(y-s)$ and $|F|\le1$.
Only the positive grid is marked. At a rational with
denominator a power of three use F after the denominator clears.

## 1. Regrouping low dilations

For real $x,x+h>0$,
$$
 \boxed{\begin{aligned}
 &\tfrac12\sum_{i\ge0}\big[H(2^{-i}(x+h))-H(2^{-i}x)\big]\\
 &\quad=\sum_{q\ge0}\frac1{3^q}\sum_{m\ge1}F(m/3^q)
   \left[f\left(\frac{m-x-h}{3^q}\right)
                 -f\left(\frac{m-x}{3^q}\right)\right].
 \end{aligned}}                                                   \tag{2}
$$
For $|h|\le C$ the q summands on the right, even with absolute
values inside the sum over m, are bounded by
$O_{A,C}((1+q)^{-A})$ for every A, **uniformly in x**.

Indeed put $D=3^q$ and for each base point $u=(m-x)/D$ take the
interval $[u+C/D,u+(C+1)/D]$. For z in that interval any two
values of f in $[u-C/D,u+C/D]$ differ by at most
$$
       2\sup_{0\le s\le(2C+1)/D}|f(z-s)-f(z)|.
$$
Integrate in z. The intervals have disjoint interiors, so the
integral version of [RESIDUAL (4)][L] gives precisely the stated
estimate. This argument allows a moving shift even through
discontinuities. Bounded q uses the quadratic tail.

To see the equality, expand each density by i iterations of
the affine equation [WAVELETS (6)](WAVELETS.md). A word w
of grade q with final odd integer y now has numerator
$m=2^iy-B_w$, where $B_w$ is the integral affine offset.
The two density terms are the displayed ones with weight
$3^{-q}$. Numerators $m\le0$ contribute zero. For each
$m>0$ and q there is exactly one such triple $(i,w,y)$.
The input $m/3^q$ has parity word w by its residue at two.
The date i is the first odd state after q odd departures,
counting the initial removal of twos also when $q=0$.
Conversely that date, word and odd state give the prescribed
numerator, with $F(y)=F(m/3^q)$. Thus the absolute bound just
proved permits the regrouping, proving (2).

A consequence for a **positive integer** a of either parity,
uniform in a and bounded t, is
$$
 \begin{split}
 &\tfrac12\sum_{i\ge0}
       [H(2^{-i}(a+2^{-M}t))-H(2^{-i}a)]\\
 &\hspace{30mm}=\sum_{q\ge0}3^{-q}F(a/3^q)f_0(-t/3^q)
                                 +o_{M\to\infty}(1).             \tag{3}
 \end{split}
$$
In fact, at each fixed q put $b=m-a$. The zero b term is
exactly the displayed one for large M, by dyadic scaling at
zero. For $b\ne0$, continuity at each $b/3^q$ follows from
the density result [DENSITY][D], including the positive
integers. Use the quadratic tail to sum, then remove the
q truncation by (2). In particular no error is multiplied
by the bit length of a. Formula (3) subsumes the regime of
[WAVELETS (5)](WAVELETS.md).

## 2. Uniform bounds against tests on a short window

Write $\mathcal D=P+P'/\ln2$ as a distribution. Take a real
$a\ge 2C+2$ and a smooth test $\psi$ of integral zero,
supported on $[-C,C]$, with supremum norm and total variation
at most C. Then
$$
 \left|\int\psi(t)\,\mathcal D(\log_2(3(a+t)))\,dt\right|
                                                    \ll_C 1 .    \tag{4}
$$
By [WAVELETS (3)](WAVELETS.md), with $s=a+t$, this is the
test of $\tfrac12\sum_l[H(2^l s)-H(3\cdot2^l s)]$.
The low dilations $l\le0$ are bounded by (2) after subtracting
the value at $t=0$, which integrates to zero. A fixed number
of additional dilations costs a constant by boundedness of H.

For clarity, the upper tail proof in WAVELETS §4 applies with
constants depending only on C. Take $r=a$ there. The replacement
of H by $B_*(v)$ for $v\ge1$ costs $O_C((1+v)2^{-v})$ after
testing. Indeed the normalized sum of absolute test changes
under translation by $z/2^v$ on the odd grid of spacing
$2^{1-v}$ is at most
$O_C(\min(1,(1+z)2^{-v}))$ by total variation and bounded
support. Integrate against f. Likewise partial summation
for [WAVELETS (7)](WAVELETS.md) uses only total variation
and supremum. The high series therefore telescopes by its
(8) to a bounded endpoint plus a bounded error. This proves
(4). The same estimate holds for piecewise smooth tests of
bounded variation and integral zero by convolution with a
smooth approximate identity. Indeed pairing the derivative
reduces by parts to testing the continuous P against measures
converging weakly, with uniformly bounded total variation for
each fixed a.

## 3. Second differences

For $0<h\le1/10$ and real u choose an integer l such that
$a=2^{u+l}/3$ satisfies $1\le ah<2$. On the phase variable v
take
$$
      \rho(v)=h^{-1}
           (\mathbf1_{[u,u+h]}(v)-\mathbf1_{[u-h,u]}(v)).
$$
Integrate $\mathcal D$ against this test. Substitute
$v=\log_2(3(a+t))-l$. The resulting test in t is
$\rho(v)/((a+t)\ln2)$, with zero integral, uniformly
bounded support, supremum and total variation. Thus (4)
applies for sufficiently small h, using periodicity.
The ordinary P term is bounded. The derivative term is
$$
             \frac{P(u+h)-2P(u)+P(u-h)}{h\ln2}.
$$
This proves (1), by continuity also handling h away from
zero. In particular $|P(u+h)-P(u)|=O(h\log(2/h))$ for
$0<h<1/2$ by successive doubling of the first difference.

[L]: https://github.com/GettysburgResearch/collatz/blob/cb8b9ea64b5fe526746344ee6ef38f7135dbc9a5/research/trace-fibres-20261213/sampling/RESIDUAL.md
[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
