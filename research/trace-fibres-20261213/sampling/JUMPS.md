# A stationary density with jumps at the rates of the ordinary cycles

**PROPOSED written theorem, source-qualified.** Use the density
$D_J$ of [RIGHT](RIGHT.md), the single-cycle calculation of
[BAND](BAND.md), [LOCAL](LOCAL.md), [BINS](BINS.md) and their
inputs. The last lower bound uses the strict-column input (S)
of [PR 233, DENOMINATORS §1][S]. We use no abc preprint.
Write $\log=\log_2$, $\gamma=\log 3$ and $\lambda=2-\gamma$.

## 1. Two measurements on the same distribution

For each ordinary positive primitive cycle C let H denote its
odd period, P its total shortcut time, $r_C=P/H$ and
$$
             \Lambda_C=P-H\gamma,\qquad
             d_C=\operatorname{dens}\{x\ge1:x\to C\}.
$$
Natural density exists by LOCAL taking one target on C.
The standard cycle has $r_C=2$ and $\Lambda_C=\lambda$.
For every $\rho>\gamma$ other than the $r_C$ define
$$
 \mathcal B_J(n)=D_J(-2^{-n})-D_J(2^{-n}).
$$
If $n_J/J\to\rho$ and $l_J\to\infty$ with $l_J=o(J)$, then
$$
 \boxed{\displaystyle
  \frac1{l_J}\int_{n_J}^{n_J+l_J} \mathcal B_J(n)\,dn
       \longrightarrow
  B(\rho)=\frac{\lambda}{2}\sum_{r_C>\rho}
                               \frac{r_C d_C}{r_C-\gamma}.}       \tag{1}
$$
There is no averaging of the trit depth J. The right side is
a locally finite decreasing step function. For $\rho$ in a
fixed compact subset of $(\gamma,\infty)$ only finitely many
cycles can enter the sum, since their minima are bounded.
In the range $\log(10/3)<\rho<2$ it equals $d_1$, the density
for the standard cycle. The left and right limits at any
$r>\gamma$ give
$$
 \sum_{r_C=r} d_C
    =\frac{2(r-\gamma)}{\lambda r}
                       (B(r-)-B(r+)).                             \tag{2}
$$
[RIGHT (3)](RIGHT.md) recovers instead the stationary masses
$w_C$ of those same basins. The two measurements use only the
laws of the affine series. They do not require that a list
of cycles be provided with them.

Assuming (S), each C contributes a jump of size
$\gg H$ with an absolute constant, including for arbitrarily
large periods. Thus boundedness of (1)'s profile all the way
down to $\gamma$ is equivalent to finiteness of the set of
positive cycles. We have no such uniform bound. Constancy
on $(\gamma,2)$ away from jump points excludes nonstandard
positive cycles. It still allows escape.

## 2. The finer observation at bounded log resolution

Choose an odd site a on each contributing cycle. Extend its
gap list $g_i$ periodically to all $i\in\mathbb Z$, numbered
so $g_1$ is the first gap out of a. Put
$$
    W_0=0,\qquad W_i-W_{i-1}=g_i-\gamma,\qquad
                       W_{i+H}=W_i+\Lambda_C .
$$
For any x reaching a let k be the first-hit odd count and t
the first-hit time, so that
$$
                   U(x)=\frac{x3^k}{a2^t}\in[c_*,1].
$$
Denote by $\sigma_C$ the measure from LOCAL for the stopping
label a and this product. Its mass is $d_C$. Define the
locally finite $\Lambda_C$-periodic measure
$$
     \mathcal P_C=
     \frac{\lambda}{2}\sum_{i\in\mathbb Z}\sum_{b=0}^{g_i-1}
               (v\mapsto W_i-b-\log(av))_*\sigma_C .             \tag{3}
$$
For any continuous compactly supported real test $\psi$ and
the same $n_J$ as in §1, with $z_J=n_J-\gamma J$,
$$
 \int \psi(u)\mathcal B_J(n_J+u)\,du
    -\sum_{r_C>\rho}\int\psi(s-z_J)\,d\mathcal P_C(s)
                                         \longrightarrow0.        \tag{4}
