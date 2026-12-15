# One parity bit per arm, with an explicit null value

**PROPOSED written theorem, source-qualified.** Take two **neighboring
ordinary integers**. Keep those whose affine trajectories have yet
to join after reading the initial binary block. Observe a single
common future parity bit on each. Universal convergence is equivalent
to their conditional disagreement probability settling at an explicit
constant over a range of dates. The low-density exceptions permitted
below can include whole dates or whole octaves.

The inputs are [ENTRANCE](ENTRANCE.md), [ANTIPHASE](ANTIPHASE.md),
[CUTS (2),(4)][C] and the record argument of
[WINDOW §3](WINDOW.md), with their dependencies. We give an
inverse argument below. It recovers agreement probabilities at
large grade separations from a single pair of neighboring starts
tested over several dates and octaves. We do not prove that the
observed frequencies have the required value.

## 1. Statement

Use the shortcut T. Take a uniform integer a on $[2^n,2^{n+1})$.
Write $e_j(x)$ for the parity of $T^j x$ and $Q_n(x)$ for the
number of odd departures among the first n. Put
$$
 \begin{aligned}
  A_n &= \{(Q_n(a),T^n a)\ne(Q_n(a+1),T^n(a+1))\},\\
  R_{n,L} &= \Pr(e_L(a)\ne e_L(a+1)\mid A_n),\\
  \gamma&=\log_2 3,\qquad \mu=1-\gamma/2,\qquad r_*=\sqrt\mu/2.
 \end{aligned}
$$
For example $a=2^{n+1}-1$ belongs to $A_n$. The event has
probability of order $n^{-1/2}$. For all $L\ge n$ a parity
difference implies $A_n$. The following are equivalent:
$$
 \boxed{\begin{aligned}
   &\text{Every positive integer reaches one.}\\
   &\lim_{n\to\infty}\max_{5n\le L\le6n}|R_{n,L}-r_*|=0.\\
   &\liminf_{M\to\infty}\frac1{M^2}
        \sum_{n=M}^{2M}\sum_{L=5n}^{6n}|R_{n,L}-r_*|=0 .
 \end{aligned}}                                                    \tag{1}
$$
Thus a failure would force a fixed positive discrepancy on
a positive proportion of the tested pairs of scales and dates
in every sufficiently large such range. No rational starts,
trit weights, unknown component densities or eventual events
are needed in the test. The value $r_*$ is about $0.228$.

## 2. The response to a field of grade separations

For any large integer M and integer $L\in[5M,6M]$, use y
uniform on the **real** interval $[1,2)$ and define
$$
 \begin{split}
  Z_{M,L}(u)&=e_L(\lfloor2^M3^{\lfloor u\sqrt M\rfloor}y\rfloor),\\
  D_{M,L}(u,v)&=\mathbb E |Z_{M,L}(u)-Z_{M,L}(v)|^2 .
 \end{split}
$$
Only fixed compact ranges of real u and v are used at finite
M. These kernels are precompact for locally uniform convergence
with continuous subsequential limits D. Indeed if two exponents
differ by $o(\sqrt M)$, first condition on the fractional part
of the smaller real input. Its integer part is uniform over an
interval of log size $M+O(\sqrt M)$ up to endpoint errors.
The larger integer then equals $3^d$ times the smaller plus a
fixed offset below $3^d$ with $d=o(\sqrt M)$. The fair-tape
fusion estimate [MIXED (1)][B] for the pair applies through
$\lfloor M/4\rfloor$ bits with exponentially small rounding
error, giving agreement with probability tending to one.
This gives the sequential modulus of [ENTRANCE §2](ENTRANCE.md).

For a bounded continuous symmetric kernel D vanishing on the
diagonal let
$$
  \Lambda_t(D;b)=\frac4t\int_{u<v}(v-u)\phi_t(u-b)\phi_t(v-b)
                               D(u,v)\,du\,dv,                    \tag{2}
