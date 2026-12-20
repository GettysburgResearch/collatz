# A restriction on every backward merger and a local law on one escape

**PROPOSED, conditional on cited analytic inputs.** Suppose a positive
shortcut orbit escapes to infinity. The assertions below apply to its
own ordinary component, irrespective of the growth rate on that orbit.
We give two consequences.

* On the backward side of the phase minima of
  [PR 249, Clocks][clocks], every merger has an extra linear clock
  restriction. On each large scale one can require simultaneously
  $u<0$ and $v\ge(2-\epsilon)u-O(1)$ for **every smaller partner**.
  In the notation of Clocks, $u$ is the partner's odd count minus
  the observed odd count, and $v$ is the analogous difference of
  shortcut times. The stronger form $v\ge(20/11)u-2$ for all
  sufficiently negative $u$ uses a separate tilted inverse result.
* In any one escaping component, the counts at a single relative
  odd time **and** a single relative shortcut time have a moving
  local limit, down to the individual lattice point. The distribution
  of the remaining real correction is part of this limit. In
  particular the marginal of relative odd time on an ordinary octave
  has a nonconstant oscillation even though it is asymptotically
  uniform on every fixed finite quotient.

Close comparisons are [PR 246, Shells][shells] for a fixed phase,
[Lag tails][lag] for a lag sum, and [PR 245, Phase][phase245]
for a phase modulation of the actual shortcut output on $[N,4N)$.
Below we allow the phase itself to move and count *all* launches
in one exact shell. We do not assume that successive minima are a
trajectory. There is no proof of either existence or exclusion of
a positive escape.

## 1. Corrected heights and the backward bound

Use $T(2a)=a$, $T(2a+1)=3a+2$, $Q_i$ the count of odd departures,
$\lambda=\log_2 3$, $B=2-\lambda$, and write
$$
 H(x)=x\prod_{i\ge0:T^i x\ {\rm odd}}(1+1/(3T^i x)),\qquad
                         w(x)=x/H(x).
$$
By [Phase §5](PHASE.md) $c\le w(x)\le1$ absolutely on escapes, and
$H(Tx)=3^{x\bmod2}H(x)/2$. In a fixed escaping component $C$ choose
an odd reference $z_0$. At a meeting $T^t x=T^s z_0$, write
$j(x)=Q_s(z_0)-Q_t(x)$ and $l(x)=t-s$. Thus $j=-g$ in Phase.
These are independent of the meeting and
$$
                      H(x)=H(z_0)3^{j(x)}2^{l(x)}.                 \tag{1}
$$
The odd return $Sx=(3x+1)/2^{v_2(3x+1)}$ adds one to $j$.
Even steps preserve $j$. Each integer phase occurs. In fact
$4x+1$ has the same next odd state as an odd $x$, hence belongs
to its phase with $H(4x+1)=4H(x)$. Either $x$ or $4x+1$ is prime
to three and admits an odd predecessor of gap one or two. This
supplies backward phases as well.

Put $h_i=\min_{j(x)=i} H(x)$, attained on an odd input.
By (1) the ratios in one phase are powers of two. As in Clocks,
$$
     h_{i+1}=3\cdot2^{-b_i}h_i,\qquad b_i\in\{1,2,3,4\}.
$$
Indeed apply $S$ to a minimizer in phase $i$ for one inequality
and the preceding predecessor construction to a minimizer in
phase $i+1$ for the other. Write $b(i,d)=\sum_{a=i}^{i+d-1} b_a$.

**Uniform bound on every interval.** For absolute $\epsilon>0$,
$$
                   b(i,d)\le(2-\epsilon)d+O(1).                  \tag{2}
