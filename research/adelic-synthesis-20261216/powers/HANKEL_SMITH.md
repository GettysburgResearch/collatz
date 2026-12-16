# Smith cost of an overlapping lag tensor

**Proposed finite theorem.** This extends the projection method of
[Smith](../SMITH.md) to a rectangular lag model where the two input labels
overlap. The new ingredient is a residue-field spanning lemma for products
of binary forms. The only input on prices is the set of [functional
axioms][A]. The result compares a transform to the **bare convolution**
tensor at the same local functional. It does not assert that the latter
has the same local and geometric price.

## Statement

For integers $a,b\ge1$ let $r=a+b-1$ and
$$
 C=\sum_{i=0}^{a-1}\sum_{j=0}^{b-1} e_i\otimes e_j\otimes e_{i+j},
 \qquad T=(1,1,V)C
$$
where V is an integral $n\times r$ matrix of full column rank over
the rationals. In particular $V_{t,s}=x_{t+s}$ gives the three-leg
table of [Hankel](../rank/HANKEL.md) with possibly unequal lag counts.
The full-column-rank assumption is essential.

Let p be a prime satisfying **either** $p>r-1$ **or**, more generally,
$r=k p^h$ with $1\le k\le p$, $h\ge0$. For any local price over
$\overline{\mathbb Q}$ at a place over p, any real scale $\lambda>0$
and arbitrary placements of the three legs, we have
$$
 \boxed{P_\lambda(C)-P_\lambda(T)
    \le\frac{\lambda}r \log p\sum_{j=1}^r d_{p,j}(V),}             \tag{1}
$$
where the d are the Smith orders. The left side is nonnegative by
integrality. The geometric prices agree by a left inverse. In particular,
one can always include the binary place by taking r a power of two.
The bound applies to arbitrary full-rank V, including when its reduction
modulo p loses rank.

## A spanning lemma

Let $F=\overline{\mathbb F}_p$ and $E$ be the space of homogeneous
binary forms of degree $r-1$ over F, with the action of $\mathrm{SL}_2$
by linear substitution. Let $D=r^l$. Let G be l independent copies of
this group acting on $E^{\otimes l}$ by separate changes of variables.
For subspaces $U\subset(E^{\otimes l})^*$ and $W\subset E^{\otimes l}$
there exists a $g\in G$ such that the pairing of $gU$ with W has rank
at least
$$
                       (\dim U)(\dim W)/D .                       \tag{2}
$$

**Proof.** Index the monomials by the exponents $j$ of the second
variable, in each factor. For $r=kp^h$, the base-p digits of
$r-1=(k-1)p^h+(p^h-1)$ have lower h digits all $p-1$ and leading
digit $k-1$. Thus the set of exponent vectors is a product of chains
in the individual digits. When $h=0$ this is the usual product order
on the exponents. Both the primal and dual representations allow
a degeneration of a subspace, after translating by G, to a coordinate
space on a **downset** in this product order. Here are details.

Order the monomials by a mixed-radix integer score that is a positive
linear combination of the l exponents with distinct scores, for example
powers of r as coefficients when $r>1$. Larger individual digits
increase the score. On the Grassmannian, among all nonzero maximal
minors of all translates of the given subspace choose one minimizing
the sum of the corresponding scores. For a translate with that minor
nonzero, its minimum-score basis is unique. Indeed for a matrix whose
columns have distinct costs the greedy basis is the unique cheapest
basis: replacing the first missed greedy column by exchange lowers the
cost. Equivalently the sorted positions of the greedy basis are
componentwise minimal by prefix ranks.

A diagonal one-parameter subgroup of G acts on each basis vector by
a power whose exponent is twice its score plus a common constant.
Use the inverse subgroup on the dual. Taking the parameter to zero
in projective maximal-minor coordinates therefore gives the coordinate
space on the minimizing basis I. This space belongs to the orbit closure.
No translate of that limit can have a nonzero minor of strictly smaller
score, because vanishing of the indicated minors is closed.