$$
where $\phi_t$ is the centered Gaussian density of variance
$t/4$. Use a subsequence with $D_{M,L}\to D$. Take any
integers $n,s,j$ varying on it with
$$
 \frac{s}{M}\to t\in(0,1/10),\qquad
     n-s+\gamma j=M+o(1),\qquad
         (s/2-j)/\sqrt M\to b\in\mathbb R .
                                                                    \tag{3}
$$
In particular $n/M\to1+\mu t$. Then
$$
 \boxed{\displaystyle
     R_{n,L+s}\longrightarrow
          \frac{\sqrt{\pi(1+\mu t)}}2\,\Lambda_t(D;b).}             \tag{4}
$$

Here is the application of [ENTRANCE](ENTRANCE.md) to this
moving cut. Write h for its two-arm potential of $a,a+1$.
It is strictly positive, since at the first step their grade
gap is one and the expected absolute gap is nondecreasing.
At date s for an unjoined prefix the states are
$3^{g_i}w+c_i$ at the unread integer w uniform on
$[2^{n-s},2^{n+1-s})$. Truncate to
$|g_i-s/2|\le C\sqrt M$, and residuals at most $M^{12}$ about
the common center. The discarded scaled error is
$O_t(C^{-2})+o(1)$ by [ENTRANCE (6)](ENTRANCE.md) and its
residual estimate. Denote the smaller grade by $g_1$, with
$d=g_2-g_1$. Remove the spacing and offsets as in
[ENTRANCE §2](ENTRANCE.md), leaving
$$
       X,\quad 3^d X,\qquad
       X\ \text{uniform integer in }[2^{n-s}3^{g_1},2^{n+1-s}3^{g_1}).
$$
The horizon from the cut is now L. In the spacing proof the
required time is
$$
       (\gamma g_1+(n-s)/2)/\mu+(n-s)/5+o(M),
$$
strictly below $5M$ on the entire range (3). Thus any bounded
test of the two terminal states is still permitted.

We may use the continuous common parameter y and round both
inputs $2^{n-s}3^{g_i}y$ down. Conditional on the fractional
part of the smaller input this changes the upper one by a
fixed displacement smaller than $3^d$, costing $o(1)$ by
the additive two-arm case of [MIXED (1)][B] since
$d=O_C(\sqrt M)$. A common change of variable in y next
replaces $2^{n-s}3^j$ by $2^M$ at cost $o(1)$ in probability
by (3). This uses a comparison of the **intervals of
integration**, with no stability assumption on individual
bits under small real dilations. Thus the conditional
difference probability equals
$$
          D((g_1-j)/\sqrt M,(g_2-j)/\sqrt M)+o(1)
$$
uniformly on the retained range. It is zero on fusion.

Apply [ENTRANCE §3](ENTRANCE.md) with normalization $\sqrt M$,
middle time s, and the translated kernel $D(b+\cdot,b+\cdot)$.
In detail the intermediate cut is $\lfloor\delta M\rfloor$
for $0<\delta<t/2$. The same proof gives its Brownian
expectation at duration $t-\delta$ up to $o_\delta(1)$ after
scaling and removing the truncations. Expanding at the diagonal
and then sending $\delta$ down to zero gives
$$
          \sqrt M\,\Pr(e_{L+s}(a)\ne e_{L+s}(a+1))
                                      \longrightarrow h\Lambda_t(D;b).
$$
Since $\sqrt n\Pr(A_n)\to 2h/\sqrt\pi$ by [CUTS (4)][C],
this proves (4).

## 3. Inverting the observations

For $d>0$ define
$$
                D^{(d)}(u,v)=\tfrac12\operatorname{erf}
                                      (\sqrt d\,|v-u|).
$$
A direct Gaussian integration in the variables $v-u$ and
$(v+u)/2$ gives
$$
         \Lambda_t(D^{(d)};b)=\sqrt{\frac{d}{\pi(1+dt)}} .        \tag{5}
