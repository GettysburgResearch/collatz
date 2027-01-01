# Sparse cyclic shifts and the height cost of a local product

**Explore · PROPOSED, unconditional.** We strengthen [Dilation](Dilation.md)
in two directions. The first has no exponent bound. The second
controls the height of products at typical dates and gives a
quantitative version on comparable log heights. Use $x_i,n,B,M$
from that note, and natural logarithms for heights.

## 1. Arbitrary coefficients on the entire lap

**D2.** Fix $m$. For all sufficiently large $M$ and **every**
set of $m$ distinct shifts $h_j\bmod n$, the $m$ arrays
$$
       (v_p(x_{i+h_j}))_{i\bmod n,\ p>3}
$$
are linearly independent over $\mathbb R$. The same holds after
deleting **any bounded number of primes**, allowed to depend on
the cycle. Thus if the rotation of a product of powers is constant
up to the deleted primes, with a fixed bounded number of factors
and *arbitrary integer powers*, all powers are zero.

For the bounded-coefficient reduction let $v$ be the array with
the indicated primes deleted and suppose the columns are dependent.
They are integral, so there is a nonzero rational relation $c$.
As in Dilation §4 its equations are exactly
$$
        \sum_{j=1}^m c_j\zeta^{h_j}=0
          \quad\text{at every root with }\widehat v(\zeta)\ne0.
$$
In the cyclotomic field of each such root there is a rational
basis in which **every power has coordinates in $\{0,1,-1\}$**.
Indeed at order $p^a$ take the consecutive powers
$0,\ldots,(p-1)p^{a-1}-1$ of a primitive root. The remaining
powers up to $p^a-1$ are negative sums with coefficients one
by the cyclotomic relation. At composite order take products
of the bases over the distinct prime powers. They span by CRT
and have the right cardinality by multiplicativity of $\varphi$.
At order one use 1.

Thus the entire rational system is equivalent to a matrix over
$\{0,1,-1\}$ of rank $r<m$. Take $r$ independent rows and
$r+1$ columns including a nonvanishing maximal minor. Signed
minors supply a nonzero integer kernel vector, extended by zero,
with sum of absolute values at most $(r+1)r!\le m!$.
This works also for rank zero. Without deletions Dilation D1
already contradicts it.

For the deletion and constant variants, here are the details.
At a single arm, for any prime $p>3$ and any two dates separated
by $1\le r\le K$ with all intervening gaps at most $A$,
$$
   2^b y' = 3^r y + C,\qquad 1\le C\le C_{K,A}.
