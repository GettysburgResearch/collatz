# A local upper bound for smooth Selberg weights on translates

**PROPOSED written estimate.** All variables here are ordinary
integers. The point is uniform domination of two quite different
samples, short intervals of length $N^\eta$ for arbitrarily small
fixed $\eta>0$, and progressions of length $N^{3/4}$ with dyadic
spacing. It is important not to pay a power of $\log N$ in this
comparison.

Fix distinct integers $h_1,\dots,h_k$. For $F$ a fixed smooth
compactly supported function on $[0,\infty)$ put
$$
       \lambda_F(m)=\sum_{d\mid m}\mu(d)F(\log d/\log N),
$$
where $\mu$ is Möbius. Write $L=\log N$. For fixed smooth functions
$F_i$ define
$$
       w(n)=\prod_{i=1}^k|\lambda_{F_i}(n+h_i)|^2 .
$$
For any fixed $\eta>0$ and $0<c<C$, on every progression
$\mathcal P$ in $[cN,CN]$ of length $Y\ge N^\eta$ and spacing a
nonnegative integral power of two,
$$
                \boxed{\displaystyle
                    \sum_{n\in\mathcal P} w(n)\ll_\eta
                                     \frac Y{L^k}.}                \tag{1}
$$
Constants may depend on all fixed data. This applies to any
fixed finite combination of the products inside the square by
Cauchy–Schwarz and also to any restriction by indicators,
including prime indicators. Spacing 1 is allowed.

