# Differential independence of the ordinary orbit Dirichlet series

**Explore · PROPOSED.** The single-orbit assertion is unconditional. A joint version uses separated dilations, including one choice conditional on the OpenAI [Schanuel preprint][sc]. We combine the differentiated polynomial argument of [MovingPoles §2](../MovingPoles.md) with a strict inequality from the forward affine corrections in [Boundary §1](../Boundary.md). The rows here are entire exponential functions. There are no moving poles to use.

## 1. Statement

Take $T(2v)=v$, $T(2v+1)=3v+2$ on positive integers. Put
$$
         X_n=T^n(x),\qquad F_x(t,s)=\sum_{n\ge0}t^n X_n^{-s}.
$$
This is analytic near $(0,0)$ by the elementary exponential bound on $X_n$. Interpret identities formally in $\mathbb C((s))((t))$. We allow the coefficient field $\mathcal K=\mathbb C((s))(t)$, including arbitrary formal Laurent series in the exponent variable.

**Mellin test.** All the functions
$$
                \partial_t^a\partial_s^b F_x(t,s),\qquad a,b\ge0,
$$
are algebraically independent over $\mathcal K$ if and only if the ordinary launch $x$ escapes. If it repeats, $F_x$ itself belongs to $\mathcal K$ by summing a geometric series. The test includes eventual entry to any cycle.

More generally take a finite list of launches $x_j$, allowing repetitions. For positive real $\lambda_j$ assume
$$
  \sum_j\lambda_j\log r_j=0,\qquad r_j\in\mathbb Q_{>0}
             \quad\Longrightarrow\quad r_j=1\ \text{for every }j.      \tag{1}
$$
All mixed derivatives, including order zero, of the functions $F_{x_j}(t,\lambda_j s)$ are jointly algebraically independent over $\mathcal K$ exactly when **every** listed launch escapes. For one launch (1) holds automatically. For several launches (1) holds off a countable union of proper hyperplanes. Under [Schanuel][sc] one explicit choice is $\lambda_j=\pi^j$ for distinct nonnegative integers $j$, since the preprint gives algebraic independence of $\pi$ and all real logarithms of primes. Expanding $\log r_j$ by prime factorization gives (1) by distinct monomials.

This does not settle joint independence at the same dilation for several different escaping components. Nor do we have an independent differential equation forcing repetition. The assertion for all the derivatives uses the variable $s$ and does not assert differential transcendence at an individual specialization.

## 2. A strict product constraint

Suppose every listed launch escapes and write $X_{j,n}=T^n(x_j)$. For one arm suppress $j$, write $e_n=X_n\bmod 2$, $Q_n=\sum_{r<n}e_r$ and use
$$
 C_n=\prod_{r\ge n}\left(1+\frac{e_r}{3X_r}\right),\qquad
        X_n=A\,2^{-n}3^{Q_n}/C_n,\qquad A=x C_0 .
$$
The reciprocal sum on a simple path converges by the parity count in [Boundary §1](../Boundary.md). Thus $C_n\downarrow1$, with $C_n>1$ at every date because there are infinitely many odds. At an odd departure $C_{n+1}<C_n$.

Fix a target arm $i$ and constants $u,w>0$, a finite list of arm indices $j_1,\ldots,j_d$ and an integer $h$. Consider at odd departures $X_{i,n}$ identities
$$
         u X_{i,n}^{\lambda_i}
              =w\prod_{\ell=1}^d X_{j_\ell,k_\ell}^{\lambda_{j_\ell}},
         \qquad \sum_\ell k_\ell=n+h,\qquad k_\ell\ge0 .             \tag{2}
$$
For all sufficiently large such $n$ there must be a unique index $k>3n/4$. It must use arm $i$, satisfy $k\le n$, and have only even departures on that arm from $k$ through $n-1$. In particular when $k<n$ the multiplier of $X_{i,k}^{\lambda_i}$ on the right is $u\,2^{-\lambda_i(n-k)}<u$.

Indeed, if exceptions occurred along a sequence, pass to a subsequence on which each index is fixed or tends to infinity. There is at least one diverging index. Divide the multiplicative equality at two dates and use (1). On every arm other than $i$, the product of its states must stay constant. Since all states tend to infinity, only arm $i$ can have diverging indices. Absorb the fixed factors and take the positive $\lambda_i$-th root to obtain, on this single arm,
$$
       X_n=c\prod_{\ell=1}^p X_{k_\ell},\qquad
       \sum_{\ell=1}^p k_\ell=n+h',\qquad k_\ell\to\infty ,
$$
with fixed positive $c$ and fixed integer $h'$. Substitution shows that $\prod_\ell C_{k_\ell}/C_n$ lies in a fixed positive constant times $3^\mathbb Z$. Its limit is one, so it is **exactly one** eventually. For $p\ge2$ every $k_\ell<n$ eventually, and the product is at least $C_n^p>C_n$. For $p=1$, $k_1>n$ is impossible because of the odd departure at $n$. Equality of the corrections now forces only halvings up to $n$. This proves the constraint.

## 3. Isolating a single exponential

