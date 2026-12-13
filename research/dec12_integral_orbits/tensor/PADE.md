# A missing band in a polynomial product

**Proposed elementary reduction.**
Use the notation of [Shifts](SHIFTS.md), in particular
$\beta=3/2$, $\rho=\log_3\beta$. Put
$\tau=2/3$ and $\sigma=\log_3 2=1-\rho$.
Use $\|P\|$ for the sum of the absolute coefficient values.

## A short multiplication test

Attach to a length $N$ prefix the integer polynomial
$$
 F(X)=x+1+\sum_{e\in E}3^{D_e}X^e,
 \qquad F(\tau)=\tau^N Z_N.
$$
Thus $\deg F<N$ and $\|F\|=x+1+(3^k-1)/2$.
Suppose $0\le p<N$ and an integer polynomial $A$ has
$$
             AF=P+X^N Q,\qquad \deg P\le p.                     \tag{1}
$$
If
$$
           3^p\|A\|\,\|F\|< 2^N,                               \tag{2}
$$
then
$$
 \boxed{P(\tau)=0,\qquad Q(\tau)=Z_N A(\tau),\qquad
      |A(\tau)|\le\frac{\|A\|\,\|F\|}{(x+1)\beta^N}.}           \tag{3}
$$
Indeed $3^p P(\tau)$ is an integer divisible by $2^N$
by (1), with absolute value bounded by the left side of
(2). This gives the first two identities. The third uses
$\|Q\|\le\|A\|\,\|F\|$ and $Z_N\ge(x+1)\beta^N$.

This converts a sparse even-departure hypothesis into a
constraint on **every** sufficiently small integer solution
of a finite system of convolution equations. For example, let
$k+\log(x+1)=o(N)$ and take $p=\lfloor0.6N\rfloor$.
There are nonzero $A$ of degree at most $p$ satisfying (1)
with $\log\|A\|=o(N)$. Indeed, take coefficient vectors in
$[0,R-1]^{p+1}$ with
$R=\lceil(2\|F\|)^3\rceil$. There are at most
$(2R\|F\|)^{N-p-1}$ possible outputs on the band
$p+1,\ldots,N-1$. For sufficiently large N this is less than
$R^{p+1}$. Subtract two inputs with the same output.
Every such difference has to satisfy (3). Mere existence
of a nonzero short vector is insufficient.

## Descending one degree

Use the Euclidean norm of coefficient vectors in this paragraph.
If $A(\tau)=0$ in addition to (2), all of $A,P,Q$ are divisible
in $\mathbb Z[X]$ by $3X-2$, by (3) and primitivity of this linear
factor. The three quotients still satisfy (1), with the degree
bounds on $A$ and $P$ decreased by one. Their Euclidean norms
do not increase, by
$\|(3X-2)R\|_2\ge3\|XR\|_2-2\|R\|_2=\|R\|_2$.

For a precise cost of obtaining the extra zero, suppose $\deg A\le a$
and $\|A\|_2\le H$. Impose the uniform size condition
$$
       3^p\sqrt{a+1}\,H\|F\|<2^N.
$$
Among all these inputs with (1), (3) bounds the number of
possible values of $A(\tau)$ by
$$
   1+2\cdot 3^{a-\rho N}\sqrt{a+1}\,H\|F\|/(x+1),              \tag{4}
$$
by integrality of $3^a A(\tau)$. Each fibre of that map can be
translated by one of its elements, giving a set of pairwise
distinct differences with $A(\tau)=P(\tau)=Q(\tau)=0$.
Divide every such difference by $3X-2$. This gives the same
number of distinct solutions one degree lower with Euclidean
input norm at most $2H$.

The bounds have a critical balance. For $a=p=N/2$ and
$k+\log(x+1)=o(N)$, the limiting upper endpoint for
$N^{-1}\log_3 H$ in this argument is $\sigma-1/2$. The
exponent in the second term of (4) at that endpoint is
$2(\sigma-1/2)N+o(N)$. This already costs the capacity
of two additional coefficients at the same height. I do not
have a descent crossing that balance.

## Why powering and cutting does not immediately fill the gap

Suppose $F=U+V$ with $\deg U\le a<b$ and $X^b\mid V$. Then
$$
 H=\sum_{j=0}^{r-1}(-V)^j U^{r-1-j}
 \quad\text{satisfies}\quad
 HF=U^r-(-V)^r.
$$
The displayed product avoids every exponent strictly between
$ra$ and $rb$. The test above also needs a short *degree range*
after factoring out any common power of X. Merely discarding
all terms of $H$ below $rb-N$ need not preserve this gap.
For example $F=1+X^2+X^4$, $N=5$, $U=1+X^2$,
$V=X^4$, $r=3$ give $H=1+2X^2-X^6+X^8$. Removing its terms
below $rb-N=7$ leaves $X^8$, whose product with F has a
term at $8\in(6,12)$. Here $U^2-UV+V^2$ has the indicated
four nonzero terms. Thus the elementary factorization alone
does not produce the required multiplier.

## Carry size at a translated observation

Another version uses a polynomial in $\beta$ and tries to adjust
its coefficient representation after fixing the value. The
following exact bound limits this freedom.

Let $c_i,c'_i$ be integers for $0\le i\le d$ with
$|c_i-c'_i|\le H$ and $\sum(c_i-c'_i)\beta^i=0$. Then
$$
 (c_i-c'_i)_{i=0}^d
   =\sum_{i<d} q_i(3\mathbf e_i-2\mathbf e_{i+1}),\qquad
 q_i\in\mathbb Z,\quad |q_i|\le H.
$$
The decomposition follows from polynomial division by $3-2X$.
For the bound use $3q_i=(c_i-c'_i)+2q_{i-1}$, starting at
$q_{-1}=0$. Thus for any $s$ with $s+d\le N$,
$$
 \sum_{i=0}^d(c_i-c'_i) Z_{s+i}
   = -\sum_{i<d}q_i3^{D_{s+i}+1}1_E(s+i).
$$
Its absolute value is at most $H\sum_{j=1}^k 3^j$.
Even with many departures this offers only
$O(1+H3^k)$ different integer corrections at that observation.
Any use of several congruences at once must account for
their information cost.
