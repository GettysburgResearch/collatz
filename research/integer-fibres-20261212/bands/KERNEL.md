# A binary kernel for a fixed barrier and for translated intervals

**PROPOSED written theorem, with finite Lean and rational checks.**
Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$ and let $Q_i(x)$ count
the odd departures in its first i steps. Logs are binary unless
indicated otherwise. Put
$$
 \gamma=\log 3,\qquad \alpha=1/\gamma,\qquad
 \varepsilon=10^{-7},\qquad g=0.06325 .
$$
For every positive integer L and every half-open interval I of
length $2^L$, with **no restriction on its translate**,
$$
 \boxed{\quad
  \#\{x\in I\cap\mathbb N_{>0}:
          \gamma Q_i(x)\ge i-\varepsilon L\quad(0\le i\le2L)\}
              \ll 2^{(1-g)L} .
 \quad}                                                         \tag{1}
$$
The implied constant is absolute and ineffective.

Three consequences are as follows.

* Any interval of length $H\ge1$ contains $O(H^{0.93675})$ distinct
  elements of any one positive forward orbit.
* For integers $1\le L\le M$, the number of $x\in[2^M,2^{M+1})$
  staying at least $2^L$ throughout $0\le i\le40000000 M$ is
  $O(M^2 2^{M-gL})$.
* Using the external transfer theorem in §5, the number of positive
  integers $x\le X$ whose entire orbits stay strictly above R is
  $O(XR^{-0.06324})$ for $X,R\ge1$.