$$
To see this, [PR 246, Transfer (8)][transfer] gives, for every
sufficiently large fixed $N$, a positive odd ancestor of each
positive odd unit $y$ arriving after exactly $2N-3$ shortcuts
and $N$ odd departures. A unit here means prime to three.
If necessary replace that ancestor by $4x+1$, which has the
same first odd return, to obtain a unit at cost at most two
extra shortcuts. The resulting block ends at $y$ after at most
$2N-1$ shortcuts. It can be prepended repeatedly. For a remaining
single odd step choose a unit predecessor of gap at most four.
At the original endpoint of phase $i+d$ start with a unit of
height at most $4h_{i+d}$. After $d$ reverse odd steps, the
starting height is at most $4h_{i+d}2^s3^{-d}$ with
$s\le(2-1/N)d+O(N)$. Comparing with $h_i$ proves (2).
In particular every long enough interval of phase indices has
a positive fraction of the $b_a$ equal to one, since all other
gaps are at least two.

**Optional numerical version.** [PR 215, tilted transfer (1)][tilt]
with its absolute continuity and supplied-state inputs gives
positive odd unit ancestors for every sufficiently large $d$ at
exact shortcut clock $\lfloor20d/11\rfloor$. Here the tilt
$\theta=11/20$ is strictly inside the cited interval and its
entropy exceeds $\log3$. Thus
$$
               b(i,d)\le \lfloor20d/11\rfloor+2                 \tag{3}
$$
uniformly for sufficiently large $d$. This use is source-qualified.
The external estimates and certificates for the tilt are not
replayed here.

For the merger application, at each phase let $m_i$ be the
smallest ordinary odd integer. They tend to infinity at both
ends and $m_{i-1}\le16m_i/3+1$. At large integer $X$ take $L$
the first index with $m_L<X$ and $x_-$ the smallest $m_i$ for
$i<L$. Thus $X\le x_-<16X/3$, and all smaller partners in $C$
have strictly later phase, including even partners after stripping
powers of two. At that chosen phase $i$, $H(x_-)/h_i$ is a power
of two bounded by $1/c$, so write it $2^a$ with $a=O(1)$.
If a smaller partner $y$ has phase $i+d$, write $H(y)=2^k h_{i+d}$
with $k\ge0$. The meeting gives
$$
                    u=-d<0,\qquad v=k-a-b(i,d).
$$
This proves the assertion with (2). With the additional
$H(x)/x<9/8$ of [Clocks §3][clocks], $a=0$ and $v<u$ as there.
That bound uses the published $2^{71}$ computational cutoff.
Together with (3) we obtain the numerical version in the
introduction.

**Alternative without the external cutoff.** The small-cutoff
case of the [reciprocal sum calculation](../residue/check_balance.py)
in this pass is enough. Under its finite-chain estimate, every
escaping path has $H(x)/x\le\exp(0.931/3)<\sqrt2$. Indeed its
states are distinct and avoid all integers through $18\cdot2^{17}$
by the elementary exhaustion there, so this follows by summing
$\log(1+1/(3T^i x))$ over odd departures and passing to the limit.
Now $H(x_-)/h_i<\sqrt2$ by ordinary minimality, forcing $a=0$.
Also $H(y)/H(x_-)<\sqrt2$ while $v\ge u$ would give
$H(y)/H(x_-)=3^d2^v\ge(3/2)^d$. This again gives $v<u$.
The same alternative works for the semicircle argument in §3.

As with the original two-clock test, a cover at
unboundedly many scales violating this necessary condition would
exclude escapes. We do not have such a cover.

## 2. Exact shells and their limiting intensity

For fixed $C$ let $\rho_C$ be the positive finite measure on $[c,1]$
given by the ordinary limiting distribution of $w(x)$, with zero
mass for $x\notin C$. We use [PR 246, Gauge §1][gauge] and
[Order §1][order] for existence and positivity. Equivalently
$w(x)=2^{-\theta(x)}/H(z_0)$ with $\theta$ of [Spectrum](SPECTRUM.md).
Set $\nu=\frac12 B\log 2$ using the natural logarithm. For an integer
phase $j$ and an exact height $Y\in H(z_0)3^j2^{\mathbb Z}$ let
$$
       P_j(Y,I)=\frac1Y\#\{x\in C:\ x\ \text{odd},\ j(x)=j,
                                    \ H(x)=Y,\ w(x)\in I\}.
