# Halving the number of independent clocks

**Explore · PROPOSED.** This strengthens [Determinant](Determinant.md).
It uses only §§1–2 there and the associated finite contraction
certificates. The rest of the argument is elementary. In particular
there is no dependence on a quantitative Subspace Theorem.

**Theorem.** For some absolute $c_0>0$, all positive $x,y$ with
$3\nmid y$ have a path by $T$ and $9T+2$, with no adjacent edits, of
raw length
$$
        O\left(L^2\exp(-c_0\sqrt{\log\log L})\right),
        \qquad L=\log\max(2,x,y),                               \tag{1}
$$
for sufficiently large $L$. This holds simultaneously with the
peak bound of [SeparatedBalance](../strict/SeparatedBalance.md).
It holds for the other route constructions satisfying the two
hypotheses of Determinant §1 too. Logarithmic length for every pair
remains open.

The issue is that applying the real separation argument once for
each lost dimension can be expensive. We instead show that among
terms much larger than the value they sum to, every term has to
share a clock with some other term after a low-cost partition.
One pays for a new fine box at most logarithmically many times.

## 1. A linear form on short integer vectors

Let $a$ be any rational row vector of dimension $h\ge1$. Let $c$
range over integer columns with entries of absolute value at most
$U\ge2$. The nonzero values $a c$ have their $\log|a c|$ in a union
of at most $h$ intervals of length $O(h\log(2hU))$. The same holds
for their $p$-valuations, with $p$ a fixed prime.

Indeed order the real logarithms or valuations and cover from the
smallest, each time starting at the first value not yet covered. If
$h+1$ representatives are chosen, select a minimally dependent set
of their integer vectors. By using nonzero maximal minors on a
basis of rows, there is an integral dependence with all coefficients
nonzero and at most $h!U^h$ in absolute value. Apply $a$. With
sufficient separation the largest real term would exceed the sum
of all the others, or there would be a unique smallest $p$-valuation.
Both are impossible. This proof also works when $a$ has arbitrarily
large height.

## 2. Setup for a reduction

Use the disjoint chronological groups in Determinant §2, with a
larger group size
$$
   k=\lfloor \exp(c_0\sqrt{\log\log L})\rfloor,\qquad m=m_0k .
$$
Here $m_0$ is the fixed number of terms allowed in each contraction.
Take $c_0$ sufficiently small. A long group has $B\log p\ge3L$.
All assertions through the end of Determinant §2 remain valid:
the error $O(m(k+\log L+\log m))$ there is still $o(L)$. Thus if
there are at least $L/k^3$ long groups, one box of rows satisfies
$$
    \log(C L/s)\le O(m\log(2m)),\qquad
    x=\sum_{i=1}^m g_i p^{d_i}q^{-e_i} c_i .                  \tag{2}
$$
Here $s$ is the number of rows, $x$ their positive group-start
coordinate, $C$ a sufficiently large fixed constant, $g_i$ fixed
rationals and $c_i$ variable integers with $|c_i|\le C L$. The
fixed denominator has been absorbed into $g_i$. As in that proof,
the log starts decrease by at least a fixed $\kappa>0$ between
successive rows. The clocks $u_i=p^{d_i}q^{-e_i}$ have
$0\le d_i,e_i\le C kL$ and $|\log u_i|\le Ck$.

Call a collection of terms sharing one clock a group of columns.
Initially each column is alone. We keep a sum
$$
                 F=\sum_{i=1}^r u_i a_i c_i ,                  \tag{3}
$$
where now the $c_i$ are integer vectors of total dimension at most
$m$, each $a_i$ is a fixed rational row, and each $u_i$ is one of
the original clocks. Initially $F=x$. In each round we restrict
the rows, change $F$ by at most $x/(4m)$ pointwise and reduce the
number $r$ of groups to at most $\lfloor r/2\rfloor$. The bounds
on the $c_i$ and clocks are preserved. Since there are at most $m$
rounds, $x/2\le F\le2x$ throughout.

## 3. One round

We assume the row counts before and after the partitions below are
$L^{1-o(1)}$. The bookkeeping in §4 justifies this assumption.

**Setting aside small terms.** By §1 partition the rows according
to an interval for each $\log|a_i c_i|$ or the zero case. Retain
the largest part, of size $s_1\ge s/(m+1)^m$. In this part each
nonzero summand in (3) has its log magnitude in a fixed interval
of length $O(m\log(2mL)+k)$, including variation in its clock.
Set $D=\kappa s_1/(20m)$. Delete rows whose $\log x$ is within
$D$ of any such interval. The spacing of $\log x$ shows this
removes fewer than half the rows. Keep the largest component in
the remaining real line, with at least $s_1/(2m+2)$ rows. Each
summand now has magnitude either always at most $e^{-D}x$ or
always at least $e^D x$. Drop all small summands. Their total
cost is at most $m e^{-D}x<x/(4m)$.

