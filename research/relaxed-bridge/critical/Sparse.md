# A sharp threshold for sparse changes to ordinary Collatz labels

**Explore · PROPOSED, source-qualified.** We combine the strict record
estimates of [PR 251][flux], the inverse-square tail of [PR 237][tail]
and the translated comparison of [PR 248][renew]. The proofs below
inherit their analytic dependencies. The estimates address an
arbitrary deterministic set of targets. They do not resolve ordinary
Collatz.

[flux]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/OCTAVES.md
[tail]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAIL.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e5d031bddf0421be739c2875e351c571cb2/research/complexity-20261220/flip_audit/RENEWAL.md

## 1. Result

Use $T(2v)=v,\ T(2v+1)=3v+2$, on the positive integers. Write
$I_k=[2^k,2^{k+1})\cap\mathbb N$. Fix a set $E$ of positive
integers and let $F_E(x)$ be the **first member** of $E$ on the
trajectory from $x$, including $x$ itself, with a separate value
$\partial$ for a miss. No bound on the time is imposed. Put
$$
                  a_k=2^{-k}|E\cap I_k|.
$$

**Upper theorem.** If $\sum_k\sqrt{a_k}<\infty$, the law of
$F_E(X)$ converges **in total variation** for $X$ uniform on
$[1,N]$ as $N\to\infty$. In particular any bounded function
$f$ satisfying $f(x)=f(Tx)$ off $E$ has a natural mean.

**Converse for any prescribed quotas.** Given any sequence
$0\le b_k\le1$, even with no monotonicity, total variation
convergence holds for **every** $E$ with $a_k\le b_k$ if and
only if
$$
                         \sum_k\sqrt{b_k}<\infty .                 \tag{1}
$$
In the divergent case we can choose such an $E$ whose first hit
tends to infinity in probability, with miss probability tending to
zero. There is even a binary
coloring of its first-hit outcomes with **no natural mean**.
The resulting binary function can change on a shortcut only
at $E$. This is a worst-case threshold over the sets allowed by
the quotas. Divergence for one given set need not prevent a limit.

For example, the condition
$$
       \sum_{x\in E}\frac{(\log(2x))^{1+\epsilon}}x<\infty
                    \quad\text{for some }\epsilon>0              \tag{2}
$$
suffices by Cauchy–Schwarz. At exponent one there are
counterexamples. Take $b_k=(k\log k)^{-2}$ for $k\ge3$ and zero
otherwise. Then $\sum k b_k<\infty$ but (1) fails.

For earlier quantitative results on changes on power-sparse sets
see [PR 264, Landing §3][land] and its references to SparsePassage
and SharpPassage. Here the quotas can decay arbitrarily irregularly.
The upper bound concerns a first encounter before passing a floor.
It does not bound how high one of the finitely many states below
that floor may subsequently travel.

[land]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/excursions/Landing.md

## 2. Incoming records

Let $Q_t$ count odd departures in the first $t$ steps. A record
is the initial date or a strict upper record of
$D_t=11t-20Q_t$. Call the state there a record value.
For an input uniform on $I_n$ and $y>2$ write $p_n(y)$ for
the probability of a record at $y$. We use
$$
 \begin{split}
    p_n(y)&\ll 1/y,\\
    p_n(y)&\gg 1/y\qquad(3\nmid y,\ n-\log_2 y\ge C).
 \end{split}                                                      \tag{3}
$$

Here is why the last-record calculation in [Octaves §§1–2][oct]
applies to **any** such $y$. Every nonempty suffix up to this
record has odd fraction below $11/20$. All earlier states exceed
two, and the state $s$ steps earlier is at least
$y\kappa^{-s}$ with $\kappa=(10/3)^{11/20}/2<1$. Thus $y$
can occur at a record only once. The event of this record at date
$t$ and count $q$ has precisely the probability in Octaves (4)
by its incoming measure definition. Terminality is used there
to identify the event with a *last* record and plays no role
in evaluating the integral. Summing gives the upper estimate
and $p_n(y)=H(y)/\log(2/\sqrt3)+o(1/y)$ uniformly as
$n-\log_2 y\to\infty$. Now use $H(y)\asymp 1/y$ on units from
[PR 251, Flux §1][flux]. The upper bound in (3) also holds up to
a constant factor for uniform input on any interval of length
comparable with its positive left endpoint, by octave domination.

## 3. An upper bound uniform in the size of the launch

For $K$ large let $\tau$ be the first date below $2^K$, possibly
infinite. For a uniform launch on any octave we claim
$$
      \Pr\{\exists t<\tau:T^t X\in E\}
            \ll 2^{-cK}+\sum_{k\ge K}\sqrt{a_k}.                \tag{4}
