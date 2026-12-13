# Bounded clusters of consecutive primes inside each Collatz component

**PROPOSED written theorem.** Use the shortcut map $T(2v)=v$,
$T(2v+1)=3v+2$ on positive integers. A component consists of
starts whose orbits eventually meet, allowing different dates.
This note uses [TRANSFER](TRANSFER.md) with all its stated
dependencies, including ordinary component densities from
[APPLICATIONS](../slopes/APPLICATIONS.md). It uses classical
Maynard–Tao sieve results in [D. H. J. Polymath, *Variants
of the Selberg sieve, and bounded intervals containing many
primes*](https://arxiv.org/pdf/1407.4897v4) as specified below.
These are source inputs, without independent verification here.
No assumption on integer twin primes or on a conjectural
distribution of primes in progressions is used.

## 1. Result for a prescribed component

For every $m\ge1$ there is a constant $D_m$ **independent of
the component** with the following property. Fix any component C.
Then in every sufficiently large $[N,2N]$ there is an interval
of length $D_m$ all of whose integers are in C, containing at
least $m+1$ primes. In particular one obtains $m+1$ consecutive
primes in C of total span at most $D_m$. The same assertion
holds with any larger fixed length. For instance,
$$
                         D_1=52\,116                             \tag{1}
$$
is sufficient, and more generally one can take
$D_m\le \exp((4+o(1))m)$ as $m\to\infty$. The onset may
depend on C and m.

There is a quantitative lower count. For a fixed admissible
set $\mathcal H=\{h_1,\ldots,h_k\}\subset [0,D]$ satisfying
the criterion in §2,
$$
 \#\left\{\begin{array}{l}
  N\le n\le 2N-D,\quad [n,n+D]\cap\mathbb Z\subset C,\\
  \#\{i:n+h_i\text{ is prime}\}\ge m+1
 \end{array}\right\}\gg_{\mathcal H,C,D} N/(\log N)^k .            \tag{2}
