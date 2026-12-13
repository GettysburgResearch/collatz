# The grade expansion on ternary grids and at rational points

**PROPOSED written theorem.** Use the fair stationary real
series R and the grade-resolved densities $f_{s,q}$ of
[MARKS](MARKS.md). For f take the left-continuous version in
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
zero for $x\le0$ and $O((1+x)^{-2})$ on $x>0$.
That input and its dependencies are in addition to MARKS.
For each finite s take the canonical left-continuous versions
$$
  f_{s,q}(x)=3^{-q}
     \sum_{w:\,|w|=s,\ Q_s(w)=q} f((2^s x-B_w)/3^q),
          \qquad B_w=2^s R^{(s)}(w).                             \tag{1}
$$
Thus $\sum_q f_{s,q}=f$ pointwise. Here and below the words
run in outermost-first order as in MARKS.

For $D=3^d$, $d\ge0$, and $0\le M\le2$, use the functional
$$
 L_{D,M}(g)=\frac1D\sum_{z\in\mathbb Z}
                 \int_0^1 g((z-Mu)/D)\,du .
$$
This includes exact point evaluation at every mesh by taking
$M=0$. For every fixed J the expansion
$$
 f_{s,q}(x)=\sum_{m=0}^J c_m(x)\nabla^m\pi_s(q)+r_{s,q}(x)
$$
of MARKS (1) holds with the additional estimate
$$
 \boxed{\displaystyle
 \sum_q L_{D,M}(|r_{s,q}|)+
     \sqrt{s}\sup_q L_{D,M}(|r_{s,q}|)
                  \ll_J s^{-(J+1)/2}}                           \tag{2}
$$
uniformly in $d,M$. The coefficients have specified values
at the mesh points. In particular the law obtained by
conditioning the affine series on a fixed positive rational
$x\in\mathbb Z[1/3]$ through these densities has the binomial
grade law in sum norm up to $O_x(s^{-1/2})$. This is an
inverse distribution over words. It does not assert anything
similar about the forward orbit of x.

We will also need two sampling estimates, valid for every A.
With $0\le M\le2$, $d\ge1$,
$$
 \begin{split}
 \sum_q\left|\frac1D\sum_{z\in\mathbb Z}
            (-1)^z\int_0^1 f_{s,q}((z-Mu)/D)\,du\right|
                          &\ll_A (1+d)^{-A},\\
 \sum_{z\in\mathbb Z}\int_0^1
           |f((z-Mu)/3)-f(z/3)|\,du
                          &\ll_A (1+|\log M|)^{-A}
                                     \quad(0<M\le1).
 \end{split}                                                       \tag{3}
$$
The first estimate retains the grade in [SIGNED (11)](../trace/SIGNED.md).
The second is a left-hand estimate at a fixed denominator.

## 1. Small changes of scale with the grade retained

Write $P_i g(x)=2^i\int_{x-2^{-i}}^x g(y)\,dy$ and
$F_s=(f_{s,q})_q$. We use the sum norm $|\cdot|_1$ on vectors.
First, uniformly in t,
$$
  \int |F_t(x+v)-F_t(x)|_1\,dx\ll_A (1+l)^{-A}
                \qquad(|v|\le 2^{-l},\ l\ge1).                   \tag{4}
$$
Indeed for $t\le l^{2A+4}$ use Plancherel on each component.
Above $2^{l/2}$ apply MARKS (3), and below it use the
$O(2^{-l/2})$ multiplier and $0\le f_{t,q}\le f$.
All polynomial losses are harmless. Use Cauchy–Schwarz
through $x=l^{A+3}$, with the density tail beyond.
For $t>l^{2A+4}$ remove the grade by MARKS (1) at order zero,
then use this same argument on f.

The sparse-exception proof below is an adaptation of
DENSITY §1. In particular it uses its binary counting argument.
For every large I and every A, on $0<x\le I^{A+3}$ one has
$$
        |F_s(x)-P_I F_s(x)|_1\ll_A I^{-A}                         \tag{5}
