# Gap information from one fixed modulus

**Explore · PROPOSED.** Use binary logs, $\gamma=\log_2 3$ and
ordinary successive positive odd states
$$
                    2^{g_i}x_{i+1}=3x_i+1,\qquad g_i\ge1.
$$
For all but three integers $m\ge2$ the residues along this sequence
restrict the possible initial values to an exponent below $1/2$
in a subpower strip. Only three small primes need the arithmetic
machinery of [Adjacent][ad] and [Parity][pa].

## 1. Statements

Let $M\to\infty$ and $N=\lceil\log_3 M\rceil$. There is a fixed
positive integer $L$ such that for $H=LN$, any modulus
$$
          m\ge2,\qquad m\notin\{2,5,10\},
$$
and **any prescribed sequence** of $x_i\bmod m$ for
$0\le i\le H$, there are at most
$$
                             M^{.4999}                           \tag{1}
$$
distinct starts realizing it with $M\le x_i\le M^{1+o(1)}$.
The assertion holds eventually for every sequence of such
upper bounds. The modulus may vary. The same exponent holds
if $o(H)$ positions are left unspecified or reported incorrectly,
at positions that may depend on each start.

**Elementary part.** When $m$ has a divisor 4, 25, or a prime
$p\ge11$ other than 19, neither a Diophantine theorem nor an
upper bound on the later states is needed for the following version.
Take $M\le x_0\le2M$, $l=\lfloor\log_2 M\rfloor$ and prescribe
residues through odd date $l$. Require all these states to be
$\ge M^{1-o(1)}$. There are at most $M^{.4998}$ such starts.

**Consequences.** For a *fixed* admissible $m$, take primitive
positive cycles of odd period $k\to\infty$, minimum $M$ and
maximum $M^{1+o(1)}$. If $k\ge M^{1/2-o(1)}$, in every stationary
limit at a uniform cyclic odd date the entropy rate of the states
modulo $m$ is at least
$$
                             .0001\gamma/L .                    \tag{2}
$$
This excludes fixed periodic residue patterns even with a
vanishing fraction of changes in that regime. The period bound
follows **conditionally** from the external irrationality exponent
two input discussed in [Cubes §5][cu], not verified here.
For all sufficiently large primes the positive entropy conclusion
needs only a finite irrationality exponent, as explained in §7.
The estimates for 3, 7 and 19 use the finite-place Subspace
Theorem via [Runs §1][ru] and [Boxes][bo].

The exceptional moduli 5 and 10 coincide as observations on odd
states. The calculation leaves them open. Modulo two the observation
is constant. We do not deduce uniformity or that every residue occurs.

## 2. Which exponents remain unknown?

For a prime $p>3$ put $J=\operatorname{ord}_p2$.
In a prescribed transition $u\to v\bmod p$, if $v\ne0$ the gap
has the form $b+Jd$, $d\ge0$, for a unique $1\le b\le J$ if
any choice is possible. If $v=0$, then $3u+1=0\bmod p$ and
all positive values are allowed by this congruence.
Write $b=1$ with stride one in that case and call the gap
unknown.

For a block of $q$ transitions let $Z$ count unknown gaps and
$R=\sum(b-1)$, with $z=Z/q$ for $q>0$. The following rows have
$R\ge c(Z-z_0 q)-O(1)$.

| Modulus | $z_0$ | $c$ | Stride on units, or lower bound | $t$ | cost $s$ |
|---|---:|---:|---:|---:|---:|
| prime $p\ge11$, $p\notin\{19,31\}$ | $1/4$ | 4 | 7 | .616 | .4996 |
| 31 | $1/5$ | 5 | 5 | .587 | .4985 |
| 25 | $1/5$ | 5 | 20 | .636 | .4750 |
| 7 | $1/6$ | $3/2$ | 3 | .519 | .5760 |
| 19 | $1/3$ | 3 | 18 | .636 | .5490 |

