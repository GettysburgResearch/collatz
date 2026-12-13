# Prime number theorem relative to a rare terminal event

**PROPOSED written theorem.** For the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$ let $Q_n$ count odd departures
on n steps. On any N consecutive positive integers
$I=[A,A+N)$ with $N=2^L$, write
$$
 F(x)=G(Q_n(x),T^n x),\quad 0\le G\le1,\qquad
 \rho=\mathbb E_{x\in I}F(x)\ge L^{-D},\qquad
 n\ge J_*=\left\lfloor\frac{L-40\sqrt L\log_2 L}
                               {1-(\log_2 3)/2}\right\rfloor .
$$
Take $A\le N^{1+\tau}$ with $0\le\tau<13/47$ fixed. Then
for any fixed $\epsilon,D>0$,
$$
 \boxed{\displaystyle
    \mathbb E_{x\in I}\Lambda(x) F(x)
            =\rho\left(1+O_{\tau,D,\epsilon}
                                      (L^{-1/12+\epsilon})\right).}  \tag{1}
$$
Here $\Lambda$ is von Mangoldt and the expectation is uniform.
The same holds with $\Lambda(x)$ replaced by
$\log(A+N)\,\mathbf1_{x\text{ prime}}$.

All choices of terminal data may vary with L and the date
has no upper bound. For **any** event E on that pair of
probability at least $L^{-D}$ the following hold.

* The count of primes in E is
  $|E|(1+O_{\tau,D,\epsilon}(L^{-1/12+\epsilon}))/\log(A+N)$,
  where $|E|$ counts starts in I satisfying E.
* The laws of $(Q_n,T^n)$ conditional on E at uniform prime
  input and at uniform integer input have total variation
  $O_{\tau,D,\epsilon}(L^{-1/12+\epsilon})$.

See [HITS](HITS.md) for the first visit to a **fixed integer**
at a specified date and odd count.

This uses [SPARSE](SPARSE.md) and [PREFIX](PREFIX.md) with
their dependencies, the elementary [PRIME_INPUTS](../slopes/PRIME_INPUTS.md)
and a prime number theorem in power-length intervals, for
which we use [Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2).
The middle-frequency estimate below follows the local
Vaughan calculation of [PRIME_GRIDS §1](../slopes/PRIME_GRIDS.md)
with logarithmic coefficient costs. Compare the transfer for
fixed marks at several slopes in [TRANSFER](../primes/TRANSFER.md)
and the general prime-label theorem in [PRIMES](../slopes/PRIMES.md).
Here we need one start and can keep the exact terminal pair
even after conditioning on a set of small probability.

## 1. Smoothing on the prime side with a relative error

We may take $0<\epsilon<1/24$. Use
$$
      H=\lfloor \exp(L^{5/6})\rfloor,\qquad
      m=\lfloor L^{1-\epsilon}\rfloor,\qquad
      W(x)=\frac1H\sum_{v=0}^{H-1}\Lambda(x-v).
$$
In W alone use cyclic indexing inside I. By the upper
bound in PRIME_INPUTS on intervals of length H,
$$
                       \|W\|_\infty\ll L/\log H\ll L^{1/6}.        \tag{2}
$$
A wrapped sum is covered by at most two intervals of
length H. Prime powers of higher exponent cost at most
$O(L^2(1+\sqrt H)/H)$ since kth powers are spaced so
there are at most $1+H^{1/k}$ in each interval.

For each shift $0<v<H$, the difference between averaging
$\Lambda(x)F(x)$ and $\Lambda(x)F(x+v)$ on I has a
boundary cost $O(L H/N)$ for wrap. Away from it the
difference vanishes whenever $(Q_m,T^m)$ already agrees
on $x,x+v$. On the remaining inputs it is bounded in
magnitude by
$$
     \Lambda(x)\big(F(x)+F(x+v)\big)\,A_v(x,m),
