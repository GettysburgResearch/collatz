# A two-error tensor obstruction on one ordinary trajectory

**Proposed written theorem.** The input from the angular side is
[Rigidity (1)](../rotation/RIGIDITY.md) with its hypotheses. All
the modular, tensor and operator estimates below are finite and
independent of that analytic input. There is no sampling of a new
initial integer. The three legs are two independently chosen lags
and a date on the *same* orbit.

Take N **distinct** consecutive positive odd states $x_t$ of the
Collatz map ($2^{a_t}x_{t+1}=3x_t+1$). One lap of a primitive cycle
is allowed. Suppose along a family with $X\to\infty$ that
$$
 N\ge X^a,\qquad \frac1N\sum_{t<N}\frac1{x_t}\le \frac1X,
 \qquad \#\{t<N:x_t\le CX\}\ge\rho N                               \tag{1}
$$
with fixed $a,C,\rho>0$. There is no upper bound on the other
states. For **any** $m\to\infty$ with $m=o(N)$ take
$$
       A(i,j,t)=x_{t+i+j},\quad 0\le i,j<m,\quad 0\le t\le N-2m.
$$
On a cycle allow $m\le N$ with all $0\le t<N$ and cyclic indices instead.
Use binary logs. Consider approximations
$$
   A=Z+G+L,\qquad Z\in 2^{-b}\mathbb Z,\qquad G\in2^q\mathbb Z
                                                                       \tag{2}
$$
entrywise, for integers $q\ge(1+\epsilon)\log X$, $0\le b\le C_0 q$
and fixed $\epsilon,C_0>0$. Permit $o(m^2 N)$ arbitrary erasures,
and on the rest assume $\sum |L|^2=O(m^2 N)$. Then
$$
              \boxed{\operatorname{slice\ rank}_{\mathbb Q}(Z)
                          \longrightarrow\infty.}                 \tag{3}
$$
Slice rank counts terms each splitting off one arbitrarily chosen
leg. A rational network obstruction follows as in
[Triangle](TRIANGLE.md) by singling out the vertex of least incident
wire cost separately in each summand. The norm-only version allows
real Z and has the same conclusion over the reals.

The modulus can greatly exceed the selected heights, but the
denominator bits and the unbounded divisible changes to the table
need separate control. We do not bound the heights of the coefficients
of a slice decomposition. All three leg sizes grow. A bounded rank
fit is **not** forced by being a cycle or an escape, so this is a
necessary condition and leaves the conjecture open.

## 1. Removing modular errors locally

Suppose on a subsequence the slice rank is at most r. By saturated
integer bases as in [Triangle §2](TRIANGLE.md), $2^b Z$ splits into
integer slices with at most r singled-out vectors per leg. We shall
use a rectangular block where the entries of $B=Z+G$ are bounded
by $X^{1+o(1)}$. It may have arbitrary dimensions.

On each leg restrict the r vectors to this block, and choose
$0<\eta<\epsilon/(3(1+\epsilon))$. Put $D=\lfloor 2^{\eta q}\rfloor$.
Take a constant integer $d>r(1+C_0)/\eta$. On **every** set of d
coordinates there is a nonzero integer vector supported there, with
absolute coefficients at most D, whose pairings with the r vectors
are zero modulo $2^{b+q}$. Indeed form all $(D+1)^d$ lists with
entries from 0 to D and difference two with identical residues in
the at most $2^{r(b+q)}$ classes. The span U of all these sparse
annihilators has codimension less than d, also if the leg has fewer
than d coordinates. Otherwise d coordinate vectors would be
independent in the quotient by U, which the stated relation forbids.

Contract B with one generating vector from each of the three such
spaces U,V,W. The result is a multiple of $2^q$ by (2) and the
slice decomposition. Its absolute value is bounded by
$$
                  (dD)^3 X^{1+o(1)}<2^q
$$
since $3\eta+1/(1+\epsilon)<1$. Thus B vanishes identically on
$U\times V\times W$. This identity is exact even for real-valued
norm errors. With no grid or divisible error, one may simply take
the orthogonal complements of the three slice spaces of Z, of
codimension at most r.

## 2. The geometry of a Hankel subspace

Here is a dimension-independent conditioning bound. On a square
of side l write $n_s=\#\{(i,j):0\le i,j<l,\ i+j=s\}$ and let
$$
           (Fz)_{ij}=z_{i+j}/\sqrt{n_{i+j}},\qquad 0\le i,j<l.
$$
Thus F is an isometry from $\mathbb R^{2l-1}$. For every orthogonal
projection P of rank at most d on a leg,
$$
           \|F^*(P\otimes I)F\|_F^2\ll d.                         \tag{4}
$$
To prove this set $e_i=\min(i+1,l-i)$. The $(s,t)$ entry of the
operator is
$$
          \sum_k\frac{P_{s-k,t-k}}{\sqrt{n_s n_t}}