We give the proof for completeness. Compare
[Polymath, Proposition 4.2](https://arxiv.org/pdf/1407.4897v4)
for related global bounds. The proof here works at all fixed
positive length exponents by using a small divisor of the product
of the translates. We use only elementary divisor estimates,
Fourier inversion and the standard Mertens bound
$\prod_{p\le z}(1-1/p)\asymp1/\log(2z)$ for $z\ge1$.
For instance the lower estimate on this product follows by
comparison with $\zeta(1+1/\log z)$ and the Chebyshev bound,
as in [PRIME_INPUTS §1](../slopes/PRIME_INPUTS.md#1-divisors-and-progression-upper-bounds).
The upper estimate follows by counting the harmonic sum to z.

## 1. A uniform upper sieve

Let $P(n)=\prod_i(n+h_i)$, and ignore a fixed finite initial
set of primes $p\le p_0$ including 2 so that each remaining
prime has exactly k distinct roots of P and $p>2k$. Take
any subset S of the remaining primes up to
$z\le N^\delta$, with $\delta>0$ sufficiently small depending
only on k and $\eta$. In a progression of length $V\ge N^{\eta/2}$
whose spacing is coprime to S, the number avoiding all the
roots at primes in S is
$$
                         \ll V\prod_{p\in S}(1-k/p).              \tag{2}
$$
Use squarefree divisors supported on S, with
$g(d)=\prod_{p\mid d}k/p$ and $u(d)=\prod_{p\mid d}k/(p-k)$.
Take $D=V^{1/20}$ and $G=\sum_{r\le D}u(r)$ over those divisors.
Put
$$
             y_r=\mu(r)u(r)/G,\qquad
       z_d=g(d)^{-1}\sum_{r\le D:\ d\mid r}\mu(r/d)y_r .
$$
These are coefficients indexed by our divisors up to D.
Then $z_1=1$, $|z_d|\le d$ and
$\sum_{r\mid d,\ d\le D}g(d)z_d=y_r$, summing in d.
Majorize the indicator by $(\sum_{d\mid P(n)} z_d)^2$.
Counting roots by the Chinese remainder theorem gives a
main term
$$
 V\sum_{d,e}z_d z_e g([d,e])=V\sum_r y_r^2/u(r)=V/G.
$$
Here $1/g((d,e))=\sum_{r\mid(d,e)}1/u(r)$. Rounding the
progression costs $O(D^6)$ since $[d,e]\le D^2$.

In the product measure on divisors with masses proportional
to $u(r)$ without truncation, the mean log divisor is
$\sum_{p\in S} k\log p/p\ll k\log(2z)$ by Chebyshev's bound.
Take $\delta$ small enough that this is at most
$\tfrac12\log D$ for large N. Markov's inequality gives
$G\ge\tfrac12\prod_{p\in S}(1-k/p)^{-1}$, and the error
is absorbed using the Mertens bound. This proves (2).

## 2. Small and large prime factors in one interval

Extend each $F_i$ smoothly with compact support to the real
line, and use Fourier inversion, written with $e^{itu}$ as
the kernel and with constants in the transform. Each
$\lambda_{F_i}(m)$ is the integral against a rapidly decreasing
function of t of
$$
                \prod_{p\mid m}(1-e^{it\log p/L}).
$$
By Cauchy–Schwarz with the absolute transform as weight, it
suffices to average the products of the squares of these Euler
factors and then integrate over all $t_i$. Put
$T=1+\max_i|t_i|$. Up to a constant from $p\le p_0$, an upper
bound for the product is
$$
           \prod_{\substack{p\mid P(n)\\p>p_0}}
                        \min(4,T^2\log^2 p/L^2).                  \tag{3}
$$
Take $z=N^{\delta/T}$ with $\delta<1$ as in (2).
For $p_0<p\le z$ put $u_p=T^2\log^2 p/L^2$. Select each
such p independently into S with probability $1-u_p$.
Then the expected indicator of avoiding the roots at S
is precisely the portion of (3) from these primes.

For $p>\max(p_0,z)$ bound the contribution of each factor
by 4. If there are r distinct such prime factors of $P(n)$,
there are constants $C_1,C_2$ depending only on k and $\eta$
with
$$
       4^r\le C_1
         \sum_{\substack{d\mid P(n),\ d\le N^{\eta/4}\\
                    d\ \mathrm{squarefree}\\
                    p\mid d\ \Rightarrow\ p>\max(p_0,z)}}
                                    C_2^{\omega(d)}.               \tag{4}
$$
Indeed $\log P(n)\le 2kL$ for large N. The product of the
smallest $\lfloor\eta r/(8k)\rfloor$ of the r primes lies
in the sum, taking $0<\eta\le1$ without loss. A large enough
$C_2$ accounts for (4), with the constant covering rounding.

Fix S in this experiment. At each d in (4) we can impose
$d\mid P(n)$ by using $k^{\omega(d)}$ residue classes in
$\mathcal P$. Each has length at most $2Y/d$ and at least
$N^{\eta/2}$ for large N, with new spacing still coprime to S.
Apply (2) there, sum over d and then take expectation over S.
The mean of (3) on $\mathcal P$ is therefore at most a constant
times
$$
   \prod_{p_0<p\le z}(1-(1-u_p)k/p)
       \prod_{\max(p_0,z)<p\le N} (1+k C_2/p).                    \tag{5}
$$
The second product is $\ll_\eta (1+T)^{O_{k,\eta}(1)}$
by Mertens. The first is $\ll (\log(2z))^{-k}\ll(T/L)^k$.
Indeed $\sum_{p\le z}u_p/p\ll 1$ with $u_p=T^2\log^2p/L^2$,
by the log-weighted Chebyshev bound, interpreting an empty
sum as zero. The transforms have finite moments of all orders,
so integrating gives (1).

One cannot infer independence from just these upper bounds.
Their use is to thicken a sparse input by $N^\eta$ without
changing its Collatz marks very often, then to dominate the
thickened sample pointwise. The separate oscillation estimate
controls the distribution of the arithmetic weight across the
orbit calculation.

## 3. Discarding small factors

On $[N,2N]$ one may additionally discard all n with
$P(n)$ divisible by a prime at most $N^a$, at cost
$$
          \sum_{\substack{N\le n\le2N\\
                          p\mid P(n)\ \text{for some }p\le N^a}}
                  w(n)\ll a^2 N/L^k,\qquad 0<a<1/10,              \tag{6}
$$
where p in the condition denotes a prime. The implied constant
is independent of a. Indeed, fix the offending p and one
translate divisible by p. In the integral proof bound the
corresponding factor by $T^2\log^2 p/L^2$ and the other
factors for that p by 4. Omit p entirely in (3)–(5), losing
at most a fixed factor in (5), and work on this progression
of spacing p. All remaining primes considered in the sieve
and divisor argument are coprime to the spacing. The proof
of (1) thus works with $\eta=1/2$ and an extra
$T^2\log^2 p/L^2$ inside the integral.
The result for this p is $\ll N\log^2 p/(p L^{k+2})$.
Sum by Chebyshev's bound to obtain (6).

Also (1) holds with each squared absolute value replaced
by its fourth power. Use Hölder on the transforms,
replace the square by a fourth power in (3), take a larger
$C_2$ in (4) for the bound 16, and use
$\sum_{p\le z}(T\log p/L)^4/p\ll1$ in (5). These estimates
apply as well to finite linear combinations inside the
absolute value, with constants depending on the combination.