$$
All $n+h_i$ may simultaneously be required to have no prime
factor below $N^a$ for some fixed $a>0$. One may prescribe
other components for $5n$, $7n$, $3N-n$ at the same time,
even for all the bounded translates on those arms. More
generally use any finite family of positive inputs on
$[N,2N]$ allowed by [TRANSFER §1](TRANSFER.md#1-a-transfer-test-for-general-sparse-measures)
together with n. The constant in (2) can then depend on that
family. A component may also be replaced by any mark taking
values in $\{0,1\}$ as there, provided its mean is positive.

In particular, one failure of positive Collatz would imply
bounded clusters of consecutive primes in that particular
failing component. For a converse target it suffices to find
an unbounded sequence of octaves in which every pair of
consecutive primes at distance at most (1) has at least one
member visiting one. This note does not prove that exclusion.

## 2. The criterion

The set $\mathcal H$ is admissible if for every prime p
it misses a residue class modulo p. For $\alpha>0$ use
the notation of Polymath §3 with the truncated simplex
$$
     \mathcal R_k^{[\alpha]}=
       \{t\in[0,\alpha]^k:\ \sum_i t_i\le1\}.
$$
For a real square-integrable function F supported there
write
$$
       I(F)=\int F^2,\qquad
       J_i(F)=\int\left(\int F\,dt_i\right)^2
                                     \prod_{j\ne i}dt_j,\qquad
       M_k^{[\alpha]}=
               \sup_{F\ne0}\frac{\sum_i J_i(F)}{I(F)}.
$$
All coordinates are nonnegative. The criterion for (2) is
$$
          \boxed{\displaystyle
           M_k^{[\alpha]}>(4+\alpha)m
                         \quad\text{for some }0<\alpha\le1.}       \tag{3}
$$
Thus already $M_k=M_k^{[1]}>5m$ suffices.

For (1) take $k=5511$, $\alpha=1$. Polymath Theorem 3.9(viii)
gives $M_{5511}>6$ and Theorem 3.3(viii) gives an admissible
tuple of diameter at most 52,116. These are the variational
and tuple size inputs alone. The Elliott–Halberstam
hypothesis used in a different application of those
numbers in Polymath Theorem 3.2(viii) is unnecessary here.

For the general asymptotic, one may use an elementary lower
bound in (3). For large k put $A=\log k-3\log\log k$ and
$B=(e^A-1)/A$, and on $[0,\infty)$ put
$g(u)=\mathbf1_{0\le u\le B}/(1+Au)$. Take
$F(t)=\prod_j g(kt_j)$ on $\sum_j t_j\le1$, zero outside.
It fits $\alpha=B/k=o(1)$. We have
$$
       \int g=1,\qquad I_0=\int g^2=(1-e^{-A})/A .
$$
Let $U_j$ be independent with density $g^2/I_0$. Their
mean is $1/(1-e^{-A})-1/A$ and their variance is at most
$B/(A^2 I_0)$. Consequently
$$
           \Pr\left\{\sum_{j<k} U_j\le k-B\right\}=1-o(1)
$$
by Chebyshev, since $B=o(k/A)$. Restricting the outer
integral in each $J_i$ to this favorable event gives
$$
         I(F)\le(I_0/k)^k,\qquad
         J_i(F)\ge(1-o(1))k^{-2}(I_0/k)^{k-1}.
$$
This proves $M_k^{[\alpha]}\ge(1-o(1))\log k$. Choose
$\log k=(4+o(1))m$ just large enough for (3), for example
by first taking $4+\epsilon$ and then a diagonal sequence.
An admissible tuple of diameter $O(k\log k)$ follows from
taking k primes larger than k, by the ordinary prime number
theorem. This proves the span assertion.

## 3. A positive test at the desired starts

Choose $r<1/(4+\alpha)$ and a test in (3) with
$r\sum_i J_i(F)>mI(F)$. Replacing $F(t)$ by $F(t/r)$
gives a function $G$ supported on $r\mathcal R_k^{[\alpha]}$
with $\sum_i J_i(G)>m I(G)$. Choose $\theta>2r$ and
$\sigma>r\alpha$ with $2\theta+\sigma<1$. By approximation
we may take
$$
           G(t)=\sum_j c_j\prod_i g_{ji}(t_i)
$$
for finitely many smooth real factors with support upper
endpoints $s_{ji}<\sigma$, $\sum_i s_{ji}<\theta/2$.
Indeed approximate in $L^2$ by grid box averages on a sufficiently
fine mesh, then smooth the indicators with sufficiently small
support enlargement. The strict margins give the two support
bounds, and the functionals are continuous on the common
bounded box by Cauchy–Schwarz.

Use [TRANSFER §3](TRANSFER.md#3-smooth-selberg-weights-meet-this-test)
with $F_{ji}(u)=\int_u^\infty g_{ji}(t)\,dt$ and
$$
       w(n)=(\log N)^k\nu_N(n)\,\mathbf1_{(P(n),W_0)=1},
                \qquad N\le n\le2N,
$$
where $\nu_N$ is the squared smooth divisor sum there.
Let $l_p$ count the occupied classes of $\mathcal H$ modulo p.
The singular series
$$
       \mathfrak S=\prod_p(1-l_p/p)(1-1/p)^{-k}
$$
is positive since the tuple is admissible and $l_p=k$ for
all sufficiently large p. We use
$$
   N^{-1}\sum w(n)\ \longrightarrow\ \mathfrak S I(G),
   \qquad
   N^{-1}\sum w(n)\,\mathbf1_{n+h_i\ \mathrm{prime}}
                      \ \longrightarrow\ \mathfrak S J_i(G).       \tag{4}
$$
To check the constants, expand the square and apply Polymath
Theorems 3.6(i) and 3.5(i), the latter with distribution
level below $1/2$ by the Bombieri–Vinogradov theorem
(Polymath Theorem 2.3). All support sums in those results
are below $\theta<1/2$. In each allowed class modulo
$W_0$ the main factors before multiplication by $(\log N)^k$
are
$$
       \frac N{W_0}B^{-k},\qquad
       \frac{N}{\phi(W_0)\log N} B^{1-k},
                 \qquad B=\frac{\phi(W_0)}{W_0}\log N .
$$
The prime estimate there uses $\log(n+h_i)$ on primes, with
ratio to $\log N$ tending uniformly to one. Both expressions
are equal. The derivative integrals give $I(G)$ by
$F'_{ji}=-g_{ji}$, and $J_i(G)$ on the prime term by using
$F_{ji}(0)=\int g_{ji}$ in the tested coordinate.
Sum the uniform asymptotics over the
$W_0\prod_{p\mid W_0}(1-l_p/p)$ allowed classes to get (4).

Let E be the prescribed component and block event in (2),
including any extra arms as in §1. Its product of arm
densities $d>0$ is positive by the density input. By (4)
and TRANSFER (2) with its block assertion,
$$
 N^{-1}\sum_n w(n)\mathbf1_E(n)
          \left(\sum_i\mathbf1_{n+h_i\ \mathrm{prime}}-m\right)
       \longrightarrow d\,\mathfrak S
                \left(\sum_i J_i(G)-m I(G)\right)>0.               \tag{5}
$$
We can discard $n>2N-D$ at cost $o(1)$ by the elementary
divisor bound. By [LOCAL (6)](LOCAL.md#3-discarding-small-factors)
we can also discard all n for which $P(n)$ has a prime
factor below $N^a$, with a sufficiently small fixed $a>0$,
and still have a positive lower limit. On the remaining
set all $n+h_i$ have $O_a(1)$ prime factors, so $w(n)\ll_a
(\log N)^k$. Keeping only positive summands now proves (2).

This argument requires only one prime indicator in any
single asymptotic sum. It supplies no lower bound for the
pair at one specified nonzero separation.

## 4. A larger interval with a common trajectory

One may add to (2) the requirement that **all** starts within
$\lfloor\exp(c\sqrt{\log N})\rfloor$ of n agree at date
$\lfloor(\log_2 N)/4\rfloor$ in both state and odd count.
This includes every prime in that neighborhood. In particular
every integer there lies in the prescribed component. The larger
simultaneous family of dyadic and ternary intervals in
[TRANSFER §4](TRANSFER.md#4-whole-intervals-at-once)
can be imposed as well, including at the other prescribed arms.
Here $c>0$ may depend on the mark choices, densities and sieve
data. To see this, discard the bad sets in TRANSFER (5) in
the weighted estimate with a positive lower limit after (5)
above, choosing c small enough that the limit inferior remains
positive. The pointwise bound on the remaining weights gives
the same order of lower bound for the count.
