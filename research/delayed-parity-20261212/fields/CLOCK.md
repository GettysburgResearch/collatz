# The cumulative halving clock separates from the state characters

**PROPOSED written results.** Use positive odd states
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$, with
$\log_2 x_0\le C N$. The N states may repeat. Put
$A_i=\sum_{j<i}a_j$ and $A_{i,j}=A_j-A_i$.
Take a uniform prime $q\in[Q,2Q]$ and a uniform
multiplicative character $\chi$ modulo q, with
$N,Q\to\infty$ at **any relative rates**.
Use [MODULUS](MODULUS.md)'s convention at nonunits.
For each fixed $h\ge0$, fixed integers $e_0,\ldots,e_h$,
**any fixed nonzero integer a**, and $|b_i|\le1$
chosen before the prime and character, we propose
$$
 \boxed{\displaystyle
  \mathbb E_{q,\chi}
   \left|\frac1N\sum_{0\le i<N-h} b_i
        \chi(2^{A_i})^a\prod_{j=0}^h\chi(x_{i+j})^{e_j}
        \right|^2
       \ll_{C,h,a,e}
       \left(\frac{\log^2(2Q)}Q\right)^{1/5}
               +\sqrt{\frac{\log(2N)}N}.}                          \tag{1}
$$
When $\sum e_j\ne0$ the logarithms on the right can be
omitted. In particular at a typical sampled prime and character
the empirical law of the clock phase and any fixed number
of successive state phases approaches **Haar probability
times the empirical state law**, in the weak topology in
probability. The state law itself can be very far from
Haar by [MODULUS §1](MODULUS.md). The nonzero condition
on a is essential. The conclusion applies also on the
standard cycle, any hypothetical extra cycle, and every
hypothetical escape.

For the single phase of the scaled numerator
$u_i=2^{A_i}x_i$ we have the stronger bound, for every
positive integer k,
$$
     \mathbb E_{q,\chi}
       \left|\frac1N\sum_{i<N}b_i\chi(u_i)^k\right|^2
                 \ll_C k(Q^{-1/3}+N^{-1}).                       \tag{2}
$$
These are elementary character estimates for the ordinary
integer recurrence. The prime-field cancellation comes
from excluding common roots over the rationals' algebraic
closure by a **different** place, above two. The distinction
between roots of nonzero valuation and actual odd states
is important. We need no mixing of the parity tape.

## 1. Counting repeated divisibility at one lag

Throughout let P denote the number of primes in $[Q,2Q]$,
so $P\gg Q/\log Q$. Let r be a positive lag. Suppose an
incidence at index i and prime q implies $q\mid f_i(x_i)$
for an integer polynomial $f_i$. We will show for the
specific polynomials below that two incidences at
$i<j$, $j-i>g$, force q to divide a nonzero integer of
binary log $O(A_{i,j+h+r})$. Only indices with all displayed
clocks available are used. The implied constant may depend
on $h,a,e$.

Partition the indices into groups of b consecutive dates
and a possible shorter last group. In each group for each
prime allow the first incidence and all others within
distance g of it at a cost at most $g+1$. Charge every
further one to a separated pair. For each such pair the
number of possible primes is $O(A_{i,j+h+r}/\log Q)$.
Moreover
$$
  \sum_{i<j,\ j-i\le b} A_{i,j+h+r}
                         \ll_C N b(b+h+r)
$$
omitting unavailable endpoints. Indeed for each gap
$d\le b$ a clock increment occurs in at most $d+h+r$
of the sums. Use $\sum a_i\le2N+\log x_0$.
Thus the total number of incidences divided by NP
is bounded by
$$
      O\left((g+1)(1/b+1/N)+b(b+h+r)/Q\right).                   \tag{3}
$$
A constant factor in the log estimate carries through
the last term.

For bounded terms $z_i$ extended by zero outside the
testing interval, and $1\le R\le N$, we use
$$
  \left|\frac1N\sum_i z_i\right|^2
  \le \frac2R+
       \frac4R\sum_{r=1}^{R-1}
          \Re\left((1-r/R)\frac1N\sum_i z_{i+r}\overline{z_i}\right).
                                                                    \tag{4}
$$
Indeed sum R translates, apply Cauchy–Schwarz using at
most $2N$ positions, and expand. This version keeps the
sign inside the expectation. In (1) the expectation over
characters kills each correlation term unless all tested
factors are units and the monomials at i and $i+r$ are
equal modulo q. Each surviving term has modulus at most
one. We count precisely these possible incidences.

## 2. An algebraic root obstruction

For a date i write $T_j(X)$ for the rational affine
formula for $x_{i+j}$ on the clock word beginning at i,
with $T_0(X)=X$. Explicitly
$$
       T_j(X)=2^{-A_{i,i+j}}(3^j X+C_{i,i+j}),\qquad
 C_{i,l}=\sum_{t=i}^{l-1}3^{l-1-t}2^{A_{i,t}}.
$$
The offsets $C_{i,l}$ are positive odd for $l>i$.
Form the polynomial $f_i$ by cross-multiplying
$$
       2^{a A_{i,i+r}}\prod_{j=0}^h T_{r+j}(X)^{e_j}
                                  =\prod_{j=0}^h T_j(X)^{e_j}   \tag{5}
