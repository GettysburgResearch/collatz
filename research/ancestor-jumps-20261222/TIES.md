# The first equal-score collision of positive words

**PROPOSED finite theorem with exhaustive integer replay.** This check
is independent of asymptotic mixing and the infinite-history argument.
It concerns the distinction between score and intercept in
[PR 248, Sharp §1][sharp].

For the shortcut map let a word be positive if $3^{q_i}>2^i$
at every positive prefix length $i$, with $q_i$ its number of ones.
At length $n$ with $q$ ones at positions $i_1<\cdots<i_q$ starting
from zero, its final state is $(3^q x+D)/2^n$ where
$D=\sum_{k=1}^q 2^{i_k}3^{q-k}$.

Two distinct positive words of the same score $q-n\log_3 2$ first
admit a common endpoint at **length 34**. There are exactly five
unordered pairs of words there. Each pair has count 22 and launch
difference 4. The table gives one ordinary realization per pair.
The last column asks if their score is maximal among all histories
of length at most 34 on the full common ternary cylinder.

| Smaller launch | Larger launch | Common state at 34 | Maximal score |
|---:|---:|---:|:---:|
| 7435082747 | 7435082751 | 13581056558 | yes |
| 5348744187 | 5348744191 | 9770112830 | no |
| 15257926651 | 15257926655 | 27870404645 | yes |
| 11843133435 | 11843133439 | 21632881628 | no |
| 15231450875 | 15231450879 | 27822043514 | no |

At the two maximal pairs, a test looking only for strictly higher
score through this deadline misses a genuinely smaller launch.
Both trajectories stay above their respective launches and first
coincide synchronously at 34. There is no assertion that the smaller
member avoids competitors at later clocks.

## Exhaustion

Equality of scores forces the same length and count by irrationality.
Endpoint cylinders agree exactly when $D_v-D_u=c3^q$ for some integer
$c$, which can be taken positive by ordering the pair. A zero difference
would give identical words by the binary valuation at their first
different position. The two launches then differ by $c$. Conversely
taking the positive binary lift for $v$ and adding $c$ realizes both
words, since the affine congruence for a word specifies its unique
binary class. Equivalently recover each parity by reducing the
numerator modulo two and peeling that step. Appending common ones
preserves positivity and any collision. Thus it suffices to check
length 34 and verify that none of its collisions has a common final bit.

Positive words at this length start with 11, so $4\mid c$. Each
contribution to $D/3^q$ is at most $1/3$ by positivity of preceding
prefixes. Hence $c\le n/3$. Also $D_u\ge3^q-2^q$ by placing the ones
first. The larger intercept must satisfy
$$
                        D_v\ge (1+c)3^q-2^q.
$$
At fixed $q$ with $3^q>2^n$, the $k$th one of $v$ (one-based $k$)
has zero-based position at most
$$
       t_k=\min(\lfloor\log_2 3^{k-1}\rfloor,\ n-q+k-1).
$$
This is the positive prefix inequality just before the one, plus room
for the remaining ones. Conversely these constraints and the final
count ensure positivity, since the height decreases between ones.
Compute the budget $\sum_k 2^{t_k}3^{q-k}-((1+c)3^q-2^q)$ and charge
$(2^{t_k}-2^{i_k})3^{q-k}$ when choosing each position. All charges
are nonnegative. Enumerating increasing positions within budget leaves
362, 162 and 1 candidates for $q=22,23,24$ respectively, all at $c=4$.
No other case survives. Decode $D_v-c3^q$ by its low bit, subtracting
the next power of three when odd and halving each time. Check the
count, positivity and zero remainder. This leaves the five pairs above.

For the last column reverse all words from the common endpoint, using
$2y$ and, when integral, $(2y-1)/3$. A higher score with more than $q$
ones would already have a higher-score suffix with exactly $q$ ones
and length less than $n$. Consequently at most $q$ trits are needed.
At reverse length $l$ and count $a$, if $n-l\le q-a$ the remaining
ones cannot give a strict improvement, even at consecutive odd steps.
A multiple of three allows only doublings thereafter. These two cuts
justify the bounded reverse search. If a better word has a negative
prefix, removing that prefix improves it further.

Run [check_ties.py](check_ties.py) in this directory with Python 3.11+
using `python -B check_ties.py`. It also replays the two signs of
the matching translation and each actual forward orbit. The short
exhaustion in [check_jumps.py](check_jumps.py) alone never reaches
a tie of this kind.

[sharp]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/SHARP.md
