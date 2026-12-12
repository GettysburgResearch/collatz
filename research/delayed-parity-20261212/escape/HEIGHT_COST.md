# How much height can a low-complexity prefix reach?

**PROPOSED written theorem.** We give an explicit asymptotic
coefficient in [FULL_LIMIT (2)](FULL_LIMIT.md). The threshold
in n remains ineffective. Use the positive shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$, and $\gamma=\log_2 3$.
Let $p_N(n)$ count distinct n-blocks in the first N departure
parities. Fix $B,D\ge0$. Uniformly as $n\to\infty$, for
$N\ge n$, $x_0\le 2^{Bn}$ and $p_N(n)\le Dn$, one has
$$
 \boxed{\quad
       \max_{i\le N-n}\frac{\log_2 x_i}{n}
            \le \gamma\max(B,\gamma D)
                        +\gamma(\gamma-1)D+o(1).
       \quad}                                                      \tag{1}
$$
For the maximum through date N add $\gamma-1$ on the right.
For a fixed initial integer, or $\log_2 x_0=o(n)$, the
coefficient through date $N-n$ can thus be taken as
$\gamma(2\gamma-1)D$, about $3.44D$.

This independently recovers $p(n)/n\to\infty$ on escapes.
The proof uses the graph construction of
[COMPLEXITY §§2–3](COMPLEXITY.md), the monomial field of
[TILES §3](TILES.md), and the same classical rational
Subspace Theorem and S-unit equation theorem. The new
algebraic estimate is in §2. We need just one finite ascent
with a bounded number of pieces, without requiring the
observation length divided by n to diverge on that ascent.

## 1. Setup for the algebraic estimate

Use $S=\{\infty,2,3\}$ with normalized absolute values and
binary logarithms. Take finitely many sequences of positive
rational S-units of logarithmic heights $O(n)$. Use also
a finite collection of sequences of nonzero rational labels,
integral outside S and of logarithmic heights $O(n)$.
As in TILES §3 make a diagonal extraction deciding all fixed
rational linear relations among products of labels (one at a
time, including 1) with S-unit monomials, as eventual equalities
or eventual failures. Take limits of all normalized local log
absolute values. Every sequence equality below is eventual.

Quotient the group of S-unit monomials by constant rationals.
As in TILES §3 this quotient is free abelian of finite rank k,
since the original group is finitely generated and the quotient
is torsion free. Choose lifts of a basis and denote the resulting
monomials by $U^a$, $a\in\mathbb Z^k$. Any original monomial
is a fixed rational multiple of one of these. The classical
S-unit equation theorem gives their linear independence over
the rationals as sequences, since a minimal relation would
have only finitely many possible tuples of ratios, contrary
to the extraction. Thus the Laurent polynomial ring
$\mathcal R=\mathbb Q[Z_1^{\pm1},\ldots,Z_k^{\pm1}]$ evaluates
injectively at U, and its fraction field K acts on sequences
by multiplication.

For a monomial and a label b respectively write
$$
 \lambda_v(a)=\lim_n n^{-1}\log_2|U_n^a|_v,\qquad
 \beta_v(b)=\lim_n n^{-1}\log_2|b_n|_v .
$$
Thus $\sum_{v\in S}\lambda_v(a)=0$ and
$h(b)=\sum_{v\in S}\beta_v(b)\ge0$ by the product formula
and integrality outside S. In particular for an integer
label b, $h(b)\le\beta_\infty(b)$. For a nonzero Laurent
polynomial P write $\lambda_v(P)$ for the maximum over
its support. These maxima add under multiplication, since
the top parts multiply without annihilation. Consequently
they extend by subtraction to nonzero rational functions.
Set $\lambda_v(0)=-\infty$. For a nonzero polynomial,
$\sum_{v\in S}\lambda_v(P)\ge0$ by considering a single term.

## 2. A bound on the coefficients of a primitive relation

