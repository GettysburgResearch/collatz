# A cubic erasure bound for all prime-power layers

**PROPOSED.** This strengthens the fifth-power comparison of
[Profile](../../PROFILE.md) after a constant change of width. It also
improves the fourth-power threshold of [Wrapped](../../rank/WRAPPED.md)
at low ranks. The proof uses the recurrence and continuation arguments
on this branch, elementary counting and integer linear algebra.
It does not show that avoiding descent forces a low-rank fit.

## 1. Statement

Use the positive shortcut map $2x_{t+1}=3^{u_t}x_t+u_t$ with
$u_t=x_t\bmod 2$. Suppose the first $3n$ terms are distinct and
$\log_2 x_0\le n/16$. Form
$$
 A(i,j,k)=x_{i+j+k},\quad 0\le i,j,k<n,
 \qquad H=\log\max_{0\le t<3n} x_t .
$$
Let $L\ge2$ be integral, $N=L^3$, and $n\ge C N^2$ for a large
absolute C. Suppose no actual periodic tail of primitive period at
most $2^N$ starts by $n/6+N$. In particular an escaping trajectory
meets this last condition.

Independently at any selected prime p and depth $a\ge1$ allow a fit
of rank $r_{p,a}$ and failed fraction $\epsilon_{p,a}$ in any model
of [Budget §1](../../BUDGET.md). The models are rational slices
with successful differences in $p^a\mathbb Z_{(p)}$, slices over
$\mathbb Z/p^a$, or at depth one slices over any characteristic-p
field. With an absolute K,
$$
 \boxed{\displaystyle
 \sum_p\log p\sum_{a\ge1}
 \left(1-\frac{8r_{p,a}}N-KN^3\epsilon_{p,a}\right)_+
 \le H+\tfrac12\log N .}                                       \tag{1}
$$
Only selected layers enter. Each depth pays one $\log p$. A
characteristic-zero fit of slice rank r and failed fraction
$\epsilon$ satisfies
$$
                       1\le 8r/N+K N^3\epsilon .                 \tag{2}
$$
In particular, for a fixed escaping launch and large n the required
characteristic-zero slice rank is
$$
               \gg\min\{\sqrt n,\epsilon^{-1/3}\}
                    \qquad(0\le\epsilon<1),                     \tag{3}
$$
omitting the second term at zero error. Indeed $r\ge1$ by positivity.
Take $L=\lceil(16r)^{1/3}\rceil$. If $n<C N^2$ we have
$r\gg\sqrt n$, and otherwise (2) gives $\epsilon\gg r^{-3}$.
Under the same size and no-tail conditions at this N, prime powers
admitting fits of rank at most r and error at most $c r^{-3}$ have
log lcm at most $4(H+\tfrac12\log N)$ for sufficiently small c.
Reuse the highest selected fit at all shallower depths of its prime.

