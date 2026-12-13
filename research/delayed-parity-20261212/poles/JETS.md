# All derivatives of the cycle numerator at the full determinant

**PROPOSED written results.** For the shortcut map
$T(2x)=x$, $T(2x+1)=3x+2$, a word of $N$ bits with $h$ ones at
zero-based positions $s_0<\cdots<s_{h-1}$ has numerator
$$
 C_w(U,V)=\sum_{i<h}U^{s_i}V^{h-1-i}.
$$
On this parity class, $2^N T^N x=3^h x+C_w(2,3)$.
Fix the Taylor order $r\ge0$ and the number $J=\binom{r+2}2$
of coefficients in two variables. Write
$$
 R=(\mathbb Z/d\mathbb Z)[X,Y]/(X,Y)^{r+1},\qquad
 U=2+X,\quad V=3+Y.
$$
Take $w$ uniformly at weight h, $\eta N\le h\le(1-\eta)N$,
with $0<\eta<1/2$. Use turns for additive characters y of R.
Put $\phi(y)=\mathbb E e(y(C_w))$, $e(t)=\exp(2\pi i t)$.

## 1. Claims and inputs

Fix $B\ge0$ and $0<\epsilon<1/2$. Suppose $d>1$, $(d,6)=1$, and
$$
 d\le N^B\max(2^N,3^h),\qquad
 d\le \exp(N^{1/2-\epsilon})\min(2^N,3^h).                         \tag{1}
$$
In particular one can take $d=2^N-3^h>1$ at the clocks of
any sufficiently long primitive positive integer cycle. Indeed
its odd states are distinct and
$0<N\log2-h\log3=\sum_{x\ {\rm odd\ in\ cycle}}\log(1+1/(3x))
\ll\log N$, where logs are natural.

* **At the full determinant.** Given $A>0$ there is a fixed
  positive integer k such that for large N
  $$
               \sum_{y\ne0}|\phi(y)|^k\le N^{-A}.                  \tag{2}
  $$
  Hence the sum of k independent such jet vectors, with **any**
  invertible additive linear transformations of the vectors, has
  $d^J\Pr(\text{sum}=z)=1+O(N^{-A})$ uniformly in $z\in R$.
  This includes the jet of a concatenation of k independent
  words of the same prescribed clocks, tested modulo the
  **one-word** determinant. Its own determinant is different.
* **Single word.** Given $A>0$ there is $c>0$ such that at every
  $d\le\exp(cN)$ coprime to six, for large N
  $$
                 \sum_{y\ne0}|\phi(y)|\le N^{-A}.                  \tag{3}
  $$
  This implies the same relative estimate with a single word.
* One may restrict to primitive words. One may prescribe bounded
  initial or final segments, including a first one.
  The constants depend only on the fixed parameters, including
  any bound on the prescribed lengths.

[PR 230, MIXING][M] obtains (3) for $d\le\exp(cN/\log N)$ for all
these jets. [EXPONENTIAL][E] handles (3) at order zero, and
[FULL][F] gives (2) at order zero under
$d\le\min(2^N,3^h\exp(N^{1/8}))$. We use its scalar argument
with a variant detailed in [SCALAR](SCALAR.md), including
[FULL (6)][F] and [EXPONENTIAL (5)][E] as research inputs.
The block interchange comes from MIXING. The new comparison
uses positive Fourier coefficients to discard **all**
translations from higher coordinates, while charging each
frequency once. A separate averaging argument handles
the common clock string. This was motivated by splitting
the bounds between two different descriptions of a sum
in [Lichtman, §2][L]. No finite-field theorem is invoked.

## 2. From arbitrary jets to one scalar path

Take an even block length $b=2a\ge3r+2$, fixed once and for
all. First assume $N=bM$. Read the M blocks **backwards**,
starting at the output character of $U^{-N}C_w$. This unit
change of coordinates permutes the characters. The counts
$l_i$ of the blocks are independent $\mathrm{Bin}(b,h/N)$
conditioned on sum h. Given the counts the individual block
orders are independent. Set
$$
 y_{i+1}=U^{-b}V^{l_i}y_i,\qquad
 q(y)=(U-1)U^{r-b}y,\quad z(y)=V^b q(y).
