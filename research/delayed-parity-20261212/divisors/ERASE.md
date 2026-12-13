# Erasing a single prime factor hides a terminal event

**PROPOSED written theorem.** Take N consecutive integers
$I=[A,A+N)$ with $N=2^L$ and $1\le A\le C N$. Let
$T(2v)=v,\ T(2v+1)=3v+2$ and $Q_n(x)$ count odd departures
in n shortcut steps. For any
$$
 n\ge J_*=\left\lfloor
              \frac{L-40\sqrt L\log_2 L}{1-(\log_2 3)/2}\right\rfloor,
 \qquad F(x)=G(Q_n(x),T^n x),\qquad
 0\le G\le1,\qquad \rho=\mathbb E_{x\in I} F(x)\ge L^{-D},
$$
let $\nu(x)=F(x)/(N\rho)$. Thus any terminal event of at
least this probability may be conditioned upon. Let U be
uniform on I.

List the prime factors of x with multiplicity in decreasing
order $p_1(x),p_2(x),\dots$, using zeros after exhaustion.
Put $p_0(x)=\infty$, and $m_k(x)=x/p_k(x)$ for $k\ge1$,
with $m_k=0$ on exhaustion. The observation is
$$
                   Z_{k,q}(x)=(m_k(x),\,p_k(x)\bmod q).
$$
It reveals **the entire factorization except for one prime**,
and even a residue of that prime. For each fixed $k\ge1$
and $K>0$, uniformly for $1\le q\le L^K$,
$$
 \boxed{\displaystyle
 d_{\rm TV}\!\left(\mathcal L_\nu(Z_{k,q}),
                        \mathcal L(Z_{k,q}(U))\right)
                  \ll_{C,D,k,K,\epsilon} L^{-1/8+\epsilon}.}      \tag{1}
$$
In particular one may erase just the largest prime.
Also for any $\epsilon>0$, uniformly for
$1\le k\le(1/2-\epsilon)\log L$, the distance tends to
zero. All logs without a base are natural. Total variation
is the supremum over events.

The result applies to **first hits** at a fixed pair of
clocks in [HITS](HITS.md), including y equal to one,
on using the enclosing interval there for U. See
[DIVISION](DIVISION.md) for an equivalent signed counting
calculation, a result with much larger moduli on average,
and applications. No hypothesis about convergence of
Collatz or a parity conjecture for primes is used.

**Inputs.** We use [SPARSE](SPARSE.md), [PREFIX](PREFIX.md)
and their dependencies. For the short-interval arithmetic
we use the same quotes of Timofeev and Guth–Maynard as
[SHORTBV](SHORTBV.md), needing only the small-modulus
case. In (1) with $q=1$ only the latter is needed.
The basic idea is to allow *arbitrary coefficients on the
cofactor*, treating the erased prime as a free second
variable. An ordering condition on that prime is an
interval at each fixed cofactor. The transition endpoints
in those intervals require separate control.

## 1. The counting assertion

Let $0<a<1/2$ be fixed. Put
$$
      r=L^{-a},\qquad
      \mathcal M=[N^r,N^{1-r}]\cap\mathbb Z,\qquad
      c_a=\min(1/8,(1/2-a)/2).
$$
Then **uniformly over all $k\ge1$**, even before
truncating the rank in (1), we have
$$
 \boxed{\displaystyle
 \sum_{m\in\mathcal M}\ \sum_{b\bmod q}
 \left|\Pr_\nu\{Z_{k,q}=(m,b)\}
  -\frac{\mathbf1_{(b,q)=1}
              \mathbf1_{p_k(m)\le N/m\le p_{k-1}(m)}}
             {\varphi(q)\,m\log(N/m)}\right|
           \ll_{C,D,K,a,\epsilon} L^{-c_a+\epsilon}.}             \tag{2}
$$
As usual the unique class modulo 1 is reduced.
For any coefficients $|z_{m,b}|\le1$, define
$$
 B(x)=\sum_{\substack{mp=x,\ m\in\mathcal M\\p\text{ prime}\\
             p_k(m)\le p\le p_{k-1}(m)}} z_{m,p\bmod q}.
$$
There is at most one term. Inserting a prime into a
sorted list occupies rank k precisely under the indicated
weak inequalities, including ties. A prime of multiplicity
greater than one is counted just once in this sum, which
is over distinct pairs of integers. Thus $|B|\le1$ and
it suffices to evaluate $\mathbb E_\nu B$ uniformly. We
may impose $p\ge N^{r/2}$ henceforth since the removed
terms have $x\le N^{1-r/2}$ and cost at most
$L^D N^{-r/2}$. Denote the sum of the proposed main terms
in (2) against the coefficients by M.

## 2. Smoothing and the middle frequencies

Use $0<\epsilon<c_a/2$ by decreasing it if necessary.
Put
$$
     H=\lfloor\exp(L^{3/4})\rfloor,\qquad
     J=\lfloor N^{1-r/8}\rfloor.
$$
Let W be B averaged over H backward shifts and V be W
averaged again over J backward shifts, cyclically on I.
Then
$$
                 |\mathbb E_\nu B-\mathbb E_\nu W|
                         \ll_{D,\epsilon}L^{-1/8+\epsilon/2}.     \tag{3}
