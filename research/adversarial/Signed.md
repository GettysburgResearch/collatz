# Sparse signed relations require large excursions on both sides

**Explore · PROPOSED.** This continues [Charges](Charges.md) in
a different direction. Two nonnegative closing relations can
cancel on most dates. We prove that on a primitive positive cycle
of bounded height ratio the entire ternary collection has
positive relative Hamming distance. More generally, if two words
differ on a fraction $p\to0$ of dates, even the height ratio
at a **typical single date relative to the minimum** must exceed
$2^{C/p}$ for every fixed C. We also locate a large fall and a
large rise in the halving counts on short subintervals. This
argument needs no exponent-two assertion.

## 1. Statements

Use cyclic $g_i\ge1$ with odd period length k (k counts odd
departures and can be even). With $n=\sum g_i$ assume
$D=2^n-3^k>0$. The collections of interest are the lists of
digits $d_i\in\{0,1,2\}$ with
$$
       \sum_{j=0}^{k-1} 2^{g_0+\cdots+g_{j-1}} 3^{k-1-j}d_j
               \equiv0\pmod D.
$$
Call this set $\mathcal T$. It corresponds to the integral
members of the trit list in [Semigroup §2][s]. Consider any
two different members, $e$ their difference, and
$p=k^{-1}\#\{i:e_i\ne0\}$. Equivalently one can take any
nonzero signed relation with digits of absolute value at most
two, by considering the signed congruence itself in that version.

As in [Charges §2](Charges.md), there is an integral periodic
solution
$$
                  2^{g_i}m_{i+1}=3m_i+e_i.                       \tag{1}
$$
After a possible sign change on both m and e, all $m_i>0$.
Indeed a positive integer forces the next value positive, and
likewise for negative integers, since $|e_i|<3$. If one value
vanishes, the preceding value must vanish, forcing all digits
zero by periodicity.

For sequences with $p\to0$ take i uniformly on one lap and
use binary logs. We will prove
$$
                      p\log m_i\longrightarrow\infty
                             \quad\text{in probability}.          \tag{2}
$$
For each fixed $0<\epsilon<1$ with probability tending to one
there is a forward interval starting at i and a backward interval
ending at i, each of positive length at most
$\min(k,m_i^\epsilon)$, with respective gains
$$
             G_{\rm f}\le m_i^{-1+\epsilon},\qquad
             G_{\rm b}\ge m_i^{1-\epsilon}.                       \tag{3}