$$
and clearing powers of two. Use the two products of
nonnegative powers, without needing to cancel common
factors. Its degree is bounded in terms of e and its
coefficients have bit length $O_{h,a,e}(1+A_{i,i+h+r})$.
Every incidence in §1 gives $q\mid f_i(x_i)$ for odd q.

If all e vanish, (5) is a nonidentity between constants.
Otherwise take the first nonzero exponent. The root of
its affine factor occurs with unequal multiplicities in
the two products, since the affine roots strictly decrease
with their offset and $r>0$. Thus $f_i$ is nonzero in
all cases. A nonzero constant can occur.

Choose a 2-adic valuation v on the algebraic closure
with $v(2)=1$. Put $E=\sum e_j$. Every root $\xi$ of
$f_i$ satisfies
$$
 v(\xi)\ge -D_i,\qquad
 D_i\ll_{a,e,h}
 \begin{cases}
       1+\log(2r),&E\ne0,\\
       1+A_{i,i+h+r},&E=0.
 \end{cases}                                                     \tag{6}
$$
Indeed the second estimate works generally by the
coefficient bit lengths. If the negative valuation of
a root exceeded the log height of the polynomial's
leading coefficient then the leading term would
strictly dominate.

For the first estimate assume $v(\xi)<0$. All
$v(T_j(\xi))=v(\xi)-A_{i,i+j}$ and none of the factors
vanishes. Necessarily
$$
            a A_{i,i+r}-
                   \sum_{j=0}^h e_j A_{i+j,i+j+r}=0
$$
by the two valuations in (5). After cancelling powers
of two, (5) becomes an equality of $3^{rE}$ times a
product of factors $(1+C_{i,i+j}/(3^j\xi))^{\pm e}$
with one. Every such factor differs from one by
valuation at least $-v(\xi)$, so
$-v(\xi)\le v_2(3^{r|E|}-1)=O_e(1+\log(2r))$.
The last estimate follows by factoring at successive
squarings since $3^{2t}\equiv1\pmod8$.

Set $L=h+r$. At least one of the states
$T_l(\xi)$ for $0\le l\le L$ is **not** a 2-adic unit,
since otherwise (5) contradicts $aA_{i,i+r}\ne0$.
After a nonunit at l, for $m>l$,
$$
             v(T_m(\xi))\le -A_{i+l,i+m}.
$$
Indeed an argument of positive valuation or zero value
makes $3X+1$ a unit, and a negative valuation is
preserved until the next division.

Consequently for $j>i+L$ with
$$
                         A_{i+L,j}>D_j                              \tag{7}
$$
the polynomials $f_i(X)$ and $f_j(T_{j-i}(X))$ cannot
share a root. Clear powers of two in the latter. If both
polynomials have positive degree, their resultant is a
nonzero integer divisible by q at every double incidence.
If either is a nonzero constant just take that constant.
The log bound of §1 follows from the fixed degree, the
affine coefficient formula and the determinant formula
for the resultant. Here the factor $T_{j-i}$ uses the
actual consecutive word from i to j.

For $E\ne0$ one can therefore take $g=O_{a,e,h}(r)$
in (3). Choose $b=\lfloor\min(Q^{2/5},N)\rfloor$ and
$R=\lfloor\sqrt b\rfloor$. Equations (3)–(4) give
$O_{C,h,a,e}(b^{-1/2}+b^2/Q)$ as asserted.

## 3. The possible loss when the exponent sum vanishes

For $E=0$ we still have (7), with the clock-dependent
bound in (6). Fix a group of b dates and its earliest
incidence i at a given q. Apart from $O(L)$ dates near
the two ends of the remaining interval, any later date
j failing (7) satisfies
$$
                   A_{i+L,j}\ll_{a,e,h} A_{j,j+L}.
$$
If $A_{i+L,j}\in[2^t,2^{t+1})$, this means that over the
next L dates the clock advances by at least a constant
times $2^t$. Thus only $O_{a,e,h}(L)$ such dates occur
in this band, by taking the first one, skipping L dates,
and repeating. If W denotes the sum of the clock increments
inside the group, at most $O(\log(2+W))$ bands occur.
The sum of W over all groups is $O_C(N)$. Thus for $b\le N$
the first term in (3) is replaced by
$O_{C,a,e,h}(L\log(2b)/b)$ by concavity. The second is
unchanged for all the pairs meeting (7).

Take $b=\lfloor\min(Q^{2/5}(\log(2Q))^{1/5},N)\rfloor$,
$R=\lfloor\sqrt{b/\log(2b)}\rfloor$. This gives
$O_{C,a,e,h}(\sqrt{\log(2b)/b}+b^2/Q)$ in (4), proving (1).

