# Removing the unreviewed mixing input at the native horizon

**PROPOSED.** This is a second transfer argument for [Count (1)](COUNT.md).
It uses [Early](EARLY.md) with polynomially many cells, the local
alignment estimates and a classical effective bound for two real
logarithms. The small **linear extension** mentioned at the end of
Count still requires its additional cited input.

## 1. Heights and late arrivals

For $|a|,|b|\le 2n$ not both zero,
$|a\log 3-b\log 2|\gg n^{-C}$ for an effective absolute $C$ by
[Matveev's theorem][mat] on the two fixed rational numbers, using
unique factorization. This suffices for every score comparison in
Count §1–2, including distinct slopes in (2) there. More explicitly,
when both launches are large and both paths are positive,
$R\le 2n$ on each. A smaller launch with a strictly smaller multiplier
cannot reach the same endpoint since the relative gap dominates
$O(n2^{-0.8n})$. For positivity of a growing path use the log correction
through each prefix bounded by $O(n2^{-0.8n})$ and the gap from zero.

Fix $B=\lceil C_0\log_2 n\rceil$, with $C_0$ a sufficiently large
absolute constant as in Count §2. To count starts below $2^n$
staying above or at half launch through $N=n+B$, use the $N$-letter
word and prescribe its first $B$ leading **binary input** bits zero.
Except for launches below $2^{0.8N}$ all prefix scores are at least
$-2$ by the log correction. Under $P$, requiring this lower barrier
is a product of orientation restrictions given the record in Early because
only the score inside a mixed pair can vary. The terminal score $s$ is
visible. Convert mass to counts by $2^{HN}\rho^s$ with $\rho^s$
bounded on this event. By Early (1) with $k=B,K=0$ and by Walk (1),
the count is
$$
 \ll 2^{0.8N}+2^{HN-B}
       \left(\sum_{s\ge-2}\rho^s(3+s)L_N + N^{-3}\right)
 \ll 2^{-(1-H)B}M_n
$$
on the unit score grid. This supplies the half-height input.

## 2. Limit the trits the initial test needs

Take $L=\lfloor n/10\rfloor$. In $E_L$ use only comparisons with
target date $i$, incoming date $l$, count difference $b'=q(v)-q(w_i)$
satisfying
$$
 \begin{array}{ll}
 l\le i: & b'\le0,\\
 l>i:    & l-i\le B,\quad b'\le B .
 \end{array}                                                     \tag{1}
$$
Call this pass event $E'_L$. It needs at most $B$ trits of $X$ because
the target endpoint $F_{w_i}(X)$ is known modulo $3^{q(w_i)+B}$.
Restricting to positive rivals is harmless by trimming. In the
second line if trimming makes the word shorter than or equal to the
target and the count remains too large, trim through the remaining
excess and remove any negative prefixes.

For actual launches this choice suffices in Count §3. Indeed (3) there
gives exactly these count constraints at the full endpoint. When the
matching tail is removed at fusion the clock difference and count
difference do not change. The proof for arrivals detected only by the
terminal test uses no trits.

Under independent Haar input the cost of replacing $E_L$ by $E'_L$
under the unconditioned product word measure is $O(n^{-4})$ on
positive words, increasing $C_0$ if necessary. For shorter clocks
trim through excess ones. For the longer clock $i+e$, $b'\ge pe$,
use the fixed-$v$ count of Entry §4 (no fusion requirement in (7)
there). The cost at each $i,e,b'$ is at most
$$
             (1+i) 2^{-(1-H)e}(\rho/3)^{b'-pe}.
$$
If $e>B$ use the first exponential, and if $b'>B$ with $e\le B$
use $b'-pe>(1-p)B$. Summing over at most $O(n^3)$ triples proves
the estimate. Converting probabilities on positive words to counts
loses at most $2^{Hn}$, within the error budget.

## 3. Localize the remaining comparisons

We approximate $E'_L$ on positive target words by a test that works
for **every** trit label outside one exceptional set of words of
$P$ mass $O(n^{-5})$. This qualification avoids assuming trit
independence when discarding the exceptions. Put
$G=\lceil C_1\log n\rceil$, $J=\lceil(\log n)^8\rceil$.

For a shorter or equal rival cut at $t=i-l\ge0$ and use the first
fusion date $j$ as in Entry §3. Retain only $g\le G$ and $j\le J$.
Summing Entry (3) over $O(1+j)$ possible translations in its (4)
and the exponents $g\ge\sigma(w_t)$ discards the other cases at
cost $O(n^{-5})$ for $C_1$ sufficiently large, even after all choices
of cut and date. For the retained test at $t$ use $h=\sigma(w_t)$,
and try $h\le g\le\min(G,q(w_t))$. As in Entry (4) the congruence
for $c$ needs only the last $g$ ones before $t$ and their positions,
since all earlier terms of $D(w_t)$ vanish modulo $3^g$.
The first-fusion recursion on the next $j\le J$ letters, with
$t+j\le L$, decides the comparison. Check positivity of the rival
prefix, and require $g>h$ or $g=h$ with larger intercept. Equality
forces $t=0$ and the larger intercept is $c>0$. Conversely a match
detected by this test gives an eligible better arrival right there,
since the fusion identity and the congruence give a ternary start.

For a longer arrival in (1), the initial unmatched incoming block has
length at most $B$, $|g|\le B$ and the list of translations has
polynomial size as in Count §3. A first fusion later than $J$ is
negligible by the signed proof of Entry §2. To spell out the constants,
for $j>J$ the initial exponent and log magnitude are $O(\log n)$,
which is $O(j^{1/8})$. The mismatch bound loses $\exp(O(j^{1/8}))$
against $\exp(-c j^{1/4})$ and the agreement-run proof is unchanged.
This still beats all inverse powers. Thus on this side it suffices to
inspect comparisons with target date at most $J$, incoming date at
most $J+B$, retaining the original deadlines and restrictions (1).
Only the first $J$ target letters and $B$ trits are needed.

## 4. Choose a band the test can leave hidden

Choose a fixed number $r$, for instance 100, of pairwise separated
exponent intervals $[a_i,b_i]\subset(1/5,4/5)$ of positive length
in increasing order. Put $A_i=\lceil n^{a_i}\rceil$,
$D_i=\lfloor n^{b_i}\rfloor$. On the padded interval
$[A_i/2,2D_i]$, require all even-date scores to exceed $G+3$ and
the padding $[D_i+2,2D_i-2]$ to contain at least $G$ ones, rounding
inwards to even cuts. Use the first passing interval. These decisions
depend only on even-date counts and are visible under each of the
possible records, since the hidden pairs start at even positions.
The padding failure has exponentially small cost in $D_i$.

On positive words the chance under $P$ that each of the $r$ intervals
has a low even-date score is $O(n^{-5})$. For a specified sequence
of low dates $l_i$, apply Walk (1) to each successive segment with
heights at both ends bounded by $G+3$. Sum over the unit-grid heights.
For large $n$ the preceding date is at most half the next date by
the exponent gaps. Hence the union bound is at most
$$
              \prod_{i=1}^r O((1+G)^3 A_i^{-1/2})=O(n^{-5}).
$$
This estimate uses the whole positive path, with no conditioning on
a previously chosen random band.

Inside a passing padded interval every cut height exceeds $G$ away
from the rounded endpoints, including at odd dates by bounded
increments. Thus no retained shorter-clock test starts there. Earlier
cuts before the padding cannot reach the hidden band $[A_i,D_i]$
in $J$ steps. For later cuts after the padding the last $g\le G$ ones
are visible, by the right padding. Boundary rounding can be handled
by taking the first and last even cuts as included in the tested
range, with $J+4<A_i/2$. All needed counts are also visible. The
longer-clock test is earlier than the band. The terminal test uses
the last $L$ letters and the total count, both visible. Therefore,
apart from positivity, the truncated tests are functions only of
the record and the $B$ trits. Positivity itself factors by pair.

For each possible selected band apply Early (1) with $K=B,k=0$,
including the band selection in the visible event. The trit labels
accepted for any record form a subset, so summing the maximum error
over that subset costs at most the factor $3^B$ already present in
Early (1). Multiply by the visible $\rho^s\le1$ on positive words
and sum over the fixed number of bands. The exceptional sets cost
$O(2^{Hn}n^{-5})$ for either actual or independent trits.
Thus $E'_L$ together with the terminal test has the same count up to
$O(2^{Hn}n^{-4})$ as the independent model with the original $E_L$.

This proves the required replacement in Count §4 for the **joint
test**, without asserting it for an arbitrary observer of both linear
end blocks. Together with §1 and the clock reduction in Count §2–3,
it yields the proposed native estimate with effective constants in
principle. No practical numerical threshold is supplied.

[mat]: https://doi.org/10.1070/IM2000v064n06ABEH000314
