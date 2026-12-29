# Matching entropy on individual sources and nested integer ancestors

**Explore · PROPOSED.** This combines the upper bound of
[Ergodic](Ergodic.md) with the dictionary construction of
[OptimalSupply](OptimalSupply.md) and [Blocks](Blocks.md).
It also gives nested ordinary ancestors at the limiting
shortcut coefficient in [Coefficient](Coefficient.md).

## 1. The statement

Fix an ergodic stationary law $\mu$ of positive gaps, of finite
mean $a$ and entropy rate $h$ in natural units. From a prescribed
$y\in\mathbb Z_3^\times$ consider the space of infinite legal
inverse paths. Give two different paths distance
$$
                2^{-S_j}
$$
when they agree for exactly the first $j$ gaps of total $S_j$.
This is an ultrametric. Let $E_y(\mu)$ be the paths on which
$S_n/n\to a$ and the frequency of each finite gap pattern tends
to its probability under $\mu$.

Then for **every** $y$,
$$
                  \dim_H E_y(\mu)=
                   \frac{(h-\log3)_+}{a\log2}.                   \tag{1}
$$
We use dimension zero for the empty set. If $h\ge\log3$ the set
is nonempty at every $y$, including at equality. Below $\log3$
we make no such existence claim.

## 2. Upper bound

Enumerate the finite gap patterns. At depth $n$ test means and
empirical frequencies of a finite initial list with a tolerance
$\epsilon$. Counts can be formed within a word or with cyclic
wrap, since the difference is negligible for each fixed pattern.
For every $\delta>0$, as soon as the list is sufficiently long
and $\epsilon$ sufficiently small, the number of accepted legal
words is at most
$$
                    \exp(n((h-\log3)_++\delta))
$$
for all sufficiently large $n$, uniformly over the supplied
source. Otherwise take increasing lists, shrinking tolerance
and increasing witness lengths. The empirical laws in
[Ergodic §2](Ergodic.md) for these accepted words have bounded
mean and converge to $\mu$, contradicting (4) there.

Every generic path eventually passes the fixed tests. Cover the
set passing them for all $n\ge n_0$ by its depth-$n$ cylinders,
each of diameter at most $2^{-(a-\epsilon)n}$. First let $n$
increase then take the countable union over $n_0$. This yields
the upper bound in (1) by taking $\delta,\epsilon\downarrow0$.

## 3. Supplying typical words

For $h>\log3$ and any fixed finite list and tolerance $\epsilon>0$,
every supplied source admits at least
$$
                      \exp(n(h-\log3-\epsilon))                  \tag{2}
$$
accepted legal words of each sufficiently large length $n$.
Here is the change to [OptimalSupply](OptimalSupply.md).

Choose a long length $b$. By the ergodic theorem and
Shannon–McMillan–Breiman, with probability tending to one the
mean, pattern frequencies and information per gap of a random
$b$-word are close to $a$, the prescribed frequencies and $h$.
Thus there are at least $\exp(b(h-\eta))$ such words for any
sufficiently small fixed $\eta>0$ and sufficiently large $b$,
using initial tolerances smaller than $\eta$. Retain just one
total by pigeonholing among $O_a(b)$ possibilities. This gives
a dictionary of size $M\ge\exp(b(h-2\eta))>3^b$. Use this
dictionary in Blocks.

The conditional probability formula [OptimalSupply (2)](OptimalSupply.md)
uses only uniform dictionary words and the block length and total.
Thus the good-source test (3) there works with $h-O(\eta)$ in
place of the geometric entropy. The entry gap and return in
§§3–4 of that note cost only a negligible fraction of the gaps
and their sum, and the failed-cell fraction is arbitrarily small
by [Returns (3)](Returns.md). Every successful round is a
concatenation of typical dictionary words between those two
boundary letters. Pattern frequencies over the whole output
are close to their targets. The loss from length-$r$ patterns
crossing dictionary boundaries is at most $(r-1)/b$ plus the
boundary and failed-round fractions. Choose all intermediate
tolerances small enough compared with $\epsilon$ and then the
lengths sufficiently large in the order of OptimalSupply.
The same entropy estimate proves (2).

At $h=\log3$ the required dictionary inequality can be made
strict by a short extra portion. After choosing the words of
length $b$ as above, append **all** words of $l=\lfloor\rho b\rfloor$
gaps of total $2l$. Their cardinality has log
$l\log4+o(l)$. Take $\rho>0$ small for the desired tolerance,
then $\eta$ small compared with $\rho(\log4-\log3)$.
The new dictionary has fixed length $b+l$, fixed total and
size strictly greater than $3^{b+l}$. The changes of mean and
tested frequencies are $O_a(\rho)+o(1)$ for the fixed list.
Use the same construction to obtain at least one accepted
legal word for every supplied source at every large length.

## 4. Infinite paths

Increase the list and decrease the tolerance to zero along
stages $j$. At each stage use a length $n_j$ large enough for
the supply just proved and tending to infinity. Every source
has a finite nonempty selection of that length of cardinality
at least $\exp(n_j(h-\log3-o(1)))$. Concatenate independently
at each node by choosing uniformly among its selected words,
using the same lengths everywhere. Repeat each stage long
enough that before stage $j+1$ the total number of completed
gaps is at least $j n_{j+1}$. Then both partial words and their
total costs are negligible in the running averages. Boundary
losses in each fixed pattern frequency vanish since $n_j\to\infty$.
Every resulting ray is in $E_y(\mu)$.

At every depth $n$ its cylinder has probability at most
$\exp(-n(h-\log3-o(1)))$ by multiplying over the completed
words. The bound is uniform over this construction, as is
$S_n/n\to a$. A ball of radius $2^{-t}$ restricts the path to
the prefix through the first $S_j\ge t$. Hence for every
$d<(h-\log3)/(a\log2)$ the mass of sufficiently small balls
of radius $r$ is at most $r^d$. The mass distribution principle
proves the lower bound, with nonemptiness also at equality
$h=\log3$.

## 5. Ordinary ancestors of a fixed integer

Take $y$ a positive odd integer prime to three. First follow one
unit inverse to $z_0$ outside the forward orbit of $y$ as in
[Coefficient §2](Coefficient.md). Use the result above at $z_0$.
In particular, at the entropy threshold take the iid geometric
law of mean $a_*$, so $h=\log3$. There is a single infinite
legal path of **positive odd integers** $z_i=I_{g_i}z_{i-1}$
with all its limiting gap frequencies, including all finite
patterns, equal to those of that iid law.

There can be no repetition on this path. A repetition would make
the repeating vertex periodic and its forward image $z_0$
periodic as well, putting $z_0$ on the orbit of $y$.
Thus $z_n\to\infty$. In the identity
$$
 \log(z_n/z_0)= S_n\log2-n\log3+
       \sum_{i=1}^n\log(1-2^{-g_i}/z_{i-1})
$$
the last average tends to zero by Cesàro. The first visit to $y$
uses exactly $S_n+O(1)$ shortcuts with the constant accounting
for the first added inverse letter. Consequently
$$
   \frac{\tau_y(z_n)}{\log z_n}\longrightarrow
                   \frac{1}{\log2-\theta_*\log3}.
$$
Under the unshortened clock the limit is
$(a_*+1)/(a_*\log2-\log3)$. This is a limiting ratio on nested
ancestors. The positive count exponents in every octave from
Coefficient apply with strict interior parameters.

The same argument works with any of the laws in §3, giving
shortcut ratio $a/(a\log2-\log3)$. These are existence results.
They give no upper bound on all inverse rays through $y$.