Let $b_1,\ldots,b_d$ be K-independent labels and
$H=\sum_s h(b_s)$. Suppose another nonzero label y belongs
to their span. Clear denominators to write
$$
                          P y=\sum_s A_s b_s ,                     \tag{2}
$$
with Laurent polynomials $P\ne0,A_s$ having no common
nonunit factor. Such a primitive choice exists by unique
factorization. Put
$$
  \sigma_v(y)=
       \max\left(\lambda_v(P),\
             \max_s(\lambda_v(A_s)+\beta_v(b_s)-\beta_v(y))\right).
$$
We claim
$$
                          \sum_{v\in S}\sigma_v(y)\le H.            \tag{3}
$$
The constant has no dependence on the number of monomials,
the group rank or the spread of the exponents.

### The space of relations inside a box

For a large fixed integer R take the box
$B_R=[0,R)^k\cap\mathbb Z^k$ and use all coordinates
$U^a b_s$ and $U^a y$ for $a\in B_R$. Write $M_R$ for
the set of integer translations t taking the union of the
supports in (2) entirely into $B_R$. The rational relations
among these coordinates as sequences have a basis consisting
of (2) multiplied by $U^t$ for $t\in M_R$.

Indeed every polynomial relation is a multiple of (2)
over K by independence. Its multiplier is a Laurent
polynomial since in reduced form its denominator must
divide all coefficients of (2). For any nonzero multiplier,
the largest and smallest exponents in any coordinate add
under polynomial multiplication. Thus to fit all products
in $B_R$, each translating exponent in the multiplier lies
in $M_R$. Conversely these translates give relations, and
they are independent since the Laurent ring has no zero
divisors. Also $|M_R|/|B_R|\to1$ as $R\to\infty$, including
rank zero with a one-point box.

### Choosing bases separately at the three places

For each v choose a label and a monomial of its coefficient
in (2) attaining
$$
                       \sigma_v(y)+\beta_v(y) .
$$
Here the score of a monomial is its $\lambda_v$ weight plus
the $\beta_v$ weight of its label, using y itself for P.
Break exponent ties by a fixed lexicographic order. Delete
from the box coordinates all translates by $t\in M_R$ of
that chosen column. The remaining coordinates form a basis
over the rationals for the span of the sequences. Indeed
the matrix of translated relations restricted to the deleted
columns is triangular after ordering the translations by
$\lambda_v$ and lexicographic order. Every other term of
the same label lies strictly to one side in that order and
the diagonal is nonzero.

Choose one such basis as coordinates for the Subspace Theorem,
using the basis selected at each place as the linear forms
there. All changes are by fixed rational matrices and hold
eventually for fixed R. The vector avoids each fixed proper
rational subspace eventually by our extraction and independence.
It is integral outside S and has height $2^{O_R(n)}$ after
clearing S-denominators. Thus the limiting normalized log
product over the three bases is nonnegative by the rational
Subspace Theorem, as in [TILES §4](TILES.md). Bounded primitive
heights give finitely many lines, and dimension one uses
the product formula directly.

Before deletion the normalized log product has limit
$|B_R|(H+h(y))$, since the monomials are S-units. For
each translation t, summing the costs of the deleted columns
over v gives precisely $\sum_v \sigma_v(y)+h(y)$ since the
added weights $\lambda_v(t)$ sum to zero. Hence
$$
           |M_R|\left(\sum_v\sigma_v(y)+h(y)\right)
                        \le |B_R|(H+h(y)).
$$
Let R tend to infinity to obtain (3).

### A consequence for one place

Since $\sigma_v(y)\ge\lambda_v(P)$ and
$\sum_v\lambda_v(P)\ge0$, (3) gives, for every s and v,
$$
         \lambda_v(A_s/P)+\beta_v(b_s)
                                  \le\beta_v(y)+H.                \tag{4}
$$

## 3. A finite ascent with small corrections

Use the same independent dictionary and two more labels
z and Z. Assume z is a positive integer sequence and
$Z-z$ is in the span of the dictionary, with either $Z=z$
or $Z-z$ an included label satisfying
$$
                           \beta_\infty(Z-z)+H<\beta_\infty(z).
                                                                    \tag{5}
