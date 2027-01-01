# Prime multiplicities on two trajectories of unrelated size

**Explore · PROPOSED, unconditional.** The map is the ordinary odd
map $2^{a(t)}x(t+1)=3x(t)+1$ on positive odd integers. We allow a
second such trajectory $y$ with gaps $b(t)$. A small gcd on the scale
of the *larger* state can miss an entire dependence when one state's
primes occur to much higher powers in the other. We compare the two
lists of prime multiplicities after normalizing each by its own size.

The starting point is [PR 237, Intersections §§2–3][inter].
That argument uses many nearby divisibilities to force a polynomial
to vanish. Here we give the smaller coordinate a growing degree,
force many derivatives to vanish as well, then use a Wronskian of
**bounded order** to rule out that multiplicity. This treats the
unbounded ratio of log heights without any abc or Vojta input.

## 1. The assertion

Use any two fixed polynomials $F,G$ from
$$
      \mathcal F=\{X\}\cup\{X^2+d:d\ge1\text{ squarefree}\}.
$$
For $x,y>1$ put
$$
  J_{F,G}(x,y)=\sum_p\log p\min\left\{
      \frac{v_p(F(x))}{\log x},\frac{v_p(G(y))}{\log y}\right\}.   \tag{1}
$$
Consider sequences of pairs of length $N\to\infty$ with
$\min_t\{x(t),y(t)\}\to\infty$, distinct entries within each arm,
and
$$
                  \sum_{0\le t<N-1}(a(t)+b(t))\le C N.         \tag{2}
$$
No comparison between their two heights is imposed.

**O1.** If at least one polynomial is quadratic, then
$J_{F,G}(x(t),y(t))=o(1)$ in probability for a uniform date.
When the polynomials are the same we require $x(t)\ne y(t)$.
For $F=G=X$ and every $\delta,\eta>0$, there is a **fixed finite
list** of positive rationals such that at most $\eta N$ dates
satisfy both
$$
       J_{X,X}(x(t),y(t))\ge\delta,\qquad
                y(t)/x(t)\text{ is outside the list}.           \tag{3}
$$
All assertions hold uniformly, with the list allowed to depend
on $C,\delta,\eta$. For raw states we also impose distinctness
across the two arms at each date.

This applies to any two distinct shifts on a primitive positive
cycle, without marking large states. It also applies on one
positive escape to windows of $N$ dates starting between $N$ and
$A N$ for any fixed $A$, with arbitrary distinct shifts in that
range. Indeed $x(t)\le (2^t)x(0)$ and summing the log identity
on each interval proves (2) with a fixed constant. An escaping
path tends to infinity by distinctness. No uniformity in the
choice of the fixed escaping launch is needed for that application.

## 2. Getting a finite list of windows

Order the two arms so $x(t)\le y(t)$ on the dates being counted,
exchanging the polynomials as well if needed. We may handle each
ordering separately. Fix any set of at least $\rho N$ dates having
$J_{F,G}\ge\delta$ and this ordering. We will prescribe a large
constant $m$ first. All but at most $\rho N/2$ of these dates
begin a window containing $m$ selected dates, including the
initial one, with length and total gap bounded in terms of
$C,\rho,m$. Indeed sum the lengths and total gaps up to the
$m$th selected date over the selected starts. Each step occurs
at most $m$ times, and the final $m-1$ starts can be discarded.
Apply Markov's inequality. This works for **any** subset of the
indicated size, including dates avoiding a given list.

For such a window let $X,Y$ be its initial pair, $H=\log X$,
$K=\log Y$, $k=\lfloor K/H\rfloor\ge1$. At its selected offsets
$t$ the two states are
$$
       T_t(X)=(3^t X+C_t)/2^{A_t},\qquad
       U_t(Y)=(3^t Y+E_t)/2^{B_t}.
