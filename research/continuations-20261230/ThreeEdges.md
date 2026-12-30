# A long extra cycle from three rearranged odd outputs

**Proposed argument for review.** This strengthens the controls in [Roots](Roots.md). The unmodified Collatz conjecture remains open. The construction uses the interpolation method of [Weaver, §8](https://rstation.ai/problems/collatz/papers/178), the density certificate in [Roots, §6](Roots.md) and an additional comparison at equal gain.

## Statement

Given any lower bound $M$ for edited inputs and any clock bound $B$, there are three odd integers
$$
                   M<s<q<a<4q/3
$$
and $t>B$ such that permuting just these three values of the ordinary shortcut $T$ by
$$
       F(s)=Tq,\qquad F(q)=Ta,\qquad F(a)=Ts
$$
and keeping $F=T$ elsewhere has the following properties.

* All even steps, strict growth at every odd input, the bijection from odd inputs to positive integers congruent to 2 modulo 3, and every vertex indegree are preserved. The maps agree pointwise modulo $3\cdot2^t$. The first $t+1$ parity bits agree for **every** start.
* Every original cycle stays in place. Exactly one extra cycle appears, of length $t+1$ and minimum $q$.
* The set of positive integers with no smaller visitor is pointwise unchanged. For $H$ the first meeting with a smaller orbit, and $j=H_T(q)\le t+1$, the only possible differences are

| launch | $s$ | $q$ | $a$ |
|---|---:|---:|---:|
| $H_T$ | $1$ | $j$ | $t+1$ |
| $H_F$ | $j$ | $\infty$ | $1$ |

* In particular for **every** $X\ge a$ and **every** clock $n\le t$, the counts of starts up to $X$ surviving beyond $n$ are exactly equal, even partitioned by their first $t+1$ parity bits. After that the survival count increases by one. The limiting full record law of Roots §2 is unchanged.
* Subject to the positive lower density and separation inputs of the companion logic argument, the actual basin of 1 for $F$ defines arithmetic and shatters finite grids. In particular those logical properties coexist with all the preceding comparisons.

The construction shows why preserving these statistics at arbitrary prescribed finite precision leaves a gap. The distinction is the exact integer odd rule. The map $F$ depends on the chosen precision.

## 1. Forcing a long least arrival in a narrow range

For a ternary argument $v$ let $G(v)$ be the supremum of gains $3^r/2^n$ over all legal inverse words, including the empty word. Write $\pi$ for ternary Haar probability. By [Roots, §7](Roots.md), the maximum is attained almost surely. The elementary estimate
$$
               \pi(G>L)\le L^{-2}\quad(L\ge1)
$$
follows by summing the cylinder masses $3^{-r}$ of first crossings. A word of gain $g>L$ has probability $g^2 3^{-r}$ under independent letters with odd probability $3/4$, and the crossing words are prefix-free.

Set $V(v)=G(2v)$, $A(v)=(3v+1)/4$, $U_k=1+3^k\mathbb Z_3$. The map $A$ sends $U_k$ bijectively onto $U_{k+1}$ preserving conditional Haar probabilities. Taking an odd inverse and then an even inverse from $2A(v)$ gives $2v$, so $V(A(v))\ge(3/4)V(v)$.

For every $k\ge1$ all inverse words with at most $k$ odd letters legal at $2v$, $v\in U_k$, are legal at the integer 2. Their gains are at most $3/2$. Indeed any physical source $u\ge2$ gives gain at most $2/u$, and the visits from 1 have gain $(3/2)(3/4)^j$ for $j\ge0$. Stop a longer challenger at its $k$-th odd inverse. Given this stopped word, the new endpoint of the uniform $2v$ is Haar-uniform. A stopped gain $g$ therefore allows conditional probability at most $(2g/3)^2$ for a continuation exceeding $3/2$ in total gain. Summing over stopped words and $k$ gives
$$
                  \sum_{k\ge1}\pi(V>3/2\mid U_k)<\infty .
$$
Indeed each stopped word is a visit to 2 from some fixed positive odd source $u$ at the integer reference target. There is at most one word per source and visit time. The first gain is bounded by $2/u$, and repeated gains form a geometric progression of ratio $3/4$.

Fix $K>B+1$. For Haar-almost every $v$, eventually $V(A^k(v))\le3/2$ by summability. On a set of positive probability we also have $V(A^K(v))>2$, by starting with $2v\equiv-1\bmod3^\ell$ and choosing $\ell$ so large that $(3/4)^K(3/2)^\ell>2$. Take the first later iterate where $V\le2$. Its value is strictly above $3/2$ by the one-step inequality. Gain 2 is unattainable. Some fixed date therefore supplies positive ternary mass of
$$
                 v\in U_K,\qquad 3/2<G(2v)<2.                 \tag{1}
$$

Choose a single maximizing inverse word on a positive-mass subset of (1), breaking equal gains by taking the largest forward intercept. This is the smallest affine source at a large target. The word has $r>K$ odd inputs, length $t\ge r$, gain $g=3^r/2^t$ and forward formula $z\mapsto gz+c$. For ordinary targets $2q$ in the selected family the least source is
$$
                     a=(2q-c)/g .                              \tag{2}
$$
Here and below “selected family” means the actual integer winners, whose positive density follows from the transfer explained next.

At each fixed inverse cutoff, the ternary table and the large-integer minimum agree up to finitely many exceptions, by affine comparison. Its winning word stabilizes almost everywhere as the cutoff increases. A discrepancy with a true least first arrival requires that arrival to be later than the cutoff. Among targets $\le Y$ the upper density of such exceptions tends to zero by the long-arrival bound in Roots §7. The same conclusion holds after restricting $q$ to any fixed binary class, by CRT at finite cutoffs and division of the error by the fixed class frequency. Thus (2), with the stated winning word and $q\in U_K$, holds at positive natural density in **every** fixed binary class.

For large such $q$ we have $q<a<4q/3$. The only immediate predecessor of $q$ is $2q$ since $q\equiv1\bmod3$, so $q$ is a root. The source $a$ is a root as well, and its first arrival at $2q$ is at time $t$. Every intermediate state is strictly greater than $a$, by least ancestry and absence of repetition before a first arrival. In particular $a$ is odd.

## 2. Matching bits and separating smaller sources

Let $u(y)$ denote the ordinary least ancestor. In (2) the residue of $a$ modulo $2^{t+1}$ is fixed independently of $q$, since the coefficient of $q$ after clearing denominators is $2^{t+1}$ and $3^r$ is odd. Choose $q$ in this same binary class. Write $a_i=T^i a,\ q_i=T^i q$. The two paths have identical words through $t+1$ steps. For each $1\le i\le t$ the prefix multiplier is strictly above one. Otherwise the fixed affine formula would give $a_i<a$ for all large choices, as no nonempty multiplier equals one. Hence $q_i>q$ for $1\le i\le t$. As $a_t=2q$,
$$
                 q_{t+1}=q-\frac g2(a-q),\qquad
                 q_{t+1}/q\longrightarrow g/2<1.
$$
This ensures $j=H_T(q)\le t+1$.

We can retain arbitrarily large $q$ for which there is a **fixed** $\epsilon\in(0,1/10)$ with
$$
   q_{t+1}<(1-\epsilon)q,\qquad
   u(q_i)=q\ \text{or}\ u(q_i)<(1-\epsilon)q
                                  \quad(1\le i\le t).            \tag{3}
$$
Indeed, for each of these finitely many dates the map $q\mapsto q_i$ is injective on the selected binary class and $q_i=O_t(q)$. By the same long-arrival bound we can discard all cases with any least first arrival exceeding a sufficiently large fixed cutoff, losing less than half the positive density. Each remaining competitor $x$ to $q_i$ is an affine function of $q$ from a fixed finite list. A slope above one cannot give $x<q$ eventually. Slopes below one give the fixed gap after reducing $\epsilon$.

The important case is slope one. Then the incoming gain equals the native gain and the incoming word has exactly $i$ letters and the same odd count. If $x<q$, translate it to $x+a-q$. The shift is divisible by $2^{t+1}$, so its first $i$ letters stay unchanged, and the matching gains send it to $a_i$. This is a positive source strictly below $a$ for $2q$, a contradiction. This treats all equal-gain collisions, including those at large clocks.

Take $s$ in the same binary class as $q$ with
$$
          (1-\epsilon)q<s<q,\quad s\equiv1\bmod3,\quad
          H_T(s)=1.
$$
Such a choice exists for every sufficiently large selected $q$. The proof in Roots §6 gives a positive **natural** density in each fixed odd binary class. More explicitly, $H_T=1$ together with this congruence is determined by a finite periodic table up to a vanishing error as the cutoff grows. One can use §2 there with the fixed CRT restriction. The certificate gives strict positivity. Subtracting the counts at $q$ and $(1-\epsilon)q$ gives existence in this interval. In particular $s$ is a root and $u(Ts)<s$.

## 3. Verification of the permutation

We may take $s>\max(M,8192)$. All three changed inputs are odd and congruent modulo $2^{t+1}$. Their new outputs are congruent to their old ones modulo $3\cdot2^t$. Agreement of the first $t+1$ parity bits follows by induction, since an ordinary step loses at most one bit of agreement. Each new output exceeds its input, with $Ts>(3/2)(9/10)q> a$ the only nontrivial check.

The three altered inputs are nonperiodic under $T$. The start $s$ has a smaller visitor at $Ts$, so any return would contradict its root property. The other two reach a smaller value. Thus no old cycle changes. Under $F$, the three paths after the changed edge are as follows.

* From $q$ follow $a_1,\ldots,a_t=2q,q$ in a cycle of length $t+1$. Its internal sites are distinct and above $a$.
* From $s$ follow $q_1,\ldots,q_{t+1}$ and the ordinary tail. Before the displayed descent the sites exceed $q$ and cannot equal $a$, since $a$ is a root. After descent the start $q_{t+1}<s$ cannot visit any of the three roots.
* From $a$ follow $Ts$ and the ordinary tail. A source smaller than $s$ reaches $Ts$, so this tail avoids all three roots.

These paths prove there are no other new cycles. For the exact meeting claims, the ordinary sites with respective minimum sources $s,q,a$ are
$$
         \{s\},\quad\{q,q_1,\ldots,q_{j-1}\},\quad
         \{a,a_1,\ldots,a_t\}.
$$
This follows from $H_T(x)>i$ iff $u(T^i x)=x$ and $H_T(a)=t+1$. After the permutation these three sets of sites, now grouped by their respective new minimum sources $s,q,a$, become
$$
         \{s,q_1,\ldots,q_{j-1}\},\quad
         \{q,a_1,\ldots,a_t\},\quad\{a\}.
$$
Indeed a path from outside the three sources cannot use a changed edge and then become least, since the first altered input it encounters is already a smaller source. Old least-source paths from outside therefore remain available. Beyond the displayed sets the new tail from $a$ has a smaller source than $s$, as does the tail from $s$ beginning at $q_j$ by (3). This proves the regrouping, leaving all other minimum sources unchanged. Every site moved between sets is larger than both its old and its new owner. Consequently the root set is unchanged, and the regrouping proves the claimed meeting times.

Only the three edited inputs can have changed meeting times, all in a single binary class to depth $t+1$. This proves the exact finite count assertions. Even the sets of all incoming histories can change only at targets on the union of the three original orbits, because the edited edges permute their outputs. The sparse-orbit argument of Roots §5 shows that these changes affect a vanishing fraction of records.

The predecessor set of $q$ under the original map illustrates a minor distinction. It need not become the entire basin of the new cycle, since the branch from $a$ has moved. To witness positive lower density for the new cycle one may instead use **the modified invariant predicate and an ordinary unedited predecessor tree**. Specifically take $2a_1$. Its orbit first visits $a_1$ in one step. No altered input can visit $2a_1$ under $T$. From $a$ that would require a repeat at $a_1$ after a later visit. This would let $q<a$ visit $a_1$ from the ordinary path through $2q$. The smaller starts $s,q$ cannot reach $a_1$ at all by its least ancestry. Thus all ordinary predecessors of $2a_1$ now reach the new cycle, and $2a_1$ is prime to 3. For the other color, at least one of the four ordinary disjoint predecessor trees at $5,85,341,5461$ is untouched, since each altered input can meet at most one of them. Choose $s>8192$ so their tails are unaltered. These targets are odd and prime to 3, their next values are powers of two, and none visits another. The fixed-target positive lower density input therefore supplies both colors. The eventual-invariance argument for definability then applies as in Roots §5.

## 4. A finite reproducible example

Run [check_edges.py](check_edges.py) in Python 3. The example uses
$$
   (s,q,a)=(547963,569467,599931),\qquad t=7,\qquad j=8 .
$$
The three old times are $(1,8,8)$ and the new ones are $(8,\infty,1)$. The extra cycle in forward order is
$$
 (569467,899897,1349846,674923,1012385,1518578,759289,1138934).
$$
The script traces the first 600,000 launches in increasing order under each map. It checks the exact least-source regrouping on all 953,296 visited sites, the meeting times and the new cycle. Each trace stops at a known site or its own first repetition, so no deadline stands in for an unknown meeting time. The proof above gives the unbounded construction independently of this example.
