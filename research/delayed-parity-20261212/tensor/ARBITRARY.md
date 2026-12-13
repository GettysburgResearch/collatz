# Entropy and rank for arbitrary delayed parity windows

**PROPOSED.** We compute the entropy at first order on any
fixed finite union of time intervals, including widely separated
intervals after the initial binary period. This gives the
sharp exponent for the matrix rank across **every** grouping
of a fixed number of chronological blocks. The principal
input is the classical rational S-adic Subspace Theorem. No
recent tensor or Diophantine preprint is required. The
application to convergence retains the inputs of
[SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md).

Write $T(x)=(3^b x+b)/2$ with $b=x\bmod 2$, and $q_j(x)$
for the odd count in the first j steps. Use binary logarithms,
$a=\tfrac12\log 3$ and $c=1-a=0.207518\ldots$.

## 1. The entropy of a selection

Take an interval of $2^{\beta n+o(n)}$ consecutive positive
integers at an arbitrary location, where $c\le\beta\le1$.
Take any subset $\mathcal X$ of size $2^{\beta n+o(n)}$
and sample a uniform member x. Fix
$0=t_0<t_1<\cdots<t_m=1$ and write $T_i=\lfloor n t_i\rfloor$.
Block i contains the departure parities on dates
$T_{i-1},\ldots,T_i-1$. For any selection I of the blocks,
also viewed as the corresponding union of half-open subintervals
of $[0,1)$, write $W_I$ for the selected parity bits. Define
$$
 f_\beta(I)=\min\left\{|I|,
       \min_{0\le j\le m}\left(|I\cap[0,t_j)|+\beta-c t_j\right)
                    \right\},                                    \tag{1}
$$
where vertical bars on time intervals denote length.

**Theorem.** Simultaneously for all I, the Shannon entropy is
$$
                     H(W_I)=n f_\beta(I)+o(n).                     \tag{2}
$$
More precisely, after deleting a vanishing fraction of
$\mathcal X$, there are at most $2^{n f_\beta(I)+o(n)}$
possible readings and **each** reading has at most
$2^{n(\beta-f_\beta(I))+o(n)}$ sources. For any fixed
$\eta>0$, any prescribed set of at most
$2^{n(f_\beta(I)-\eta)}$ readings has exponentially small
probability before deletion, uniformly even if chosen
after seeing all the sources.

When $\beta=c$, a selection has full bit entropy to first
order exactly when its remaining length at each boundary t
is at most $c(1-t)$. At the other extreme it carries
$cn+o(n)$ bits exactly when its length up to every boundary
t is at least $ct$. For instance the selection comprising
the first $0.12n$ parities and those from $0.4n$ to $0.5n$
carries $cn+o(n)$ bits although neither block alone does.
These statements concern exponential scales. They give no
pointwise bias estimate for the very next bit at time n.

## 2. Typicality on translated intervals

Write the interval as $(U,U+X]$ with $X=2^{\beta n+o(n)}$.
As in [PROFILE §2](PROFILE.md), off a vanishing fraction
we have all prefix deviations $|q_j(x)-j/2|=o(n)$ and all
contiguous subword intercepts $C_u\le 2^{|u|+o(n)}$ in
$F_u(x)=(3^{q(u)}x+C_u)/2^{|u|}$. Here is the change to
the induction there. Assuming typicality through time j,
at each fixed grade p the states at j lie within an interval
of length
$$
           3^p 2^{-j}X+2^{o(n)}\le2^{\beta n-cj+o(n)}
$$
starting at $3^p2^{-j}U$. The number of typical sources
mapping to one state is at most $2^{cj+o(n)}$ by the fixed
residue and distinctness of their intercepts. Thus given the
grade, any particular word of the next
$\lfloor c(n-j)\rfloor$ steps has at most
$2^{\beta n-cj-\lfloor c(n-j)\rfloor+o(n)}$ possible starting
states for this word, since $\beta\ge c$. Sum over grades
at polynomial cost and use the fair binomial bound as in
PROFILE. This advances the induction and proves the claim
by iteration. In particular the translated interval may
start arbitrarily high.

