# A parity obstruction from the inverse tree of −1

**Proposed written theorem.** On negative arguments the shortcut
map is conjugate by sign to
$$
 S(n)=\begin{cases}n/2& 2\mid n,\\(3n-1)/2&2\nmid n.\end{cases}
$$
Use only positive n for S. Stop at the **first** visit to 1.
For $j,r\ge0$ let $E_{r,j}$ consist of starts reaching 1 with
exactly j even steps and r odd steps. Use the convention $E_{r,j}
=\varnothing$ for negative indices. Write
$$
 p_{r,j}(Y)=\sum_{n\in E_{r,j}} Y^n,\qquad p_j(Y)=\sum_{r\ge0} p_{r,j}(Y).
$$
Both polynomials have finite support. Indeed odd steps strictly
increase a positive n other than 1, so $n\le 2^j$. Each such n
has at most one first visit.

Let $k=\overline{\mathbb F}_2$, let $\tau$ denote the squaring
operator and compose on the left, $\tau a=a^2\tau$. Put
$$
                         R(Y)=\sum_{j\ge0}p_j(Y)\tau^j.
$$
**Theorem.** For two skew polynomials $A,B$ over $k(Y)$ the
identity
$$
                      A R(Y)=B R(Y^3)                              \tag{1}
$$
implies $A=B=0$.

The proof has two ingredients. At fixed odd count we get poles
of arbitrarily large order in a scalar count reduced modulo 2.
To access one such count inside (1), we separate exponents scaled
by $2^j$ using uniqueness of the first visit. Both ingredients
are needed because many unrelated words can have the same parity
of their total counts.

## 1. Poles of the counts

For $r\ge1$ the ordinary generating function
$$
                N_r(t)=\sum_{j\ge0} |E_{r,j}| t^j
                   \quad \text{over }\mathbb F_2
$$
has a pole of order **exactly $r+2$** at $t=1$.
For $r=0$ it is $1/(1-t)$.

Work backwards from 1. Each reverse even step doubles, and a
reverse odd step is $u\mapsto(2u+1)/3$, legal when $u\equiv1\bmod3$.
To avoid the loop at 1 the first gap of doublings before a reverse
odd must be positive. This suffices since no other reverse step
can return us to 1. A reverse word with r such steps has gaps
$d_1\ge1,\ d_2,\ldots,d_r\ge0$ before them and a free final
number of doublings. Each legal word has a different starting
integer, since the forward rule is deterministic and we stop at 1.

With l reverse odd steps remaining we need only the current
residue mod $3^l$. The next gap is periodic with period
$L_l=2\cdot 3^{l-1}$ in the decision of legality and the output
residue mod $3^{l-1}$. Indeed 2 generates the units mod $3^l$,
as follows from $v_3(4^{3^i}-1)=i+1$ by cubing. A multiple of
three can be thrown away while $l>0$. Thus
$$
             N_r(t)=\frac{P_r(t)}{(1-t)\prod_{l=1}^r(1-t^{L_l})}.
$$
Here $P_r$ is obtained by taking just one period of each gap,
starting at 1 for the first and at 0 otherwise. Keep the terminal
residue mod 1 as a single coordinate.

Put $\delta=t-1$. We verify that $P_r$ has order $r-1$ at
$\delta=0$. Use a column of weights on the surviving residues.
After the first reverse odd step, every surviving residue b occurs
for exactly one d in the period, determined by
$$
                     2^d\equiv(3b-1)/2\pmod{3^r}.
$$
All these d are even. So the column is constant 1 modulo
$\delta^2$. Each subsequent step, on an arbitrary input column,
gives an output column **constant modulo $\delta^2$**. Indeed for
each incoming unit a and each b the equation is now
$2^d a\equiv(3b-1)/2$, and the parity of d depends only on a.
On the all-ones column the output is exactly the constant
$\sum_{d=0}^{L_l-1}t^d$ since for each d the input residue is
unique. That constant has order one at $\delta=0$.

Thus after i steps the column is a constant of order $i-1$ plus
a column divisible by $\delta^{i+1}$. To pass to $i+1$, the error
gives a constant divisible by $\delta^{i+1}$ modulo
$\delta^{i+3}$, while the main term acquires one simple zero.
This proves the induction and the numerator order. Each factor
$1-t^{L_l}$ has order two. The asserted pole has order
$2r+1-(r-1)=r+2$.

