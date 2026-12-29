# The centered ternary transfer on a critical boundary space

**Explore · PROPOSED · written proof for review.** We classify all
unit-modulus eigenfunctionals of the trit transfer in a space specified
by finite cylinder bounds. The classification uses an *ordinary positive*
representative in each cylinder. It gives a finite obstruction test and
an exact norm formula, but no exclusion of all the functionals. It deals
with nonperiodic escapes. Positive cycles still need a separate argument.

The sources for the proof are [PR 246, Increments](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md)
for signed launch sums in physical order, and that PR's
[Transfer](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md)
and [Towers](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TOWERS.md).
[One auxiliary estimate](TritMix.md) includes the extra precision
needed here. In particular no assumption on component densities is
used. For the distinction from ordinary functions or measures, note
that the coefficients $1/H(x)$ below need not be summable. We work
only on tests of mean zero. Addition of a constant to a density is
invisible on these tests.

## 1. A cylinder problem

A test is a complex function on trits depending on reduction modulo
$3^m$ for some $m$. Integration uses probability Haar, i.e. uniform
averaging at each finite depth. Define
$$
 F_a x=(3x+1)/2^a,\qquad
 K g(y)=\sum_{a\ge1}3\,2^{-a}
       1_{2^a y\equiv1\bmod 3}\ g((2^a y-1)/3).
$$
All divisions on a permitted branch make sense on trits. $K$ sends
depth $m$ to depth at most $m+1$ and preserves the integral, since
each branch ranges on one class modulo three. Hence it preserves
the space of centered tests.

Fix $|\zeta|=1$. Consider linear functionals $B$ on centered tests
such that
$$
          B(Kg)=\zeta B(g).                                        \tag{18}
$$
Write $I_m=\{1,3,\ldots,2\cdot3^m-1\}$, and use
$$
         d_m(r)=B(1_{r\bmod 3^m}-3^{-m}).
$$
The boundary condition for a fixed $A>1$ is a constant $C$ with
$$
        |d_m(r)|\le C(1/r+(1+m)^A 3^{-m})\qquad(r\in I_m).       \tag{19}
$$
Importantly these are the least positive **odd** representatives.

There are no trit limits other than the finite arrays in this
formulation. Equivalently impose zero sum, agreement under projection
by summing the three lifts, (19) and
$$
 \zeta d_m(r)=\sum_{a\ge1}3\,2^{-a} d_{m+1}(F_a r)
                 -3^{-m} B(K1-1).                                \tag{20}
$$
Here $F_a r$ is reduced to $I_{m+1}$, $K1-1$ takes values $-1,0,1$
on $0,1,2$ modulo 3, and the series in (20) is exactly a finite
rational combination by summing geometric progressions. The
subtraction term is essential. Centering does not commute with $K$.

**Classification.** The space (18)–(19) is in linear bijection with
bounded complex weights on the set of escaping components of the
positive odd Collatz map $\Phi x=(3x+1)/2^{v_2(3x+1)}$. Components
are equivalence classes under meeting after possibly unequal
numbers of steps. The same space is obtained for every $A>1$.
In particular for *one* unit $\zeta$ a nonzero solution exists
if and only if it exists for *every* unit $\zeta$, if and only if
there is a positive escape.

A finite obstruction version takes $\zeta=1$, $C=1$ and an integer
$A\ge2$. For each depth $l$ and $r\in I_l$, maximize
$d_l(r)$ on real arrays through depth $n\ge l$ subject to the
finite constraints above. The limit as $n\to\infty$ exists by
monotonicity and nonnegativity. **All** such limits are zero if
and only if there is no escape. Indeed the constraints are symmetric
under negation, and any positive limiting optimum gives a compatible
infinite solution by a diagonal subsequence in a product of bounded
finite-dimensional boxes. Conversely a nonzero solution at $\zeta=1$
may be made real, rescaled and given either sign.

## 2. From cylinders to ordinary atoms

Fix odd $x>0$. At all sufficiently large $m$ it is itself the
representative in $I_m$. The other two lifts in $I_{m+1}$ exceed
$2\cdot3^m$. By (19) and coherence, the sequence $d_m(x)$ tends
to $c(x)$ and in fact
$$
   d_m(r)=c(r)+O_{A,C}((1+m)^A3^{-m})\quad(r\in I_m),\qquad
                           |c(x)|\le C/x.                        \tag{21}
$$
The estimate follows by summing a geometric tail along the fixed
representative. For a fixed $a$ and $x$ the representatives of
$F_a x$ remain bounded along any subsequence only if $F_a x$ is
itself a positive odd integer, i.e. $a=e(x)=v_2(3x+1)$. Indeed a
recurring bounded representative gives equality after clearing $2^a$.
Use (21) and dominated convergence in (20) to get
$$
                  \zeta c(x)=3\,2^{-e(x)}c(\Phi x).              \tag{22}
$$
If $c=0$, then $B=0$. For a centered test $g$ of depth $l$,
(18), (21) and the last assertion of [TritMix §1](TritMix.md) give
$$
   |B(g)|=|B(K^n g)|\ll_{A,C}(1+n+l)^A\|K^n g\|_{L^1}\to0.
$$
Thus the apparently extra polynomial room in the cylinders cannot
produce invisible solutions with no ordinary atoms.

## 3. The ordinary solutions

The product of $3\,2^{-e(x)}$ on every positive odd cycle is
$\prod_{x\text{ in cycle}}(1+1/(3x))^{-1}<1$. Thus (22) vanishes
on all eventually periodic inputs. Every other forward path tends
to infinity by distinctness.

