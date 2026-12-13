# A prime and a product of at most two primes with prescribed Collatz labels

**PROPOSED written theorem.** The dynamical dependencies are
those in [TRANSFER](TRANSFER.md), in particular the signed
joint law, the result on mixed families, and the ordinary
positive densities of components in
[APPLICATIONS](../slopes/APPLICATIONS.md). The arithmetic
input is [ROSSER](ROSSER.md), including the standard prime
distribution results named there. An elementary rational
check is supplied in [check_chen.py](check_chen.py).
This is the switching method of Chen with an adapted
positive margin and a component constraint throughout.

Use the ordinary positive shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$. Let $d(C)$ denote the natural
density of a class of integers sharing a forward orbit up
to different initial segments. Let
$$
    \mathfrak S(A)=2\prod_{p>2}\left(1-\frac1{(p-1)^2}\right)
                         \prod_{p>2,\ p\mid A}\frac{p-1}{p-2}
$$
for nonzero even A. Say that m is of type $P_2(y)$ when
it is a prime or a product of two **distinct** primes
and every prime factor is at least $X^y$.

## 1. Conclusions

For each pair of prescribed components $C_1,C_2$ and
every sufficiently large even X there are
$$
 \boxed{\displaystyle
  \ge (c_y-o(1))\,d(C_1)d(C_2)
          \mathfrak S(X)\frac{X}{6\log^2 X}}
                                                                    \tag{1}
$$
representations
$$
      X=p+m,\qquad X/3\le p\le X/2,\qquad
          p\in C_1\text{ prime},\qquad m\in C_2\text{ of type }P_2(y),
$$
where one may take either
$$
              (y,c_y)=(1/8,7/50),\qquad (4/25,1/100).
$$
The estimate also holds with the whole intervals of radius
$\lfloor\exp(c\sqrt{\log X})\rfloor$ around p and m in the
specified components, for some $c>0$ depending on the
components. Each interval can be required to have a common
state and odd count by $\lfloor(\log_2 X)/4\rfloor$ steps.
The two common states are not required to coincide.

For every fixed nonzero even h and every component C we
also obtain primes p of the same size in C with $p+h$
of type $P_2(y)$ in C. The lower bound is (1) with
$d(C_1)d(C_2)$ replaced by $d(C)$ and $\mathfrak S(X)$
by $\mathfrak S(h)$. X may now be real. This too holds
with the growing neighborhoods.