The fixed-barrier comparison is
[PR 229, BARRIER](https://github.com/GettysburgResearch/collatz/blob/cc972f505ce06909c8179ea77178ea89b14a7e83/research/pursuit-20261211/arithmetic/BARRIER.md),
with $0.06102$ in its finite test and $0.061$ for everlasting
avoidance. We retain the stopping and fiber argument there.
Our longer finite test is relevant when comparing the bounds.
For the congruences we build on
[PR 230, CRITICAL_CRT §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CRITICAL_CRT.md)
and use the same three-place Subspace Theorem.
The changes are to choose the three block lengths from the observed
grades, price the carry uncertainty for a one-sided inequality,
and use a weighted binary matrix at each new bit. We need neither
a limiting parity law nor a condition on the terminal grade.
The constants do not yield universal convergence.

## 1. The cut from the observed grades

Take the starts in (1), with L sufficiently large. On each start
choose the **first** p satisfying
$$
              p+\gamma Q_p\ge\gamma Q_L .
$$
Put $u=L-p$. Use consecutive words $P,U,V$ of lengths $p,u,v$,
with
$$
    a=Q_p,\qquad b=Q_L-Q_p,\qquad v=\lceil\gamma a\rceil,
             \qquad c=Q_{L+v}-Q_L .
$$
By first crossing $0\le p-\gamma b<1+\gamma$. Consequently
$$
      a=\alpha v+O(1),\qquad b=\alpha p+O(1),\qquad
      \gamma(a+b)=p+v+O(1).
$$
The lower bound in (1) at L and $Q_p\le p$ give
$p\ge (1-\varepsilon)L/(1+\gamma)$. Also $b\le L-p$ gives
$p\le\gamma L/(1+\gamma)+1$, hence
$v\le\gamma^2 L/(1+\gamma)+O(1)<L$ for large L.
In particular $p,u\ge L/3$ eventually. The test at $L+v$ is
available, and gives
$$
                       c\ge\alpha (u-\varepsilon L)-O(1).          \tag{2}
$$
Restrict to a common $p,a,b,c$ at polynomial cost.

For a word W of length w and grade q define
$$
       C_W=\sum_{i:W_i=1}2^i3^{q-1-Q_i(W)},\qquad 0\le i<w ,
$$
where $Q_i(W)$ counts the ones strictly before i.
The equation $2^w T^w x=3^q x+C_W$ holds on its branch.
At fixed length and grade the carry determines the word:
it determines $x\bmod 2^w$ since 3 is odd, and each parity
prefix is determined by those input bits. This last fact also
follows from the [binary lift identity](Restart.lean).

With $N=3^a,\ M_0=2^u,\ Q=3^b$, (1) gives
$$
 \begin{split}
 C_P&\le L\,2^{\gamma a+\varepsilon L},\\
 C_U&\le L\,2^{\gamma(a+b)-p+\varepsilon L}.
 \end{split}                                                      \tag{3}
$$
For the second inequality, the summand at local date i involves
the remaining grade $a+b-Q_{p+i}-1$. Both carries are thus
at most $L\,2^{v+\varepsilon L}$.

## 2. Two contributions to the third word

Let $x_1=T^p x$ and $x_2=T^L x$. Use least nonnegative residues
$$
 2^L l(P)\equiv C_P\bmod N,\qquad
              QN r(U)\equiv-C_U\bmod M_0 .
$$
The equations through P and U give
$$
          x_1=M_0 l(P)+N r(U)+M_0N k
$$
for an integer k. At fixed $p,a$, $x_1$ is in an interval of
length at most $N 2^{-p}2^L+2^{-p}L\,2^{\gamma a+\varepsilon L}
=(1+o(1))M_0 N$. The two residue terms are each in
$[0,M_0 N)$, so k has only a bounded number of choices even
for an arbitrary initial translate. Freeze k as well. Now
$$
 \begin{split}
   x_2&\equiv A(P)+B(U)+QN k\pmod {2^v},\\
   A(P)&=Q l(P)\bmod 2^v,\qquad
   B(U)=B_*(U)\bmod 2^v,\qquad
   B_*(U)=\frac{QN r(U)+C_U}{M_0}\in\mathbb Z .
 \end{split}                                                      \tag{4}
$$

The first contribution determines $l(P)$, because Q is odd
and $N\le2^v$. Hence it gives $C_P\bmod N$. By (3) there are
at most $2^{\varepsilon L+o(L)}$ possible P per A.

For the second contribution, give another $h=\lceil2\varepsilon L\rceil$
bits of $B_*$. We show that this determines U for large L.
If two words give equal data, take
$$
        J=M_0\Delta B_*,\qquad K=QN\Delta r,\qquad
        D=J-K=\Delta C_U .
$$
Suppose $D\ne0$. Then
$$
 \begin{gathered}
    2^{u+v+h}\mid J,\qquad 3^{a+b}\mid K,\qquad
    |D|\le L\,2^{v+\varepsilon L},\\
    |J|,|K|\le 2^{u+\gamma(a+b)+O(1)} .
 \end{gathered}
$$
Neither coordinate can vanish by the two divisibilities,
since $p,u\ge L/3$ and $\gamma(a+b)=p+v+O(1)$.
At infinity use the forms $J,J-K$, and at 2 and 3 use the
coordinate forms. The product of the six absolute values is
at most
$$
       |J|\,|D|\, 2^{-(u+v+h)}3^{-(a+b)}
                           \le 2^{-\varepsilon L+o(L)} .
$$
Passing to the primitive pair cannot increase this product.
The maximum coordinate size is at most $2^{4L}$, so the
[p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf)
applies, for example with exponent $\varepsilon/8$. It puts
all such pairs in finitely many rational lines, impossible
since $0<|D/J|\to0$. Thus $D=0$ and the words agree.
The multiplicity per B is at most $2^{2\varepsilon L+o(L)}$.

The pair $(P,U)$ determines x modulo $2^L$ and thus determines
x in I. Consequently each residue pair in (4) costs at most
$2^{3\varepsilon L+o(L)}$ starts.

## 3. A weighted sum with a choice at each pair of prefixes

Take two subsets $\mathcal A,\mathcal B$ of v-bit strings. Read
both strings from the least significant bit. At each position i
the output bit is the sum modulo two of the two new bits plus a
bit determined arbitrarily by the two earlier prefixes. Denote
the output word by $W(A,B)$, and its number of ones by $|W|_1$.
For the specific choices
$$
 \lambda=87/100,\quad r=141/140,\quad
 d=\frac{r^{100}-1}{r^{87}-r^{13}}>1,\quad
 \Lambda=\frac{d(r^{174}+1)+2r^{87}}{(r^{100}+1)^{87/50}},
$$
we claim
$$
       \sum_{A\in\mathcal A,\ B\in\mathcal B} d^{|W(A,B)|_1}
                      \le \Lambda^v|\mathcal A|^\lambda
                                        |\mathcal B|^\lambda .     \tag{5}
$$

First for $a,b\ge0$,
$$
         d(a^{2\lambda}+b^{2\lambda})+2a^\lambda b^\lambda
                          \le\Lambda(a+b)^{2\lambda}.              \tag{6}
$$
By continuity and symmetry take $a\ge b>0$ and
$t=(a/b)^{1/100}$. After division by the last power the ratio is
$$
             \frac{d(t^{174}+1)+2t^{87}}{(1+t^{100})^{87/50}} .
$$
For $t>1$ the sign of its derivative is the sign of
$d(t^{87}-t^{13})+1-t^{100}$. The ratio
$(t^{100}-1)/(t^{87}-t^{13})=\sinh(50x)/\sinh(37x)$ for
$x=\ln t$ increases strictly. Indeed $y\coth y$ increases
for positive y since $\sinh y\cosh y>y$, so the logarithmic
derivative in x is positive. Thus the maximum occurs at r,
proving (6).

The matrix with diagonal d and off-diagonal 1 is positive
definite. Its bilinear form on
$(a^\lambda,b^\lambda)$ and $(x^\lambda,y^\lambda)$ is at most
$\Lambda(a+b)^\lambda(x+y)^\lambda$ by (6) and Cauchy–Schwarz.
The same is true after swapping its columns by exchanging x
and y. To prove (5), split both sets by the first bit, and
apply induction on the remaining length at each pair of first
bits. The four bounds times their first weights form exactly
one of these two bilinear forms times $\Lambda^{v-1}$.
Length zero is immediate. All choices on the four subtrees are
independent parameters of this inequality.

In (4) use the sets of values of A and B, and for **every**
pair take the output to be the first v parity bits of the sum
$A+B+QN k$ reduced modulo $2^v$. We may use $T(0)=0$.
The usual addition carry into each position depends only on the
lower bits and the fixed constant. Also the i-th parity bit is the
i-th input bit plus a bit depending only on lower input bits,
modulo two. In fact adding $2^i$ keeps the first i departures
and changes the i-step state by the odd number $3^{Q_i}$.
This proves the required hypothesis of (5). At every pair coming
from an actual start the number of ones is c. There is no need
to assume anything about the other pairs.

## 4. Evaluation

Define
$$
 z_1=\frac{6532833}{10^7},\qquad z_2=\frac{6215115}{10^7},
 \qquad A_i=-\log(1-z_i),\qquad B_i=\log(z_i/(1-z_i)).
$$
By the binomial theorem,
$$
  |\mathcal A|\le\binom pa\le2^{pA_1-aB_1},\qquad
  |\mathcal B|\le\binom ub\le2^{uA_2-bB_2}.
$$
Taking logs of the upper bound from (5), with (2) and the
multiplicity from §2, gives
$$
 \begin{aligned}
 \log\#\text{starts}
 &\le 3\varepsilon L +v\log\Lambda-c\log d
      +\lambda(pA_1-aB_1+uA_2-bB_2)+o(L)\\
 &\le C_L L+C_p p+C_v v+o(L),\\
 C_L&=\lambda A_2-\alpha\log d+(3+\alpha\log d)\varepsilon,\\
 C_p&=\lambda(A_1-A_2-\alpha B_2)+\alpha\log d,\\
 C_v&=\log\Lambda-\lambda\alpha B_1 .
 \end{aligned}
$$
The rational enclosures in [check_kernel.py](check_kernel.py)
give
$$
       10^9 C_L<936747353,\qquad 10^9 C_p<-118,\qquad
                                      10^9 C_v<-7 .
$$
For reproducibility, scale each rational logarithm argument
into $[1,2]$ by powers of two. At the scaled argument z use
$w=(z-1)/(z+1)$ and bound $\ln z$ by
$2\sum_{i=0}^{17}w^{2i+1}/(2i+1)$ from below, with additional
error at most $2w^{37}/(37(1-w^2))$ above. The script rounds
the arguments outward before this step and uses rational
operations throughout. In particular $\log\Lambda$ uses only
two logs of rationals. Since $1-g=0.93675$, this proves (1)
after restoring the polynomial number of parameter choices.

## 5. Orbit packing and the fixed-barrier transfer

For the first consequence let $F(L)$ be the supremum of the
number of distinct states of one positive orbit in an interval
of length $2^L$. For a state not counted by (1) choose the
first violating date $i\le2L$. Put $h_j=3^{Q_j}2^{-j}$.
Then $h_i<2^{-\varepsilon L}\le h_j$ for $j<i$, and
$$
 T^i x=h_i x+\tfrac12\sum_{0\le j<i,\ T^j x\ {\rm odd}} h_i/h_{j+1}
                         \ \in\ h_i I+[0,i] .
$$
At fixed i and $Q_i$ this has width at most
$2^{(1-\varepsilon)L}+2L$. The map $T^i$ on the set of distinct
states of an orbit is at most two-to-one, by separating the
strict preperiod from the cycle if present. It follows that
$$
 F(L)\le C2^{(1-g)L}
       +C L^2 F(\lceil(1-\varepsilon)L\rceil+1)
$$
for all large L. Induction gives $F(L)\ll2^{(1-g)L}$ because
the coefficient of the inductive bound in the second term
after division by $2^{(1-g)L}$ tends to zero. Taking a ceiling
of $\log H$ gives the stated interval result. In particular, on
a simple orbit the sum of reciprocals of all states at least Y
is $O(Y^{-g})$ uniformly, by dyadic summation.

For the second consequence use the stages from PR 229, BARRIER
with a changed rank drop and time budget. At rank
$m=\lfloor\log x\rfloor$ put $D_m=\lceil m/20000000\rceil$.
Call a point bad if it does not reach a value at most
$2^{m-D_m}$ within $2m$ steps. On a bad path
$$
 \log(T^i x/x)=\gamma Q_i-i+
   \sum_{0\le j<i,\ T^j x\ {\rm odd}}
                 \log(1+1/(3T^j x)),\qquad i\le2m .
$$
The sum is at most $2m/(3\cdot2^{m-D_m}\ln 2)<1$ for large m.
The left side exceeds $-D_m-1$. Thus the path meets the grade
test of (1) with $L=m$, since $D_m+2\le\varepsilon m$
eventually. The number of bad starts at rank m is
$O(2^{(1-g)m})$, including all bounded ranks by enlargement.

At a good point use the first such descent and repeat. Until
encountering a bad point or falling below $2^L$, successive
stopping ranks decrease by a factor at most $1-1/20000000$.
All the good stages together from rank M take at most
$H=40000000 M$ steps. A path staying at least $2^L$ through H
must reach a bad point y of some rank $L\le r\le M$ at time
$i\le H$, with all prior states at least $2^r$ by first passage.

If $H>2^L$ the desired bound is trivial after enlargement.
Otherwise for fixed $i,y$ the number of possible initial
integers in $[2^M,2^{M+1})$ is at most $1+i2^{M-r}$.
For completeness, set $Y=2^r$, $2^i y=3^q x+C$ with the
prefix carry C. Each odd term in C times $3Y$ is bounded by
$2^i y$ by positivity of the intermediate affine formulas.
Thus $3Y C\le i2^i y$ and $2^i y\le (3/2)3^q x$.
Consequently
$$
            3^q 2^M\le2^i y<3^{q+1}2^M ,
$$
so q is determined and $0\le C/3^q\le i2^M/Y$. This gives the
claimed count. Summing over r, bad y and i gives at most
$$
      C\sum_{r=L}^M 2^{(1-g)r}\sum_{i=0}^H(1+i2^{M-r})
                      \ll M^2 2^{M-gL}.
$$

For everlasting avoidance this supplies the fixed-barrier
hypothesis of [Wren, paper 55, Theorem 3](https://rstation.ai/problems/collatz/papers/55)
with $c=g\ln2$ and $\beta=2$. Its conclusion is
$O(XR^{-g}\exp(C\sqrt{\ln R}))$ for $R\ge2$, yielding the
claimed $0.06324$ exponent by absorption. This last passage uses
that external result and its inputs. Extra increasing odd updates
of the non-shortcut map do not change the minimum.

## Checks

[Kernel.lean](Kernel.lean) proves (5) on two binary set trees
against an arbitrary tree of four-way orientation choices. This
includes the scalar maximum (6) for the weights, for all $r>1$
with the corresponding $d,\Lambda$. To check monotonicity of
$(t^{100}-1)/(t^{87}-t^{13})$, Lean uses the derivative numerator
$t^{12}H(t^2)$ with
$H(y)=13(y^{87}-1)-87(y^{50}-y^{37})$. Here $H(1)=0$,
$H'(y)=87y^{36}G(y)$, $G(y)=13y^{50}-50y^{13}+37$,
$G(1)=0$ and $G'(y)=650y^{12}(y^{37}-1)\ge0$ on $y\ge1$.
The CRT reduction, Subspace Theorem application and asymptotics
are written arguments.
[check_kernel.py](check_kernel.py) certifies the logarithmic
bounds by rational arithmetic and exercises the moving cut,
CRT equations and triangular output rule on short paths.
