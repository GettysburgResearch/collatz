# Integer projections of whole blocks in the odd clock

**PROPOSED.** These are finite counting statements for a common calendar.
There is no independence hypothesis. The dynamical input is a collection
of positive odd tracks with a common folding calendar, or the more
general integer system below. The open step is a strong upper bound for
the number of tracks actually remaining at large heights.

The working shortcut map is $T(2x)=x$, $T(2x+1)=3x+2$.
For successive odd states write $2^{a_i}x_{i+1}=3x_i+1$.
Choosing nonnegative grades $g_i$ gives
$X_i=2^{g_i}x_i$, $D_i=2^{g_i}$ and
$b_i=a_i+g_i-g_{i+1}$.
For example one can fold the odd states to an octave and group them by
calendar as in
[PR 234](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/cycles/WIENER.md).
An arbitrary collection of orbits need not have these common $b_i$
or bounded grades. The related
[erasure argument](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/ERASURE_PROJECTIONS.md)
recovers an integer projection from scattered data. Here we also
bound how many different block projection records one integer can have,
even when the individual forcing digits of the projection are ambiguous.

## 1. Recording a linear combination

Use binary logs. On $0\le i<n$ let
$$
             2^{b_i}X_{i+1}=3X_i+D_i
$$
with $X_i,D_i\in\mathbb Z^d$, $b_i\in\mathbb N$ and
$\|X_i\|_\infty\le S$, $\|D_i\|_\infty\le C$. Assume
$$
  1/R\le 3^{v-u}2^{-B_{uv}}\le R,\qquad
       B_{uv}=\sum_{u\le i<v}b_i,\qquad 0\le u<v\le n .
$$
For mechanical calendars of slope $\log_2 3$ one may take $R=2$.
Fix an integral $r\times d$ matrix $A$ and let $a$ be its maximum
absolute row sum. Write $Y_i=AX_i$. Partition $[0,n)$ into nonempty
successive blocks $J=[u,v)$ of lengths $k_J$. Use the integer record
$$
  W_J=\sum_{u\le i<v}3^{v-1-i}2^{B_{ui}}D_i,\qquad
  F_J=AW_J=2^{B_{uv}}Y_v-3^{v-u}Y_u .                               \tag{1}
$$
Thus $W_J$ is a vector with one entry for each column, and $A$ acts
across columns. Let $F$ denote the list of the $F_J$.

**Claim.** At any fixed block boundary $t\in[0,n]$ the number of possible $F$
per $Y_t$ is at most
$$
          \left[(1+2aCRn)\prod_J(1+2aCR k_J)\right]^r .              \tag{2}
$$
The number of possible $Y_t$ per $F$ is at most
$$
                       (1+2aSR/3^n)^r .                              \tag{3}
$$
These estimates are uniform over all subfamilies. In (3) no power
of $R$ growing with the number of blocks is needed.

Indeed, $(1)$ follows by induction. The forcing contribution to $Y_v$
starting at $Y_u$ has norm at most $aCR(v-u)$, also going backwards.
For a single term the forward coefficient is
$3^{v-1-i}2^{-B_{iv}}$, and the backward coefficient in absolute
value is $3^{u-1-i}2^{B_{ui}}$. This bounds the number of possibilities
for $Y_0$ from $Y_t$. From each such $Y_0$, store each next endpoint
in order, costing the corresponding factor in (2). The endpoints fix
the record. Conversely for two choices with fixed $F$,
$2^{B_{0n}}\Delta Y_n=3^n\Delta Y_0$, so $3^n$ divides each
coordinate of $\Delta Y_n$. There are at most $(1+2aS/3^n)^r$
possible terminal vectors. Each fixes all block endpoints. If a desired cut $t$
lies strictly inside a block, $F$ need not fix $Y_t$ exactly.
To apply (3) for such a cut, split its block at $t$ **before** forming
the record, and use the resulting partition throughout.

For fixed $A,C,R$, blocks of length $K$ except for at most two shorter
ones and $n\ge\log_3 S$, the base-two logs of both bounds are
$$
              O_{A,C,R}\bigl(n\log(2K)/K+\log(2n)\bigr).           \tag{4}
$$
For any law on the full arrays the entropies of $Y_t$ and $F$ therefore
differ by at most (4). The same holds conditionally on arbitrary side
information, directly by applying the two support bounds to each
conditional law and using the chain rule.

## 2. Additive energies at all fixed orders

Take any $d$ columns, independently sampled or coupled, each with
the same one-column calendar. For independent uniform columns on a
finite family, let $A$ be one row consisting of $h$ ones and $h$ minus
ones, with $d=2h$. Integer equality of the two $h$-term sums at the
cut gives $Y_t=0$. Let $M$ be the size of the family, and suppose its
states at the cut are distinct. The number $E_h$ of such ordered tuples
satisfies
$$
    E_h\ \le\ (1+4hCRn)\prod_J(1+4hCRk_J)
                 \prod_J E_h(\mathcal W_J)\, (1+2SR/3^n)^{2h}
                 \qquad(t=0\text{ or }n),                          \tag{5}