For 25 a transition to a nonzero multiple of five has stride
4 instead of 20, since dividing the congruence by five determines
$2^g$ modulo five. These nonunit outputs, counting zero too, occur
at most $(q+1)/2$ times since they cannot be consecutive.
The order at 25 follows from $2^4=16\ne1\bmod25$ and Euler's
theorem. For primes in the first row, orders below 7 are excluded
by factoring $2^j-1$ for $1\le j\le6$.

Consider consecutive visits to residue zero separated by $d$ steps.
Replace every gap in this excursion by its least representative $b$,
preserving all congruences, and write $G$ for their sum. The final
$b$ is one. Unrolling requires divisibility by the modulus of
$$
                \sum_{i=0}^{d-1}3^{d-1-i}2^{\sum_{j<i}b_j}.
$$
For $G=1,2,3,4$ the possible integers are respectively
$$
                    (1),\ (5),\ (7,19),\ (11,23,29,65).
$$
Thus $G\ge4$ in the first row, $\ge5$ for 31 and 25, and
$\ge3$ for 19. Summing the $G-d$ bounds over complete excursions
proves the corresponding claims. For 7, if all $b$ are one the
displayed integer is $3^d-2^d$, requiring $6\mid d$ by the order
of $3/2\bmod7$. Otherwise $G-d\ge1$. As $d\ge2$, in either
case $G-d\ge(6-d)/4$. This proves the remaining claim.

## 3. Counting compositions and low starts

For any common upper bound $G$ on the total of $q$ gaps, weight
each further multiple of the corresponding stride $m_j$ by
$t^{m_j}$. The log of the number of possible gap lists is at most
$$
       -(G-q-R)\log t-\sum_{j<q}\log(1-t^{m_j}).
$$
Let $J$ now denote the stride or its lower bound from the table.
For the negative sum divided by $q$ use the bound
$$
             -z\log(1-t)-(1-z)\log(1-t^J).
