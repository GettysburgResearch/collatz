# A terminal Fourier law with the Brownian last meeting time

**Proposed written theorem, source-qualified.** Use natural logarithms.
For the shortcut $T(2z)=z$, $T(2z+1)=3z+2$ write $Q_t$ for the
count of odd departures. Set
$$
 \lambda=\log2-\tfrac12\log3,\quad
 Z_t(x)=(2Q_t(x)-t)/\sqrt t,\quad
 f_{t,q}(x)=1_{Q_t(x)=q}(-1)^{T^t x}.
$$
These functions live on the cyclic group of order $2^{t+1}$.
Use the normalized Fourier transform
$\widehat f(j)=\mathbb E_x f(x)e(-jx/2^{t+1})$ with
$e(z)=\exp(2\pi i z)$. Each $f_{t,q}$ changes sign upon adding
$2^t$, hence has only odd frequencies. For odd j put
$$
            U_t(j)=\frac{-\log\|j/2^{t+1}\|}{\lambda t}.
$$
Here the inner norm denotes distance to the nearest integer.

Take two independent standard Brownian motions $B_1,B_2$ started
at zero and let
$$
      L=\max\{s\in[0,1]: B_1(s)=B_2(s)\}.
$$
Draw a grade q and a frequency j with joint probabilities
$|\widehat f_{t,q}(j)|^2$, summing to one by Parseval. Then
$$
 \boxed{\quad
       \left(\frac{2q-t}{\sqrt t},U_t(j)\right)
              \Longrightarrow (B_1(1),L).
 \quad}                                                          \tag{1}
$$
In particular the marginal frequency law on this logarithmic
scale is **arcsine**. The same marginal holds with all grades
summed **before** squaring, even with arbitrary phase per odd step.

More precisely take any real $\alpha$ and any complex g on
$\mathbb R$ bounded by one with Lipschitz constant at most one.
Set
$$
      F_{t,\alpha,g}(x)
        =(-1)^{T^t x} e(\alpha Q_t(x))g(Z_t(x)).
$$
There is an absolute $\kappa>0$ such that for $t\ge1$,
uniformly in $\alpha,g$ and real w,
$$
 \boxed{\quad
  \sum_{j\ \mathrm{odd}:\,U_t(j)\ge w}
       |\widehat F_{t,\alpha,g}(j)|^2
     =\mathbb E\big[|g(B_1(1))|^2 1_{L\ge w}\big]+O(t^{-\kappa}).
 \quad}                                                          \tag{2}
$$
At $g=1$ and $0\le w\le1$ the right side is
$2\arccos(\sqrt w)/\pi+O(t^{-\kappa})$ by the Brownian arcsine
law for the last zero of $(B_2-B_1)/\sqrt2$. In particular for
$0<w<1$ a fixed positive fraction of the Fourier energy of
$(-1)^{T^t x}$ lies at $\|j/2^{t+1}\|\le e^{-w\lambda t}$,
and a fixed positive fraction lies outside.

Section 5 gives a uniform power saving in the largest Fourier
coefficient, even after taking absolute values separately on each
grade and summing over grades.

We use the following written results and their named inputs.

