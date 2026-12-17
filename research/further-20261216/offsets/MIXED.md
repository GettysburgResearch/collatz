# When a terminal pair of four offsets lies on a curve

**Proposed written reduction.** Assume the inputs of
[Torus](../words/TORUS.md), the curve parametrization in
[Triples §3](TRIPLES.md), and the estimates in
[Distance](DISTANCE.md) and [Private](PRIVATE.md).
We use the order and degree idea of
[Coefficients §2](../words/COEFFICIENTS.md). This leaves only
the case of **all four coordinates on one curve** in the question
of a linear lower bound for the log squarefree part of a product
of four prefix offsets.

Suppose this lower bound fails for a fixed positive odd launch $X$.
Write $z_i=2^{A_i}x_i/3^i=X+C_i/3^i$. Logs are binary. By Private,
Triples, and passing to subsequences, we may assume the orbit states
are distinct and the four dates, with largest $N$, are all $\gg N$.
Indeed a factor at a date $o(N)$ changes the log squarefree part by
$o(N)$. As in Triples choose a smallest-dimensional irreducible
locus containing infinitely many tuples, and restrict to a sequence
generic on it. Each coordinate is nonconstant. Group coordinates
when their projections onto the corresponding pair lie on a curve.
This is an equivalence relation, by transitivity of algebraicity over
one nonconstant coordinate in the function field. Different groups
have every cross pair generic in the plane.

If the terminal group is a singleton, Torus applies since every prime
occurring once in the entire product belongs to its squarefree part. If it has
size four we have reached the residual case. We treat all other
possibilities below.

## 1. The size of a curve parameter

For a group of at least two dates, Triples gives
$z_i=P_i(t)$, with fixed rational polynomials vanishing at zero and
$t$ rational integral outside a fixed finite set $S$. Let the last
date of this group be $n$, with $b=\deg P_n$, and write
$H=h(t)=\gamma n/b+o(N)$, where $\gamma=\log 3$ and $h$ is absolute
logarithmic height. Put
$$
 k=\lim v_2(t)/H,\qquad r=1-k,\qquad d=37/100,\qquad
 a_i=\deg P_i,\quad m_i=\operatorname{ord}_0 P_i .
$$
We have $1-d\le k\le1$ and
$$
          \frac {bi}n\ \longrightarrow a_i,\qquad
          k m_i\ge(1-d)a_i,\qquad 0\le r\le d .                 \tag{1}
$$
Indeed $1-1/\gamma<d$, $A_i=m_i v_2(t)+O(1)$ and
$h(P_i(t))=\gamma i+O(1)=a_iH+O(1)$, by [Regular §2](REGULAR.md).
Here the height estimate uses convergence of $z_i$ and the exact
three-order.

For $i<n$ in this group, put $a=a_i$ and $m=m_i$. Then
$$
                     d(b-a)\ \ge\ k(b-m_n)+r m .                \tag{2}
$$
For completeness, restrict to parameters tending to a real limit
$\alpha$. They are bounded since $P_n(t)$ is bounded, and
$\alpha\ne0$ since $P_n(0)=0$. The nonzero polynomial $P_n-P_i$
vanishes at $\alpha$ with order at most $b-m$, since it also
vanishes at zero to order at least $m$. For this last assertion
$m_n\ge m$ follows from the order formula for $A_i$ and its strict
increase on the trajectory.

On the parameter line take the divisor of zero, infinity and the
conjugates of $\alpha$. With $w$ conjugates the log canonical
height is $wH+O(1)$. In the rational-point Vojta bound the count
at infinity is zero outside $S$, at zero at most $H-v_2(t)+O(1)$,
and at the conjugates at most $wH+\log|t-\alpha|+O(1)$. Thus
$-\log|t-\alpha|\le rH+o(N)$. It follows that
$$
   -\log(z_n-z_i)/H\le (b-m)r+o(1).
$$
The growth bound $x_{u+1}+1\le(3/2)(x_u+1)$, applied to every
departure in $[i,n)$, gives a lower bound
$b-km_n-d(b-a)+o(1)$ on the left, as in Torus (2). This proves
(2).

## 2. Passing a group to its polynomial factors

Factor
$$
          \prod_{i\ \mathrm{in\ group}}(P_i(t)-X)
                       =c F(t)G(t)^2,\quad c\in\mathbb Q^*,
