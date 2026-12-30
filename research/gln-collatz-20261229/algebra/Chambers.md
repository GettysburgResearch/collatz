# Survival exponents for any fixed number of binary arms

**Explore · PROPOSED.** We study the affine arms and counted
fusion of [Ties](Ties.md) on a shared fair binary tape. This
extends the finite-block comparison of [PR 248, Angular
§1.1][angular]. We give the underlying mismatch argument of
[PR 248, Haar §2][haar] in the stopped form needed here. The
exponent comes from independent Brownian particles kept in
increasing order. All asymptotic claims in this note refer to
complete binary tables, with no fixed ordinary forward orbit
assumed to have fair bits.

## 1. Statements

Fix a finite list of arms $3^{a_i}X+b_i$ with initial grades
$a_i\ge0$ and integer intercepts $b_i$. Let $P_r(n)$ be the
probability that at least r distinct counted classes remain
at date n, where $r\ge2$ is fixed. Write
$$
                   d=\binom r2,\qquad \omega_r=d/2 .
$$
Then for every $\epsilon>0$
$$
                 P_r(n)\ll_\epsilon n^{-\omega_r+\epsilon},     \tag{1}
$$
with the constant also depending on the fixed list. In fact
one of the following holds.

* At arbitrarily late dates t there is a finite prefix with
  r grades having all pairwise distances at least $t^{1/4}$.
  Then $P_r(n)=n^{-\omega_r+o(1)}$.
* Otherwise $P_r(n)\ll\exp(-c(\log n)^2)$ for some $c>0$.

There are fixed examples of the first kind for every r, even
using only translates of the common input. One cannot prescribe
arbitrary distinct initial charts and simply assume they
all survive. For example, in a list of nine consecutive
translates some two inputs are $8u+4,8u+5$ for the same u,
and after three steps they agree at $3u+2$ with grade one.

In particular $P_3(n)$ is summable for **every** fixed list.
After a random time of finite expectation at most two classes
remain. There is a finite last fusion date almost surely by
[Ties (2)](Ties.md), but for a pair with positive initial
grade gap even the expected first tie time is infinite
by the embedded simple walk of that proof.

## 2. Independent increments up to the first tie

At the start of a block of order u, allow arbitrary intercepts
and arbitrary initial grades with range at most $u^B$, for
a fixed B. Run r arms, keeping their centered grade increments
until the first time two grades are equal. Starting at that
date continue **all** centered increments with independent
fair signs divided by two. This artificial continuation starts
at time zero if there is an initial tie. On each fixed bounded
time interval, speeding time by u and dividing by $\sqrt u$,
the interpolated vector of cumulative centered increments
converges in law to independent Brownian motions of variance
rate $1/4$. This holds along every allowed sequence of
initial charts.

Here are details, to specify the uniformity of the comparison.
Before stopping, a pair has signed grade difference D and
two states affine in the unread tape with odd slopes whose
ratio is $3^D$ in binary arithmetic. For fixed horizon
$N=\lfloor C u\rfloor$, $C>0$, consider only dates strictly
before the stopping date. At a nonzero difference h, the
mean duration of a visit including the next parity mismatch
is at most $2+v_2(3^{|h|}-1)$ by [Ties §1](Ties.md). At each
mismatch the gap jumps by a fresh fair sign. These signs
can be continued as a complete simple walk after stopping.

For any fixed l and any residue class of the direction
$3^D\bmod 2^l$, the conditional expected number of subsequent
active dates in that class is at most
$$
              C_B\big((1+l)N2^{-l}+\sqrt N\log(2+N)\big).       \tag{2}