$$
uniformly in s, except possibly if $\lfloor 2^I x\rfloor$
has at most $I^{1/2}+\lceil I^{2/3}\rceil$ binary ones.
At positive integers (5) holds with no exception.

Here are details, including why an unrestricted grade mark
survives the exceptional-set calculation. Expand
$P_{i+1}F_s-P_i F_s$ on outer words of length i, for $i\ge I$.
For a word of weight a, set $y=2^i x-B_w$. The term is the
difference of the masses of
$$
          ((y-1/2)/3^a,y/3^a],\qquad
          ((y-1)/3^a,(y-1/2)/3^a]
$$
under $F_{s-i}$, shifted up by a grades, if $i\le s$.
If $i>s$ it is the scalar difference for f placed at the
word's grade at s. At fixed i and a, all offsets are
distinct integers. Consequently the sum of the norms of
the differences is bounded by (4) with $v=1/(2\cdot3^a)$
by disjointness of the intervals.

To sum over i, write $m_i=\lfloor2^i x\rfloor$,
$u_i=2^i x-m_i$ and $p=m_i-B_w$. Only $p\ge0$ can contribute.
The weight of $B_w$ in binary is at most $a^2$, since it is a
sum of shifted $3^j$ for $0\le j<a$, each having at most
$2j+1$ bits. At $1\le p<2^k$ the weight and the number of
trailing zeros of $m_i$ are at most $a^2+k$. For the latter
bound, subtracting p from a multiple of $2^h$ with $h>k$
leaves at least $h-k$ ones. This allows at most
$(a^2+k+1)^2$ different i, since the weight only increases,
and at constant weight each new bit increases the trailing
zero count. For $k_0=10(a+1)$ use the bound from (4) up to
$2^{k_0}$. At $2^{k-1}\le p<2^k$, $k>k_0$, use disjointness
and the square-root moment, at cost
$O(3^{a/2}2^{-k/2})$ per i even with the grade retained.

At $p=0$ there is only one possible word at each i. For
$u_i\ge2^{-k_0}$ the weight increases within the next $k_0$
bits, so at most $(a^2+1)k_0$ dates occur and (4) suffices.
At smaller $u_i$ use the bound $O(u_i/3^a)$ from boundedness
of f. At fixed weight the nonzero values double until the
weight increases. Summing these estimates shows that for
each a the cost over all i is $O_B((1+a)^{-B})$ for every B.

Thus in telescoping from I to infinity, discard $a>I^{1/4}$
and also $p\ge 2^{\lceil I^{2/3}\rceil}$ for smaller a at
pointwise cost $O_A(I^{-A})$. Convergence to the indicated
versions follows from left continuity for each fixed s.
On any nonzero remaining term, $m_i=B_w+p$ has at most
$I^{1/2}+\lceil I^{2/3}\rceil$ ones. Its binary prefix
$\lfloor2^I x\rfloor$ satisfies the same bound, proving (5).
At integers the large number of trailing zeros excludes
positive p from these remaining terms, and $u_i=0$ eliminates
$p=0$. The proof on a larger polynomial range with a larger
power of saving is identical.

## 2. Mesh sampling of the estimates

For any real translate v,
$$
  \frac1D\sum_{z\in\mathbb Z}
    |F_s((z-v)/D)-P_I F_s((z-v)/D)|_1\ll_A d^{-A},
             \qquad I=\lfloor d/2\rfloor,\quad d\ge2 .           \tag{6}
$$
Indeed on any fixed polynomial range the exceptional set in
(5) is covered by $2^{o(I)}$ intervals of length $2^{-I}$
by the binomial bound. Each has normalized grid cost at most
$2^{-I}+1/D$, and the pointwise cost is bounded by
$f+P_I f$. Use (5) with increased exponent off those cells
and the density tail outside the range. The sum of variations
of $P_I f_{s,q}$ over q is at most $2^{I+1}$. Pair consecutive
grid points to deduce the first estimate of (3).