$$
Here the gain, always read in increasing time, is
$3^{\#\text{dates}}2^{-\sum g_j}$ over that interval.

**Application to ordinary cycles.** Suppose the schedule belongs
to a primitive positive cycle with odd states $x_i$, minimum M
and ratio $R=(\max x_i)/M$. Then $p\to0$ implies
$$
                p\log(x_i/M)\longrightarrow\infty
                        \quad\text{in probability}.               \tag{4}
$$
Indeed the full-lap log correction is uniformly bounded by §5,
so the state reached after the forward fall in (3) is at most a
constant times $x_i m_i^{-1+\epsilon}$. Combine with (2).
In particular $p\log R\to\infty$. The same follows with R
replaced by any fixed positive quantile of $x_i/M$. If a
positive fraction of dates stay within a fixed factor of M,
then there is a positive lower bound on relative distance in
$\mathcal T$. The two words can vary with the cycle.

## 2. A sparse signed interval

Here is the first ingredient. Suppose a finite positive integer
path (1) has length l tending to infinity, $g_j\ge1$,
the errors drawn from a fixed finite set of integers, and at
most a fixed number of nonzero errors. If $A=\sum_{j<l}g_j$,
then
$$
                         \log m_0\ge A-o(A).                      \tag{5}
$$
Compare [Interruptions][int] and [Defects][def] for quantitative
bounds on exceptional scales under a size hypothesis and positivity
or a dominant term. We need near-full precision with cancellation,
and prove (5) here without an effective onset.

We use the [finite-place Subspace Theorem][st] at infinity,
two and three. For each of these places take a fixed invertible
list of rational linear forms in dimension $d\ge2$. Integer
vectors of sup norm H for which the product of all $3d$ absolute
values is at most $H^{-\delta}$, for fixed $\delta>0$, lie in
finitely many proper rational subspaces. When using a primitive
formulation, division by a common positive integer gcd only
decreases the product by removing its prime factors outside
two and three and does not increase the height.

Suppose there are counterexamples with $\log m_0\le(1-\eta)A$
for fixed $\eta>0$. By $m_{j+1}\le (3+\max|e|)m_j 2^{-g_j}$
we have $A=O_\eta(l)$. Pass to subsequences, fixing the number
and ordered values of the nonzero errors. Set $A_j=\sum_{i<j}g_i$.
Unroll to get
$$
 Z+\sum_{j:e_j\ne0}e_j W_j=Y,\qquad
 Z=3^l m_0,\quad W_j=2^{A_j}3^{l-1-j},\quad Y=2^A m_l .           \tag{6}
$$
With no errors integrality gives $2^A\mid m_0$, impossible.

Pass to a further subsequence so each pairwise difference of
$A_j$ at marked positions is fixed or has absolute value
tending to infinity. Group marks whose differences are fixed.
Within such a group the date differences are bounded as well,
so fix them too. One representative W per group suffices,
combining the summands with fixed rational coefficients. A
group with coefficient zero can be dropped. If none remain
we again have $Y=Z$, impossible.

**Independence of representatives.** No fixed nontrivial rational
linear relation among the representatives can hold infinitely
often. Otherwise choose one of shortest support along any infinite
subsequence and keep only those representatives. If the first
and last retained dates are u and v, divide by
$2^{A_u}3^{l-1-v}$. The resulting integral coordinates are
products of powers of two and three. Their largest log is
$O(A_v-A_u)$ since $v-u\le A_v-A_u$. For two terms their ratio
is not constant by the growing binary valuation difference.
For three or more, drop the last coordinate, expressed by the
relation in terms of the others. Use identity forms at infinity
and three and replace the first form at two by this expression
for the last coordinate. Its first coefficient is nonzero.
The product is $2^{-(A_v-A_u)}$, since a product of powers of
two and three has absolute values multiplying to one. The
Subspace Theorem now gives a fixed shorter relation on a further
infinite subsequence, a contradiction.

**Two endpoint tests.** Apply the same theorem to Z and the
remaining representatives, using identity forms except at two
where Z is replaced by the expression for Y in (6). The product is
$$
                |Z|_\infty |Z|_3 |Y|_2\le m_0\,2^{-A}.
$$
The height is at most $2^{O(A)}$. Thus there is a fixed relation
on an infinite subsequence. By independence it expresses Z as
a fixed rational combination of the representatives. Then Y is
also such a combination, and neither combination is empty.

Use just the representatives now. At three replace any coordinate
q having nonzero coefficient in Z by Z. At two replace any
coordinate r having nonzero coefficient in Y by Y. The two
choices are independent. With identity forms elsewhere the
product is at most
$$
     3^{-l}3^{l-1-q}\ 2^{-A}2^{A_r}
                         =3^{-1-q}2^{-(A-A_r)}.                 \tag{7}
$$
Here q and r denote the dates of the representatives. In
dimension one the product would be a fixed positive constant
by the product formula for powers of two and three. Otherwise
any exponential saving in l contradicts independence by another
application of the theorem. Thus all terms used by Z are at
$q=o(l)$, and all used by Y have $A-A_r=o(l)$, hence
$r=l-o(l)$ since every gap is positive.

These combinations must match (6) coefficient by coefficient.
At $b=\lfloor l/2\rfloor$ no group straddles the cut, since
each group has bounded diameter and every remaining group
occurs in Z or Y. For a group dropped because of zero coefficient,
if it straddles this particular cut, move the cut by a bounded
number of places to avoid it and the other dropped groups.
Thus
$$
       Z+\sum_{j<b} e_j W_j=0 .
$$
But this is exactly $3^{l-b}2^{A_b}m_b$, strictly positive.
This proves (5). It is the positivity of the *intermediate*
integers that prevents cancellation here.

To obtain (2), fix an arbitrary $C>0$ and observe the next
$l=\lceil 2C/p\rceil$ odd dates from i, unrolling past the
period as needed. The expected number of nonzero errors is
at most $2C+1$. Outside a set of arbitrarily small probability
this number is bounded by a fixed constant, by Markov's
inequality. Apply (5) uniformly there and use $A\ge l$.

## 3. An exact return in a short window

Fix $0<\delta<1$. With probability tending to one, the value
$m_i$ occurs again within $\min(k,m_i^\delta)$ steps in
**each** direction. This conclusion uses just sparsity,
bounded digits and (2), not any upper bound on the heights.

If $2^{h-1}\le m_i<2^h$, the next h dates give
$$
       m_i\equiv-\sum_{r=0}^{h-1} e_{i+r}2^{A_{i,r}}3^{-1-r}
                  \pmod{2^h},\qquad A_{i,r}=\sum_{j<r}g_{i+j}.
$$
Only nonzero charges with $A_{i,r}<h$ matter. If at most
$\eta h$ dates in the window are marked then the number of
possible values in this octave is at most
$$
           \sum_{j\le\eta h}\binom hj^2 4^j\le 2^{\delta h/2}     \tag{8}
$$
for small enough fixed $\eta$ and large h. Record the selected
odd positions, the selected raw positions and the signed digits.
Both position lists are increasing. For each individual value,
the number of its visits followed by a waiting time greater
than $2^{\delta(h-1)}$ is at most $k/2^{\delta(h-1)}$ by
disjointness of successive waiting intervals. The same holds in
reverse. Thus the proportions of these exceptions summed over
$h\ge h_0$ tend to zero as $h_0\to\infty$.

We need one estimate uniform in h because h depends on the
starting value. For $p<\eta/2$, any window with more than
$\eta h$ marks must have $h<k$ by splitting off full laps.
Take a maximal disjoint selection of these windows, greedily
longest first. Their lengths sum to at most $kp/\eta$, and
their threefold enlargements cover every such start on the
circle. Thus the fraction of starts where (8) is inapplicable
on account of excess marks is at most $3p/\eta$. Bounded h
has vanishing probability by (2). This proves both returns.

## 4. Inside the two returns

For a forward return at distance d, write $m=m_i=m_{i+d}$
and let $G_t$ denote the gain from i to $i+t$. Then
$$
           m(1/G_d-1)=\sum_{t<d}\frac{e_{i+t}}{3G_t}.            \tag{9}
$$
Both $|1/G_d-1|$ and $|1-G_d|$ are $\gg d^{-C_0}$ with
an absolute $C_0$. Indeed outside $[1/2,2]$ for $G_d$ this
is immediate. Inside, $A_{i,d}=O(d)$ and one applies the
[Baker–Wüstholz bound, Theorem 10][bw] to the nonzero form
$d\log 3-A_{i,d}\log 2$.

By (9) some t satisfies $1/G_t\gg m d^{-1-C_0}$. For a
backward return at distance d (allowed to be different), now
start the gains at $i-d$. Then
$$
             m(1-G_d)=\sum_{t<d}\frac{e_{i-d+t}G_d}{3G_t}.
$$
Some suffix ending at i has gain $G_d/G_t\gg m d^{-1-C_0}$.
Take $\delta<\epsilon/(C_0+2)$ in §3. By (2) m tends to
infinity in probability, so these estimates give (3), with
positive lengths in both cases.


## 5. Passing back to the cycle

Use the shortcut map $T(x)=x/2$ for even x and
$T(x)=(3x+1)/2$ for odd x. On a primitive positive cycle
there are $O(2^{\rho b})$ distinct states in $[2^b,2^{b+1})$
for an absolute $\rho<1$. For the first b shortcut steps,
at least $0.6b$ odd departures costs at most $2^{h_2(.6)b}$
possible parity words by the entropy bound. Each word
determines the start modulo $2^b$ by unrolling and inverting
the odd multiplier. With fewer odd departures we instead
count endpoints. Each is at most
$2\cdot 3^{.6b}+(3/2)^b$, bounding the additive part by the
all-odd expansion. Endpoints are distinct since T acts on a
cycle. Both counts have the asserted saving.

Consequently $\sum_i 1/x_i$ is absolutely bounded. In particular
on every interval of length at most k we have
$$
  \frac{x_{i+t}}{x_i}
       =G_t\prod_{j<t}(1+1/(3x_{i+j}))\ll G_t.
$$
This proves the estimate used in §1.

**Boundary.** Neither divisibility of the all-ones word nor
the existence of a second nonconstant trit word forces a
sparse signed relation here. Excluding the possibility of a
large-distance collection, or finding a different contradiction
when all its distances are large, remains open. The finite
test in `check_signed.py` checks identities, not asymptotics.

[s]: ../exclude-cycles/Semigroup.md
[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
[bw]: https://me.aau.at/~cheuberg/publications/pdf/nt98.pdf
[int]: https://github.com/GettysburgResearch/collatz/blob/15cbfd855ce51b9c3cc49389c1e7e8211b6d46fd/research/nine-escape-20261217/bridge/INTERRUPTIONS.md
[def]: https://github.com/GettysburgResearch/collatz/blob/15cbfd855ce51b9c3cc49389c1e7e8211b6d46fd/research/nine-escape-20261217/dependence/DEFECTS.md