$$
Indeed for a shift $0<v<H$ the change in F is bounded by
$$
          (F(x)+F(x+v))A_v(x,l),\qquad l=\lfloor L^{1-\epsilon}\rfloor,
$$
off the cyclic boundary. Here $A_v$ is failure of
equal-grade fusion at date l. As in [PRIMES §1](PRIMES.md)
use also $A_{-v}(x+v,l)$. Each failure on its own start
costs $O(\sqrt{\log(2H)/l})$ in normalized expectation
under $\nu$, by the relative upper bound of PREFIX §2
on the binary classes with count deviation at most
$\sqrt l\log L$. The rest have negligible probability
by the binomial tail even after division by $\rho$.
This uses SPARSE (3) under the unweighted law. Boundary
cost is $O(H L^D/N)$. This proves (3).

Write $\lambda=\min(3/4,1-a)=1/2+2c_a$. With normalized
Fourier coefficients on I we claim for some $c_0>0$
$$
          \|\widehat{W-V}\|_\infty
                               \ll \exp(-c_0 L^\lambda).          \tag{4}
$$
For centered frequencies $\beta$ with
$|\beta|<N^{-1+r/16}$ use the second averaging
multiplier minus one, of size $O(N^{-r/16})$ there.
For $|\beta|>H^{-1/2}$ the first multiplier is
$O(H^{-1/2})$. For the intervening frequencies choose
a reduced fraction $b'/d$ by Dirichlet approximation
with
$$
 |\beta-b'/d|\le\frac{1}{d\lfloor N^{1-r/32}\rfloor},
                       \qquad d\le N^{1-r/32}.
$$
The numerator cannot be zero by the lower cutoff for
$|\beta|$, hence $d\gg H^{1/2}$.

To bound $\widehat B$, first sum separately for each of
the q residues of p. On dyadic ranges
$m\asymp M_0$, $p\asymp P$ with $M_0 P\ll_C N$ we have
$M_0,P\ll_C N^{1-r/2}$. At each m the restrictions on p,
other than primality and residue, give an interval.
Decompose it into disjoint dyadic blocks, at most two at
each level. At one level and one residue, apply Cauchy in
the joint index of m and the block it uses. The squared
size of the unnormalized sum is bounded by
$$
 \ll M_0 \sum_{\mathcal B}\sum_{m\asymp M_0}
        \left|\sum_{p\in\mathcal B} b_p e(\beta m p)\right|^2,
$$
with $\mathcal B$ over all blocks at that level inside
the dyadic p range, $|b_p|\le1$ and $e(t)=\exp(2\pi i t)$.
We enlarged the nonnegative squared sum to all m in the
dyadic range. Each pair of p indices belongs to at most
one such block. Expand, use a geometric sum in m and
group differences of p in blocks of $\lfloor d/4\rfloor$
consecutive integers. As in PRIMES §2 the phases in each
difference block are $1/(2d)$ separated, so the bound is
$$
         \ll M_0 P (1+P/d)(M_0+d\log(2d)).
$$
Dividing by $N^2$ gives
$O_C(L((M_0+P+d)/N+1/d))$. Summing all levels, ranges
and residues after taking square roots costs at most a
fixed power of L and proves (4). In fact the calculation
allows $q\le\exp(c_1 L^\lambda)$ for small enough fixed
$c_1>0$.

Apply SPARSE to $f=\sqrt F$ with exponent $\epsilon/2$
and error parameter $\delta=L^{-2c_a+2\epsilon}$. As in
[SIEVE (2)](SIEVE.md) there is a projection P with
$$
  \big\||f|^2-|P|^2\big\|_1\le 2\rho\sqrt\delta,\qquad
  \big\|\widehat{|P|^2}\big\|_1
                 \le\rho\exp\!\left(O_{D,\epsilon}
                               (L^{\lambda-3\epsilon/2})\right).
$$
The first norm uses normalized counting, the second is
a sum. Since $|W|,|V|\le1$, these estimates and (4) give
$$
                 |\mathbb E_\nu W-\mathbb E_\nu V|
                                \ll_{D,\epsilon} L^{-c_a+\epsilon}.\tag{5}
$$

## 3. The main term and primes near a change of rank

The quantity V is an average of J-point means of B.
Discard starts within $2(J+H)$ of the interval ends or
below $2N/L^{D+5}$. Their $\nu$ mass is $O(L^{-5})$
and $|M|\ll\log L$ by summing $1/(m\log(N/m))$.
For the rest each J-point mean is over integers in
an interval $[z,z+J)$ with $N/L^{D+5}\le z\ll_C N$.
At fixed m, ignoring the rank restriction for a moment,
the prime variable lies in
$$
             z/m\le p<(z+J)/m,\qquad Y=J/m,\quad X=N/m .
$$
Here $X\ge N^r$, $Y\gg X^{7/8}$,
$Y\ll X N^{-r/8}$ and $X L^{-D-5}\le z/m\ll_C X$.
In particular the extra restriction $p\ge N^{r/2}$ holds.