$$
These finitely many possible maps have bounded coefficients,
and the log heights at each such offset are $H+O(1),K+O(1)$.
Write $f_t(U)=2^{A_t\deg F}F(T_t(U))$ and
$g_t(V)=2^{B_t\deg G}G(U_t(V))$. Different $f_t$ have disjoint
root sets: a common root would give an affine branch of positive
length carrying a root of $F$ to a root of $F$, impossible since
the roots have real part zero and the translation is positive.
The same holds for the $g_t$.

## 3. An auxiliary polynomial with a growing first degree

Take fixed integers $m,D$ with
$$
           D^2> 2m\deg F\deg G,\qquad 2D<m\delta/16.              \tag{4}
$$
These requirements are compatible by making $m$ sufficiently
large and taking $D$ just above the square-root threshold.
There exists a nonzero integral polynomial $P(U,V)$ of bidegree
at most $(kD,D)$, coefficients at most $\exp(O(k))$, such that
$$
             P\in(f_t(U)^k,g_t(V))\subset\mathbb Q[U,V]
                         \quad\text{for all selected }t.          \tag{5}
$$
The constants can depend on the finite list of windows, $D,m$,
but are independent of $k,X,Y$.

To verify the height cost, reduce the candidate monomials in
the coordinate $u=T_t(U)$, with second coordinate $v=U_t(V)$.
The two moduli become $F(u)^k,G(v)$. In each coordinate expand
the inverse affine change by the binomial theorem, using only
powers of three as denominators. Reduction of a power of $u$
for a quadratic uses
$u^{2j+r}=u^r((u^2+d)-d)^j$ with $r=0,1$, retaining powers
of $u^2+d$ below $k$. The linear case truncates at $k$.
The second coordinate has fixed degree. Thus all the linear
conditions have a common denominator a power of three bounded
by $\exp(O(k))$, and after clearing this denominator their
coefficients are at most $\exp(O(k))$. There are at most
$m k\deg F\deg G$ equations in $(kD+1)(D+1)$ unknowns.
The latter number is more than twice the former. Mapping the
integer box $[0,\lfloor\exp(c k)\rfloor]$ in each unknown
through the system gives fewer outputs than inputs for a
sufficiently large fixed $c$, by bounding each output in absolute
value by the number of unknowns times the entry and input bounds.
Take a difference. This proves (5). All reductions and ideal
memberships are valid over $\mathbb Z[1/6]$ since the only
leading coefficients to invert there are units of that ring.

## 4. Many derivatives vanish

Write $P_j=(\partial_U^j P)/j!$. For $0\le j\le\lfloor k/2\rfloor$,
(5) gives $P_j\in(f_t^{k-j},g_t)$ over $\mathbb Z[1/6]$ by
expanding $P(U+z,V)$ in $z$. Thus the integer $P_j(X,Y)$ is
divisible by the prime-to-six part of
$$
       q_t=\gcd(F(T_t(X))^{\lceil k/2\rceil},G(U_t(Y))).
$$
Indeed at each prime other than two and three a power of two
in the model does not matter. At the selected offsets we have
$$
     \log q_t\ge\delta\min\{\lceil k/2\rceil(H+O(1)),K+O(1)\}
                            \ge\delta K/8
$$
for large $H$, by (1) and $kH\ge K/2$.

There is a detail at the excluded primes. When applying the
window selection, drop all dates where either polynomial value
has a contribution at 2 or 3 larger than $\delta/10$ in its
own normalized log mass. These dates have proportion $o(1)$:
two visits at bounded positive distance with bounded gaps
would force a large common prime power to divide a fixed
nonzero resultant, as explained just below. More explicitly
at the earlier integer use the polynomials $F(U)$ and
$2^{A\deg F}F((3^r U+C)/2^A)$. Their roots are disjoint, and
both values are divisible by the smaller prime power. The
positive-density bounded-return argument in §2 supplies such
a pair if the proportion does not tend to zero. This reasoning
works for **any bounded number of moving primes** individually.
Equivalently, drop enough exceptional dates so the part of
(1) outside 2 and 3 is at least $\delta/2$ at all selected
offsets. The bound on the prime-to-six part is then $\delta K/16$.