$$
where $\mathcal W_J$ is the set of all scalar $W_J$ occurring in the
family and $E_h(B)$ is the ordinary ordered additive energy of a finite
set $B\subset\mathbb Z$.

In fact at each fixed integer value of $F_J$, the number of tuples
from $\mathcal W_J^{2h}$ giving that difference is at most the
zero-difference count $E_h(\mathcal W_J)$, by Cauchy on the two
$h$-term representation functions. Multiply those bounds, then sum over
the possible lists $F$ in (2). Apply (3) to the identity matrix to
bound the number of full column tuples per complete list of the
$W_J$. This proves (5). The argument also works at any internal block
boundary where the parametrization is injective.

More generally, let $P$ have any distribution on a single column,
let $W=(W_J)_J$, and write $P_t$ for its integer value at a cut.
For fixed $h$ and $n\ge\log_3 S$, (4) yields
$$
 \left|H(P_t^{*h})-H(\mathop{\rm Law}(W)^{*h})\right|
       \ll_{h,C,R} n\log(2K)/K+\log(2n).                            \tag{6}
$$
Here $P_t^{*h}$ means the law of the sum of $h$ independent values
with the cut law, and the second sum is a vector sum over blocks.
In particular no hypothesis of independence **between** blocks occurs
in (6). Taking the product of the marginal laws of $W_J$ would alter
the statement.

For $2h>2$ a single projected digit need not be recoverable by
reduction modulo three. The block record makes that recovery unnecessary.
On the other hand the elementary bounds (5) and (6) still permit the
full state entropy on sufficiently high convolution powers. This is
why the additive comparison alone does not bound an arbitrary cycle.

## 3. The block map for many grades

For the folded orbit with $0\le g_i\le L$ and $b_i\ge1$, a fixed
scalar $W_J$ in (1) has at most $(L+1)^L$ possible grade words on
$J$. Indeed $W_J$ fixes $X_u$ modulo $2^{B_{uv}}$. Since
$g_i=v_2(X_i)$, whenever $B_{iv}>L$, knowing $X_i$ to that precision
determines $g_i$, then $X_{i+1}$ modulo $2^{B_{i+1,v}}$. At most
$L$ unresolved dates remain. The argument needs no upper bound on
the individual odd valuations $a_i$ beyond the stated hypotheses.

In the two-grade case $g_i\in\{0,1\}$, the force is $1+g_i$.
The scalar record for a **difference** of tracks determines its
entire signed difference word by reduction at three from the right.
Higher sums genuinely lose this property. Even for legal binary grade
transitions a winding word $1,2$ permits three ordered pairs of
grades $00,01,11$, and the corresponding pair of variable forces
has block value $0,2,5$. Different three-term sums can agree modulo
nine, for instance $5+2+2\equiv0+0+0$. The integer records in (1)
retain this distinction. Longer blocks can also have distinct
digit sums with the same integer value. With $b_0=1,b_1=2$, the
triples $(111,011,001)$ and $(110,110,110)$ give totals differing
by $(-2,-1,3)$, killed by $(9,6,8)$. This example only asserts
the local grade constraints, with no extension to a cycle.
Thus (5) counts energy with its full multiplicity.

## 4. Two-way weighted comparison on the complete words

For any nonnegative weights on the arrays, let $E(V)$ be the
sum of the squared total weights at each possible value of the
observable $V$. Let $P$ denote the bound in (2) and $Q$ that in (3).
Then
$$
                          Q^{-1}E(F)\le E(Y_t)\le P E(F).           \tag{7}
$$
Indeed, in the joint weight table $p(y,f)$ each row at $y$ has
at most $P$ nonzero entries, so
$$
   E(Y_t)\le P\sum_{y,f}p(y,f)^2\le P E(F)
$$
by Cauchy and nonnegativity. Interchange the two observables to obtain
the other inequality.

In particular take arrays of $h$ columns, with any weights on those
tuples, and $A$ a single row of ones. The two measured quantities in
(7) are the collision weights of sums of $h$ **full vectors** of
block records and of sums of $h$ ordinary states at the cut. With
product weights these are the ordinary weighted energies of order $h$.
So for $n\asymp\log S$, $3^n\ge S$ and $K\to\infty$, replacing
states by vectors multiplies those energies by at most $S^{o(1)}$
in either direction at every fixed order. The number of blocks can
tend to infinity. The assertion uses the actual law of whole vectors.
It permits arbitrary nonlinear dependencies between the summands
if the joint weights are carried across unchanged.

## Lean coverage

Run `lean -DwarningAsError=true Projections.lean` in a Lean 4.36.0
environment with the matching Mathlib. The four printed declarations
check the scalar unfolding, the absolute bound on a block record given
the coefficient bounds, the divisibility at the terminal endpoint,
and the table inequality in (7) for rational weights. The estimates
on fibre cardinalities, the applications to tuples and the asymptotic
statements above are written arguments.