$$
The measures in (3) have no atoms by BINS. In particular
(4) holds for interval indicators with fixed endpoints, by
the positive-measure comparison below and compactness of
the periodic translations. Each C contributes total mass
$(\lambda/2)P d_C$ per period. Partition a diverging
interval as in (1) into unit intervals and a remainder.
The errors are uniform since every sequence of starting
points in the interval has the same limiting ratio to J.
This proves (1) from (4).

## 3. First-hit levels at an arbitrary site

The single-cycle input [BAND (4)](BAND.md) extends to a
fixed a in the following form:
$$
    \sum_{\substack{x>0\ {\rm odd},\ x\to a\\ k(x)=k}}
                    x^{-1}\delta_{U(x)}
       \Longrightarrow \frac{\lambda\ln2}{2}\,\sigma_C.           \tag{5}
$$
Here are the details of the change. A first-hit word of
length t with grade k determines the start uniquely and
$1/x\le c_*^{-1}3^k2^{-t}/a$. For $k\ge1$, doubling the
odd starts any number of times gives the all-start sum with
twice the mass and unchanged product. The target is odd.
The predecessor $(2x-1)/3$ gives all the new odd terms
from $x\equiv2\bmod3$, with one possible exclusion if the
predecessor is a itself. That case occurs at just one fixed
grade, from $x=Ta$. The one-trit argument in BAND §1
therefore proves convergence of the sums. On sufficiently
large octaves the first hit of the fixed a cannot occur
within the initial quarter of the binary digits by
$T^t x\ge x/2^t$.

The concentration proof [ASYMMETRY §4](ASYMMETRY.md)
for $t-2k=o(\log x)$ in ordinary density on this basin uses
the same two branches up to first hit, with the one
exceptional state now a. Its effect in the recurrence there
is $O_a(1/X)$, and the test of $t-2k$ is again read after the
initial short parity prefix, including the odd count. Hence
the same conclusion holds. Now
$$
       \log x-(t-2k)=\lambda k+\log(aU(x)).
$$
The bounded last term and the first-hit word tail just
described permit replacement of $k\le K$ by
$\log x\le\lambda K$ at reciprocal cost $o(K)$, exactly
as in BAND §1. LOCAL on octaves gives the Cesàro limit in
(5), dividing the all-start limit by two. This identifies
the weak limit.

## 4. Proof of the finer comparison

For bounded u use $s=2^{-n_J-u}$. By RIGHT (4) and its
negative-side version both sides are sums of $f(y\pm2^h s)$
over positive odd y and $L_{J-1}(y)<h\le L_J(y)$.
There is $\eta>0$ such that, apart from y reaching one of
the finitely many cycles $r_C>\rho$ and hitting its chosen a
at grade $k<J$, we have
$$
                 L_J(y)\le\log y+(\rho-\eta)J+O(1).
$$
Indeed the log correction on the full path until this grade
is a sum over a simple segment and possibly several full
turns. Simple segments have uniformly bounded log correction
by LOCAL §2. Remove full turns at rate $r_C-\gamma$.
There is a strict gap between $\rho$ and the next smaller
cycle rate by local finiteness. For a fast C not yet at its
chosen a the path is still simple up to that endpoint.

These omitted terms cancel to $o(1)$ uniformly. For
$2^h s\le1/2$ use the summable modulus at positive integers
from [ASYMMETRY (2)](ASYMMETRY.md). Each y occurs at most
once per half-open dyadic interval of displacements and
every fixed y has vanishing displacements in this class.
Use dominated convergence first on y for each interval and
then on the intervals. Terms of larger displacement have
$y\gg2^{\eta J}$, and their cost is
$O(\sum_{y\gg2^{\eta J}} (\log y+2J)y^{-2})$.

For a fast cycle and $k<J$ put $i=J-k$. Its dates h are
$t+L_i(a)-b$, $0\le b<g_i$, where t is the first-hit time
from y. Direct substitution gives
$$
          \frac{2^h s}{y}=2^{w-u},
   \qquad w=W_i-b-\log(aU(y))-z_J .                               \tag{6}
