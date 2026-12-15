# The opposite side of the derivative test

**Proposed written theorem, with the cited analytic inputs.**
For the explicit primitive Fourier series V and W in
[DERIVATIVE](DERIVATIVE.md),
$$
     \boxed{\displaystyle
     V'(0-)\ \text{and}\ W'(0-)\ \text{do not exist}.}              \tag{1}
$$
The left difference quotients stay bounded. In contrast,
$W'(0+)$ exists if and only if all positive starts reach one.
The left result uses the two actual negative cycles containing
$-1$ and $-5$. It gives no decision about the positive side.

We prove a signed response identity below which also applies on
the positive side. The offset exactly at an integer can be read
directly using the trit character that changes sign between
the two unit classes. The coefficient is nonzero by a short
outward-rounded calculation involving only the real stationary
density. This gives a test alternative to the many fine
wavelets of [WAVELETS](../trits/WAVELETS.md).

Use [RESPONSE](../trits/RESPONSE.md),
[SYNTHESIS §1](SYNTHESIS.md), [DERIVATIVE §1](DERIVATIVE.md),
the signed translated estimate [SLIDING (2)][L], and
[PR 230, PAIRS][P], [ANGLES][G], [SPECTRUM][S] and
[ARCSINE][R] with their stated inputs. We give the
changes for the signed half-line in §2. We also use the
strict count from [RECORD_CONES (1)–(2)][C] and the binary
fusion estimates in [POTENTIAL][T].

## 1. An offset that reads variance

Use the shortcut $T(x)=(3^e x+e)/2$ on all signed inputs,
where e is parity at two. Take a bounded real invariant F
on the integers. Extend it to every rational of denominator
a power of three by first integer landing. Such landing is
finite by the same denominator argument as DERIVATIVE,
including inputs landing at zero. Put
$$
  \eta(x)=\mathbf1_{x\equiv2\bmod3}-\mathbf1_{x\equiv1\bmod3}.
$$
For a fixed choice of sign, sample x as **that sign times**
$\lfloor2^{n+v}\rfloor$, with v uniform on $[0,1)$.
Write p and $V_F$ for the ordinary mean and variance of F
on that half-line. For any $A>0$ choose even integers $M=M_n$
with $M/\sqrt n\to A$. We obtain
$$
 \boxed{\displaystyle
    \lim_{A\to\infty}\limsup_{n\to\infty}
       \left|\mathbb E_x\,\eta(x)(F(x)-p)\,
        \mathcal B(F,2^M x-1)-\alpha V_F\right|=0,}               \tag{2}
$$
where the rows of [RESPONSE (2)](../trits/RESPONSE.md)
are used on either half-line, and
$$
        \alpha=\sum_{l\ge0}(-1/2)^l P_l>1/100,\qquad
        P_l=\Pr\{(3R+1)/2\le 2^l\}
$$
for the real stationary intercept R. Thus if the response vanishes on
all integers on either side, F has zero variance there.

## 2. Correlation on either signed half-line