For each boundary $t_j$, the selected bits can now be read
from the earlier selected bits and the state at $T_j$. The
number of possible such states is at most
$2^{(\beta-ct_j)n+o(n)}$. This proves the upper bound on
the number of readings in (1). We keep this same typical set
through the rest of the argument.

## 3. A packing bound for prescribed bits

Choose lengths $h_i$ with $0\le h_i\le t_i-t_{i-1}$ for
$i\in I$ and $h_i=0$ otherwise. Require
$$
                   \sum_{i\ge j} h_i\le\beta-c t_{j-1}
                                \qquad(1\le j\le m).               \tag{3}
$$
The largest sum of lengths equals $f_\beta(I)$. Indeed take
$v_{m+1}=0$ and
$$
   v_j=\min\{\beta-c t_{j-1},
                 v_{j+1}+(t_j-t_{j-1})\mathbf1_{\{j\in I\}}\},
                   \qquad h_j=v_j-v_{j+1}.
$$
These lengths are nonnegative, satisfy (3) and telescope
to the value in (1). Conversely (3) gives every upper bound
in (1).

Fix a chosen reading on I and the cumulative grades
$p_i=q_{T_{i-1}}(x)$ at the starts of the blocks, at a cost
of $2^{o(n)}$ for all grades. For $h_i>0$ put
$H_i=\lfloor n h_i\rfloor$, and
$$
                   \xi_i=3^{p_i}2^{-T_{i-1}-H_i}.
$$
The first $H_i$ parities of the block prescribe
$T^{T_{i-1}}x$ in one residue class modulo $2^{H_i}$.
Thus for some centers $b_i$ depending on the reading,
$$
                  \|\xi_i x-b_i\|\le 2^{-H_i+o(n)},               \tag{4}
$$
with distance to the nearest integer. Indeed the dropped
intercept divided by $2^{T_{i-1}+H_i}$ is of that order.

**Frequency separation.** Uniformly for integers $k_i$ with
$|k_i|<2^{H_i}$ and at least one nonzero,
$$
                    \left\|\sum_i k_i\xi_i\right\|
                                    \ge 2^{-\beta n-o(n)} .        \tag{5}
$$
To prove this, take the nearest integer d and consider the
nonzero terms of $\sum_i k_i\xi_i-d$. They have no nonempty
vanishing subsum. In a subsum using a block term, take the
last such i. Its 2-order is strictly less than $-T_{i-1}$,
whereas all earlier terms and the integer have 2-order at
least $-T_{i-1}$.

