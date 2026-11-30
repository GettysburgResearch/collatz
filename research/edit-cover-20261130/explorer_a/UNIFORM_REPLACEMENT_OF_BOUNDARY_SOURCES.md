# Which ordinary boundary sources can replace one another?

**PROPOSED written classification.** Use the positive integer shortcut map and let \(L_b\) be the finite forward parity labels of backwards paths rooted at \(b\); all lengths are permitted. For a finite **nonempty** set \(Y\) of positive ordinary integers, put
\[
 R(b,Y)=\sup_{u\in L_b}\ \min_{c\in Y}\operatorname{dist}(u,L_c).
\]
This is the worst additive edit cost needed to replace the boundary source \(b\) by one of the retained sources when an arbitrary exact inverse prefix is prepended. A unit below means a positive integer prime to three.

## Exact retention

\[
 R(b,Y)=0 \quad\Longleftrightarrow\quad b\in Y\ \text{ or }\ 3\mid b.   \tag{1}
\]
If \(3\mid b\), every inverse edge from its cone is an even doubling, whence \(L_b=0^*\subseteq L_c\) for every \(c\). If \(b\) is a unit, iterate the elementary inverse blocks of length at most four in [the suffix-source construction](OPTIMAL_SUFFIX_SOURCES_AND_FIXED_WIDTH_FAILURE.md) to get words in \(L_b\) of arbitrarily large grade. If a grade-\(a\) word also belongs to \(L_c\), the endpoint difference is divisible by \(3^a\). When \(b\notin Y\), take \(a>\max_{c\in Y}v_3(b-c)\), proving (1).

In particular, given a suffix \(w\) at its exact distance \(d\), a prefix \(u\) satisfies \(D(uw)=d\) precisely when it belongs to \(\bigcup_{b\in A(w)}L_b\). To see necessity, cut any optimum alignment at its last vertex before reading the first native bit of \(w\), assigning any boundary comparison-only columns consistently. The suffix costs at least \(d\), so the prefix is exact. The converse is concatenation. Thus a sufficient smallest list for all zero-additional-cost continuations consists of **every unit in \(A(w)\)** whenever some unit exists, or one arbitrary source if all are multiples of three. Every indicated unit is individually necessary by (1) applied to the finite remaining set. This concerns continuations that preserve the current minimum; other budget layers can still affect later optima.

## Bounded additive replacement

For a unit \(b\), a unit inverse ray is an infinite sequence \(b=b_0,b_1,\ldots\) of positive units with \(T(b_{j+1})=b_j\). It may repeat on an ordinary cycle. Then
\[
 R(b,Y)<\infty
 \quad\Longleftrightarrow\quad
 \begin{cases}
 \text{some forward iterate of }b\text{ belongs to }Y,\quad\text{or}\\
 \text{every unit inverse ray from }b\text{ visits }Y.
 \end{cases}                                                          \tag{2}
\]
If the left side is infinite, one unit inverse ray with bounded gaps between odd bits supplies words \(u_N\in L_b\) of every length for which \(\min_{c\in Y}\operatorname{dist}(u_N,L_c)\gg_{b,Y}\ln N-O_{b,Y}(1)\).

If \(T^h b=c\in Y\), append these \(h\) steps to any word in \(L_b\). If instead every unit ray meets \(Y\), the finitely branching tree of unit paths avoiding \(Y\) has bounded depth by König's lemma. Let \(H\) be an upper bound on the number of steps before any unit path either terminates or hits \(Y\) or takes its first nonunit step. For any finite inverse path at \(b\), if it reaches \(c\in Y\) by step \(H\), trim the corresponding final \(\le H\) forward letters. If it stays short, delete the whole word. If it enters a nonunit before that bound, every further reverse step is an even doubling; the forward word has at most \(H\) ones and is within \(H\) substitutions of an all-zero word accepted at every retained target. This gives finite replacement cost in all cases. If \(b\in Y\) use (1) directly.

