# A Rule 110 gate on three independently computed inputs

**PROPOSED, computer-assisted.** This extends [the 164-step cone](CONE.md) to children of arbitrary duration in a particular input/output format. There is no mask. The three subprograms run **once each**. The result again has the same format and supports an arbitrarily long further program. The cost of a single join is linear in the total length of its children, independent of that further program.

## 1. The specification

Use $T(2z)=z$, $T(2z+1)=3z+2$. A program of clock $k$ and count $q$ for a bit $b(x)$ has a prescribed launch $A(x)$ and a constant endpoint anchor $B$, with

$$
     T^k(A(x))=B-b(x),\qquad Q_k(A(x))=q.
$$

The equation may use rationals of odd denominator with the usual parity rule. Equivalently the identity holds to every finite precision on positive lifts, losing $k$ bits at the end. We require $A(x)$ affine in the raw bits $x$ for the affine version. A literal is a length-zero program with $A=1-x,B=1$. The eight-step cell uses $A=181-s,B=20$.

**Claim.** Given such programs for $a,b,c$, the bit $R(a,b,c)$ admits a program of length $O(1+k_a+k_b+k_c)$ with the same type of launch. The raw input sets can overlap arbitrarily. All lengths, counts and wiring constants can be determined without the raw assignments. In particular **none of the child outputs needs to be computed by the encoder**.

The useful composition rule is that prescribing the next anchor $Z$ replaces the previous launch by $A(x)+2^k3^{-q}(Z-B)$. On a preceding offset that is a multiple $2^k D$, running this program also adds $3^q D$ to the result. Both facts follow by lifting. A change of reference label or reordering labels is bookkeeping, with the same common translation for all possible histories.

## 2. Compression of any three or four distinct offsets

**Claim.** Given distinct integer offsets $(0,d_1,\ldots,d_{m-1})$ with $m=3$ or $4$, one common anchor brings them to exact offsets

$$
                  P_3=(0,-3,-9),\qquad P_4=(0,1,3,4)
$$

respectively, with equal counts and $O(1+\log(1+\max_i|d_i|))$ steps. Any labeling order can be chosen by subtracting a reference and ordering the differences first. Only the offsets must be distinct. Input classes covering all residues modulo three are allowed.

**Contraction.** Write $B=2^k,M=3^q$. For a residue $i$ the row constant is $C_i=B T^k(i)-M i$ when its count is $q$. A translation works for all lifts of an offset tuple modulo $B$ if

* all translated residues have the same count $q$ with $M<B$,
* different translated residues have different outputs modulo $M$,
* the span of their $C_i$ is at most $(B-M)H$, with $H=120$ for triples and $24$ for quadruples.

Indeed distinct residues then cannot coalesce. For coincident residues the nonzero input difference is a multiple of $B$ and the output difference is that multiple times $M/B$. If the largest absolute difference from the reference is $D$, the next such maximum is at most $H+(M/B)(D-H)$. For $D>H$ the excess therefore shrinks geometrically until the tuple enters the finite cube.

[normalize.cpp](normalize.cpp) checks every triple with some $1\le k\le10$. It uses the global span $(3^q-2^q)(2^{k-q}-1)$ obtained by using earliest and latest ones. [four.cpp](four.cpp) checks every quadruple with some $1\le k\le17$ using the actual span. Start at precision zero and lift every unresolved residue difference by both high bits. A successful test covers every further lift. For four labels the test is invariant under translation and permutation of the residues, so only one sorted list of differences after choosing a reference need be retained. Every lift of any equivalent tuple is represented by a lift of this list, since translations and permutations lift. This quotient is used only in the contraction test.

For triples there are six unresolved pairs at $k=9$ and none after $k=10$. For quadruples there are 50, 7, 3, 0 unresolved classes after lengths 14, 15, 16, 17 respectively.

**Inside the cube.** Mark the ordered target and repeatedly mark any ordered predecessor that can reach an already marked tuple by a common anchor with common count. The triple check uses length 11. The four-point check uses lengths 11 through 17, reaching closure at each length before increasing it. It retains the original ordering and allows no collisions. There are $48\cdot47\cdot46=103776$ ordered quadruples with the reference fixed at zero. Only 24 are still unmarked after length 16, and none after length 17. This proves the claim by tracing the marking order. Zero used in the computational tables is a residue. All rows can be realized simultaneously on positive lifts.

