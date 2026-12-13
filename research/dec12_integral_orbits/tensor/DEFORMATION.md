# A family of missing bands with a formal parameter

**Proposed elementary theorem.** Let
$\tau=2/3$, $\beta=3/2$, and $\sigma=\log_3 2$. Throughout,
$\|\cdot\|$ is the sum of the absolute values of the coefficients.
This is a consequence of the [missing band test](PADE.md) when a
polynomial multiple of $3X-2$ is added to the input. It gives a
chain of short relations and a common zero for the leading row.

Take a positive integer $x$ and the shortcut map
$T(2u)=u$, $T(2u+1)=3u+2$. Through the first $N$ departures use
$$
 E=\{0\le i<N:T^ix\text{ is even}\},\quad
 D_i=|E\cap[0,i)|,\quad Z_i=3^{D_i}(1+T^ix).
$$
Set
$$
 F(X)=x+1+\sum_{i\in E}3^{D_i}X^i,\qquad C=5+\|F\|.
$$
Then $F(\tau)=\tau^N Z_N$ and $Z_N\ge(x+1)\beta^N$, by
[Shifts](SHIFTS.md).

## A finite statement

Take integers $0\le e<p<N$, $a=p-e$, $b=N-p$, $n=N-e$.
Use an integer $d\ge0$ and an integer $H\ge2$ satisfying
$$
 H^{a(d+1)-b}>(4C)^{b(d+2)}.                                    \tag{1}
$$
There are integer polynomials $R_j$ of degree below $n$ with all
coefficients of absolute value below $H$, not all zero, such that
$$
 R=\sum_{j=0}^d t^j R_j(X),\qquad
 (F+tX^e(3X-2))R=P+X^N Q,\qquad \deg_X P<p.                     \tag{2}
$$
In fact if $s$ is the rational dimension of the span of **all**
such solutions in the input coefficient space, then
$$
 s\ge a(d+1)-b-b(d+2)\log_H(4C).
$$
Take the box of $n(d+1)$ input coefficients in $[0,H-1]$.
For each of the $b(d+2)$ observed coefficients in (2), the row
of the linear map has absolute sum at most $C$, so the number of
values is less than $4CH$. Translate a largest fibre by an element
of itself. It supplies solutions, and its cardinality is at most
$H^s$ by projection onto $s$ independent input coordinates.

Suppose also that
$$
            n C H<\min(2^N3^{-p},\ \beta^N 3^{-a}).                \tag{3}
$$
Every nonzero solution with the stated bounds then has
$$
 \boxed{\quad
  P(\tau,t)=0,\qquad Q(\tau,t)=Z_N R(\tau,t),\qquad
  \deg_X R_m\le a-2,\qquad R_m(\tau)=0 ,
 \quad}                                                         \tag{4}
$$
where $m$ is its actual degree in $t$. In particular $a\ge3$.
There is a further conclusion under isolation of the cut. Suppose
$$
 E\cap[e,p)=\varnothing,\quad
 E\cap[p,N)\ne\varnothing,\quad f=\min(E\cap[p,N)),\qquad
 E\cap[N-a,N)=\varnothing .
$$
If
$$
          4 \cdot 3^{a} n C H<\beta^{\min(f-e,N-(f-e))},                 \tag{5}
$$
then $(3X-2)^2\mid R_m$, so $a\ge4$.

The first test in (3) implies the first identity of (4) separately
for every coefficient of $t$. Indeed $3^p P(\tau,t)$ has integer
coefficients divisible by $2^N$, by (2) reduced in the rationals
with odd denominator. Each has absolute value at most $3^p n C H$.
The next identity follows by substitution. Hence
$$
                  |R_j(\tau)|\le n C H/((x+1)\beta^N)              \tag{6}