Alternatively fix a threshold $l\ge2$ and take
$L=\lceil(8l)^{1/3}\rceil$. Then $8l\le N\le64l$. Inequality (1)
holds with parentheses $(1-r_{p,a}/l-K' l^3\epsilon_{p,a})_+$ for
another absolute constant and with the same right side and hypotheses
at N. Compared with Profile this costs an additive absolute constant
in the log height and tests a larger width for the no-tail assumption.

## 2. Lag lists and multiplication of coefficient spaces

There will be two lists on the first two legs, each a translate
of the same signed set of N distinct offsets. The offsets may be
consecutive, or have the form
$$
  d_b=q\cdot b,\quad b\in B=\{0,\ldots,L-1\}^3,\qquad q\in\mathbb Z^3 .
$$
Require $v\mapsto q\cdot v$ to be injective on $B+B$.
The sum matrix has one row for every distinct integer sum of
two offsets and a column for every selected third index.

On a box where the fit is successful, this matrix factors through
at most **8r** coordinates in the applicable field or ring. To see
this over a field, let $r_i$ count the slices singling out each leg.
Let U and V annihilate the first and second distinguished vectors.
Write their coefficient lists as polynomials with exponents the
unsigned offsets, using positive q. Echelon bases by leading degree
miss at most $r_1,r_2$ exponents of the two lists. For each $v\in B+B$
choose the representation
$$
                     v=\lfloor v/2\rfloor+\lceil v/2\rceil
$$
coordinatewise. An index occurs as left member at most eight times,
and as right member at most eight times. Thus all but at most
$8(r_1+r_2)$ sums are leading degrees of products from the two
bases. The surviving products have distinct leading degrees. For
consecutive offsets the one-dimensional version has load two.
The sign of both lists only changes which height row represents a sum.

Contracting against these products gives rows in the span of the
$r_3$ singled-out third vectors. Solving the coefficient system on
pivot columns expresses every height row in terms of at most
$8(r_1+r_2)$ other rows and the $r_3$ third vectors. This proves the
bound. The same proof over $\mathbb Z/p^a$ uses a coefficient minor
invertible modulo p. As in [Wrapped §2](../../rank/WRAPPED.md),
lift the first two singled-out spaces to saturated submodules of the
local free lattices, then choose annihilators with the prescribed
echelon reductions modulo p. For a rational fit first restrict to the
successful box and saturate all three singled-out spaces. In these
local bases the p-integral entries outside the selected slabs are zero,
so reduction gives an integral slice decomposition with the same count.
At depth one the rank of a matrix over the prime field is unchanged by
extending the field.

## 3. A bound for hitting a specified date

Put $Q=\lfloor n/(1000L)\rfloor$ and draw the three coordinates of
q independently and uniformly from $\{1,\ldots,Q\}$. For a nonzero
integer vector D with $\|D\|_\infty\le2L$ put
$$
             m(D)=\|D\|_\infty/\gcd(D_1,D_2,D_3).
$$
All implied constants below are absolute. For any integer h,
$$
             \Pr(q\cdot D=h)\le \frac{4}{Q m(D)} .               \tag{4}
$$
Indeed divide D and h by the gcd, with zero probability if it does
not divide h. Take the last coordinate of the primitive direction to
have maximum absolute value $m=m(D)$, permuting coordinates if needed.
Modulo m the first two coordinates induce a surjection
$(\mathbb Z/m)^2\to\mathbb Z/m$, since the direction is primitive.
Thus at most $m\lceil Q/m\rceil^2\le4Q^2/m$ first pairs can work,
using $Q\ge2L$. Each determines at most one third coordinate.

The sum of the pointwise bounds in (4) satisfies
$$
  \sum_{0<\|D\|_\infty\le 2L}\frac{4}{Q m(D)}
             \ll \frac1Q\sum_{m=1}^{2L}m^2\frac{2L}{m}\frac1m
             \ll \frac{L^2}{Q}\ll\frac Nn .                     \tag{5}
$$
There are $O(m^2)$ primitive directions of maximum norm m and at
most $2L/m$ positive multiples per direction. Three dimensions make
this sum free of the harmonic loss of the two-dimensional count.
In particular the probability that the required map on $B+B$ fails
to be injective is $O(N/n)$, by (5) with $h=0$. We use the original
unconditioned sampling law throughout.

## 4. One minor of small total cost

Assign every original cell nonnegative cost of mean $\mu$.
We claim that one of the list shapes in §2 and N distinct third
coordinates give a rational sum matrix of rank N with entire box cost
$$
                              \le K N^4\mu .                     \tag{6}
$$
Work by contradiction. The first step of
[Wrapped §4](../../rank/WRAPPED.md) already costs at most $B_0N^4\mu$.
Take two consecutive lists with initial offsets in $[0,n/64]$
so the sum of costs over their squares and all third coordinates
is $\le C_0 N^2\mu n$ by averaging. Discard columns of square cost
above $B_0 N^3\mu$. At most $(C_0/B_0)n/N$ are discarded, none when
$\mu=0$. For $K\ge B_0$ the remaining sum matrix has rank below N,
else N independent columns prove (6).

A dependence on its first N rows, trimmed to nonzero end coefficients,
gives a rational recurrence of order $1\le d<N$ throughout
$[n/10,9n/10]$ except on at most $(C_0/B_0)n/N$ dates. This uses
positivity for order zero and the offset room of
[Rigidity §2](../../RIGIDITY.md). For its invertible companion T write
$$
 F_t=(x_t,\ldots,x_{t+d-1})^{\mathsf T},\quad
 Y_t=T^{-t}F_t,\quad I=[n/8,3n/4]\cap\mathbb Z,\qquad
 U(h)=\#\{t\in I:Y_{t+h}\ne Y_t\}.
$$
For integers $0\le h\le n/32$ the increments of U have absolute
value at most $(C_0/B_0)n/N$, since $Y_{t+1}=Y_t$ off the recurrence
exceptions. We rule out
$$
                   \delta n/N\le U(h)\le 2\delta n/N              \tag{7}
$$
for sufficiently small fixed $\delta>0$.

Suppose (7) holds. Use one rational linear functional nonzero on
all nonzero $F_{t+h}-T^h F_t$ for $t\in I$, possible by avoiding
finitely many proper hyperplanes. Its scalar output f has exactly
$U=U(h)$ nonzeros in I. Each derived cell $f(i+j+k)$ on a cube of
side $\lfloor4n/5\rfloor$ uses the same combination of at most $2d$
third-coordinate shifts in $[0,h+d-1]$. Charge it the sum of the
original costs over the shifts used. The total derived cost is at
most $2d\mu n^3$ by injectivity for each shift.

Choose t uniformly among the U nonzero dates and sign s toward
the longer side of I from t. Choose q independently as in §3.
Conditional on t draw a uniform triple $i_0+j_0+k_0=t$ in the
smaller cube at distance at least $n/50$ from all faces. There
are $\gg n^2$ choices, by taking the first two coordinates within
$n/500$ of $t/3$. Take the lists
$$
            i_a=i_0+s d_a,\quad j_b=j_0+s d_b,\quad
            k_e=k_0-2s d_e,\qquad a,b,e\in B .
$$
They fit because all offsets are bounded by $3LQ\le3n/1000$.

On the rows $a=b$ and columns e ordered by increasing offsets,
the diagonal has value $f(t)\ne0$. For $d_a>d_e$ the date
$t+2s(d_a-d_e)$ lies in I. For fixed t, by (5) summed over the
U possible nonzero dates, the probability of any nonzero strictly
below the diagonal is $O(UN/n)=O(\delta)$, using displacements
$D=2(a-e)\ne0$. Together with the collision probability in §3
this is below $1/3$ by choosing $\delta$ small and C large.

For the cost, **average over q also at positions off this matrix**.
Fix a derived cell with date w. For a list position $(a,b,e)$ put
$D=a+b-2e$. If $D\ne0$, then conditional on t hitting the cell
requires $q\cdot D=s(w-t)$, and after q is fixed only one
initial triple can work. The probability is $O(1/(Qm(D)n^2))$.
Each D occurs in at most $N^2$ positions, since a and e determine b.
Summing over nonzero D and using (5) yields $O(N^3/n^3)$ expected
visits to the cell. At $D=0$ there are at most $N^2$ positions and
one must have $t=w$. These contribute $O(N^2/(U n^2))$, which by
(7) is $O(N^3/(\delta n^3))$. Consequently
$$
 \mathbb E[\,\text{total derived list cost}\,]
      \ll \frac{N^3}{\delta n^3}\,2d\mu n^3
      \ll N^4\mu/\delta .
$$
By Markov, for K large enough this gives both a collision-free
triangular matrix with nonzero diagonal and cost at most $K N^4\mu$.
At $\mu=0$ the cost condition is automatic. Multilinearity of its
determinant selects one original column from each third-leg
combination with a nonzero determinant. These N original columns
are distinct. Every chosen column was charged at every pair of
lag positions, so the whole original box meets (6), a contradiction.

To finish the contradiction choose $\delta$ sufficiently small,
$B_0$ with $C_0/B_0<\delta/2$, then K to cover both cost estimates.
Since $U(0)=0$, the increments cannot cross (7). Telescoping
lags in I through at most 40 shorter lags and averaging over pairs
shows that one vector V equals $Y_t$ at all but $O(\delta n/N)$
dates in I. As in [Wrapped §5](../../rank/WRAPPED.md), each good
date gives d consecutive agreements with the recurrence whose value
at t is the first coordinate of $T^t V$. The union of these intervals
has size at least $n/2$ and at most $1+O(\delta n/(Nd))$ components.
One run thus has length at least $(d+1)(d+2)/2+1$, by $n\ge C N^2$
and $d\le N$ with C large and $\delta$ small.

[Rigidity §4](../../RIGIDITY.md) now applies. The quadratic branch
identity extends everywhere by the symmetric square, so an incorrect
branch could never return to an integer at the last agreement.
The interval between first and last agreements has length at least
$n/2$, starting by $n/6$. The rational Hankel dependence and
[Continuation §§1–2](../../powers/CONTINUATION.md) give a periodic
tail by $n/6+d$ annihilated by a rational polynomial of degree at
most d, with period at most $2^d$. This contradicts the hypothesis
and proves (6).

## 5. Reading the minor at every precision

Choose a finite selection of layers with positive parentheses in (1)
and charge each cell $\log p$ for each selected layer at which it
fails. Use (6) once. For the chosen nonzero integer minor of order N,
let $b_{p,a}$ be the number of selected columns containing at least
one failed cell at layer $(p,a)$. Then
$$
             \sum_{p,a}(\log p)b_{p,a}
            \le K N^4\sum_{p,a}(\log p)\epsilon_{p,a}.
$$
On the clean columns §2 gives a factorization through at most
$8r_{p,a}$ coordinates. Restoring the other columns separately,
at most $8r_{p,a}+b_{p,a}$ Smith orders lie below a, by the
column-module argument of [Profile §3](../../PROFILE.md).
Sum the complementary counts over selected depths, then over primes
with weights $\log p$. The resulting lower bound for the log absolute
determinant is at most $N(H+\tfrac12\log N)$ by Hadamard.
Division by N and monotone supremum over finite selections prove (1).
Over characteristic zero use the failure indicator for the costs.
The independent clean columns number at most $8r$ by §2, giving (2).

## 6. Two applications and a limitation

* On the successive future minima in [Floor](../../FLOOR.md), take
  $l=\lfloor\alpha\sqrt{\log X}\rfloor$ with $\alpha$ small enough
  for the larger width N of §1. In Floor's definition of $d_{p,a}$
  one may replace $K l^6\epsilon$ by $K' l^4\epsilon$. The weighted
  mean saving in absolute rank units is still $O(1)$, since multiplying
  (1) by l costs $O((\log X)^{3/2})$ and the actual layers have weight
  $\gg(\log X)^{3/2}$. This uses only the elementary lcm estimate.
* For long distinct segments with the same launch bound, (3) holds
  with $\sqrt n$ replaced by $(\log n)^4/(\log\log n)^2$. Run the
  proof by contradiction with $N\asymp r$ as in §1. Failure of the
  weighted minor lemma gives an actual period exceeding n, with
  shift span dimension below N. [Cycle §2](../../CYCLE.md)
  excludes that case when r is a sufficiently small multiple of the
  stated logarithmic threshold. This application uses the dimension
  of the produced recurrence, beyond the bound $2^N$ on the period.

The proof charges up to $2d$ original cells per derived cell. It gives
no mechanism forcing cheap descriptions of the actual layers from a
failure of descent. The independent finite controls in
[check_grid.py](check_grid.py) test the combinatorics only.
