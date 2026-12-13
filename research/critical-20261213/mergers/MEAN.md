# A uniform classical Vinogradov mean value bound

Here is an elementary version of the classical congruencing
argument, retaining liberal constants so the degree may grow.
Write $K=k(k+1)/2$ and
$$
 J_{s,k}(X)=\#\left\{1\le x_i,y_i\le X:
       \sum_{i=1}^s(x_i^j-y_i^j)=0,\quad 1\le j\le k\right\}
$$
with ordered integer variables. For all integers $k\ge2$,
$X\ge1$ real, and integers
$s\ge k(1+\lceil k\log(20K)\rceil)$, we have
$$
 \boxed{\qquad J_{s,k}(X)\ \le\
   \exp(1000 k^7)\,X^{\,2s-K+1/20} .\qquad}                       \tag{1}
$$
Logarithms are natural. In particular when $k\le(\log X)^{1/20}$
the front factor is $X^{o(1)}$. Apart from elementary facts we
use only Bertrand's postulate.

## Induction

It suffices to take X a positive integer. Write $J_s=J_{s,k}$
and $e(z)=\exp(2\pi i z)$. For $s=lk$ with $1\le l\le10k^2$
we prove
$$
   J_s(X)\le \exp(100lk^5)X^{A_s},
   \qquad A_s=2s-K+\Delta_s,\qquad
   \Delta_s=K(1-1/k)^{l-1}.                                      \tag{2}
$$
Bernoulli's inequality gives $K-\Delta_s\le(l-1)K/k\le s$,
so $s\le A_s\le2s$. The bound is trivial for $l=1$, and
also for $X<2^{10k^4}$ since $X^{K-\Delta_s}\le\exp(10lk^5)$.

Assume (2) for s and prove it for $n=s+k\le10k^3$, with
$X\ge2^{10k^4}$. Write
$$
 P_\alpha(x)=\sum_{j=1}^k\alpha_jx^j,\qquad
 f=\sum_{1\le x\le X} e(P_\alpha(x)).
$$
All integrals below use probability measure on $[0,1]^k$.
Orthogonality gives $J_v(X)=\int |f|^{2v}$.

Solutions counted by $J_n$ with some repetition among
$x_1,\ldots,x_k$ number at most $k^2 X J_{n-1}(X)$.
Indeed for each specified equal pair the integral is
$\int (\sum_x e(2P_\alpha(x))) f^{n-2}\overline f^{\,n}$.
If this repeated part accounts for at least half the solutions,
Hölder gives $J_n\le2k^2 X J_n^{1-1/n}$, so
$$
          J_n\le(2k^2 X)^n\le\exp(10 k^5) X^{A_n}.
$$
This suffices.

## Making the first k entries distinct modulo a prime

Otherwise let $Y=X^{1/k}$ and take $M=k^3+1$ different primes
p in
$$
              Y<p\le 2^{k^3+2}Y\le X.
$$
Use Bertrand's postulate in the M consecutive dyadic intervals
starting at $\lceil Y\rceil$. In particular $p>k$ and $p^k>X$.
For any k distinct entries the nonzero product
$\prod_{i<j}(x_i-x_j)$ has absolute value at most
$X^{k(k-1)/2}<Y^M$. At least one of our primes does not divide it.

Let $F_p$ be the sum of $e(\sum_i P_\alpha(x_i))$ over ordered
k-tuples in $[1,X]$ pairwise distinct modulo p. Each integral
$\int F_p f^s\overline f^{\,n}$ counts solutions with this
restriction on the first k entries on the left. These counts
are nonnegative. Adding them and using Cauchy–Schwarz gives
$$
 \tfrac12 J_n(X)\le
 J_n(X)^{1/2}\sum_p I_p^{1/2},\qquad
 I_p=\int |F_p|^2|f|^{2s}.
$$
In particular $J_n(X)\le4M^2\max_p I_p$.

## The congruence count

Let $f_r$ denote the part of f with $x\equiv r\bmod p$.
Convexity gives
$$
 I_p\le p^{2s-1}\sum_{r\bmod p}
                 \int |F_p|^2|f_r|^{2s}.
$$
For each r this integral counts solutions whose remaining
s entries on both sides lie in that one residue class.
Subtract r from all variables. This preserves the system by
the binomial theorem. Hence, given the first k entries on the
left, those on the right must satisfy
$$
         \sum_{i=1}^k(y_i-r)^j\equiv
         \sum_{i=1}^k(x_i-r)^j\pmod{p^j}\quad (1\le j\le k).
$$
Lifting the right-hand targets to modulus $p^k$ gives
$p^{\sum_j(k-j)}=p^{k(k-1)/2}$ possible vectors.
Each has at most $k!$ preimages with distinct coordinates modulo p.
Indeed modulo p the first k power sums determine the elementary
symmetric functions by Newton's identities, since $p>k$.
Thus the unordered roots are fixed. At each lift from $p^a$ to
$p^{a+1}$ the correction digits solve a linear system modulo p
with matrix $(j(y_i-r)^{j-1})_{j,i}$. Its determinant is a
Vandermonde times $k!$, nonzero modulo p. Each lift therefore
has at most one choice. Since $p^k>X$ this counts the integer
tuples too.

For each fixed pair of first k-tuples the remaining integral
is bounded by $\int|f_r|^{2s}$ by dropping the phase.
This equals $J_s$ on a consecutive interval of at most
$\lceil X/p\rceil$ integers, since translation and multiplication
by a nonzero integer preserve the homogeneous system in both
directions. Consequently
$$
           I_p\le k!\,X^k p^{2s+k(k-1)/2}J_s(\lceil X/p\rceil).
$$
Use (2), $\lceil X/p\rceil\le 2X/p$, and
$2s+k(k-1)/2-A_s=k^2-\Delta_s\ge0$. This gives
$$
\begin{aligned}
 J_n(X)
 &\le 4M^2 k!\exp(100lk^5)\,2^{2s}X^{k+A_s}
              (2^{k^3+2}X^{1/k})^{k^2-\Delta_s}\\
 &\le\exp(100(l+1)k^5)\,X^{A_n}.
\end{aligned}
$$
Indeed $k+A_s+(k^2-\Delta_s)/k=A_n$ and
$\log(4M^2 k!)+(2s+(k^3+2)k^2)\log 2\le100k^5$
for $k\ge2$, $s\le10k^3$. This proves (2).

At $l=1+\lceil k\log(20K)\rceil\le10k^2$ we have
$\Delta_{lk}\le K\exp(-(l-1)/k)\le1/20$.
For any larger s use $|f|\le X$ for the extra factors.
This proves (1).
