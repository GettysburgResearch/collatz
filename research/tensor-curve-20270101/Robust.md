# Sparse products cannot stay small on almost an entire cycle or escape window

**Explore · PROPOSED, unconditional.** This strengthens [Dilation](Dilation.md)
and [Sparse](Sparse.md). We now allow a positive fraction of errors,
real coefficients, and very different heights on the same date.
The proof uses [Overlap](Overlap.md), then a finite alphabet argument:
reduce a relation on the classes of rationally proportional states
modulo a prime and raise the shift operator to that prime. Unlike
Galois conjugation of a Fourier zero, this works on a finite interval.

## 1. Statements

Let $v(x)=(v_p(x))_p$ be the vector of prime exponents and use
$\|w\|_S=\sum_{p\notin S}|w_p|\log p$.
Fix $m\ge1$ and take $m$ distinct integer shifts $h_j$. Use the
ordinary odd trajectory $2^{a_i}x_{i+1}=3x_i+1$, and either

* a primitive positive odd cycle of period $n$, taking all $n$
  dates $i$ and distinct shifts modulo $n$, as the cycle minimum
  tends to infinity, or
* a fixed escaping positive odd launch, taking $N\le i<2N$,
  with $0\le h_j\le c_m N$, as $N\to\infty$.

There are constants $c_m,\beta_m>0$ depending only on $m$ such
that in either case, for **every** choice of the shifts, every
$u\in\mathbb R^m$ and every set $S$ of boundedly many primes,
at least a proportion $\beta_m$ of the dates have
$$
 \boxed{\displaystyle
   \left\|\sum_j u_j v(x_{i+h_j})\right\|_S
     \ge \beta_m\|u\|_\infty \min_j\log x_{i+h_j}.}               \tag{1}
$$
The same assertion holds for $v(x)/\log x$ with the minimum
logarithm on the right removed. The constants may be decreased
to work in both statements. Sufficient largeness may depend on
the bound on $|S|$ and on the fixed escaping launch. The dates
can depend on $u$.

For any nonzero integer exponent list, (1) lower bounds the log
height of the product, even after multiplying by an arbitrary
rational $S$-unit, by half the right side on these dates.
For fixed shifts on an escape one may take arbitrarily large
windows. There is no lower bound on the size of a product on
every single date.

## 2. What (1) would cost if every shifted state were distinct in prime support

For a fixed finite set of distinct positions at a random date,
put $V_j=v(Y_j)$, $Y_j$ the state at position $j$, and
$w_j=V_j/\log Y_j$. The $w_j$ are nonnegative unit vectors in
the full norm. The overlap of two is (1) of Overlap with
$F=G=X$. For any fixed tolerance $\epsilon>0$ and probability
loss $\rho>0$, outside a set of probability at most $\rho$
we have a partition of these positions with the following
properties:

1. Within any part, every ratio belongs to a fixed finite
   list of positive rationals. Thus the $V_j$ differ there
   by $O(1)$ in full norm, and the $w_j$ by $o(1)$.
2. Between parts all overlaps are at most $\epsilon$.
3. The lost mass $\|w_j\|_\varnothing-\|w_j\|_S$ is at most
   $\epsilon$ for each position.

Indeed join every pair in the finite lists supplied by Overlap O1
and take connected components. Take the probability loss per
pair small enough for the union bound. Products along simple paths
still belong to a fixed finite list. Item 3 follows by the
bounded-return argument of Overlap §4. This works for any **fixed
number** of positions even if their relative shifts depend on
the trajectory. Coincident positions are first identified.

Suppose a selection of $m$ positions has coefficients $u_j$
of maximum absolute value one. Let $b_C=\sum_{j\in C}u_j$
in the induced partition and choose a representative $Y_C$
in each part of that selection. Then
$$
 \left\|\sum u_j V_j\right\|_S
   \ge (1-2m\epsilon)\sum_C |b_C|\log Y_C-O(1).                \tag{2}
$$
To see this, replace the $V_j$ by the representative vectors.
For each prime outside $S$, assign it to a part with largest
**normalized** entry $w_C(p)$. Each part loses at most
$(m-1)\epsilon$ of normalized mass to the other parts.
At that prime the absolute sum is at least the assigned term
in absolute value minus the other absolute terms. Summing gives
(2) after allowing for $S$. The same argument for $w_j$ gives
the analogous bound with all log factors removed and error $o(1)$.

For later use, if $V_j$ is instead $v(Y_j^2+d)$ for a fixed
positive squarefree $d$, O1 gives **all singleton parts** outside
a vanishing proportion of dates for every fixed set of distinct
shifts. In that case the bound improves to
$(2-o(1))\sum_j |u_j|\log Y_j$ simultaneously for all $u$.
No dilation is needed for these quadratic values.

## 3. Finite shifts which remove all coincidences

