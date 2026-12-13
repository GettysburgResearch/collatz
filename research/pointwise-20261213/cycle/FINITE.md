# More than one visit above $9s/2$ per 4096 odd steps on average

**PROPOSED written proof with an exact finite certificate.** Consider a
primitive cycle of the positive odd Collatz map
$2^{a_i}x_{i+1}=3x_i+1$ with $a_i=v_2(3x_i+1)$. Let $s=\min x_i$
and let $p$ be the number of distinct odd states in the lap. These are
the odd visits of the ordinary shortcut map $T(2x)=x$, $T(2x+1)=3x+2$. Then

$$
  2^{71}\le s<2^{2048}
  \quad\Longrightarrow\quad
  \frac{\#\{0\le i<p:2x_i>9s\}}p >
                \frac1{\min(16\lfloor\log_2s\rfloor,4096)}.                 \tag{1}
$$

The counted states may have arbitrary height. In particular this
excludes the complete integer cycle at spread at most $9/2$ in this
height range, irrespective of the factors of $2^{\sum a_i}-3^p$.
No irrationality measure or external finite Collatz check enters (1).
The argument leaves larger spreads and escape open.

The starting points are the clock and residue arguments in
[EXACT_FINITE_FOUR](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/creative/EXACT_FINITE_FOUR.md)
and the third grade in
[BEYOND_FOUR](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/BEYOND_FOUR.md).
Here we use physical log angles even outside the three grades.
The tight cells use shared letters at the boundaries of four segments.
We retain the exact multiplicities of signed sums and remove the
constant Fourier mode before applying Hölder.

## Physical angles and a period bound

Write $\gamma=\log_2 3$, $A=\sum a_i$ and
$\theta_i=\{\log_2(x_i/s)\}$. The phase increases modulo one by
$\gamma+\epsilon_i$ where
$0<\epsilon_i=\log_2(1+1/(3x_i))<1/(2s)$.
Put $q=397573379$ and $h=630138897$.
In every $q$ consecutive visits, even with repetitions, the phases
are within $\Delta=|q\gamma-h|+q/2^{72}$ of a translated complete
$q$-grid, since $(h,q)=1$. Averaging over cyclic starting dates shows
that the frequency of **any arc** differs from its length by at most
$2\Delta+1/q<\eta=10^{-8}$.

Let $z=\lfloor\log_2s\rfloor$ and suppose the frequency of bad dates,
meaning $2x_i>9s$, is at most $1/\min(16z,4096)$. Set
$Y_i=4s\,2^{\theta_i}=c_i x_i$, with $c_i$ a power of two.
Always $c_i\le4$. On good dates $c_i\in\{1,2,4\}$, and $c_i=1$
requires $\theta_i\le 2\gamma-3<0.17$. The mean of $2^{-\theta_i}$
differs from $1/(2\ln 2)$ by at most $\eta$ by integrating the
indicator functions of its superlevel sets. Consequently

$$
 \frac{1/\ln 2-3\eta-0.17-2/(16\cdot71)}4
 \le \frac1p\sum_i \frac{s}{x_i}
 \le \frac{1}{2\ln 2}+\eta .
$$

Apply $u/(1+u)\le\ln(1+u)\le u$ to the cycle product to obtain
$3/20<s(A/p-\gamma)<7/20$. In a slab $L\le s\le U$, let $P$ be
the smallest denominator in the outward enclosure of
$[\gamma+3/(20U),\gamma+7/(20L)]$. Then $p\ge P$ even if $A/p$
is unreduced. The checker encloses $\gamma$ by
$\operatorname{atanh}(1/2)/\operatorname{atanh}(1/3)$, rounding each
series term down at scale $2^{2200}$ and allowing one unit per
term plus two for the tail. To find $P$, subtract a common integer
part and invert until the interval contains an integer. At that
point its smallest integer simultaneously minimizes numerator
and denominator. Unwinding uses nonnegative matrices and preserves
this property.

## A cell of actual starts

Choose a cell of initial phases $[a,b]$ of width $w$ fixing the
cumulative floors $B_j$ through date $n$. More explicitly put
$S=10^{15}$, $G=\lfloor S\gamma\rfloor$ and trim $10^5$ ticks at
both ends between consecutive cuts $\{-jG/S\}$, $0\le j\le n$.
Throughout the check $n<3000$. Replacing the true phase increment
by $G/S$ costs less than two ticks per step. Thus the floors
$B_j=\lfloor a+jG/S\rfloor$ are exact for every start in the cell.
Each bad date spoils at most $m$ starts in the cell, where $m$ is
the largest count of the $n+1$ grid points $\{jG/S\}$ in an arc of
length $w+2\cdot10^5/S$. Indeed subtract each candidate time shift
from that bad date. Hence at least

$$
 C=P\left(w-\eta-\frac{m}{\min(16\lfloor\log_2 L\rfloor,4096)}\right)>0
$$

starts have all $n+1$ dates good. Their initial labels lie in an
interval of diameter at most
$d=\lceil4U\,2^b(\ln 2)w\rceil$, allowing upward rounding in the
checker. It uses $\ln 2<0.694$ and an exponential series through
degree nine with a geometric tail.

Write $b_j=B_{j+1}-B_j$. On a good window,
$2^{b_j}Y_{j+1}=3Y_j+c_j$ and $2c_j\le 2^{b_j}c_{j+1}$
by $a_j\ge1$. Permit tag one only when
$(aS+jG)\bmod S\le 2G-3S+50000$. Put $K=B_n+1$ if the terminal
tag must be even and $K=B_n$ otherwise. With $M=2^K$ we obtain

$$
 \frac{Y_0}{M}\equiv-\sum_{j<n}\frac{2^{B_j}3^{-j-1}c_j}{M}
                     \pmod 1,                                   \tag{2}
$$

using inverses modulo $M$. Indeed the omitted terminal term on
multiplying through by $3^n$ is $2^{B_n}Y_n$, a multiple of $M$. We check $d<M$. A word therefore
identifies at most one label in the cell and its odd part identifies
the start.

Group departures into letters, joining neighbors whenever the
earlier winding is one or the later position permits tag one.
For $[j,v)$ retain the multiset of values
$D=\sum_{j\le i<v}3^{v-1-i}2^{B_i-B_j}c_i$ for all choices
satisfying the internal inequalities. For example a $212$ letter
with tag one possible only at the middle site has eight choices.
Independent choices on different letters include every actual
window. Each letter contributes $-2^{B_j}3^{-v}D/M$ in (2).
Let $T$ be the number of product words and $F_l(r)$ the unnormalized
Fourier sum at integer frequency $r$ for letter $l$. Write
$e(t)=\exp(2\pi\mathrm i t)$.

## Three upper bounds for a circular arc of length $d/M$

**Direct check.** Center the arc at zero by translation. For
$Hd<M$, the squared modulus of $H^{-1}\sum_{j<H}e(ju)$ on the arc
is at least $(1-(103/250)(Hd/M)^2)^2$ by the sine quotient
and $\pi^2/24<103/250$. Fourier expansion bounds the number of
words by

$$
 \frac{T+2\sum_{1\le r<H}\prod_l |F_l(r)|}
      {H(1-(103/250)(Hd/M)^2)^2}.
$$

The checker bounds each $|F_l|/|F_l(0)|$ by a table on
$J=2^{14}$ bins. Truncate the multiplier $2^{B_j}3^{-v}/M$
modulo one to 64 fractional bits. Since $H<2^{34}$, the exact
argument lies in the bin of the truncated product or the next bin.
For a difference $t$ of two letter digits the distance of its
phase to an integer is at least
$x=\max(0,\|t(j+1)/J\|-|t|/J)$ for bin index $j$. Use the cosine
Taylor polynomial through degree eight at $6.28x$ as an upper
bound on the cosine in the squared magnitude. This follows by
monotonicity and the alternating tail. Round magnitudes up to
multiples of $2^{-16}$, capping at one. NumPy unsigned 64-bit
multiplication implements the phase product modulo $2^{64}$.
The running magnitude at scale $2^{46}$ is rounded up at each
step. Its intermediate product plus rounding allowance is below
$2^{63}$ and a chunk of $2^{16}$ results sums to at most $2^{62}$.

**Shared letters.** Use the tent
$g(u)=(1-\|u\|/\delta)_+$ with $\delta=kd/(2M)<1/2$, $k>1$.
It is at least $1-1/k$ on the centered arc. Its Fourier coefficients
are nonnegative, by interval autocorrelation, and $\widehat g(0)=\delta$.
Choose four consecutive pieces, allowing overlap at the three cuts.
On piece $i$ take $e_{il}=2$ for a letter unique to that piece,
$1$ for one shared with a neighbor, and $0$ elsewhere. Thus
$\sum_i e_{il}=2$. Define

$$
 E_i=\sum_{r\in\mathbb Z}\widehat g(r)\prod_l|F_l(r)|^{2e_{il}},
 \qquad T_i=\prod_l|F_l(0)|^{2e_{il}}.
$$

Separate zero frequency and apply Hölder to the rest. The arc count
times $1-1/k$ is at most
$\delta T+\big(\prod_i(E_i-\delta T_i)\big)^{1/4}$.
Sharing replaces a fourth moment by two second moments. For
example on the $212$ letter above the multiplicity at zero
changes from $160$ to $8^2$ before taking the fourth root of the
product. In the slab $2^{116}$ through $2^{119}$, all three cuts
share two letters each.

Here is how to evaluate $E_i$. For a piece covering $[u,v)$,
replace each letter by the difference of two sums of $e_{il}$
digits. Record its multiplicities by convolution. Concatenate
these differences to a signed integer $D$, appending a letter
$[j,h)$ of signed value $f$ by
$D\mapsto 3^{h-j}D+2^{B_j-B_u}f$. Write $m'=K-B_u$. By (2)
and Fourier inversion a choice contributes exactly

$$
 1-\frac{2^{1+B_u}|t|}{kd}
 \quad\text{if}\quad
 D=2^{m'}a'-3^v t,\qquad |t|\le R=\lfloor kd/2^{1+B_u}\rfloor ,
$$

and zero otherwise. Such $t$ is unique since $R<2^{m'-1}$.
For each candidate $D$ count its multiplicity by undoing the
concatenations from the right, discarding nonintegral preimages and
those outside the prefix diameter. Signed counts are even functions.

The lattice enumeration uses the exact bound $|D|\le D_*$ from
summing the weighted digit bounds. For $R>0$ use coordinates
$(RD,D_*t)$ in the box of radius $RD_*$. The lattice has basis
$(R2^{m'},0),(-R(3^v\bmod 2^{m'}),D_*)$. Swaps and integral
subtractions preserve it. For a reduced basis $(x,y),(z,t')$,
the inverse matrix bounds the two coefficient magnitudes by
$(|z|+|t'|)/2^{m'}$ and $(|x|+|y|)/2^{m'}$ respectively. The checker
enumerates the entire rectangle, retaining $D\ge0$ and doubling
positive contributions. For $R=0$ it enumerates multiples of
$2^{m'}$ directly.

**Long slabs.** Use disjoint pieces and bound the arc count times
$1-1/k$ by $(\prod E_i)^{1/4}$ including zero. Bound each $E_i$
by the number of lattice points times a uniform multiplicity bound.
For one or two successive letters spanning $h$ dates the maximum
multiplicity of any signed residue modulo $3^h$ occurs at zero,
by Cauchy on the pair-sum histogram. Peeling these blocks from
the right fixes that residue at each stage since powers of two
are units. Multiply the bounds, minimizing over such partitions.
To count all lattice points sum over $-R\le t\le R$ the difference

$$
 \left\lfloor\frac{3^v t+D_*}{2^{m'}}\right\rfloor
 -
 \left\lfloor\frac{3^v t-D_*-1}{2^{m'}}\right\rfloor .
$$

The Euclidean floor sum in the checker extracts whole quotients.
For $0\le a,b<m$ and $an+b=qm+r$ it then uses
$\sum_{i<n}\lfloor(ai+b)/m\rfloor
=\sum_{j<q}\lfloor(mj+r)/a\rfloor$ for $q>0$, by counting rows.

## Replay

Run `python -B check_finite.py` here with Python 3.10+ and NumPy.
The replay passed on 259 slabs, with 16 direct checks, 178 shared-letter
or disjoint tent checks and 65 grouped long-slab bounds. The checker
chooses cells and cuts by cost estimates and tests
each final upper bound strictly against $C$ by integer arithmetic.
The choice rules themselves need no optimality guarantee.
Each slab starts at the previous upper endpoint. The only counted
objects are possible short words in a specified physical cell.
The exclusion follows from the required number of distinct
ordinary starts in that same cell.