For each fixed A' the sum of the absolute count errors
over all classes modulo q is
$$
 \sum_{b\bmod q}\left|
     \#\{p\in[z/m,(z+J)/m):p=b\bmod q\}
          -\frac{Y\,\mathbf1_{(b,q)=1}}{\varphi(q)\log(z/m)}\right|
                              \ll_{A',K,D,a,C} Y L^{-A'}.         \tag{6}
$$
Indeed the total prime count has the indicated logarithmic
main term by [Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2)
applied on pieces of length $\lfloor X^{3/4}\rfloor$,
discarding a power-smaller last remainder. The log variation
costs negligibly and $\log X\ge r\log N$. For the class
discrepancy from this total divided by $\varphi(q)$, apply
Timofeev in [Maynard (6.28)](https://arxiv.org/pdf/1405.2593v2)
to this entire interval. Its length is between
$(z/m)^{0.8}$ and $z/m$ for large N, and $q\le L^K$.
Increase the saving exponent there to pay for q and
for $\log(z/m)\gg L^{1-a}$. Nonunits do not occur.
This proves (6), including negligible endpoint roundings.

The condition on p in §1 agrees throughout this interval
with its test at $X=N/m$ unless some prime divisor h of m
satisfies
$$
                  N/L^{D+5}\le m h\le C' N
$$
with $C'$ sufficiently large in terms of C. This includes
all possible boundary ties. These exceptional m have
total density
$$
 \begin{split}
 \sum_{m\text{ exceptional}}\frac1{m\log(N/m)}
     &\ll\sum_{h\ge N^{r/2}\ \text{prime}}
           \frac1{h\log h}
          \sum_{N/(h^2 L^{D+5})\le v\le C'N/h^2}\frac1v\\
     &\ll_{C,D} \frac{\log L}{r L}.
 \end{split}                                                       \tag{7}
$$
Indeed $m=h v$, $\log h\asymp\log(N/m)$ on this range,
and the reciprocal prime sum follows by Chebyshev and
partial summation. Bound the actual contribution of
these m by (6) without the rank test. Elsewhere apply
(6) directly. Replacing $\log(z/m)$ by $\log(N/m)$
costs relative $O_{C,D}(\log L/(rL))$ per m. The signed
error after division by J and summation is therefore
$O_{C,D,K,a}((\log L)^2/(rL))$. Together with (3)–(5)
this proves (2) by choosing signs in the sum over m,b.

## 4. No lost mass for the first ranks

Apply (2) also to U. It suffices to show that
$\Pr(m_k(U)\notin\mathcal M)$ is small. Indeed the
$\nu$ probability outside the range then differs from it
by at most the sum of the two errors.

If $0<m_k(U)<N^r$ its probability is $O_C(r)$ by
$\sum_{m<N^r}\pi((C+1)N/m)/N\ll_C r$.
If $m_k(U)>N^{1-r}$ or vanishes, then
$p_k(U)\le (C+1)N^r<N^{2r}$. Bound this by the event
that at most $k-1$ prime factors with multiplicities
occur in
$$
                         N^{2r}\le p\le N^{1/(16k)} .
$$
Here take $1\le k\le\log L$, so the interval is
nonempty for large L. Write d for the product of
these factors. Then $d\le N^{1/16}$ and $U/d$ is
free of primes in the displayed range. By the same
Selberg bound as [FACTORS §1](FACTORS.md) the count
of such U for each d is
$$
                             \ll_C \frac{N}{d}\, k r .            \tag{8}
$$
To verify uniformity, sieve the quotient in its interval
of length $N/d$, using divisors up to $N^{1/4}$.
The full Euler product for G there has size
$\asymp1/(k r)$ by Mertens, and at most half is lost
by truncation by the expected log bound
$\sum_{p\le N^{1/(16k)}}(\log p)/p\le(1/16+o(1))\log N$.
The weights are at most two in magnitude since all primes
are at least $N^{2r}$. The total count error is at most
$4N^{1/2}$ by rounding once for each pair of divisors,
absorbed in (8).

Write $S=\sum 1/p=\log(1/(32kr))+o(1)$ on the displayed
range. For any $0<z\le1$ the sum of $1/d$ for these
products of at most $k-1$ primes is at most
$$
       z^{-(k-1)}\prod_p(1-z/p)^{-1}
                          \ll z^{-(k-1)}e^{z S}.
$$
For fixed k take $z=1/S$ when S is large. Thus the
probability outside $\mathcal M$ is
$O_{C,k,a}(r(1+\log L)^{k-1})$. Choosing $a=1/4$
in (2) gives (1). For $k\le(1/2-\epsilon)\log L$
choose $a=1/2-\epsilon/2$ for $0<\epsilon<1/2$.
Now $k\le(1-\delta)S$ for some fixed $\delta>0$.
Taking $z<1$ sufficiently close to one gives a bound
$O(\exp(-c_\delta S))$ after multiplying by $kr$,
since $z-1-(1-\delta)\log z<0$. This proves the
uniform convergence claim by (2) with sufficiently small
error exponent there.