On such a path
$$
      H(x)=x\prod_{j\ge0}\left(1+\frac{1}{3\Phi^j x}\right)
$$
is finite. Here is a short counting proof. On the full shortcut
trajectory all states are distinct. Among starts in $[X,2X)$
apply $k=\lfloor(\log_2 X)/2\rfloor$ shortcuts. Except on
$O(X^{1-\eta})$ integers for an absolute $\eta>0$, the parity
word contains at most $.55k$ ones, by the binomial bound and
bijection modulo $2^k$. Intermediate states are at least $X/2^k$.
For remaining starts the endpoint is
$O(X(3^{.55}/2)^k)$ by multiplication of the odd corrections,
whose log sum is $O(k2^k/X)$. These endpoints are distinct on
the path. Hence a dyadic band contains $O(X^{1-\eta'})$ states
for an absolute $\eta'>0$. Summing over bands proves the claim.
In particular $H(x)/x\to1$ along a fixed escaping ray and
$H(\Phi x)=3\,2^{-e(x)} H(x)$.

Choose a basepoint in each escaping component $D$ and the
integer grade $k$ zero there with $k(\Phi x)=k(x)+1$.
If $\Phi^s x=\Phi^t x_0$ set $k(x)=t-s$, well defined by the
absence of cycles. All solutions of (22) with $\sup_x x|c(x)|<\infty$
are precisely
$$
       c(x)=b_D\zeta^{k(x)}/H(x)\quad(x\in D),\qquad c=0
                        \quad\text{elsewhere},                  \tag{23}
$$
with $\sup_D |b_D|=\sup_x x|c(x)|$. This follows by propagating
(22) to a meeting and using $H/x\to1$ along the ray.

## 4. Extension in ordinary size order

Given (22) with $|c(x)|\le1/x$ by normalization, set on centered tests
$$
               B(g)=\lim_{X\to\infty}\sum_{x\le X,\ x\ {\rm odd}}
                                      c(x)g(x).                 \tag{24}
$$
By [TritMix §3](TritMix.md) the limits exist. For a depth-$m$
indicator minus its mean, the tail past
$X=\exp((1+m)^A)$ is $O_{A,L}((1+m)^{-L})$ for all $L$, which
alone does **not** suffice for (19). We need the sharper
per-residue estimate. The same §3 proves that tail is
$O_A(3^{-m})$ using complete fine periods on the ordinary
source. Up to $X$, the terms other than the first representative
cost at most $O((1+\log X)3^{-m})$ by the harmonic series in an
odd arithmetic progression, as does the centering term. Enlarge
the constant for the finitely many small $m$. This proves (21)
and (19) for the constructed functional.

It remains to check (18) with the cutoff in (24). Exactly,
$$
       \sum_{y\le X,\ y\ {\rm odd}} c(y)K g(y)
                  =\zeta \sum_{\Phi x\le X} c(x)g(x).
$$
On the right all $x$ are positive odd. For fixed $y,a$ the
admissible inverse is the positive odd integer $(2^a y-1)/3$,
and absolute convergence for finite $X$ follows from the
branch weights. To replace $\Phi x\le X$ by $x\le X$, fix
$a=e(x)$. The change is a sum over the interval in odd $y$
between $X$ and $(3X+1)/2^a$, weighted by $\zeta^{-1}3\,2^{-a} c(y)$
and the centered test
$$
      1_{2^a y\equiv1\bmod 3}g((2^a y-1)/3).
$$
It tends to zero for fixed $a$ by (24). The magnitude is
$O_g((1+a)2^{-a})$ by the harmonic series, also if the lower
endpoint is below one. Dominated convergence proves (18).
Sections 2–4 prove the classification.

## 5. Exact boundary mass

The preceding argument yields a positive norm test beyond
individual coordinates. For any $p>1$,
$$
      \lim_{m\to\infty}\sum_{r\in I_m}|d_m(r)|^p
           =\sum_{x\ {\rm odd}}|c(x)|^p
           =\sum_D |b_D|^p\sum_{x\in D}H(x)^{-p}.              \tag{25}
$$
Indeed the $\ell^p$ norm of the error in (21) is
$O((1+m)^A3^{-m(1-1/p)})$. At $p=2$ the left side is also
the limit of
$$
       3^{-m}\sum_{0<j<3^m}|B(e(j\cdot/3^m))|^2
$$
by finite Parseval, where $e(t)=\exp(2\pi i t)$. This turns
a hypothetical escape into a persistent positive Fourier
energy **for every unit spectral parameter**. The proof gives
no upper bound forcing this energy to disappear. It would be
incorrect to apply a bounded-density uniqueness principle to
(19), whose permitted normalized cylinder densities are
unbounded.

## 6. Finite checks and unsuccessful shortcut

Run `python3 -B check_boundary.py` using standard Python 3. It
checks the integral, projection identity and $K1$ by exact rational
sums through depth four, and enumerates exact ordinary source-class
counts at three clocks. Only the highest instances of (20) are
needed in a finite problem, since summing over the three lifts of
$r$ visits all three lifts of $F_a r$ for each $a$.

An optional `--lp 7` uses SciPy to try the single objective
$B(K1-1)$ at $A=2$, $C=1$, $\zeta=1$. Each computed optimum
through depth seven was about $3.2$, saturating the trivial bound
at depth one. These are floating-point diagnostics with sums
truncated after 60 powers if needed, not certified linear programs.
The large polynomial allowance at small depths makes this particular
experiment insensitive. This single objective is not needed for
the all-coordinate compactness criterion in §1.
