# Unbounded linear factor complexity ratio on every escape

**Prior result.** [rStation 173 v1](https://rstation.ai/problems/collatz/papers/173)
already gives the full limit for signed rationals. The
finite graph and compression are closely related to its
§3. See [PRIOR](PRIOR.md).

**PROPOSED written theorem.** Let $T(x)=(3^e x+e)/2$ on the
positive integers, $e=x\bmod2$. Let $e_0e_1\ldots$ be the
shortcut departure parities on any fixed trajectory and let
$p(k)$ count distinct length-k consecutive strings appearing
anywhere in this tape. Then
$$
   \boxed{\quad\text{If no state repeats,}\qquad
                      \limsup_{k\to\infty}\frac{p(k)}k=\infty .\quad}  \tag{1}
$$

In particular a linear upper bound at all lengths forces
eventual periodicity of the ordinary trajectory. The converse
is immediate. This gives no information about which cycle
is reached. The result excludes every linear-complexity tape
on an escape, including the automatic tapes in [TILES](TILES.md).
We use that note's shifted Subspace Theorem argument and the
same classical inputs. For the last step we use the elementary
binary precision of shortcut parities. All constants obtained
by extraction are ineffective.

## 1. A stronger local formulation

Suppose finite simple paths of shortcut states have starts
$x\le 2^{B n}$, for fixed B, and lengths $N$ with $n\to\infty$
and $N/n\to\infty$. We count parities at the N distinct states.
Let $p_N(k)$ count distinct k-blocks wholly inside the observed
parity tape. It is impossible that
$$
        p_N(mn)=O_m(n)\qquad
                 \text{for every fixed positive integer }m.      \tag{2}
$$
The constants in (2) may grow arbitrarily fast with m. Taking
prefixes of a putative escape with linearly bounded complexity
yields (1). This argument leaves open how low the ratio can
drop along isolated scales.

Here is the strategy. From $p_N(n)=O(n)$ we extract a bounded
list of words and a factorization into **variable powers** of
these words. There are boundedly many pieces per n steps.
Even when exponents vary with the scale, the Laurent argument
will bound endpoint heights by $2^{C n}$ through the first
$Mn$ steps with C **independent of fixed M** on the limiting
subsequence. Then one sufficiently large fixed m in (2)
gives the contradiction.

## 2. A deterministic graph of short contexts

Use $p_N(n)\le D n$ with D fixed, increasing it if needed.
For $n/2\le k\le n$, $p_N(k)\le D n+n$ by extending
occurrences to the right and allowing the terminal exceptions.
Choose $\lceil n/2\rceil\le k<n$ with
$p_N(k+1)-p_N(k)\le 3D$ by averaging.

Make the directed graph whose vertices are the observed k-blocks,
with one arc per observed $(k+1)$-block, from its prefix to its
suffix. The tape describes a walk of $N-k$ steps. Each step
emits the **first** symbol of its source vertex, hence the walk
emits exactly the first $N-k$ parities. At most one vertex has
outdegree zero and every other has outdegree one or two. Thus
there are at most $3D+1$ vertices with outdegree two. Distinguish
all vertices of outdegree different from one and also the initial
and final vertices.

Split the walk at every visit to a distinguished vertex. Each
nonempty piece from one visit to the next is determined by
its initial vertex and first arc, since the rest is deterministic.
No internal vertex repeats, since a repeated internal vertex
would trap the path in a cycle avoiding the next distinguished
vertex. Thus the list of possible pieces has bounded size
and each has length at most $D n+n+1$. Call these pieces roads.
Write R for the number of distinguished vertices, bounded in
terms of D.

## 3. Compressing short returns

Partition the road sequence greedily into chunks of total
length at most $\lfloor k/4\rfloor$, with a longer road placed
alone. Consecutive chunk lengths sum to more than the cutoff.
Consequently the number of chunks beginning in the first
$Mn$ steps is $O_D(1+M)$ for every fixed M.

We claim every short chunk is a concatenation of boundedly
many pieces, each a **positive integer power** of a concatenation
of at most $R+1$ roads. Scan the list of distinguished vertices
in this chunk until the first repeat. If none occurs, the claim
is immediate. At that repeat let v be the vertex repeated and
let d be the distance in emitted symbols between its first and
second occurrences. The prefix before its first occurrence
and the return from first to second use at most R roads each.

Let w be the k-block at v. Then d is a period of w and is in
fact its least positive period. To verify this, for any two
periods $a,b\le k/4$ with $a<b$, their difference is again
a period. For indices $i$ and $i+b-a$ inside the word, compare
through $i+b$ when available, otherwise through $i-a$, which
is available since $a+b\le k$. The Euclidean algorithm gives
the gcd as a period. Thus the least positive period divides d.
The two overlapping copies form a string periodic in that
least period, so if it were smaller than d, v would recur
strictly between the first and second occurrences in the walk,
a contradiction.

Every later occurrence of v in this chunk has distance from
the first at most $k/4$, again a period of w, hence a multiple
of d. The emitted string from the first occurrence to the **last**
is therefore a power of the first return, since it is contained
inside w. Keep that power as a single piece. If present, take
the next road separately and continue with the remaining
distinguished vertices. The remaining list no longer contains
v. This procedure uses $O(R+1)$ pieces. The isolated long
roads need only one piece each.

We have proved that the prefix of length $N-k$ is tiled by
pieces $w_i^{h_i}$ with the following properties.

* The $w_i$ belong to a bounded list of nonempty words,
  depending on n, each of length $O_D(n)$.
* Each whole piece has length at most $C_0 n$ for fixed $C_0$.
  The number beginning in the first $Mn$ steps is at most
  $C_1(1+M)$ with fixed $C_1$.
* The exponents $h_i$ are arbitrary positive integers. Even
  for a fixed piece index their values may vary with n.

The number of pieces tends to infinity. The next step needs
only the displayed properties and integrality.

## 4. A height bound for variable powers

Pass to a subsequence with a fixed number of underlying word
labels, padding by repeats if needed. Each fixed piece index
i, numbered from zero, has eventually a fixed label $a_i$
by diagonal selection. Its length and grade still depend on n.
Write $X_{n,j}$ for the state at the start of piece j, with
$X_{n,0}=x_n$ the initial value. Our goal on a further
subsequence is a constant C such that for every fixed j
$$
                 \limsup_n n^{-1}\log_2 X_{n,j}\le C .             \tag{3}
$$

For each underlying word a write its map as
$z\mapsto(3^{q_a}z+C_a)/2^{\ell_a}$, suppressing the dependence
on n. Use its rational fixed point
$c_a=C_a/(2^{\ell_a}-3^{q_a})$ and the common denominator
$D_n=\prod_a|2^{\ell_a}-3^{q_a}|$. All denominators are odd
and nonzero. Since $0\le C_a\le3^{\ell_a}$ and there are
boundedly many words, the labels
$$
                  1,\qquad D_n x_n,\qquad D_n c_a
                        \quad\text{for all a}                     \tag{4}
$$
are integers of size at most $2^{O(n)}$. Let $V_{n,j}$ be
$2^{\text{length}}3^{-\text{grade}}$ of the entire prefix
through pieces $0,\dots,j-1$. In particular $V_{n,0}=1$.
Each of these, for fixed j, is an S-unit of height $2^{O_j(n)}$
for $S=\{\infty,2,3\}$. Since powers preserve the fixed point,
$$
   D_n X_{n,j}=V_{n,j}^{-1}
       \left(D_n x_n+
           \sum_{i<j}(V_{n,i+1}-V_{n,i})D_n c_{a_i}\right) .        \tag{5}
$$

### Allowing countably many S-unit sequences

We explain carefully how to apply [TILES §§3–4](TILES.md).
Use the countable group of sequences generated by all the
$V_j$ under multiplication and division, taking equality to
mean eventual equality. As there, make a diagonal extraction
for all rational linear relations among products of such
sequences with the labels (4), and for existence of all
limits $n^{-1}v_2(V_{n,j})$. Quotient the group by sequences
equal eventually to a fixed rational. The quotient is
torsion free by positivity. Give each class the weight
$w=\lim_n n^{-1}v_2$ of a representative. This additive
weight is well defined.

Monomials from distinct classes are rationally independent as
sequences, by the same S-unit argument as in TILES §3. The
span of all such monomials is a ring, since different choices
of representative differ by fixed rational factors. Nonzero
elements are eventually nonzero. Over its fraction field
choose a maximal independent sublist $b_1,\ldots,b_d$ of (4).
Clear a common nonzero polynomial denominator P to express
P times each label as finite rational linear combinations
of monomials times these independent b's. All monomials
in P and these representations are now fixed, **independently
of j**.

For every fixed finite expression F in distinct monomials
times the independent b's, with nonzero rational coefficients
and like terms collected by class and label, we have
$$
          \limsup_n n^{-1}v_2(F_n)
                  \le \min_{\text{terms of }F} w + C_2            \tag{6}
$$
for a constant $C_2$ independent of F. Indeed work inside
the subgroup generated by the finitely many classes used in F.
That subgroup is free abelian of finite rank. Choose lifts of
a basis, absorbing constant rational factors. Apply TILES
§4 inside that finite-rank Laurent ring, with scale n and
the same d independent b's. Its constant $H(1+d)$ uses only
the heights of (4), independent of the rank. For rank zero
one can add a generator of positive weight, which exists
since the first $Mn$ dates use at most $C_1(1+M)$ pieces.
There is no assertion that the whole quotient has a basis.

### Keeping only terms near the endpoint

Multiply (5) by P and substitute the representations of the
labels (4). The result is nonzero eventually. The left side
has normalized binary order with lower limit at least the
smallest weight $w_P$ in P, by integrality. Therefore (6)
shows that in the right side **every** term of weight below
$w_P-C_2$ disappears after collection. Discard these low
terms before collection, which leaves the same value since
all terms of any one class have the same weight.

Each retained term is a fixed rational multiple of
$$
                         b_{n,s} A_n V_{n,i}/V_{n,j}
                              \qquad (0\le i\le j),               \tag{7}
$$
where A is one of the finitely many monomials in the fixed
representations of P times (4). Let K bound all
$w(A)-w_P+C_2$ from above and be positive. The length
between boundaries i and j divided by n tends to
$w(V_j)-w(V_i)\le K$ for a retained term. Consequently
$|V_{n,i}/V_{n,j}|\le3^{(K+o(1))n}$ by the grade bound.
The remaining factors in (7) are at most $2^{O(n)}$
independently of j. For each fixed j there are boundedly
many terms, allowing the count to depend on j. Finally
$|P_n|\ge 2^{-O(n)}$ eventually since P is a fixed nonzero
sum of rational S-units of height $2^{O(n)}$, and $D_n\ge1$.
This proves (3) with C independent of j.

## 5. A binary precision contradiction

Choose a fixed integer $m>C+C_0+1$. For every fixed M, all
states in the first $Mn$ steps are less than $2^{mn}$ for
large enough n on the extracted sequence. Indeed only the
first $C_1(1+M)$ piece starts are relevant. Apply (3) at
each of them, and use the bound $T(x)\le 2x$ inside pieces
of length at most $C_0 n$.

Two states with the same mn successive parities are congruent
modulo $2^{mn}$ by the affine formula and the odd coefficient
on the input. Hence the first $Mn$ dates have pairwise
distinct mn-blocks by simplicity. They all fit in the tape
for large n, since $N/n\to\infty$. But $p_N(mn)=O_m(n)$
in (2), contradicted by taking M a sufficiently large fixed
integer. This proves the local obstruction and (1).
