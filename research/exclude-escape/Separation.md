# Simultaneous separation of Fourier sums at a real slope

**Explore · PROPOSED, written proof.** This is the arithmetic part
of [Slopes](Slopes.md) for the positive shortcut
$T(2x)=x,\ T(2x+1)=3x+2$. Here $T$ denotes a fixed duration.
The adjacent real slope may be transcendental. We use the
[rational finite-place Subspace Theorem][st] as in
[Curves §1][curves], and the probability bounds of
[Spectral](Spectral.md). All logs in this calculation are natural,
$\nu=\log2-\frac12\log3>0$.

## 1. A graph of near cancellations

Fix $s>0,T>0,\eta>0$ and an irrational $\lambda>0$ satisfying
$$
              |p+\lambda q|\ge c(1+|p|+|q|)^{-A}                 \tag{1}
$$
for integral $(p,q)\ne(0,0)$, with some $c,A>0$.
Partition $[0,T]$ into equal cells of mesh $w$. Each vertex
of either part of the graph below is a nonempty subset $D_i$
of these cells, written also as its left endpoints. Write
$e_i=\min D_i$.

For $N\to\infty$ put $L=\log N$. A sum on $D_i$ has **one
nonzero term per selected cell** and uses dates shifted by $s$. Write it as
$$
 B_i=\sum_{I\in D_i} 3^{k_I}2^{-n_I}u_I,\qquad
 \begin{cases}
 k_I=c_I L/2+o(L),\qquad n_I=d_I L+o(L),\\
 0<|u_I|\le N^{(d_I-c_I)\log2+o(1)}.
 \end{cases}                                                       \tag{2}
$$
Here $k_I,n_I,u_I$ are integers and $[c_I,d_I]$ is a fixed
positive-length subinterval strictly inside $s+I$.
Intervals and terms may differ between arms and between
edges. They may depend on the fixed partition.

Suppose a bipartite graph on these vertices admits witnesses
(2) for every edge, with
$$
                         |B_1+\lambda B_2|
                    \le N^{-\nu(s+T)-\eta}.                     \tag{3}
$$
The bounds hold along a **common unbounded sequence of $N$**
for all edges of the graph. The sequence may depend on the
partition.

**Claim.** If each part is equipped with the spectral masses
$\pi_i$ of two fixed terminal threshold tests of Spectral §1,
then any measure on the edges dominated in its two marginals
by $\pi_1,\pi_2$ has mass $o(1)$ as $w\to0$. This is uniform
over the graphs satisfying the hypotheses.

An individual edge need not be ruled out. We compare two
near cancellations at the same $N$, eliminating $\lambda$.
The long empty interval required on the first arm comes
from its own spectral measure. Only a thin cover and several
specified hits are needed on the second arm. In particular
we need no independence of the two spectral samples.

## 2. A rational sum estimate

Consider any fixed finite collection of disjoint closed time
intervals $[l_j,r_j]$ with positive gaps, and a sum $V$ of
terms as in (2) with each term's dates inside one such
interval. Here and below we can include products of two
terms, with dates given by the sum of the two intervals,
since (2) still holds. The number of terms is fixed with $N$.
The sum within a group j has the form
$$
               V_j=2^{-b_j}3^{a_j}v_j,\qquad
 a_j=l_j L/2+o(L),\quad b_j=r_j L+o(L),
 \quad v_j\in\mathbb Z,\quad
       |v_j|\le N^{(r_j-l_j)\log2+o(1)} .                         \tag{4}
$$
Indeed take $a_j$ at or below all group exponents of three
and $b_j$ at or above the exponents in the denominators.
Each original term has size at most $N^{-\nu l_j+o(1)}$,
giving exactly the last bound.

Write $W=\sum_j(r_j-l_j)$. For any j with $V_j\ne0$ we have
$$
              |V|\ge N^{-\nu l_j-2(\log2)W-o(1)}.                \tag{5}
