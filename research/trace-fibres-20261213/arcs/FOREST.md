# A shared radical bound on a single positive orbit

**PROPOSED, CONDITIONAL written theorem.** We assume the
[short logarithmic tangent theorem (10.2, part 2)][O]
of the December 11 OpenAI preprint *Vojta's conjecture and strong
Bombieri–Lang*, with its [Euler vector][E] and [model norms][N].
We have not independently verified that manuscript. For the
logarithmic setup we follow the method of
[PR 237, TANGENT §1][T]. Our use of the tangent basis is to
compare **two different trees on the same vertices**. It matters
that, at a prime, all columns of the basis use just one Euler
direction.

Let $x_0$ be **any** positive odd integer. Write
$$
 2^{g_i}x_{i+1}=3x_i+1,\qquad g_i\ge1,\quad x_i\text{ odd},
 \qquad t_i=\sum_{j<i} g_j.
$$
Use indices $1\le i\le H$ so all $x_i$ are prime to six. Index
zero is reserved as the initial state. Use a separate vertex
$\star$ and the following positive integer labels on edges:
$$
      M_{\star i}=x_i,\qquad
      M_{ij}=2^{t_j-t_i}x_j-3^{j-i}x_i\qquad (1\le i<j\le H).
$$
The second label is exactly the intercept of the whole arc,
before division by the power of two. It too is prime to six.
Use binary logs, $K=H+\log(x_0+1)$ and
$D(m)=\log(m/\operatorname{rad}(m))$.

## 1. Statements

Fix $\delta>0$ and the number r of dates. For an ordered list
of r distinct dates call the list bad if **any** forest F on
the list and $\star$ satisfies
$$
                D\left(\prod_{e\in F} M_e\right)>\delta K.         \tag{1}
$$
There is an absolute bound $B=B(\delta,r)$ such that all bad
lists are covered by at most B affine hyperplanes
$$
           \sum_{j=1}^r c_j i_j=b,\qquad
           c_j\in\mathbb Z,\qquad 0<\max|c_j|\le B.              \tag{2}
$$
The intercepts b may depend on the orbit and H. A second such
cover holds with $t_{i_j}$ in place of $i_j$. The two covers
need not use the same normals.

In particular, without an assumption on escape rate, periods,
minimum state, distinctness of states or how often they visit
a short interval:

* **Only boundedly many** dates have $D(x_i)>\delta K$.
* Only $O_\delta(H)$ ordered pairs of distinct dates have
  $\log\gcd(x_i,x_j)>\delta K$, or $D(M_{ij})>\delta K$
  for $i<j$. One may test the product $x_i M_{ij}$ as well.
* For any fixed number of distinct edges on r dates, all but
  $O_{\delta,r}(H^{r-1})$ ordered r-tuples have total radical
  loss at most $\delta K$, **even if the edges contain cycles**.
  Indeed each edge and each pair form forests. The total loss
  is bounded by the sum of individual losses plus the sum of
  log gcds over distinct pairs. Use a smaller tolerance in (1).

For fixed $x_0$ and $0<\eta<\log 3$, almost all intervals of
length at least a fixed positive fraction of H have
$\operatorname{rad}(M_{ij})\ge 2^{(\log 3-\eta)(j-i)}$,
with only $O_\eta(H)$ exceptions for a fixed fraction. This
uses the first term $3^{j-i-1}$ in the intercept. The assertions
concern the actual orbit, even for an exponentially growing
hypothetical counterexample. They do not preclude that growth.

## 2. Generic comparison of trees

Take k distinct indices in increasing order $h_1<\cdots<h_k$.
Use the rational coordinates
$$
   b_i=R_i x_i,\quad R_i=2^{t_i}/3^i,\qquad b_\star=0.
$$
In particular $b_{i+1}-b_i=R_i/3$. At primes off 2 and 3,
$b_i-b_j$ has exactly the order of $M_{ij}$, and likewise at
the root. For fixed k and $\epsilon>0$ we claim that, outside
a fixed proper algebraic subset of the k coordinates, for
**every** forest F on this set and $\star$,
$$
 D\left(\prod_{e\in F} M_e\right)
 \le \log x_{h_1}
   +\sum_{\ell<k}\log\left(
       \frac{M_{h_\ell,h_{\ell+1}}}
            {2^{t_{h_{\ell+1}}-t_{h_\ell}}}\right)
           +\epsilon K+O_{\epsilon,k}(1)
 \le (1+\epsilon)K+O_{\epsilon,k}(1).                            \tag{3}
$$
The sum starts at $\ell=1$. The second inequality follows
from $x_{i+1}+1\le(3/2)(x_i+1)$ and the arc expansion
$$
       M_{ij}=\sum_{a=i}^{j-1}3^{j-1-a}2^{t_a-t_i}.
$$
Indeed after division by $2^{t_j-t_i}$ this sum is at most
$(3/2)^{j-i}-1$. Crucially the coefficient of K in (3)
is independent of k.