$$
Here $A y$ sends v to $y(A v)$. By concatenation, the absolute
value of the conditional expectation of the output character
is $\prod_{i<M}m_{l_i}(y_i)$, where
$$
       m_l(y)=\left|\mathbb E_{|u|_1=l}
                       e((U^{-b}y)(C_u))\right|
$$
uses uniform words u of length b. Order monomials by increasing
total degree. Multiplication by U and V on characters is upper
triangular with diagonal 2 and 3 respectively, and row sums at
most 3 and 4. Write $|z|$ for the maximum distance of a
coordinate from zero on the circle.

Let $p_l=\Pr(\mathrm{Bin}(b,h/N)=l)$. For some $\lambda>0$,
the path weights
$$
               p_l m_l(y)^2\exp(\lambda |z(y)|^2)                 \tag{4}
$$
have row and column sums at most one. To see this, take
$l_0=r+1$. For $0\le i,j\le r$ use a swap $10\leftrightarrow01$
starting at position $r+i$, with j later ones and $r-j$
earlier ones. These fit in b bits. The phase difference up
to sign is $q(y)(U^iV^j)$. Expanding $X^sY^t$ in U,V for
$s+t\le r$ has coefficient norm at most $4^r$. Thus some
swap has phase separation at least $4^{-r}|q(y)|$.
Averaging one such pair with all the other terms gives
$1-m_{l_0}(y)\gg_r |q(y)|^2$. Since $p_{l_0}\ge\eta^b$,
this proves (4) on rows for small $\lambda$.

At a common destination let $y_*$ be the source with label
$l_0$. Every incoming label l has a unique source y with
$V^l y=V^{l_0}y_*$. Consequently
$z(y)=V^{b-l+l_0}q(y_*)$, so $|z(y)|\le 4^{2b}|q(y_*)|$.
Using the same pair loss at $y_*$ gives (4) on columns as well.

Let $E_i=|z(y_i)|^2$. Define L and H to be the products
of $m_{l_i}(y_i)^2\exp(\lambda E_i)$ over the first and
last halves of the block string, splitting at $\lfloor M/2\rfloor$.
Under the bridge both $\mathbb E L$ and $\mathbb E H$ are
bounded by a constant. Each half has likelihood ratio $O_\eta(1)$
relative to independent labels by binomial local bounds,
since the remaining count has maximum mass $O_\eta(N^{-1/2})$
and the prescribed total has probability $\gg_\eta N^{-1/2}$.
For the first half use row sums. For the last half **start
from the fixed endpoint** $U^{-N} V^h y_0$ and use column sums.
This avoids paying for the probability of the total in a
bound on the bridge.

As $0\le m_l\le1$, the product is at most
$(L H)^{1/4}\exp(-\lambda\sum E_i/4)$. Hölder gives
$$
   |\phi(U^{-N}y_0)|^2
      \ll \mathbb E\exp(-\lambda\textstyle\sum_i E_i/2)
      \le \mathbb E\prod_{j=1}^J\prod_{i<M} g(z(y_i)_j),           \tag{5}
$$
where
$$
         g(u)=\exp(-\beta(1-\cos(2\pi u))),\qquad
         0<\beta\le\lambda/(4\pi^2 J).
$$
The final bound uses $1-\cos(2\pi u)\le2\pi^2\|u\|^2$.
The Fourier coefficients of g are nonnegative and absolutely
summable by the power series of $\exp(\beta\cos(2\pi u))$.

## 3. Removing the translations and the common clocks

Fix any finite number t of clock strings, each with the
specified total. For string v and scalar input x on
$G=\frac1d\mathbb Z/\mathbb Z$ write
$$
   G_v(x)=\prod_{i<M} g(a_{v,i}x),\qquad
   a_{v,i}=2^{-bi}3^{\sum_{j<i}l_{v,j}}\pmod d.
$$
Write $F_v(z)$ for the double product in (5) with initial
$z=z(y_0)$, a permutation of the characters. Then
$$
       \sum_{z\in G^J}\prod_{v=1}^t F_v(z)
          \le\left(\sum_{x\in G}\prod_{v=1}^t G_v(x)\right)^J.    \tag{6}