$$
Both clocks are fixed by $(j,Y)$ in (1). For $j<0$ define
$$
     G_j(Y)=\frac1{\sqrt{4\pi |j|}}
                 \exp\left(-\frac{(\log_2Y+Bj)^2}{4|j|}\right)
$$
and put $G_j(Y)=0$ for $j\ge0$. Our proposed uniform local limit
for this one component is
$$
  \boxed{\displaystyle
     \sup_{j,\ I}
       \sqrt{\log_2 Y}\left|P_j(Y,I)-
                         G_j(Y)\nu\int_I v\,d\rho_C(v)\right|
                  \longrightarrow0 .}                            \tag{4}
$$
The supremum means uniformity over all admissible $(j,Y)$ with
$Y$ tending to infinity, and all real intervals $I$. In
particular at $j=-n$ and $|\log_2 Y-Bn|\le C_1\sqrt n$ the number
of odd starts in that exact shell is of order $Y/\sqrt n$.
At a fixed phase the bound is $o_C(Y/\sqrt{\log Y})$. Large
heights in a fixed phase may represent launches merging very late.

### A decomposition over records

Use odd units $z$ and call $z$ a record when
$A_i(z)<\sigma i$ for all $i\ge1$, with $A_i$ the total shortcut
clock through $i$ odd returns and $\sigma=\lambda+10^{-10}$.
By [Spectrum §2](SPECTRUM.md) there are $O(R^{0.93647})$ such
escaping records in $[R,2R)$ over all components. Indeed the odd
gap condition implies $Q_k>k/\sigma$ for every shortcut prefix
$k>0$, since the count has advanced at the first step of each
nonempty gap. In particular their reciprocal sum is finite.

For odd $x$, take the last maximum of $A_i(x)-\sigma i$ over
$i\ge0$. It occurs at a finite $d$ by (1), since
$2^{A_i}3^{-i}=H(x)/H(S^i x)\le H(x)$. Then $z=S^d x$ is a
record and the reversed gaps obey the cone condition of
[Spectrum §3](SPECTRUM.md). Conversely every such inverse word
at a record gives precisely this cut. For $d>0$ the record is
a unit, and for $d=0$ it can be a multiple of three.

Let $U_d(s,z,J)$ be the cone row of [Transfer][transfer]
with the same $\sigma$, retaining the real inverse offset $Z_d$
in $J$, and write $L_z(J)$ for the leading limiting measure
$H_0(z,J)$ of that expansion. Every counted launch satisfies
$$
          Y=2^s3^{-d}H(z),\qquad w(x)=(z-Z_d)/H(z).
$$
Thus we have the exact formula
$$
 P_j(Y,I)=
  \sum_{\substack{z\in C\ \text{odd record}\\r=j(z)\ge j}}
    \frac1{H(z)} U_{r-j}\left(s,z,z-H(z)I\right),
    \qquad s=\log_2(Y/H(z))+\lambda(r-j).                         \tag{5}
$$
For $d=0$ use a single atom at zero in both $s$ and offset.
The variable $s$ is integral by (1). At this height there is no
rounding of the shortcut clock. The launch need not be a unit.

### Identifying the limiting measure

Define
$$
          A_C(I)=\sum_{z\in C\ \text{odd unit record}}
                        L_z(z-H(z)I)/H(z).
$$
We claim $A_C(dv)=\nu v\,\rho_C(dv)$. Indeed sum (5) over all
phases and all heights $Y\le2^n$ with a bounded continuous test
of $w$, and divide by $n$. For fixed $z$ the cone forces
$d\le n/(\sigma-\lambda)$, and the unrestricted sum over $s$
is uniformly bounded by [Transfer §3][transfer]. For
$d\le (1/B-\epsilon)n$ the cutoff omits a vanishing mass uniformly
as $n\to\infty$, since $s-2d$ must exceed $B\epsilon n-O_z(1)$
to be omitted. For $d\ge(1/B+\epsilon)n$ the retained mass tends
uniformly to zero by the opposite tail. These estimates follow
from [Spectrum (7)](SPECTRUM.md) with arbitrarily large order and
its exponential tail, handling bounded $d$ directly. The middle
cost after dividing by $n$ is $O(\epsilon)$ per fixed $z$ before
the factor $1/H(z)$. The uncut rows converge to $L_z$ and
nonunits contribute only at $d=0$. Summable domination by
$O(1/H(z))$ on records gives limit $A_C/B$ as a measure.

