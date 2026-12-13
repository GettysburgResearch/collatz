# Replacing two discrete crossings by integrals in each clock class

**PROPOSED written estimates.** This continues [TRANSFER](TRANSFER.md),
using its K-independent bound and the same notation. Assume
$L=\min L_i\to\infty$ and $M\ge1,\ M\le L/2$. All clocks
here are those of the two independent comparison walks. In the
next application M will grow very slowly.

## 1. One stop with a fixed real level

Let $S_t=t-\gamma Q_t$ for independent fair bits, and
$T_D=\min\{t:S_t\ge D\}$, $D=L_i-M$. In this section $Q_t$ is
the fair odd count. At an integer pair $(t,q)$ set
$$
    y=(t-D/\mu)/\sqrt D,\qquad z=t-\gamma q-D,\qquad
    \sigma=\gamma/(2\mu^{3/2}),\qquad
    \lambda=\left(\inf_{j\ge1} S_j\right)_+ .
$$
Write $p(z)=\mu^{-1}\mathbf1_{[0,1)}(z)\Pr(\lambda>z)$,
and use $\phi_\sigma$ for the centered Gaussian density of
standard deviation $\sigma$. Then
$$
  \sum_{t,q\in\mathbb Z}
   \left|\Pr(T_D=t,Q_{T_D}=q)-
          \frac{\gamma}{\sqrt D}\phi_\sigma(y)p(z)\right|
                              \ll D^{-1/4}.                       \tag{1}
$$
This is the unsmoothed level version of [CLOCK §§2–3](../trace/CLOCK.md),
and uses only the fair-walk part of that argument.
In particular p has bounded variation and integrates to one.
Indeed the increment of the running maximum at date j is
distributed as the positive part of the minimum through j by
time reversal. Its expectation tends to $\mathbb E\lambda$.
The running maximum divided by j tends almost surely and in
mean to $\mu$, giving $\mathbb E\lambda=\mu$.

For (1) we may restrict to $|y|\le\log D$ by Hoeffding and its
maximal version. The comparison weights outside have the same
negligible tail by Gaussian summation since there is at most
one q per t for $0\le z<1$. Given the grade q, hitting first
at t requires $z\ge0$ and **every** reversed partial score
strictly greater than z. At the first reversed step this forces
$z<1$. By the hypergeometric concentration inequality all
suffixes of length at least $C\log D$ have score greater than
one except with probability $O(D^{-2})$, for C sufficiently
large. Indeed $q/t=1/2+O((\log D)/\sqrt D)$ in the window.
The same bound holds in the infinite iid law. The first
$\lceil C\log D\rceil$ reversed bits cost
$O((\log D)^2/\sqrt D)$ in variation to replace by fair bits,
by sampling without replacement. Finally Stirling gives
$\pi_t(q)=\gamma\phi_\sigma(y)/(\mu\sqrt D)+
O((1+\log D)^4/D)$ in this window. Summing the errors over
$O(\sqrt D\log D)$ sites proves (1).

## 2. A lattice with a common mesh bound

Write $D_i=L_i-M$ and give each clock pair the linear scaling
$$
     B_i(t,q)=(t/\sqrt{D_i},t-\gamma q),\qquad
                  B=B_1\oplus B_2 .
$$
Let $\Lambda\subset\mathbb Z^4$ have finite index, and
$G=\mathbb Z^4/\Lambda$. Use the reciprocal length
$$
      \rho=1/\min_{0\ne v\in(B\Lambda)^*}|v| .
$$
The star denotes the real dual for the integer dot product
pairing. Each translate of $B\Lambda$ tiles space by translates
of a fundamental cell about each point of radius at most
$C\rho$ with C absolute. Here is a short verification.
Take a smooth nonnegative bump supported on the unit ball and
of integral one. Periodize its dilation to radius $C\rho$ over
the lattice. In Poisson summation the total nonconstant
contribution relative to the constant is bounded by
$\sum_{j\ge1}O((j+1)^4)(1+Cj)^{-6}$ up to a fixed multiplier.
Indeed dual points are separated by $1/\rho$, giving this
packing estimate in shells of that thickness. Take C large
for strict positivity, then use the Voronoi cells.

Use the scaled **centered** variables $(y_i,z_i)$ of §1. Let
$V_i$ be as in TRANSFER and set
$$
                  b_i=\lfloor 2^{M-z_i}V_i\rfloor .
$$
We may keep V in the observations. For the stopped walks,
keep the clock coset, $b_1,b_2$, and the indicators of
$y_i$ lying in arbitrary prescribed intervals. These
observations are within
$$
                  O(L^{-1/4}+2^M\rho)                             \tag{2}
