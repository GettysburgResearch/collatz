# A subquadratic bound from the arithmetic of successive contractions

**Explore · PROPOSED.** This uses [Turns](Turns.md) and
[Reverse](Reverse.md), or their separated versions
[SeparatedTurns](../strict/SeparatedTurns.md) and
[SeparatedReverse](../strict/SeparatedReverse.md). The new argument
is elementary linear algebra over the rationals. No quantitative
Subspace Theorem or estimate for Collatz orbits is needed.

**Theorem.** Write $N=\max(2,x,y)$ and $L=\log N$. For every
positive $x$ and positive $y$ coprime to three there is a route
using $T$ and $9T+2$ with **no consecutive edits** and
$$
 \#\text{ raw operations}=
        O\left(L^2\frac{\log\log\log L}{\log\log L}\right)
                     =o(L^2) .                                  \tag{1}
$$
The iterated logs are taken only for sufficiently large $L$.
The same bound holds without the separation condition for the
algorithm in [Routes](Routes.md), including the version with
simultaneous peak $O(N(1+L)^{80})$ from [Low](Low.md).
No efficient numerical cutoff follows from these estimates.

A single contraction may need logarithmic time. We show that
consecutive contractions with **large total cost per group**
are too few for quadratic time. The proof uses sparsity of
the affine translations at these contractions, even when the
words realizing the translations are long.

## 1. A sequence with sparse translations

We normalize both directions together. Put $(p,q)=(2,3)$ on the
forward side and $(p,q)=(3,2)$ on the inverse side. One date is
a division on the former and an inverse multiplication on the
latter. Let $z$ denote the current positive integer, a unit on the
inverse side. We use successive contractions $z\mapsto z'$ until
a fixed bounded range. The properties needed are as follows.
All constants are absolute and can differ between directions.

1. $z'\le\lambda z$ with $\lambda<1$, and the realized word has
   $b$ dates, $a$ other operations, with
   $b=O(L)$ and $Q=q^a/p^b$ between two positive constants.
2. For some fixed $m_0$ and fixed integer $H_0>0$,
   $$
      z'/Q=z+\sum_{\nu=1}^{m_0}
                   c_\nu p^{d_\nu}/q^{e_\nu},                   \tag{2}
   $$
   where $c_\nu\in H_0^{-1}\mathbb Z$, $|c_\nu|\ll1+L$,
   $0\le d_\nu,e_\nu\ll1+L$ and
   $|d_\nu\log p-e_\nu\log q|=O(1)$. Zero entries are permitted.

Here is a verification of the second property from the first
and the marker histories. At a date $j$ the reference multiplier
is $q^{a_j}/p^j$ bounded above and away from zero. In either
direction the changes in the marker $r$ take the form
$$
                      h\,p^j/q^{a_j}
$$
at the new date $j$. The $h$ are in a fixed finite set of
rationals. Indeed the centered coordinate starts at zero
at a departure and is updated at most 64 or 96 times forward
and 40 or 80 times backward by the finite tests, with bounded
integer choices and fixed denominators. The interval arithmetic
encloses these exact updates. The initial markers are $-1$
forward and zero backward, with the extra possibility $1/4$
at date six for separated inverse paths. The total number of
changes is bounded in all cases.

Before a successful test, every wait maintains
$v_p(z-r)\ge j$ at the current date $j$, using the actual integer
in place of the congruent large representative. The same holds
at a departure just before applying a test. Thus through the date
$b$ of a successful test, **or at any earlier truncation date**
$b$, we can choose an earlier or current marker with
$$
         v_p(z-r)\ge b-C,\qquad
         r\in q^{-a-C}\mathbb Z,\qquad |r|=O(1)                 \tag{3}
$$
for a fixed $C$. For a date inside a bounded test use the
preceding departure. On a wait use the maintained marker.
The bound on its denominator follows from its arrival date
$j\le b$ and $a_j\le a+O(1)$. Short initial cases may use
$r=0$ with $C$ enlarged. This argument uses only the clocks of
the test, irrespective of how its successful word is decoded.