More generally replace m by $A+\delta p$ where
$\delta=\pm1$, $A\ne0$ even, and
$X/4\le m\le 3X/4$ throughout $X/3\le p\le X/2$. Choose
any fixed number of signed linear arms in p as in
[TRANSFER §1](TRANSFER.md#1-a-transfer-test-for-general-sparse-measures),
including only arms whose pairwise slope ratios are
outside $2^\mathbb Z3^\mathbb Z$. Require prescribed
components on those arms, writing P for their product
density. The bound (1) holds with $P,\mathfrak S(A)$.
The neighborhood assertion applies to all these arms.
For $m=X-p$ one may include both p and m because their
slopes have opposite signs. For $m=p+h$ with fixed h
use just p and its neighborhood to prescribe the labels.

## 2. A pointwise inequality allowing a switch

Write $z=1/4$ and $Y=X^y$, $Z=X^z$. Start with primes
p in the indicated interval, always imposing the chosen
mark event B. Let S be their count with $R_y(m)=1$
as defined in ROSSER. Let Q be the same count weighted
by the number of distinct prime factors of m in $[Y,Z)$.
For $j=3,4$, let $U_j$ count the same primes with
$$
         m=q_1\cdots q_j,\qquad Y\le q_1<Z\le q_2<\cdots<q_j
$$
for primes $q_i$. Let V count the case
$m=q_1q_2q_3$ with $Z\le q_1<q_2<q_3$.

The desired count without the neighborhoods is at least
$$
           S-\tfrac12 Q-\tfrac12 U_3-V-\tfrac12 U_4
                            - O(X^{1-y}).                          \tag{2}
$$
Indeed the number of m with a repeated factor at least
Y is $O(\sum_{j\ge Y} X/j^2)=O(X^{1-y})$.
Among the remaining m contributing to S, those with two
or more factors in $[Y,Z)$ are removed by the Q term.
With exactly one and at least three factors altogether,
only $U_3,U_4$ occur since $m<X$ and $Z^4=X$. With none
and at least three factors only V occurs. Each unwanted
case has nonpositive net weight, and wanted cases have
weight at most one.

Put $L=\log X$ and
$D=P \mathfrak S(A) X/(6 L^2)$ with $P>0$.
Use [ROSSER (1)–(2)](ROSSER.md) on the prime source,
whose mass is $(1+o(1))X/(6L)$ by the prime number theorem.
Since $2\le 1/(2y)\le4$ and
$1\le(1/2-t)/y\le3$ on $[y,z]$, the initial branches give
$$
 \frac{S-\tfrac12 Q}{D}
   \ge 4\log\frac{1/2-y}{y}
         -\int_y^{1/4}\frac{dt}{t(1/2-t)}
         -o(1)
   = 2\log\frac{1/2-y}{y} -o(1).                                  \tag{3}
$$

For the last three counts **switch the source**. The
variable n in ROSSER is now m, restricted to its image
interval of length $X/6$. The sieved argument is
$p=-\delta A+\delta m$. Its primality implies
$R_{1/4}(p)=1$. The arms have their slopes multiplied
by $\delta$, so still satisfy exactly the required
condition. Also $\mathfrak S(-\delta A)=\mathfrak S(A)$.
The upper estimate in ROSSER (1) costs
$F(2)/(e^\gamma/4)=4$ after extracting the common
$1/L$ and singular factor.

For clarity the three unmarked product sources have
masses $(C+o(1))X/(6L)$ with
$$
\begin{split}
 C_{U_3}&=\int_y^z \frac{\log((1-x-z)/z)}{x(1-x)}\,dx,\\
 C_V&=\int_z^{1/3}\frac{\log((1-2x)/x)}{x(1-x)}\,dx,\\
 C_{U_4}&=\int_y^z\frac{dx}{x}\int_z^{(1-x)/3}
                    \frac{\log((1-x-w-z)/z)}{w(1-x-w)}\,dw .
\end{split}                                                       \tag{4}
$$
Indeed set $t_i=\log_X q_i$ for all factors except
the last, and $t_j=1-\sum_{i<j}t_i$. For fixed preceding
primes the final prime lies in an interval of length
$X/(6\prod_{i<j}q_i)$, at scale comparable to $X^{t_j}$.
Away from the faces of the ordering and cutoff conditions,
the prime number theorem applies there with denominator
$t_j L(1+o(1))$, uniformly since each required exponent
is at least y. Boundary strips of fixed small width cost
a proportion tending to zero with that width, using the
prime upper bound on the full last interval when it can
contribute, and Mertens for the others. All exponents
are then bounded away from zero. Thus one integrates
$1/(t_1\cdots t_j)$ in the first $j-1$ coordinates over
the indicated ordered regions. Integrating the last free
coordinate gives (4).

It follows from (2)–(4) that the lower bound divided by D
is at least
$$
        2\log\frac{1/2-y}{y} -2 C_{U_3} -4 C_V -2 C_{U_4} -o(1).
                                                                    \tag{5}
$$

## 3. Positive margin and whole neighborhoods

For the last integral in (4), use
$\log((1-x-w-z)/z)\le4(1/2-x-w)$,
$w\ge1/4$, $1-x-w\ge1/2$. Writing $w=z+u$ and
integrating $0\le u\le(z-x)/3$ gives
$$
        C_{U_4}\le\frac{80}{9}
                    \int_y^z\frac{(z-x)^2}x\,dx .
$$
For the other two integrals the integrands are decreasing
since their numerators are decreasing nonnegative and
their denominators increasing. The check uses 2048
left-endpoint rectangles with upper rounding. Every
logarithm of $r\ge1$ is bounded with $t=(r-1)/(r+1)$ by
$$
   0\le\log r-2\sum_{j=0}^{7}\frac{t^{2j+1}}{2j+1}
                  \le\frac{2t^{17}}{17(1-t^2)}.
$$
Run from this directory

~~~
python3 check_chen.py
~~~

The rational lower bounds on the constant in (5) are
approximately $0.1446099819$ at $1/8$ and $0.0182928357$
at $4/25$. The script checks strict inequalities against
the two stated rational constants without floating-point
comparisons.

Finally the count restricted to $P_2(y)$ is bounded above
by the prime source with the upper sieve weight $W H^+$
of ROSSER (6), since avoiding all small primes implies
avoiding those coprime to A. This weight is nonnegative
everywhere. Its normalization in ROSSER (8) satisfies the
dyadic mass bound in TRANSFER. For the neighborhood
deduction we can fix its small parameters independently
of those in the iterated limits used to prove (5).
Thus by [TRANSFER (5)](TRANSFER.md#4-whole-intervals-at-once)
the count discarded to enforce simultaneous counted
fusion on every indicated arm is at most
$$
                 (O(c)+o(1))\mathfrak S(A) X/L^2 .
$$
This fits into the strict margin above by taking c small.
For a fixed shift h, double the radius in this argument
to cover the two neighborhoods. The additional dyadic
and ternary families in TRANSFER §4 may be included too.

The method leaves open requiring **both** summands to
be primes for every even X, requiring both p and $p+h$
to be primes, and determining the component of a specified
integer.
