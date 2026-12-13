# Moving lines on the binary and ternary periods

**Proposed written theorem.** A positive periodic measure built from all
finite words has two parts in its local limit. Vertical lines give
individual outcomes, including a test of Collatz at each positive
integer. The horizontal part is a singular measure on one side only.
It averages to constant density over its phases, yet at each fixed
nonzero horizontal slice it disappears on a set of dates of density
one. The finite identities, the vertical test and the reduction to
first-hit rows are elementary. Identifying the limiting horizontal
measure uses the earlier written first-hit theorems cited in §3.

Write $T(2v)=v$, $T(2v+1)=3v+2$ on the integers, $q_n(x)$ for the
number of odd departures and $A_n(x)=3^{q_n(x)}2^{-n}$. Call a
positive integer bad if it never reaches 1. Use the two coordinates
$(a,t)$, with $a$ horizontal and $t$ vertical. Set
$$
 h_n=2^{-n/8},\qquad B_n(x)=A_n(x)/h_n,\qquad
 K_n(da,dt)=\sum_{x\in\mathbb Z}\delta_{x+t/B_n(x)}(da)\,dt .
$$
Write $K_n^t$ for the displayed sum at a specified $t$. There is no
choice of conditional law in this definition. Let
$$
 D=\sum_{x<0}\delta_x+\sum_{x\ {\rm bad}}\delta_x,\qquad
 \lambda=\log(2/\sqrt3),\qquad \epsilon=(\log 2)/8 .
$$
Then $K_n^t\to D$ vaguely for each $t>0$, uniformly on compact
subintervals of $(0,\infty)$. More precisely for every integer m and
every such t,
$$
  K_n^t([m,m+1))=D(\{m\})\quad\text{for all sufficiently large n}.
                                                               \tag{1}
$$
This also has a version with no large-date assumption on the source
in §2.

For the two-dimensional statement put
$$
 \theta_n=(\lambda-\epsilon)n-\lambda(n\bmod2)
                       \pmod{2\lambda}.
$$
Let E be the unnormalized exit measure at 1 of §3, on $[c,1]$ with
$c>0$. For $s>0$, write $(-s)_* E$ for its image by $u\mapsto-su$.
For a real phase $\theta$ of period $2\lambda$ put
$$
 \Lambda_\theta=\sum_{j\in\mathbb Z}\sum_{e=0}^1
            s_{j,e}(-s_{j,e})_* E,\qquad
 s_{j,e}=2^e\exp(2j\lambda-\theta).
$$
As $n\to\infty$ along **any** sequence with $\theta_n\to\theta$,
$$
 \boxed{\displaystyle K_n\ \longrightarrow D(da)\,dt+da\,\Lambda_\theta(dt)}                         \tag{2}
$$
vaguely on the whole plane. All phases occur. Each $\Lambda_\theta$
is singular, carried by a null subset of $t<0$. In contrast the
Cesàro mean over $1\le n\le N$ converges vaguely to
$$
       D(da)\,dt+d_1\mathbf1_{t<0}\,da\,dt,                      \tag{3}
$$
where $d_1$ is the natural density of the basin of 1. The density
among all positives equals that among odd positives by splitting off
the initial power of two. Neither component of (2) determines
$d_1$ by a new numerical evaluation here.

For every continuous compactly supported g and $\eta>0$ one has
$$
 \lim_{N\to\infty}
 \sup_{d\le |t|\le L}
 \frac1N\#\{1\le n\le N: |K_n^t(g)-D(g)|>\eta\}=0              \tag{4}
$$
for all $0<d<L$. Thus the horizontal contribution to (3) comes
from a vanishing fraction of dates at any one fixed nonzero t.
The supremum in (4) is taken after the count.

## 1. Exact periods, Fourier coefficients and an affine tile

The trajectories through n ticks are determined modulo $2^n$ as
far as their parity words are concerned. Each word occurs once on
this grid. Indeed on the two parity branches the induced maps
on the next grid of half the size have odd linear coefficient.
At grade $q$ the slope in $a=x+t/B_n(x)$ is $2^n h_n/3^q$.
Thus the periods of $K_n$ include $2^n$ in a and $3^n/h_n$ in t.
The mean density is one.

Use $\exp(2\pi i u)=e(u)$. The Fourier coefficient against
$e(-ja/2^n-l h_n t/3^n)$ on the period rectangle, normalized by its
area, is
$$
  2^{-n}\sum_{q:\ l=-j3^{n-q}}\
           \sum_{0\le x<2^n:\ q_n(x)=q} e(-jx/2^n).             \tag{5}
