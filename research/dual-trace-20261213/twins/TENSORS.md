# Every fixed Gowers norm on ternary addresses

**Proposed written theorem.** Let $f:\mathbb N_{>0}\to\mathbb C$
be bounded with ordinary mean b and $f(Tx)=f(x)$ except for
finitely many x, where $T(2x)=x,\ T(2x+1)=3x+2$. Set
$$
  F_N(v)= f\left(1+\sum_{i<N}3^i[v_i]\right)-b,
                    \qquad v\in\mathbb F_3^N.
$$
Then for every fixed positive integer k,
$$
                 \|F_N\|_{U^k(\mathbb F_3^N)}=o(1).                \tag{1}
$$
Use probability normalization. More generally, the correlation
tends to zero uniformly against
$$
 \exp\left(\frac{2\pi i}{3^v}\sum_\alpha
                     g_\alpha(\text{at most s trits})\right)        \tag{2}
$$
for fixed $v,s\ge1$. The $g_\alpha$ are **arbitrary** integer-valued
functions, can use different sets of trits at different summands
and can depend on N. The number of summands is unrestricted.
This also covers s windows of bounded width, by increasing s.

The proof of (2) uses the merger input of [DIGITAL](DIGITAL.md)
and two tensor theorems below. For (1) we also use the
[Tao–Ziegler inverse theorem](https://arxiv.org/abs/1101.1469).
Indeed a nonclassical phase polynomial of degree at most $k-1$
has the form (2) up to a constant. One direct check is to expand
its additive phase in $\mathbb R/\mathbb Z$ by inclusion-exclusion
over the nonzero coordinates. Terms involving at least k distinct
coordinates vanish by taking one difference in each. For a
translation difference D, $(1+D)^3=1$, so $3D=-3D^2-D^3$.
Each multiplication by 3 therefore raises the minimum number
of differences in a nonconstant anchored coefficient by at least
one. Thus $3^{k-1}$ kills all these coefficients. The case $k=1$
is just the mean.

## 1. The induction

Consider sums using at most s windows of diameter at most w per
summand. Allow denominator $3^v$ on the terms using s windows
and any fixed $3^V$ on lower-order terms. We prove uniform
orthogonality first by induction on s, and for each s by
induction on v, allowing all fixed w and V at every step.
When $v=0$ the terms of order s disappear. For $s=1$ this is
[QUADRATIC §§1,5,6](QUADRATIC.md), including the local-phase
case, and for zero windows it follows from the mean.

Suppose a phase with $s\ge2,\ v\ge1$ has correlation bounded away
from zero along a sequence. As in QUADRATIC §1, freeze a slowly
growing number of low trits, retaining correlation. This preserves
the stated format. Apply the matched-dilation inequality to get
fixed $m=2^a>1,\ b'\ge0,\ \gamma>0$ and
$$
   |\mathbb E_{0\le t<3^N} e(A(mt)-B(t))|\ge\gamma ,                 \tag{3}
$$
where $e(u)=\exp(2\pi i u)$, B is the retained **additive**
phase and A shifts its trits upwards by $b'$. All phases are
read modulo one.

Use the one-trit integer basis $1,\mathbf1_{x=1},\mathbf1_{x=2}$
and multiply across trits. This is a basis over every coefficient
ring here by successive subtraction at zero. Expand each
summand, covering each resulting monomial by the minimal number
of width w windows, greedily from the leftmost remaining trit.
Only terms requiring s windows are needed at the top order.
Each of their s parts is a **feature**, a nonempty product of
one-trit indicators at distinct positions of diameter at most w.
Index features by i and let $c(i)$ be their leftmost position.
Only boundedly many occur per position. Record the coefficient
numerators of order s for A modulo 3 as a symmetric tensor T
on the features, indexing each unordered monomial on s parts
by every ordering of its greedy parts. Put zero in unused
entries. There is no factorial in this convention.

We will show that T agrees away from bounded distances with
a bounded partition rank tensor, omitting boundedly many end
positions. The same then holds for B by the shift. The
[unordered integration lemma](DIVIDED.md) §4 replaces the
order-s phase by a residual with denominator $3^{v-1}$ times
a bounded linear combination of lower-order phases with new
fixed width and denominator bounds. More precisely this
replacement is an identity for the exponentials on an
infinite subsequence. Any omitted endpoints are among the
exceptional features in that lemma. The triangle inequality
and induction give the contradiction. The rest of the proof
establishes the required tensor estimate.

## 2. A bias bound with nonuniform inputs

Let M be an s-linear tensor over $\mathbb Z/3^v$, each of its
spaces a direct sum of free blocks of bounded dimension. In
each block take an independent uniform draw from zero and the
coordinate unit vectors, and subtract an independent copy.
Let $X_1,\ldots,X_s$ denote the groups of all such differences.
If
$$
          |\mathbb E e(M(X_1,\ldots,X_s)/3^v)|\ge\delta>0,
$$
then the tensor $\bar M$ reduced modulo 3 has bounded partition
rank over $\mathbb F_3$. The bound depends only on $\delta,s,v$
and the bound on block dimension.

First fix all but two groups. If the resulting matrix has rank R
**modulo 3**, the absolute average in those two groups is at
most $\theta^R$ for a fixed $0<\theta<1$. This is the argument of
QUADRATIC §2. In the group averaged first, the characteristic
function is strictly below one uniformly on nonzero block
frequencies over the ring, by the zero and unit vectors. A
nonzero frequency modulo 3 suffices. In the other group the
pivot argument only uses reduction modulo 3, where the support
differences span. The same estimate over the field holds when
one or both groups are instead independent uniform field
vectors, with a possibly larger $\theta<1$.

The conditional average for two completely uniform field groups
and the **reduced** matrix is $3^{-R}$. Since
$\theta^R\le (3^{-R})^\alpha$ for some $0<\alpha\le1$, Jensen's
inequality shows that reducing all groups modulo 3 and replacing
this pair by uniform field vectors leaves bias at least
$\delta^{1/\alpha}$. Repeat over pairs until every group is
uniform, reusing an already uniform group if needed. Thus the
ordinary analytic rank of $\bar M$ is bounded. Apply the
[partition rank theorem of Milićević](https://arxiv.org/abs/1902.09830)
(also obtained by Janzer). Only a qualitative bound is used.

## 3. Exposing an interior feature

Use disjoint variable blocks of input trits of fixed length L
with gaps of at least w trits. Condition on all exterior input
and on both boundary carries of each block as in QUADRATIC §5.
Represent each variable block by zero and coordinate unit vectors,
one point per allowed input. Every function on that alphabet is
affine in this representation. Use the same alphabet for both
the input and the output of multiplication by m.

Take $L,D,J,H$ from QUADRATIC §5 with exponent parameter 1.
For each block consider the vector of **all** input and output
features contained within the block, evaluated over $\mathbb F_3$.
The span of differences of these vectors contains a pure output
unit vector for each feature with leftmost position $D+J$
relative to the block.

Indeed a linear functional vanishing on differences would give
a constant joint sum of two local functions on the allowed
interval. By the proof in QUADRATIC §5, the indicated output
trit would be inactive. Every coefficient containing that trit
then vanishes by uniqueness in the indicator basis. The
annihilator criterion proves the assertion. In particular each
such pure direction can be obtained by a linear substitution
in the reduced alphabet coordinates. This holds for **every**
conditioning on feasible carries.

## 4. The separated tensor estimate

Take sets $I_1,\ldots,I_s$ of features, with all their leftmost
positions separated by more than $G=3L+3w$ even within each
set, excluding positions within $L+b'+w$ of an endpoint.
Place one block at each of these positions with the chosen
feature as in §3, and group blocks according to the sets.
Choose a conditioning retaining bias at least $\gamma$ in (3).
The blocks are independent and each uniform on its allowed
interval. Exterior outputs are fixed as well.

Take one independent-copy difference in every group, by the
usual s applications of Cauchy–Schwarz. The resulting exponential
mean is at least $\gamma^{2^s}$. Every term using fewer than
s windows has disappeared, since a window can touch only one
variable block. In a surviving term, exactly one feature
touches each group, and that feature meets only one block.
Exterior trits can simply be evaluated. The full difference
is therefore multilinear on the alphabet differences, with
denominator $3^v$. Section 2 bounds the partition rank of
the resulting tensor modulo 3.

Restrict that tensor in each argument to the pure output
directions supplied by §3, one per selected block. Input
terms vanish. A feature meeting the exterior cannot restrict
to the selected feature, because the selected feature lies
more than w trits inside its block. So the surviving entries
are exactly
$$
                          T|_{I_1\times\cdots\times I_s}
$$
up to a common sign. The s features are so far apart that their
greedy decomposition is unambiguous. They were recorded on
unordered monomials, hence each term enters once. Partition
rank does not increase under separate linear substitutions
in its slots. This proves the bound.

## 5. From separated sets to a global completion

The [Karam theorem](https://arxiv.org/abs/2207.08030), Theorem
1.7 for partition rank, says that if every restriction to
pairwise disjoint index sets in the s slots has bounded partition
rank, then one can change entries with repeated indices to
obtain bounded partition rank. To use it with a **distance**
condition, take an integer $P>4s(G+1)$. Split the features in
each slot by their leftmost position modulo P and their shape
(the indicator pattern relative to that position). There are
boundedly many choices of a tuple of these classes.

For any such tuple, choose a common shift of the partition of
the integer line into consecutive length P intervals so that
every selected residue is more than G positions from the ends
of its interval. At most $2s(G+1)$ shifts are forbidden. In
each slot there is at most one selected feature per interval.
Use the interval numbers as the common index set, padding
missing entries by zero. Restricting to pairwise disjoint
sets of interval numbers now satisfies §4, also within each
slot. Apply Karam to obtain a bounded partition rank completion
for these classes. It agrees whenever positions are pairwise
more than P apart. Pull back and extend by zero outside the
classes, then sum over the bounded number of class tuples.
This proves the asserted completion, and finishes the proof.

## 6. Consequences and limit of the method

For any fixed dimension d evaluate the label on all
$3^d$ addresses $x+\sum_{i\le d} a_i h_i$ for
$a\in\mathbb F_3^d$, with $x,h_i$ independent uniform vectors.
Their component labels approach independent draws from the
component density law under the density input in DIGITAL.
In fact each linear form has a coefficient vector nonproportional
to every other one. To bound a product with a centered factor,
put each other form in a separate group. For each of these,
take a direction killing that form and giving coefficient one
for the centered form. Repeated Cauchy–Schwarz bounds the mean
by a constant times the centered $U^{3^d-1}$ norm. Expand
around the means and truncate to finitely many components as
in DIGITAL. For d zero use just the mean. This concerns fixed d,
with no rate in d or N.

The result applies equally to labels with a finite defect set.
For example a label recording whether a particular small value
is ever hit is invariant outside that value. The theorem gives
no positive lower bound on the density of any component and
does not distinguish a single component from several with
independent labels on random flats. No conclusion about the
fate of a specified starting integer follows from (1) alone.