On the launch side this is a count of odd inputs with weights
$1/H(x)=w(x)/x$. Replacing $H(x)\le2^n$ by $x\le2^n$ changes
bounded weighted mass because $H(x)\asymp x$. The measure on
odd inputs has half the ordinary mass by subtracting the even
inputs, since $w(2x)=w(x)$ and membership is unchanged. Partial
summation therefore gives $(\log 2)v\rho_C(dv)/2$ after dividing
by $n$. This proves the claim.

### The local limit

Put $n=\log_2 Y$. The terms of (5) with $H(z)>2^{n/2}$ are
negligible even after multiplication by $\sqrt n$, using the
power tail of record reciprocals and uniform boundedness of the
cone rows. For the others, $s\ge n/2$. If $d=r-j\le n/16$ use
the exponential tail for $s\ge8d$ or the empty-depth convention.
If $d>n/16$, (7) of Spectrum bounds $\sqrt n U_d$ uniformly.
Thus, up to a uniform vanishing tail, only a fixed finite list
of records is needed at any requested accuracy.

For each fixed unit record, as $d\to\infty$ the central expansion
from [Transfer (6)][transfer] gives uniformly in $s,I$
$$
 U_d(s,z,z-H(z)I)=
      \frac{L_z(z-H(z)I)}{\sqrt{4\pi d}}
           \exp\left(-\frac{(s-2d)^2}{4d}\right)+o(d^{-1/2}).
$$
This uses the uniform local central limit formula for
$2^{-s}\binom{s-1}{d-1}$, obtained by Stirling in bounded
standardized windows and (7) outside them. Here
$s-2d=n+Bj-\log_2 H(z)-Br$ and $d=r-j$. For $d>n/16$ we can
replace $d$ by $-j$ and drop the fixed shift in $s-2d$, with
error $o_z(n^{-1/2})$ by bounded Gaussian derivatives. When
$d\le n/16$ or $r<j$ the proposed Gaussian is exponentially
small for this fixed $z$, or zero. Finally $\sqrt n G_j(Y)$
is uniformly bounded. Summable domination and the formula for
$A_C$ now prove (4).

## 3. A single lost odd step remains detectable

Take a uniform ordinary integer $x\in[2^N,2^{N+1})$ and let
$p_N(n)=\Pr(x\in C,\ g(x)=n)$ with $g=-j$. Put
$$
 F_C(s)=\int 2^{\{s+\log_2 v\}}\,d\rho_C(v),\qquad
     s_n=\log_2 H(z_0)-\lambda n.
$$
Braces denote fractional part. The function $F_C$ has period one,
lies between $d_C$ and $2d_C$ for $d_C=\rho_C([c,1])>0$ and has
mean $d_C/\log 2$. It is continuous since $\rho_C$ has no atoms,
for example by [Spectrum (1)](SPECTRUM.md). We have uniformly in
integers $n$
$$
           p_N(n)=2\nu G_{-n}(2^N)F_C(s_n)+o_C(N^{-1/2}).        \tag{6}
