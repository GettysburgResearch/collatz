# Integrating symmetric tensors away from close indices

**Proposed algebraic lemma.** This is the small-characteristic step
in [TENSORS](TENSORS.md). Ordered partition rank decompositions
cannot just be divided by a factorial to obtain formulas for
polynomials in characteristic three. We give the argument over
any fixed prime field $K=\mathbb F_p$.

Let $I_n$ be finite sets whose elements i have integer positions
$c(i)$, with at most a fixed number of indices at each position.
The variables $u_i$ below will eventually be bounded-width
functions of the digits near $c(i)$. A **sum of order at most j**
is a sum of arbitrary functions, each depending on at most j of
the $u_i$. We do not bound how many summands occur. Coefficients,
functions and sets may vary with n. A bounded list of sums means
the length of the list is bounded independently of n.

Fix $s\ge2$. Let $T_n$ be symmetric coefficient arrays on $I_n^s$.
Assume off the diagonals of width W they agree with tensors of
bounded partition rank. Explicitly, when all $|c(i)-c(j)|>W$
between different slots, each entry is a sum of boundedly many
products of two functions on complementary nonempty sets of
slots. The two functions need not be symmetric. Then on an
infinite subsequence we have the following description of
$$
             \sum_{S\subset I_n,\ |S|=s} T_n(S)\prod_{i\in S}u_i . \tag{1}
$$
Up to terms containing a pair at bounded distance or an index in
a bounded exceptional set, its coefficients in K are sums of
boundedly many **unordered** product formulas. Each formula is
a product of elementary symmetric functions of the lists
$$
           \left(A(R)\prod_{i\in R}u_i\right)_{|R|=r},
                      \qquad 1\le r<s,                              \tag{2}
$$
and optionally a sum $\sum_{|D|=t} C(D)\prod_{i\in D}u_i$ with
$t<s$. Each elementary symmetric function has degree at most s.
The total weighted degree is s, weighting each list by r and the
optional sum by t. Only the coefficients of squarefree monomials
at separated indices are asserted to agree. Overlaps in the
product formulas count as distance zero. The subsequence
assertion applies to every starting subsequence.

## 1. Arrays modulo the exceptional positions

Fix a nonprincipal ultrafilter on the sequence indices. All
equalities below concern an ultrafilter-large set of n. For a
finite nonempty slot set B, form the K-vector space $\mathcal T_B$
of sequences of arrays on $I_n^B$ modulo the following subspace.
An array is zero in this quotient if it vanishes whenever the
positions in the tuple are pairwise farther apart than some
constant and every index avoids a set $E_n$ of bounded cardinality.
The constants and sets may depend on the array. We use
$\mathcal T_\varnothing=K$, since sequences of scalars have a
unique ultrafilter value in the finite field. One could instead
pass repeatedly to subsequences. The ultrafilter lets us take
finite linear combinations and make the zero decisions in the
same vector spaces throughout.

Products on disjoint slot sets are well-defined in this quotient.
Permutations of slots act by transport. Every permutation-invariant
element has a symmetric representative. Indeed take the union of
the finitely many exceptional sets and the maximum of the widths
for all the symmetry identities, then set the array to zero on
the excluded tuples. We use the further quotient
$$
   Q_B=\mathcal T_B \Big/
       \sum_{\varnothing\ne D\subsetneq B}
            \mathcal T_D\mathcal T_{B\setminus D}.
$$
The denominator is the span of products, so equality modulo it
always involves only a finite number of product expressions.
For one slot the denominator is zero.

## 2. Uniqueness of the coefficient of a largest block

Work with expressions for an array T on s slots as finite sums of
products over partitions of the slots, with every part of size
at most r. For $|B|=r$, discard terms not having B as a part.
In the remaining terms project the factor on B to $Q_B$, keeping
the product on the other slots as an element of $\mathcal T_{B^c}$.
The result
$$
                  D_B T\in Q_B\otimes_K\mathcal T_{B^c}             \tag{3}
$$
is independent of the expression.

It suffices to start with an expression for zero. Resolve the
classes on B in a finite independent list, choosing array
representatives $A_1,\ldots,A_h$. The differences between the
original factors and the chosen combinations split into smaller
products in $\mathcal T_B$. We now have a representative identity
$$
              0=\sum_i A_i(x_B)C_i(x_{B^c})+\text{split terms}
$$
on separated tuples away from boundedly many exceptions. Every
split term meets B in at least two parts, since r was maximal.
If some $C_i$ is nonzero in the quotient, choose for each n
where possible a tuple on $B^c$ witnessing its nonvanishing
with the required separation and avoidance. This works on an
ultrafilter-large set, since otherwise $C_i$ would be zero.
Fix those tuples. The values of all $C_j$ then become fixed
scalars on an ultrafilter-large set. The additional forbidden
indices for B near the fixed positions have bounded cardinality
by the hypothesis on c. Each split term restricts to a product
on at least two nonempty parts of B. Passing to $Q_B$ contradicts
the independence of the classes of the $A_i$. The case of an
empty complement is immediate. This proves (3).

For disjoint r-sets $B_1,\ldots,B_k$ one may iterate (3) on the
remaining coefficient. Indeed the remaining arrays still have
expressions with parts of size at most r, and the operation is
linear on that subspace. Thus the coefficient in
$$
         Q_{B_1}\otimes\cdots\otimes Q_{B_k}\otimes
                  \mathcal T_{[s]\setminus\bigcup B_j}               \tag{4}
