# A mixed-place control for all competing rows

**Explore · PROPOSED control, REFUTED as an obstruction using just
these local data.** In [Branches](Branches.md) a fixed escaping
positive integer would force summability of the normalized
competing inverse rows over an entire simple forward path. Here we
test whether the trit calculation and binary branch choices alone
exclude that phenomenon. We extend the all-one example of
[PR 223, Real scaled conformal component][model] and its terminating
lifts, together with the all-clock comparison of
[PR 223, Mixed gain rays][gain]. The estimates here address the
critical first powers of the gains, at which total mass over
all competing lengths need not be finite. We give proofs using
[Branches §§1–2](Branches.md), taking only its elementary exponent.

## 1. The test

Take a pair $u=(u_2,u_3)\in\mathbb Z_2^\times\times\mathbb Z_3$.
Apply the odd return $S(v)=(3v+1)/2^g$ on both coordinates,
using the exact binary choice $g=v_2(3\xi+1)$ with $\xi$ denoting
the first coordinate of v. Only inputs where the choice is
finite are used. Inverse gaps h must be positive and integral
on the ternary coordinate under $I_h(v)=(2^h v-1)/3$.
The binary inverse gives an odd input with that exact gap.

Write $y_i=S^i u$, $g_i=g(y_{i-1})$ for $i\ge1$,
$a_i=3/2^{g_i}$ and $L_i=\prod_{j=1}^i a_j$.
Use the unrestricted inverse sums $h_r$ of Branches §4, defined
on ternary coordinates by the same series, zero at negative r.
For simplicity suppress projection to the second coordinate in
these sums. Put
$$
  b_0(r)=h_r(u),\qquad
  b_i(r)=\frac{h_r(y_i)-a_i h_{r-1}(y_{i-1})}{L_i}
               \quad(i\ge1),\qquad
  V_i(d)=h_{i+d}(y_i)/L_i .
$$
Thus $b_i$ sums the relative weights of competing words, excluding
those beginning with the previous gap, and
$V_i(d)-V_{i-1}(d)=b_i(i+d)$ with $V_{-1}=0$.

Fix **any** periodic list of positive gaps with mean
$1\le v<\gamma=\log_2 3$. There is a pair with the following
properties.

* The binary gaps have the given periodic tail. The path of pairs
  is simple and $L_i\asymp (3/2^v)^i$.
* For **every** $p>0$,
  $$
       \sum_{i,r\ge0}|b_i(r)-b_i(r-1)|^p
               +\sum_{i\ge0}\big(\sup_{r\ge0} b_i(r)\big)^p
                                                          <\infty. \tag{1}
  $$
  The $V_i$ converge uniformly on $\mathbb Z$ to a bounded
  function V with $V(-\infty)=0$, $V(+\infty)>0$. The
  differences $V(d)-V(d-1)$ belong to every $\ell^p$, $p>0$.
* At each $y_i$ **every** legal inverse word has weight at most
  $L_i$. Here the weight is $3^r2^{-s}$ at r gaps of total s.
  Even counting arbitrary forward and reverse shortcut budgets,
  no comparison beats the native gain.
* Every finite table of forward gaps, trit residues, inverse
  sums and gain comparisons at fixed finite depths is realized
  exactly by an ordinary positive start that reaches one.

The same conclusions other than the all-clock maximum hold with
the binary coordinate having that period from the start, for
almost every ternary unit.
These pairs are not ordinary starts. The last assertion in the
list permits a change of start with the finite observation.
For example, the periods can use only gaps one and two, with
mean arbitrarily close to $\gamma$ from below. The control is
therefore not confined to maximal growth.

## 2. Two estimates for the inverse sums

First, for $Z$ distributed according to Haar probability on
$\mathbb Z_3$ and every B,
$$
        \mathbb E |h_{r+1}(Z)-h_r(Z)|\ll_B(1+r)^{-B}.           \tag{2}
$$
This is the Haar part of [PR 266, Representatives §5][rep].
To verify directly, cut any word at the first minimum of
$s_j-\beta j$ including zero, at a fixed
$\gamma<\beta<2$. At cut j the prefix satisfies
strict minimality at j, and the remaining suffix is a cone word
in [Branches (5)](Branches.md) starting at the decoded address.
When comparing $r+1$ and r use the signed difference of the cone
rows there for $j\le r/2$, bounded uniformly by every inverse
power of $1+r$. Each prefix of length j has Haar mean weight
$2^{-s_j}$ since legality selects one class modulo $3^j$.
Hence the total mean of the retained prefix weights at j is
bounded by the probability that j independent geometric gaps
of fair parameter have total $\le\beta j$, exponentially small
in j by an exponential moment. This bounds also the entire
cost of $j>r/2$ by the bounded cone rows, including the
new last cut. This proves (2). The estimates for cone rows on
trit inputs hold since the finite rows are periodic and can be
checked on positive odd lifts.

