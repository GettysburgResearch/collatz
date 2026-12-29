# Synchronizing a finite list of small relative offsets

**PROPOSED, written proof.** This strengthens the variable-multiplier
part of [Dictionary](Dictionary.md). Besides its Subspace Theorem
input, we use the classical [unit equation theorem][ESS]. We retain
the notation of that file. In particular identities of sequences
mean eventual identities along the selected subsequence. The proof
does not use the scale-count estimates in this directory.

## Theorem

There is **no** system as in [Dictionary (1)](Dictionary.md)
with $x_j>0$ and the following additional property. For some $\eta>0$
and fixed $j_0$, at each fixed $j\ge j_0$ we eventually have
$$
       |A_{a_j}|\le 2^{-\eta n} x_j,\qquad
       |B_{a_j}|\le 2^{-\eta n} x_{j+1}.                         \tag{1}
$$
The finite list of offset pairs may change with $n$, and each
occurrence may use a new $z_j$. We will apply this to many blocks
of high ordinary states in [Superlinear](Superlinear.md).

The issue is that equal suffix labels no longer imply equal
multipliers. Instead the formal cancellation in Dictionary links
some nearby multipliers by a finite set of ratios of **sequences**.
We separate these links into classes in a finite interval. Each
class carries a contribution to the real state and evolves almost
homogeneously on its own. A class large enough to matter must
repeat one normalized contribution exactly.

## 1. Formal cancellation uses finitely many ratios

Take the subsequence and $Q,D,P_*,P_a,P'_a$ of Dictionary §§2–3.
Put $B_{a_{-1}}=0$, $P'_{a_{-1}}=0$ and
$$
  X_j=x_j+B_{a_{j-1}},\qquad C_j=A_{a_j}+B_{a_{j-1}},\qquad
  L_j=P_{a_j}+P'_{a_{j-1}} .
$$
Then $X_j=C_j+z_jX_{j+1}$ and $L_j\cdot D=Q C_j$.
The formal identity and its arithmetic truncation become
$$
  P_*=\sum_{j\ge0} Z_j L_j,\qquad
  QZ_m X_m=\left(P_*-\sum_{j<m}Z_j L_j\right)\cdot D.             \tag{2}
$$
The weights $w_j=\mathrm{wt}(Z_j)$ increase by at least $c>0$.
Fix an integer $s\ge1$ with $cs$ larger than every weight in
$P_*$ and all possible $L_j$. For $m>s$ and $m-s\le i<m$ write
$R_{i,m}$ for the part of $L_i$ at weights at least $w_m-w_i$.
These rows are from a fixed finite list. By (2), terms of weight
below $w_m$ cancel, giving
$$
                QZ_m X_m=-\sum_{i=m-s}^{m-1}Z_i R_{i,m}\cdot D .  \tag{3}
$$

For each component at each homogeneous weight beyond those of
$P_*$, expand (2) into monomials. It is a vanishing sum of
$c' Z_i U$, with $c'\in\mathbb Q^\times$ and monomial $U$ from
fixed finite lists. The number of terms per sum is bounded,
because there are at most $s+1$ possible indices $i$ at that
weight. Split into minimal nonempty zero subsums in the sequence
field. For each fixed subsum its evaluations are nondegenerate
eventually, by the diagonal subsequence in Dictionary §2.

It follows that there is one **finite** set $\mathcal D$ of
elements of the sequence field such that
$$
    Z_i/Z_j\in\mathcal D
     \quad\text{if indices }i,j\text{ occur in the same
                 minimal subsum}.                                \tag{4}
$$
Indeed divide a minimal subsum by one of its terms. Its monomial
ratios are units in $\langle 2,3\rangle\subset\mathbb Q^\times$,
its coefficients are from a finite set, and the number of
variables is bounded. The unit equation theorem gives finitely many
possibilities for those ratios as rational **numbers**. The case
of just two terms is immediate. By the diagonal choice each
particular ratio that eventually belongs to this fixed finite
set must be eventually constant. Solving for $Z_i/Z_j$ now
also allows the ratio of two monomials $U$ from the fixed list,
giving (4).

## 2. A compactness lemma for a finite interval

Here is the only combinatorics of the proof. In the infinite
sequence of indices $i\ge0$ label position $i$ by
$(R_{i,i+1},\ldots,R_{i,i+s})$, a member of a fixed finite alphabet
(using the same truncation rule for the few initial indices).
Write $\rho_{ij}=Z_i/Z_j$ in the sequence field.

There exists a finite interval of indices arbitrarily far out,
with a partition into classes, and $2^s+1$ pairwise disjoint
windows of $s$ indices inside it, such that

1. throughout the interval, indices with $\rho_{ij}\in\mathcal D$
   are in the same class,
2. in each chosen window the list of labels and the partition
   into classes in relative positions are identical, and
3. for each pair of relative positions in the same class in
   these windows, the value of $\rho_{ij}$ is the **same sequence**
   across the windows. The names of the classes need not agree
   across windows.