$$
At a hit cut the path at the most recent record, say at $y\in I_h$,
$h\ge K$. The remaining word $w$ has at least $11/20$ odd
fraction in every nonempty prefix. Call such a word a root,
including the empty word. If its length is at least
$\lfloor h/16\rfloor$, then $y$ lies in a set of size
$O(2^h e^{-c'h})$ by the parity bijection through that date
and a binomial tail. By (3), summing over these record values
costs $O(2^{-cK})$.

For a shorter root of length $t$ with $q$ odd bits, write
$x=T^t y=A_w y+B_w$, where $A_w=3^q/2^t$ and
$0\le B_w\le (3/2)^t$. Since $x\ge y/2^t$ and $x\in I_k$,
we have $k\ge 15h/16-1$, $t\le k/8$, and $1/y\le 2A_w/x$.
For a fixed $x,w$ the predecessor is unique and integrality
requires one residue class for $x$ modulo $3^q$.
By (3) the cost for $x$ is at most
$$
                C x^{-1} S_{\lfloor k/8\rfloor}(x),\qquad
 S_j(z)=\sum_{\substack{w\ {\rm root}\\q(w)\le j}}
                  A_w{\bf1}_{w\ {\rm legal\ at}\ z}.
$$
Under Haar probability on the ternary integers,
$\Pr(S_j>u)\ll u^{-2}$ uniformly in $j$ by [Tail (1),(4)][tail]
and $S_j=1$ on multiples of three. Since $3^{\lfloor k/8\rfloor}
\le 2^k$, uniform $x\in I_k$ gives at most twice this tail by
counting full and partial periods. Thus the average of $S_j$
restricted to $E\cap I_k$, with denominator $2^k$, is
$O(\sqrt{a_k})$ by integrating $\min(a_k,C/u^2)$. This proves
(4). An arbitrary uniform interval $[1,N]$ obeys the same bound
up to a constant by extending its last octave.

For the first-hit conclusion replace $F_E(x)$ by the following
label. At a launch below the floor keep $F_E(x)$, even when
this first visit occurs much later. At a larger launch return
the same label as at its first drop below the floor, using
$\partial$ if no drop occurs. This finite-valued label is
invariant above the floor, hence has a limiting law by
[Renewal (2)][renew] or the short proof in [Mean](Mean.md).


A discrepancy requires the event in (4). Completeness in total
variation and (1) give the claim. For bounded $f$ invariant off
$E$, on the miss set it is constant along each forward path.
Extend those values to a globally invariant $g$ by taking this
value whenever the trajectory eventually enters the miss set,
and zero otherwise. Then $f-g$ vanishes on misses and equals
$(f-g)(F_E(x))$ on hits. The conclusion follows by the
first-hit law and the ordinary mean for $g$.

## 4. Quotas that admit disappearing mass

Suppose now that $\sum_i\sqrt{b_i}=\infty$. Discard small $i$
and those with $b_i<i^{-4}$. Fix an absolute large $C_0$.
For each remaining index put
$$
      r_i=\left\lceil\log_2(C_0/\sqrt{b_i})\right\rceil,\qquad
      k=i-r_i,\qquad R_k=2^{r_i}.
$$
If more than one $i$ gives the same $k$, retain only the smallest
$i$. Indeed $\sqrt{b_i}\asymp C_0 2^{k-i}$, so the total weight
at each $k$ is at most a constant times the weight retained.
The selected indices $k$ thus have
$$
        \sum_k R_k^{-1}=\infty,\qquad C_0\le R_k\ll k^2.         \tag{5}
$$

At an initial value $x\in J_k=[2^k,(9/8)2^k)$ consider the next
$m_k=\lceil C_1\log k\rceil$ parity bits, with a sufficiently large
absolute $C_1$. Declare a success at the **first** time $t\le m_k$
with
$$
       A_t=3^{Q_t}/2^t\ \ge R_k
$$
provided $D_s\le0$ for $1\le s\le t$. Write $\mathcal W_k$ for
these successful prefixes. They form a prefix-free family.

Under fair independent bits,
$$
             \sum_{w\in\mathcal W_k}2^{-|w|}\asymp 1/R_k.         \tag{6}
$$
Indeed under independent bits with odd probability $3/4$ the
probability of each word is multiplied by $A_t\in[R_k,3R_k/2)$.
Under this new law $D_s$ has negative drift with a positive
probability of never becoming positive. Force a large fixed
number of initial odd steps, then use the exponential Markov
bound with a small positive parameter on subsequent score
increments and sum over dates. Also $\log A_s$ has positive
drift, so $A_{m_k}\ge R_k$ with probability tending to one by
(5) and a binomial tail. This proves (6).

At the crossing the endpoint $y=A_t x+B_t$ lies in $I_i$ since
$2^i=R_k 2^k$, $(3/2)(9/8)<2$, and $B_t\le (3/2)^{m_k}$.
Include in $E\cap I_i$ the union of the legal residue classes
for all $w\in\mathcal W_k$, intersected with $I_i$. Include
nothing in unassigned octaves. Since $3^{m_k}<2^i$ for large $k$,
$$
  2^{-i}|E\cap I_i|
      \le 2\sum_{w\in\mathcal W_k}3^{-q(w)}
      = 2\sum_{w\in\mathcal W_k}2^{-|w|}/A_w
      \le 2/R_k^2\le b_i.
$$
The upper estimate here uses the tilted probability at most one.

## 5. Many opportunities on one orbit

Fix any finite set $L$ of selected, sufficiently large $k$ and put
$S=\sum_{k\in L}1/R_k$. For a uniform launch on $I_n$ with $n$
sufficiently above $\max L$, count by $Z$ the records at a value
$x\in J_k$, $k\in L$, for which the succeeding bits achieve the
success in §4. Then
$$
                  \mathbb E Z\asymp S,\qquad
                  \mathbb E Z^2\ll S+S^2.                       \tag{7}
$$

For the first moment use (3). Each prefix gives exactly one
dyadic class for $x$, and an absolute positive proportion of
that class in $J_k$ is prime to three, since
$m_k=O(\log k)$. This gives both estimates by (6).

For ordered pairs, fix the earlier record's $k$ and a prefix
$w\in\mathcal W_k$. By the upper bound in (3), summing over its
possible $x$ costs at most a constant times $2^{-|w|}$ times
the expected number of later successes for **uniform** $x\in J_k$
with this prefix. Every later record must be a strict record
relative to this $x$, as we now take the clock starting there.
None can occur through the end of $w$. We claim the expected
number of later successful records is $O(1+S)$, uniformly in $w$.

### Up to date $\lfloor k/2\rfloor$

The first $k-3$ bits on $J_k$ are independent fair bits by the
parity bijection, hence remain so after the prescribed prefix
on all remaining positions through that length. For
$s\le\lfloor k/2\rfloor$ the state is $A_s x+B_s$, where
$$
        0\le B_s/(A_s x)\le 2^s/x
$$
by expanding the affine correction. Thus its possible octave $l$
satisfies $|l-k-\log_2 A_s|\le2$ and $k/2-2\le l\le2k$.
This list is known from the first $s$ bits even though the exact
octave need not be. For each such $l\in L$ a success has conditional
probability at most $1/R_l$ using the future bits only and dropping
the location test. These bits are available since
$s+m_l\le k-3$. Between successive strict records, $A_s$
decreases by a factor at most $3^{11/20}/2<1$ per elapsed step.
Thus each possible $l$ is charged at most a fixed number of times
along the entire path. Summing conditional bounds costs $O(S)$.

### After date $\lfloor k/2\rfloor$

Set $u=|w|$, $t=\lfloor k/4\rfloor$ and $v=\lfloor k/2\rfloor$.
After $w$ the state is uniform on a single residue class modulo
$3^{q(w)}$ inside the interval $A_w J_k+B_w$, whose length is
$H\asymp R_k 2^k$. This is exact by the parity bijection and
the affine step between consecutive members. Let $Y$ be uniform
on **all integers** in that interval. By [Renewal §7, translated
comparison][renew], the laws of $T^t x$ and $T^{t-u}Y$ differ
in total variation by $O_B(k^{-B})$ for every fixed $B$.
Indeed $q(w)=O(\log k)$ and $t-u>(\log_2 H)/8$ for large $k$.

Count only records after date $v$, now relative to date $t$,
retaining the full success test. This dominates the number sought,
depends just on the state at $t$, and is bounded by $O(k)$
deterministically on either support. In fact at date $t$ the
state has $O(k)$ bits, and records above two decrease geometrically.
The change in expectation under the comparison is thus $O(k^{-2})$.

For the process started at $Y$, with probability $1-O(e^{-ck})$
the score at $v-u$ exceeds every score through $t-u$. Indeed each
difference is a sum over at least $k/4-O(1)$ bits of positive mean,
and the law through $v-u$ differs from the fair tape by
$O(2^{v-u}/H)$ by complete periods. A union bound proves the
assertion. On this event all records after $v$ relative to $t$
are records from $Y$ itself. Their expected number with success
is bounded by $O(S)$ by the upper first-moment argument, since
the interval for $Y$ has length comparable with its left endpoint.
On the exceptional event use the deterministic $O(k)$ bound.
This proves the claim. Summing over $w,k$ using (6) gives (7).


## 6. The first hit escapes in probability

The preceding second moment already disproves tightness for the
constructed set. In fact the hit probability above any fixed
threshold tends to **one**. We give the argument, since an
independence assumption at successive record values would be
unjustified.

Let $B$ be the event of **no** successful record at a fixed
finite list of selected indices. Its probability on $[1,N]$
has a limit $\delta$. Indeed its indicator $f$ satisfies
$f(x)=f(Tx)$ for $x\in I_h$ sufficiently large except possibly
when $D_{\lfloor h/2\rfloor}\le0$. All the specified records must
occur later by size, and a positive score by then ensures that
omitting the initial comparison to time zero cannot change their
record status. The exceptional fraction is exponentially small by
fair bits. Apply the upper theorem of §3, already proved. Hence
the same limit holds on any interval of diverging left endpoint
and comparable length.

At each sufficiently high selected $k$ we claim for $n$ sufficiently
above $k$ that
$$
 \Pr_{I_n}(B\text{ and success at a record in }J_k)
                         \gg \delta/R_k .                         \tag{8}
$$
Assume $\delta>0$. The number of records in $J_k$ is absolutely
bounded by geometric contraction.
Use (3) from below and sum over $x\in J_k$ prime to three with
each prefix $w\in\mathcal W_k$. For a record at $x$, no earlier
record can be on the fixed lower list. All future records are
exactly those relative to this new start.

For uniform $x$ in each such prefix and either nonzero class
modulo three, $B$ has probability $\delta+o(1)$ as $k$ increases,
uniformly in these choices for the fixed list. To see this,
repeat the comparison after $v$ in §5, now on the progression
of modulus $3^{q(w)+1}$ after $w$. No state on the fixed list
can occur through $v$ by size. For the actual conditioned launch,
with probability $1-o(1)$ the score at $v$ exceeds every score
through $t$. This follows already on $J_k$ with exponentially
small exceptional fraction, since $v\le k-3$ and the bits are fair.
Conditioning costs only a polynomial in $k$ since $|w|=O(\log k)$.
The same comparison of scores holds for $Y$ as shown in §5.
Thus on both sides, outside a vanishing error, $B$ is the same
bounded test of the state at the comparison date, using records
relative to that date. The fresh interval has limiting probability
$\delta$. Summing the resulting lower bound over the prefixes
using (6) gives (8).

Choose a new finite list $L$ entirely above this cutoff with
$1\le S\le2$. By (7), (8) and Cauchy–Schwarz, the limiting
probability of $B$ and at least one new success is at least
$c\delta^2$ for an absolute $c>0$. Indeed
$\mathbb E[{\bf1}_B Z]\gg \delta S$ and $\mathbb E Z^2\ll1$.
The limit here exists by taking the difference of two finite-list
avoidance probabilities. Iteration drives the avoidance probability
to zero, starting beyond any given index.

Every state before a successful record is larger than its value
$x$, and the next $m_k$ steps stay above $2^{k-m_k}$, including
the hit forced by the crossing. Thus for every fixed $M$
$$
      \lim_{N\to\infty}
         \Pr_{[1,N]}(F_E(X)\in E\cap[M,\infty))=1.               \tag{9}
$$
This rules out convergence in total variation. For a single bad
coloring choose successively larger $N_j$ with probability above
$9/10$ for first hits beyond the previous cutoff. Choose the next
cutoff to include all finite hit values from these $N_j$ inputs.
Color the new interval with alternating colors as $j$ increases.
The binary label of the first hit, with either value on a miss,
has no mean. This proves (1).

## 7. A consequence for moving thresholds on ordinary excursions

Take any $R_k\ge 2$. Mark a record $x\in I_k$ when, before the
next record and within $\lceil C_1\log(k+2)\rceil$ steps,
the multiplier from it reaches at least $R_k$. No assumption
is made that there is a next record. If $\sum 1/R_k<\infty$,
the probability of any such mark above $2^K$ tends uniformly
to zero as $K\to\infty$ for initial-interval samples. If the sum
diverges, then for **each fixed** $K$ that probability tends to
one as the sample size tends to infinity.

For the upper statement use (3) and count starting parity
prefixes as in (6). For the lower statement discard $R_k>k^2$,
use the same tilted-word proof with the real threshold $R_k$,
and apply §§5–6 directly, with no need to construct $E$.
The result allows the thresholds to depend arbitrarily on
the octave. For related Poisson and maximum results with
clock-based normalization and slope minima, see [PR 237,
Ascents][asc]. This conclusion does not concern the future
excursions of one prescribed positive start.

[asc]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/ASCENTS.md

Run [check_sparse.py](check_sparse.py) with assertions enabled
to replay small crossing trees, legal residue classes, the
tilted probability bound and exact counts on $J_{18}$ for six
thresholds. It also checks strict record contraction on 28,581
records above two. It does not test the limiting law.
