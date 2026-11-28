# The genuine inverse operator on the proposed power-weight spaces

**Status: exact operator calculation and source correction.** This does not
exclude escaping ordinary orbits or additional positive cycles. It was written
while testing a proposed full-resolution route, before adopting that route as
a dependency.

The outside [README](https://github.com/jmullings/Collatz_Thermodynamic_Formalism/blob/main/README.md)
asserts cycle exclusion from a negative sum of the homogeneous logarithmic
potential and proposes negative infinite-volume pressure on a power-weighted
sequence space. Its [companion source](https://github.com/jmullings/Collatz_Thermodynamic_Formalism/blob/main/COLLATZ_THERMODYNAMIC_COMPANION.py)
specifies the operator below. The README proposes `s > log_2(3)`; the code
instead uses `s > log_3(2)` and the default `s=0.70`. Both ranges are treated
by the calculation here. The code was retrieved and inspected on 28 November
2026, not executed. The exact retrieved code has SHA-256
`4d883f7362f628f9c59ca61eae5e83b8580b77229bf92c6b417f5bc630fceff5`.
No claim about a different operator or an uninspected manuscript is made.

## 1. The cycle sum has an omitted term

For odd positive `n`, put `e(n)=v_2(3n+1)` and
`U(n)=(3n+1)/2^e(n)`. The potential in the source is
`phi(n)=log 3-e(n) log 2`. The exact identity is

\[
 \log\frac{U(n)}n=\phi(n)+\log\left(1+\frac1{3n}\right).
\]

Consequently every positive odd cycle `C`, trivial or otherwise, satisfies

\[
 \sum_{n\in C}\phi(n)
   =-\sum_{n\in C}\log\left(1+\frac1{3n}\right)<0.
\]

This is consistent with periodicity. Periodicity makes the left side of the
first identity telescope to zero, not the homogeneous potential by itself.
The fixed odd point `1` already exhibits the distinction: its potential is
`log(3/4)`. Thus the printed cycle-exclusion implication is invalid.

## 2. Exact boundedness and spectral radius

Let `O` denote all positive odd integers. The source's column convention is

\[
 (Lf)(y)=\sum_{x\in O:U(x)=y}r(x)f(x),\qquad r(x)=3/2^{e(x)}.
\]

On `ell^1_s`, with norm `sum_(x in O) |f(x)| x^(-s)`, a point mass at `x`
has norm ratio

\[
 R_s(x)=r(x)\left(\frac{x}{U(x)}\right)^s
       =r(x)^{1-s}\left(1+\frac1{3x}\right)^{-s}.             \tag{1}
\]

For **every `0 <= s <= 1`**, this is at most `(3/2)^(1-s)`.
Positivity and the single image of each source column give the same operator
norm bound. For each fixed `k >= 1`, choose

\[
 x_0=2^{k+1}q-1,\qquad
 x_j=3^j2^{k+1-j}q-1\quad(0\le j\le k),
\]

with positive integer `q`. The first `k` odd gaps are all exactly one.
The `k`-step point-mass ratio is
`(3/2)^k (x_0/x_k)^s`, which tends to `(3/2)^(k(1-s))` as `q` tends to
infinity. Submultiplicativity supplies the matching upper bound. Hence

\[
 \boxed{\quad \|L^k\|_{\ell^1_s}=(3/2)^{k(1-s)},\qquad
        r_{\ell^1_s}(L)=(3/2)^{1-s}\quad(0\le s\le1).\quad}   \tag{2}
\]

In particular the code's default space has spectral radius strictly larger
than one. At the critical exponent `s=1` the radius is exactly one.

For **every `s>1`**, take `x_j=(2^(2j)-1)/3`. These are positive odd integers
with `U(x_j)=1`. Their ratios in (1) equal

\[
 \frac3{2^{2j}}\left(\frac{2^{2j}-1}{3}\right)^s
   \longrightarrow\infty.
\]

The operator is therefore unbounded on the README's proposed range. This is
not just failure of a compactness proof. No exponent in either proposed
range produces a bounded operator of spectral radius less than one.

The long expanding words above are finite ordinary prefixes whose starts
depend on `k,q`. They prove a norm lower bound; they do not give an infinite
escaping positive integer.

## 3. What the critical contraction actually asks

At `s=1`, identify `ell^1_1` with ordinary `ell^1(O)` by `g(x)=f(x)/x`.
The conjugate operator transports the mass at `x` to `U(x)` and retains the
factor

\[
                         p(x)=\frac{3x}{3x+1}<1.
\]

For a point mass its surviving norm after `k` steps is exactly
`product_(j<k) p(U^j x)`. If the orbit enters any positive cycle this tends
to zero. If it escapes, the established distinct-orbit reciprocal packing
makes `sum_j 1/U^j x` finite, so the limiting product is positive. This is
the survival product already used in the
[previous pass](../astra-full-proof-20261128/README.md) and in this pass's
[endpoint-mass theorem](analysis/ESCAPE_ENDPOINT_MASS.md), not a new
identification of that product.

Since `L` is a contraction and finitely supported sequences are dense, strong
stability `||L^k f|| -> 0` for every `f in ell^1_1` is equivalent to the
absence of escaping positive orbits. Indeed convergence on each point mass
extends by contraction and finite-support approximation; an escaping point
mass prevents convergence. This equivalence leaves the number and identity
of positive cycles undetermined.

Equation (2) holds even if all positive integers converge. Thus uniform
spectral contraction on these spaces is a stronger demand that already
fails on arbitrarily long finite prefixes. Strong stability at the critical
weight is the meaningful remaining operator question; no proof of it is
supplied here. The finite truncations do not decide it.
