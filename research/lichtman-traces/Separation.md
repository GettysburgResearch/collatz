# How many binary extension degrees can hide an odd polynomial?

**PROPOSED written theorem.** This is a finite-field separation result,
with an application to the *integer* Collatz map in §4. It does not
assume the conjecture. No estimate for primes in polynomial rings
is used.

## 1. The exact threshold

Take a nonzero polynomial over the field of two elements,

$$
       f(Z)=\sum_{m\in A} Z^m,\qquad
       A\subset\{1,3,5,\ldots,2^L-1\},\qquad L\ge1.
$$

Say degree $k\ge L$ is **blind** if the absolute trace
$\operatorname{Tr}_{2^k/2} f(z)$ is zero at *every* point
of the field of $2^k$ elements. If there are r distinct blind
degrees, then

$$
 \boxed{\quad 1+\binom{r+1}2\le L,\qquad r!\le |A|.\quad}       \tag{1}
$$

The first bound is exact. Whenever it permits $r\ge 1$,
one can make **every** degree $L,L+1,\ldots,L+r-1$ blind.
At the minimum allowed L this takes exactly $r!$ monomials. Thus the maximum number
of blind degrees is $\lfloor(\sqrt{8L-7}-1)/2\rfloor$.

In particular, testing the next larger number of consecutive
extensions costs only $2^{L+O(\sqrt L)}$ field evaluations
by direct enumeration of the points. This counts points, with
no claim about the cost of evaluating an arbitrary polynomial
at each one. Each of the corresponding trace sums
$$
        2^{-k}\sum_{z\in\mathbb F_{2^k}}
                      (-1)^{\operatorname{Tr}_{2^k/2} f(z)}
$$
is exactly 1 at a blind degree. The result rules out this endpoint
on a short list of extensions, even at sizes where the individual
Weil bound $(\deg f-1)2^{-k/2}$ can exceed one.