For distinct selected offsets the common part of two of these
divisors away from six divides
$|\operatorname{Res}(f_t,f_u)|^{\lceil k/2\rceil}$, using the
integral resultant identity at $X$. This has log size $O(k)$.
Thus the logarithm of the common multiple given by their lcm
is at least $m\delta K/16-O(k)$. On the other hand
$$
       \log |P_j(X,Y)|\le kDH+DK+O(k)\le 2DK+O(k)
$$
if it is nonzero. Since $k/K\le1/H$, (4) forces **all these
derivatives to vanish**, uniformly as $H\to\infty$.

## 5. The Wronskian rules out the large degree case

If $k>4(D+1)$ this is impossible. Indeed $P(U,Y)$ is a
nonzero polynomial in $U$: a nonzero coefficient polynomial
in $V$ has height at most $\exp(O(k))$, so cannot have $Y$
as a root once $H$ is large, since $\log Y\ge kH$.
Take a basis $P_1^*,\ldots,P_r^*$ from the coefficient
polynomials of the powers of $V$ in $P(U,V)$, now polynomials
in $U$. Here $r\le D+1$. Their Wronskian $W(U)$ is a nonzero
integer polynomial, of degree $O_D(k)$ and height $\exp(O(k))$
by the fixed determinant size. Nonvanishing follows by replacing
the basis by one of distinct degrees and using the Vandermonde
determinant of the degrees in its leading term.

Replace a basis element by the nonzero linear combination $P(U,Y)$
so that the result is still a basis. This changes $W$ only by
a nonzero constant. The new column makes $W$ vanish at $X$ to
order at least $\lfloor k/2\rfloor+1-(r-1)\ge k/4$. Hence
$X^{\lceil k/4\rceil}$ divides the lowest nonzero coefficient
of the **original** integer $W$, by division by powers of the
monic polynomial $U-X$. This contradicts its height bound.
In particular the argument pays no cost proportional to
$k^2$ or $k\log k$ in log height.

## 6. Bounded degrees force a line

For $k\le4(D+1)$ only finitely many $P$ can arise, and
$P(X,Y)=0$. Factor over $\mathbb C$. Any fixed irreducible curve
containing a positive proportion of such starts must be a
line. Indeed by §2 some bounded positive return word carries
infinitely many distinct points of this curve back to itself,
so preserves it by Bézout. Here and throughout one may pass
to a subsequence of the finite choices. The two affine maps
have nonzero fixed points and multipliers $3^r/2^a,3^r/2^b$.
Translate the fixed points to zero. For $a\ne b$ the two
multipliers are multiplicatively independent by valuations at
two and three. An invariant irreducible polynomial must be an
eigenvector of substitution, hence a monomial. For $a=b$ it
must be homogeneous, hence linear by irreducibility over the
complex numbers. Vertical and horizontal lines contain only
one date per pair of trajectories.

The remaining line has form $Y=qX+v$ with rational $q\ne0,v$
since it has two rational points, and $q>0$ at unbounded
positive coordinates. Unless $F(U)$ and $G(qU+v)$ have a
common root, clearing denominators and taking a resultant
bounds their gcd. For bounded $k$ this contradicts a large
normalized overlap. A common root requires $v=0$ by real
parts. A linear and quadratic pair cannot share a root.
For two quadratics we would need $q^2=d'/d$, hence $d'=d$
by squarefreeness, and $q=1$. This is the excluded equality
of states. For two linear probes the possible slopes form a
finite list. To see uniformity in (3), perform the construction
of §2 with $\rho$ a sufficiently small fixed fraction of $\eta$
and take all possible such slopes from its finite list of
polynomials, also allowing the reversed ordering. A set of
$\eta N$ exceptions outside the list would give a positive
fraction on a remaining curve, just ruled out.

This proves O1. Only the density estimates are asymptotic.
No claim of independence is made about every date.

[inter]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/cycles/INTERSECTIONS.md