$$
In particular all nonconstant frequencies are in two opposite
quadrants on the indicated lines. This follows by integrating
one full t-period for each starting residue. In the notation
of [FINITE_SUMS](FINITE_SUMS.md), if $C_n(w)$ is the numerator
of the reversed parity word, $3^q x+C_n(w)\equiv0\pmod{2^n}$.
Thus the inner normalized sums in (5) are precisely the transforms
of the separate grades at the characters $3^{-q}j$ of the binary
grid. Parseval gives
$$
 \sum_{j=0}^{2^n-1}\sum_{q=0}^n
   \left|2^{-n}\sum_{q_n(x)=q,\ 0\le x<2^n} e(-jx/2^n)\right|^2=1 .
$$
An evaluation of a single slice uses many more frequencies than
a bound on one coefficient.

An equivalent construction uses $f_w(r)=(3^q r+C_n(w))/2^n$
acting on both $\mathbb R$ and $\mathbb Z_3$. Give the initial
pair density $\mathbf1_I(r)$ against real Lebesgue and ternary
Haar measure, for a bounded interval I. Apply a uniform n-bit
word. The resulting density $w_{n,I}$ can be taken to be the
sum of the indicators of the images of the initial tile, because
each map has product Jacobian $2^{-n}$. Then
$$
           K_n^t(I)=\sum_{y\in\mathbb Z} w_{n,I}(y+h_n t,y).
                                                               \tag{6}
$$
Indeed ternary membership says $3^q\mid 2^ny-C_n(w)$, so
$x=(2^ny-C_n(w))/3^q$ is an integer. Its full parity word is
forced, by reversing the integer branches or by the binary-grid
bijection. The real preimage is $x+h_n t/A_n(x)$. This proves
(6) with the same endpoint convention for I on both sides.

For example the integer test (1) uses only the finite sum
$$
 \sum_{q=0}^n \mathbf1_{\{q_n(m-\lfloor 2^n h_n t/3^q\rfloor)=q\}} .
$$
This is a change of observable. It does not replace the needed
single-center estimate by an averaged Fourier bound.

## 2. Ordinary separation and the vertical test

For $x<0$ one has $A_n(x)|x|\ge1$ since $T^n x\le-1$ and
the intercept is nonnegative. If $x>0$ has not visited 1 before
date n, all odd departures are at least three. Hence
$$
 1\le T^n x\le x(10/3)^{q_n(x)}2^{-n},\qquad
 B_n(x)x\ge 2^{(1/8-\alpha)n}x^\alpha,\qquad
 \alpha=1-\frac{\log3}{\log(10/3)}<1/8 .                        \tag{7}
$$
The last inequality follows from $3^8>(10/3)^7$.
On fixed compact sets in the plane, these negative and unarrived
rows can therefore come only from a fixed bounded set of x.
Their shifts tend uniformly to zero there. Eventually the positive
ones in this bounded set that have still not arrived are precisely
the bad ones.

At zero $B_n(0)=2^{-7n/8}\to0$. For each fixed positive x that
reaches 1 we have $q_n(x)=n/2+O_x(1)$, so $B_n(x)\to0$. These
rows miss bounded a-sets at each fixed $t\ne0$. Their mass on
each compact set in the plane tends to zero, by integrating in a
with factor $B_n(x)$. For $t>0$ positive x can only shift to
the right. This proves the positive-slice assertion including
the half-open convention of (1).

There is a direct finite version for all positive x tested below
a growing cutoff M. For $0<t\le L$, if
$L(1+M)2^{-(1/8-\alpha)n}<1$, every bad
$1\le x\le M$ contributes its own unit interval in (1), since
$t/B_n(x)<1$. Other rows may add to this count. No control on
the hitting time of a good x is used in this direction.

## 3. The exact first-hit row at a fixed tick