We detail the input needed for the nonzero offsets in (2).
For $k\ge0$, $k/\sqrt n\to u$ finite and $e'\in\mathbb Z$,
$|e'|\le C3^k$ for some fixed C, we have
$$
    \mathbb E (F(x)-p) F(3^k x+e')
           \ \longrightarrow\ V_F\,\operatorname{erfc}(\sqrt\mu\,u),
             \qquad \mu=1-\tfrac12\log_2 3.                      \tag{3}
$$
One may multiply the integrand by any fixed function of
$x\bmod3$ at the cost of multiplying the limit by its mean
on the three classes.

### Ordinary means

For sign $\epsilon=\pm1$ write $f(a)=F(\epsilon a)$ on
positive integers. Then f is invariant for
$T_\epsilon(a)=(3^e a+\epsilon e)/2$. Put
$U(t)=2^{-t}\sum_{1\le a\le2^t} f(a)$.
As $t\to\infty$,
$$
     U(t)-\tfrac12 U(t-1)-\tfrac12 U(t-1+\gamma)=O((1+t)^{-2}),
                              \qquad\gamma=\log_2 3.
$$
Split into evens and odds. The odd image lies in one
class modulo three on the corresponding interval, up to
bounded endpoint changes. Remove the trit restriction by
[SLIDING (2)][L] at date $\lfloor t\rfloor$, reflecting the
interval for $\epsilon=-1$ and using F as the terminal mark.
The same argument holds for $F^2$.

Every sequence of translates to infinity has a further
locally uniformly convergent subsequence by the modulus
$O(|h|+2^{-t})$ at shifts $|h|\le1$, or by interpolating
the steps. The bounded continuous limit solves the homogeneous
equation. Iterating m times and shifting the resulting
binomial law by one at sum norm cost $O(m^{-1/2})$ gives
period $\gamma$. The equation then gives period one,
hence constancy. All these constants agree because
$$
       \tfrac12\int_{t-1}^t U(s)\,ds
               -\tfrac12\int_t^{t+\gamma-1} U(s)\,ds
$$
has integrable derivative at infinity by the displayed
equation, and along a constant translate limit takes the
limit $\mu$ times that constant. This proves existence of
both means, also under the stated logarithmic sampling by
partial summation.

### Reflection in the angular argument

For precision, [ARCSINE (2)][R] gives for
$f_n(v)=f(\lfloor2^{n+v}\rfloor)$ extended with period one,
$$
   \langle f_n-p, f_n(\cdot+j\gamma)-p\rangle
           \longrightarrow V_F\,\operatorname{erfc}(\mu^{3/2}|s|)
                                   \quad(j/\sqrt n\to s).         \tag{4}
$$
For the reflected f we justify the same statement by the
following changes to its inputs.

* The band equation [SPECTRUM (2)][S] has exactly the same
  two shifts in log height. Odd departures now use
  $(3a-1)/2$, changing a bounded rounding term and using
  the other unit class. The same signed SLIDING estimate
  on the reflected interval gives the error on every
  translated interval in that proof. The stopped walk,
  overshoot, and Fourier comparisons use only this equation
  and the angular bound.
* In [ANGLES §§2–3][G] one can work directly on negative
  physical intervals using the same positive ratio
  $\lambda=3^k/2^j$. In detail for positive real r use
  $F(\lfloor-r\rfloor+1)$ in place of $F(-\lfloor r\rfloor)$,
  equal except at integers. In the block coordinates of
  ANGLES write $-r=S(v+t)$ with $0\le t<1$ and
  $-\lambda r=S(w+\theta+\lambda t)$ with
  $w=\lfloor\lambda v\rfloor$ and $\theta=\{\lambda v\}$.
  Thus the block functions there use arguments
  $Sv+\lfloor Sz\rfloor+1$ and $Sw+\lfloor Sz\rfloor+1$.
  The affine records of [PAIRS §1][P] apply with the
  same independent binary digits, since v runs over
  consecutive signed integers and w uses the same
  quotient and remainder. The fixed shift by one only
  increases the window of offsets by one, covered by
  increasing the absolute constant in the packing bound.
  Equivalently restrict the functions to the smaller
  window actually used by the compactly supported kernels.
  The two convolutions have reflected smooth kernels
  $\psi(-u)$ in the linear approximation, with identical
  variation bounds. Neither the real average in ANGLES §1
  nor the surviving-label estimate uses a sign restriction
  on the physical location. Equality of signed states
  gives equality of F. These observations give both
  angular estimates (1) there, including their uniformity
  in smooth compact families.
* All remaining steps of SPECTRUM and ARCSINE take place
  on the log circle with those two estimates. At the
  high-frequency endpoint where one uses local agreement
  by counted fusion, the same signed integer windows have
  the same distribution of the fresh low digits. The mean
  and variance used to normalize the angular energy are
  the means just proved. This gives (4) in both cases.

For transport from (4) to (3) first use $Y=\epsilon 2^{n+v}3^k$,
rounding toward zero. The proof of
[ANTIPHASE §3](../trits/ANTIPHASE.md) applies with no sign
multipliers and with periodic rather than antiperiodic
extension. In detail take $t=\operatorname{nint}(\gamma k/\mu)$,
$j_0=\lfloor t/2\rfloor$, $J=k+j_0$. The first t parities are
fair up to exponentially small error by complete periods.
The true grade differs from $j_0$ by at most $n^{1/3}$
outside negligible probability, and the real affine residual
including rounding has magnitude at most $n^4$ there up to
another negligible exception by the same half-moment bound.
The true trajectory at t and the rounded $3^{j_0}2^{-t}Y$
then lie in the same family on the common input obtained by
rounding $3^{\max(0,j_0-\lceil n^{1/3}\rceil)}2^{-t}Y$.
Its grades and log offset range are $O(n^{1/3}+\log n)$.
The common input still has log size $n+o(n)$, either sign,
with logarithmic weights. The mixed-family bound used in
ANTIPHASE gives fusion with probability tending to one.
Returning the log coordinate to $[0,1)$ by doubling and
rounding as there costs $o(1)$ by local agreement. Thus the
transported observation equals $f_n(v+J\gamma)$ up to
$o(1)$ in $L^2$. Since $J/\sqrt n\to u/\mu$, (4) gives
the required covariance.

Replacing the rounded Y by $3^kx+e'$ costs $o(1)$ as well.
Conditional on the fractional part of $2^{n+v}$ this changes
the input by a fixed integer of log size $O(1+k)$. The low
$\lfloor n/4\rfloor$ bits of $3^kx$ are fresh up to exponentially
small error by partial summation, uniformly in the fractional
part. For a pair differing by this offset the counted
nonfusion probability at that cut is
$O((1+\sqrt{1+k})/\sqrt n)$ by the Haar bound of
[POTENTIAL §2][T]. This also justifies the doubling and
rounding comparison above for bounded log shifts. Finally,
replacing x by $x+1$ in both marks of (3) costs $o(1)$
by the same argument for offsets $1,3^k$, and changes
its octave weights by $o(1)$ in sum norm. Averaging the
three successive shifts proves the residue-weight assertion.


## 3. Proof of the response identity

In the rows of RESPONSE put $a=2^Mx-1$, with M even. First
discard large rows by the uniform bounds there, then truncate
the b sums in the retained rows. These bounds hold without
any sign restriction on a: [SLIDING (2)][L] holds on the whole
line, and the low rows involve f on the same cells as before.
In the fixed truncation every argument, after using invariance
to remove any outer T iterates, has the form
$$
                     (2^{M+l}x+v)/3^r
$$
with fixed integers $l,r\ge0$ and offset v. In rows with
$r>0$ one has $v=b-1\ge0$.

If $v\ne0$ the orbit from $v/3^r$ reaches a nonzero integer
and stays nonzero. For $r>0$ this follows by positivity,
and for $r=0$ by the signed integer formula. After $M+l$
steps the argument becomes
$$
             3^k x+e',\qquad
             k=Q_{M+l}(v/3^r)-r,\quad e'=T^{M+l}(v/3^r).
$$
Thus $M/2-O_{\rm tr}(1)\le k\le M+O_{\rm tr}(1)$ and
$|e'|\ll_{\rm tr} 3^k$. For the first assertion each odd
step after reaching a nonzero integer increases magnitude
by at most a factor two, while each even step halves it.
All coefficients outside the mark depend on x only modulo
three. By (3), taking subsequences on which $k/\sqrt n$
converges, the contribution of each such offset to (2)
tends to zero in the indicated order of limits.

The remaining terms have $v=0$. In the low rows $r\ge1$
these vanish because $w_{r,1}=0$: the integral of
$f(t/3^r)$ on the first half of $[0,1]$ is half its total
by $f(t)=f(2t)$ on $(0,1/2)$. In row $D_0$ the weight
$w_{0,1}=P_0$, since $f_+$ is supported in $[1/2,\infty)$.
In row $D_l$, $l\ge1$, the terms at zero offset have
$b+j=2^l$. The sum of the weights $p_b\psi(j/2^l)$ over
these terms is $P_l-2P_{l-1}$. Each mark in these D terms
equals $F(x)$ by doubling invariance. The residue mean
of $\eta(x)\chi_2(2^{M+l}x)$ is $(-1)^l$, and by (3) at
$k=0$ the centered expectation therefore yields
$(-1)^l V_F$. Consequently after removing truncations the
coefficient of $V_F$ is
$$
      \tfrac12\left[P_0+
           \sum_{l\ge1}(-1/2)^l(P_l-2P_{l-1})\right]=\alpha .
$$
This proves (2).

### Certifying the sign

[check_left.py](check_left.py) gives an integer enclosure
with lower bound
$126802478871760596/4611686018427387904>1/100$.
For reproducibility, the CDF $Q(u)=\Pr(R\le u)$ satisfies
$$
               Q(u)=\tfrac12[Q(2u)+Q((2u-1)/3)]
$$
by the two equiprobable outside maps. It is zero for
$u\le0$ and at least $1-20/2^{16}$ for $u>2^{33}$ by
Markov's inequality. Indeed the real series gives
$\mathbb E\sqrt R\le (1/(2\sqrt2))/(1-(1+\sqrt3)/(2\sqrt2))<20$.
On the finite mesh from the script start the positive
interior bounds at zero and one, rounding each argument
down for the lower recursion, up for the upper recursion,
with the indicated outside bounds. The denominator is
$2^{44}$ and each average rounds outward. Thus every step
preserves containment, using monotonicity of the true CDF.
After 700 steps enclose $P_l=Q((2^{l+1}-1)/3)$ for
$0\le l\le17$ and subtract $2^{-17}$ for the remaining
absolute tail. The vectorized sums before halving are at
most $2^{45}$, safely within the signed integer type.
All final summation uses arbitrary precision integers.

## 4. Application to the left tangent

The identities [SYNTHESIS (3)](SYNTHESIS.md) and
[DERIVATIVE (2)](DERIVATIVE.md) hold for negative integer
a using signed rational arguments, including zero.
Here are the endpoint details. Extend all sums over the
terminal numerator m in $A_r,E_r$ of DERIVATIVE (4) to
$m\in\mathbb Z$, retaining the zero convention for
$u_{r,b}$ at $b\le0$. Its proof uses only translations
of f, with displacements bounded by $(2|a|+2)/3^r$.
The original numerator on $[aH,(a+1)H)$ has a full
binary dictionary. At both the clearance and the
insufficient-count cuts the ceiling rule uses only
integrality and the unread fraction in $[0,1)$, so all
signed formulas are unchanged. High rows use signed
SLIDING. The last boundary $A_r(g_i)$ for a fixed terminal
parity tends to zero by periodicity on all the integers.
The Fourier comparison holds with any signed center.
This proves the two identities, and the same compact
secant argument as in DERIVATIVE §2 bounds the left
difference quotients.

Take a subsequence of Cesàro averages of the parity signs
$g_i$ converging pointwise at every signed integer to F.
It is invariant and convergence extends to every indicated
rational by first landing. If V had a finite left derivative
at zero, then $C_i(a)\to0$ for every fixed negative integer
a by its second-difference formula. If W had such a derivative,
then $C_i(a)+C_{i-1}(a)\to0$. Either implies
$\mathcal B(F,a)=0$ on all those a by taking the Cesàro
limits in the signed response formula, justified by the
uniform row tails and absolute offset sums within a row.

But F has strictly positive variance on negative integers.
The fixed point $-1$ has value $-1$, while the cycle
$-5,-7,-10$ has value $-1/3$. Each basin has positive
ordinary density. Indeed existence follows from §2 on the
invariant basin indicators. For positivity take either
$y=-1$ or $y=-5$. Strict inverse words of length t with j
ones at this target have the same count as at a positive
integer $\ge3$ congruent modulo $3^j$, since legality
depends only on these trits. By [RECORD_CONES (1)–(2)][C]
with the linear test, for $|j-t/2|\le C\sqrt t$ this count
is $\gg_C 2^t3^{-j}/\sqrt t$ for all large t. Their signed
origins x satisfy
$$
           |y|\,2^t3^{-j}\le |x|\le (|y|+C_0)2^t3^{-j}
$$
by the same strict intercept bound (7) there and the sign
of y. There is no duplication among strict dates at y,
since each full cycle ending there has negative score
$22t-35j$, forbidden for a final suffix. Given N large,
take the $\gg\sqrt N$ integers t within $\sqrt N$ of
$N/\mu$ and choose j nearest $(t-N)/\gamma$. These form
the indicated central range with fixed C. Each contributes
$\gg_y2^N/\sqrt N$ distinct origins of magnitude $O_y(2^N)$.
This proves positive density and hence $V_F>0$.
Equation (2) on that side is now a contradiction, proving (1).

[L]: https://github.com/GettysburgResearch/collatz/blob/4aa2f2c275852dd43417bb4ea2a76965d7a806ca/research/coordinates-20261212/backward/SLIDING.md
[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/PAIRS.md
[G]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[R]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md
[C]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[T]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/POTENTIAL.md