Here is the corresponding observation when the mesh is
coarse relative to a large parameter N. For
$d\le N^{1/4}$ and $I=\lfloor cN\rfloor$, c any fixed
positive constant, we have
$$
  L_{D,M}(|F_s-P_I F_s|_1)\ll_{A,c} N^{-A}
                                  \quad(0\le M\le2).             \tag{7}
$$
For $M\ge 2^{-I/2}$, integration on the shifted mesh has
density at most $3/M$ on the line by counting overlaps,
so the exceptional cells again cost exponentially little.
For $M<2^{-I/2}$ use (5) first at $I'=\lfloor I/4\rfloor$.
A noninteger $z/D>0$ has no run of more than
$\lceil\log_2 D\rceil$ binary zeros after its binary point,
as every fractional part of $2^j z/D$ is at least $1/D$.
Shifting to the left by at most $M/D$ preserves the first
$I'$ bits, which contain $\gg_c N^{3/4}$ ones. At a positive
integer, a strictly positive shift to the left gives $I'$
consecutive ones, and zero shift uses the extra assertion
of (5). More precisely, the argument of (5) excludes every
nonzero remaining term for $i\ge I'$ on these shifted points.
It therefore excludes them for $i\ge I$ too, or one can use
the same count of ones as a lower bound at precision I.
The two thresholds $I^{1/2}+\lceil I^{2/3}\rceil$ and
$(I')^{1/2}+\lceil(I')^{2/3}\rceil$ are both $o_c(N^{3/4})$.
As in (6), first restrict to a polynomial range and increase
the exponent in the pointwise estimate.

For the second estimate of (3) take
$I=\lfloor|\log_2 M|/2\rfloor$ when M is small, and use (7)
at $D=3$ with and without the shift. For the remaining
$P_I f$ use
$|P_I f(x)-P_I f(x-v)|\le 2^{I+1}|v|\|f\|_\infty$
on a polynomial range, and the density tail outside.
The same proof works in sum norm on the whole vector $F_s$
by using $\sum_q f_{s,q}=f$.

## 3. The binomial recursion on point samples

With $a_s=(a_{s,q})_q$ as in MARKS §2, we claim
$$
   L_{D,M}(|a_s|_1)\ll_A(1+s)^{-A}                               \tag{8}
$$
uniformly over $D,M$. For $d>s^{1/4}$ use (6).
Replacing $a_s$ by $P_I a_s$ costs smaller than any power
and the sum norm of the latter on the grid is bounded by
$(1+2^I/D)\int |a_s(x)|_1\,dx$, by counting the cells containing
a fixed x. Apply MARKS (4). For $d\le s^{1/4}$ use (7)
with $N=s$ and c small. The marked coupling in MARKS §2
bounds the difference of the two laws on any real interval
in sum norm over grades by
$$
             O(\eta+\eta^{-1/2}\rho^s)
$$
for $0<\eta<1$. A difference requires one real coordinate
within $\eta$ of an endpoint or a displacement larger than
$\eta$. Use the bounded density and the square-root moment.
Thus $\sup_x |P_I a_s(x)|_1$ is exponentially small on taking
$\eta=\rho^{s/2}$ and then c sufficiently small, owing to
the factor $2^I$. The same grid sum argument on a polynomial
range followed by the density tail proves (8).

Repeat the polynomial proof of MARKS §3 with the seminorm
$L_{D,M}(|\cdot|)$ in place of the integral norm.
Estimate (8) gives all required summability uniformly.
The series defining $c_m$ converges absolutely at each fixed
grid point by (8) with $M=0$. At other points use its
almost-everywhere value, with no effect on $M>0$.
This proves (2). The proof also gives the uniform bounds
$L_{D,M}(|c_j|)\ll_j1$.
