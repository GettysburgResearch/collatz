# Polynomial gcd bounds at arbitrary shifts by interpolation

**Proposed written theorem.** The gcd and independence assertions
below require **none** of the December 11 OpenAI preprints.
We combine the auxiliary polynomial idea in
[PR 235, INTERPOLATION §1](https://github.com/GettysburgResearch/collatz/blob/b346bc7e07607a4c36b3f00a9ea9b76868aa06e6/research/orbit-arithmetic-20261212/marks/INTERPOLATION.md)
with [the curve return argument](NONCONCENTRATION.md#3-a-quantitative-bound-for-curves)
and [WEDGE](WEDGE.md). Here the separation between the two
short windows is unrestricted. The construction below works
directly over the integers, including for polynomial values.
It strengthens the gcd and multiplicative consequences of
[CATALOG](CATALOG.md) and [LOG_DIVISORS](LOG_DIVISORS.md).
The statement on the radical at the end has a separate hypothesis.

Let $2^{a_i}x_{i+1}=3x_i+1$ be a primitive positive odd cycle of
period p with minimum $s\to\infty$. Put $H=\log_2 s$,
$M=\#\{i:x_i\ge4s\}$ and $\sigma=1/3-10^{-4}$. Logs are binary.
Take fixed nonconstant irreducible integer polynomials F and G
over the rationals, and a fixed finite set S of primes including
2, 3 and the prime factors of both leading coefficients.
Write $U_S$ for the nonzero rationals supported on S. Given
**any** shift h, put $X=x_i$, $Y=x_{i+h}$. Fix $\delta>0$.

## 1. Bounds and consequences

For all sufficiently large s,
$$
 \boxed{\displaystyle
 \#\{i:\gcd(|F(X)|,|G(Y)|)\ge s^\delta,\ F(X)/G(Y)\notin U_S\}
            \ll M+s^\sigma+\frac p{\log H}.}                       \tag{1}
$$
The implied constant is uniform in h. For $F=G$ of degree
at least two and $h\ne0\bmod p$, one may drop the ratio
condition and omit $s^\sigma$. When $F=G=X$ in polynomial
notation, take $S=\{2,3\}$. Since every state is prime to
six and distinct dates give distinct states, this gives
$$
 \boxed{\displaystyle
     \sup_{0<h<p}\#\{i:\gcd(x_i,x_{i+h})\ge s^\delta\}
                        \ll M+s^\sigma+\frac p{\log H}.}          \tag{2}
$$
Only the term $s^\sigma$ uses WEDGE and its Subspace Theorem
input. All versions use at most classical finite Diophantine
type for $\log_2 3$ for the coarse lower bound on p below.

In particular suppose $M=o(p)$ and $s^\sigma=o(p)$. The latter
is implied by $p\ge s^{1/3-o(1)}$, for which the additional
external input on general cycles is
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11),
as in NONCONCENTRATION. We have not independently verified that
input. Then (1) and (2) give $o(p)$, **for each shift uniformly**,
without excluding any resonances of the total clock with p.
For the single nonlinear polynomial version $M=o(p)$ suffices.

Take any fixed list of irreducible polynomials evaluated at arbitrary
shifts, S enlarged as in [CATALOG](CATALOG.md), with values $Z_j$.
Outside $o(p)$ dates choose one representative per class of
proportionality modulo $U_S$. Write $d_j$ for the degree of
the representative. For every fixed $\eta>0$, off $o(p)$ dates
we have simultaneously for all real weights $u_j$
$$
 \sum_{\ell\notin S}\left|\sum_j u_j v_\ell(Z_j)\right|\log\ell
       \ \ge\ (1-\eta)H\sum_j d_j|u_j| .                           \tag{3}
$$
In particular **all** integer relations modulo $U_S$ among
the full list are obtained by summing exponents to zero
in each class, without a coprimality hypothesis on the clock.
For any nonzero integral exponents on the representatives
the logarithmic height after arbitrary multiplication by an
S-unit is at least $(1-\eta)H\max_j d_j|u_j|$ off $o(p)$ dates.
For a single nonlinear F on distinct shifts all classes are
singletons off $o(p)$ dates even without $s^\sigma=o(p)$.

Indeed, on unmarked dates $\log |Z_j|=d_j H+O(1)$. The total
log weight at S is $o(H)$ in proportion, by the elementary
two-visit argument of [LOG_DIVISORS §4](LOG_DIVISORS.md#4-removing-any-fixed-set-of-primes).
By (1) all cross-class gcd's are below $s^\epsilon$ off $o(p)$
dates for any fixed $\epsilon>0$. At each prime outside S
assign its weight to a representative of largest valuation.
For each j, the unassigned weight of its own factorization
is bounded by the sum of log gcd's with the other representatives.
At each prime the absolute value in (3) loses at most twice
the weighted unassigned contribution, by the triangle inequality.
Choose $\epsilon$ small against $\eta$ and the fixed list length.
For the height assertion apply the bound to the positive
or negative part of the signed prime sum containing the
largest weighted degree, with the same error budget. This
bounds the log numerator or denominator from below, irrespective
of the S-unit. The single nonlinear case uses the version
without any ratio condition to exclude equivalent pairs.

## 2. A small polynomial from enough nearby gcd tests

Work only with dates unmarked in both columns. This loses
at most $2M$ dates. Write $d=\deg F,\ e=\deg G$. Fix a
constant $J>200(1+B)$ where B bounds the absolute values of all
complex roots of F and G. Choose m fixed and large
and D a positive integer with
$$
             (D+1)(D+2)/2>mde,\qquad D<m\delta .
$$
This is possible since D may grow like $\sqrt m$.
We work with intervals of L dates where eventually
$L=\lfloor c\log H\rfloor$ with a small fixed $c>0$.

Suppose an interval starts at one of the dates counted on the
left of (1) and contains $1+(m-1)(J+1)$ or more such dates
unmarked in both columns. Enlarge J to an integer as needed.
In the version for one nonlinear F we use the relaxed test.
Choose m of these offsets, beginning at zero and leaving J
other good endpoints between each two selected ones.
For a selected offset t the two states there have the form
$$
         T_t(X)=2^{-A_t}(3^t X+C_t),\qquad
         V_t(Y)=2^{-B_t}(3^t Y+E_t).
$$
Each clock and log intercept size is $O(1+L)$ by
[NONCONCENTRATION §2](NONCONCENTRATION.md#2-exact-ratios-and-radicals).
Large intermediate states are allowed. Put
$$
      f_t(U)=2^{d A_t} F(T_t(U)),\qquad
      g_t(V)=2^{e B_t} G(V_t(V)).
$$
These integral polynomials have coefficients $2^{O(1+L)}$ in
absolute value. Within the first list any two polynomials
have disjoint roots, and likewise in the second list. Indeed
between selected endpoints the clock satisfies $2^A/3^r\le8$
at distance r and is at least $1/4$ at each of the J intermediate
good endpoints, by the product identity. A coincidence of
roots would require the normalized intervening carry
$C/3^r$ to be at most nine times the root bound, whereas
its sum over the good prefixes alone is at least $J/12$.
This is the root argument of [CATALOG §1](CATALOG.md#1-distinct-fibers-from-bounded-windows)
using only good prefixes.

Seek a nonzero integral polynomial P of degree at most D in
two variables with
$$
             P\in (f_t(U),g_t(V))\quad\text{in }\mathbb Q[U,V]
                                  \qquad\text{for each selected t}.
$$
Reduce the candidate monomials modulo these two polynomials
in their separate variables. Each t imposes at most de
rational linear conditions since the remainders have
bidegrees below $(d,e)$. All matrices, denominators and
division quotients have logarithmic sizes $O(1+L)$ since
the degrees and m are fixed. Clearing denominators and using
minors gives such a P with coefficients bounded by $2^{O(1+L)}$.
Further clearing the division denominators at this same cost
gives integral membership in each ideal.

Let $q_t=\gcd(|F(T_t(X))|,|G(V_t(Y))|)$. Each $q_t$ divides
$P(X,Y)$. For distinct t and u, $\gcd(q_t,q_u)$ divides
the nonzero resultant of $f_t,f_u$, of logarithmic size
$O(1+L)$. Hence
$$
    \log\operatorname{lcm}_t q_t\ge
         \sum_t\log q_t-\sum_{t<u}\log\gcd(q_t,q_u)
                                   \ge m\delta H-O(1+L).
$$
On the other hand $|P(X,Y)|\le 2^{DH+O(1+L)}$. Thus **P
vanishes at the initial pair**. This application of
interpolation has no algebraic independence hypothesis.
We pay for actual zeros in the next step.

## 3. Count the actual zeros

For each fixed h, as i varies there are at most $2^{O(1+L)}$
candidate polynomials P. Indeed each coefficient is bounded
as above and the degree is fixed. We can therefore take c so
small that there are $O(H^{1/2})$ irreducible components in all
their zero sets, counted even over $\mathbb C$.

By classical finite Diophantine type
$\|p\log_2 3\|\gg p^{1-\mu}$ for some fixed finite $\mu$.
The product over the lap bounds this distance above by $O(p/s)$,
so $p\gg s^{1/\mu}$. Each nonlinear irreducible curve of degree
at most D captures $O(p/H)$ unmarked dates, uniformly in its
coefficients and in h. To see this, take $T=\lfloor c' H\rfloor$
for a small positive constant $c'$. At most $p/T$ of its
unmarked hits lack another such hit within T forward dates.
Each short return acts by an invertible pair of affine maps
as in §2. By the clock and carry bounds, there are only
$2^{O(1+T)}$ possibilities. None can preserve this curve.
Indeed translating the unique fixed point to zero gives
diagonal scaling with multipliers $3^t/2^a,3^t/2^b$.
For $a\ne b$ they are multiplicatively independent, so any
eigenpolynomial is a monomial. For $a=b$ it is homogeneous,
hence factors into lines over $\mathbb C$. Each map therefore
gives at most $D^2$ return points by Bézout. These count dates
by primitivity. Taking $c'$ small proves the asserted uniform
bound. The total nonlinear cost is $O(p/\sqrt H)$.

Vertical and horizontal lines capture at most one date each.
Any other line containing two hits is rational, say
$Y=qX+v$. Its coefficients have height $2^{O(1+L)}$.
For instance specialize P at two distinct bounded integral
first coordinates where the specialization is nonzero and use
the rational root theorem, then interpolate the line. There
are at most D first coordinates to avoid. In particular
$q>0$ for any line actually used, since $|v|=o(s)$.

If $F(U),G(qU+v)$ are coprime then clearing denominators in
a resultant identity bounds the gcd at a hit by $2^{O(1+L)}$,
too small. Otherwise by irreducibility
$$
                G(qU+v)=bF(U),\qquad
             b=q^d\,\operatorname{lc}(G)/\operatorname{lc}(F).
$$
For the single nonlinear polynomial the positive affine map
must permute at least two distinct complex roots. Some iterate
fixes both points. Hence $q=1,v=0$, impossible at a nonzero shift.
For the general test, $q\in\langle2,3\rangle$ would make b an
S-unit. All remaining lines have
$H(q), |v| \le 2^{O(1+L)}$ where $H(q)$ denotes the maximum
absolute reduced numerator and denominator. By
[NONCONCENTRATION §1](NONCONCENTRATION.md#1-removing-dates-for-all-pairs-simultaneously)
only $O(M+s^\sigma)$ initial dates can have their fixed-shift
partner satisfy **any** such equation $|Y-qX|=|v|$. This cost is paid once, regardless of the
number of lines.

Finally the number of tested dates with too few further tested
dates for §2 is $O_{m,J}(p/L)$. For a nonempty list sum the
distances to the $(m-1)(J+1)$-st following hit cyclically.
Their sum is $(m-1)(J+1)p$. This finishes (1) and its single
polynomial variant.

## 4. What survives for prime powers

The interpolation argument bounds common divisors between values.
It gives no analogous bound on powers *within* an individual
value. For that, the ordinary **rational abc conjecture** suffices
as an extra hypothesis. We specify the deduction to avoid invoking
a conjecture on surfaces.

For any fixed squarefree integer polynomial f of degree D, rational
abc gives
$$
            \log R(f(n))\ge(D-1-\epsilon)\log n-O_{f,\epsilon}(1)
                                                               \tag{5}
$$
for positive n with $f(n)\ne0$, where R is the radical. Here is
the argument. Take a polynomial B over $\mathbb Q$ whose only
finite critical values are in $\{0,1\}$ and which sends every
root of f into that set. For completeness, start with the identity
and the Galois-stable finite set of roots. While any points are
nonrational, compose on the left by the monic polynomial with
those nonrational points as roots, replacing the set by its
image together with the new finite critical values. The number
of nonrational points decreases, since the new derivative has
smaller degree. Once rational, include two distinct rationals
if necessary and affinely rescale the set to $[0,1]$ with endpoints
included. To eliminate an interior point $r=a/(a+b)$, $a,b>0$
integral, compose with
$z^a(1-z)^b/(r^a(1-r)^b)$. This sends both endpoints to zero
and r to one and has no other finite critical values. All images
remain in $[0,1]$ and the set size strictly decreases.

For $k=\deg B$ the union of the fibers of B over zero and one
has $k+1$ distinct finite points by counting the $k-1$ zeros
of its derivative with multiplicity. Its squarefree polynomial
is therefore f times a rational polynomial of degree $k+1-D$,
up to a nonzero scalar. Apply abc at $B(n)+(1-B(n))=1$ outside
the finitely many zeros and poles of the terms. The height is
$k\log n+O(1)$, and outside fixed denominator and coefficient
primes the radical costs at most
$\log R(f(n))+(k+1-D)\log n+O(1)$. Choosing the abc tolerance
sufficiently small gives (5).

Use first a fixed number m of well-separated unmarked dates
in a **fixed** short interval as in §2, with all their values
$F(T_t(X))$ of radical at most $s^{d-\delta}$. The product of
the $f_t$ is squarefree over $\mathbb Q$ of degree md and
ranges over a fixed finite list. The upper radical bound is
$m(d-\delta)H+O(1)$ in logarithmic units, contradicting (5)
for $m\delta>2$ and all sufficiently large s. The cyclic gap
bound with arbitrary fixed interval length gives $o(p)$ such
low-radical dates if $M=o(p)$. Omitting the finite prime set S
only changes the log by a constant.

Thus (1) combined with rational abc supplies the full private
prime estimates in CATALOG (2), and (2) here gives the radical
test in NONCONCENTRATION (2) with the same period hypothesis.
The use of abc here can be replaced by the stated rational
moving-forms assumption at three points. No independent
verification of that preprint is claimed.