$$
To prove this suppose the bound fails with a fixed positive
loss in the exponent infinitely often. Pass to a subsequence
with fixed nonzero groups. There are no fixed rational linear
relations on infinitely many of these vectors. Indeed after
clearing constant denominators, each nonzero term of such a
relation has 2-adic valuation between $-r_j L+o(L)$ and
$-l_j L+o(L)$. These ranges are disjoint, so a unique
smallest valuation would occur.

For a single group (4) suffices. Otherwise clear a common
power-of-two denominator, using the coordinate forms at 2
and 3, and those at infinity with coordinate j replaced by
the sum. In the product of absolute values this replacement
costs a factor $|V|/|V_j|$. Before replacement the product
is at most $N^{(\log2) W+o(1)}$ by (4) and the product formula.
Also $|V_j|\ge N^{-\nu l_j-(\log2)W+o(1)}$. Thus the assumed
failure gives a product bounded by a fixed negative power of
$N$, with heights at most polynomial in $N$. Passing to
primitive coordinates cannot increase the product. The
Subspace Theorem forces a relation on an infinite subsequence,
including the bounded-height case by taking a repeated line.
This contradiction proves (5).

In particular a sum of terms in (2) over any nonempty
subcollection of a single arm is nonzero for large $N$,
directly by the disjoint valuation ranges. Estimate (5)
applies also to the separated individual cells with
$W\le w\,\#D_i$, using their strict inward subintervals.

## 3. Restrictions on a single pair

Suppose, to get a contradiction, that a fixed mass $\delta>0$
can be retained on graphs of arbitrarily small mesh. Use the
interior lifts in Spectral §1 with $\epsilon>0$ sufficiently
small to keep at least $\delta/2$.
 That is, attach the extra
dates conditionally on each subset from its own lift, then
discard exterior dates. Set $K_i=D_i-e_i$. Discard also
supports of either arm with $w\,\#D_i>w^{1/4}$. The cost
is $o(1)$ by the first moment in Spectral §4 with bin width
$w$ and range $T$. These restrictions imply
$$
                      |e_1-e_2|\le C w^{1/4}.                    \tag{6}
$$
Indeed, for the earlier of the two sums use (5) with the
earliest cell and for the later one use the elementary
upper bound $N^{-\nu(s+e_i)+o(1)}$. Take $N$ large at
this fixed mesh and use (3).

Choose $b_0<\epsilon/4$. Take $r>0$ sufficiently small and
then $w$ as small as necessary. By Spectral (4), there is
one $b=b_j$, $a=rb$ such that on mass at least $c_\delta\sqrt r$
$$
                       K_1\cap[a,b]=\varnothing .                 \tag{7}
$$
We may require $w$ and the bound in (6) to be arbitrarily
small relative to $a$, simultaneously at all the finitely
many scales. Impose also
$$
  \#\{\text{mesh-}a\text{ bins meeting }K_2\cap[0,b]\}
                                    \le r^{-3/5}.                 \tag{8}
$$
The cost on this selected scale is $O_\epsilon(r)$, using
the tenth moment in Spectral §4. Thus at least a fixed
multiple of $\sqrt r$ mass remains.

There is a constant $D>2$ depending only on (1) such that
for $2a\le u$, $Du\le b/8$, every such pair satisfies
$$
                         K_2\cap[u,Du]\ne\varnothing .            \tag{9}
$$
Only a fixed finite list of such u will be needed.
Otherwise put $e=s+e_1$, and keep in the two sums only
terms of $K_i$ below $u$.
 Their time intervals lie inside
$[e-u,e+2u]$ by (6). After extracting common factors as in
(4), the two integer coefficients are nonzero of absolute
value at most $N^{3u\log2+o(1)}$. Thus by (1) the absolute
combined sum here is at least $N^{-\nu e-C_Au-o(1)}$ with,
for instance, $C_A=4(A+2)\log2$. In view of (6)–(7) and
the assumed miss, all remaining terms have magnitude at most
$N^{-\nu(e+(D-1)u)+o(1)}$. Since $Du\le b/8$ and
$e+b<s+T$, a choice $\nu(D-1)>C_A$ contradicts (3).
This proves (9).