$$
Indeed the class restricts D to one residue modulo the order
of three, comparable to $2^l$. On any interval of length R
inside the possible range of D, the sum of
$2+v_2(3^{|h|}-1)$ over nonzero h in this class is
$O_B((1+l)R2^{-l}+\log(2+N))$, with constants also allowed
to depend on C. Count multiples of each higher power of
two when the class is zero and otherwise use the fixed
valuation in the class. The largest valuation is
$O_B(\log(2+N))$ since the range endpoints have polynomial
size. The point probability for the completed walk at jump
j and displacement a is
$O((1+j)^{-1/2}\exp(-ca^2/(1+j)))$ by the binomial formula.
First bound the conditional duration at each actual visit,
then drop the restriction to actual visits in this upper
sum. Summing the point bound in bands of width
$\sqrt{1+j}$ and then over $j\le N$ gives (2), also
conditional on the history at any active date.

Fix an integer K. At each active date the conditional law
of the two state residues modulo $2^K$ is uniform on a
line of the indicated slope. The inner product of two such
line laws times $4^K$ is at most
$$
             1+\sum_{l=1}^K2^l
                    \mathbf1_{\text{slopes agree modulo }2^l}
$$
by solving the intersection congruence. For the sum P of
these conditional laws divided by N, (2) gives
$$
                \limsup_{u\to\infty}
                  \mathbb E\left[4^K\sum_z P(z)^2\right]
                          \ll_B (1+K)^2 .
$$
In the double sum over dates, condition at the earlier
date and use (2) for the class of its known slope. The
diagonal costs at most $2^K/N$. The same estimate holds for
the empirical pairs of K-letter parity words on the original
tape sampled at these dates, by the parity bijection and
a replacement with variance $O(K/N)$ per cell. Indeed
the active flag is known at each date and the centered
cell difference is known K dates later, so differences
from dates K apart or more have zero covariance. Use actual
tape words continuing past the stopping date just for this
test.

Among uniform pairs of words, the fraction with mismatch
rate outside $1/2\pm\delta$ is at most
$2\exp(-2\delta^2 K)$. Cauchy–Schwarz bounds their expected
empirical mass in limsup by $O_B((1+K)e^{-\delta^2 K})$.
Since the active dates form one interval, replacing the
actual mismatch proportion divided by N by the sum of
K-letter rates divided by N costs $O(K/N)$ at its ends.
Taking u, then K, to infinity and then $\delta$ to zero
shows that the sum of the parity sign products on active
dates is $o_{L^1}(N)$.

These products are known on the preceding prefix, since
the two parities are either equal or opposite on the
unread bit. Hence the sum of the predictable off-diagonal
covariances of the centered increments is $o_{L^1}(u)$
on each fixed time interval after rescaling the dates.
After the stopping date the covariances are zero. Each
diagonal variance is $1/4$. For completeness, for a
piecewise constant deterministic test vector $\xi$ on
a finite partition, the conditional characteristic
function of one tested increment divided by $\sqrt u$ is
$1-\xi^\top C_t\xi/(2u)+O(u^{-3/2})$ with $C_t$ its
conditional covariance matrix. Divide the running complex
exponential by the product of these predictable factors.
The quotient is a martingale of mean one, uniformly
bounded on bounded rescaled time intervals. The product
converges in probability to
$\exp(-\int |\xi|^2/8)$ by the covariance bounds, proving
the required joint Gaussian limits. Tightness follows
coordinatewise from the fair increments, for instance by
the fourth moment bound $O(l^2)$ over l steps and linear
interpolation. This proves the stated stopped comparison.

## 3. Staying in increasing order

Write $\mathcal C=\{z_1<\cdots<z_r\}$ for the open chamber.
For independent Brownian motions of variance rate $1/4$
started at $z\in\mathcal C$, their time-t density at
$y\in\mathcal C$ with no previous tie is
$$
        \det\big[p_t(y_j-z_i)\big]_{i,j=1}^r,                    \tag{3}
$$
where $p_t$ is the centered normal density with variance
$t/4$. Indeed take the signed sum over permutations of
the terminal labels. Paths with a first tie cancel by
exchanging the futures of the tied coordinates, using
the strong Markov property and symmetry. Choose a tied
pair by indices if necessary. Surviving paths keep their
initial order.