$$
The smaller of $p^{v_p(y)}$ and $p^{v_p(y')}$ divides $C$.
Consequently on a lap with a bounded average gap, for any
$\epsilon>0$ the fraction of dates with
$$
                p^{v_p(y)}> y^\epsilon                           \tag{1}
$$
tends to zero, uniformly in $p$. Indeed in any putative positive
fraction, choose $K$ large enough for two such dates to occur at
distance at most $K$, even after dropping all starts seeing a gap
larger than sufficiently large $A$ within $K$ steps. This contradicts
$M^\epsilon>C_{K,A}$. For a finite number of arms and deleted primes
take a union bound. We can use the same proof with $M^\epsilon$
as threshold. More strongly, for every fixed density tolerance the
threshold can be a sufficiently large **constant** independent of $M$.

After dilation, the relation of size at most $m!$ thus gives a
product of bounded height at almost all dates (up to any chosen
tolerance). This contradicts §2 below. For a product constant
outside the deleted primes, first subtract its one-step translate.
This gives a zero relation on at most $2m$ shifts. It is nonzero
unless the coefficient vector is constant around the whole lap,
impossible for $n>m$ and nonempty support.

## 2. A height bound on typical dilations

For a positive rational $r=u/v$ in lowest terms write
$H(r)=\max(u,v)$. Fix $m,D$. At any $m$ distinct shifts $h_j$
take $k$ uniform among units mod $n$ and $i$ uniform mod $n$,
independently. Put $Y_j=x_{i+kh_j}$, $s=\min_j Y_j$.
For every $\epsilon_M\to0$,
$$
 \Pr\left(\min_{0<\sum |e_j|\le D}
        H\left(\prod_j Y_j^{e_j}\right)\le\epsilon_M\sqrt{s}
         \right)=o(1).                                           \tag{2}
$$
The exponents are integral. Note the **local** scale $s$, possibly
much larger than $M$. The estimates are uniform in the shifts.
This extends the short-return idea of [PR 237, Log Divisors][logs]
by allowing a separate clock multiplier on every arm. That paper
controls every shift under its low-spread and period hypotheses.
We take most unit dilations and impose neither hypothesis.

Here is the change needed in Dilation §2. If a positive fraction
of the dates are exceptional for one fixed $e$, use a **single
interval of fixed large length** $L$ with a positive fraction of
these hits and total gaps of the $m$ trajectories at most $C L$.
Indeed, if the original fraction is $\eta>0$, an interval from
a uniform starting date has expected fraction $\eta$ or larger.
The probability of total gaps over $CL$ is at most $2m/C$.
Choose $C>8m/\eta$ to obtain an interval with fraction at least
$\eta/2$. We may choose $L$ as large as needed in terms of $C,m,D$
and $\eta$ alone. Every branch on this interval belongs to a finite
list, possibly depending on $L$. At dates $t$ in this interval put
$$
       R_t=\prod_j y_j(t)^{e_j},\qquad
       \lambda_{j,t}=3\,2^{-a_j(t)} .
$$
Compare any two hits $t<t'$. Writing $s_0$ for the minimum
throughout the interval, all date minima lie in
$[s_0,O_L(s_0)]$ with fixed parameters. Hence
$$
       R_{t'}=R_t\prod_{j,t\le u<t'}\lambda_{j,u}^{e_j}
                         (1+O_L(1/s_0)).
$$
At the hits the two sides before the relative error are positive
rationals of height $O_L(\epsilon_M\sqrt{s_0})$.
Two distinct such rationals have relative difference at least
$1/(O_L(\epsilon_M\sqrt{s_0}))^2$, by cross multiplication.
Thus equality holds with the error removed for large $M$.

Introduce one additional variable $Q_t$, equal to $R_t$ at the
first hit, and evolve it both ways on the interval by
$Q_{t+1}=Q_t\prod_j\lambda_{j,t}^{e_j}$. It equals $R_t$ at every
hit. Apply the polynomial space argument of Dilation §2 in
$m+1$ variables of degree at most $D+1$ with binomial
$X^{e^+}-Q X^{e^-}$. There is no size requirement on $Q$.
The finite-list rule for $R_{l+1}$ in that argument now includes
this extra coordinate map, determined by the bounded gap words.
Thus its choice and the lower bound on $L$ are independent of
the large upper bound $CL$ used for comparing rationals above.

At a return of length $r$ the extra variable in Dilation (3)
becomes
$$
                 Q_t Z^{\sum e_j}W^{-\sum b_j e_j}.
$$
This is a unit in $\mathbb Q(W)[Z,Z^{-1}]$. The other linear
factors have nonzero constant terms and are nonunits, so one
pair on opposite sides still forces (4) of Dilation. That ratio
belongs to a fixed finite list. The clock avoidance in Dilation §3
excludes all these ratios for almost all $k$, proving (2).

## 3. Arbitrary local exponents at comparable log heights

Let $S$ be any bounded-size set of primes. For fixed $A\ge1$,
except on $o(1)$ of the pairs $(k,i)$, whenever
$\max Y_j\le s^A$ we have
$$
  \sum_{p\notin S}\left|\sum_j u_jv_p(Y_j)\right|\log p
        \ge c_{m,A}\|u\|_\infty\log s
                \qquad\text{simultaneously for all }u\in\mathbb R^m. \tag{3}
$$
This controls the absolute exceptional proportion, without
conditioning on a potentially rare event. For integer $e$ the
full product height lower bound (2) then holds for **all**
nonzero exponent vectors on this region.

For completeness, let $L(u)$ denote the left side with no deletions.
For $\|u\|_\infty=1$ and $Q>16mA$ integral, approximate
$t u$ by a nonzero integer vector $e$ in maximum norm to within
$1/Q$, with $1\le t\le Q^{m-1}$, using simultaneous pigeonholing
on all but the coordinate of absolute value one. If
$L(u)<(\log s)/(16 Q^{m-1})$, we have
$$
       \log H\left(\prod Y_j^{e_j}\right)
           \le L(e) \le t L(u)+(mA/Q)\log s \le (\log s)/8 .
$$
This contradicts (2) outside a set of proportion $o(1)$,
since $e$ belongs to a bounded list. Deletions cost
$o(\log s)$ for normalized $u$ in probability by (1).
Finally $L(e)\le2\log H(\prod Y_j^{e_j})$, so (3) controls
all large exponent vectors and (2) handles the rest.

The same estimates hold for the original shifts without
dilation whenever all pair differences have bounded additive
order mod $n$. Indeed (6) of Dilation then avoids the finite
list already at $k=1$, since the angular denominators are
bounded. No bound here forces the existence of a short
dependence on an ordinary cycle.

[logs]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/cycles/LOG_DIVISORS.md
