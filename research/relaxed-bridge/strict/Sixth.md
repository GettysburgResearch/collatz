# Six independent delays in the separated inverse system

**Explore · PROPOSED.** This sharpens [Fifth](Fifth.md) by one
more perturbation. It is independent of the grid and the positive
reachability proofs. The accompanying [short check](check_sixth.py)
uses exact rational arithmetic.

**Theorem.** For all sufficiently large $A$, at least $c_0 A^6$
unit classes modulo $3^{A+1}$, with $c_0>0$ absolute, have the
following property. On each positive representative, every
nonempty legal reverse word with at most $A$ inverse multiplications,
ending at a unit and obeying the separated-edit rule, has inverse
multiplier **strictly greater than one**.

The rule permits forward slots $U^kD$ for $0\le k\le3$ and
forbids two consecutive digits at least two. This result and
[Reverse](../grid/Reverse.md) together imply that, among the
constructed classes, at most an $O(A^{-2})$ fraction can resist
the cutoff $99999/100000$ when adjacent edits are allowed.

## 1. Two greedy lower bounds

Use the notation of [Inverse](Inverse.md). Run the reverse word on
a dyadic $y$ using exact divisions by 3. With $a$ inverse
multiplications and $b$ doublings the predecessor and multiplier
are
$$
      x=Ry-H,\qquad R=2^b/3^a,\qquad
      H=\sum_{j=1}^a\frac{2^{f_j}}{3^j}
             \ge\frac{1-3^{-a}}2,
$$
where $f_j$ counts forward divisions before forward multiplication
$j$. When reading forward from an integer to a nonintegral dyadic,
some later divisions may be nonintegral. The affine formula still
holds. We specify exactly how long integrality is used.

Suppose the first $n$ forward slots are integral and
$a\ge3n+3$. The normalized offset $H$ is at least the sum of
the contributions from the greedy first $n$ slots. At each slot
choose the larger digit allowed by parity and separation.

To prove this, write $u=2H-1$. Removing a first digit $k$ leaves
a suffix with coordinate $u'$ satisfying $u=(1+2u')/3^k$.
In the truncated greedy prefix the empty suffix has $u=-1$.
Induction backwards shows that $u\le3/5$ at a free choice and
$u\le11/5$ at a forced ordinary choice. Indeed at a free choice
$k\ge2$ and the next slot is forced. At a forced choice $k\ge0$
and the next slot is free. At a first discrepancy the actual digit
$k$ is two below the greedy one. The actual suffix still has at
least three multiplications, so $u'\ge-1/27$. The actual coordinate
at the discrepancy is at least $(25/27)/3^k$, whereas the truncated
greedy one is at most $(3/5)/3^k$. The common prefix preserves
the comparison. With no discrepancy the missing contributions are
nonnegative.

This gives the following bounds, with digits read chronologically.

| Integer $x$ | $n$ | Greedy digits | Lower bound on $H$ |
|---|---|---|---|
| 0 | 14 | 20302131203130 | $7299678208/10460353203>.69784$ |
| 1 | 12 | 302131203130 | $662658085/1162261467>.57014$ |

## 2. The six dates

Start with $t_0=1/4$. Choose dates $m_1,\ldots,m_6$ in increasing
order with $m_1\ge46$, gaps at least 46 and $m_6\le A$. Choose
integers $b_i$ giving
$$
   S_i=2^{b_i}/3^{m_i}\in[n_i,n_i+1]/10^6,\qquad
   t_i=t_{i-1}+1/(2S_i)
$$
for the respective numerators
$$
  (n_1,\ldots,n_6)=(5582718,4110232,3026126,2227961,1640318,1207671).
$$
The interval lengths are fixed independently of $A$. Substitution
using the lower endpoints for the preceding $S_j$ gives
$$
      S_i>1,\qquad S_i t_{i-1}<1.39568,\qquad
      t_i\le t_6<1.56970 .
$$

As in Inverse, $t_i-t_{i-1}$ has ternary valuation $m_i$.
All shorter tests use identical words and unit tests on the two
inputs. At exactly $m_i$ inverse multiplications the old word
is still legal but may have a nonunit endpoint. We will inductively
show that every word on $t_i$ after that date has a nonnegative
integer endpoint, with the possible exception of $1/2$ immediately
at that date. We also prove the asserted multiplier obstruction on
all six inputs. The base $t_0$ has both properties, with integrality
from the first inverse multiplication, as checked in Inverse.

Stop at the $m_i$th inverse multiplication. This may shorten the
final reverse slot, preserving separation. The old endpoint $x_0$
on $t_{i-1}$ is a nonnegative integer. The first 14 forward slots
from $x_0$ are integral, since these use at most 42 inverse
multiplications in reverse, strictly after the previous exceptional
half. Thus when $x_0=0$ the first row of §1 gives
$R t_{i-1}=H>.69784$. When $x_0\ge1$, the general bound gives
$Rt_{i-1}\ge1+(1-3^{-m_i})/2$. Either way $R>S_i/2$.
The ratio $R/S_i$ is an integral power of 2, so $R\ge S_i$.

At equality the bound on $S_i t_{i-1}$ forces $x_0=0$ and the
new endpoint is $x_0+R/(2S_i)=1/2$. Before another inverse
multiplication it must be doubled. At $R\ge2S_i$ the new endpoint
is a positive integer. This proves the integrality assertion,
and at the exceptional half the multiplier is already above one.

## 3. The final denominator check

Consider any word on $t_i$ with $a\ge m_i$, ending at a unit, and
assume $R\le1$. By §2 its endpoint $x$ is a positive integer.
Since $t_i<1.56970$, necessarily $x=1$ and
$$
             R\ge\frac{1+(1-3^{-45})/2}{1.56970}>.955 .
$$
For $i<6$, even $t_i<1.16$, so the same numerator already
contradicts $R\le1$. For $i=6$ we need the second greedy bound.
It is important to justify its integrality hypothesis here.

The reduced denominator of $t_6$ is exactly $2^{b_6+1}$ since
$b_6$ strictly exceeds all preceding $b_i$. Thus $b\ge b_6+1$
by the forward affine formula from $x=1$. Put $j=b-b_6$ and
$k=a-m_6$. If $1\le j\le12$, the possible slopes are
$S_6\,2^j/3^k$. None meet $[.955,1]$. This is a twelve-row
rational check with $0\le k\le8$, since $k\ge9$ always gives
less than $.955$ in these rows.

Therefore $j\ge13$. Starting forward from 1, a first nonintegral
division at slot $h$ would give final reduced denominator exactly
$2^{b-h+1}$, since subsequent multiplications preserve odd
numerators over powers of two. In particular the first twelve
slots are integral. Now §1 gives $R t_6=1+H>1.57014$, contradicting
$R\le1$. This finishes the induction. The clock check avoids
assuming that a dyadic test input has an entirely integral forward
orbit.

## 4. Counting

Take $m_i$ in $[(2i-1)A/14,2iA/14]$. For each fixed positive
length interval of slopes above, the irrational rotation
$m\log_2 3$ modulo one supplies bounded gaps, so there are
$\gg A$ choices in each range. The exponent $b_i$ is unique.
The successive valuations $v_3(t_6-t_{i-1})=m_i$ distinguish
the classes, and congruence modulo $3^{A+1}$ transfers both
legality and final unit status. This proves the theorem.

The displayed inequalities and the narrow clock exclusion can
be checked with

    python3 -B check_sixth.py
