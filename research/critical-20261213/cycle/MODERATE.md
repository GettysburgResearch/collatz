# Large single drops cannot supply all the excess

**PROPOSED, ineffective, using the classical rational Subspace Theorem
and the integer checks in [TWOS](TWOS.md).** Let $x_0,\ldots,x_{p-1}$
be distinct positive odd states on a path, with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. Include the outgoing exponent
of the last state. The initial state can vary and a whole primitive
cycle is allowed.

For **every fixed** $\kappa>0$, uniformly on such paths,
$$
 \#\{0\le i<p:x_i\le p^{2.01}\}
 \ \le\ 4200600000 \sum_{\substack{0\le i<p\\
                      3\le a_i\le \kappa\log_2 p}}(a_i-2)+o_\kappa(p).
                                                               \tag{1}
$$
Two consequences follow.

* On an escape with just the upper bound $x_i=O(i^\alpha)$ for
  $\alpha<2.01$, the displayed sum must exceed $p/(5\cdot10^9)$
  for every sufficiently large $p$. There is no lower envelope.
  The same conclusion holds on each late dyadic interval of dates
  $[p,2p)$.
* Suppose each $a_i$ is either one, two, or at least
  $c\log_2 x_i$ for some fixed $c>0$. Then all but $o(p)$ states
  exceed $p^{2.01}$. Indeed take $\kappa=c/3$. Any contributor
  to the sum has $x_i\le p^{1/3}$, so distinctness makes the sum
  $O_c(p^{1/3}\log p)$.

The count charges neither the number nor the combined size of
the jumps above the cutoff. Their total may be a positive fraction
of the whole clock. A positive density of threes, for instance,
is still allowed. No irrationality estimate for a ratio of logarithms
is needed.

## 1. A window with several arbitrarily large jumps

Let $\gamma=\log_2 3$, $\eta=10^{-3}$, $\tau=10^{-5}$ and
$$
  l=\lceil(\log_3 H)/4\rceil,\qquad n=6l,\qquad N=7001 n.
$$
Fix $C,\kappa>0$. We claim that for $H$ sufficiently large
there are at most $H^{.496}$ distinct endpoints $y\le H$ of
$N$-date paths with
$$
  \sum a_i\le C l,\qquad
  \sum_{3\le a_i\le\kappa l}(a_i-2)\le \tau l.                   \tag{2}
$$
First use $n$ dates and require that every state of the window
be at least $2^{-\eta l}y$. In the reversed notation of [TWOS §2](TWOS.md)
$$
 b_j=a_{n-j},\quad B_t=\sum_{j=1}^t b_j,\quad h_t=B_t-\gamma t.
$$
Then $h_t\ge-\eta l$ by positivity in the affine recurrence.

In each of the six pieces of length $l$, **cut out** every jump
$b_j>\kappa l$. Fix their positions and values. There are at
most $C/\kappa$ cuts and hence polynomially many choices.
Freeze the vector $(b_j-2)_+$ on all remaining dates at cost
at most $2^{.00022l}$ by the binomial bound on
$\binom{6l+\lfloor\tau l\rfloor}{\lfloor\tau l\rfloor}$.
Each remaining nonempty stretch $(u,v]$ within one piece has
$$
 C_{uv}=\sum_{t=u+1}^v 3^{t-u-1}2^{B_v-B_t},\qquad
 R_{uv}=h_v-\min_{u\le t\le v}h_t,\qquad
 C_{uv}\le l3^{v-u}2^{R_{uv}} .
$$
Freeze the total, the minimizing position and both partial totals
in each stretch. This costs only a polynomial factor. The omitted
jumps now contribute fixed terms to the reversed residue of $y$.

As in TWOS, reduce each piece contribution to the least residue
modulo $3^{6l}$, divide by $3^{4l}$ and round down. The total has
only boundedly many possibilities modulo $3^{2l}$. The word determines
$y$ because $H\le3^{4l}$.

## 2. Projection after cutting

Separate the six pieces into two groups of three. In one group,
consider a collision of two sums of rounded values modulo $3^{2l}$.
In piece $i$ write $\mathbf d_i$ for the vector of pair differences
of the integers $C_{uv}$, and $R_i=\sum_{(u,v]}R_{uv}$ there.
Fix $\mathbf d_i$ for one of the pieces. The other two, indexed by
$j,k$, have at most
$$
                2^{R_j+R_k+2\eta l}                              \tag{3}
$$
possible vector pairs for large $l$. This is the main change to
TWOS. Cutting keeps large jumps out of $R_j+R_k$, at the cost of
a bounded number of extra variables.