For $z_1=0$, $z_r\le C\sqrt t$, the probability of
survival is at most $C_r(z_r/\sqrt t)^d$, with the
constant also depending on fixed C. The same bound holds
with the integrand multiplied by
$(1+(y_r-y_1)/\sqrt t)^d$. Scale to $t=1$. Successive
row divided differences pull out the Vandermonde factor
$\prod_{i<j}(z_j-z_i)$, leaving entries bounded by derivatives
of orders through $r-1$ on $[0,C]$ divided by the appropriate
factorials. Gaussian derivatives there have integrable
envelopes in each terminal coordinate, even after multiplying
by the polynomial weight. This proves the estimates. For
coinciding initial coordinates the probability of remaining
weakly ordered is zero, by immediate crossing for a
one-dimensional Brownian difference.

We will also use a lower bound. Start at
$z=(0,1,\ldots,r-1)$. For sufficiently large L the
probability of strict order through time $L-1$ and all
successive endpoint gaps between $1.1\sqrt L$ and
$1.9\sqrt L$ is at least $c_r L^{-d/2}$. Indeed after
scaling to time one, the divided differences above
converge as $L\to\infty$ to derivatives at zero divided
by factorials. The limit determinant is a positive constant
times $\prod_j p_1(y_j)\prod_{i<j}(y_j-y_i)$, since the
successive derivatives in the starting coordinate give
polynomials in y of increasing degrees with positive
leading coefficients after factoring out $p_1(y)$. Integrate
on a small fixed box around $y_j=1.5(j-1)$ in scaled
coordinates. The removed Vandermonde contributes a fixed
positive constant times $(L-1)^{-d/2}$.

## 4. Upper bound by blocks

It suffices to consider r specified arms, requiring all
to be distinct at the observation date. Write $E_n$ for
that event and $A_n$ for their grade range. Use
$$
                    W_n=(1+A_n/\sqrt n)^d\quad(n\ge1).
$$
Fix a large integer L. At date u assume all auxiliary
residuals $R_i(u)$ of [Ties §1](Ties.md) have magnitude
at most $u^B$ for a large fixed B. We claim, uniformly
on such surviving charts for all sufficiently large u
depending on L,
$$
      \mathbb E[\mathbf1_{E_{Lu}} W_{Lu}\mid\text{prefix}]
                         \le C_r L^{-d/2} W_u,                   \tag{4}
$$
where $C_r$ can be chosen independently of L.

If $A_u/\sqrt u\ge\sqrt L$, use the marginal fair
increments, giving the unconditional moment bound
$C_r(1+A_u/\sqrt{Lu})^d$. Otherwise pass to subsequences
with sorted starting grades, subtract their minimum and
divide by $\sqrt u$ to obtain limiting points in
$[0,\sqrt L]$. If there is a grade tie before or at the
middle of the block, the probability of survival of the
tied pair to block end is $o(1)$ in the full experiment.
Indeed the auxiliary values up to the tie stay polynomial
in u except with probability $o(1)$ by (6) of Ties
and a union bound. At the stopping date with polynomial
observed values apply [Ties (9)](Ties.md) at gap zero
with at least half a block remaining. This argument
does not condition the remaining bits on any future bound.

At the midpoint and endpoint all normalized range moments
are bounded uniformly in this small-range case by marginal
fair increments, so the tie error is negligible even with
the weight. Given the midpoint grades, the expected
terminal weight is bounded by
$C_r(1+A_{\rm mid}/\sqrt{Lu})^d$ by the same marginal
argument. Thus it suffices to bound this last weight on
no tie up to the midpoint. The continued paths of §2
converge in law. No tie implies weak ordering there
since integer differences cannot skip zero. Using the
closed weak-order event and uniform integrability gives
the corresponding Brownian upper bound in limsup.
The weak and strict order events have equal probability
up to the midpoint for distinct limiting starts, by
immediate crossing at a tie and a continuous endpoint law.
Section 3 therefore bounds the limsup by
$C_r(\lim A_u/\sqrt{Lu})^d$, also covering coinciding
limits. This proves (4) after enlarging the constant,
by the subsequence criterion. Rounding the midpoint has
no effect on the limit.

