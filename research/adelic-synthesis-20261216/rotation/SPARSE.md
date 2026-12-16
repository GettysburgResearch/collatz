# A sparse difference cannot hide in an approximately low-rank Hankel table

**Proposed written theorem.** This uses the bounded-period
approximation of [Branch](../rank/BRANCH.md), which in turn uses
[Binary](../BINARY.md). All arguments below are elementary.
No restriction on the growth rate of an escaping orbit is made.

## 1. Statement

Take N distinct positive shortcut states $x_0,\ldots,x_{N-1}$ with
$$
       2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod 2.
$$
Assume $\log_2 x_0\le(1-\tau)N$ for a fixed $0<\tau<1$.
Fix $0<b<1/2$, $m=\lfloor bN\rfloor$, and take the table
$$
        A(i,j,k)=x_{i+j+k},\qquad
       0\le i,j<m,\qquad 0\le k\le N-2m .
$$
For every fixed r there are $\epsilon>0$ and $N_0$ depending on
$b,\tau,r$ such that for $N\ge N_0$, **every rational tensor
of slice rank at most r differs from A on at least an $\epsilon$
fraction of its entries**.

In particular the rational slice ranks must diverge even after arbitrary
changes on a vanishing fraction of entries on prefixes of any fixed
escaping trajectory. Large primitive cycles can also be tested starting
at their minima. This is an exact agreement result with erasures.
No size bound is imposed on the erased values.

## 2. A one-sided sparse support test

Here is the local statement we need. Fix $R\ge1$ and $c>0$.
Consider boxes of indices $0\le i<n_1,0\le j<n_2,0\le k<n_3$
with $cN\le n_l\le N$. Let I be any integer interval of length
at least $cN$ within the sum range, at distance at least $cN$
from both ends of that range. Suppose the table $f(i+j+k)$ over
a field agrees off $o(N^3)$ cells with a tensor of slice rank
at most R. There exists $\delta>0$, depending only on c and R,
such that the number U of nonzero dates of f in I cannot satisfy
$$
                        \delta N \le U\le 2\delta N                \tag{1}
$$
for sufficiently large N. Values outside I are unrestricted.

Indeed put $l=R+1$. Choose a date t uniformly from the nonzero
dates in I. Choose the sign $s\in\{1,-1\}$ toward the longer side
of I from t. Fix a sufficiently small constant $\rho>0$ depending
on c and l, and choose an integer q uniformly in
$[\rho N,2\rho N]$. For example take
$\rho=c/(1000(l+1)^2)$. Choose a triple $(i_0,j_0,k_0)$ of
sum t uniformly from those at distance at least $cN/10$ from
all faces of the box. There are $\gg_c N^2$ such choices.
To see this, split t proportionally to the three capacities
$n_l-1$. If a small capacity would leave a coordinate too near
a face, instead remove $\lceil cN/8\rceil$ from each end of
each coordinate first and split the residual t proportionally
to the residual capacities. The residual total and its distance
to the new upper end are both $\gg_c N$. Rounding and varying
the first two coordinates by sufficiently small fixed multiples
of N, with compensation in the third, gives the claim.

Use the three lists indexed by $0\le a,d,e<l$:
$$
        i_a=i_0+sqa,\qquad j_d=j_0+sql d,\qquad
                         k_e=k_0-sq(l+1)e .
$$
Every index is in its box. Their sum is $t+sqD$ for
$D=a+ld-(l+1)e$. We have $D=0$ exactly on the diagonal
$a=d=e$, by reduction modulo l. If $D>0$, the sum lies in I.
For any fixed positive D and t the probability that this displaced
date is nonzero is at most $U/(\rho N-1)$ by injectivity in q.
Choose $\delta$ so small that the union bound over $l^3$ triples
costs below $1/3$.

The probability of hitting any erased cell on these lists is $o(1)$.
In fact for fixed q and list positions, and separately for each
sign, a specified output cell determines the original triple by
translation and hence also t. Its probability is
$O_c(1/(UN^2))=O_{c,\delta}(N^{-3})$. Sum over erasures and the
fixed number of list positions. Thus the lists can be chosen so
that the restricted table agrees exactly with the proposed
low-rank tensor and vanishes whenever $D>0$, with every diagonal
entry nonzero.