$$
To include even launches, add
$2^{-a}P_j(Y2^{-a},I)$ over $a\ge0$ in (4). This doubles the
leading term. For each fixed $a$ the Gaussian is unchanged to
the indicated precision, and the sum can be truncated by the
uniform bound $P_j(Y,I)\ll_C(1+\log_2 Y)^{-1/2}$ at $Y\ge1$,
using the trivial bound beyond $a>(\log_2 Y)/2$. For a shell
at $Y$ count $w(x)\in[2^N/Y,2^{N+1}/Y)$ and multiply by
$Y/2^N$. Only boundedly many shells can contribute, all with
$\log_2 Y=N+O(1)$. At fixed $v=w(x)$ there is precisely one
candidate $Y$ in the lattice (1), and then
$vY/2^N=2^{\{s_n+\log_2 v\}}$. This proves (6).

For any integer shifts $r_N$ with $r_N/\sqrt N\to b$ finite
and $\lambda r_N\bmod1\to a$, let $\phi$ be the centered
normal density of variance $2/B^3$. Then
$$
 \lim_N \sum_{n\in\mathbb Z}|p_N(n)-p_N(n-r_N)|
     =(\log 2)\int_{\mathbb R}\int_0^1
             |\phi(t)F_C(s)-\phi(t-b)F_C(s+a)|\,ds\,dt.          \tag{7}
$$
Indeed restrict first to $|n-N/B|\le K\sqrt N$. The uniform
errors in (6) sum to $o_K(1)$. There
$B\sqrt N\,G_{-n}(2^N)=\phi((n-N/B)/\sqrt N)+o_K(1)$, and
similarly for the shifted index. Average on consecutive blocks
of length $\lfloor N^{1/4}\rfloor$: the scaled $t$ changes by
$o(1)$, and the irrational rotation $s_n$ is uniformly
equidistributed on such blocks by the geometric sum on each
nonconstant trigonometric monomial and uniform approximation.
The resulting Riemann sums converge on the compact interval.
Now let $K$ increase using [Phase (6)](PHASE.md) for the omitted
tails. This proves (7), since $2\nu/B=\log2$. If
$|r_N|/\sqrt N\to\infty$ the sum tends to $2d_C$ by the same
tightness.

The function $F_C$ is nonconstant under the singularity result
[Gauge (2)][gauge]. Indeed convolution on the circle with
$2^{\{s\}}$ has nonzero Fourier multiplier
$1/(\log 2-2\pi i k)$ at each integer $k$. A constant would
therefore force the projection of $\log_2 v$ to be uniform.
For $r_N=1$ the shift $a$ is irrational, so (7) is **strictly
positive**. Conditional on $C$ this distinguishes the true odd
clock from that clock plus one with a fixed advantage at equal
priors, even as its width grows like $\sqrt N$. Only the clock
is observed in this decision problem.

Alternatively use the small-correction bound of Clocks §3 in
place of singularity. Then $\log_2 v\in[-\log_2(9/8),0]$, of
length less than $1/2$, so its first Fourier coefficient is
nonzero. With this extra input, (7) gives the exact test
$$
    \sum_n|p_N(n)-p_N(n-r_N)|\longrightarrow0
      \quad\Longleftrightarrow\quad
       r_N=o(\sqrt N)\quad\text{and}\quad
                   \|\lambda r_N\|_{\mathbb R/\mathbb Z}\to0 .
$$
In fact equality of the integrands in (7) almost everywhere
forces $b=0$ by integrating in $s$ and then $a=0$ by that
coefficient. Apply this along subsequences. For a fixed modulus,
the ability to distinguish a one-step shift before reduction
is consistent with [Phase §3](PHASE.md), which proves asymptotic
uniformity after reduction.

The surviving oscillation is a restriction on a hypothetical
escape. The argument still permits an ordinary trajectory with
that modulation. [Finite checks](check_staircase.py) test the
clock accounting and the elementary periodization identity. No
escaping positive input or limiting profile was used in those
checks.

[clocks]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md
[shells]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/dependence/SHELLS.md
[lag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/dependence/LAGTAILS.md
[phase245]: https://github.com/GettysburgResearch/collatz/blob/46fa0faa7dc8d511c39927ab49903d7c375a6a92/research/further-20261216/sieve/PHASE.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[order]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/ORDER.md
[tilt]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/TILTED_ENTROPY_TRANSFER.md