* [Coordinates, RATES (1), (3)](https://github.com/GettysburgResearch/collatz/blob/a741bfb92299b0e30743b349f209fcdbd1cc9ee0/research/coordinates-20261212/backward/RATES.md)
  gives cancellation off grade equality with weights depending
  on both current counts, and a quantitative Brownian coupling
  up to first equality. It uses the
  [WIENER estimate](https://github.com/GettysburgResearch/collatz/blob/a741bfb92299b0e30743b349f209fcdbd1cc9ee0/research/coordinates-20261212/backward/WIENER.md)
  for the same $f_{t,q}$. Here the target is the distribution
  of their squared Fourier magnitudes.
* [PR 230, WINDOW (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/WINDOW.md)
  provides the count law through a precritical date in a translated
  interval. [PR 225, local progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
  removes a restriction modulo three.
* [PR 231, RANGE (5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
  bounds the delay from first count equality to true fusion.

The proof first determines the law in a short average of dates,
using a pair of independent shifts in the same interval.
Only configurations with equal grades contribute there to leading
order. A one-sided inequality for frequency bands then recovers
the individual date. The inequality keeps the grade shift when the
envelope g varies.

## 1. A short average and its equal-grade term

Let $\delta,\gamma>0$ be the power exponents in RATES (1) and
(3) for two arms. Choose
$$
   0<\epsilon<\min(1/100,\delta/10,\gamma/10).
$$
Use a large central date n and put $J=\lfloor n^{1-2\epsilon}\rfloor$.
First take $n^{-\epsilon}\le w\le1-n^{-\epsilon}$ and any real
$$
            r=w\lambda n+O(J).
$$
The constant in $O(J)$ can be fixed throughout, for example ten.
Let $M=\lfloor e^r\rfloor$. Use either of the two J-date windows
just before or just after n. Write $\langle\cdot\rangle$ for
averaging over its dates t.

For the moment abbreviate $F_{t,\alpha,g}$ to $F_t$ and denote
its spectral measure by
$$
 \sigma_t=\sum_j |\widehat F_t(j)|^2\delta_{j/2^{t+1}},\qquad
 D_M(u)=M^{-1}\sum_{i=0}^{M-1} e(iu).
$$
Take x Haar binary and i and j independent uniform integers
in $[0,M)$ independent of x. Write $x_1=x+i$, $x_2=x+j$,
$Q_{a,t}=Q_t(x_a)$, $Z_{a,t}=Z_t(x_a)$,
$D_t^*=Q_{2,t}-Q_{1,t}$, and $R_t=(-1)^{T^t x_1+T^t x_2}$.
By Parseval
$$
   \int |D_M(u)|^2\,d\sigma_t(u)
       =\mathbb E\big[R_t e(\alpha D_t^*)\,
                    g(Z_{2,t})\overline{g(Z_{1,t})}\big].         \tag{3}
$$

On $D_t^*\ne0$ the average in t of the right side costs
$O(n^{1-\delta}/J)$ by RATES (1), using real and imaginary parts
of the displayed weight. Conditional on i and j it is an admissible
weight depending on the two current counts, and the estimate is
uniform in both offsets. Use the difference of two partial sums,
with horizon $2n$, and the trivial bound on the exceptional event.
On $D_t^*=0$ the sign can be replaced by one at average cost
$O(\sqrt n/J)$. Indeed the expected number of mixed departures
from zero up to date $2n$ equals $\mathbb E|D^*_{2n}|$ by
conditional drift and this is at most $\sqrt{2n}$ by the bounded
martingale increments. Consequently
$$
 \left\langle\int |D_M|^2\,d\sigma_t\right\rangle
   =\left\langle\mathbb E[1_{D_t^*=0}|g(Z_{1,t})|^2]\right\rangle
                      +O(n^{-\epsilon}).                         \tag{4}
$$

## 2. The equal-grade contribution at a single date

Uniformly for these t and M we now show
$$
    \mathbb E[1_{D_t^*=0}|g(Z_{1,t})|^2]
      =\mathbb E[1_{L\ge w}|g(B_1(1))|^2]+O(n^{-\epsilon}).       \tag{5}
$$
Take
$$
      s=\left\lfloor\frac{\log M}{\lambda}-n^{2/3}\right\rfloor,
      \qquad h=t-s .
$$
Both s and h are $\gg n^{1-\epsilon}$. The pair of counts at s
is within $O(n^{-3})$ in total variation of two independent
$\operatorname{Bin}(s,1/2)$ variables. Indeed choose a positive
representative of x modulo $2^s$ and apply WINDOW (1) with
parameter $1/10$ and no selected bits, keeping the grade at s.
The precritical margin $\lambda n^{2/3}$ exceeds
$(\log M)^{3/5}$, and i and j are independent given the
representative. This use of WINDOW involves only prefix data.

Next condition on i, j and the low s digits of x. The two
states at s in increasing grade order are $y,3^k y+b$, where
$k=|D_s^*|$, $b$ is a fixed integer and y is fresh Haar. This
follows from the prefix affine formula, since each coefficient
of the unread source is three to the corresponding count.
Except on probability $O(n^{-3})$, the normalized offset satisfies
$$
                     \log(2+|b|/3^k)\ll n^{2/3}.                  \tag{6}
$$
Indeed, writing $T^s x_a=3^{Q_{a,s}}2^{-s}x_a+E_a$ gives
$$
       |b|/3^k\le M 3^{\min(Q_{1,s},Q_{2,s})}2^{-s}+E_1+E_2.
$$
Each count differs from $s/2$ by at most $n^{2/3}$ outside this
exceptional probability by the binomial tail. The intercepts have
bounded square-root moments, since on each arm its successive
parities are independent and fair and the affine recursion
$E\mapsto(3^a E+a)/2$ has expected square-root multiplier
$(1+\sqrt3)/(2\sqrt2)<1$.

Let $\tau$ denote the first additional date of grade equality,
including zero, and $\sigma$ that of counted state fusion.
Conditionally on each such prefix, up to $\tau$ couple the two
centered count increments with two independent Brownian motions
of variance rate $1/4$ by RATES (3). Run the coupling to h by
the auxiliary independent continuation there. The maximum error
is at most $h^{1/2-\gamma}$ outside probability $O(h^{-\gamma})$.
The initial grade gap is at most s, hence at most $h^2$ for
large n. The new Brownian increments have the same law for every
prefix.

For any horizon in $[h/2,h]$ the event of no tie through that
horizon differs from Brownian noncollision by probability
$O(h^{-\gamma})$. In fact order cannot reverse before tying,
and the test is strict positivity of the ordered gap's minimum
in the auxiliary continuation. For a Brownian difference the
minimum has density bounded by $C/\sqrt h$ by reflection,
uniformly in the starting gap. An initial tie kills both tests.
In particular for $u=\lfloor n^{5/6}\rfloor$,
$$
              \Pr(h-u<\tau\le h)\ll h^{-\gamma}+u/h,
$$
by the bound $O(1/h)$ on the time derivative of the Brownian
survival probability $\operatorname{erf}(k/\sqrt h)$ there.
By RANGE (5) and (6), the probability of delay
$\sigma-\tau>u$ is $O(n^{1/3}/\sqrt u)+O(n^{-3})$.
It follows that $1_{D_t^*=0}$ can be replaced by
$1_{\tau\le h}$ in (5) with error $O(n^{-\epsilon})$.

To compute the expectation on $\tau\le h$, subtract the
contribution on $\tau>h$ from the unrestricted single-arm
expectation. This uses the coupling only before the first tie.
For the unrestricted term $Z_{1,t}$ has the standardized
binomial law. For the subtracted term replace the counts at s
by two independent normals of mean $s/2$ and variance $s/4$,
and add the two coupled Brownian paths from s through t.

Here are error details for the latter replacement. Couple the two
standardized initial counts with independent standard normals to
within $O(n^{-1/10})$ except on probability $O(n^{-1/10})$,
independently of the future Brownian increments. This follows from
the initial total variation bound and Berry–Esseen on each binomial.
Partition $[-n^{1/20},n^{1/20}]$ into cells of width $n^{-1/10}$
and use $O(n^{3/20}s^{-1/2})$ total discrepancy on the cells,
plus the tails. The same estimate applies at t to the unrestricted
term. Each alteration of the two starting values is at most
$O(n^{1/2-1/10})$ on the good event. A noncollision test can
change only if the minimum or maximum of the signed Brownian
difference lies within that distance of zero. This costs
$O(n^{1/2-1/10}/\sqrt h)$ by the same reflection bound.
The final rescaled position is tested by a bounded Lipschitz
function, absorbing both this normalization error and the path
coupling error.

Thus by Brownian scaling we obtain the expectation of
$|g(B_1(1))|^2$ on the event of at least one meeting of the
two independent standard paths during $[s/t,1]$, up to
$O(n^{-\epsilon})$. Since $s/t=w+O(n^{-2\epsilon})$, replacement
by $[w,1]$ costs $O(n^{-\epsilon})$ by the arcsine distribution.
This proves (5). In particular the Brownian motions in (1)
are independent throughout. Their last meeting enters through
the subtraction of a noncollision probability.

## 3. From windows to a single row

Write $\Lambda_t(r)=\sigma_t\{u:\|u\|\le e^{-r}\}$.
By (4)–(5),
$$
    \langle\Lambda_t(r)\rangle
             =\mathbb E[1_{L\ge w}|g(B_1(1))|^2]+O(n^{-\epsilon})
                                                                    \tag{7}
$$
for any $r=w\lambda n+O(J)$. In fact compare with (4) for
$\log M$ within $o(1)$ of $r-J$ and $r+J$. At the smaller width
the kernel is $1+O(e^{-2J})$ inside the ball. At the larger
width it is $O(e^{-2J})$ outside by geometric summation.
Use $\sigma_t(\mathbb T)\le1$.

To recover the central date, allow arbitrary complex grade
coefficients $A(q)$ of modulus at most one. Use the notation
$\sigma_{t,A},\Lambda_{t,A}$ for the same constructions with
the function $(-1)^{T^t x}A(Q_t(x))$. Uniformly for
$|t-n|\le J$ and $r=w\lambda n+O(J)$ we have
$$
        \sum_{b=1,2}\sigma_{t,A}\{u:\|u-b/3\|\le e^{-r}\}
                       \ll n^{-4}.                               \tag{8}
$$
Choose a multiple M of three between $e^r/100$ and $e^r/50$.
In any translated interval of M positive integers, the mean
of the function on each class modulo three differs from its
full mean by $O(n^{-4})$ by PR 225 (1). Indeed $r\gg n^{1-\epsilon}$,
$t\ge(\log_2 M)/4$ and we may take exponent 10. The function
is determined by the grade and state at date t. Thus its interval
Fourier mean at $b/3$ has this bound by cancellation of roots
of unity. Average the squared modulus over starting points in a
period. Parseval gives the integral of $|D_M(u-b/3)|^2$,
which is bounded below by a positive constant on the indicated ball.

Write $[a]$ for multiplication by a on the circle, and
$A^+(q)=A(q+1)$. By conditioning on the first parity,
$$
      [2]_*\sigma_{t+1,A}
                   =\tfrac12(\sigma_{t,A}+[3]_*\sigma_{t,A^+}).
                                                                    \tag{9}
$$
Indeed its Fourier coefficient at h is the two-point correlation
with shift $2h$ at date $t+1$. The inputs have common
initial parity. The images have shift h or $3h$ with equal
probabilities and the first arm is fresh Haar. Apply (9) to the ball about
zero of radius $2e^{-r}$. The doubling preimage includes the
ball of radius $e^{-r}$ at zero, and the tripling preimages
away from zero cost (8). Hence
$$
    \Lambda_{t+1,A}(r)\le
       \tfrac12\big(\Lambda_{t,A}(r-\log2)
                      +\Lambda_{t,A^+}(r-\log2)\big)+O(n^{-4}).
$$
We have enlarged the remaining tripling preimage to the same
radius as the first term.

Iterate k times with $0\le k\le J$, provided both rows remain
in the windows and their central date. The new grade coefficient
at row t is $A(q+S)$ with $S\sim\operatorname{Bin}(k,1/2)$,
averaging the **measures** over S. Use in the starting row
$A(q)=e(\alpha q)g((2q-(t+k))/\sqrt{t+k})$.
The factor $e(\alpha S)$ is an irrelevant constant. The envelope
evaluated at the lower row is then
$$
          g\left(\sqrt{t/(t+k)}\,Z_t
                    +(2S-k)/\sqrt{t+k}\right).
$$
By the Lipschitz bound, $\mathbb E_x Z_t^2=1$ and the binomial
variance, the expected $L^2$ norm of its difference from $g(Z_t)$
is $O(\sqrt{k/n})$. The absolute difference of energies on any
frequency set is at most twice this norm by Parseval and Cauchy.
Returning to the original notation,
$$
              \Lambda_{t+k}(r)\le
                \Lambda_t(r-k\log2)+O(n^{-\epsilon}).             \tag{10}
$$
This argument allows the grade envelope to change by a small
random shift over a whole window.

For the upper bound on $\Lambda_n(w\lambda n)$ average (10)
over the earlier window with $t+k=n$, replacing $r-k\log2$
by $w\lambda n-J\log2$ using monotonicity. For the lower bound
take $t=n$, $r=w\lambda n+J\log2$ and average over the later
window. Use (7) in both estimates to prove (2) for the interior
range of w. Below $n^{-\epsilon}$ or above $1-n^{-\epsilon}$,
use monotonicity, the total mass
$\mathbb E|g(Z_n)|^2=\mathbb E|g(B_1(1))|^2+O(n^{-1/10})$
and the arcsine endpoint masses $O(n^{-\epsilon/2})$.
Thus $\kappa=\epsilon/2$ works.

## 4. Consequences

Integrating (2) over $\alpha\in[0,1]$ leaves the diagonal in q.
This gives (1) by testing grade functions $|g|^2$ and frequency
tails, since bounded Lipschitz functions in the grade variable
are in the linear span of those squares after rescaling, and
the limiting frequency law has no atoms. For example the limiting
grade is standard normal unconditionally, while on $\{L\ge w\}$
its distribution depends on w. To see this, conditional on a
first meeting at time $u\in[w,1]$ after w, the mean process
$(B_1+B_2)/2$ is independent of that time, and the increments
of the first arm after the meeting are fresh. Thus the resulting
grade law is normal of mean zero and variance $1-u/2$.
The mixing measure on $[w,1]$ has cumulative mass
$2\arccos(\sqrt{w/v})/\pi$ up to $v\in[w,1]$, by applying the
last-zero law through v. This description is for $0<w<1$.

One has a separate elementary bound at each individual frequency
for the unweighted envelope, uniformly in $\alpha$:
$$
       \max_j |\widehat F_{t,\alpha,1}(j)|\ll t^{-1/4}.            \tag{11}
$$
In fact in (9) the two lower envelopes agree up to a constant
phase. At a primitive odd numerator j, push forward by doubling
$k=\lfloor t/2\rfloor$ times. The atom at j is at most the mass
of that image point. This is the binomial average of the masses
on row $t-k$ at numerators
$3^{-b}j\bmod 2^{t-k+1}$, $0\le b\le k$. They are distinct for
large t since the order of three modulo $2^l$ is $2^{l-2}$
for $l\ge3$ by repeated squaring. The sum of their masses is at
most one, so the average is at most the largest binomial probability
$O(t^{-1/2})$. This proves (11) and the same squared bound on the
sum of squares over grades by integration in $\alpha$.

## 5. A power saving beyond the binomial atom bound

A second use of (2) improves (11) by a power and allows arbitrary
bounded grade coefficients. There is $\zeta>0$ such that
$$
 \boxed{\quad
    \sup_{\alpha,j}|\widehat F_{t,\alpha,1}(j)|\ll t^{-1/4-\zeta},
      \qquad
    \max_j\sum_{q=0}^t |\widehat f_{t,q}(j)|\ll t^{-\zeta}.
 \quad}                                                          \tag{12}
$$
The latter is a maximum over numerators, in contrast to the sum
over all numerators bounded in WIENER (1).

For $\sigma_t$ at $g=1$, consider a set of frequencies
$S=\{3^b y:0\le b\le L_0\}$ on the circle with y a primitive
dyadic frequency on the row. Uniformly for integers $L_0\ge1$,
$$
                 \sigma_t(S)\ll \sqrt{L_0/t}+t^{-\kappa}.         \tag{13}
$$
Indeed the portion with $-\log\|u\|\le L_0\log3+2$ has this
bound by (2) and the square-root modulus of continuity of the
arcsine distribution. If any points remain, take the first
index among them. For all subsequent indices multiplication by
three causes no wrap about zero, since even $3^{L_0}$ times that
first distance is below $e^{-2}$. Their logarithmic radii therefore
lie in a single interval of length at most $L_0\log3$.
Use the same modulus bound again. The argument also works with
any integral base $b_0\ge2$ replacing three and $L_0\log b_0$
in place of $L_0\log3$.

In the proof of (11) retain only indices b within
$\sqrt t\log(2+t)$ of the binomial mean. The omitted probability
is smaller than any fixed inverse power of t. The retained
distinct numerators on row $t-k$ lie in a single segment as
in (13), read backwards. Their total mass is $O(t^{-\kappa})$
with the above choice $\kappa<1/100$. Multiply by the largest
binomial probability to get
$$
        |\widehat F_{t,\alpha,1}(j)|^2\ll t^{-1/2-\kappa}.
$$
Integration over $\alpha$ gives this same bound for the sum of
squares over q. Outside $|q-t/2|\le\sqrt t\log(2+t)$ the sum
of absolute values is negligible by
$|\widehat f_{t,q}(j)|\le\Pr(Q_t=q)$. Apply Cauchy–Schwarz on
the remaining grades to prove (12), for instance with
$\zeta=\kappa/4$.

The limit concerns the Fourier spectrum of terminal parity on
the whole finite residue group. It imposes no condition on the
future of a particular integer by itself.

[TerminalArcsine.lean](TerminalArcsine.lean) verifies the exact
binomial iteration of the transfer equation for any commuting
pair of maps, and the no-wrap step for the radial segment bound.
All other estimates here remain written arguments.
