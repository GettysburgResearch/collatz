# Detecting a single exceptional start in oscillatory averages

**PROPOSED written theorem.** This handles both kinds of counterexample
for the shortcut $T(2u)=u,\ T(2u+1)=3u+2$. All starts here are ordinary
positive integers. No asymptotic density theorem about Collatz or
hypothesis on digits is used.

Write $Q_n(x)$ for the number of odd inputs before date $n$,
$k_n(x)=7Q_n(x)-4n$, and $e(t)=\exp(2\pi i t)$. Define the following
trigonometric polynomial, using the counts in one complete period,
$$
 F_n(t)=\sum_{a=1}^{2^n}p_n(a)\,
            e\left(t\,2^{\max(0,k_n(a))}\right),\qquad
 p_n(a)=\sum_{j\ge0}\frac1{(a+j2^n)(a+j2^n+1)} .
$$
One can equally use all positive integers with fixed weights
$p(x)=1/(x(x+1))$. The first $n$ parities depend only on the residue
modulo $2^n$, by removing one common low bit at a time. The weights
sum to one. They are independent of the dynamics.

Put $D_n=F_{n+1}-F_n$. The following dichotomy holds.

* If every positive integer reaches 1, then $F_n(t)\to e(t)$ uniformly.
* If even one $x$ fails to reach 1, then **for almost every** $t$ in
  $[0,1]$,
  $$
    \liminf_{N\to\infty}\frac1N\sum_{n<N}|D_n(t)|
                               \ \ge\ \frac{1}{15x(x+1)}.          \tag{1}
  $$
  For **each** fixed measurable $B\subset[0,1]$ of positive measure,
  $$
     \liminf_{n\to\infty}\int_B|D_n(t)|\,dt
                                  \ \ge\ \frac{|B|}{x(x+1)}.       \tag{2}
  $$

Thus even a subsequence tending to zero in measure on one set of
positive measure would suffice for Collatz. The almost-everywhere
assertion gives a different test, using the time average at a single
frequency. It cannot be replaced by an arbitrary prescribed frequency,
as $t=0$ shows. The theorem does not establish either cancellation
estimate.

## 1. The count on every bad path

Once the trajectory reaches 1 it alternates between 1 and 2. Thus
$k_n=-n/2+O_x(1)$, proving the first assertion by summability.
On a path avoiding 1, every value is at least 7, since
$3\mapsto5\mapsto8\mapsto4\mapsto2\mapsto1$ and $6\mapsto3$.
Consequently at every odd step the factor is at most $11/7$.
Cubing and using $(22/7)^3<32$ gives
$$
  2^{3n}\le 2^{3n}(T^nx)^3\le x^3\,2^{5Q_n(x)},\qquad
  5k_n(x)\ge n-21\log_2 x.                                      \tag{3}
$$
In particular all bad paths, including any nonstandard cycle, have
linearly growing lower bounds for $k_n$. Since the upward step is
three, the dates $j$ of new strictly positive records of $k_j(x)$
have lower density at least $1/15$. Their positive exponents are
pairwise distinct. The proof needs neither positive orbit speed
nor mixing on this path.

## 2. Distinct dates and cancellation

Group the terms by exponent. In $D_n=\sum_{b\ge0}d_{n,b}e(2^bt)$,
the absolute row sum is at most two. A **positive** exponent from
date $n$ has residue $-4n\bmod 7$, distinct from that of every
positive exponent at date $n+1$. Thus the coefficient of the
frequency $2^{k_n(x)}$ in $D_n$ is at most $-p(x)$ once $k_n(x)>0$.
This is independent of the behavior of every other start.

For (2), multiply by $e(-2^{k_n(x)}t)$ and integrate on $B$.
All other frequencies have absolute value at least $2^{k_n(x)-1}$
after the translation, so their total contribution tends to zero
by Riemann–Lebesgue and the row bound. This proves the local
estimate, including along arbitrarily sparse subsequences.

For (1), enumerate the record dates $j_1,j_2,\ldots$ and put
$b_i=k_{j_i}(x)$. The functions
$$
 H_i(t)=D_{j_i}(t)e(-2^{b_i}t)-d_{j_i,b_i}
$$
are pairwise orthogonal on $[0,1]$. In fact every nonzero signed
difference $2^u-2^v$ determines the ordered pair uniquely, by its
sign and the exact power of two dividing it. Thus no off-diagonal
frequency recurs between rows. Their squared norms are at most four.
It follows that
$$
  \int_0^1\left|M^{-1}\sum_{i\le M}H_i(t)\right|^2dt\ \le\ 4/M.
$$
On $M=l^2$ this bound is summable, giving almost sure convergence to
zero there. Each $|H_i|\le2$ by deleting a coefficient, so the gaps
between squares do not change the limit. The average absolute value
of the selected differences therefore has liminf at least $p(x)$.
Use the lower density of the records to conclude (1).

## 3. Scope

The proof works for every fixed summable positive law in place of
$p$, with the constants changed accordingly. The signed test never
assumes that a sum failing to cancel has only one large term.
Conversely, replacing this law by an ordinary uniform start in a
growing complete period would discard the weight of any fixed
counterexample. The estimates above give no license for that change
of measure. This is a limitation for a proof based just on the
binomial law for a uniform parity word.
