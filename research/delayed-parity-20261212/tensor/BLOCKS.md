# The multipartite cost of an ordinary parity test

**PROPOSED.** This extends [WIRES](WIRES.md) to arbitrarily
many fixed registers. Despite the order of the bits, the
answer is a sum of widths of nested point sets. The lower
bounds use [CODES](CODES.md), hence the external modular
flat and boundary flux inputs from OpenAI. The upper
construction uses only finite Fourier transforms and ordinary
parity counting.

## 1. Statement

Use [PROFILE](PROFILE.md) and retain its notation
$a=\tfrac12\log_2 3,\ c=1-a$. Split the n steps into
consecutive blocks of the following lengths as fractions of n.
Use fixed fractions, flooring all cut positions on multiplication
by n.

* Prefix blocks $1,\ldots,m$ end at
  $0<r_1<\cdots<r_m<1$. Write $r_0=0$ and
  $\lambda_i=r_i-r_{i-1}$. Require $\lambda_i>a r_i$.
* The central block runs from $r_m$ to s, with
  $r_m<c s,\ s-r_m>c(1-r_m)$.
* Tail blocks $1,\ldots,h$ run from $s=s_0$ to
  $s_1<\cdots<s_h=1$. Write $\mu_j=s_j-s_{j-1}$ and
  require $\mu_j>c(1-s_{j-1})$.

Here m,h are positive. For example $r_1=1/50,r_2=1/8$,
$s=3/4,s_1=9/10,s_2=1$ work. Place the prefix, central
and tail registers at distinct fixed points
$P_1,\ldots,P_m,O,Q_1,\ldots,Q_h$ in Euclidean space.
For a set I of points, $\Delta(I)$ is its Gaussian width
normalized as in CODES, half the convex hull perimeter in
the plane. Put
$$
 \mathcal W=
    \sum_{i=1}^m a\lambda_i\Delta(\{P_i,\ldots,P_m,O\})
    +\sum_{j=1}^h c\mu_j\Delta(\{O,Q_1,\ldots,Q_j\}).               \tag{1}
$$

**Theorem.** For any endpoint predicate with
$\|A_n(E)\|_F^2=2^{cn+o(n)}$, the sharp cost per step
for the sums of local restrictions of products of shared
indices in WIRES, with both errors as in PROFILE (3), is
$\mathcal W$. The following versions hold.

* Every such Z has spectral supremum
  $\mathcal P(Z)\ge n\mathcal W-o(n)$, and the bound on
  the maximum summand cost follows. This allows either
  both errors or arbitrary complex Z with no divisible error.
* Integral Z with zero divisible error and matching maximum
  cost is attainable.
* Even for unrestricted complex arrays X, any fixed deficit
  $\mathcal P(X)\le n(\mathcal W-\delta)$, $\delta>0$,
  forces absolute Frobenius cosine $2^{-\Omega(n)}$ or smaller
  with $A_n(E)$. The same statement holds when the entries
  of the test have arbitrary unit phases depending on the
  terminal state.

Consequently for the short suffix event of PROFILE §5 and
error measured against the central reference, the cost is zero
under convergence, and the whole of (1) is necessary under
any failure. This last implication uses the written arguments
of [SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md).
The signed tensor from the [single-bit test](../bit/README.md),
with sign $+1$ for an odd output and $-1$ otherwise, has the
full cost regardless of cancellation in its sum. On each
typical box below that sign is local to the last register.
Its scalar sum cannot be recovered from the cost bound alone.

## 2. Reduction to boxes

Use the local typicality masks of PROFILE §2 and partition
as in WIRES by copy tag, block grades and final y. They make
all the states at date t at most $2^{c(n-t)+o(n)}$, and
every intercept on a block of length u at most $2^{u+o(n)}$.
There are $2^{o(n)}$ disjoint boxes. The grades can be
enforced by local coordinate selections. The last word
determines y from its residue modulo three to its grade
by PROFILE (5), because $y\le2^{o(n)}$ and the last block
has positive length fraction.

Write $t_i=\lfloor r_i n\rfloor$, and $K_i$ for the
cumulative grade through prefix i. For the state z at $t_m$
the full prefix requires
$$
                  x=2^{t_m}3^{-K_m}
                               (z-C_{\rm prefix}/2^{t_m})
$$
to lie in the selected window, including the octave if used.
Delete the $2^{o(n)}$ possible z near its scaled endpoints
where membership might depend on the intercept. This loses
at most $2^{c r_m n+o(n)}$ true words over all boxes, because
for each z the number of possible prefixes is bounded by
PROFILE §2 and the remaining word is then determined.
After this deletion, the interval check depends only on z.

## 3. Code at the prefix

Use the cyclic groups $G_i=\mathbb Z/3^{K_i}\mathbb Z$.
Map a local prefix word $u_i$ to
$$
                 d_i=2^{-(t_m-t_{i-1})} C_{u_i}\bmod3^{K_i}.
$$
By the affine formula the residue required at the end of
the entire prefix is
$$
         d=\sum_{i=1}^m3^{K_m-K_i}d_i\bmod3^{K_m}.                 \tag{2}
$$
There are at most $2^{(\lambda_i-a r_i)n+o(n)}$ words at
each local label $d_i$, since the residue fixes the intercept
modulo $3^{K_i}$, the intercept is at most
$2^{\lambda_i n+o(n)}$ and the grade is fixed. The strict
condition on $\lambda_i$ makes the exponent positive.