For the converse assume \(b\) never visits \(Y\), and there is a unit ray avoiding \(Y\). If \(b\) is periodic, choose its own inverse cycle indefinitely. It stays in the units (a cycle containing a multiple of three would consist entirely of backward doublings and cannot be positive periodic). It contains at least one odd step and avoids \(Y\). If \(b\) is nonperiodic, each \(c\in Y\) has at most one finite forward date leading to \(b\). Follow the avoiding ray past all such dates, then use the length-at-most-four unit inverse blocks forever. No later change can meet a member of \(Y\). The resulting ray has some fixed bound \(G\) on the number of consecutive zero bits plus one. None of its states can reach any \(c\in Y\): such a visit would have to occur along its already-traversed forward path to \(b\), or on the later forward orbit of \(b\).

Now compare the length-\(N\) native inverse word to any path ending in \(c\in Y\). No aligned meeting can occur. Read backward from \(b,c\). Each native matching block of \(L\) letters contains at least \(\lfloor L/G\rfloor\) odd steps, whose power of three divides the nonzero difference at the near end. After \(j\) columns the maximum absolute height is at most \(2^j\max(b,c)\). Hence the next matching block consumes at most \(G(1+\log_3(2^j\max(b,c)))\) columns. The cumulative column count across a block plus an edit satisfies \(j'\le(1+G\log_3 2)j+C_{b,c,G}\). Summing over at most \(s+1\) blocks gives the logarithmic lower bound at edit cost \(s\), uniformly over finite \(Y\).

For known standard-basin roots \(b\) and \(Y\), (2) gives a finite decision. Their actual first-hit paths determine all forward comparisons. After the periodic roots 1 and 2 are handled as above, explore the finite unit inverse tree avoiding \(Y\) to one more step than the largest date at which a member of \(Y\) visits the nonperiodic \(b\) (use zero if the set is empty). Survival of a branch at that depth gives the infinite-regret construction; extinction gives the bounded cut and its finite height cap.

## One retained source

For a unit \(b\), let \(j\) be the least nonnegative integer such that \(2^j b\bmod9\in\{2,8\}\). The six unit residue classes give \(j\le3\). Up to and including \(2^j b\), the unit inverse tree has a single initial chain
\[
                             b,2b,\ldots,2^j b.
\]
Every unit has an even unit predecessor. It has a second, odd unit predecessor exactly in the two displayed classes modulo nine. Thus, for a single target \(c\) and unit \(b\),
\[
 R(b,\{c\})<\infty\quad\Longleftrightarrow\quad
 b\text{ reaches }c\ \text{or}\ c\in\{b,2b,\ldots,2^j b\}.               \tag{3}
\]
For nonperiodic \(b\), at the first two-unit split the two subtrees are disjoint. An outside \(c\) cannot be on both, and the other child admits an infinite unit continuation. For periodic \(b\) that does not reach \(c\), its own reverse cycle avoids \(c\). If \(c=2^k b\) is on the chain, trimming up to \(k\) terminal letters suffices on the chain; an earlier exit into a nonunit gives an all-zero prefix with just one exceptional odd bit. The replacement cost is at most \(k\), with cost zero when \(k=0\).

These statements supply uniform exact and bounded-cost pruning tests. They provide no claim that a growing collection of optimal-source sets along one fixed positive native trajectory will repeatedly admit an uncharged continuation.

## Exact cost and a finite local decision at every threshold

The preceding classification sharpens to a formula for the value. For every positive unit \(b\) and finite nonempty \(Y\), define \(h\) as the least nonnegative forward clock from \(b\) into \(Y\), and \(H\) as the supremum of the first encounter times of \(Y\) along all infinite **unit** inverse rays from \(b\). An unvisited target has encounter time infinity. Then
\[
                           R(b,Y)=\min(h,H).                            \tag{4}
\]
Consequently \(R(b,Y)>s\), for an integer \(s\ge0\), has a finite decision. The forward path must avoid \(Y\) through clock \(s\), and there must be at least one unit inverse path avoiding \(Y\) through clock \(s\). The latter test only explores the finite unit tree to depth \(s\), since each unit path extends forever by doubling. Neither test needs the later fate of any integer.

For the upper bound, appending the forward path gives cost at most \(h\) when finite. If \(H<\infty\), every unit path must encounter \(Y\) by depth \(H\) should it remain in the units through then. On such an encounter trim the corresponding terminal letters. A word too short can instead be deleted entirely. A path exiting to a multiple of three before visiting \(Y\) must do so by depth \(H\); all later inverse steps are even, so the word has at most \(H\) odd letters and can be changed to an all-zero word at that cost.

Here is the raywise fact proving the lower bound. Fix a unit inverse ray \(z_0=b,z_{-1},z_{-2},\ldots\) with bounded gaps between odd letters and extend it forward by \(z_t=T^t b\) for \(t\ge0\). Let \(u_N\) label the path from \(z_{-N}\) to \(b\), and put \(h_*=\min\{|t|:t\in\mathbb Z,\ z_t\in Y\}\), taking infinity if necessary. Then
\[
     \lim_{N\to\infty}\min_{c\in Y}\operatorname{dist}(u_N,L_c)=h_* .   \tag{5}
\]
If \(h_*\) is finite, the distances **equal** \(h_*\) at every sufficiently large depth. Trim or append at a closest encounter for the upper bound. For the lower bound, if an alignment meets at a native state indexed by \(t\in[-N,0]\), denote the remaining comparison length by \(\ell\) and its endpoint by \(c\in Y\). Determinism gives \(z_{t+\ell}=c\). The difference in remaining lengths already costs at least \(|t+\ell|\ge h_*\). Without a meeting, a bounded-cost alignment has bounded depth by the earlier reverse congruence argument. This proves (5), including the infinite case.

To deduce (4), fix an integer \(s<\min(h,H)\). Follow any unit path avoiding \(Y\) through depth \(s\), then continue on a fixed bounded-gap unit ray using the legal blocks of length at most four. There is no encounter with \(Y\) at any two-sided index \(|t|\le s\), so (5) supplies a finite word requiring more than \(s\) edits. The initial \(s\) steps can have long zero runs, which does not affect boundedness for the resulting one ray.

A uniform witness-length bound is available even with that initial unrestricted segment. Put \(M=\max(\{b\}\cup Y)\), \(A=1+4\log_3 2\), and \(B=s+5+4\log_3 M\). A native matched block of length \(L\) contains at least \(\lfloor\max(0,L-s)/4\rfloor\) odd letters. In a nonmeeting comparison read backward from the two terminals, the maximum height after \(j\) alignment columns is at most \(2^j M\). The matched block and the following edit, if present, therefore give \(j'\le Aj+B\). An alignment of cost at most \(s\) has at most \(s+1\) blocks, empty blocks permitted, so its native depth is at most
\[
                          B\frac{A^{s+1}-1}{A-1}.                       \tag{6}
\]
The explicit ray constructed above thus certifies \(R(b,Y)>s\) at every native depth above (6).

For a singleton \(Y=\{c\}\), let \(k\) be the index of \(c\) on the mandatory unit trunk \(b,2b,\ldots,2^j b\) of (3), with \(k=\infty\) if absent. Formula (4) gives
\[
                             R(b,\{c\})=\min(h,k).                      \tag{7}
\]
If \(c\) is on the trunk, all unit rays first meet it at precisely \(k\). For nonperiodic \(b\) and \(c\) off the trunk, one of the two disjoint unit subtrees at the initial split avoids \(c\) forever. For periodic \(b\), its own inverse cycle avoids an off-cycle \(c\); if \(c\) is on that cycle but off the trunk, leave the cycle by the off-cycle unit child at the split. No ancestor of that off-cycle child can lie on the cycle. This verifies (7) in all cases.

In particular \(R(b,\{1\})=\tau(b)\), the exact first shortcut clock at 1 (possibly infinite), for every positive ternary unit \(b\). If \(b>1\), 1 is absent from the increasing mandatory trunk. A single bounded-gap ray attains the limiting value: for \(b\notin\{1,2\}\) no inverse state can equal 1, and at \(b=2\) start with its reverse edge to 4. The two-sided time distance is then exactly \(\tau(b)\). When \(3\mid b\) the directed cost is zero by (1), even if the forward hitting time is unknown. This worst-case equality concerns directed languages with a fixed *terminal*; its finite input words have changing positive *starting* integers. It supplies an exact pruning test but does not prove finiteness of the hitting time.