For clarity, on the forward side truncate at the first
multiplier $\le c=99999/100000$. Then $c/2<Q\le c$ and
$0\le z'-Qz\le b/2$ by the record estimate in Turns. This
gives a fixed contraction for all sufficiently large $z$,
and the last digit is ordinary. In Routes, truncation may
be earlier at the first actual value $\le199999z/200000$.
It is no later than the first multiplier crossing in the
finite word, and all earlier multipliers exceed $c$, so
$Q>c/2$ and $z'-Qz=O(b)$ by the same prefix-sum calculation.

On the inverse side use the success supplied by a turn. Its
multiplier is bounded below by a positive constant. A level-zero
grid seed has the reference multiplier. A crossing on propagation
divides the previous multiplier by three after zero or more
doublings, with the previous multiplier above $c$. One may
also truncate at the first crossing on a successful word, with
$c/3<Q\le c$, provided the required boundary guard is maintained.
For a first crossing every proper prefix multiplier exceeds $c$,
and each inverse multiplication subtracts $1/3$ after scaling.
Thus $|z'-Qz|\le b/3$. For an untruncated success in the tests,
one can instead read the bounded offset directly from the final
item, which is $2^e W+d$ with
$W=q^{a_b}(z-r)/p^b-h$, bounded $e,d,h,r$, and
$Q=2^e q^{a_b}/p^b$. The short initial hits have the same
boundedness. For Routes each grid injection has bounded
additive offset and at most 40 subsequent inverse multiplications
with bounded runs of doublings by [Routes](Routes.md). This
also gives $|z'-Qz|=O(1+b)$. The searches there include every
needed successful test at or before the search termination,
in the sense that the first hit cannot be later than a hit
provided by the turn argument. Thus (3) still holds at the
date used by the algorithm.

Now $d=z'-Q(z-r)$ has size $O(1+L)$ and bounded denominator.
Indeed (3) bounds its denominator at $p,q$ by fixed powers and
there are no other primes in the denominator of the marker.
Consequently $z'/Q=z-r+d\,p^b/q^a$ has exactly the form (2).
The separated concatenations obey the same guards as in the
two cited proofs, using the untruncated separated inverse test
and its ordinary first reverse slot.

## 2. Long groups lie in linear subspaces

Partition one side into disjoint chronological groups of $k$
consecutive contractions, leaving a possible short remainder. Take
$k\le\log\log L$. Denote the first and last integers of a group
by $x_0,x_1$ and its total dates and other operations by $B,A$.
Iteration of (2) gives
$$
 x_0+\sum_{i=1}^m v_i=p^B q^{-A}x_1,\qquad
 v_i=c_i p^{d_i}q^{-e_i},\quad m=m_0 k .                         \tag{4}
$$
Here each date pair in (2) has simply been increased by
the preceding cumulative clocks. In particular
$0\le d_i,e_i\ll kL$, $|d_i\log p-e_i\log q|\ll k$,
$H_0c_i$ is integral and $|c_i|\ll1+L$.
Call the group long if $B\log p\ge 3L$.
Its first coordinate $x_0$ satisfies $1\le x_0\le e^L$.

Partition the long groups into boxes by putting each of
$d_i\log p,e_i\log q$ in intervals of length
$w=L/(10m)$. There are at most $(C m k)^{2m}$ boxes.
In each box, over the rows in the box, the column of $x_0$
is a linear combination of the $m$ columns of $v_i$.

To prove this choose a basis of $r\le m$ columns among the
$v_i$. Consider a determinant $\Delta$ using the $x_0$
column and these $r$ columns on any $r+1$ rows.
At infinity its absolute value is at most
$$
                  \exp(L+O(m(k+\log L+\log m))).
$$
At $p$ we may replace the first column by $p^B q^{-A}x_1$
since the omitted columns are linear combinations of
the chosen columns. At $q$ keep $x_0$ as given. Therefore
$$
 \log(|\Delta|_p|\Delta|_q)
   \le -3L+\sum_{\text{chosen }i}
       \left(\max e_i\log q-\min d_i\log p\right)+O(m)
   \le -3L+r(w+O(k))+O(m)