Write $F_j=F_{x_j}(t,\lambda_j s)$ and assume a polynomial relation over $\mathcal K$ among a finite list of derivatives. One exists with coefficients polynomial in $t$ and exponential polynomials in $s$, that is, finite sums of $P(s)u^{-s}$ with $P$ polynomial and $u>0$. Indeed, clear denominators in $t$ and take a basis of the finite list of Laurent coefficients in $s$ over the field generated by $\mathbb C(s)$ and all $u^{-s}$. At each power of $t$ the evaluated monomials have coefficients in that field. Thus the relation vanishes separately on each basis element. Take a nonzero one and clear the remaining denominators. Exponential polynomials have unique coefficients for distinct bases. For example an identity of formal series gives an entire identity, and as $s\to+\infty$ the smallest base dominates after division by its exponential.

Take such a relation $P$ of minimal total degree in the derivative variables. Write $B_{j,a,b}$ for the evaluation of its formal polynomial derivative with respect to the variable representing $\partial_t^a\partial_s^b F_j$. These are nonzero for used variables by minimality. Choose a participating arm $i$. Across **all** coefficients in $t$ of all $B_{i,a,b}$, choose the smallest base $u$ with a nonzero polynomial coefficient. This minimum exists. All bases are products of one of finitely many constants with boundedly many factors $X_{j,k}^{\lambda_j}$, in the sense that the number of factors is bounded and their exponents are the fixed positive $\lambda_j$. Only finitely many such products are below any bound.

Choose an integer $\nu$ such that some
$$
              B^*_{a,b}(s)=[t^{a+\nu}u^{-s}]B_{i,a,b}
$$
is nonzero, taking negative $t$-indices as zero. Define the nonzero polynomial
$$
       D(N,V,s)=\sum_{a,b}B^*_{a,b}(s)
                         N^{\underline a}(-\lambda_i V)^b,        \tag{3}
$$
where $N^{\underline a}$ is the falling factorial. Nonvanishing follows by independence of these polynomials at fixed $b$.

In the evaluated relation take the coefficient at $t^{n+\nu}$ and base $u X_{i,n}^{\lambda_i}$ for large $n$ with $X_{i,n}$ odd. Each raw product in that coefficient satisfies (2), since a derivative of order $a$ in $t$ contributes the time $k-a$ instead of $k$. There are only finitely many choices of the fixed data in (2). Group by its unique large factor, of index $k>3n/4$, arm $i$ and derivative orders $(a,b)$. After removing that factor the sum of the remaining products is exactly the coefficient of $B_{i,a,b}$ at
$$
      t^{n+\nu-k+a},\qquad
       \text{base }u(X_{i,n}/X_{i,k})^{\lambda_i}.
$$
The polynomial derivative counts each possible placement, and no product has two eligible large factors. Thus all groups with $k<n$ vanish by the minimality of $u$. No $k>n$ is possible. At $k=n$ the contribution of the removed factor is $n^{\underline a}(-\lambda_i\log X_{i,n})^b$ times its time and exponential factors. Consequently
$$
                   D(n,\log X_{i,n},s)=0                         \tag{4}
$$
identically in $s$ at every sufficiently large odd departure.

## 4. Algebraic growth cannot follow the odd departures

Take a nonzero coefficient $P_0(N,V)$ of (3) in $s$. Write $X_n=X_{i,n}$ here. We would have $P_0(n,\log X_n)=0$ at all sufficiently large odd departures. It must have positive degree in $V$. There are infinitely many pairs of odd departures a bounded positive distance apart, since the affine formula in §2 and $X_n\ge1$ give $Q_n\ge n/\log_2 3-O(1)$. Pass to infinitely many with identical positive spacing $r$ and identical branch, so
$$
                        X_{n+r}=\alpha X_n+\beta
$$
with fixed positive $\alpha,\beta$. Positivity of $\beta$ uses the initial odd departure.

The nonzero number
$$
       W_n=\log X_{n+r}-\log X_n-\log\alpha
                           =\log(1+\beta/(\alpha X_n))
$$
is a root in $W$ of the polynomial
$$
     R(N,W)=\operatorname{Res}_V
       \big(P_0(N,V),P_0(N+r,V+\log\alpha+W)\big)
$$
at $N=n$. This polynomial is nonzero. Over $\mathbb C(N)$ a root of the first polynomial cannot be a root of the second for indeterminate $W$, since the latter retains its nonzero leading coefficient in $W$. Remove the largest common power of $W$ from $R$. Its remaining constant term in $W$ is a nonzero polynomial in $N$, hence bounded away from zero at all sufficiently large integers. The other coefficients have polynomial growth there. Since $0<W_n\ll 1/X_n$, this forces $W_n\gg n^{-C}$ and $X_n\ll n^C$ on the selected pairs for some fixed $C$.

This treats even arbitrarily slow escape. Now $\log X_n\to\infty$ while $\log X_n=O(\log n)$ on these pairs. Divide $P_0(n,\log X_n)$ by its highest power of $n$. Its leading coefficient evaluated at $\log X_n$ stays bounded away from zero, whereas every lower term tends to zero. This contradicts (4), proving the result.

[sc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Schanuels-conjecture-December-11-2026/build/main.tex#L155