For the primal representation the substitution $Y\mapsto Y+tX$
has coefficient $\binom{j}{p^s}t^{p^s}$ from exponent j to $j-p^s$.
It is nonzero whenever digit s of j is positive, as follows by expanding
$(1+z)^j$ in characteristic p one digit at a time. The opposite
unipotent in the dual has, up to sign, coefficient
$\binom{r-1-j+p^s}{p^s}t^{p^s}$ for the same change. Here the s-th
digit of $r-1-j$ can be increased by one without a carry if digit s of
j is positive. This coefficient too is nonzero.

For clarity, a jump by $p^s$ could also be reached by several smaller
moves in a maximal minor. To rule out cancellation, use invariance of
the **whole** coordinate subspace. In either representation the chosen
unipotent acts triangularly with unit diagonal, always lowering the
score in off-diagonal entries. In its action on the wedge indexed by I
every term except the original wedge has strictly smaller total score.
By the minimality just proved all such coefficients vanish. Thus the
coordinate space itself is stable under the unipotent. Applying it
to each individual monomial now forces the indicated lower neighbors
into I. This proves the downset assertion. For $r=1$ it is trivial.

Degenerate U and W independently, using the same order for dual and
primal indices. The pairing rank on the two limits is the size of
the intersection of two downsets. Under uniform independent digits
this is at least the product of their sizes divided by D. Indeed
decreasing functions on one chain have nonnegative covariance by
averaging pairwise products of differences. Conditioning and induction
give the same assertion for a product of chains. Rank at most any
fixed integer is a closed condition on the pair of subspaces, so this
rank is reached or exceeded somewhere on the product of the two
original orbits. Moving the second group element to the first side
of the pairing proves (2).

Consequently any U of dimension at least $D/2$ has translates spanning
the full dual in at most $1+\lceil\log_2 D\rceil$ steps. At each
step take W to be the current annihilator. Equation (2) cuts its
dimension by at least half.

## Recovering convolution integrally

Identify the two inputs with the monomial bases of forms of degrees
$a-1,b-1$. Their multiplication is the map C with output in E.
For each binary change of variables, multiplication of the transformed
inputs is the transform of their product. In particular the G action
on the last leg of $C^{\otimes l}$ can be implemented by transposed
substitution matrices on the other two legs. Integral changes with
unit determinant have integral actions and inverses. The same holds
for coincident sites.

Write $\mu=(\log p)\sum d_{p,j}(V)/r$. Remove the integral output
basis change of a Smith decomposition and the zero rows, leaving
$\operatorname{diag}(p^{d_{p,j}})U_0$ with $U_0$ unimodular.
In the l-th power, keep the output strings whose total Smith cost
in log units is at most $l(\mu+\epsilon)$. For fixed $\epsilon>0$
these account for $D-o(D)$ indices by the weak law for independent
uniform indices. Invert the retained diagonal after multiplying
by $p^s$, $s=\lceil l(\mu+\epsilon)/\log p\rceil$. This is an
integral map. We obtain $p^s(1,1,L)C^{\otimes l}$ where L consists
of the retained rows of $U_0^{\otimes l}$.

Apply the spanning lemma to the row space of L modulo p. Lift each
of the resulting group elements to a determinant-one integral matrix
in each factor. This is possible over the valuation ring of the
algebraic closure by lifting elementary matrices. Stacking the
rotated row matrices $L\rho(g)$ gives full column rank after reduction,
hence an integral left inverse by a unit minor. Use the covariance
above to form a copy of $p^s(1,1,L\rho(g))C^{\otimes l}$ for each g.
A direct sum of these copies, folded on the two inputs and retained as a
stack on the output, costs at most the original price plus
$w\log(1+\lceil\log_2 D\rceil)$ with w the width of the sites.
If sites coincide one may group the folding and stacking maps at each
site, retaining a single common copy label for the direct sum there.

The integral left inverse recovers $p^s C^{\otimes l}$. It follows that
$$
 l P_\lambda(C)-\lambda s\log p
   \le l P_\lambda(T)+w\log(1+\lceil\log_2 D\rceil).