**One fine box.** For each remaining group put both $d_i\log p$
and $e_i\log q$ into intervals of length $w=D/(20m)$.
Keep the largest such box. There are at most
$(1+C kL/w)^{2m}$ boxes, increasing $C$ if needed. We will make
no further clock subdivisions at this resolution during the round.

**Merging on exact dependence.** Within each group choose a basis
of its columns $u_i c_{ij}$ over the retained rows. This means
choosing actual columns and rewriting that group's contribution in
that basis, which leaves the bounds on its integer entries intact.
Drop empty groups. If the union of these bases is dependent, take
a fixed nonzero rational dependence. Write it as
$$
                        \sum_i u_i b_i c_i =0 .                 \tag{4}
$$
On a row where all $b_i c_i=0$, there is an internal dependence
in at least one group on the subset of such rows. In the other
case at least two distinct groups attain the minimum $p$-valuation.
Record a pair $i,j$ attaining it. Since
$$
            d_i-d_j=v_p(b_jc_j)-v_p(b_ic_i),
$$
§1 gives at most $O(m^3\log(2mL))$ possible integer differences
for that pair. For each difference there are $O(1+k)$ possible
values of $e_i-e_j$ by real balance. Partition by the all-zero
case or by the pair and these two differences. Keep the largest
part. This costs only a polynomial factor in $m,k,\log L$.

In the all-zero case reselect internal bases, losing at least
one column. In the other case $u_i/u_j$ is constant on the part,
so concatenate the two **integer** vectors and use $u_j$ as
clock, absorbing the fixed ratio into the rational coefficients
on the first vector. This merges two groups. Reselect internal
bases. Repeat whenever dependence remains. Neither the total
dimension nor group count increases. At least one decreases on
each iteration, so at most $2m$ such partitions suffice. We may
be left with groups whose contributions are small because of a
merge. There is no need to classify these again in this round.

**Every remaining group has merged.** The surviving columns are
independent. If none survive, positivity of $F$ is contradicted.
Otherwise select a nonsingular square minor on all these columns.
Its absolute value is at least
$$
                    \exp(-mw-O(mk)).
$$
Indeed in each column factor out $p^{\min d_i}q^{-\max e_i}$.
The residual matrix is integral. The logarithm of each factor is
at least $-w-O(k)$ since all its clocks still lie in the same
box. Put $x_*=\max x$ over the rows now remaining. From (3)
and $F\le2x$ Cramer's rule bounds every rational coefficient
in the final bases by
$$
          x_*\exp(mw+O(m(k+\log(2mL)))) .
$$
Each entry is bounded by $CL\exp(Ck)$. Thus on a row attaining
$x_*$ each surviving group's contribution has magnitude less
than $x_* e^{D/2}$. An unmerged group still represents precisely
its original contribution on that row, which was at least
$x_*e^D$. This is impossible. Consequently each surviving group
includes at least two groups from the start of the round. This
proves the halving claim.

## 4. Accounting

Let $R=\log(C L/s)$ at the start of a round, with $C$ large
enough that $R\ge1$. Retaining a largest part in the first
partition and deleting and splitting by $\log x$ increases $R$
by $O(m\log(2m))$. Since $w\gg s_1/m^2$, the fine box costs
at most $O(m(R+m\log(2m)))$ more in the logarithm. The merges
and basis restrictions cost $O(m\log(2m\log L))$ in total.
In particular
$$
             R_{\rm next}\le (2m)^{C'}(R+1+\log\log L)
$$
for a fixed $C'$. With (2) and at most $1+\log_2 m$ rounds,
all these logarithms are bounded by
$$
             \exp(O(\log^2(2m)))(1+\log\log L).
$$
Choose the fixed $c_0>0$ sufficiently small that this is at
most $(\log L)^{1/2}$ for large $L$. This argument applies
inductively to every partial round too, since the indicated
losses are upper bounds for its individual partitions. It
justifies the assumed row sizes and the inequalities involving
$D$ and $w$. Halving now gives a contradiction with $F>0$.

Thus there are fewer than $L/k^3$ long groups. The $O(L/k)$
short ones cost $O(L)$ each, the long ones $O(kL)$ each, and
the final incomplete group $O(kL)$ altogether. Sum both sides
of the route as in Determinant §4 to obtain (1).

For a concrete choice in the [algorithm](Spaced.md), $c_0=1/100$
works. Indeed $C'=4$ suffices for all sufficiently large $m$
by the individual costs above, regardless of the implicit fixed
constants. Then the log of the bound on $R$ after iteration is at
most $(4/\log 2+o(1))\log^2 m+O(\log\log\log L)$. This is less
than $(\log\log L)/2$ eventually. This choice does not provide a
practical cutoff.