Use the **classical** version of
[TANGENT (8), Exact charge for sums](../cycles/TANGENT.md#exact-charge-for-sums)
with $S=\{\infty,2,3\}$. For clarity the needed real-place
conclusion for a fixed number of S-integers $u_i$ of
logarithmic height $O(n)$ with no nonempty zero subsum is
$$
     \left|\sum_i u_i\right|\ \ge\
       2^{-o(n)}\max_i |u_i|
               \prod_i\prod_{p\notin S}p^{-v_p(u_i)} .             \tag{6}
$$
Each outside factor occurs once. Here are the details
of the input. For independent coordinates and a fixed
linear combination using all of them replace a largest
coordinate by that combination at infinity and retain all
coordinates at two and three. By the rational S-adic Subspace
Theorem off finitely many proper rational subspaces the product
of absolute values of these forms is at least $2^{-\epsilon n}$
up to a constant for any fixed $\epsilon>0$. One can clear
denominators by a common S-unit of logarithmic size $O(n)$.
This gives (6) off those subspaces. Dimension one follows
directly.

On each exceptional subspace W use the coordinate functions
and their sum F on W. Discard W if it annihilates any
nonempty subsum. Starting with the span of F, take a minimal
nonempty block of unused coordinates whose span meets the
current span nontrivially. Such a block exists since the sum
of the unused terms is nonzero and in the current span.
Its coordinates are independent by minimality and every
nonzero form in the intersection uses them all. Choose one
such rational form, apply the preceding bound on that block
by surjectivity of its coordinate map, and adjoin the block to
the current span. Its chosen form is bounded by a fixed
multiple of the running maximum of $|F|$ and the previously
used coordinate magnitudes. Hence the ratio by which that
maximum increases costs at most the outside parts of just
the new block times $2^{\epsilon n}$ and a fixed constant.
Multiply over the disjoint blocks. Any further exceptions
are on proper subspaces of W, so induction on dimension gives
(6) since $\epsilon$ was arbitrary. The thresholds are
ineffective.

If $d\ne0$, use $|d|$ as a lower bound for the maximum in
(6). Its outside part is at most $|d|$, and the other
outside parts are at most $\prod_i2^{H_i}$ in product.
This proves (5). If $d=0$ use the first nonzero term
$k_j\xi_j$ for the maximum lower bound. Its $|k_j|$ pays
for its own outside part, so (6) gives the lower bound
$$
 2^{-o(n)}|\xi_j|\prod_{i>j}2^{-H_i}
      =2^{-n(c t_{j-1}+\sum_{i\ge j}h_i)-o(n)}.
$$
This gives (5) by (3). All the S-integers used here have
logarithmic heights $O(n)$ independently of the starting
location U.

**Counting.** For each active i take an integer
$M_i=2^{H_i-o(n)}$ at most $2^{H_i-2}$, small enough that
(4) implies $\|\xi_i x-b_i\|\le 1/(2M_i)$. On that arc
the Fejér kernel
$$
        F_M(z)=M^{-1}\left|\sum_{v=0}^{M-1}e^{2\pi i v z}\right|^2
$$
at $M=M_i$ is bounded below by a constant times $M_i$.
Multiply these majorants and sum over the full starting
interval. Fourier coefficients of each kernel are at most
one and vanish for $|k|\ge M$. The resulting joint
frequencies are pairwise separated modulo one by (5),
also on taking differences. An exponential sum over a
consecutive interval at nonzero frequency f costs
$O(1/\|f\|)$. Ordering by distance from zero and summing
the harmonic series bounds the sum of these costs by
$2^{\beta n+o(n)}$. The zero frequency costs X. Dividing
by the product of the $M_i$ gives at most
$2^{n(\beta-\sum h_i)+o(n)}$ sources as claimed.

With maximizing lengths, this proves the uniform fibre bound
after typicality deletion. The entropy statement follows
since a vanishing fraction can cost only $o(n)$ bits in
entropy. For the exponential rarity assertion, if the count
of sources in a prescribed small family of readings were
$2^{\beta n-o(n)}$ along a subsequence, apply the same result
to that subfamily itself. Its entropy would violate its
support size. This argument permits all choices to vary
with n within the stated hypotheses.

## 4. Rank across arbitrary groups of registers

Use the tensor of PROFILE §1 at $\beta=c$, with or without
octave copies. Give each block a register. Group the registers
into I and $J=I^c$, both nonempty, obtaining a matrix. Put
$$
                     \rho=f_c(I)+f_c(J)-c.                        \tag{7}
$$
If the endpoint test has $2^{cn+o(n)}$ ones then the sharp
exponent of rank across this cut under the two errors of
PROFILE (3) is $\rho$. More explicitly every approximant
satisfies $\log\operatorname{rank} Z\ge \rho n-o(n)$, and
integral Z with $G=0$ attaining that exponent exists. This
rank **lower** bound holds after any deletion retaining the
same exponential support. It also holds under arbitrary
signs on the retained ones. The matching upper bound permits
any phases depending only on the endpoint in the complex
case, and signs there in the integral case.

For the lower bound keep the edges of the bipartite support
graph from the typical sources, numbering $2^{cn+o(n)}$.
Their degrees on the two sides are at most
$$
  D_I=2^{(c-f_c(I))n+o(n)},\qquad D_J=2^{(c-f_c(J))n+o(n)}
$$
by (2), with the $2^{o(n)}$ multiplicities harmless.
The non-typical entries may be moved to the small error
at a cost $o(\|A_n(E)\|_F)$, using the norm of the retained
array if there was a prior deletion. Keep rows independently
with probability $1/(4D_J)$ and columns independently with
probability $1/(4D_I)$. Each edge survives as an isolated
edge with probability at least $1/(32D_ID_J)$ by a union
bound over its neighbors. The expected squared error on the
sampled submatrix is $o(2^{cn+o(n)}/(D_I D_J))$, taking
$2^{cn+o(n)}$ here to be the actual retained support size.
Maximize the isolated edge count minus a slowly diverging
multiple of squared error. Restrict to the resulting isolated
edges. Up to permutations and sign changes this gives
an identity matrix of size at least $2^{\rho n-o(n)}$ with
vanishing relative error. Apply the determinant estimate
of PROFILE §3.

For complex correlation there is a related stronger form. If
the rank of X is at most $2^{(\rho-\eta)n}$ for some fixed
$\eta>0$, then its Frobenius cosine with the test, even with
arbitrary unit phases, is exponentially small. Otherwise
suppose the cosine is $2^{-o(n)}$ along a subsequence. Take
typical masks tending to full measure slowly enough to lose
negligible inner product. This is possible since violation
of any fixed deviation fraction in PROFILE (6) has a fixed
exponential deficit by applying that lemma to the violating
subfamily. The operator norm of the retained matrix is at
most $\sqrt{D_I D_J}$ by the row and column bounds. Pair
with X using its nuclear norm, at most the Frobenius norm
times the square root of its rank. This contradicts the
assumed cosine.

## 5. Matching upper bound at every cut

Choose boundaries $p,q$ attaining the two minima in (1)
at $\beta=c$, for I and J respectively. The candidate $|I|$
is included at time one. Interchange sides if necessary
so $p\le q$, with $p,q\in[0,1]$ denoting fractions of time.
Rearranging (7) gives
$$
                  \rho=ap+|J\cap[p,q)|+c(1-q).                    \tag{8}
$$
Use separately typical local masks, fixed grades on every
block, a common octave-copy tag if present, and fixed
$y\le2^{o(n)}$ at the end. The final block determines y
when legal. As in [BLOCKS §2](BLOCKS.md), checking the starting interval
can be made local. Indeed the last word determines its inverse
start at the beginning of that block. Delete inverse starts
within $2^{o(n)}$ of the scaled interval boundaries, using the
bound on the normalized preceding intercept from PROFILE (6).
This costs $2^{c t_{m-1} n+o(n)}$ entries, exponentially
negligible. The remaining check is local at the last register.

In one such box legality is just the single congruence
$$
 \sum_i 2^{T_{i-1}}3^{n/2-q_{T_i}} C_{u_i}
                          \equiv 2^n y\bmod 3^{n/2},               \tag{9}
$$
where $u_i$ is block i and the cumulative grades are fixed.
Indeed it is PROFILE (5), and the interval test has already
been enforced. This matrix is a disjoint sum of rectangles
indexed by the partial sum on J in (9). Count only labels
occurring on actual ones. Contributions from blocks through
p are multiples of $3^{n/2-q_{\lfloor np\rfloor}}$ and
give at most $2^{apn+o(n)}$ choices modulo $3^{n/2}$.
The selected bits in $[p,q)$ give at most
$2^{n|J\cap[p,q)|+o(n)}$ choices. Finally **all** blocks
after q are determined on a genuine path by a state of size
at most $2^{c(1-q)n+o(n)}$. Multiplying these three bounds
gives $2^{\rho n+o(n)}$ by (8). Sum over the subexponentially
many boxes. This proves the matching upper bound. The only
errors are the deleted target entries.

The upper construction uses the particular endpoint test.
The lower bound uses only ordinary realizability, the initial
scale and the size of the surviving family.