Use a smooth projective compactification of the locus of k
distinct nonzero coordinates, with strict normal crossings
boundary containing all zeros and poles of the coordinates
and their differences. One may resolve the projective space
with these hyperplanes and its infinity hyperplane, retaining
a dense open. Any further exclusions from the affine chart go
into the fixed proper algebraic subset. Use the fixed embedding
and good models of [10.2][O], omitting 2 and 3 as well as any
finitely many additional primes needed for the model. The
height in this embedding is $O_k(K)$ on the retained open.
Indeed $t_i\le i\log3+\log x_0+\sum_{a<i}\log(1+1/(3x_a))
\le2i+\log x_0$ by telescoping and positivity, and the lift
is given by a fixed rational map on that open.

For every edge write $u_e$ for its coordinate difference in
either orientation. Each $d\log u_e$ is a regular logarithmic
one-form on the compactification. Apply [10.2(2)][O] with
sufficiently small tolerance to get a rational tangent basis
$v_1,\ldots,v_k$ and, simultaneously for all edges,
$$
        |d\log u_e(v_a)|_\infty\ll_{\epsilon,k}2^{\epsilon K/k}.
$$
At the omitted primes its absolute value is bounded by a
fixed constant depending on the prime and k. These assertions
follow by boundedness of the fixed forms in the model norms
on the compact local points. At each good p, set
$L_{ea}=d\log u_e(v_a)$. Then $pL$ is integral at p and
$$
               p L_{ea}\equiv v_p(u_e)c_{a,p}\pmod p.             \tag{4}
$$
Indeed evaluate the [Euler vector][E] on the dlog form, by
writing $u_e$ as a unit times a monomial in local boundary
parameters. Only finitely many primes have to be omitted
to allow this on the model. In particular rows at edges of
order zero are integral even before multiplication by p.

For **any** spanning tree U, the matrix of ordinary differentials
$du_e(v_a)$, $e\in U$, has the same nonzero determinant up to
sign, say J. This follows by removing leaves in the reduced
incidence matrix with the root column deleted. Put
$J'=J/\prod_i R_i$, where i runs over the k indices.
At the omitted primes the star tree gives
$|J'|_p\ll_{p,k}1$ since all $x_i$ are integers.
At a good prime, the rank-one congruence (4) implies that
the determinant of L for any tree has at worst a simple
pole, and no pole unless some edge order is positive.
The underlying divisibility step is formalized over any
commutative ring in [RankOne.lean](RankOne.lean), theorem
`ArcTangent.shared`, applied to the matrix pL over the local
integer ring. This step uses no conjectural input.
Consequently
$$
     v_p(J')\ \ge\ \max(0,\sum_{e\in U}v_p(M_e)-1).
$$
Here $R_i$ is a p-unit. Complete F to a spanning tree at the
finite places. By the product formula,
$\log|J'|_\infty\ge D(\prod_{e\in F}M_e)-O_k(1)$, since
at the finitely many omitted primes other than 2 and 3 we
can use that same tree and boundedness of each dlog form
to include **all** positive edge orders up to bounded loss.
At 2 and 3 the edge labels are units.

At infinity instead take the tree going from $\star$ through
$h_1,\ldots,h_k$ in that order. Dividing each difference by
the R of its later vertex gives exactly the first state and
the subsequent normalized arc intercepts in (3). The upper
bound for its dlog determinant proves (3).

## 3. Disposing of the algebraic exceptions

We give the argument with the index coordinates. Fix m with
$m\delta>3$, and apply (3) for $k=mr$, $\epsilon=1$. For
large enough K, no collection of m bad lists with pairwise
disjoint dates can have a nonexceptional combined point:
take the union of the m witnessing forests. They share at
most the root, so this union is a forest. The defect of a
product is at least the sum of its defects. This would
contradict (3).

Enlarge the proper exception by every permutation of coordinates
and choose a fixed nonzero rational polynomial vanishing there.
If it vanishes on a k-tuple, at least two monomials have
equal minimum 3-order. Since $v_3(b_i)=-i$, this imposes
one of finitely many fixed **inhomogeneous** linear equations
on those k dates, with integral coefficients. The same
argument at 2 uses $v_2(b_i)=t_i$. A nonzero constant
polynomial requires no equations.

Include all cross-list equalities of dates among these
equations. Try to choose the m lists successively, avoiding
each equation when its last nonzero r-coordinate block is
chosen. At any stage a failure to choose gives a cover of
all bad lists by the bounded set of affine hyperplanes just
tested, with the previously selected entries absorbed into
the intercepts. Success at all m stages contradicts the
previous paragraph. This proves (2), and repeating in the
clock coordinates proves the other cover, since those clocks
are strictly increasing. Bounded K is absorbed by a bounded
number of singleton tests on the first date.

## 4. Scope

The scale is K. For an orbit whose typical states have
sublinear log size in H the individual-state conclusion can
be empty. For the long intercepts it is always nontrivial.
The finite-hyperplane exception still admits a complete
one-parameter family of correlated pairs, potentially all
pairs at one fixed shift. In particular the argument does
not compare the **complete closing denominator** of a
putative cycle against its intercept at every date.

[O]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5316-L5339
[E]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5248-L5266
[N]: https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L5293-L5314
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/cycles/TANGENT.md
