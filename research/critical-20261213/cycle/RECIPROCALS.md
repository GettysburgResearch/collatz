# A finite collection of ascent runs cannot carry the whole clock

**Proposed conditional theorem.** Use the same external inputs as
[NEAR](NEAR.md), in particular the integer-vector Subspace Theorem
for real curve-period coefficients at infinity and rational forms
at a fixed finite set S of primes.

Consider primitive odd cycles
$$
         2^{a_i} x_{i+1}=3x_i+1,\qquad 0\le i<p,\qquad
         V=p/\sum_i x_i^{-1}=p^{2+o(1)} .
$$
Fix S and an integer k. Delete any k or fewer disjoint blocks of
consecutive departures with $a_i=1$. At the start x of each block
suppose the part of $x+1$ outside S is $p^{o(1)}$. Then
$$
                 \sum_{\text{undeleted }i} x_i^{-1}=p^{-1+o(1)}.  \tag{1}
$$
There is no upper bound on the cycle's maximum, no length
restriction on the blocks and no condition on the remaining
valuation pattern. For example, on cycles with minimum
$s=p^{1+o(1)}$, if the minimum is $2^m-1$, even after removing
its maximal ascent run the remaining dates still contribute
$p^{-1+o(1)}$. More generally (1) also holds if each block
consists of successive copies of a fixed valuation word of net
increase $3^l>2^{\sum a_i}$ with l letters, and the start condition
uses the distance from its affine fixed point instead of $x+1$.
The precise extension is below.

## 1. A separation property for the logarithmic error

Let $A=\sum_i a_i$, $\delta=A\log2-p\log3$. Then
$$
       \delta=\sum_i\log(1+1/(3x_i))\asymp p/V=p^{-1+o(1)} .
$$
A positive rational u will be called an S-unit when its numerator
and denominator involve only primes from S. We allow an S-unit
multiplied by a positive rational of height $p^{o(1)}$, height
meaning the larger of reduced numerator and denominator.

We claim that for any fixed $h\ge1$, if $u_1,\ldots,u_h$ are
positive numbers of this allowed form with height at most $p^{O(1)}$,
then for any fixed $\epsilon>0$, eventually
$$
                |\delta-u_1-\dots-u_h|>p^{-1-\epsilon}.            \tag{2}
$$
The proof uses only $|\delta|=p^{-1+o(1)}$ and $\delta>0$.

Suppose otherwise. Pass to a subsequence on which the exponents
$\log|u_i|_v/\log p$ converge for $v=\infty$ and for all primes
in S, adjoining $u_0=1$. They are bounded by the height condition.
All $u_i$, $i\ge1$, are at most $p^{-1+o(1)}$, and one of them
has size $p^{-1+o(1)}$. Group together equal vectors of limiting
exponents, replacing each group by its sum. Within a group every
ratio has height $p^{o(1)}$ by the S-unit condition. The sum
therefore differs from a representative by a multiplicative
factor of height $p^{o(1)}$. The representative limits are
unchanged and the allowed form is preserved. No group combines
the constant 1 with a summand. Renumber the grouped summands
so that $u_1=p^{-1+o(1)}$. All the resulting vectors of limiting
exponents, including that for $u_0$, are distinct. Any two differ
at some **finite** prime since the sum of the exponents over these
places and infinity tends to zero by the product formula.

## 2. Linear independence over rational functions of the clock

No fixed nonempty selection of these grouped numbers can satisfy
a relation
$$
                 \sum_{i\in I} F_i(p,A)u_i=0                      \tag{3}
$$
on an infinite subsequence with nonzero fixed integer polynomials
$F_i$. Otherwise choose a relation with as few terms as possible.
One term cannot suffice by transcendence of $\gamma=\log 3/\log 2$
and $A/p\to\gamma$ as in [NEAR §1](NEAR.md).
Choose $i,j\in I$ and a prime in S with
$|u_j/u_i|_\ell\le p^{-\eta}$ for some fixed $\eta>0$.
Let $D\ge1$ bound all polynomial degrees in (3).

Use as coordinates the blocks
$$
                 u_b p^{d-e} A^e\quad(0\le e\le d\le D)
                     \quad\text{for } b\in I\setminus\{j\}.
$$
Multiply the whole vector by the least common denominator of
the included $u_b$ to obtain integer inputs of polynomial
height. This scaling costs only $p^{o(1)}$ in the product over
the test places because the part of that denominator outside S
is $p^{o(1)}$. At infinity replace A by $\delta$ in the
monomials. The degree-by-degree product from these monomials
is $p^{o(1)}$ by (2) of [NEAR](NEAR.md). At the finite places
use coordinate forms initially. The products contributed by
each scalar $u_b$ across all places tested are $p^{o(1)}$.
Finite-place monomial factors have absolute value at most one.

At $\ell$ replace one coordinate in block i corresponding to
a nonzero coefficient of $F_i$ by
$$
             \sum_{b\in I\setminus\{j\}} F_b(p,A)u_b .
$$
This preserves independence. By (3) this evaluation has absolute
value at most $|u_j|_\ell$, in place of a factor previously
bounded by $|u_i|_\ell$, prior to the common scaling.
Thus the product saves $p^{-\eta+o(1)}$. The assumed Subspace
Theorem gives a rational linear relation infinitely often
among the included coordinates, contradicting minimality.

## 3. Saving the approximation error

Now use the blocks for all grouped numbers, including $u_0=1$,
with just $D=1$. Proceed as before with coordinate forms at
finite places. At infinity, after replacing A by $\delta$ in
each block, replace the degree-zero coordinate of block 1 by
$$
                   u_0\delta-\sum_{b\ne0}u_b .
$$
This is an independent row replacement and saves
$p^{-\epsilon+o(1)}$ by the hypothesized failure of (2) and
$u_1=p^{-1+o(1)}$. Applying the Subspace Theorem contradicts
§2. This proves (2).

## 4. From the error to reciprocal mass

Suppose the remaining sum is at most $p^{-1-\epsilon}$ infinitely
often, reducing $\epsilon$ below $1/2$ if needed. Merge adjacent
removed ascent blocks. Each merged start still satisfies the
hypothesis. At least one departure remains since the whole cycle
cannot have $a_i=1$ throughout. For a removed block from x to y,
the identity $y+1=(3/2)^L(x+1)$ shows that its contribution to
$\delta$ equals
$$
              \log(1+1/x)-\log(1+1/y).
$$
Each y is an undeleted state. We have $x\ge p^{1-o(1)}$ since
$1/x\le p/V$. The contribution is therefore
$1/(x+1)+O(p^{-2+o(1)}+1/y)$. Starts larger than $p^2$ may be
ignored at this accuracy. Passing to a subsequence fixes the
number of retained terms. There must be at least one since
$\delta=p^{-1+o(1)}$. Their sum approximates $\delta$ with
error $O(p^{-1-\epsilon})$, contradicting (2) with a slightly
smaller exponent. This proves (1).

For the word variant require at least one undeleted date between
successive blocks. Fix a finite dictionary of increasing words
in the stated sense. Each word acts by
$x\mapsto \lambda(x+c)-c$ with $\lambda>1$ and $c>0$ rational.
For each block of repetitions require $x+c$ to be an S-unit
times a rational of height $p^{o(1)}$. The contribution is
$\log(1+c/x)-\log(1+c/y)$, by telescoping the clock product.
Use $c/(x+c)$ in (2) and the preceding proof applies unchanged.