Write v for the central word and $z_0$ for its output at
date $\lfloor sn\rfloor$. As in WIRES §1, v alone determines
$z_0$ by a residue modulo three to the central grade, since
$z_0\le2^{c(1-s)n+o(n)}$ and $a(s-r_m)>c(1-s)$.
It therefore determines its inverse start z and can test
positivity, integrality and window membership. Its prefix
label must be $d=z\bmod 3^{K_m}$. There are at most
$2^{(cs-r_m)n+o(n)}$ such v per pair $(d,z_0)$ by the
modulus three to the grade through the central block.

## 4. Code at the tail

Let $z_j$ be the state at date $\lfloor s_j n\rfloor$
for $0\le j\le h$, so $z_h=y$. Retain only states satisfying
the bounds in §2. On each tail block impose the chosen
grade, typicality and deterministic transition
$z_{j-1}\mapsto z_j$. A **single** local tail word determines
its $z_{j-1}$ because it fixes a class modulo two to its
length, larger than the range of this state under the strict
condition on $\mu_j$. Conversely the state determines all
later words.

For each possible $z_j$, list in increasing order its
admissible predecessors $z_{j-1}$. There are at most
$M_j=2^{c\mu_j n+o(n)}$ choices by the fixed-grade
intercept count of PROFILE §2. Use integer upper bounds
of this size even if the true maximum is smaller. Encode
each choice by its position $e_j\in[M_j]$. Since the final
state is fixed, each retained word at tail site j gives a
tuple $(e_j,\ldots,e_h)$, and each such tuple recovers
the word if the inverse choices are valid. A central word
also gives $(e_1,\ldots,e_h)$ via $z_0$, or can be discarded
when that state does not reach y with the prescribed masks.
Use arbitrary cyclic group structures on the alphabets
$[M_j]$.

Thus the whole box is obtained from the product of the
prefix subgroup (2) and independent shared indices
$e_j$ on $\{O,Q_1,\ldots,Q_j\}$. Each register uses a
local subset of its label set with arbitrary local
multiplicities as bounded in §§3–4. Conversely every such
local combination satisfying the subgroup equations gives
a genuine ordinary word. Indeed the central label fixes
$z_0$ and z, the tail codes enforce the chosen deterministic
path to y, and (2) gives precisely the prefix legality
condition (5) of PROFILE. Positivity and the original window
have already been checked.

## 5. Cost and number of labels

Denote this product code by C and its indicator tensor by Y.
The prefix code is equivalent over the complex numbers up to
a nonzero scalar and local unitary maps to a product of shared
indices. To see this Fourier transform d and inverse transform
each $d_i$. Character orthogonality in (2) leaves one uniform
summation index $t\bmod 3^{K_m}$ at O and its reductions
$t\bmod 3^{K_i}$ at the prefix sites. Splitting t into base
three digits gives independent indices of dimension
$3^{K_i-K_{i-1}}$ on $\{P_i,\ldots,P_m,O\}$ with $K_0=0$.
Thus the Gaussian cut value, which uses only ranks, is
$n\mathcal W+o(n)$. This use of Fourier transformation to
compute ranks and prepare Y does not apply it to either error.

Local subsets and multiplicities are implemented by mapping a
label to the sum of its word vectors or to zero. This gives the
claimed upper bound by summing over the boxes. The approximation
itself has integral entries. Each fixed word tuple has only
one dictated label tuple.

For the lower bound it matters that there is no exponential
slack in the number of entries of these constructions. Let M
be the product of the upper bounds on the multiplicities at the
prefix and central sites, rounded up, with multiplicity one
at the tail. Then
$$
 \begin{aligned}
  n^{-1}\log_2 |C|&=
              a\sum_i r_i+c(1-s)+o(1),\\
  n^{-1}\log_2 M&=\sum_i(\lambda_i-a r_i)+cs-r_m+o(1).
 \end{aligned}
$$
In particular $M|C|=2^{cn+o(n)}$. The sole assumption on the
support size is exactly at this exponential scale.

## 6. Lower bounds

Select a box containing $S=2^{cn+o(n)}$ ones and squared
error $o(S)$ as in PROFILE §3. Pad the local label fibres
to the stated upper bounds with zero coordinates. For
each label at each site independently sample one representative.
The expected number of surviving ones is $S/M$, and the expected
squared norm error is $o(S/M)$. As before some choice gives
at least $S/(2M)$ ones and relative norm error tending to zero.
The selection and padding preserve both grids. The retained
ones form exactly a local restriction of C as in
[MASKS](MASKS.md), of density $2^{-o(n)}$ by §5. Apply that
lemma and CODES (2) for the desired spectral lower bound.

For the cosine assertion suppose on a subsequence the cosine
is $\gamma=2^{-o(n)}$ and normalize X to Frobenius norm one.
Choose the typical masks slowly enough that the squared norm
of discarded target entries is $o(\gamma^2\|A_n(E)\|_F^2)$.
Indeed for each fixed positive deviation fraction the number of
bad entries has a fixed exponential deficit. Otherwise that
subfamily would itself contradict PROFILE (6) on a subsequence.
Use diagonalization. The boundary deletion in §2 already has
a fixed deficit.

By Cauchy–Schwarz at least one retained box has absolute
inner product at least $2^{cn/2-o(n)}$ since there are just
$2^{o(n)}$ boxes. Restrict X to that box including all
the local masks, and absorb any fixed terminal phase into X.
After random representative selection as above and zeroing
the missing labels locally, the expected inner product with
**all** of Y is the original box inner product divided by M.
Indeed on the local labels precisely the code equations describe
the target. The expected squared norm of the selected X is
at most $1/M$. It follows that for some selection its cosine
with Y is at least
$$
                 2^{cn/2-o(n)}/\sqrt{M|C|}=2^{-o(n)} .
$$
Otherwise bound each inner product by its cosine times its
two norms and take expectations. Apply CODES (4) and
monotonicity to contradict any fixed deficit. This finishes
the proof.