Second, let the prescribed gap list have period l and total s
in a period. There is a periodic **negative rational** orbit
$q_i$ realizing the list, with all denominators dividing the
positive integer $D=3^l-2^s$ coprime to six. Indeed the formal
composition of the l odd maps is $(3^l x+B)/2^s$ with B positive
odd. Use $q_0=-B/D$ and its cyclic rotations to obtain the
orbit. Each cyclic starting value is the unique fixed point
of its rotated word, so applying one formal step gives the
next one. All $Dq_i$ are odd, proving the exact gaps. Also
$q_i\le-1$, since all inverse maps send $(-\infty,-1]$ into
itself and a whole period of inverse maps is a contraction.
Every $Dq_i$ is a ternary unit by the odd recurrence.

At any cyclic position i, read $q_{i-1}$ and $a_i$ cyclically.
Then
$$
   c_{i,r}=h_r(q_i)-a_i h_{r-1}(q_{i-1}),\qquad
                   0\le c_{i,r}\ll_{\rm period}1+r.             \tag{3}
$$
For $r=0$ the value is one. For positive r the difference counts
inverse paths leading to the first visit to the cycle, arriving
at $q_i$. Indeed any earlier cycle visit would give the excluded
last forward gap, since a vertex on a periodic orbit has just
one predecessor on that orbit. Every legal inverse has negative
value of magnitude at least one with denominator dividing D,
and distinct words give different starts by determinism.

Multiply the negative states by D. The raw shortcut rule on
these negative integers is $x\mapsto(3^b x+Db)/2$ with
$b=x\bmod 2$. The elementary simple-path packing bound of
Branches §1 still holds. The parity bijection uses that D is odd,
and in (4) of that note the additive intercept bound is multiplied
by D. Working on signed intervals, the image interval count
and the induction are unchanged for this fixed D. All states
on the paths in question remain negative because between the
odd states the intermediate values are multiples of the next one.

The first-hit paths are simple up to their odd endpoint. Thus
the product of $1-D/(3m)$ over scaled odd source magnitudes
$m\ge D$ on any such path is bounded below by a positive constant
depending only on the period, by the reciprocal packing bound.
The weight of a path from scaled magnitude x is consequently
$O_{\rm period}(1/x)$. For total cost at most $16r$ the same
formula gives $x\ll_{\rm period}2^{16r}$, giving $O_{\rm period}(1+r)$
on summation. The remaining totals cost at most
$3^r\Pr(s_r>16r)$ for fair geometric gaps, exponentially small
as in [Predecessors §3](Predecessors.md). This proves (3).

## 3. The random trit parameter

Start at $u=(q_0,Z)$ with Z Haar on the ternary integers. Then
the prescribed binary gaps hold from the start and the trit
coordinate at i is
$$
                Y_i=q_i+L_i(Z-q_0).
$$
For $Z\ne q_0$ the states are distinct. Indeed equality requires
equal rational binary coordinates, after which unequal $L_i$
at the two dates is forced by their distinct three-adic orders.
At $i\ge1$ and $0\le r\le i$ the numerator of $b_i(r)$ equals
$c_{i,r}$ because $Y_i\equiv q_i\pmod{3^i}$.
This costs only polynomial growth in i before division by
the exponentially growing $L_i$.

For $r=i+t$, $t\ge0$, split each competing word after i
inverse gaps. The retained prefixes w and their weights $A_w$
are fixed, with $\sum_w A_w=c_{i,i}$, taking $c_{0,0}=1$. The address after such a
prefix is $Y_{i,w}=I_w(Y_i)$, where the affine inverse is
applied in the specified order. It is Haar since its linear
coefficient on Z is a power of two. The exact formula is
$$
                L_i b_i(i+t)=\sum_w A_w h_t(Y_{i,w}) .
$$
This includes $i=0$ with the empty prefix. From (2),
$$
       \mathbb E |b_i(i+t+1)-b_i(i+t)|
                    \ll_B L_i^{-1}(1+i)(1+t)^{-B}.