$$
The positive side now contributes $o(1)$ since for each
fixed y the argument tends to infinity, and there are
boundedly many terms per y with a summable majorant.
On the negative side, terms with w well below the support
so $2^{w-u}<1/2$ vanish in sum by the same domination,
and terms with w above it give zero.

The remaining i lie in a bounded interval around
$z_J/(r_C-\gamma)$, of bounded length independent of J
because $W_i=(r_C-\gamma)i+O_C(1)$. Both i and k tend to
infinity. On this compact range of w the integral
$$
 \int \psi(u) f(y-y2^{w-u})\,du
            =\frac{\psi(w)+o(1)}{y\ln2},\qquad y\to\infty         \tag{7}
$$
is uniform in w. Substitute $v=y(1-2^{w-u})$. The integral
times $y\ln2$ has kernel
$\psi(w-\log(1-v/y))/(1-v/y)$ against $f(v)\,dv$ for
$0<v<y$. The kernel is uniformly bounded because $\psi$
is compactly supported. Use uniform continuity on bounded
v ranges and then the integrable tail. All starts at these
grades k go to infinity uniformly since each fixed y has
only one first-hit grade. Hence (5), which has bounded
masses, allows summation of (7). Use (5) on the compact
family of translated tests of $\log(aU)$ in (6), or take
subsequences of the bounded translations. The result is
(3)–(4). The discarded signed part has vanishing local
absolute integral and the retained negative-side density
is nonnegative. This justifies the interval approximation
in §2.

## 5. Minimum size of an individual jump

Assume (S) as above. For every odd y on C choose an odd
positive ternary unit
$$
                 z_y=(2^g y-1)/3
$$
with g in a fixed sufficiently high interval of twelve
consecutive integers, and require that $z_y$ be off C.
The powers of two run through the units modulo nine in
six steps. Of the three choices giving $2^g y=1\bmod 3$
in six steps, two give unit predecessors. At most one is
the odd cycle predecessor. The chosen $z_y$ has $S z_y=y$,
is comparable to y with absolute constants and can be
required to exceed any fixed absolute threshold. In
particular the trees entering the cycle through these
chosen vertices are pairwise disjoint.

We recall the uniform harmonic lower bound, as in
[PR 234, CROSSING §7][X]. At a unit z above the threshold,
for every sufficiently large k take legal strict words
of k inverse gaps as in (S). Their total affine slope
$3^k/2^t$ is bounded below by a fixed positive constant
even with $t\le C_0 k$ for large absolute $C_0$, by the
unrestricted geometric tail multiplied by $3^k$.
Every positive gap prefix has elapsed time greater than
$35/22$ times its grade. Its slope is thus at most
$(3/2^{35/22})^{\rm grade}$ and all intercepts are bounded
by summing a geometric series. For the chosen large z
each positive-grade predecessor is strictly greater than z.
Legality gives ordinary odd vertices with exact gaps.
In particular all the starts at all grades are distinct,
since they visit z for the first time at the indicated
grade. Each contributes at least $3^k/(2^t z)$ to reciprocal
mass and is at most $2^{C_0 k}z$.

Use $z=z_y$, sum grades through K, then sum these disjoint
families on C. Divide by $K$ and let $K\to\infty$ at this
fixed cycle, using harmonic density from natural density.
This gives
$$
       d_C\gg\sum_{y\in C\ {\rm odd}}\frac1y
          \gg\sum_{y\in C\ {\rm odd}}\log(1+1/(3y))
          = H(r_C-\gamma).
$$
Thus the term of C in (1) is $\gg H$. A bounded step
function forces bounded periods, and bounded periods
permit only finitely many cycles by the finite parity
dictionary ($P\le2H$ and a fixed word has at most one
rational fixed point). Conversely finitely many cycles
give a bounded function. This lower bound does not control
the profile as $\rho\downarrow\gamma$ from above.

[S]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/DENOMINATORS.md
[X]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md