$$
where the failure $A_v(x,m)$ is defined in SPARSE §2
and determined by $x\bmod 2^m$. Use PREFIX (2) for
the first term and, after changing variables $z=x+v$,
for the second with $A_{-v}(z,m)$ and $\Lambda(z-v)$.
The unweighted failure probabilities are
$O(\sqrt{\log(2H)/m})$ by SPARSE (3). Averaging in v
therefore gives
$$
       \mathbb E_{x\in I}\Lambda(x)F(x)
           =\mathbb E_{x\in I}W(x)F(x)
                      + O_{D,\epsilon}(\rho L^{-1/12+\epsilon/2}).
                                                                    \tag{3}
$$
It is essential here to save the factor $\rho$ on the
failure event. Domination of the unconditioned law on
residues alone would not give (3).

## 2. A middle-frequency bound

Use real exponents satisfying
$$
          (1+\tau)17/30<r<s'<s<1-\tau,\qquad r<0.9.
$$
These exist for $\tau<13/47$. With $e(t)=\exp(2\pi i t)$
we claim
$$
 \frac1N\left|\sum_{x\in I}\Lambda(x)e(\beta x)\right|
       \ll_\tau H^{-c}
       \qquad(N^{-s'}\le|\beta|\le H^{-1/2})                      \tag{4}
$$
for some $c>0$. Indeed Dirichlet approximation gives
$|\beta-a/q|\le1/(q\lfloor N^s\rfloor)$, $(a,q)=1$,
$q\le N^s$. Here $a\ne0$ by the lower endpoint and
$q\gg H^{1/2}$ by the upper endpoint.

Write $X=A+N\ll N^{1+\tau}$. Use Vaughan's identity with
both cutoffs $U=X^{1/4}$, indicated by subscripts, in the form
$$
 \Lambda=\Lambda_{\le}+\mu_{\rm M,\le}*\log
      -\mu_{\rm M,\le}*1*\Lambda_{\le}
      +(\mu_{\rm M,>}*1)*\Lambda_{>}.
$$
Here * is Dirichlet convolution. The first term costs
$O(U\log X)$. In the next two terms group the restricted
variables into $d\le U^2$. Its coefficient has magnitude
$O(\log X)$ by $\sum_{l\mid d}\Lambda(l)=\log d$. The
inner geometric sums over the remaining variable cost
$O(\min(N/D+1,1/\|\beta d\|))$ on $D\le d<2D$ up to
logarithmic factors by partial summation. As in PRIME_GRIDS,
on a block of $q/4$ consecutive integers the phases are
$1/(2q)$ separated by the approximation, and when $2D\le q/4$
also that far from zero. The sum on such a dyadic range is
therefore
$$
                    \ll (N/q+D+q)\log(2X)
$$
before multiplying by the logarithmic factors. To see this,
if $2D>q/4$ use $O(1+D/q)$ blocks, each contributing at
most $O(N/D+q\log(2q))$. Otherwise use separation from
zero. Here and below $\|\cdot\|$ is distance to the nearest
integer.

For the final term use dyadic $d\asymp D,\ l\asymp R$ with
$d,l>U$ and $DR\le X$. Both D and R are $O(X^{3/4})$.
The d coefficient has squared sum $\ll D(1+\log X)^3$
by bounding it by the divisor count. Indeed summing the
square of the count via least common multiples is bounded
by $2D\sum_{a,b\le2D}1/[a,b]\ll D(1+\log(2D))^3$ on this
range, by grouping by the gcd. Apply Cauchy in d and
expand in $l,l'$, whose coefficients are $O(\log X)$.
We must have $|l-l'|\ll N/D$, and the d sum is over an
interval of length $O(1+N/R)$ with increment
$\beta(l-l')$. The diagonal contributes $O(N)$ before
the d coefficient bound and log factors. For each difference
there are $O(R)$ pairs. Separate phases on blocks of length
$q/4$ as before. The squared sum divided by $N^2$ is at most
a fixed power of $\log(2X)$ times
$$
 \frac{D}{N^2}\left[N+R(1+N/(Dq))(N/R+q\log(2q))\right]
 \ll\left(\frac{D+R}{N}+\frac1q+\frac{Xq}{N^2}\right)\log(2X).
$$
Use $\tau<1/3$ and $s<1-\tau$ for power savings in N
except for $1/q\ll H^{-1/2}$. This proves (4) after
summing the dyadic ranges and absorbing logarithms.

## 3. Removing low frequencies

Let V be W averaged over $\lfloor N^r\rfloor$ consecutive
cyclic backward shifts. With normalized Fourier coefficients
on I, for some $c'>0$,
$$
           \|\widehat{W-V}\|_\infty\ll H^{-c'},\qquad
       \|V-1\|_1\ll_B L^{-B}\quad(B>0).                            \tag{5}
$$
Here the second norm uses normalized counting. For the
first, let $\beta$ be the centered grid frequency. At
$|\beta|<N^{-s'}$ the new averaging multiplier differs
from one by $O(N^{r-s'})$. On the middle range use (4).
At $|\beta|>H^{-1/2}$ the original H-average has multiplier
$O(H^{-1/2})$ by the geometric sum. The trivial bound
$O(L)$ for the transform of $\Lambda$ suffices at both ends.

For the second assertion in (5), choose $r/0.99<b<1$.
Omit points within $2N^r$ of the ends and those with
$x\le 2N^b$. Their normalized cost is power-saving by (2).
For the others, every underlying average of $\Lambda$
over $\lfloor N^r\rfloor$ points starts at a number z
at least $N^b$ and at most $O(N^{1+\tau})$. Its length
lies between $z^{17/30+c''}$ and $z^{0.99}$ for some
$c''>0$. Corollary 1.3 quoted above gives a prime count
equal to length divided by $\log z$ with relative error
smaller than every negative power of L. The same is true
of the mean of $\Lambda$ relative to one, since
$\log x=\log z+O(N^{r-b})$ across such an interval and
higher prime powers cost negligibly as in §1. This proves
(5).

## 4. Applying relative compression

Apply SPARSE to $f=\sqrt F$. Let P be the projection to
its list of M frequencies with
$$
 \delta=L^{-1/3+2\epsilon},\qquad
       \|f-P\|_2^2\le\delta\rho,\qquad
             \log M\ll_{D,\epsilon} L^{5/6-3\epsilon/2},
$$
using exponent $\epsilon/2$ there. With normalized norms
and expectations, [SIEVE (2)](SIEVE.md) and (5) imply
$$
           \left|\mathbb E\left[(W-V)|P|^2\right]\right|\ll \rho M H^{-c'}
$$
by bounding
the Fourier absolute sum of $|P|^2$ by $M\rho$.
For either weight $Z=W,V$,
$$
    \left|\sqrt{\mathbb E Z|f|^2}-\sqrt{\mathbb E Z|P|^2}\right|
           \le\sqrt{\|Z\|_\infty\delta\rho}
                  \ll\sqrt\rho\, L^{-1/12+\epsilon}
$$
by (2). Since $F\le1$ and $\rho\ge L^{-D}$, (5) gives
$\mathbb E VF=\rho+O_B(L^{-B})$ for every B. Comparing
the square roots with these three estimates gives
$\mathbb E WF=\rho(1+O_{\tau,D,\epsilon}(L^{-1/12+\epsilon}))$
and hence (1) by (3).

The prime-indicator form follows by omitting prime powers
as in PREFIX and replacing the log weight by $\log(A+N)$.
When $A>N$ the logs differ by $O(1)$, and for $A\le N$
discard $x<N L^{-D-4}$ at negligible required cost then
use a difference $O_D(\log L)$ in the logs. For the
conditional statement, apply (1) to E and every subevent
of mass at least $L^{-D-1}$, increasing D by one. For a
smaller subevent use its complement inside E. This gives
the uniform difference claimed for all conditional
probabilities.