$$
using a fixed squarefree polynomial $F$, $F(0)\ne0$, of degree $f$.
After enlarging $S$ by finitely many primes, the parity of the sum
of offset orders for this group agrees with that of $F(t)$ outside
$S$. For two-element groups $f>0$ by Distance, since $f=0$ would
leave only finitely many possible primes in the squarefree part.
For three-element groups this also follows by comparing the
negative sign at zero with the positive sign at the sampled $t$.
A singleton $z_i$ can itself serve as parameter, with polynomial
$t-X$, $f=1$, $H=\gamma i+O(1)$ and
$v_2(z_i)/H\ge1-d+o(1)$.

For parameters of two different groups take the product of two
projective lines, with the inverse images of zero, infinity and the
roots of the corresponding squarefree polynomial on each line.
The parameters form a generic pair, since the original cross pair
is generic and each coordinate is a nonconstant polynomial in its
parameter. Use the rational degree-one Vojta inequality on this
fixed product. The log canonical height is the sum of $fH$ across
the two groups up to $O(1)$. The counts at zero cost at most the
sum of $rH$ and infinity costs zero, outside $S$. Thus the log
weight of primes outside $S$ dividing the two polynomial values
in union is at least
$$
                      \sum (f-r)H-o(N).                          \tag{3}
$$
The full weight with multiplicity is at most $\sum fH+O(1)$ by
integrality away from $S$ and the usual height bound. Hence the
weight of primes occurring exactly once across these values is at
least $\sum(f-2r)H-o(N)$. If only these two groups are present, this
is a contradiction since every $f\ge1$ and $2r<1$.

## 3. One pair and two singletons

The remaining grouping has dates $i,N$ on a curve and singleton
dates $j<l$. Use $a=\deg P_i$, $b=\deg P_N$, $m=m_i$,
$m_N=\operatorname{ord}_0 P_N$, $H=h(t)$ and the other notation
of §1 for the curve. Normalize all further log weights by $H$.
Put
$$
            y=\lim bj/N,\qquad z=\lim bl/N,\qquad
            \rho=1-2d=0.26 .
$$
There is no restriction on the position of $i$ relative to the
singletons. In order for the total squarefree part to have log
weight $o(N)$, we need
$$
                 y+\rho z\ \le\ f\ \le\ y-\rho z+2r .           \tag{4}
$$
In fact the pair $(z_j,z_l)$ is generic, so the two-date estimate
of Triples §2 gives at least $y+z-2dz=y+\rho z$ for the limiting
lower weight of primes occurring exactly once across their two
offsets. Such primes must be paid by $F(t)$ up to $o(N)$ in
unscaled logs. For the other inequality, use (3) with the curve
and the later singleton. The resulting lower bound on the weight
of primes occurring just once is $f+z-2r-2dz$. The earlier singleton
can absorb at most $y$.

It follows that $z\le r/\rho$ and
$$
         1\le f\le 2d z+2r\le 2d^2/\rho+2d<2 .
$$
Thus $f=1$ and $1\le 2dr/\rho+2r$ forces $r>1/5$, so $k<4/5$.

The polynomial $P_N-X$ has at least $m_N$ distinct roots. Its
derivative has a zero of order $m_N-1$ at zero, disjoint from these
roots, leaving at most $b-m_N$ total excess multiplicity. Meanwhile
$f=1$ implies that all but one root of the product have even order.
In particular
$$
              2m_N\le a+b+1,\qquad a+b\ \text{is odd}.
$$
By (1), $m>0.78a$ and $m_N>0.78b$. By (2), $b>a$ and
$$
  b\le(a+1)/0.56,\qquad
  0.37(b-a)\ge 0.315(b-a-1)+0.156a .
$$
Combining gives $a<4$ and $b<8$. Hence $m=a$. The only possible
pairs $(a,b)$ from the first bound and parity are
$(1,2),(2,3),(2,5),(3,4),(3,6)$. For $a\ge2$ and $b-a=1$,
(2) gives $0.37\ge ra>0.4$. For $b-a=3$, $b-m_N\ge1$, so (2)
gives $1.11\ge k+ra=1+(a-1)r>1.2$. In the remaining pair $(1,2)$
both polynomials are monomials, so $z_i^2/z_N$ is constant.
Taking real limits gives that constant as $\lim z_n$, whereas
$0<z_i<z_N<\lim z_n$ forces the ratio to be strictly smaller.
This finishes the reduction.
