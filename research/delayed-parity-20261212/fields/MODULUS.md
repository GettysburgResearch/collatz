# How large must the prime field be?

**PROPOSED written results.** Use distinct positive odd states
$x_0,\ldots,x_{N-1}$ as in [STEINHAUS](STEINHAUS.md),
so $2^{a_i}x_{i+1}=3x_i+1$ and $\log_2 x_0\le CN$.
Choose a uniform prime $q\in[Q,2Q]$, then a uniform
multiplicative character $\chi$ modulo q. Extend each
nonzero integer power of $\chi$ by **zero** at multiples
of q, also for negative exponents. Zero powers are one.

Use binary logs and the exponents, d, h, weights and t
of STEINHAUS (1). Denote its normalized sum by Z
and put
$$
       U=\log N,\qquad
           T=d^{3/4}(U\log(2U))^{-1/4}+h/U .
$$

* For a **single** test with any fixed nonzero exponent
  pattern and deterministic weights, $Z\to0$ in mean square
  whenever $Q/N\to\infty$. This scale is sharp for uniformity
  over simple paths with the above starting bound. The
  counterexamples vary with the length and satisfy $C=3$.
* For any $A,B,C,\epsilon>0$ some fixed D suffices to obtain
  $$
                      |Z|\ll_{A,B,C,\epsilon} U^\epsilon T          \tag{1}
  $$
  simultaneously for the whole collection of STEINHAUS (1),
  with probability $1-O_{A,B,C,\epsilon}(N^{-A})$ for
  $Q\ge N^D$. Thus a **polynomial modulus** suffices with a
  small logarithmic loss if one also samples the prime.
* For one fixed pattern, one specified path and weight
  list and one t, $Q\ge N^{1+\beta}$ with any $\beta>0$
  gives (1) with exceptional probability $O(N^{-c})$
  for some $c=c(\beta,\epsilon)>0$.

The inputs are elementary, including [ORBIT (2)](ORBIT.md)
in the second and third claims through STEINHAUS. The
simultaneous statement for **all** cycles of length N
uses the additional classical cycle count in STEINHAUS.
No small modulus theorem for a specified q or a fixed
character order is asserted here. [CLOCK](CLOCK.md)
gives cancellation down to arbitrarily slow growth of Q
after including the cumulative halving count.

## 1. The linear scale

Write $Y_i=\prod_{j=0}^h x_{i+j}^{e_j}$ over the rationals
and $D_0=\sum|e_j|$. Then
$$
       \|Z\|_2\ll_C
              h/U+\sqrt{D_0 N^{-3/4}+D_0 N/Q}.                   \tag{2}
$$
Discard indices for which the total of
$a_i,\ldots,a_{i+h-1}$ exceeds $U/4$. This costs
$O_C(h/U)$ deterministically by the clock bound.
For the rest there are at most $O(N^{1/4})$ words
by unary coding. Each rational value of $Y_i$ comes
from at most $D_0$ indices per word by the distinct-root
argument of STEINHAUS §2. Thus equal rational pairs
contribute $O(D_0 N^{-3/4})$ to the remaining second
moment. For an unequal pair, orthogonality at q requires
equality after reduction, with all tested factors units.
Hence q divides a nonzero integer with binary log
$O_C(D_0 N)$ after clearing denominators. By
$\#\{Q\le q\le2Q\}\gg Q/\log Q$ the probability is
$O_C(D_0 N/Q)$. This proves (2). For $h=0,e_0=1$
the diagonal term improves to $1/N$ directly.

For sharpness, suppose $Q\to\infty$ but $Q\le K N$
on a subsequence. Take the product M of a sufficiently
small fixed positive fraction of the primes in
$[Q,2Q]$ so that $\log M\le N-1$. This is possible
by the upper prime count, with the fraction allowed
to depend on K. Use
$$
                   x_i=1+3^i4^{N-i}M,\qquad 0\le i<N .
$$
These are odd distinct decreasing states, each step
with exponent two and $\log x_0\le3N$. At every
selected prime all states are one modulo q. Thus
$Z=1$ for $h=0,e_0=1,b_i=1,t=0$ with probability
bounded below. For bounded Q the same obstruction
uses a fixed product M. This sharpness assertion
concerns changing starts. It leaves a smaller scale
possible on one fixed escaping path or on cycles.

## 2. A shorter moment for many tests

For every even $2\le m\le 2\lceil U\rceil$,
$$
         \mathbb E_{q,\chi}|Z|^m
                   \le (C_1 T)^m+O_C(m N D_0/Q) .                \tag{3}
$$
Indeed each pair of unequal rational products in
the expansion has the same nonzero-divisor test as
before, with log cost $O_C(mND_0)$. The **sum** of
the absolute normalized coefficients is at most one.
Bound equal products by using absolute values of the
coefficients as well. Their contribution is at most
the Haar model moment with weights $|b_i|$ and $t=0$,
since every nonidentity product has zero Haar mean.
By STEINHAUS §3 and monotonicity of norms that moment
is at most $(C_1T)^m$. This argument allows the original
characters to vanish on nonunits.

Take $m=2\lfloor kU/\log U\rfloor$ for a fixed $k>0$
and large N. Markov at $U^\epsilon T$ costs
$$
       N^{-2k\epsilon+o(1)}
             +O_C\left(N^{1+k/2+o(1)}D_0/Q\right).
$$
Here $T\ge(U\log(2U))^{-1/4}$. For a single fixed
pattern choose $k=\beta$ in the third claim.
For the full collection $D_0\le N^{1/8}$ and there are
polynomially many mesh tests by STEINHAUS §3. Choose k
large in terms of that polynomial, A and $\epsilon$,
then D large in terms of k and the same parameters.
The same t mesh gives (1).