$$
We show
$$
                        -\beta_2(Z)\le \beta_\infty(z)+H.         \tag{6}
$$
Here and below the dictionary can include 1.

First suppose z is independent of the dictionary over K.
Apply (4) to Z in the enlarged dictionary including z.
The coefficient of z is one. At two this gives
$$
         \beta_2(z)\le\beta_2(Z)+H+h(z).
$$
Since $\beta_3(z)\le0$, (6) follows.

Otherwise apply (2) separately to z and Z with the original
dictionary, writing the polynomials as $P_z,A_{z,s}$ and
$P_Z,A_{Z,s}$. By the real estimate [FULL_LIMIT (7)](FULL_LIMIT.md),
some s satisfies
$$
     \lambda_\infty(A_{z,s}/P_z)+\beta_\infty(b_s)
                                         \ge\beta_\infty(z).
$$
Indeed the real log size of a nonzero polynomial is its
maximum monomial weight up to $o(n)$ in the unnormalized log.
The same holds for a ratio. Apply the triangle inequality to
the representation of z.

Exchange $b_s$ for z in the independent dictionary, possible
because its coefficient in z is nonzero. The coefficient of z
in the resulting expression for Z is
$$
                    R=\frac{A_{Z,s}/P_Z}{A_{z,s}/P_z}.
$$
Either $R=1$ or $\lambda_\infty(R-1)<0$. Indeed by (4) applied
to $Z-z$, the s-coordinate of the difference, when nonzero,
has strictly smaller real weight than the s-coordinate of z
by (5). In particular the coefficient R is nonzero.

Take a primitive relation (2) for Z in this exchanged dictionary.
Call its denominator P and the coefficient polynomial at z
Q, so $R=Q/P$. The polynomials P and Q share a monomial E,
since the top real-weight terms of P cancel in $Q-P$.
At two the new $\sigma_2(Z)$ is at least
$\lambda_2(E)+\beta_2(z)-\beta_2(Z)$ by the occurrence in Q.
At three and infinity it is the corresponding $\sigma_v(Z)$
that is at least $\lambda_v(E)$ by the occurrence in P. Thus
(3) gives
$$
             \beta_2(z)-\beta_2(Z)\le H-h(b_s)+h(z) .
$$
Again using $\beta_3(z)\le0$ proves (6).

## 4. Keeping the cost of the dictionary linear

Assume failure of (1) by a fixed positive amount along a
sequence with $n\to\infty$. Choose a small fixed $\theta>0$,
less than $1/4$. We describe a refinement of the graph
construction in COMPLEXITY §§2–3.

Choose $k\in[\lceil(1-\theta)n\rceil,n)$ with
$p_N(k+1)-p_N(k)=O_D(1/\theta)$ by averaging. In the graph
of observed k-words distinguish **both** all vertices with
indegree different from one and all with outdegree different
from one, and the initial and final vertices. There are still
boundedly many, since a vertex with no incoming arc must be
initial and a vertex with no outgoing arc terminal. Distinct
roads between successive distinguished visits share no arc.
Indeed from any shared arc, backward and forward continuation
until the distinguished endpoints would be unique. Hence
the sum of lengths of the different roads is at most
$$
                      p_N(k+1)\le (D+\theta)n .                   \tag{7}
$$
The last bound extends occurrences to length n where possible
and counts terminal exceptions. Subdivide each road type
in the same way on every occurrence into words of length
at most $\theta n$, using boundedly many parts and preserving
the total in (7).

Use the compression in COMPLEXITY §3 on the original roads,
prior to subdivision. Thus through date $N-k$ we have a
bounded number of pieces beginning in any interval of n
departures, and each is a power of a word from a bounded
list of concatenations of boundedly many roads. Pass to a
subsequence where each underlying length divided by n tends
to a limit.

* For a positive limit, the power exponent is bounded since
  the whole piece has length $O(n)$. Expand it into the
  corresponding subdivided roads.
