# Short binary extensions separate arbitrary pairs and sparse supports

**PROPOSED written theorem.** All logarithms are binary. For
a positive integer x put
$$
   b_k(x)\colon z\mapsto \operatorname{Tr}_{2^k/2}(z^x).
$$
Here a reading is the whole function on the field of size $2^k$.
For any two positive integers $x,y<2^L$ with distinct odd parts,
some **odd** degree
$$
                  k\ll \sqrt{L\log(2L)}
$$
distinguishes them. Neither integer has to be small. This improves
the hypothesis of [the small-anchor argument](Anchor.md). Its
lower bound $\gg\sqrt L$ still applies. More generally for any
nonempty set A of at most s odd exponents in this range, some odd
degree
$$
                  k\ll \sqrt{sL\log(2sL)}                       \tag{1}
$$
has $\sum_{x\in A}b_k(x)\ne0$. One may take the better of this
and [the bound for dense sets](Separation.md), where the latter
allows even degrees too.

The key additional step is to compare two reductions of the same
polynomial relations. Evaluation at a large power of two gives an
identity over the rationals. Reduction of the rational identity
modulo two distinguishes powers of two attached to different
families of complex roots. This removes the need for a common
choice of rotation.

## 1. A finite pair bound

Take $M\ge2$ and d the least odd integer at least $400\log(3M)$.
Write $B=2^d$. For an odd $m\le M$, equality at degree dm is
equivalent to
$$
                  y\equiv 2^{i_m}x\pmod{B^m-1}                 \tag{2}
$$
for some nonnegative $i_m$. Indeed the trace polynomial modulo
$Z^{2^{dm}-1}-1$ records precisely the cyclic orbit of an exponent,
since the stabilizer has **odd** size. Distinct orbits are disjoint,
and the representatives give linearly independent functions on the
nonzero field elements. All functions here also vanish at zero.

Write $I_0$ for the odd m through M satisfying (2). If x and y have
different odd parts then
$$
                \sum_{m\in I_0}\varphi(m)\ll 1+L/d .            \tag{3}
$$
In fact partition $i_m\bmod d$ into consecutive bins of width
$1+\lfloor\log(3M)\rfloor$, at most 402 bins. In any one
nonempty bin let a be its first integer. Write $X=2^a x$, $Y=y$,
$I$ for its indices and $D=\sum_{m\in I}\varphi(m)$. We have
$$
 Y\equiv X\,2^{c_m}B^{j_m}\pmod{B^m-1},\qquad
      1\le 2^{c_m}\le3M,\qquad j_m\ge0 .
$$
We will prove equality of odd parts whenever
$$
                   D\ge100,\qquad L\le dD/100 .               \tag{4}
$$
This proves (3) with an absolute constant.

## 2. A rank bound with unrelated rotations

Set $n=\lfloor .95D\rfloor$, $H=(3M)^{144}$. Impose on two
integer polynomials R, S of degrees less than n the relations
$$
              R(t)\equiv 2^{c_m} t^{j_m} S(t)
                               \pmod{\Phi_m(t)} \quad(m\in I),   \tag{5}
$$
where $\Phi_m$ is the m-th cyclotomic polynomial. These are
integer linear equations of total rank at most D. We can choose
rows with entries of magnitude at most $3M^2$. Indeed multiply
the identity at each primitive root u by $u^l$ and sum over
these roots, for $0\le l<\varphi(m)$. The sums of powers are
integers by inclusion-exclusion from all roots of each divisor
order. Each has magnitude at most m. The Vandermonde matrix
recovers the original identities.

As $n\le M^2$, one row on $[0,H]^{2n}$ has at most
$6nM^2H+1\le (H+1)^{1+5/144}$ integer values. Subtract a fixed
point of a largest fiber from every point of that fiber.
We obtain a family of solutions of height at most H spanning
a rational space of dimension
$$
                   k\ge 2n-(1+5/144)D .                         \tag{6}
$$
This is the coordinate-projection count in [Anchor §3](Anchor.md).

## 3. Divisibility and the loss from repeated primes

Each $\Phi_m(B)$ divides $x_*=X R(B)-Y S(B)$ by (5) and the
integer congruence. For the least common multiple J of these
numbers we have
$$
         J\ge\prod_{m\in I}\frac{\Phi_m(B)}m
                 \ge (B-1)^D M^{-D} > B^{.99D}.               \tag{7}
$$
For the first inequality process m in increasing order. The gcd
of $B^m-1$ with the lcm of all earlier $B^l-1$ divides
$G_m(B)$ for $G_m(t)=(t^m-1)/\Phi_m(t)$. Indeed it is the lcm
of $B^{\gcd(l,m)}-1$ over the earlier indices, each dividing
$G_m(B)$. The gcd of $G_m(B)$ with $\Phi_m(B)$ divides $mB^{m-1}$
by differentiating $t^m-1$ and so divides m. This bounds each
lcm loss. The last inequality uses $D\le M^2$ and the choice of d.