## 4. Comparing two different pairs

Fix one remaining edge as reference. Compare its witnesses
$B_i$ with those $B_i'$ for **any** other remaining edge
at the same $N$. Use $e=s+e_1$, $e'=s+e'_1$. We claim
$$
 \operatorname{dist}(d,K'_2)\le b r^{1/4}
                     \qquad (d\in K_2\cap[0,b/8]).               \tag{10}
$$

Here are details of the truncation to avoid spending anything
on the later parts of the sums. Choose $v\in[b/2,3b/4]$
such that both $K_2,K_2'$ have distance at least $20a$
from v. This is possible by (8), since the cost is
$O(a r^{-3/5})=O(br^{2/5})$. Keep terms with relative
dates in $K_i,K_i'$ strictly below v, denoting the four
partial sums by $C_i,C_i'$. All terms of $C_1,C_1'$
have relative date below $a$ by (7). We have
$$
       |C_1 C'_2-C'_1 C_2|
                      \le N^{-\nu(e+e'+b/3)+o(1)}.              \tag{11}
$$
Indeed $|C_1+\lambda C_2|\le N^{-\nu(e+5b/12)+o(1)}$
by (3), (6) and the size bound on the deleted terms, and
$|C'_2|\le N^{-\nu(e'-b/12)+o(1)}$ by (6).
Use these and the interchanged estimates in the
determinant. No claim of exact cancellation for late terms
is needed.

For each $d\in K_2$ or $K'_2$ below v take the interval
$[d-2a,d+3a]$, translated by $e+e'$. Each product in the
determinant belongs to the interval for its second-arm term,
by (6), (7) and $w\ll a$. Group these intervals by connected
component of their union. Their total union length W is
$O(br^{2/5})$ by (8). They are a fixed finite family
with positive gaps once the mesh and pair are chosen.

If (10) fails, the group for that d consists entirely
of terms of $-C'_1 C_2$, since its length is much less
than $br^{1/4}$ and the indicated translate of d lies in
the group. Its sum is $-C'_1$ times a nonempty subsum of
$C_2$. This is nonzero by §2, including when the group
contains many individual second-arm terms. It starts at
or before $e+e'+b/8$. Apply (5) to the determinant grouped
in this fashion. For small enough r the cost $2(\log2)W$
is less than $\nu b/8$, contradicting (11). This proves
(10).

## 5. Incompatibility with the second marginal

Use (9) at eight specified scales
$$
                 u_j=b(2D)^{-j}/8,\qquad 1\le j\le 8 .
$$
For sufficiently small r they are admissible. Select from
the reference $K_2$ a point of each indicated interval.
The points are at distances from each other and from zero
bounded below by a fixed positive multiple of b. By (10)
every retained second support, relative to its own first
date, meets all eight intervals of radius $br^{1/4}$
about these same points. By the second estimate of
Spectral §4 the interior second marginal gives this event
mass $O_{\epsilon,D}(r)$, uniformly in the chosen reference
points. This contradicts the retained mass $\gg_\delta\sqrt r$.
The claim follows.

The four choices of scales have different roles. First fix
$\epsilon$ for the hypothesized mass. Then choose r small
in terms of that mass and the Diophantine constants. Next
take w small even compared with $rb_J$. Only now take N
to infinity to certify the deterministic restrictions. The
Subspace Theorem requires no uniformity as w or r vary.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1
[curves]: https://github.com/GettysburgResearch/collatz/blob/a3d9c6d7b6e6f97c42d7db69be62d6d90944bbc1/research/delayed-parity-20261212/slopes/CURVES.md