$$
if $\Delta\ne0$. The extrema are over rows in the box.
At all other finite places the product of absolute values
is at most $H_0^r$. These bounds contradict the product
formula for a nonzero rational number for large $L$. This
proves the linear combination assertion, including that
the rank cannot be zero on a nonempty box.

## 3. A real-size separation argument

The $x_0$'s in any subset of disjoint chronological groups
decrease by a factor at most $\lambda<1$ at each step.
Consider any box from §2, keeping $r$ basis columns, and
write $x_0=f(v)$ on its rows for a single linear functional.
Its coefficients may be arbitrarily large.

We give a rank reduction that does not need any bound on the
coefficients of $f$. Suppose a current subset of $s$ rows has
rank $r\ge1$ with respect to the chosen $r$ columns. Set
$\kappa=-\log\lambda>0$. Unless
$$
                  s\le C m(k+\log L+\log m),                    \tag{5}
$$
keep the last half of the rows, discarding the first one in
particular. On all retained rows $x_0\le e^{-\kappa s/3}x_*$,
where $x_*$ is the first value before discarding.
Partition the retained rows by the same clocks on the $r$
chosen columns, now using boxes of width $\kappa s/(20r)$.
Each such box has rank strictly below $r$.

Indeed, if $r$ rows in the new box form a basis, their
determinant $\Delta'$ in these columns satisfies
$$
              |\Delta'|\ge
                   \exp(-\kappa s/20-O(r(k+1))).                \tag{6}
$$
The proof is by the same denominator calculation as in §2
without the first column. In detail, factor from column $i$
the number $H_0^{-1}p^{\min d_i}q^{-\max e_i}$.
The remaining matrix is integral with nonzero determinant.
The difference of the two extrema in log scale is at most
$\kappa s/(20r)+O(k)$ per column, giving (6).
By Cramer's rule the first vector before discarding is a
linear combination of those basis vectors with each coefficient
of size at most
$$
       \exp(\kappa s/20+O(r(k+\log L+\log m))).
$$
Apply $f$, use the smallness of the retained $x_0$'s, and
divide by $x_*>0$. This is a contradiction for $C$ large in
(5). Thus every new box has smaller rank. Rechoose a column
basis inside each one. The restriction of $f$ still expresses
$x_0$ as a linear combination of those columns.

## 4. Counting and the final bound

We spell out the asymptotic choice since a loss at every
rank matters. Take
$$
 k=\left\lfloor c_1\frac{\log\log L}{\log\log\log L}\right\rfloor
$$
for a sufficiently small fixed $c_1>0$, so $m=m_0 k$.
We claim there are fewer than $L/k^3$ long groups.
Otherwise the largest box of §2 has size $s$ with
$$
             \log(L/s)\le 3\log k+2m\log(Cmk).
$$
At a reduction of §3 retain the largest new box. From the
clock ranges there are at most $(1+CmkL/s)^{2m}$ boxes.
Thus for the new size $s'$,
$$
     \log(L/s')\le\log(3L/s)+2m\log(1+CmkL/s).
$$
Since there are $O(L)$ contractions, increasing constants
gives after at most $m$ such reductions the bound
$$
           \log(L/s)\le \exp(O(m\log(2m))) .
$$
Take $c_1$ sufficiently small to make the right hand side
at most $\sqrt{\log L}$. It follows that $s\ge L^{1-o(1)}$
at every stage, so (5) is never met. We reach rank zero
with a nonempty set of positive first coordinates, impossible.
This proves the claim.

There are $O(L/k)$ complete groups by geometric decrease
of the integers. Short groups cost $O(L)$ operations each
since the two total clocks agree in log scale up to $O(k)$.
Long groups cost $O(kL)$ each, giving $O(L^2/k^2)$ in total.
Any incomplete group costs $O(kL)$. The bounded endgames
are absorbed in the constants. Summing both directions proves
(1), using exactly the same paths as the stated constructions.
The proof does not supply a matching lower bound. In particular
a worst-case linear bound in bit length remains open here.