$$
with only valid indices. Write $i=s-k,j=t-k$ inside the sum and
put $u=\min(n_s,n_t)$. The sum of $1/\sqrt{\min(e_i,e_j)}$
over the allowed k is $O(\sqrt u)$ since there are at most u
indices and every positive endpoint-distance occurs at most twice
per leg. Weighted Cauchy–Schwarz thus bounds the square by
$$
     O\left(\frac{\sqrt u}{n_s n_t}
                \sum_k\sqrt{\min(e_i,e_j)}\,|P_{ij}|^2\right).
$$
For fixed i,j sum over $k=0,\ldots,l-1$, setting $s=i+k,t=j+k$.
Here $\sqrt u/(n_s n_t)\le n_s^{-3/2}+n_t^{-3/2}$. As k varies,
$n_{i+k}\ge e_i$ and each value occurs at most twice, so the sum
of the right side is $O(e_i^{-1/2}+e_j^{-1/2})$. The resulting
coefficient of $|P_{ij}|^2$ is bounded by an absolute constant.
This proves (4) since $\|P\|_F^2\le d$.

Let $P_U,P_V$ project onto two subspaces of codimension at most d.
The compression $J=(P_U\otimes P_V)F$ has at most $O(d)$ singular
values below $1/2$, **with constants independent of l**. Indeed
$0\le I-J^*J\le F^*((I-P_U)\otimes I+I\otimes(I-P_V))F$.
By (4) the squared Hilbert–Schmidt norm of the right side is $O(d)$,
and eigenvalues are monotone in this order. Let Q be the orthogonal
projection onto the discarded right singular space. There is a left
inverse on the retained space, i.e. an operator D' with
$$
                 D'J=I-Q,\qquad\|D'\|_{op}\le2.                   \tag{5}
$$

## 3. A clean smaller square even with arbitrary erasures

Let $\tau$ be the erased fraction. Choose an integer $l\to\infty$
so slowly that $l=o(m)$, $l=o(\log X)$ and $l^2\tau=o(1)$. Partition both lag
ranges into disjoint intervals of length l, discarding the last
incomplete interval. For one such square with starts $i_0,j_0$
write $s_0=i_0+j_0$ and $u=t+s_0$. Restrict its columns to dates
with $x_u\le CX$. This is a choice of starting date *before*
both residual lags. Excluding the at most $O(m)$ boundary dates,
all u occur. On a cycle with the full dates, every u occurs exactly once by cyclic translation without boundary loss. In this square every entry is $\le 2^{2l} C X$
since an odd step increases a positive state by a factor at most
two.

Discard columns containing any erasure in that square or any
$|L|>X$ there. Averaged over squares the fraction of discarded columns
among the original N is $O(l^2(\tau+X^{-2}))=o(1)$. The mean over
squares of the remaining squared error divided by $l^2 N$ is bounded.
By Markov select a square losing $o(N)$ dates and keeping squared
error $O(l^2 N)$. Denote its retained dates by T. On this entire
block $|B|\le 2^{2l}CX+X=X^{1+o(1)}$. Apply §1 there.

## 4. A matrix with bounded error on many selected cells

With dates reindexed by u, set $H_{s,u}=\sqrt{n_s} x_{u+s}$ for
$u\in T$ and $0\le s\le 2l-2$. View the block of A as an
$l^2$-by-$|T|$ matrix, so $A=FH$. By §1 the column projection
$(P_U\otimes P_V)B$ vanishes on W, thus has rank at most d. From
(5) we get a rank $O(d)$ matrix
$$
            H'=QH+D'(P_U\otimes P_V)B,\qquad
                         \|H-H'\|_F^2\ll l^2N.                      \tag{6}
$$
For any fixed small $\lambda>0$, divide each row with
$n_s\ge\lambda l$ by $\sqrt{n_s}$. This gives a rank $O(d)$
matrix fit to $x_{u+s}$ on these dates and lags, with total squared
error $O_\lambda(l N)$. Extend the fit by zero to all other cells,
including other dates, preserving the rank. On a cycle one may discard the last $2l$ dates when counting pairs below, at negligible cost.

There are $\gg_\rho l N$ pairs $(s,u)$ on this part of the table
with $x_{u+s}\le CX$ as well. Indeed split the original dates into
intervals of length l. Cauchy–Schwarz applied to the counts of
$\{u:x_u\le CX\}$ per interval gives $\gg_\rho lN$ ordered
nondecreasing pairs in common intervals, with $0\le s<l$.
The $o(N)$ omitted dates lose $o(l N)$ pairs. Removing the lags
with $n_s<\lambda l$ costs $O(\lambda lN+N)$ pairs, so fix
$\lambda$ sufficiently small. On a fixed positive fraction of
these pairs (6) gives an absolute error bounded by a fixed constant
by Markov. This contradicts [Rigidity (1)](../rotation/RIGIDITY.md)
on the full matrix with $2l-1$ distinct lags. This proves (3).

## Relation to angular and arithmetic information

The low-power-of-two residue obstruction and joint angle rotation
enter through the cited rigidity result. They are used at a fixed
absolute error, which is why conditioning (4) matters. Merely
bounding the exact dimension of sums of polynomial products would
lose a potentially growing factor when passing to (6). The high
power of two in (2) enters separately in the sparse modular
annihilators. No equidistribution at units precision is assumed.