$$
is well-defined. The recipe keeps precisely terms having all
these parts. It is equivariant under every relabeling of slots.

## 3. Unordered extraction

Start with the assumed partition rank representation of T in
$\mathcal T_{[s]}$. In particular the largest allowed part size
r is strictly less than s. Let k be the largest number of
r-parts used at once. Consider (4) for a particular unordered
collection of k disjoint r-sets. By invariance of T it is fixed
by independent internal permutations of the r-sets, by
permutations of the remaining slots, and by permutations of
the k equal-sized sets interchanging tensor factors. This uses
no averaging.

For internal symmetries, invariance in a single tensor factor
means the coefficients in that factor lie in its fixed
subspace, as is seen by expanding in a basis of the other
factors. Taking the factors one by one, choose a common finite
independent list of **invariant classes** in $Q_{[r]}$ for the
first k slots of (4), with slot sets identified with $[r]$.
Resolve (4) in this list. The coefficient for each ordered list
of k labels is a symmetric array class on the remaining slots,
and depends only on the multiset of labels. Equivariance gives
the same description for every placement of the k parts.

Here an invariant class in $Q_{[r]}$ need not a priori lift to
a symmetric array. We only need the span of the classes actually
used by (4), namely its first-factor span under contraction in
all other tensor factors, which by symmetry is also the span in
any of the k factors. **It has symmetric lifts.** To see this,
first consider $D_B T$ alone. Write it as
$\sum_i q_i\otimes C_i$ with both families independent. In a
representative identity as in §2 take T itself symmetric.
The vectors $(C_i(z))_i$ from allowed specializations z of the
complement span the entire finite-dimensional coefficient space,
using ultrafilter values. Otherwise a nonzero linear combination
of the $C_i$ would vanish on every allowed specialization, hence
would be zero by the witness argument of §2. Fix a basis of these
value vectors. Each corresponding specialization of T is a
symmetric array on B whose class is $\sum_i C_i(z)q_i$.
Taking inverse linear combinations supplies symmetric lifts of
all $q_i$. Iterating (3) only contracts or acts on the other
factors, so the required first-factor span in (4) lies in this
same space. This avoids any assertion that taking fixed points
commutes with quotients in characteristic p.

Choose these lifts and symmetric representatives for the remaining
coefficient arrays. For each multiset of k labels, sum over every
unordered collection of k disjoint r-sets and every distinct
assignment of those labels to the sets, with the coefficient
array on the complement. Each assignment occurs **once**. The
result has the prescribed (4) for every placement. Subtracting
leaves an expression with fewer than k parts of size r per term.
For detail, in the original expression group terms by the k
r-parts, expand their factors in a common basis of all classes
used in $Q_{[r]}$ extending the chosen list, and use the same lifts
for matching classes. Permuted placements can be handled separately.
Each replacement error splits one r-part. Terms retaining k parts
cancel in the quotient exactly by equality of their coefficient
arrays in (4). This cancellation holds for the whole complement
array, regardless of the representative we chose for it.
When (4) is zero the same expansion simply drops all the leading
terms. Repeat downwards in k and then r. For $r=1$ this ends
with no parts left. Each step has finitely many terms and there
are only finitely many steps.

Passing to the squarefree coefficients of (1), each unordered
choice just made is exactly the product of (2) with elementary
degree equal to the multiplicity of each label, times the sum
on the remaining slots. This proves the claim. Only finitely
many exceptional sets, widths and identities are used in the
resulting equality, so it holds on an infinite subsequence in
the ordinary sense.

## 4. Lifting the coefficient identity

For application let each $u_i$ be an integer-valued function on a
window of trits of bounded diameter based at $c(i)$. Consider a
sum with the coefficients of (1) lifted arbitrarily to integers,
evaluated modulo $p^v$, $v\ge1$. Lift the factors in §3 to integers
as well. On good squarefree monomials the residual coefficients
are divisible by p. Thus the residual at order s has denominator
$p^{v-1}$ after division by $p^v$ in a phase. Every term at a
close pair, including a repeated index in the expansion, can be
regarded as a term on at most $s-1$ windows by enlarging their
width by a constant. Terms involving one of the boundedly many
exceptional indices are sums of boundedly many products of a
single variable and a sum of order at most $s-1$, by assigning
each such term to its first exceptional index.

Modulo $p^v$ each elementary symmetric function of degree
$k\le s$ in (2) depends only on the counts of each value modulo
$p^v$ in its list, with the counts themselves taken modulo
$p^{v+\lceil\log_p s\rceil}$. Indeed its value is the coefficient
of $z^k$ in the product of $(1+az)^{n_a}$ over residue values a.
Increasing $n_a$ by $p^M$ for $M=v+\lceil\log_p s\rceil$ does not
change this product through degree k modulo $p^v$, since
$j\binom{p^M}{j}=p^M\binom{p^M-1}{j-1}$ for $1\le j\le k$.
Every count is a sum of order at most r. Hence the exponential
of all the extracted products and exceptional terms together
is a function of boundedly many sums of orders at most $s-1$
in cyclic p-groups of bounded order. Its finite Fourier expansion
is a bounded linear combination of phases of that lower order.
No factorial is inverted, including in the lifting step.

[CountPeriod.lean](CountPeriod.lean) proves the needed congruence
for $\binom{n+3^{h+v}}k$ and $\binom n k$ modulo $3^v$ for all
$k\le3^h$. The tensor decomposition and Fourier argument are
written proofs.