To prove this, give the countable set of actual ratio values
the discrete topology and adjoin a point $\infty$ by one-point
compactification. For a finite set one can just add an isolated
point. Take the one-sided array consisting of the labels and
all pairwise ratios. Shift by deleting an initial interval, shifting
both indices of the ratio array. The space of arrays is compact
metrizable, and the shift is continuous. The set of limits of
shifts tending to infinity is nonempty, compact and forward invariant.
Choose a minimal nonempty compact forward invariant subset by
intersection of chains. In it every forward orbit, even starting
from any iterate, is dense by minimality.

In any limit array, having finite (non-$\infty$) ratio defines an
equivalence relation. Finite values are isolated and therefore
hold exactly eventually on a converging sequence of arrays.
This passes the diagonal, inverse and product identities to
finite ratios. Look at the projection onto the first $s$ positions,
including all pairs of them. Its image in the minimal set is
countable and compact, since it uses only finitely many coordinates
of countable range. There is an isolated point in this image by
the Baire category theorem. The preimage is a nonempty open set.
A forward orbit visits it infinitely often, so take $2^s+1$
disjoint windows with this exact projected pattern.

Keep the finite interval of this limit array from the first
chosen window to the last, with the equivalence classes just
defined. Lift the entire interval to a sufficiently late shift
of the original array along a sequence converging to that limit.
All indicated labels and finite ratios agree exactly. All pairs
of different classes avoid the finite set $\mathcal D$, since
their ratios tend to $\infty$ in this topology. This proves
the three properties. The lifted indices are now **fixed** as
the arithmetic sizes $n$ tend to infinity.

## 3. Separate contributions on the chosen interval

Take this interval beyond $j_0+s+1$. Use cuts $m$ from the end
of the first window to the end of the last (a cut is just after
its preceding $s$ indices). For each class $H$ of indices define
$$
   Q Z_m Y_H(m)=-\!\!\sum_{\substack{m-s\le i<m\\i\in H}}
                              Z_i R_{i,m}\cdot D .
$$
By (3) we have $\sum_H Y_H(m)=X_m$. Also
$$
            z_m Y_H(m+1)=Y_H(m)-\mathbf1_{m\in H} C_m            \tag{5}
$$
for each successive pair of cuts. In fact when going from $m$
to $m+1$, include $Z_mL_m$ and remove parts at weights in
$[w_m,w_{m+1})$. These parts of (2) sum to zero in each
component. All their indices are in $[m-s,m]$. By (4) and
property 1 of §2 each minimal zero subsum is monochromatic,
so the removed terms cancel in each class separately.
This proves (5) before evaluating at any size. All finitely
many equalities then hold simultaneously for large $n$.

## 4. Real drift and a repeated profile

Let $m_0$ be the first cut. On this finite interval (1) gives
$$
       X_m/x_m=1+O(2^{-\eta n}),\qquad
       |C_m|/x_m=O(2^{-\eta n}),\qquad
       \frac{Z_m x_m}{Z_{m_0} x_{m_0}}=1+O(2^{-\eta n}).
$$
For the last bound just multiply the ratios from Dictionary (1)
over the fixed interval. Constants can depend on the interval.
Normalize each contribution by
$$
                    V_H(m)=\frac{Z_m Y_H(m)}{Z_{m_0}x_{m_0}} .
$$
Equation (5) implies $V_H(m)=V_H(m_0)+O(2^{-\eta n})$ at all
these cuts, without any assumed bound on individual magnitudes.
At most $s$ classes contribute at the first cut, and the sum
there tends to one. On a subsequence choose a fixed class with
$|V_H(m_0)|\ge1/(2s)$. It must meet every selected window.

Among the $2^s+1$ windows take two with the same nonempty
subset of relative positions belonging to this particular class.
Call the final cuts $m,m'$ and the first such class indices
$i,i'$ in the two windows. Then
$$
               \frac{Z_m Y_H(m)}{Z_i}
                 =\frac{Z_{m'} Y_H(m')}{Z_{i'}}                  \tag{6}
$$
as sequences. Indeed after division by $Z_i$ the defining
formula uses only $Q,D$, the ratios to that index from within
the class in the window, and the indicated truncation labels.
These agree by properties 2 and 3 of §2.

Assume $i<i'$. By (6) and the lower bound on the contribution,
$$
           Z_{i'}/Z_i=V_H(m')/V_H(m)=1+O(2^{-\eta n}).
$$
The left side is $2^a3^{-b}$ with $cn\le a\le C' n$ and
$0\le b\le a$ for some fixed $C'$. This is impossible by the
same Subspace Theorem as in Dictionary. Indeed take the vector
$(2^a,3^b)$, using the two coordinates at the finite places
and replacing the first at infinity by their difference.
The product is $|1-3^b/2^a|\ll2^{-\eta n}$ while the norm is
at most $2^{O(n)}$. Infinitely many such pairs would lie on
one fixed rational line, impossible by unique factorization and
$a\to\infty$. This completes the proof.

[ESS]: https://annals.math.princeton.edu/2002/155-3/p04