We give the proof by contradiction. Failure of a uniform positive
bound in either version gives a sequence with
$\|u\|_\infty=1$ for which the left side divided by the indicated
scale tends to zero in probability. Pass to a subsequence
$u\to u^*$ with $\|u^*\|_\infty=1$. For uniformity in the fixed
bound on $|S|$ it suffices throughout that the mass lost in item 3
tends to zero in probability. If no common constants worked,
choose the successive examples far enough along each violating
sequence that this loss is below $1/j$ except with probability
$1/j$ for each of the $m$ arms, at example $j$. Equivalently
one can first prove the result for $S=\varnothing$ with (2)
on the partition, then apply the same partition bound with item 3.
For the escape case allow a sequence of fixed launches chosen the
same way, far enough out that the sum of the log corrections
on the tail starting at $N$ tends to zero, the tail minimum
tends to infinity and $\log x_0\le N$. These choices are possible
by the counting argument of Dilation §3 on a simple path (the
endpoints are distinct there too).

A partition of $m$ indices imposes the zero-sum constraints
$\sum_{j\in C}u_j^*=0$ for all its parts. Consider **all**
partitions obeying this condition. Their combined matrix has
entries zero and one, rank less than $m$, and hence a common
nonzero integer solution $e$ with $\sum|e_j|\le m!$ by signed
minors. If there are no such constraints we may use a unit vector.

Here is how large a dilation can be needed, fixed before the
violating sequence. At a uniform date on a cycle, or on the first
half $[N,3N/2)$ of the escape interval, Overlap O1 applies to
any two positions with offsets up to $N/2$ in the escape case.
Its gap constant can be fixed absolutely by $\log x_0\le N$
and summing the odd gap identity from the launch to $2N$.
Choose one finite list $Q$ for raw pairs, with overlap threshold
$1/2$ and probability loss less than $1/(10m^2)$. Remove 1 and
ratios that cannot occur between odd positive integers, and
include reciprocals. Take a fixed set of more than
$\binom m2(|Q|+1)$ distinct primes $\ell>m!$.
Write $P$ for their maximum and take $c_m=1/(2P)$.

After a subsequence, every pair difference of the initial shifts
has a limiting phase $\alpha_{jl}$ on the circle, measured by
$(h_j-h_l)B/n$ on cycles and $(h_j-h_l)\log_2 3$ on escapes.
By Dilation (6) and the vanishing tail correction on an escape,
the log ratio at the dilated positions $\ell h_j,\ell h_l$
is $\ell\alpha_{jl}+o(1)$ modulo one, uniformly in the date.
For each pair and each $q\in Q$ at most one prime can satisfy
$\ell\alpha_{jl}=\log_2 q$ modulo one, since the right side is
irrational. For each pair at most one prime collapses its two
positions modulo the period, as that requires the nonzero
difference to have order $\ell$. Pass to a subsequence fixing
these exclusions. Choose one remaining prime $\ell$.
Then for large examples the dilated positions are distinct
and **no date** has a ratio from $Q$ there. Consequently with
probability at least $9/10$ all the pair overlaps among the
dilated positions are below $1/2$.

## 4. Propagate a partition relation, not a small real error

At a date drawn as in §3 consider all positions which are sums
of $\ell$ shifts, with repetitions. This is a fixed finite
number of positions, bounded by $m^\ell$. Use the partition
of §2 for this whole list with probability loss $1/10$ and
$\epsilon<1/(4m)$. Take item 3 with the loss appropriate to
these positions. Indeed on cycles a translate has the identical
one-date marginal. On escapes all these dates belong to the
original interval, and translating the half-interval costs
at most a constant factor in any exceptional proportion. For
item 3 on the positions, each is a translate of an original
arm by a sum of $\ell-1$ shifts.

For every sum $a$ of $\ell-1$ shifts, apply (2) at the positions
$a+h_j$ with the induced partition. The assumed small norm
holds simultaneously on all these translates with probability
$1-o(1)$, by the same interval inclusion and finiteness. Hence
on the retained dates, up to another $o(1)$ probability loss,
**every part of every one of these selections has sum zero
under $u^*$**. Indeed the nonzero subset sums of $u^*$ have
a fixed positive lower bound in absolute value. Equation (2)
would give a positive lower bound after division by the minimum
logarithm of that selection. This argument uses $u$ *inside*
the sum on the left of (2), so requires no bound on the ratio
between the largest and smallest log heights.

Give each position $b$ the label $f(b)$ equal to the basis
vector of its part in the joint partition. By construction of
$e$ we have
$$
                \sum_j e_j f(a+h_j)=0
$$
for every indicated $a$. Multiply by the corresponding
coefficients and sum over all ordered choices of the first
$\ell-1$ shifts. This is the action of
$(\sum e_j T^{h_j})^\ell$ on the labels at zero, where $T$
means translation. Reducing modulo $\ell$ gives
$$
                      \sum_j e_j f(\ell h_j)=0\pmod\ell .
$$
It is exact over the integers because $\sum |e_j|<\ell$.
But with positive probability the dilated labels are all
different: their overlaps are below $1/2$ by §3, while any
two in the same part would have overlap $1-o(1)$. This forces
$e=0$, the contradiction proving (1).

The proof gives a uniform obstruction to an approximate
multiplicative recurrence of any fixed sparsity. We have no
argument that an arbitrary escaping path or cycle must admit
such a recurrence. Dense relations or relations on a thin set
of dates are not excluded.