$$
in total variation of the following independent experiment
before applying the floors. Take the coset uniform, V uniform,
the two y's independent of density $\phi_\sigma$ and the
two z's independent of density p, all mutually independent.
One can also retain fixed interval tests of the z's. The
implicit constants are absolute for a bounded number of tests.

Indeed we can assume $\rho$ small. Use (1) on each arm.
In each coset the comparison mass is the Riemann weight for
the centered lattice with the factor $1/|G|$, since the
volume of a cell is $|G|\gamma^2/\sqrt{D_1D_2}$. Fix V.
On rounding the four coordinates to the center of a cell,
the sum of the absolute errors in the density, integrated
over all cells, is $O(\rho)$. To see this directly, the
Gaussian factors are bounded by $C e^{-c y^2}$ also
through a unit displacement, and their oscillation over a
radius $C\rho$ has integral $O(\rho)$. For p the oscillation
is bounded by the variation measure on that neighborhood
including its endpoints. Its integral is again $O(\rho)$.
Use these bounds one factor at a time, restricting the
z coordinates to $[-1,2]$. Interval tests change only in
$O(\rho)$ neighborhoods of their boundaries. Each b can
change only near $O(2^M)$ cuts in the z interval, giving
the claimed loss. Average over the cosets and V. This
argument applies to all events of the listed observations,
including sets depending jointly on the floors and the coset.
It gives no variation bound between the discrete and continuous
unrounded variables themselves.

## 3. Uniform scalar means from the same binary comparison

Let $|f|\le1$ with $f(Tx)=f(x)$ above Y. Let
$A(l)=\mathbb E f(\lfloor2^l V\rfloor)$ using zero at zero.
For large M, uniformly in $Y\le 2^{M/3}$, the ordinary mean
$d(f)$ exists and for some absolute $a>0$,
$$
                        |A(M)-d(f)|\ll M^{-a}.                     \tag{3}
$$
This is a second route to a special case of [WEYL](../trace/WEYL.md).
It uses the counted fusion and binary character estimates
of TRANSFER, with the classical finite Diophantine type of
$\gamma=\log_2 3$ from linear forms in logarithms. It does
not require the extra trit comparison.

First, uniformly for $|v|\le 1$,
$A(M+v)=A(M)+O(M^{-a})$. In (3) of TRANSFER take equal
initial widths for the two arms, a dummy second label, and
$n=\lfloor M/20\rfloor$. The nearby short rational is 1.
We have, for $l=M+v$ or M,
$$
      A(l)=\sum_q\pi_t(q) A(l-t+\gamma q)+O(M^{-a_0})
$$
with $t=n+O(M^{1/4})$ and some $a_0>0$. Here one uses
only TRANSFER §1, which works unchanged with the lower bound
$K\ge M-1$. The exponent may be reduced. Choose integers
$|h|+|d|\ll M^{1/4}$ with $|v-h+\gamma d|\ll M^{-a_1}$
for some $a_1>0$, by finite type and Erdős–Turán
discrepancy on the first $\lfloor M^{1/4}\rfloor$ multiples
of $\gamma$. Compare the two expansions at $t=n+h,n$
respectively, matching $q+d$ to q. The binomial cost is
$O(M^{-1/4})$ by unimodality and convolution. The remaining
cost is $O(M^{-a_1})$ since changing the log of the length
of a uniform interval by $\delta$ costs $O(|\delta|)$ in
variation. This proves the uniform shift assertion.

Now for every $L\ge2M$ use (2) of TRANSFER with both logs L
and one dummy label. The first stopped width has log in
$[M-1,M]$. The common uniform variable is independent of
that width. Hence $|A(L)-A(M)|\ll M^{-a}$ uniformly in L.
For fixed f this proves existence by Cauchy, comparing any
two large M at a common larger L. It proves the stated rate
by letting L tend to infinity. The ordinary integer average
differs from A by $O(2^{-M})$. The proof also works with
$Y\le2^{M/2}$ in (3), since TRANSFER §3 needs only
$1-1/10-1/4>1/2$ with its remaining $o(M)$ steps, and
§1 has $1-1/10-1/20-1/4>1/2$.

For $2^{-M/8}\le u\le1$, $Y\le2^{M/3}$ and Z of density p,
it follows that
$$
           \mathbb E f(\lfloor 2^{M-Z}u\rfloor)
                                     =d(f)+O(M^{-a}).             \tag{4}
$$
The variable inside the floor ranges from $2^M u/2$ to
$2^M u$. After division by $2^M u$ it has a density of
uniformly bounded variation. Apply partial summation to
(3) at the intervening scales using the enlarged Y range.
The same uniform bound holds in total variation for any
countably valued invariant mark, by taking all event
indicators. Countable additivity of its limiting law
follows from uniform Cauchy convergence in total variation.
This last claim concerns labels constant along T above a
fixed cutoff. It does not show that any particular label
has positive mass.