Such a table has slice rank at least l. Otherwise take the
annihilators of the singled-out vectors on each leg. Their
codimensions sum to less than l. Echelon bases with **least**
nonzero index as pivot in the first two spaces, and **greatest**
nonzero index as pivot in the third, must have a common pivot z.
Contracting with the three corresponding vectors kills every
slice, yet only the term $(z,z,z)$ can contribute on their
support, and it contributes a nonzero value. This proves (1).
The one-sided construction avoids any assumption on how the
nonzero dates meet the boundaries of I.

## 3. Removing the periodic multiplier

Suppose §1 fails along a sequence with a fixed rank bound and
vanishing edit fraction. Apply [Branch](../rank/BRANCH.md) with
any growing integer moduli since exact agreement implies agreement
modulo each of them. After passage to a subsequence there is a
**fixed** periodic binary word w of period P agreeing with $u_t$
off $o(N)$ dates. This is a global word, not just a stationary
distribution of short blocks.

Let q count its ones per period and write $\lambda=3^q/2^P$.
The P-step affine composition has slope $\lambda\ne1$, so has a
unique rational fixed point. Its successive values give a rational
periodic sequence $z_t$ satisfying $2z_{t+1}=3^{w_t}z_t+w_t$.
Set
$$
                 U_t=\lambda^{-\lfloor t/P\rfloor}(x_t-z_t).
$$
Then $U_{t+P}=U_t$ except at $o(N)$ dates, because each faulty
departure affects at most P such comparisons.

The table of U also has a bounded slice rank fit off $o(N^3)$
cells. Subtract the table of the periodic $z_t$, which is a sum of
at most $P^3$ separated products by splitting the three index
residues. On each residue triple the multiplier
$\lambda^{-\lfloor(i+j+k)/P\rfloor}$ is a constant times the
product of the three multipliers for the individual indices.
Thus multiplication costs at most a factor $P^3$ in slice rank
and preserves the agreement set.

## 4. From rare changes to near constancy

Choose a fixed $0<\eta<\min(\tau,b,1-2b)/100$.
For every multiple h of P in $[0,\eta N]$ consider
$$
                     f_h(t)=U_{t+h}-U_t
$$
and the fixed interior $I=[3\eta N,(1-3\eta)N]$ rounded inward.
The table of $f_h$ on the original first two legs and third leg
shortened by h has a bounded slice rank fit off $o(N^3)$ cells,
uniformly in h, by subtracting two restrictions. The hypotheses
on the box and the interval in §2 hold with a common $c>0$ for
large N.

Let $U(h)$ denote the support count of $f_h$ in I.
It starts at zero and $|U(h+P)-U(h)|=o(N)$ uniformly, by the
P-step comparison in §3. The gap (1) applies for arbitrarily
small fixed $\delta>0$, with common parameters and a uniform
error bound. Consequently $U(h)=o(N)$ uniformly over these h.
Otherwise some first crossing of a sufficiently small threshold
would lie in the forbidden interval.

Any larger positive multiple of P between two points of I splits
into a bounded number of multiples at most $\eta N$. Telescoping,
the count of unequal pairs at each such lag in I is $o(N)$.
Thus only $o(N^2)$ pairs in I of equal residue modulo P have
different U-values. In each residue class a single value accounts
for all but $o(N)$ of the dates in that class. For example the
match probability of two independent uniform draws is bounded
above by the largest atom.

## 5. A repeated value is impossible at the required separation

Fix one residue class. Choose dates i in $[4\eta N,5\eta N]$
and j in $[(1-5\eta)N,(1-4\eta)N]$ of that class, both at its
majority U-value. We may require $x_i\ne z_i$ since the observed
states are distinct. For a fixed common positive denominator d
of the $z_t$, the equality of U implies
$$
         2^{j-i}d(x_j-z_j)=3^{q(j-i)/P}d(x_i-z_i).
$$
Hence $2^{j-i}$ divides the **nonzero integer** $d(x_i-z_i)$.
But $j-i\ge(1-10\eta)N$ and
$$
     \log_2|d(x_i-z_i)|\le (1-\tau)N+5\eta N+O(1),
$$
using $x_i+1\le (3/2)^i(x_0+1)$. This contradicts the choice of
$\eta$. No drift hypothesis is needed.

