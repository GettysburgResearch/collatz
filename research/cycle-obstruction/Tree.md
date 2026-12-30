# A positive moment at fixed biases below zero drift

**Explore · PROPOSED.** The local exclusion in
[Drift](Drift.md) yields much more than summable relative
increments. Organize a word inside its fiber by a tree in
which a long block usually determines its final half.
This upgrades the logarithmic moment conclusion to a
**positive power moment**, uniformly on the open interval
of that result.

## 1. Result

Use the notation of [Drift §1](Drift.md). For each fixed
odd multiplier $a\ge3$ there are constants $\beta>0$ and
$\delta_0>0$ such that
$$
 \boxed{\displaystyle
         \sup_{|p-\alpha|\le\delta_0}
                  \mathbb E_p M_\infty^\beta<\infty .}            \tag{1}
$$
Here $\alpha=1/\log_2 a$. In the same range,
$$
 \boxed{\displaystyle
        \Pr_p(M_\infty>M_n)\ll\exp(-c\log^\lambda n),}            \tag{2}
$$
where $\lambda=2$, or $\lambda=2+1/9$ for $a=3$ with the
additional inputs of Drift §5. Thus the last date of any
change in multiplicity has all positive moments at these
fixed biases.

Indeed once (1) is proved, combine with the relative estimate
in Drift (2). On $M_\infty\le\exp(\xi\log^\lambda n)$, any
change after $n$ gives $1-M_n/M_\infty\ge\exp(-\xi\log^\lambda n)$.
Take $\xi$ small enough, and use (1) on the complementary event.

## 2. What the local exclusion says for a block

Fix $p$ in the interval of Drift with its uniform constants.
We need the following property of an iid length-$2^j$ block.
There is a bad set $\mathcal B_j$ of probability at most
$$
                         \exp(-c_1j^\lambda)                    \tag{3}
$$
for all sufficiently large $j$. Whenever two words in the same
full fiber of any length have identical letters after the block,
and neither of their blocks lies in $\mathcal B_j$, they have
identical letters throughout **the final half of the block**.

To see this, call a block bad if some prefix within it, starting
at its left edge and having length $m>2^{j-1}$, fails the good
word condition of Drift §3 at that length. Summing over $m$
gives (3). If two such blocks differ in the final half, truncate
the full words just after their last mismatch. They are still
siblings by cancellation of a common suffix. The two block
prefixes of length $m$ up to this cut need not have equal grades.
But for their respective grades $q,q'$ and numerators $B,B'$
they satisfy
$$
                        B'\equiv B\pmod{a^{\min(q,q')}} .
$$
Indeed the full numerators of the truncated words agree modulo
the common full grade power of $a$. Earlier contributions are
multiples of the two block grade powers, and the common
binary factor is a unit. This gives Drift (10) with
$e=U=0$, $V_0=1$. The last mismatch implies Drift (12), since
at each cut of equal remaining grades the suffix numerators
differ by the first differing bit argument there. The claim
of Drift §3 excludes the two good prefixes, as required.

## 3. The tree of a word

Use length $n=2^d$ and a large fixed bottom level $J$.
Take $d>J$. At a visited block of length $2^j$, $j>J$,
perform the following deterministic operation.

* For a bad block, visit the right half and then the left half.
* For a good block, visit only the left half.

Start at the whole word and stop each branch at length $2^J$.
This gives a finite ordered tree $\mathcal T$, whose internal
nodes have either one or two children. Let $k_j$ be the count
of two-child nodes of size $2^j$ and $K=\sum_j k_j$.
There are exactly $K+1$ leaves by counting edges.

Given the full fiber and the tree, the letters in the leaves
determine the word uniquely. In the indicated traversal,
every block is entered with the whole suffix to its right
known. At a one-child node, among members of the fiber agreeing
with this suffix and having a good current block, the entire
right half is fixed by §2. At a two-child node recover the
right half recursively first. In either case the left half
is entered with its suffix known. This proves uniqueness by
induction and shows that the number of words in a fiber with
this tree is at most
$$
                          2^{\,2^J(K+1)}.                       \tag{4}
$$

## 4. A uniform exponential tail for the description cost

Put an auxiliary probability $\pi$ on trees of this depth.
At each visited node with $j>J$, give it two children with
probability $j^{-2}$ and one child otherwise, independently.
Take $J\ge2$. We have
$$
    -\log\pi(\mathcal T)\le C\left(1+\sum_{j>J} k_j\log j\right).
                                                                    \tag{5}
$$
Indeed the two-child costs are $2\log j$ each. At each level
there are at most $K+1$ nodes, and the sum of one-child costs
over the levels on a single path is bounded by
$\sum_{j\ge2}-\log(1-j^{-2})<\infty$. Put
$Z=\sum_{j>J} k_j\log j$.

For a prescribed tree its two-child nodes of any one size
are specified disjoint blocks that must be bad. Under the iid
law (3) therefore gives
$$
   \Pr_p(\mathcal T)\le\exp(-c_1\max_{j>J} j^\lambda k_j).
$$
There is no independence claim across different sizes.
Nevertheless
$$
 Z\le \left(\sum_{j>J}\frac{\log j}{j^\lambda}\right)
                           \max_{j>J}j^\lambda k_j .
$$
Because $\lambda>1$, take $J$ so large that
$\Pr_p(\mathcal T)\le\exp(-(C+2)Z)$ for the constant in (5).
Consequently $\Pr_p(\mathcal T)\le e^C e^{-2Z}\pi(\mathcal T)$,
and
$$
                           \mathbb E_p e^Z\le e^C.              \tag{6}
$$
All bounds are uniform in the depth.

## 5. Passing from descriptions to multiplicities

Define
$$
       L(\mathcal T)=-\log\pi(\mathcal T)
                          +(\log 2)\,2^J(K+1).
$$
By (5), $L\le C_J(1+Z)$, so (6) gives a uniform exponential
tail for $L$. Within each fiber the sum over words of
$\exp(-L(\mathcal T))$ is at most one, by (4) and the tree
probabilities summing to one. Thus in a fiber of size $>e^t$
the proportion of words with $L\le t/2$ is at most $e^{-t/2}$.
The iid tape is uniform within every fiber, giving
$$
       \Pr_p(\log M_n>t)\le
                 \Pr_p(L>t/2)+e^{-t/2}\ll e^{-c_2t}.
$$
This holds at the dyadic lengths, which suffice by monotonicity.
Integrating with a sufficiently small $\beta>0$ proves (1).

**Generality.** This deduction requires only the local property
in §2, uniform sampling within fibers and monotone extension.
In particular any $\lambda>1$ in (3) suffices. The proof
does not determine the largest admissible moment exponent
at any fixed subcritical bias, and gives no deterministic
convergence theorem.
