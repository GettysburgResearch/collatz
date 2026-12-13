# Keeping the terminal pair when one prime is erased

**PROPOSED written theorems.** In the setting of
[LOCATION](LOCATION.md), keep the **full** terminal value
$$
         Y=Y(X)=(Q_n(X),T^n X)
$$
of the sampled start, in addition to any conditioning
through $\nu(x)=F(x)/(N\rho)$. Here $N=2^L$, $I=[A,A+N)$,
$1\le A\le CN$, $F=G\circ Y\in[0,1]$, $\rho=\mathbb E_I F
\ge L^{-D}$ and $n\ge J_*$, with $J_*$ as in LOCATION.
Let $X\sim\nu$ and U uniform on I be independent.
Recall $r=L^{-a}$ for $0<a<1/2$,
$c_a=\min(1/8,(1/2-a)/2)$ and
$\mathcal M=[N^r,N^{1-r}]\cap\mathbb Z$.

## 1. Exact cofactor, terminal value and residue

Choose a prime rank $k=k(Y)\ge1$ after seeing Y, counting
prime factors with multiplicities in decreasing order.
One may also choose an integer shift $h=h(Y)$ with
$1\le A+h\le C N$, applying all arithmetic observations
at the shifted input. These choices are made by the
same rules in both laws below.

Let $Z_y(x,z)$ be the observation of LOCATION taken with
rank $k(y)$ and actual arguments $x+h(y),z+h(y)$ on
$I+h(y)$. Thus if $p=p_{k(y)}(x+h(y))$ and
$m=(x+h(y))/p\in\mathcal M$, the observation reports

* the exact cofactor m,
* the modulus q and the residue $p\bmod q$,
* the bin index of z in I, using the dyadic band of m.

On exhaustion or outside $\mathcal M$, report a single
symbol. The number of equal bins and the modulus choice
in LOCATION may depend on y as well as the band.
Then
$$
   \boxed{\displaystyle
       d_{\rm TV}\big(\mathcal L(Y,Z_Y(X,X)),
                      \mathcal L(Y,Z_Y(U,X))\big)
                     \ll_{C,D,a,K,\epsilon} L^{-c_a+\epsilon}.}    \tag{1}
$$
Here K is used only for prescribed moduli. No count of
possible terminal values occurs. For example, for constant
k, zero shift and q and bin count both one, (1) gives
$$
       d_{\rm TV}\big(\mathcal L(Y,X/p_k(X)),
                         \mathcal L(Y,U/p_k(U))\big)
                        \ll_{C,D,k,\epsilon} L^{-1/8+\epsilon}
                                                                    \tag{2}
$$
with cofactor zero on exhaustion. For (2) take $a=1/4$.
Indeed for **bounded** k and even the adaptive shifts,
[ERASE §4](ERASE.md) at uniform $U+h(y)$ shows that the
single symbol occurs in the comparison with probability
$O(L^{-1/8+\epsilon})$, uniformly for each y. Thus it
is rare also under the true law by (1).

## 2. An arbitrary label of the erased prime

Here the comparison is local, permitting arbitrary
colorings of primes in place of residues. Write
$$
      \kappa=\min(3/4,1-a),\qquad J=\lfloor N^{1-r/8}\rfloor .
$$
Given X, take $X'$ uniform on $X,X-1,\ldots,X-J+1$
cyclically within I. Keep $Y=Y(X)$ even when using $X'$.
For each y choose **any** function $b_y$ on the primes
taking at most $\exp(c L^\kappa)$ different values, for
a sufficiently small fixed $c>0$. Define $Z_y'(x)$ by
the same rank and shift rule, reporting $(m,b_y(p))$
on retention and the single symbol otherwise. Then
$$
   \boxed{\displaystyle
       d_{\rm TV}\big(\mathcal L(Y,Z_Y'(X)),
                      \mathcal L(Y,Z_Y'(X'))\big)
                      \ll_{C,D,a,\epsilon}L^{-c_a+\epsilon}.}     \tag{3}
$$
The color may be chosen from y. It must be the same
rule for all m at that y. The subsequent test of the
reported color can depend arbitrarily on m and y.