$$
for every j. The coefficient of $t^{m+1}$ on the left in (2) is
$X^e(3X-2)R_m$ of degree at most N. Its value at $\tau$ is zero,
as is the corresponding coefficient of P. Therefore the term of
degree N vanishes, giving $\deg R_m\le p-e-2$. Now (6), the
second part of (3), and the integer $3^a R_m(\tau)$ give (4).

For the last assertion let $R_m=(3X-2)B$. Write $F=U+V$ using
the exponents below p and at least p, respectively. We have
$\deg(UR_m)<p$ by the first isolation assumption and the degree
bound in (4). The terminal isolation gives $\deg(VR_m)<N$.
Set $R_{-1}=0$. At $t^m$ the band equations thus give
$$
         (3X-2)\big(X^{-e} V B+ R_{m-1}\big)=J+cX^n,
                          \qquad \deg J<a .
$$
Here $c$ is an integer of absolute value at most $3H$.
Evaluation at $\tau$ gives $J(\tau)=-c\tau^n$. The integrality
of $3^aJ(\tau)$ forces $3^{n-a}\mid c$. To check that $c=0$,
(5) implies $3^a n C H<\beta^n<3^n$, so $3H<3^{n-a}$.
Consequently
$$
                   X^{-e}VB+R_{m-1}=J/(3X-2)=K,\quad\deg K<a .
$$
In particular $K$ is integral. Its first $a$ coefficients are
those of $R_{m-1}$, because $f-e\ge a$. By (6),
$$
 |K(\tau)|\le n C H\beta^{-N}/(x+1)
                           +\|B\|\|V\|\beta^{-(f-e)} .
$$
For the bound on B, the coefficient recursion
$3B_i=(R_m)_{i+1}+2B_{i+1}$ from the highest degree gives
$|B_i|<H$ and $\|B\|<nH$.
Condition (5) now implies $|K(\tau)|<3^{-a}$, so $K(\tau)=0$.
If $B(\tau)\ne0$, positivity gives
$$
 |R_{m-1}(\tau)|
 =\beta^e V(\tau)|B(\tau)|\ge 3^{-a}\beta^{-(f-e)} .
$$
This contradicts (5) and (6). Thus $B(\tau)=0$, as claimed.
We have also proved $R_{m-1}(\tau)=0$ when $m\ge1$.

## A consequence for sparse prefixes

Fix the launch $x$. Suppose that along a sequence of lengths
$M\to\infty$, the number $k$ of even departures among the first M
steps is $o(M^{1/3})$. One can then choose
$$
 .9M\le N\le M,\qquad .25M\le e\le .4M,\qquad
 a=\lfloor M^{2/3}\rfloor,\qquad p=e+a,\qquad d=\lceil 2N/a\rceil
$$
and $H=3^{o(a)}$ such that (1), (3), (5) and all isolation
assumptions hold. Indeed each of the two indicated intervals has
a run of consecutive odd departures of length $\gg M/(k+1)$,
which divided by a tends to infinity. Place $N$ and $e$ in the
respective middles. If no even departure occurs from p through
$N-1$, the integer $Z_p=\beta^p F(\tau)$ is divisible by $2^{N-p}$,
while its size is at most $3^{(1-\sigma)p+O_x(k+1)}$, impossible
for large M. The first such departure $f$ has $(f-e)/a\to\infty$.
Also $N-(f-e)\ge e$. Since $a(d+1)-b\ge N$, one may choose
$\log_3 H=O_x(N(k+1)/a)=o(a)$ with the dimension lower bound in
(1) and the following paragraph at least $N/2$. The inequalities
(3) and (5) are then immediate.

The resulting chains have growing dimension. The two factors
$3X-2$ have only been forced at the leading row. We would like to
force at least one factor in **every** row. In that event (2), (4)
would allow division throughout, shrinking the low degree and
allowing (3) to be used again. The isolation of a single gap does
not control the terms from products of many different shifts in
iterating this argument. No bound $k\gg M^{1/3}$ follows here.