**What is missing.** There is no construction here of a bounded-rank
fit forced by non-descent. Section 5 uses exact equality, which a
single low-precision modular fit need not give. The distinction
matters in particular for trajectories close to periodic words at
short scales.

## 6. Fields, including an exceptional-prime bound

The support test of §2 works over every field. Here is a
prime-sensitive form of the conclusion, comparable to the independent
contraction argument of [Escape](../ESCAPE.md). Retain the larger
start range and arbitrary fixed aspect b from §1.

For each segment and fixed r one may exclude primes with total log
$O_{r,b,\tau}(N)$. Then (with a possibly smaller uniform positive
$\epsilon$) the conclusion of §1 holds **over every field of
nonexcluded positive characteristic**, and over every field of
characteristic zero. No restriction on extension degrees is needed.

First, along a counterexample sequence over fields of characteristic
zero or of prime characteristics tending to infinity, the proof of
Branch gives the same finite list of possible periodic templates.
For clarity, the residue-row argument there works directly over
the field. On a list square of side $l=2^{3r+1}+1$, discard dates
with any error on that square or the next one. The rows indexed
by the $2l-1$ sums, read on the two sets of dates simultaneously,
span dimension at most $3r$ by the polynomial product argument of
[Binary §1](../BINARY.md). At a tested date k and a sum row s,
the two entries $x_{k+s},x_{k+s+1}$ determine the bit if
$2x_{k+s}+1\ne0$ in the field. With a common address step and
offset, use the corresponding translated indices here. Indeed
$$
      2x_{t+1}-x_t=u_t(2x_t+1).
$$
The two zero tests
$2y-x=0$ and $2y-3x-1=0$ define affine hyperplanes which are
disjoint **on the tested rows** after ambiguity is excluded.
They need not be parallel in the ambient space. Splitting a finite
set of distinct bit patterns at a differing column strictly reduces
the affine dimension on each side. Thus there are at most $2^{3r}$
different bit rows. The ambiguity exclusions cost $o(N)$ columns
by [Branch §1](../rank/BRANCH.md) if the characteristic tends to
infinity and none in characteristic zero. The covering argument
of Binary §3 is unchanged. This establishes the periodic input
without a rationality assumption on the approximating tensor.

Even for a **fixed** characteristic at least five, if a particular
periodic approximation of the bits is known separately, the argument
of §§3–4 applies over that field. Use the affine template starting
at zero and following w for $z_t$ in place of the rational periodic
choice. It satisfies $z_{t+P}=\lambda z_t+c_{t\bmod P}$ with
$\lambda$ a unit. On each residue the solution in period time k
is a combination of $1,\lambda^k$ when $\lambda\ne1$, and of
$1,k$ when $\lambda=1$. Each gives bounded slice rank by splitting
index residues as before. Thus the majority conclusion for the
normalized residual still holds. This does not infer low ambiguity
or an integer divisibility contradiction in fixed characteristic.

For the quantitative exclusion, allow all periods and words in
the fixed finite list from the first paragraph of the proof. For
each take the rational periodic $z_t$ and its common denominator d
from §3. Exclude primes dividing $6d$. For each pair $i,j$ in the
two intervals of §5 in residue zero modulo P with $x_i\ne z_i$,
form the nonzero integer
$$
         E_{ij}=2^{j-i} d(x_j-z_j)-3^{q(j-i)/P}d(x_i-z_i).
$$
Nonvanishing follows from §5 without any assumption on the fit.
There are $\gg_{P,\eta} N^2$ such pairs, and each has log
magnitude $O_P(N)$ by the starting size bound. Exclude for this
word every prime dividing at least half these integers. Their total
log is $O_P(N)$ by taking the product of the absolute values.
Sum over the finite list and also exclude primes $\le\sqrt N$,
which cost $O(\sqrt N\log N)$ even by the trivial count.
A sequence of failures with vanishing edit fraction along any
remaining fields gives the periodic template from Branch and the
majority conclusion of §4. In positive characteristic this would
force the prime to divide all but $o(N^2)$ of the corresponding
integers, impossible. In characteristic zero the same conclusion
is already contradicted by §5. This proves the asserted uniformity.