$$
No independence of the addresses is needed. For any fixed
$0<p<1$ use Jensen and take $Bp>1$. Together with the terms
through $r=i$ this gives finite expectation of the first sum
in (1). The second follows by telescoping and subadditivity.
Work simultaneously for a sequence $p\downarrow0$ to obtain
(1) for every positive p almost surely.

The increments of $V_i$ now give uniform convergence, and the
sum bound gives the claimed $\ell^p$ variation of the limit by
the same calculation as [Branches §5](Branches.md).
Each row has a finite right limit by (1), and all rows vanish
sufficiently far to the left. The right limit of V is positive
because the row at $i=1$ has a positive lower bound at all large
depths by the unrestricted cone lower bound on units. This
also applies when Z is divisible by three.

## 4. Attaining the all-clock maximum

For almost every choice above there is a legal word of largest
relative gain over **all** i and all inverse lengths, including
zero. To see this, first remove as many retraced previous gaps
as possible, reducing i and preserving relative gain. Among the
remaining words a gain at least one is possible at only finitely
many i by (1). At each fixed i the address $Y_i$ is Haar in
one class modulo $3^i$. When $L_i\ge1$ the probability that
any length-r legal
word has gain at least one relative to $L_i$ is bounded by
$$
   3^i3^{-r}\#\{g_1,\ldots,g_r\ge1:\ s_r\le\gamma r\}
       \le 3^i3^{-r}2^{\gamma r H_2(1/\gamma)} .
$$
Indeed the count is $\binom{\lfloor\gamma r\rfloor}{r}$
by summing the composition counts. The exponent in r is
strictly negative after the factor $3^{-r}$. At the finitely many
i with $L_i<1$, use $s_r\le\gamma r-\log_2 L_i$ instead.
The count changes by at most a fixed factor for each such i,
by comparing binomial coefficients. Borel–Cantelli
and then a countable intersection over i suffice. Each bounded
length has only finitely many such words. The empty word at zero
supplies relative gain one.

Choose a maximizing word w at index i with relative gain M, and
restart the forward path at the pair obtained by applying its
inverses to $y_i$. The new path follows this finite prefix to
$y_i$, then the old tail. It is simple since a repetition would
force periodicity on the old tail. At old date $k\ge i$ the
new forward gain equals $M L_k$, so no inverse word beats it.
At a date before reaching $y_i$, any improved comparison would
give one at $y_i$ by first retracing the rest of the prefix.
This proves the assertion at all odd dates. For raw shortcuts
extend a partial forward gap to its odd end and retrace the
added halvings before using a proposed reverse path. Any
trailing doublings of the reverse path can then be dropped
to increase its gain. This reduces to the odd assertion.

The shifted tail keeps (1), the uniform convergence and the
limits by a fixed rescaling and index shift. At each new initial
site the numerator of the unrestricted inverse row has summable
p-th powers of its differences almost surely, by (2) and Jensen.
Indeed that site's trit coordinate is an affine function of Z
with nonzero linear coefficient. Restricted to the clopen
legality condition its law has bounded density relative to Haar,
for each fixed choice of i and w. Take the intersection for
all countably many such choices before selecting the maximizer.
The excluded term in $b_j$ uses just another such row with
a shifted index, so (1) holds for the new initial segment too.

## 5. Finite terminating realizations

For a prescribed number n of initial gaps and trit precision k
use the terminal move of [PR 223's construction][model]. Choose
a large E with
$$
          2^E\equiv 3Y_n+1\pmod{3^{n+k+1}} .
$$
This is possible since two generates the units. The exponent
is even and can be made arbitrarily large. The positive odd
integer $(2^E-1)/3$ reaches 1 on the next odd return and has
the required residue $Y_n$ modulo $3^{n+k}$. Apply the n
inverse gaps in reverse chronological order. They are legal
on the trit coordinates, and integral inverses of positive odd
integers are positive odd. This gives the prescribed n gaps
and starting residue Z modulo $3^k$.
If restarting at w, take n beyond the chosen i and k large
enough to absorb the finite loss of trits in the inverse
prefix. Applying those same legal inverses gives positive odd
starts reaching the constructed path and hence one. Increasing
n and k meets every fixed finite specification in §1.

Thus even very strong summability at the trit tests can coexist
with all finite ordinary approximations reaching one. A lower
argument contradicting [Branches (6)](Branches.md) would need
the single positive start at every scale, or a different property
absent from the control above.

[model]: https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/REAL_SCALED_CONFORMAL_COMPONENT.md
[gain]: https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/MIXED_GAIN_RAYS.md
[rep]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-escape/Representatives.md