The compression also makes [the three-way selector](THREE.md) applicable to **any** three distinct signed offsets, in time linear in the target precision plus the input bit lengths. If common totals are needed for a family, pad at $P_3$ using the loops of THREE §4. For a logspace implementation of compression, the difference after a sequence of contractions is the input difference times $3^Q/2^K$ plus a real error bounded by $H$ from the span test. Tracking a bounded correction to the floor, with $K,Q$ and bit access to the original offsets, suffices as in THREE §4.

## 3. One merge of four possible histories

At anchors $246+(0,1,3,4)$ the eighth outputs are $(236,236,238,242)$ with count five. Hence **any desired pair** of four distinct ordered labels can be merged exactly while leaving the other two distinct, by ordering the chosen pair first at $P_4$. The three survivors can then be placed at $P_3$ in any order. On $26+P_3$ the 11-step results are $(2,1,1)$ with count four. These fixed identities and the next four-step test are checked by [join.py](join.py).

## 4. Executing the join

**Compute the two symmetric inputs.** Run the program for $b$. Treat $0,-1$ as two of three offsets, adding a distinct dummy value for the unoccupied third case. Normalize in the order $0,\text{dummy},-1$ and use the exact placement in [THREE §2](THREE.md) with $n=4\cdot 2^{k_c}$. Thus $b=0,1$ give offsets $0,n$. Feed these through the program for $c$, which leaves

$$
                         4\cdot3^{q_c} b-c .
$$

These four offsets are distinct. Use §3 to merge $01$ with $10$. Order the survivors by $m=b+c$ and normalize to $P_3$.

**Use the third input only where it matters.** For $m=0,1,2$ the answer is respectively $0,1,1-a$. Choose

$$
       z=32+(5\cdot3^{-q_a}\bmod 16),\qquad
       n=2^{k_a}z,\qquad d=3^{q_a}z=5+16j.
$$

Use THREE §2 again to reach $(0,-2n,n)$. The program for $a$ then leaves offsets $(0,-2d,d)_m-a$. Choose the next common anchor 13. Four steps give

| $m$ | Input | Result |
|---:|---|---|
| 0 | $13-a$ | $8$ |
| 1 | $3-32j-a$ | $2-18j$ |
| 2 | $18+16j-a$ | $11+9j-a$ |

The odd count is two throughout. This follows by lifting from $13,3,18$ and their predecessors by one. Negative entries are signed offsets on a common lift. This table discards the third bit on exactly the two branches where it is irrelevant. Since $j\ge1$, the four result labels are distinct.

**Restore the clean bit.** Of those four labels, $8$ and $10+9j$ have answer zero and the other two have answer one. Merge the zero pair and put it first at $P_3$. The 11-step row from §3 gives $2-R(a,b,c)$ exactly, so there is no raw history left in the output beyond the bit. This proves the required specification.

All placement and compression lengths are linear in the bit lengths of the indicated offsets. These are $O(1+k_a+k_c)$. The $b$ program contributes its own length. Every anchor change uses a fixed scalar lift, so affineness in the external inputs survives. The program can be realized as a single positive binary integer by reducing its launch modulo $2^{K+h}$ for total length $K$ and desired $h$ output bits. Taking an ordinary representative does not insert a mask during execution.

## 5. What this buys for complexity

This is a composition theorem with a constant multiplier in the size recurrence. A ternary formula of depth $D$ therefore has a realization of length $2^{O(D)}$ by this method. For a regular depth-$D$ tree the clocks and counts at each level depend only on the lower clock and count. This alone gives no efficient simulation of a circuit of polynomial depth. In a width-$w$ row, neighboring updates need overlapping earlier computations. Treating them as separate subformulas duplicates them. Even a single backward cone in Rule 110 has $3^D$ leaf occurrences on unrolling, with just $2D+1$ distinct input cells. A polynomial construction needs to handle that reuse or avoid unrolling. The claim is about composition, with no new complexity-class lower bound asserted.