Unconditionally the discarded residual event costs
$O(u^{-B/2})$ by Ties (6). The worst possible end weight
at fixed initial charts is $O_L(u^{d/2})$ since the
grades grow by at most one per step. Take $B>4d+8$.
The quantity $F(u)=\mathbb E[\mathbf1_{E_u}W_u]$ satisfies
$$
                   F(Lu)\le C_r L^{-d/2} F(u)+O_L(u^{-d-1}).
$$
Choose L large so that $C_r L^{-d/2}<L^{-d/2+\epsilon}$.
Iteration from a sufficiently late fixed u gives (1)
on this geometric sequence, and monotonicity of the
survival probability gives it at every date. For a longer
fixed list use a union bound over choices of r arms.

## 5. The two possibilities

Suppose first that arbitrarily late prefixes with the
claimed r large gaps exist, meaning r grades with all
successive gaps at least $t^{1/4}$. Sort these arms.
Starting from any such chart with $u=\lfloor\sqrt t\rfloor$,
the gaps are at least $\sqrt u$ and the range is at most
$u^3$ for sufficiently large t. More generally from
**any** r-arm chart with gaps at least $\sqrt u$ and range
at most $u^3$, the probability of no tie through
$(L-1)u$ further dates and all gaps at least
$\sqrt{Lu}$ at the end is at least
$$
                              c_r L^{-d/2}
$$
for sufficiently large fixed L and all sufficiently large u
depending on L. Indeed apply §2 to the continued centered
increments. The open event for these increments that
hypothetical initial gaps **exactly** $\sqrt u$ stay
strictly ordered and finish with gaps strictly between
$1.1\sqrt{Lu}$ and $1.9\sqrt{Lu}$ has the Brownian lower
bound of §3 in liminf. On this event the actual gaps,
being initially larger, cannot lead to any tie and have
the required final lower bounds. The new range is at most
$u^3+(L-1)u\le (Lu)^3$, so the estimate restarts. No
bound on residuals is needed for this part.

Choose L so large that $c_rL^{-d/2}>L^{-d/2-\epsilon}$
and then take one such prefix with u sufficiently large.
The prefix probability is fixed and positive. Iterating
the lower bound through the next larger date of the
form $t+(L^j-1)u$ gives the claimed lower exponent for
all sufficiently large n.

If instead the separation condition fails eventually,
then for all large dates u on survival some two of the r
arms have grade gap below $u^{1/4}$. For a fixed choice
of the r arms use [Ties (9)](Ties.md) on one such pair
chosen from the prefix, unless a residual exceeds
$2^{\sqrt u}$. The latter event has unconditional probability
$O(2^{-\sqrt u/2})$ by Ties (6). Including all choices of
r arms by a union bound, or iterating separately for each,
gives for the survival probability of each fixed choice
$$
             P(2u)\le C u^{-1/4} P(u)+O(2^{-\sqrt u/2}).
$$
On dyadic u this implies $P(u)\ll\exp(-c(\log u)^2)$
by induction with any sufficiently small c, since
$e^{-c(\log(2u))^2}/e^{-c(\log u)^2}$ decays more slowly
than $u^{-1/4}$. Monotonicity and a fixed finite union
give the second case in §1.

## 6. Fixed examples

Start with r grades spaced by an integer G, initial
intercepts zero, and take $u=G^2$. For G sufficiently
large the lower block estimate in §5 holds at one fixed
large L. Iterating gives arbitrarily late prefixes meeting
the separation condition, hence the full first case.
For examples using just translates, choose for each
$i=0,\ldots,r-1$ a parity word of a common length
$t\ge(r-1)G$ with exactly $iG$ odd departures. Take
$b_i$ the corresponding residue modulo $2^t$ by the
parity bijection. On the common prefix $X\equiv0\bmod2^t$
these grades are attained, and the lower block argument
applies regardless of the new intercepts.

[angular]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
[haar]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/HAAR.md