## 2. The accumulation points of scaled exponents

Consider any sequence of first visits with j tending to infinity
and $n/2^j\to x>0$. In the reverse description the normalized
value is unchanged on doubling, and when t doublings have already
taken place a reverse odd step acts on the normalized value D by
$$
                     D\longmapsto (2/3)D+2^{-t}/3.                \tag{2}
$$
The number of reverse odd steps is bounded on this sequence.
Indeed through M doublings the number is bounded in terms of M
alone, by finiteness of the sets with at most M doublings. An
unbounded further number of applications of (2) would give
$\liminf n/2^j\le2^{-M}$ for every M.

Pass to a subsequence with fixed r and with every one of the r
cumulative doubling counts either fixed or tending to infinity.
The fixed counts form a prefix. Stop immediately after the last
reverse odd in that prefix, or at 1 for the empty prefix. Call the
resulting odd integer u, let e be its even count to 1 and l its
odd count. For $h=r-l$ we have
$$
                   x=(2/3)^h D,\qquad D=u/2^e.                   \tag{3}
$$
When $h>0$ we have $3\nmid u$, since doubling must still permit
another reverse odd. Thus $h=\max(0,-v_3(x))$. The odd numerator
of $D$ determines u, whose first visit determines e and l.
In particular **x determines r uniquely**. Also two possible
values of D cannot differ by a factor of two since this would
require the same u with two different e.

At a limit with $h=0$ the entire word before the last run of
doublings is fixed, so $n=2^j D$ exactly on this subsequence.
These observations still identify x and its data after bounded
additive changes to the exponents.

## 3. Separation in the polynomial identity

Clear denominators on the left of (1) and write the resulting
polynomial coefficients as $a_i(Y),b_i(Y)$. If one operator is
zero the other is zero by lowest index, since $p_0=Y$. Otherwise
we may also divide all coefficients by any common power of $Y-1$.
The coefficient of $\tau^j$ in (1) reads
$$
      \sum_i a_i(Y)p_{j-i}(Y)^{2^i}
          =\sum_i b_i(Y)p_{j-i}(Y^3)^{2^i}.                        \tag{4}
$$
At the right-hand edge near exponent $3\cdot2^j$, the only
terms for large j come from the all-even path. Indeed the first
reverse odd step must follow at least two doublings and thereafter
the ratio in (2) stays at most $3/4$. The left side has degree
at most $2^j+O(1)$. Hence $\sum_i b_i(Y)=0$.

In the right side of (4) all terms with a given terminal odd
integer u cancel if the final run of doublings, including the i
introduced by $2^i$, has length at least $\deg_\tau B$.
Such terms have the same base exponent $3\cdot2^j D$ for every i,
so their contribution is that monomial times $\sum_i b_i$.
Consequently positive limits of scaled exponents on the right
after cancellation must be $3x'$ with (3) holding for $x'$ and
$h'\ge1$. The case of no reverse odd was just cancelled as well.

These limits are disjoint from all possible positive limits x
on the left. Indeed $x=3x'$ would force $h'=h+1$ by the
3-adic valuation, then $D=2D'$, impossible by §2.

Write
$b_i(Y)=(Y-1)^s c_i(Y)$ with at least one $c_i(1)\ne0$.
For any fixed r the polynomial
$$
     \sum_i b_i(Y)p_{r,j-i}(Y^3)^{2^i}                              \tag{5}
$$
vanishes for all sufficiently large j. Otherwise select a
surviving monomial along an infinite sequence. Its scaled
exponent is bounded away from zero by (2) with fixed r.
It must meet another term, either from the left of (4), already
excluded by the disjointness, or from a different odd count on
the right, excluded by the uniqueness in §2. To apply the
disjointness, the cancellation of long final runs holds
separately at each r. All subsequence extractions here retain
a positive limit.

Now divide the zero polynomial (5) by $(Y-1)^s$ and evaluate
at 1. This says $(\sum_i c_i(1)t^i)N_r(t)$ is a polynomial for
every r. Its fixed nonzero first factor cannot remove the poles
of §1. This contradiction proves the theorem.

[check_negative.py](check_negative.py) evaluates the finite
numerators by cyclic convolution, checks their orders for
$1\le r\le9$ and compares the coefficients through $j=15$ with
direct integer first visits. It uses Python 3 and the standard
library.