To interpret (1) as weak convergence to a product with
the empirical state law, multiples of q may be replaced
by an arbitrary fixed phase. Their expected fraction
among the states is $O_C(Q^{-1/3}+1/N)$ by
[ORBIT (3)](ORBIT.md) with the primes of the octave,
$w=\log Q$ and $k=1$, dividing by P. That incidence
proof needs no distinctness or bound on the number
of primes. Now (1) gives convergence in probability
on each mixed nonconstant clock monomial, while constant
clock monomials have exactly matching empirical means.
Trigonometric approximation proves the assertion.
Normalizing by $N-h$ instead of N changes only $O_h(1/N)$.

## 4. All harmonics of the scaled numerator

For (2) a direct elimination gives a better bound.
Put $h=0$ and use (4). At lag r the character test
requires $u_{i+r}\equiv\omega u_i\pmod q$ for one
of at most k roots of $\omega^k=1$. This reads
$$
                      (3^r-\omega)x_i+C_{i,i+r}=0\pmod q .
$$
For two such occurrences at $i<j$ with the same root,
use the affine formula between i and j. It gives
$$
       3^r C_{i,j}+2^{A_{i,j}}C_{j,j+r}
             -3^{j-i}C_{i,i+r} \equiv \omega C_{i,j}\pmod q.
$$
The left integer is even, while $C_{i,j}$ is odd.
Taking kth powers yields a nonzero integer difference
of log size $O(k A_{i,j+r})$ divisible by q.
In each group allow one first occurrence per root, at
most k. Each later occurrence is charged to one pair
as in (3). There is no extra factor k for this last
count, since the resulting kth-power difference is
independent of the root. Thus (3) is replaced by
$$
           O_C\big(k(1/b+1/N+b(b+r)/Q)\big).
$$
Choose $R=b=\lfloor\min(Q^{1/3},N)\rfloor$ in (4).
This proves (2).

## 5. Even a prescribed prime works

**PROPOSED strengthening.** Write M for the sum inside
the absolute values in (1) and
$m=\min(N,\log_2 q)$. At every prescribed prime q
tending to infinity, without a prime average,
$$
                \mathbb E_\chi |M|^2
                         \ll_{C,h,a,e} \log(2m)/m .               \tag{8}
$$
This suffices for the weak convergence assertion in §3:
multiples of q have fraction $O_C(1/m)$ even at fixed q
by [RATIONAL §1](RATIONAL.md). Equations (1)–(2) still
give power savings in the prime size after averaging.

To prove (8), at each start i write the argument of the
character as a unit residue
$$
          Z_i=2^{a A_i}\prod_{l=0}^h x_{i+l}^{e_l}\pmod q ,
$$
omitting starts giving zero in the test. By orthogonality
it suffices to bound the maximum multiplicity of any
one residue divided by N.

Put $K=\lfloor c m\rfloor$ for a sufficiently small
constant $c>0$ depending only on the exponents and h.
Discard starts with $A_{i,i+h}>K$. They cost $O_{C,h}(N/K)$
by the clock sum. Group the others by $A_i$ in intervals
of length K. We claim that the same $Z_i$ can occur at
most $O_{a,e,h}(\log(2K))$ times per group.

Indeed let i and j be the first two dates of this residue
in a group. They give (5) modulo q at i, with lag $j-i$.
Let $l<s$ be any two further dates of that residue in
the group with $l>j+h$. They give (5) modulo q at l,
now with a **different** lag $s-l$. The resultant
argument of §2 uses only the first polynomial's forced
nonunit by $j+h$ and the lower bound (6) on valuations
of roots of the second. Thus if
$$
                   A_{j+h,l}>C_1(1+A_{l,s+h}),                   \tag{9}
$$
the two polynomials have no common root after transport
to date i. Here $C_1$ depends only on $a,e,h$, by
the general coefficient bound in (6). The resultant,
or a nonzero constant if appropriate, must then be
divisible by q. Its log is $O_{a,e,h}(1+A_{i,s+h})=
O_{a,e,h}(1+2K)$ because both constraints have bounded
degree. This is impossible by the choice of c.

Consequently (9) fails for every such pair $l,s$.
After $j+h$ greedily select successive dates of this
residue skipping h further dates after each selection.
For consecutive selected dates $l,s$ the available
clock increment is $A_{l,s+h}$, at least a fixed
positive fraction of $A_{j+h,l}$ once the latter
exceeds $2C_1$. Each second selection therefore
multiplies the clock distance from $j+h$ by at least
a fixed factor greater than one. This follows by
taking the selected date after s, which is larger
than $s+h$. The total distance is at most K, so
there are $O_{a,e,h}(\log(2K))$ occurrences. The
initial two, the at most h intervening dates after j,
and the skipped h after each choice change only the
constant. This proves the claim. There are $O_C(1+N/K)$
groups, proving (8).

Together with [BLOCKS (1)](BLOCKS.md), (8) identifies the
empirical joint limit including the phase $\chi(2^{A_i})$
at the sampled date. It has an extra independent Haar
coordinate even on the rational periodic part. If one
asks also for its later values, these are obtained by
multiplication by the corresponding powers of $\chi(2)$.
For this last joint version include the global variable
$\chi(2)$ in the convergence of BLOCKS to the same
$\psi(2)$, jointly with the listed rational phases.
The vanishing terms tend to zero in probability, so
including this bounded global coordinate does not
change the argument.