Under (4),
$$
                 |x_*|\le 4H B^{n-1} B^{1+D/100}<B^{.99D}.
$$
Hence $X R(B)=Y S(B)$ for every short pair. The determinant of any
two of them vanishes at B and has height at most $2nH^2<B$.
Reading off successive coefficients modulo B gives a polynomial
identity. No individual nonzero entry can vanish at B either.

## 4. Recovering a single valuation

As in [Anchor §4](Anchor.md) all pairs are polynomial multiples
of one coprime pair $(A,C)$ over the rationals with both entries
nonzero. Here A denotes a polynomial. Put
$r=\max(\deg A,\deg C)$ and let g be the degree of the gcd G
of the multipliers. Then
$$
              r+g\le n-k\le (1+5/144)D-n <D/10.                \tag{8}
$$
Discard m for which $\Phi_m$ divides G. This costs at most
g primitive roots. For all other m, $A/C$ agrees with
$2^{c_m}t^{j_m}$ at every primitive m-th root. Indeed at least
one multiplier survives there by irreducibility over the rationals,
and coprimality prevents a zero denominator.

Write $A/C=2^v A_0/C_0$ for integer polynomials $A_0,C_0$ each
having at least one odd coefficient, and v an integer. Clearing
odd denominators and taking out the common powers of two from
each list of coefficients does this. If $v<c_m$, then
$\Phi_m$ divides $A_0-2^{c_m-v}t^{j_m}C_0$ over the integers,
hence divides $A_0$ modulo two. If $v>c_m$, it divides $C_0$
modulo two since $t$ is a unit modulo $\Phi_m$. The reductions
of $\Phi_m$ for distinct odd m are pairwise coprime. They divide
as separate factors of the squarefree polynomial $t^N-1$ in
characteristic two, for N the lcm of the odd indices. The total
cost of these two exceptional sets is thus at most $2r$ roots.

On the remaining $D-g-2r$ or more roots the rational function
$F=2^{-v} A/C$ is exactly $t^{j_m}$. Squaring permutes **each**
primitive root set. Therefore $F(t^2)=F(t)^2$ at these points.
After clearing denominators the degree bound is $4r$, smaller
than the number of points by (8). The identity is global.
As in Anchor, $F=t^u$ for an integer u. Now
$y/(2^a x)=2^v B^u$, proving equality of odd parts.

## 5. Sparse supports, paths and multiple returns

For a fixed nonempty set of at most s distinct odd exponents below
$2^L$, designate one of them x. At an odd degree with zero trace
sum at every point, some other exponent has to match the orbit of x
by the first paragraph of §1. Hence among the $dm$ with odd
$m\le M$ the total weight $\varphi(m)$ of such degrees is
$O((s-1)(1+L/d))$. For $s=1$ there are none. The total available
weight is $\gg M^2$ by [Anchor §5](Anchor.md). We may assume
$s\le 2^L$. Choosing
$M=\lceil C\sqrt{sL/\log(2sL)}\rceil$ for a sufficiently large
absolute C proves (1), and leaves a positive proportion of the
list distinguishing the support.

For a finite set U of odd Collatz departures with both ends below
$2^L$ and at most s odd-degree vertices in its undirected graph,
use the boundary calculation of [Separation §4](Separation.md).
Testing only the degrees in (1) suffices to decide whether U is
a union of cycles. In particular a simple odd path of arbitrary
length with distinct endpoints fails the trace test at a degree
$O(\sqrt{L\log(2L)})$, regardless of whether its first endpoint
is small. Only its two endpoint sizes are needed in this last case.

There is also a uniform comparison of entire lists. Suppose
$w_1,\ldots,w_P<2^L$ are positive and the largest multiplicity
of an odd part is R. Give the odd m through M probability
proportional to $\varphi(m)$. By (3), the expected number of
ordered pairs with identical readings $b_{dm}$ is at most
$$
                  PR+O\big(P^2(1+L/d)/M^2\big).
$$
By Cauchy–Schwarz the expected number of distinct readings is
at least P squared divided by this bound. This applies in
particular to any list of distinct odd states on a single orbit,
where $R=1$. Thus even for exponentially long lists the mean
collision fraction at these short degrees is small when
$M^2\log M/L$ is large. The argument controls equality of entire
functions, not of their values at a single field element.

**Limitation.** Separation removes spurious equalities. It cannot
force a first actual equality of odd states or exclude a cycle
with zero boundary. Recurrence of a single finite reading alone is
insufficient, since the degree needed in (1) grows with the height.