In particular, with $a=1/4$, let $w_y$ be **any** family
of complex multiplicative functions bounded by one.
Only coprime multiplicativity is needed. Then
$$
 \boxed{\displaystyle
 \mathbb E_\nu\left|
   \mathbb E[w_Y(X+h(Y))-w_Y(X'+h(Y))\mid Y]\right|
                   \ll_{C,D,\epsilon}L^{-1/8+\epsilon}.}          \tag{4}
$$
This compares conditional averages with ordinary averages
over long intervals of relative width tending to zero.
The comparison does not assume cancellation of the
ordinary multiplicative sums. For instance a phase
$x^{it}$ varying very slowly over such intervals could
keep substantial information on the input scale.
See also [GOWERS](../meetings/GOWERS.md) for fixed
component or meeting tests with multiplicative weights.

## 3. The averaging and projection steps with y retained

Use the same inputs as LOCATION. The projection argument
is [BURGESS §3](BURGESS.md), using just [SPARSE](SPARSE.md)
and the squaring device in [fields §4](../fields/README.md).
We do not need a Burgess character bound here.

For (1) at fixed y and fixed moduli define $B_y(x)$
using the signed weight B of LOCATION §1 after translation
by $h(y)$. Choose **all** signs separately at each y.
Thus $|B_y|\le1$. Removing the terms $x+h(y)<N/L^{D+15}$
costs $O(L^{-15})$ in aggregate, since this requires x
within $N/L^{D+15}$ of the left endpoint of I, regardless
of y. For (3) use the same cutoff and the analogous weight
with signs $z_{y,m,b_y(p)}$.

Average each function over H backward shifts cyclically,
$H=\lfloor\exp(L^{3/4})\rfloor$, to get $W_y$. Then
$$
       \left|\mathbb E_\nu [B_Y(X)-W_Y(X)]\right|
                       \ll L^{-1/8+\epsilon/2}.                    \tag{5}
$$
Indeed put $F_y(x)=F(x)\mathbf1_{Y(x)=y}$. Against
the signed weight, move a shift v to $F_y$ and sum over y.
Off the cyclic boundary we have
$$
   \sum_y |F_y(x)-F_y(x+v)|
              \le (F(x)+F(x+v)) A_v(x,l),\qquad
                          l=\lfloor L^{1-\epsilon}\rfloor ,
$$
where $A_v$ is failure of equal-count fusion at date l.
This holds because fusion already implies the same
terminal value. Now use [ERASE (3)](ERASE.md) and its
proof, including the relative prefix estimate, with
boundary cost $O(H L^D/N)$. All these estimates are
uniform in the auxiliary choices of q.

Define $V_y$ by further averaging $W_y$ band by band
with the respective $J_M$ of LOCATION in (1), and by
the single J above in (3). Thus
$\sup_y\|V_y\|_\infty\ll\log L$ by LOCATION §3 in (1)
and by the unit bound in (3). We use
$$
      \sup_{y,\theta}\mathbb E_q
             |\widehat{W_y-V_y}(\theta)|
                      \ll\exp(-c_1 L^\kappa),                     \tag{6}
$$
for some $c_1>0$, on the normalized grid of I. The q
average takes the chosen law at each y and is trivial
in (3). Equation (6) is [LOCATION (3)](LOCATION.md)
in the first case, since translating both the weight
and its interval preserves coefficient magnitudes.
Section 4 verifies it for colors.

Project $\sqrt{F_y}$ on the common frequency list
from SPARSE with exponent $\epsilon/4$ and squared
error parameter $\delta=L^{-2c_a+\epsilon}$, where
$0<\epsilon<c_a$ by decreasing it as needed. As in
[BURGESS (7)](BURGESS.md), writing $P_y$ for the
projections gives
$$
 \sum_y\|F_y-|P_y|^2\|_1\le2\rho\sqrt\delta,\qquad
 \sum_y\|\widehat{|P_y|^2}\|_1
               \le \rho\exp(O(L^{\kappa-3\epsilon/4})).
$$
In particular the sum is **over all y**, including
possible terminal values of probability below the
threshold in SPARSE. Hence by (6) and the supremum
bounds,
$$
      \mathbb E_q\left|\mathbb E_\nu[W_Y(X)-V_Y(X)]\right|
                                    \ll L^{-c_a+\epsilon}.         \tag{7}
$$

For (1) evaluate $V_y$ exactly as in LOCATION §3.
The main term (2) there now uses the joint probability
of terminal value y **and** membership in the indicated
bin under $\nu$, and the rank and arithmetic choices
made at y. The estimates away from bin boundaries are
pointwise in x after the q average, uniform in y, so
they sum with the weights $F_y(x)/(N\rho)$ to the same
error as in LOCATION. To handle bin boundaries, remove
them for every admissible bin count on each band at
once. In the notation of that note the union uses at
most $O(N^{\lambda/256})$ boundaries per band, since
$B_M\le N^{\lambda/512}$ and there are that many possible
counts. The neighborhoods of radius $2(J_M+H)$ still
have negligible mass. They translate to the very same
boundaries in I for all h. The lower cutoff is handled
as before by removing a strip at the left end. Finally
for each y the corresponding estimate for U is the
ordinary, unconditioned calculation of LOCATION on
$I+h(y)$. Multiply it by the joint bin and y probabilities,
sum, and compare. Taking signs and handling the remaining
symbol by subtraction proves (1).

## 4. Colors and the multiplicative consequence

For (6) with an arbitrary coloring use the middle
frequency proof of [ERASE §2](ERASE.md) with no residue
restriction. At fixed dyadic m and p scales, decompose
the prime intervals for the rank and product tests
into dyadic blocks. At each fixed color the prime
coefficient is its indicator on primes, of magnitude
at most one, and the coefficient of m is an arbitrary
sign depending on that color. This is allowed in the
bilinear bound there. On retained inputs $p\ge N^{r/2}$
by the cutoff. For clarity, on the range
$$
                N^{-1+r/16}\le|\theta|\le H^{-1/2}
$$
the Dirichlet denominator d in that proof satisfies
$H^{1/2}\ll d\le N^{1-r/32}$. At dyadic scales M,P
for m,p the squared normalized bound per color and
level is
$$
               \ll L^{O(1)}((M+P+d)/N+1/d)
                   \ll \exp(-c_2 L^\kappa)
$$
for some $c_2>0$, since $M,P\ll_C N^{1-r/2}$.
Choosing $c<c_2/4$ allows summing the bounds over all
colors and polynomially many levels and dyadic scales.
Outside the middle range use the full unit bound on
$B_y$ with the averaging multipliers as in ERASE.
This proves (6).

In $V_y$ the extra H averaging before the J average
can now be dropped at uniform cost $O(H/J)$ by
shifting the endpoints. The resulting function at x is
the average of $B_y$ on the conditional interval defining
$X'$. The omitted cutoff there costs $O(L^{-15})$ as
well since $X'$ puts at most $L^D/N$ mass at any one
point. Equations (5) and (7) give the claimed signed
comparison. Taking arbitrary signs on the labels and
including the single symbol by subtraction proves (3).

For (4) take the largest prime. Nonretention has
probability $O(L^{-1/8+\epsilon})$ under both inputs by
(1), ERASE §4 and (3). A retained prime must exceed
$N^{r/2}$ except on the omitted lower strip. If that
prime divides m, then m has a prime divisor l satisfying
$$
                    N/L^{D+15}\le m l\le(C+1)N ,
$$
since the shifted input is $m l$. In the comparison law the
probability of these m is
$O_{C,D}(\log L/(rL))+O(L^{-1/8+\epsilon})$
by LOCATION (2) and its exceptional-m estimate in §3,
summing the bin probabilities and using the total prime
count. This test uses only m. Apply (1) and then (3)
with constant color to bound the same exceptional event
for both actual inputs. Thus the erased prime is coprime
to m except with the required error, even with the
adaptive shift.

Finally approximate $w_y(p)$ within $O(1/L)$ by a
fixed mesh of $O(L^2)$ complex numbers in the closed
unit disk. Take this approximation as the color.
Multiplying that color by $w_y(m)$ recovers the desired
weight up to the mesh error at coprime pairs. Apply (3)
and allow arbitrary signs on y to obtain (4).

The results concern sampling from a terminal test.
They provide no law of prime factors for an individual
escaping orbit and do not imply that a particular start
must reach one.