Let $m$ be the number of remaining stretches, in these two pieces
together. The case $m=0$ is immediate. Otherwise partition each
difference range into $\lceil2^{R_{uv}+\eta l/(4m)}\rceil$
equal intervals. If (3) fails, one box contains at least
$2^{3\eta l/2}$ vector pairs. For each pick the integer rounding
remainder $z$, of magnitude at most $3\cdot3^{4l}$, obtained by
undoing the floors. On subtracting two representatives we get
$$
 z+\sum_{(u,v]}T_{uv}\equiv0\pmod {3^{6l}},\qquad
 T_{uv}=3^u2^{-B_v}d_{uv},\qquad
 |d_{uv}|\le3^{v-u}2^{-c_0l},                                 \tag{4}
$$
where now $z,d_{uv}$ denote differences, $|z|\le6\cdot3^{4l}$,
and $c_0=\eta/(8m)$. The rounding statement follows by writing
each residue as the rounded integer times $3^{4l}$ plus a
remainder between zero and $3^{4l}-1$.

Nonzero $T_{uv}$ have 3-orders in disjoint intervals
$[u,v-c_0l/\gamma]$. In particular the representatives have
distinct $z$. Choose two so that $|z|\ge 2^{5\eta l/4}$.
Drop zero terms. Apply the rational Subspace Theorem to $z$ and
the remaining $T_{uv}$ after clearing powers of two, using coordinate
forms at infinity and two, and at three replacing the first form
by the sum of all coordinates. Clearing preserves the product by
the product formula. By (4) it is at most
$$
  |z|3^{-6l}\prod |d_{uv}|\ \ll\ 2^{-c_0l},
$$
since the stretches have combined length at most $2l$. Heights
grow and are at most $2^{O_C(l)}$. If there were infinitely many
failures, the number and order of nonzero terms could be fixed on
a subsequence. The theorem gives a fixed nontrivial integer linear
relation there.

Such a relation must be a multiple of $z+\sum T_{uv}=0$.
Indeed subtract its coefficient of $z$ times (4), working
modulo $3^{6l}$. Any nonzero coefficients remaining on the
$T_{uv}$ give terms with unique least 3-order strictly below
$6l$, since the separating gaps grow linearly. But
$|T_{uv}|\le 2^{-h_v-c_0l}\le2^{\eta l}$, so even the exact
sum relation contradicts the chosen size of $z$. This proves (3).

## 3. Cost of the six pieces

In a stretch let $P_{uv}(d)$ count ordered word pairs giving the
specified difference. By the same [12-trit argument](TWOS.md)
use the weights $(1,1)$ up to the chosen minimum of $h$, then
$(21,29)$ after it. Both laws are checked by
[check_triples.py](check_triples.py), with base rates at most
$3.137$ and $3.092$ respectively. Writing $D_{uv}$ for the excess
on this stretch gives
$$
 \log_2\sum_d P_{uv}(d)^3
  \le 3.137(v-u)-2R_{uv}+42 D_{uv}+O(1).
$$
Indeed the first law has log odds zero and the second
$6\log_2(29/21)>2$. The second part has drift exactly $R_{uv}$
before subtracting its excess. Blocks touched by a positive
excess cost at most $24\gamma$ per such date, and
$6\log_2(29/21)+24\gamma<42$.

The vector pair histogram in each piece is bounded by the product
of the stretch histograms. Hölder as in TWOS §4 with (3) thus
costs $2^{(2/3)\sum R_i+2\eta l}$ times the product of the cube
roots of the three moment bounds in a group. The $R_i$ cancel.
Cauchy between groups, including all frozen choices, now gives a
binary log count at most
$$
 (3.137+7\tau+2\eta+.00022)l+O_{C,\kappa}(\log l)
     <3.14l
$$
for large $l$. This leaves a strict margin below
$.496\cdot4\gamma l$.

For the $N$-date assertion, walk back at most $n$ dates to a
state smaller by a factor exceeding $2^{\eta l}$ whenever possible.
There are fewer than $7000$ such moves since $\log_2H\le4\gamma l$.
At termination the preceding $n$ dates meet the proved conditions.
There are at most $N+1$ forward images from the resulting endpoint,
absorbed by the strict margin.

## 4. From windows to paths

Take $H=p^{2.01}$, so $l\le\log_2 p$ eventually. Start at the
first date below or equal to $H$, omitting at most $N$ low dates
to obtain complete windows. The sum of the remaining exponents,
including those from that first low date, is at most $2p+\log_2 H$
by $2^{a_i}x_{i+1}\le4x_i$. Hence at most
$N(2p+\log_2 H)/(Cl)$ windows fail the first test of (2).
At most $N/(\tau l)$ times the sum in (1) fail its second test.
All others supply at most $H^{.496}=o(p)$ low dates by distinctness.
Now $N/(\tau l)=4200600000$. Taking a limit superior after division
by $p$ and then letting the arbitrary fixed $C$ tend to infinity
proves (1).