Write $\tau(x)$ for the first date at 1, including date zero.
On a finite first hit let $u_x=A_{\tau(x)}(x)x$. These marks
lie in $[c,1]$ uniformly, by the product formula
$u_x=\prod 3y/(3y+1)$ over odd departures and the
[simple-path reciprocal bound](../cartier/CARTIER_TOWER.md#proof-of-the-lifetime-criterion).
Consider
$$
           M_k=\sum_{\tau(x)=k} A_k(x)\delta_{u_x}.
$$
The following uses three earlier written inputs. The
[marked first-hit recurrence, equation (4) and the paragraph identifying E](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CRITICAL_POISSON_PROFILE.md)
gives a summable signed array for each Lipschitz test. The
[exit formula at 1](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/FIRST_RETURN_POISSON.md)
gives $\int u^{-1}\,dE(u)=\lambda d_1$. The
[closed correction support theorem](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md)
gives $|K|=0$ for the closure K of all the marks $u_x$. Initial
halvings do not change those marks. These inputs and their
external analytic dependencies are not re-proved here.

In particular
$$
                         M_k\Longrightarrow E .                 \tag{8}
$$
To see exactly why the fixed-tick normalization is E, first
restrict to odd sources. For a Lipschitz test $g$ let $m_{j,d}$
be their weighted sum of $g(u_x)$ with first hit at odd grade j
and tick d, using weights $A_d(x)$. The cited recurrence gives
$$
 m_{j,d}=\sum_{i\le j,b\le d} c_{i,b} G_{j-i}(d-b),\qquad
 G_0=\delta_0,\quad
 G_j(d)=\binom{d-1}{j-1}2^{-d}\mathbf1_{d\ge j}\quad(j>0),
$$
where $\sum|c_{i,b}|<\infty$ and $\sum c_{i,b}=E(g)$.
But $\sum_{j\ge0}G_j(d)$ is 1 at zero and $1/2$ at every
positive d. Thus $\sum_j m_{j,d}\to E(g)/2$ by dominated
convergence. Restoring the initial halvings gives
$M_k(g)=\sum_{d\le k}2^{d-k}\sum_j m_{j,d}$, proving (8).
The test 1 bounds the masses uniformly, so continuous tests
follow by approximation.

## 4. The horizontal component

If $n\ge k=\tau(x)$, the remaining ticks go around $1,2,1$.
Therefore
$$
 B_n(x)x=s_{n,k}u_x,\qquad
 s_{n,k}=\exp\big(\lambda k-(\lambda-\epsilon)n\big)
                     (\sqrt3)^{(n-k)\bmod2}.
$$
Writing $k=(n\bmod2)+2l+e$ with $e\in\{0,1\}$ converts these
scales into the two progressions $s_{j,e}$ at $\theta_n$, since
$\sqrt3\exp(\lambda)=2$. Every fixed compact interval of
positive scales is fully represented for all large n and its
rows have $k\to\infty$. Indeed the scale with $k=0$ tends to
zero and the scale at $k=n$ to infinity, and within each parity
successive scales have ratio $4/3$.

Against a continuous test $\Phi$ supported in $[-L,L]^2$, a row
of fixed k contributes
$$
 s_{n,k}\sum_{\tau(x)=k} A_k(x)
       \int_{-L}^L \Phi\big(a,-s_{n,k}u_x(1-a/x)\big)\,da .     \tag{9}
$$
This is the change of variable $t=B_n(x)(a-x)$. The minimum x on
nonempty rows tends to infinity as $k\to\infty$, since every
positive x has at most one first-hit date. Thus along a converging
sequence of positive scales bounded away from zero and infinity,
(9) tends to the corresponding integral against
$da\, s(-s)_*E$. The approximation is uniform for that compact
range by uniform continuity and (8). The total of (9) for scales
below $r$ is $O_\Phi(r)$ by the geometric progressions and the
uniform row bound. For scales above $2L/c$ and sufficiently large
n, the rows have $x>2L$, so they contribute nothing. These bounds
also show vague continuity in phase for the limiting sums.
Together with §2 they prove (2).

The support K is null, so the union of its indicated dilates is
null. On each parity the phases $\theta_n$ equidistribute modulo
$2\lambda$, since $\epsilon/\lambda$ is irrational by unique
factorization. Averaging a continuous compactly supported test g
over one phase period gives
$$
 \frac1{2\lambda}\int_0^{2\lambda}\Lambda_\theta(g)\,d\theta
     =\frac1\lambda\int E(du)\int_0^\infty g(-su)\,ds
     =d_1\int_{-\infty}^0 g(t)\,dt.
$$
Compactness of the phase circle and (2) now give (3).

## 5. Why the fixed-slice and averaged limits differ

It remains to check (4) for $-L\le t\le-d$. For a compact
a-window, all contributing first-hit rows have x growing
unboundedly, after removing any fixed finite set of sources as
in §2. Their scales must belong to a compact subinterval of
$(0,\infty)$ depending only on the window, d and L. This
follows from $-t=s_{n,k}u_x(1-a/x)$, $c\le u_x\le1$ and
$|a|/x\to0$ uniformly on these rows. Thus a contribution
requires the phase $\theta_n+\log(-t)$ to approach the compact
null subset
$$
        \{\log u+e\log 2\pmod{2\lambda}:
                           u\in K,\ e=0,1\}.
$$
The logarithm is Lipschitz on $[c,1]$. Cover this set by finitely
many open arcs of arbitrarily small total length. Equidistribution
of $\theta_n$ on a circle bounds the asymptotic frequency by that
total length divided by the period, uniformly over common
translations of the arcs. For uniformity one can first majorize
the translated arcs by intervals on a fixed fine grid, and then
refine the grid. Outside these dates only the vertical rows remain,
at shifts tending uniformly to zero. This proves (4).

The question whether D has any mass on the positive half-line is
exactly the original Collatz question. The additional horizontal
term, although made solely from trajectories reaching 1, has an
unknown total normalization through $d_1$. A proof from averaged
word statistics would have to account for the concentration in (4).

## Finite replay

Run `python3 check_moving_lines.py` in this directory. The
[checker](check_moving_lines.py) compares 616 exact rational
tile and slice evaluations, including signed shifts and equality at
endpoints, and checks the restoration of powers of two on first-hit
rows through tick 26. It does not test the limiting analytic inputs.
