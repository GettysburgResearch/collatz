# An unconditional computable count of low-complexity scales

See [PRIOR](PRIOR.md) for qualitative and quantitative
antecedents, including [rStation 266](https://rstation.ai/problems/collatz/papers/266)
on two-dimensional scale localization.

**PROPOSED written theorem.** A scale j means
$2^j\le n<2^{j+1}$ with $j\ge0$. Use the positive shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$, and $\gamma=\log_2 3$.
Under the notation of [HEIGHT_COST](HEIGHT_COST.md),
for fixed rational $B,D\ge0,\epsilon>0$, there is a
**computable upper bound on the number of scales** admitting
any path and integers $N\ge n$ on the scale satisfying
$$
   x_0\le 2^{Bn},\quad p_N(n)\le D n,\quad
   \max_{i\le N-n}\frac{\log_2 x_i}{n}
     >\gamma\max(B,\gamma D)+\gamma(\gamma-1)D+\epsilon .           \tag{1}
$$
Here only n is required to be on the specified scale. The
path, n and N can be chosen separately on each scale. We
give an algorithm for a bound, without claiming practical
size or an algorithm locating the last exception.

In particular, over **all** escaping starts $x\le2^n$
together, there are at most computably many scales admitting
even one with $p(n)\le D n$. Indeed at such an n one can
continue the observation until (1) holds with $B=1,\epsilon=1$.
Thus one also gets a computable unbounded rate along a
subsequence in the following sense. For each positive integer D
and each starting scale, among a computably bounded number
of consecutive scales at least one has $p(n)>Dn$ for every n
in it on every escape from $x\le2^n$.

We use [Evertse and Ferretti, Annals 177 (2013)](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf),
abbreviated EF, especially Theorem 2.3 and the height bound
for its exceptional space. We use the elementary finite-system
reduction and feasibility method in [COMPUTABLE](COMPUTABLE.md)
but **none of the conditional inputs** there. No recent
preprint or effective S-unit equation theorem is assumed.
The extra step is to allow a field of coefficients of normalized
weight zero, so that unknown constant ratios need never be
identified.

## 1. The finite systems

Use the arithmetic systems in COMPUTABLE §2. To avoid ambiguity
about dependencies, only their definitions (1)–(2) and the
elementary reductions of §5 there are needed. For each such
system there are finitely many rational S-unit variables U
and S-integral labels for $S=\{\infty,2,3\}$, all of binary
log height at most $A n$ with A fixed and computable. The
conditions are
$$
 \begin{split}
          &Z-z=\sum_i P_i(U)b_i,\qquad z\text{ integral},\\
          &\sum_{i,v\in S}\ell_v(b_i)\le H,\qquad
             -\ell_2(Z)\ge\ell_\infty(z)+H+t,\\
          &\ell_\infty(Z-z)+H+t\le\ell_\infty(z)
                    \quad\text{if }Z\ne z .
 \end{split}                                                       \tag{2}
$$
Here $\ell_v(y)=n^{-1}\log_2|y|_v$, $H\ge0,t>0$ are rational,
the $P_i$ are fixed rational Laurent polynomials and the
nonzero labels include the dictionary $b_i$, z and Z.
The difference, if nonzero, is also a label. By
COMPUTABLE §5 it suffices to bound the number of scales on
each of a finite computable list of systems (2). That
reduction uses the graph decomposition, cuts long roads
and short powers into small pieces, and clears the fixed-point
denominators of only the short words. All errors before (2)
have a computable threshold. Count the smaller scales separately.

## 2. Closed tests and their scale costs

Take formal expressions F that are rational linear combinations
of monomials in U times a label or 1. Thus these include
Laurent polynomials. As in COMPUTABLE §3 assign a Boolean
zero flag and three variables $L_v(F)$ in a computably bounded
closed interval to each expression. The interpretation is
$\ell_v(F)$ for nonzero expressions, with dummy zero values
for the others. A computable normalized height bound follows
by summing the log heights of factors for products and adding
the log heights plus one for sums.

Enumerate the following closed tests, each involving only
finitely many flags and rational weak linear inequalities,
using finite disjunctions as needed.

* Include (2), nonzero flags on the designated labels,
  monomials and nonzero constants, the product formula
  $\sum_v L_v(U^a)=0$, nonnegative log sums for S-integral
  labels and nonpositive finite-place logs for z.
* Require equality by zero flags on differences to respect
  addition and multiplication by Laurent polynomials, and
  equal expressions to have equal flags and logs. A product
  of a polynomial and an expression vanishes exactly when
  a factor does. On nonzero branches impose log additivity
  on those products, zero logs for nonzero constants and
  $L_v(F+G)\le\max(L_v(F),L_v(G))$ for nonzero summands and
  sum. Use every positive rational relaxation for the constant
  and triangle tests to allow normalization errors at finite n.
  Each test holds on actual data beyond a computable n, so
  has only computably many exceptional scales.
* For every tuple of expressions $\mathbf F$ of dimension d,
  every system of rational bases of forms $M_{v,i}$, and each
  positive rational $\tau$, impose the following test when
  all the indicated forms are nonzero:
  $$
           \sum_{v\in S,i}L_v(M_{v,i}(\mathbf F))\ge-\tau          \tag{3}
  $$
  **or** some nontrivial rational linear combination of
  $\mathbf F$ from a prescribed computable finite list is zero.
  We now specify the list and bound the number of exceptional
  scales of this test.

For $d=1$ the product formula after clearing fixed outside
denominators gives (3) at sufficiently large effective scales.
Otherwise take the forms of the test at the places of S
and the coordinate basis elsewhere. For each violation of
the displayed inequality on actual data, round the normalized
log absolute values upwards to a rational grid of mesh at
most $\tau/(4d|S|)$. This gives a finite computable set
of possible arrays $w_{iv}$ by the height bounds. Retain
only arrays with $\sum_{i,v}w_{iv}\le-3\tau/4$.
For each, put $\bar w_v=d^{-1}\sum_i w_{iv}$ and
$$
    c_{iv}=(w_{iv}-\bar w_v)/C,\qquad
    Q=2^{Cn},\qquad \delta=\min(1/2,\tau/(4dC))
$$
with C a sufficiently large computable positive integer so
$\sum_v\max_i c_{iv}\le1$. Use zero weights away from S.
This meets EF (2.4)–(2.10), taking the parameter R at least
the total number of different forms, for example $R=4d$.

The twisted height in EF (2.13) is at most
$$
           A_0\, 2^{n\sum_{v\in S}\bar w_v}
                 \le A_0\,2^{-3n\tau/(4d)},
$$
where the integer $A_0$ clears all fixed outside denominators
in the expressions. Indeed the factors inside S are at most
$2^{n\bar w_v}$, and the outside factors multiply to at
most $A_0$. Hence for all sufficiently large n effectively,
the twisted height is at most $\Delta_{\mathcal L}^{1/d}
Q^{-\delta}$, with the fixed computable determinant factor
of EF (2.11).

By EF Theorem 2.3, outside the proper rational space T of
EF (2.21) the possible Q are in a bounded initial interval
and computably many intervals $[Q_i,Q_i^\omega)$ with
computable $\omega$. The first interval has computable upper
bound by EF (2.23). Each further interval meets at most
$2+\lceil\log_2\omega\rceil$ dyadic scales of n, since
$Q=2^{Cn}$. One can always overestimate these constants
by integers. The locations of the intervals need not be known.

Use one fixed rational equation for T in the alternatives
to (3). As explained following EF (2.21), T is computable,
or one can include **all** spaces within the stated computable
height bound of EF Proposition 17.5. For rational spaces the
latter are enumerable by bounded primitive integral Plücker
coordinates. Take the union over the finite grid of arrays
and add their scale counts. This completes the test, including
a computable count of scales where it can fail on any actual
data. In particular the count is uniform over all witnesses
on a scale.

## 3. The coefficient field in a putative full assignment

Suppose all tests hold. As in COMPUTABLE §4 the flags make
the expressions into a rational vector space, with a
torsion-free action of the domain of Laurent polynomials
modulo the flagged equalities. We can localize by its nonzero
elements. Extend log weights to fractions by subtraction.
This is well defined by the product rules, and the triangle
bound persists by common denominators. For every tuple
independent over the rationals we have the basis inequality
$$
       \sum_{v\in S,i}L_v(M_{v,i}(\mathbf F))\ge0                 \tag{4}
$$
for arbitrary rational bases at each place. Indeed the
exceptional alternatives in (3) cannot hold and the
tolerances tend to zero. Initially use (4) only for tuples
of expressions before localization.

Assign to a monomial its **vector** of the three log weights.
In any minimal rational linear dependence among monomials
all weight vectors coincide. To prove this, take as rational
basis all but one of the monomials. At each place remove
instead a monomial of largest weight, which again gives a
basis by minimality. The log sum over the resulting bases
is the negative of the sum of these maxima by the monomial
product formula. By (4) it is nonnegative. The maxima
dominate the weights of every one of the monomials and
each monomial has sum zero. Thus every entry equals its
maximum. Any rational dependence decomposes into a sum of
minimal ones by eliminating a term at a time, so it splits
by weight vector.

Let $\mathcal R_0$ be the ring spanned over $\mathbb Q$ by
monomials of weight vector zero. Every nonzero element of
this ring has log zero at every place. Indeed express it
in an independent sublist of the monomials occurring. At a
single place replace one of those with nonzero coefficient
by the expression. Inequality (4) gives the lower bound zero,
and the triangle inequality gives the upper bound. The
fraction field $K_0$ of this ring therefore has all weights
zero on nonzero elements.

The group of monomial weight vectors is a finitely generated
subgroup of a real vector space and is free abelian of finite
rank. Choose monomials lifting a basis of it. The ring
generated by all monomials over $K_0$ is a Laurent polynomial
ring over $K_0$ in these lifts. Indeed monomials of equal
weight have ratio in $\mathcal R_0$, and representatives
of distinct weights are independent over $K_0$. For the latter
assertion clear denominators and use the splitting of rational
relations by weight vector just proved.

This is why we did not impose a list of possible exact
rational ratios on the monomials. Ratios that have zero
weight in the limit are allowed to be arbitrary elements
of the coefficient field.

## 4. Passing the basis inequality to that field

We need (4) for tuples independent over $K_0$ and systems
of $K_0$-bases, taking entries of the tuples from expressions
localized only at nonzero elements of $\mathcal R_0$.
Clear finitely many denominators there in the tuple and then
in the forms. This changes no logs since the clearing factors
all have weight zero. Thus the tuple entries are original
expressions and the matrix entries lie in $\mathcal R_0$.

For each integer l let $A_l$ be the rational span of all
products of at most l entries of all the matrices, including
the empty product. Its dimension $a_l$ grows at most
polynomially by the count of commutative monomials in a
fixed finite number of entries. Along a subsequence
$a_{l+1}/a_l\to1$ by monotonicity and this growth bound.
Choose rational bases of the two spaces.

Use the enlarged coordinates $u F_i$ for all i and all u
in the chosen basis of $A_{l+1}$. These are independent
over $\mathbb Q$ by $K_0$-independence of the tuple.
At place v take the $d a_l$ expressions
$$
                      u M_{v,i}(\mathbf F)
           \qquad(u\text{ in the basis of }A_l,\ 1\le i\le d).
$$
They are rationally independent since the transformed tuple
is again independent over $K_0$. They are in the rational span
of the enlarged coordinates by the rule for multiplying
entries of $A_l$. Complete by enlarged coordinates to a
rational basis at that place. Apply (4). The displayed
expressions give $a_l$ times the desired sum over the bases
since every u has zero log at every place. The additional
terms have total absolute value $O(a_{l+1}-a_l)$ since
the log weights of $u F_i$ are just those of $F_i$. Divide
by $a_l$ and pass to the subsequence. This proves (4)
over $K_0$.

As a result, for every nonzero Laurent polynomial over
$K_0$ the log at each place is the largest monomial weight
at that place, after collecting terms. Apply (4) over
$K_0$ to its independent monomials, replacing a largest
one by the polynomial at just the chosen place. Use the
triangle bound in the opposite direction. The evaluation
extends to rational functions by subtraction.

## 5. Contradiction and effective scale count

Use the fraction field of the Laurent ring over $K_0$.
Choose a maximal independent sublist of the dictionary
over that fraction field. The proof of HEIGHT_COST §§2–3
works now with $K_0$ as the coefficient field for the
polynomials and for the finite-dimensional box spans.
In detail, rank-one relations are generated by a primitive
Laurent vector by unique factorization over a field.
Each rational basis argument on the box is now a $K_0$-basis
argument, valid by §4 here. The entries of the box tuples
are monomials times independent labels and require no
localization beyond $\mathcal R_0$. The computation of the
cost of the deleted columns and the exchange of z into a
basis use the same additive monomial weights. In taking
the leading real part of a polynomial one collects equal
monomials over $K_0$ first. Its real evaluation was proved
at the end of §4. Thus HEIGHT_COST (6) holds with H the
upper bound in (2), contradicting the last inequality on
$-\ell_2(Z)$ there, interpreted with the assigned logs.
One may add 1 to an empty dictionary at zero cost.

This contradiction concerns a countable collection of closed
tests on a compact product of Boolean sets and closed bounded
intervals. Some finite initial list is already inconsistent.
As in COMPUTABLE §4, search successive finite lists, checking
each by enumeration of flags and alternatives and rational
linear feasibility. The search terminates. Sum the computed
exceptional-scale counts of the inconsistent list. On any
scale admitting actual data, at least one of its tests must
fail, so this sum bounds the number of such scales. Finally
sum over the finite systems of §1 and add the indices below
the elementary cutoffs. This proves the claim for (1).
