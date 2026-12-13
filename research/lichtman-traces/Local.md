# Finite linear recurrences on an interval of Collatz labels

**PROPOSED.** For $T(2n)=n$, $T(2n+1)=3n+2$, let f label the
positive integers in a field of characteristic two, with $f(Tx)=f(x)$.
For example f can be the indicator of the starts that never visit one.
Every claim here is finite. We give constants independent of the
location of the interval, including intervals very short compared to
their location. No lower bound on the size of a component is needed.

A word of length N has linear complexity d if d is the least order of
a constant-coefficient linear recurrence generating the word, with the
first d letters unrestricted. A constant term in the update can be
handled by adding one state. We use homogeneous recurrences.

## 1. Bounds

* On a **nonconstant prefix** through N the complexity exceeds $N/6$.
  The same holds on any set containing the first $6d$ letters on which
  an order-d recurrence agrees and those first letters are nonconstant.
* On **any** interval of N consecutive positive integers containing
  both labels of a binary coloring, a sum of d exponentials with
  distinct nonzero bases cannot agree throughout if $N\ge 8d+1$.
  More generally, a nonconstant such sum has at least
  $\lfloor N/(8d+1)\rfloor$ disagreements with f. In particular
  this applies to sums of extension-field traces, counting each
  Frobenius conjugate as one base after collecting equal bases.
* On **any** such nonconstant interval the order of an arbitrary
  invertible recurrence is $\gg N^{1/(1+\eta)}$, where
  $$
   \eta=\frac{21\log_2 3}{21-5\log_2 3}<2.55 .
  $$
  With a singular transition the assertion applies when the interval
  remaining after dropping the first d letters is still nonconstant.
  Equivalently on a long interval a recurrence of order d that agrees
  with f either has $N\ll d^{1+\eta}$ or is constant after d letters.
  The exponent here uses the small discrete certificate below.
  A weaker power follows just by the elementary three-step argument.

The first assertion uses only the even and odd equations. For the
others we compare a representation by powers to **exact affine
coalescence** within the interval. This is a local alternative to
the infinite matrices of [PR 231, Isolation](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/ISOLATION.md).
That work addresses independence of different families of subsequences
on unbounded tails.

### Prefix proof

Extend the prefix by its recurrence to a sequence g on the positive
integers. Each subsequence $g(an+b)$ beginning at a positive index
and of positive stride satisfies an order-d recurrence, by applying
Cayley–Hamilton to the stride power of the transition matrix.
The differences $g(2n)-g(n)$, $n\ge1$, and
$g(3n+2)-g(2n+1)$, $n\ge0$, have order at most $2d$.
Their first $2d$ terms are zero for $N\ge6d$, hence they vanish
identically. This argument allows a singular transition.

Over the algebraic closure write the sequence in Jordan form.
For $n\ge d+1$ the zero eigenvalue is absent, and
$$
                 g(n)=\sum_{a\in A} a^n c_a(n),
$$
where the a are distinct and nonzero, and the $c_a$ have a common
power-of-two period M. Indeed a unipotent block of size at most M
raised to M is the identity. But $g(n)=g(Mn)$, which gives a sum
of pure powers on the entire positive half-line by taking M large.
Drop zero coefficients. For $g(n)=\sum b_a a^n$ the identity
at $8j+4,8j+5$ below forces every remaining a to be 1. Thus g is
constant as claimed.

### Simple powers and errors

The two starts $8j+4,8j+5$ both reach $3j+2$ after three steps.
Thus
$$
     \sum_{a\in A} b_a a^4 (1-a)(a^8)^j=0
$$
at every j whose two starts belong to an interval of agreement.
Every interval of $8d+1$ integers contains d consecutive such j.
The bases $a^8$ are still distinct by Frobenius injectivity.
A Vandermonde system at those dates forces all coefficients to vanish
except possibly at 1. Disjoint intervals give the error bound.

## 2. A logarithmic merging construction for every displacement

For each positive D there is a residue of x modulo $2^t$ on which
$x,x+D$ reach the same state with equal odd counts in t steps, with
$$
             t\le \frac{21\log_2 D}{21-5\log_2 3}+O(1).          \tag{1}
$$
The residue may depend on D. This is an existence bound and gives
no typical merging time.

At length k, a word with ones at $j_1<\cdots<j_s$ (zero-based)
specifies exactly the starting residue
$$
               -\sum_{i=1}^s 2^{j_i}3^{-i}\pmod{2^k}.
$$
This follows by iterating the affine formula, or by noting that
adding $2^k$ changes the endpoint by an odd number and hence
selects the next parity. Its update is
$(3^s x+C)/2^k$, where
$0\le C=\sum_i2^{j_i}3^{s-i}<3^s 2^k$.