The idea comes from [Lichtman's short proof, §2][L]. Use two
descriptions of the same readings over many extensions. In this
case one description is a trace, the other is a polynomial identity
where changing extension degree changes just one exponent in
each term. We prove the needed bounds directly.

## 2. Moving the missing zeroes into one gap

Using $k$ binary places, multiplication of a positive exponent
by two modulo $2^k-1$ rotates its bits. Use representatives
$1,\ldots,2^k-1$, retaining the final representative for residue
zero. This reduction preserves the function at zero too.
The trace polynomial of degree at most $2^k-1$ represents the zero
function precisely when all coefficients are zero, since a nonzero
polynomial has at most its degree many roots. Its terms are the
$k$ rotations of each input exponent, with multiplicity.

A rotation preserves the number of ones. Choose any nonempty
weight class of A and write h for its weight. Read each word from
its low bit, which is one, in L places. Let $a_1,\ldots,a_h$
count the zeros after each successive one, including the final
padding. These nonnegative integers sum to $L-h$. Write
$$
                  P=\sum X_1^{a_1}\cdots X_h^{a_h},
$$
summing over this class in characteristic two. This is nonzero
because the ordered gaps recover the word. For $1\le i\le h$
let $P_i$ be the cyclic renaming that sends slot h to i.

Writing $k=L+t$, the extra t zeros go in the last gap. The
trace terms whose low bit is one are exactly the h choices
of a marked one in each such padded word. Thus the trace vanishes
in this weight class precisely when

$$
                         \sum_{i=1}^h X_i^t P_i=0.                \tag{2}
$$

Indeed these terms encode the odd representatives. Every even
representative rotates to an odd one, and its coefficient is the
same by rotation. Marking all h ones counts the correct multiplicity
also for a periodic bit string.

## 3. Separation and matching examples

Suppose (2) holds at r distinct $t\ge0$. For $r\ge h$, select
h of the equations. Over the rational function field the coefficient
matrix is invertible. In the determinant expansion all permutation
monomials are distinct, so the determinant is nonzero even in
characteristic two. Hence $h\ge r+1$.

Assume $r\ge2$. Keep $X_h$ separate and identify the first
$h-1$ variables in any partition into $b\le r-1$ nonempty groups.
Use independent indeterminates for the different groups. Collect
terms of (2) by group, retaining the singleton h. The same
determinant argument with $b+1$ columns shows that P becomes zero
under **each** such identification.

Choose a partition with the fewest groups for which P remains
nonzero, calling the number of groups m. The discrete partition
works, so $m\ge r$. Every further pair identification kills
the resulting polynomial Q. Each of the distinct prime factors
$Y_i-Y_j$, $1\le i<j\le m$, therefore divides Q. Their product
does too, giving
$$
                 L-h\ge\binom m2\ge\binom r2.
$$

Moreover Q has at least $m!$ terms. Order the m variables in any
permutation and take the leading monomial in that lexicographic
order, with $X_h$ last. In the Vandermonde product the first
variable has exponent $m-1$, the next $m-2$, down to zero.
More precisely, choose real weights strictly ordered as in the
permutation, avoiding all ties in Q and in its quotient by the
Vandermonde product. The leading exponent vector is the sum of
the corresponding leading vectors of the factors. Two different
orders cannot give the same leading vector for Q. If they did,
the maximizing decomposition from the second order would also
maximize the first weight and hence its Vandermonde part would
be the unique maximizing part in the first order. This contradicts
the two different permutations of the staircase. Identification
cannot increase the number of terms. This proves (1), with $r=0,1$
immediate from $h\ge r+1$ and nonemptiness.

For sharpness take $h=r+1$, $e=L-h-\binom r2\ge0$ and first set
$$
 P=\prod_{1\le i<j\le r}(X_i-X_j).
$$
For $t=0,\ldots,r-1$ the left side of (2) is a Vandermonde
determinant with a repeated row, by expansion along that row.
The signs disappear in characteristic two. At $e=0$ the product has precisely $r!$ terms.
To handle arbitrary e, multiply by $(X_1+\cdots+X_h)^e$.
This nonzero cyclically invariant factor preserves all r
identities and makes the total degree $L-h$. Each monomial
decodes to an odd exponent in the prescribed range.
No exact support minimum is asserted for general e.

## 4. Application to ordinary Collatz paths

For odd $m>0$, let $S(m)$ be the odd part of $3m+1$.
For a finite set U of odd inputs form
$$
 H_U(Z)=\sum_{m\in U}\left(Z^m+Z^{3m+1}\right).
$$
The trace at every point in every binary extension equals that
of the odd polynomial with support
$$
 \partial U = U\mathbin{\triangle}
       \{y:\#\{m\in U:S(m)=y\}\text{ is odd}\}.
$$
This uses invariance under squaring, with no condition on the
largest power of two removed. Choose L to cover all exponents
in $U\cup S(U)$. If the trace of $H_U$ vanishes identically
in r different degrees at least L and either bound in (1) fails
for a nonempty boundary, then U is a disjoint union of full
odd cycles. Indeed each member of U needs at least one incoming
edge from U, and there are only $|U|$ edges. The converse holds
in every extension.

For example an open path segment has boundary of size at most
two when its edge list is taken modulo two. Three different
extension degrees at least L always detect distinct endpoints.
For a whole box of inputs this gives an exact nullspace
description. Give one column to each odd $m\le H$ and one row
to each tested pair $(k,z)$, with entry
$\operatorname{Tr}(z^m+z^{3m+1})$. Take $2^L>(3H+1)/2$ and
$r$ with $1+\binom{r+1}2>L$. The nullity over the binary field
is precisely the number of odd cycles contained in the box.
For two specified odd vertices in the box, equality of their
trace labels modulo the column span is equivalent to connectivity
using its edges, by the same argument for an added two-point
boundary and the usual path cancellation in a graph. Connectivity
here is undirected, hence permits different forward clocks.

**Open step.** To prove convergence by this route, the two-point
boundary of 1 and each fixed odd m would have to belong to the
column span for some finite H depending on m. Nullity one in
every box would only exclude extra cycles. Neither assertion
follows from separation of nonzero boundaries.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf

## 5. Checks

[Separation.lean](Separation.lean) proves the triangular bound from
(2) for $t=0,\ldots,r-1$ by a second method. Work over an infinite
field of characteristic two, for example a rational function field.
Pick a top monomial of P and use the combinatorial Nullstellensatz
on nested grids for the first $h-1$ slots and a separate grid for
slot h. A nonzero evaluation must use at least r different values
on the first $h-1$ slots, by successively eliminating the other
bases from the moment equations. Their grid indices therefore
sum to at least $0+1+\cdots+(r-1)$, while the top monomial bounds
this sum from above. The formal proof takes the moment identities,
a nonzero top coefficient, and the degree bookkeeping as inputs.
It does not assume the separate determinant argument in §3.

[check.py](check.py) uses reduced trace polynomials over the binary
field. It checks 40 consecutive-degree ranks through $L=12$, 482
choices of distinct degrees through $L=9$, 24 matching examples and
38 finite cycle boxes. The unrestricted trace translation,
nonconsecutive and support bounds, construction and cycle argument
are written proofs, separate from the tested cases.