* For a zero limit, keep powers and if necessary cut into
  powers of the same word of lengths at most $\theta n$.
  Use as many copies as fit at each cut, so there are boundedly
  many parts since the base length is $o(n)$.

After refinement, every piece has length at most $\theta n$
and the number beginning in any n-step interval is still
bounded, with a bound allowed to depend on the subsequence.

For a subdivided road w of length l and grade q, write
its affine rule as $2^l x'=3^q x+C_w$. Use the correction
label $C_w/3^q$. For a power of a short word of length $o(n)$
use instead that word's rational fixed point as in
COMPLEXITY §4. Let $D_n$ clear all the fixed-point denominators
of the short words, so $\log_2 D_n=o(n)$. Multiply all
correction labels and fixed-point labels by $D_n$ and
include 1. Omit zeros. These dictionary labels are integral
outside S. Their individual real weights are at most
$\gamma\theta$, since $C_w\le3^l$. Their total h cost is
at most
$$
                             H_0=\gamma(D+\theta) .               \tag{8}
$$
Indeed $h(D_n C_w/3^q)$ is at most the normalized log of
$D_n C_w$ in the limit since the denominator is an S-unit.
Sum over (7). Each short-word label contributes zero.
We take further subsequences for limits whenever needed.

## 5. Applying the ascent estimate

Put
$$
                   m=\max(B,H_0)+4\theta,\qquad
                   K_0=m+H_0+2\theta .
$$
For $\theta$ sufficiently small in terms of the assumed
violation, the maximum height in binary logs through $N-n$
exceeds
$$
           \big(m+\theta+(\gamma-1)(K_0+2\theta)\big)n+2 .
$$
Indeed the coefficient tends to the right side of (1)
without its vanishing error. Take a maximizing date, the
last date before it below $2^{mn}$, and the first refined
piece boundary strictly after that last low date. Start
there. The starting height is in $[mn,(m+\theta)n+1]$
since each step increases height by at most one. From the
first step after the low date through the maximum, all
states are at least $2^{mn}$, so subsequent per-step rises
are at most $\gamma-1+O(2^{-mn})$. Thus there is room before
the maximum to end the observation at the first piece boundary
at least $K_0 n$ departures after the start. Its length is
between $K_0 n$ and $(K_0+\theta)n$. This uses only boundedly
many pieces.

Denote the initial and final states by X and Y. For each
piece boundary i of this observation let $V_i=2^\ell3^{-q}$
from the prefix length and grade at i, using $V_0=1$. Write
$V_*$ for the final one. Use
$$
                         z=D_n X,\qquad Z=D_n V_* Y .
$$
The difference $Z-z$ is a sum of a bounded number of
correction terms. A subdivided road contributes $V_i$
times its label. A power contributes $V_{i+1}-V_i$ times
its fixed-point label, by the fixed-point identity. Pass
to a subsequence with fixed number and types of pieces.

Apply §1 of this note to these labels and S-units, including
z, Z and, when nonzero, $Z-z$. All required logarithmic
heights are $O(n)$ by the bounds on the start and length.
Use a maximal K-independent sublist of the dictionary, of
cost $H\le H_0$. Then $Z-z$ is in its span. As in
FULL_LIMIT (4), every $V_i$ has real weight at most $\theta$
from the starting height bound and the floor. Thus either
$Z=z$ or
$$
        \beta_\infty(Z-z)\le (1+\gamma)\theta,\qquad
        \beta_\infty(Z-z)+H<m\le\beta_\infty(z).
$$
By integrality of Y and $D_n$ we have $-\beta_2(Z)\ge K_0$.
But (6) gives
$$
        K_0\le-\beta_2(Z)
              \le\beta_\infty(z)+H\le m+\theta+H_0,
$$
a contradiction. This proves (1).

Finally $T(x)+1\le(3/2)(x+1)$, so including the last n
steps costs at most $(\gamma-1)n+1$ in binary log height.