$$
Indeed $v-u$ before ordering has variance $t/2$. Integrate
$r e^{-r^2/t}\operatorname{erf}(\sqrt d\,r)$ on $r>0$
by parts. In particular (4) gives $r_*$ on $D^{(\mu)}$
for every t and b.

Conversely, if (4) gives $r_*$ for all b and all t on
any open subinterval of $(0,1/10)$, then
$$
                              D=D^{(\mu)}.                        \tag{6}
$$
Put $E=D-D^{(\mu)}$. Up to a positive factor,
$\Lambda_t(E;b)$ equals
$$
 \int_{\mathbb R}e^{-4(z-b)^2/t}
        \left[\int_0^\infty r e^{-4r^2/t}
                     E(z-r,z+r)\,dr\right]\,dz .
$$
The bracket is a continuous bounded function of z.
Convolution by the displayed Gaussian is injective on such
functions. Indeed after multiplying by $e^{4b^2/t}$ the
expression extends to an entire function in b. Vanishing
on the real line implies vanishing on the imaginary axis,
so the Fourier transform of the bracket times the Gaussian
is zero. Now the bracket vanishes for all z and all stated
t. With $w=r^2$ it is a Laplace transform at $4/t$, hence
analytic in the right half-plane of that parameter.
The identity theorem and Fourier uniqueness on a vertical
line give $E(z-\sqrt w,z+\sqrt w)=0$ for all $w>0$ by
continuity. Symmetry and the zero diagonal prove (6).
The same conclusion holds from a dense set of $(t,b)$
by continuity in (2).


## 4. What convergence would give

Suppose every positive integer reaches one. Use
[ENTRANCE (1)](ENTRANCE.md) at n with c fixed equal to 5
and test $H_n(x)=e_{L-5n}(x)$ for any sequence $5n\le L\le6n$.
At the middle cut $s=\lfloor n/2\rfloor$ the kernel there
compares two starts $3^{k_n(u)}w,3^{k_n(v)}w$ for the common
remaining date $L-s$. By the spacing removal there and the
rounding comparison in §2 here we may instead use the two
real dilates with common y, rounded down. Their log sizes
are
$$
                   N_u=n-s+\gamma k_n(u)
                           =(1-\mu/2)n+O_u(\sqrt n)
$$
and similarly for v. Each reaches $\{1,2\}$ by the remaining
date with probability tending to one by the record argument of
[WINDOW §3](WINDOW.md), since
$L-s-N_u/\mu\gg n$. Endpoint errors from rounding real inputs
have negligible mass.

On arrival the signed parity $2e_{L-s}-1$ equals
$(-1)^{L-s}F$ for the landing phase F in
[ANTIPHASE §1](ANTIPHASE.md). Hence by (1) there with $q=1$
the limiting difference kernel in ENTRANCE is $D^{(d)}$
with $d=\mu/(1-\mu/2)$. Indeed the exponent gap divided
by $\sqrt{\min(N_u,N_v)}$ tends to
$|u-v|/\sqrt{1-\mu/2}$. For signs in $\{\pm1\}$ the probability
of unequal values is one half of one minus the product mean.
At time $t=1/2$ equation (5) gives $\sqrt{\mu/\pi}$.
Dividing the result of ENTRANCE by the nonfusion probability
as in (4) now gives $R_{n,L}\to r_*$. This holds uniformly by
the sequence choice, proving the second and third assertions
of (1).

## 5. Simultaneous tests from the lower average

Assume the third assertion of (1). Choose M tending to
infinity along a subsequence with the displayed normalized
sum tending to zero. For each fixed rational
$t\in(0,1/10)$ we can choose $n=n_M(t)$ with
$$
       n/M\to1+\mu t,\qquad
         M^{-1}\sum_{J=5n}^{6n}|R_{n,J}-r_*|\to0 .
$$
Indeed all but $o(M)$ choices in $[M,2M]$ have this average
bounded by a common quantity tending to zero. Take a nearest
good choice to the requested point.

For each rational b choose j within $o(\sqrt M)$ of
$$
                  \frac{n-M}{2\mu}-\frac{b\sqrt M}{\mu}