$$
For 25 replace the last term by
$-(1/2-z)\log(1-t^4)-\tfrac12\log(1-t^{20})+O(1/q)$.
Use $R\ge q c\max(0,z-z_0)-O(1)$ in the first term.
The resulting piecewise linear bound is largest at $z=z_0$.
Indeed above $z_0$ its slope after dividing by $q$ is
$c\log t+\log((1-t^{J'})/(1-t))<0$, with $J'=4$ for 25
and $J'=J$ otherwise. Substituting $z_0$ gives, with the listed $s$,
$$
          \log\#\{\text{lists}\}
                \le s\gamma q-(G-\gamma q)\log t+O(1).          \tag{3}
$$
The numerical inequalities, including the slope test, are verified
by [check_residue.py](check_residue.py).

For the elementary assertion use the first $l$ shortcut steps
$T(x)=x/2$ for even $x$, $(3x+1)/2$ for odd $x$. If $q+1$ are
odd departures then
$$
 M^{1-o(1)}\le T^l x_0\le
             2M(3+M^{-1+o(1)})^{q+1}2^{-l}.
$$
The intermediate even states exceed the subsequent odd state, so
the lower bound applies at all dates used here. Thus
$q\ge l/\gamma-o(l)$. The $q$ complete gaps determine the
parity word, including the last odd departure and trailing zeros.
They have total at most $l$. As $s+\log t<0$ in the first three
rows, (3) with $G=l$ gives at most $2^{s l+o(l)}$ words,
including the cost of choosing $q$.

For modulus four one knows whether $g_i=1$ or $g_i\ge2$ by
$x_i\bmod4$. If $v$ gaps have the latter type, the number of
possible lists is at most $\binom{l-q}{v}\le2^{l-q}$ by
composition, with $(l-q)/l\le1-1/\gamma+o(1)<.37$.
A shortcut parity word of length $l$ identifies one initial
residue modulo $2^l$, since each bit lift changes the next
state by an odd multiple of the lifted unit. Thus there are
$O(1)$ starts per word, proving the elementary assertion with
slack. In (1) one can cover the starting range by $2^{o(N)}$
such octaves, using $L$ sufficiently large.

## 4. A finite weighted parser for 7 and 19

We give the improvement needed for the last two rows.
Use the arithmetic estimate of [Adjacent §2][ad], with its
proof based on [Runs §1][ru] and [Boxes §1][bo]. On paths of
length $H=LN$ with the asserted height bounds, every interval
of $q$ odd departures has total gap $\gamma q+O(E_N)$, with
$E_N=o(N)$, by telescoping logs. Use regular blocks of
$\lceil\sqrt{N(E_N+\log N)}\rceil$ odd departures, with
a possible shorter final block. Keep a largest family with
common gap total on every block, at a cost of $o(N)$ bits.
For a block of $q$ departures with common total $G$ let $A$
be its set of possible integer offsets
$$
                  2^G x_q-3^q x_0
                 =\sum_{i=0}^{q-1} 3^{q-1-i}2^{\sum_{j<i}g_j}
$$
in local indices. Then for every $\eta>0$ and all sufficiently
large fixed $L$ the number $K$ of starts satisfies
$$
       \frac{\log K}N\le \frac1H\sum_{\text{blocks}}P(A)
                                         +\eta+o(1).             \tag{4}
$$
The offset condition $|A|\le 2^{O(q)}$ needed for regular blocks
follows from the binary address below. A short final block costs
$O(q+E_N)=o(N)$ by the same address. All distinctness, size
and discrepancy conditions are unchanged from Adjacent.

Write $B_{r,s}(A)$ for the number of choices of $s$ origins
$y_i$ and $r$ directions $h_j$ in the ambient additive group
such that every $y_i+\omega\cdot h$, $\omega\in\{0,1\}^r$,
belongs to $A$. Use these potentials:
$$
\begin{aligned}
  P_7(A)&=(34\log |A|+5\log B_{1,3}(A)+3\log B_{2,2}(A)
                                  +6\log B_{3,2}(A))/96,\\
  P_{19}(A)&=(8\log |A|+\log B_{1,3}(A)+3\log B_{2,2}(A))/24 .
\end{aligned}
$$
They are exactly the recursion [Boxes (1)][bo] with choices
$2,2,3$ and $2,3$ respectively. In each regular block
$G=\gamma q+o(q)$ and (3) gives $\log|A|\le sG+o(G)$ with
the singleton cost $s$ of §2.

For a regular block the offset maps by multiplication by
$-3^{-q}$ modulo $2^G$ to the starting residue. It determines
all $G$ shortcut parities and hence the offset, since the
positions of the $q$ ones are exactly the prefix gap totals.
Thus we can bound integer boxes by residue boxes. We now
describe a parser for the parity words of those residues.

At a fresh position the data are the current odd-state residue
$u$ and the prescribed remaining schedule of minimal gaps and
successor residues, beginning with $(b,v)$. A one consumes
a length-$b$ tile consisting of the one followed by zeros,
moves to $v$ and advances the schedule by one. A zero consumes
a tile entirely of zeros of length $J$ if $u\ne0$, or of
length one if $u=0$. The schedule does not advance on this
tile. This accepts every possible word. Indeed after the one
for the departure from $u$ the remaining optional zeros have
stride determined by its **successor** $v$. Extra leading zeros
may be accepted. An exhausted schedule may be extended arbitrarily
along legal residue transitions.

Use chunks of $n$ shortcut positions. The initial state $(u,f)$
records also any $0\le f<J$ forced zeros finishing an earlier
tile. The final state $(v,f')$ records the residue after all
ones read and the number of forced zeros remaining from a
tile crossing the right boundary. Test all visible forced
zeros. If $f\ge n$ the chunk is forced with final state
$(u,f-n)$.

## 5. Finite inequalities and combination

Here $s$ in $(r,s)$ denotes a number of origins. Let
$V=s2^r$. For the $n$ shortcut parities from an input
$x\bmod2^n$ accepted as above, with $j$ ones, put
$$
        w(x)=2^{(a j+U(v,f')-U(u,f))/V}.
$$
Use zero for rejected inputs. For each row separately the
checker gives a potential $U$ on the finite states such that
for every initial state and every remaining schedule
$$
 \frac1n\log B_{r,s}(w)-\frac a\gamma < b_*,
 \quad
 B_{r,s}(w)=
 \sum_{h_1,\ldots,h_r\bmod2^n}
       \left(\sum_{x\bmod2^n}\prod_{\omega\in\{0,1\}^r}
                                 w(x+\omega\cdot h)\right)^s .
                                                                    \tag{5}
$$

| prime | $n$ | $r$ | $s$ | $a$ | $b_*$ | cases |
|---|---:|---:|---:|---:|---:|---:|
| 7 | 4 | 1 | 3 | 2.15 | 1.990 | 179 |
| 7 | 4 | 2 | 2 | 2.06 | 1.840 | 179 |
| 7 | 4 | 3 | 2 | 2.50 | 2.100 | 179 |
| 19 | 3 | 1 | 3 | .46 | 1.950 | 2467 |
| 19 | 3 | 2 | 2 | .39 | 1.820 | 2467 |

To reproduce, run the following in this directory.

~~~sh
python3 -B check_residue.py
~~~

The driver enumerates each schedule until its minimum total
reaches $n-f$, enough because optional zeros only use up
additional space. At $u$ the possible next minimal gaps run
from 1 to $J$, except that $3u+1=0\bmod p$ forces the
single choice 1. For forced initial zeros strip
$\min(f,n)$ bits. The support is in the corresponding
subgroup, forcing directions into it too, and all weights are
kept in the smaller homogeneous count.
The direction enumeration is sorted with multiplicities for
permutation and sign, as in [Parity §4][pa]. The program uses
floating point to propose potentials, then takes exact
hundredths as potentials and rounds each scaled vertex weight
$2^{16}w$ up with an integer power check. It checks all cases
using integers with these upper weights and subtracts $16 V$
from the log of the resulting count. All log inequalities used
for acceptance have rational brackets from integer powers.

As in [Parity §3][pa], multiply these weights over full chunks
on every vertex of a valid box. The potential differences
telescope. Accounting for the last partial chunk costs a
bounded factor. Thus the product over all vertices and chunks
is $2^{a q+O(1)}$ on a valid box. On revealing the next chunk
of the origins and directions from the low bits upwards, each
vertex tests a unit affine copy of its own $w$. Indeed lifting
$b$ low bits by $2^b y$ shifts the current state by
$3^{q'} y$, for $q'$ earlier odd steps. The vertex carries,
schedule index and forced zeros are already fixed by the
previous bits. The box Hölder inequality of [Boxes §3][bo]
therefore bounds the sum over new digits by the geometric mean
of the homogeneous counts in (5), which are invariant under
the affine changes. Iterating and allowing all digits in a
final partial chunk gives
$$
             \log B_{r,s}(A)
                 \le G(b_*+a/\gamma)-a q+O(1)
                 =b_*G+o(G).
$$
Substituting the table and the singleton costs yields
$P_7(A)/G\le .49640+o(1)$ and
$P_{19}(A)/G\le .49175+o(1)$. Use (4) with sufficiently
small fixed $\eta$ to conclude (1) for these primes.

## 6. Reduction of moduli and entropy

For 3 use [Parity §1][pa], with exponent .4995. Every
admissible modulus has at least one of the divisors treated so
far. Use its projected schedule. For the different fixed choices
of $L$ it suffices to take a common larger length and restrict
to the needed prefix.

For any $o(H)$ bad positions first record their locations using
$o(H)$ bits. For the bounded divisors $3,4,7,19,25$ the actual
residues there also cost $o(H)$ bits. For the remaining cases
project to a prime from the first two rows of §2. Freeze only
the actual gap values on transitions meeting an exceptional
position. For (1) the total of all gaps is $O(H)$, so this
costs $o(H)$ bits by weak compositions. For the elementary
version only complete gaps among the first $l$ shortcut
steps matter, with total at most $l$. In (3) apply the same
excursion argument separately on each remaining consecutive
piece. This gives only $o(H)$ additional end losses overall
($o(l)$ for the elementary version). Frozen transitions do
not add choices, and using the original upper budget for all
the remaining transitions in (3) is valid. In the application
where $q$ has order $H$ or $l$, its change by a negligible
fraction costs only $o(H)$ or $o(l)$ in that bound.
This proves the error version with the stated slack.

For the entropy assertion take a uniform cyclic start.
If $k\ge M^{1/2-o(1)}$, the largest probability of an
$(H+1)$-letter residue word is at most $M^{-.0001+o(1)}$,
since the starts are distinct. Its block entropy is therefore
at least $(.0001-o(1))\log M$. By stationarity and
subadditivity the entropy per letter at every fixed block
length has lower limit at least $.0001\gamma/L$.
Passing to a stationary limit on the fixed finite alphabet
and taking the infimum over block lengths proves (2).

## 7. Large primes recover almost all the gap entropy

The following estimate uses no strip hypothesis. On any
$q$-step interval of total exponent at most $Cq$ with
fixed $C$, for a prescribed residue word modulo a prime
$p>3$ we have, as $q\to\infty$ at fixed $p$,
$$
   \limsup \frac1q\log\#\{\text{compatible gap lists}\}
               \ll_C \frac{\log\log p}{\log p}.                  \tag{6}
$$
Indeed each complete zero-to-zero excursion in §2 has total
$G\ge(\log p)/4$, since its positive numerator is at most
$d3^{d-1}2^G\le 2^{4G}$. Hence $Z\le1+4Cq/\log p$.
Also $J\ge\log(p+1)$ since $p\mid2^J-1$. There are at most
$$
           \binom{q+\lfloor Cq/J\rfloor}{q}
                \binom{Z+\lfloor Cq\rfloor}{Z}
$$
choices by counting extra strides separately on known and
unknown dates. The binomial bound proves (6).

Consequently in any joint stationary limit of the gaps and
states modulo a fixed prime $p>3$ along a subpower strip of
primitive cycles, if $\delta=\liminf\log k/\log M$, then
$$
       h(x\bmod p)\ge h(g)-O(\log\log p/\log p),\qquad
       h(g)\ge\gamma\delta .                                    \tag{7}
$$
Here $h$ denotes entropy per odd date. To see this directly,
a gap block of length $q=\lceil\log_3 M\rceil$ has total
$\gamma q+o(q)$ uniformly. It determines the start modulo
two raised to that total and hence up to $2^{o(q)}$ choices.
Its entropy is at least $\log k-o(q)$. Apply subadditivity
as in §6. Entropy at each fixed block length passes to the
limit even on the countable gap alphabet: the means are bounded
by a fixed constant, so the mass at values $>K$ is $O(1/K)$
and the entropy lost by grouping that tail into one letter
is $O((1+\log K)/K)$ by comparison with a geometric law.
The same holds per letter for a block by the chain rule.

For the first inequality in (7), one can use a version of (6)
without a deterministic upper bound. For a block of $q$ steps
in the limiting process, also send the total $G$ of its gaps.
The expectation of $G$ is $O(q)$, so this costs $O(\log(q+1))$
bits by geometric comparison. In the preceding binomial bound
use $G$ in place of $Cq$ and $Z\le1+4G/\log p$. Apply
$\log\binom{a+b}a\le (a+b)H_2(a/(a+b))$ and Jensen,
where $H_2$ is binary entropy. The right side is increasing
and jointly concave in the two nonnegative arguments.
This bounds the conditional entropy of the gap block given
its $q+1$ residues by
$O(q\log\log p/\log p)+o_p(q)$, proving (7).

Finally $\delta$ is bounded below by a positive absolute
constant without the exponent-two conjecture. By the
two-logarithm bound used in [TritMass §3][tm] we have
$|2^n/3^k-1|\gg k^{-C_1}$ for the lap total $n=O(k)$,
with an absolute $C_1$. Yet the ordinary recurrence gives
$0<\log(2^n/3^k)\ll k/M$. This gives the required lower
bound on $\delta$ and proves positivity in (7) for all
sufficiently large fixed primes. This argument does not
give (2) for every small modulus without the additional
irrationality input.

[ad]: ../exclude-cycles/Adjacent.md
[pa]: ../exclude-cycles/Parity.md
[tm]: ../exclude-cycles/TritMass.md
[bo]: ../escape-dec29/Boxes.md
[ru]: ../escape-dec29/Runs.md
[cu]: ../escape-dec29/Cubes.md