**Finite input.** For $(k,s)=(21,5)$ the differences of this
single layer of 20,349 residues contain **every odd class** modulo
$2^{21}$. [check_lifts.py](check_lifts.py) verifies this by exact
integer shifts and bitwise unions, with a direct parity check of
every listed residue. It uses no approximate transform.

At odd D choose two such residues differing by D, in that order.
The absolute new difference is at most $\rho D+243$ with
$\rho=243/2^{21}$. At even D choose the even inputs and take one
step to halve D. Each new difference is constant on the cylinder.
Any further choice of low bits of the smaller new input is possible
because its coefficient on the unread input is odd. Reordering the
two arms does not affect the equality of their counts.

For $D>500$ use the quantity $D-250$. On a continuing step it
contracts by at least the factor $\rho$ per 21-step block, meaning
$D'-250\le\rho(D-250)$, and by $1/2$ per halving. Hence the
total cost until $D\le500$ is bounded as in (1), allowing the
last block. For any bounded D use the following unconditional
fallback, also an independent proof with worse constants.
For odd $D>1$ the two length-two words with one odd departure
have starting residues 1 and 2 modulo four. Take them in the order
matching D. The next difference is $(3D\pm1)/4<D$. At $D=1$
use the displayed pair $4,5$ modulo eight. Even D still halves.
In particular (1) with a larger absolute coefficient follows without
any finite input.

## 3. Removing repeated roots without losing another full factor of d

Write any invertible order-d recurrence g as a sum of its distinct
nonzero eigenvalue contributions $a^n c_a(n)$. We can use all
integer n by invertibility. Let $m_a$ be the maximum Jordan block
size used for a, so $\sum m_a\le d$. Each $c_a$ is periodic with
period dividing the smallest power of two at least $m_a$.

Suppose g agrees with f on an interval of length N. Work up the
powers of two $M=1,2,4,\ldots,<2d$. At each stage show that each
contribution with $m_a\le M$ is constant, allowing it to be removed
from comparisons. Suppose the earlier stages are done. For $M>1$
all remaining sizes exceed $M/2$.

For each $0\le b<M$, compare the starts $x=Mz+b$ and $x+M$.
After $\log_2 M$ steps their difference is $3^q$ for some
$q\le\log_2 M$ fixed by b. The smaller image has the form
$3^q z+c$. Apply (1) to this displacement. Since $3^q$ is odd,
for some power of two $D\ll M^\eta$ there is a class of z
modulo D on which these two starts merge. This class retains
agreement of the labels on the original interval whenever both
starts are there.

On that class, indexed by consecutive integers j, the difference
$g(x+M)-g(x)$ is a recurrence of order at most
$$
        \sum_{a\ \mathrm{remaining}} \lceil m_a/(MD)\rceil
                         \le 3d/M .
$$
Indeed taking the stride MD raises a Jordan block to that power.
In characteristic two its nilpotent part becomes the MD-th power
of the old nilpotent part. The distinct bases stay distinct.
If $N\ge C d^{1+\eta}$ for a sufficiently large absolute C, the
interval has at least this many consecutive sample pairs for each
chosen class since $MD\ll M^{1+\eta}$. The recurrence is invertible.
Its difference therefore vanishes identically on the class.
Contributions for distinct bases vanish separately by the coprime
minimal polynomials of the stride blocks.

For $m_a\le M$ the coefficient $c_a$ is already fixed on this
class. We have $a^x(a^M-1)c_a(b)=0$. Running through all b kills
each such term with $a\ne1$. For $a=1$ this particular comparison
has no effect. If $m_1\le M$, the component is already periodic
of period dividing M. When $M>1$, the previous comparisons at
$M'=M/2$ give $c_1(x+M')=c_1(x)$ at **one or more** points in
each class modulo $M'$, by the separate vanishing proved at that
stage. These two inputs realize the two lifts of that class modulo M,
in some order. Thus $M'$ is also a period. Repeating at the earlier
powers gives period one. A component already known constant can be
ignored throughout. At $M=1$ period one is immediate. This proves
the claim for all M.

For a singular transition the zero eigenvalue dies within d letters.
Applying the proved bound to the remainder gives the final assertion,
enlarging the absolute constant.

## 4. What a failure would imply

If there is a positive integer missing one, take its component
indicator. Its ordinary generating series over the binary field
admits no rational approximation of numerator degree below d
and denominator degree at most d, regular at zero, agreeing on
the first $6d$ coefficients for any positive d with $6d$ at least
the component minimum. Here the coefficient of degree zero is the
label of 1. This follows from §1 since such an approximation
generates those letters by an order-d recurrence.

This is a necessary obstruction. The same short local equalities
can hold for labels with a defect far below the interval. We have
no construction of sufficiently efficient rational approximations
that uses the absence of **all** defective edges. In particular,
the large required rank by itself gives no proof of convergence.