$$
such that $\|\gamma j\|_{\mathbb R/\mathbb Z}=o(1)$.
For instance minimize this distance among integers within
$M^{1/4}$ of the given value, using irrational rotation
equidistribution uniformly on translated intervals. Set
$s=n-M+\operatorname{nint}(\gamma j)$. These choices give
(3), independently of L. Now take L uniform on the integers
of
$$
             [a_0 M,b_0 M],\qquad a_0=5.01,\quad b_0=5.99 .
$$
For each fixed $(t,b)$, the shifted date $L+s$ lies in
$[5n,6n]$ for all large M. For the lower endpoint the limiting
margin divided by M is
$.01-(5\mu-1)t>0$. For the upper end it is
$.01+(6\mu-1)t>0$. Consequently
$$
                  \mathbb E_L|R_{n,L+s}-r_*|\to0                 \tag{7}
$$
for each of these countably many choices.

For every fixed u and v we deduce
$$
           \mathbb E_L D_{M,L}(u,v)\longrightarrow D^{(\mu)}(u,v).
                                                                    \tag{8}
$$
In fact convergence holds in probability over L. Otherwise
pass to a further subsequence where a discrepancy of some
fixed size has probability bounded below. By (7) we can
choose one L at each such M retaining this discrepancy and
making the errors in (7) tend to zero simultaneously for
each rational pair. To see this, enumerate the pairs and
enforce the first k errors below $1/k$ for each sufficiently
large M by Markov's inequality and the union bound, increasing
k slowly. Pass to a further subsequence with a locally
uniform limit D by §2. Then (4) and (6) contradict the
retained discrepancy. Boundedness yields (8).

## 6. Why a failure is incompatible with the recovered kernel

For every fixed real u, let $S_u=2Z_{M,L}(u)-1$ with the
same random y and L as before. If a failure exists, there is
a constant $\epsilon>0$, independent of u, with
$$
                 \liminf_M\mathbb E_{L,y}S_u\ge\epsilon .         \tag{9}
$$
Here is the lower bound. As in [WINDOW §3](WINDOW.md),
restrict to a fixed finite list of record sites up to
arbitrarily small probability. This is possible on both
success and failure. An input of log size
$M+\gamma\lfloor u\sqrt M\rfloor$ has time to the selected
site $M/\mu+o_{\Pr}(M)$, using the ordinary octave record
clock there. On success the remaining parity alternates
after a bounded transient on each fixed site. The average
signed contribution on those sites is $o(1)$.

On every failing site the lower odd frequency is at least
$22/35$ by [RECORD_CONES §1][E]. Hence the signed partial
sum up to date $(b_0-1/\mu)M$ is at least
$(9/35)(b_0-1/\mu)M-o(M)$. Removing the initial
$(a_0-1/\mu)M$ signs costs at most that many, and the
$o_{\Pr}(M)$ date errors cost $o(1)$ on the normalized
average by boundedness. Thus each such site contributes at
least
$$
          \frac{(9/35)(b_0-1/\mu)-(a_0-1/\mu)}{b_0-a_0}
                  > 0.10
$$
in the lower limit of its signed average over L. On removing
the finite-list restriction, (9) follows from the strictly
positive ordinary failure density p, for example with
$\epsilon=0.10p$. All estimates fix u before taking M
large. The lower bound is the same for every u.

But (8) implies for each fixed positive integer r
$$
 \lim_M\mathbb E_{L,y}
    \left(\frac1r\sum_{i=1}^r S_i\right)^2
       =\frac1{r^2}\sum_{i,j=1}^r
                    \operatorname{erfc}(\sqrt\mu\,|i-j|)
       \ll 1/r .
$$
The last bound follows by the Gaussian tail. This contradicts
(9) and Jensen for large fixed r, proving the first assertion
of (1). This last step uses no independence of the postcritical
bits, nor any limiting frequency hypothesis on escaping orbits.

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[B]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