$$
Divide by l, pass to infinity, then take $\epsilon$ down to zero. This
proves (1).

## What remains for the orbit

Summing **additional** loss over the eligible primes costs at most
$\lambda/r$ times the log gcd of the maximal minors of V. This follows
from the determinantal divisors. Unlike an exact square diagonal
model, the bare convolution price, excluded residue characteristics,
and rank-deficient V are not settled by this argument. In particular
there is no implication that a non-descent path itself realizes a
small global height.

[A]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L158-L240

## Refinement for every prime

Here is an extra estimate even when r fails the digit condition. It uses
a finite list of one-variable averages instead of the uniform average in
(1). Reduce the unimodular matrix $U_0$ from the Smith decomposition
modulo p, over $F=\overline{\mathbb F}_p$. Order the rows by nondecreasing
$d_{p,j}$. One may first multiply on the right by any degree-$r-1$
substitution from $\mathrm{SL}_2(F)$, by the covariance used above.
Pivot in this row order, choosing any available nonzero column and using
the pivot to clear later rows. Give the exponent j of each pivot column
the cost $c(j)$ equal to the Smith order of its pivot row.

On $\{0,\ldots,r-1\}$ use the partial order of **digitwise comparison**
in base p. The available digits may now form only a truncated grid.
Define
$$
             \alpha=\max_{I\ne\varnothing\text{ downset}}
                        \frac1{|I|}\sum_{j\in I} c(j).
$$
Then for any such pivot choices
$$
         \boxed{P_\lambda(C)-P_\lambda(T)\le
                            \lambda(\log p)\,\alpha.}           \tag{3}
$$
The full set is a downset, so this bound lies between the mean and maximum
Smith costs. Its benefit is that the test is finite for every prime,
including 2 and 3. Any valid pivot choice can be used independently at
each prime.

**Proof.** Keep the rows in the l-th power with order at most
$l(\alpha+\epsilon)$ for fixed $\epsilon>0$. Call their span U over F.
Every retained row of the tensor power of the echelonized matrix lies
in U, since each row operation adds only earlier rows, of no greater
cost in each factor. The echelonized matrix has nonzero diagonal
and is triangular in pivot order.

For an arbitrary annihilator W, degenerate **only W** to a coordinate
downset J as in the spanning lemma, using only the primal substitution.
The primal proof still works: lowering any nonzero digit by one always
lands in the truncated grid. For a uniformly random string in J, the
conditional law of any one coordinate given all others is uniform on
a nonempty digit downset. Its conditional expected cost is at most
$\alpha$, so the total expected cost is at most $l\alpha$. Markov's
inequality leaves at least the fraction
$\epsilon/(\alpha+\epsilon)$ of J with total cost at most
$l(\alpha+\epsilon)$. On precisely those labels the corresponding
echelon rows have an invertible triangular submatrix. Thus the rank
of the pairing of U with this limit is at least that fraction of
$\dim W$. By rank semicontinuity some translate attains at least as
much on the original W.

It now takes only $O_{\alpha,\epsilon}(1+\log D)$ translates to span
the full dual. Lift them and reconstruct as before. Inverting the
retained Smith scalings costs $\lambda\log p$ times at most
$\lceil l(\alpha+\epsilon)\rceil$. This proves (3) after taking the
two limits.

**An orbit-specific improvement.** Suppose V has at least two consecutive
rows of the actual height table. Consecutive odd heights are coprime by
$2^{g_i}x_{i+1}-3x_i=1$. Thus the first column has a unit at every p.
It follows that at least one of the order-zero Smith rows has a nonzero
coefficient in column zero before any optional substitution. Start with
that pivot. Every nonempty downset contains zero, so
$$
          \alpha\le \max_{1\le s\le r}
                   \min\left\{\frac{\sum_j d_{p,j}}s,
                         (1-1/s)\max_j d_{p,j}\right\}.
$$
In particular a positive maximum can never be the exact charge in (3)
with this choice. This estimate does not resolve whether the mean cost
alone always suffices at the excluded characteristics.