$$
Indeed all arguments in coordinate j are
$a_{v,i} z_j+u_{v,i}$ with shifts depending only on
$z_{j+1},\ldots,z_J$. Sum first over $z_1$.
When the product of its g factors is expanded in Fourier
series, each surviving term after summation has a
nonnegative coefficient times a phase from the shifts.
Replacing every shift by zero increases the sum or leaves
it unchanged by the triangle inequality. This yields the
scalar sum as a bound independent of later coordinates.
Iterating proves (6).

Take $t=Js$ and split the t strings into J groups of size s.
By Hölder the right side of (6) is at most
$$
            \prod_{\rm groups}\left(\sum_x
                       \prod_{v\in{\rm group}}G_v(x)\right)
$$
because $0\le G_v\le1$. On taking independent bridges,
using $F_v(0)=G_v(0)=1$ and subtracting that term **before**
applying the constant in (5), we have
$$
 \sum_{y\ne0}|\phi(y)|^{2Js}
      \le C^{Js}\left[\left(1+\sum_{x\ne0}
                (\mathbb E G_1(x))^s\right)^J-1\right].           \tag{7}
$$
The scalar sum is at most $N^{-A-1}$ for some fixed s by
[SCALAR](SCALAR.md). This proves (2).

The remainder when b does not divide N, or any prescribed
bounded end words, gives a convex mixture of distributions
of a shorter word up to a translation and unit multiplier.
At fixed remaining grade this follows directly from the
concatenation formula. Condition (1) remains true with
$B+1,\epsilon/2$ for large N. Use convexity for powers.
For proper powers the exceptional probability at a fixed
interior density is $\exp(-\Omega_\eta(N))$ by summing
$\binom{N/l}{h/l}$ for $l\ge2$ dividing both clocks and
using binomial entropy estimates. Prescribing bounded ends
costs a constant factor. Every Fourier coefficient thus
changes by at most $\exp(-\Omega_\eta(N))$. Increasing the
final power allows summation of the powers of these errors
over $d^J\le\exp(O_r(N))$ by the triangle inequality.

## 4. Shorter moduli for a single copy

For (3) choose k in (2) with $A+2,\eta/2$ and split a single
word into k consecutive parts of lengths differing by at
most one. Except with probability $\exp(-\Omega_{k,\eta}(N))$
each density lies in $[\eta/2,1-\eta/2]$ by the binomial tail
estimate before conditioning and the polynomial price of
conditioning. Given these counts the pieces are independent
and their contributions have unit multipliers in R. For c
sufficiently small d meets (1) in each piece. Apply Hölder
to the k Fourier factors in the sum over nonzero characters.
The good counts cost $O_k(N^{-A-2})$ in total. The bad
counts cost at most $d^J\exp(-\Omega_{k,\eta}(N))$, negligible
after decreasing c. Handle primitive or bounded-end
restrictions as above, decreasing c further if necessary.
The assertion about independently transformed sums in §1
is the same Hölder argument followed by Fourier inversion.

## 5. Sharpness of the polynomial cap and the open step

For every N,h at least a $1/N$ fraction of the words have
all prefix counts $Q_i\ge ih/N$. Indeed start a cyclic
rotation at a minimum of $Q_i-ih/N$ and use invariance of
the uniform law under rotation. For these words
$s_j\le jN/h$ by considering the prefix ending just before
one j. Thus
$$
               0\le C_w(2,3)\le N\max(2^N,3^h).
$$
A sum of s independent copies has probability at least
$N^{-s}$ of landing in this interval enlarged by a factor s.
If $d/\max(2^N,3^h)$ grows faster than every polynomial in N,
its relative density has unbounded supremum for every fixed s,
already in the scalar marginal. Hence there is no uniform
version of (2) in that range. This argument still works
on primitive words by subtracting the exponentially small
imprimitive fraction.

At a putative cycle determinant (2) is compatible with
individual exceptional words. For one word, testing even
the constant Taylor coefficient at residue zero requires
a **signed** Fourier sum. The argument above does not
control that sum.

[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/jets/MIXING.md
[E]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/jets/EXPONENTIAL.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/jets/FULL.md
[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
