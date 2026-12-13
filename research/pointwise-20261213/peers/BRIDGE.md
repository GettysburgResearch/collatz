# A smaller companion with arbitrary simultaneous factors

**PROPOSED.** Elementary proof with small exact tables in
[check_bridge.py](check_bridge.py). Use the shortcut $T$ from the parent
README and input parity in chronological order. No external theorems.

## A pointwise implication

For a word $U$ of length $n$ and weight $a$ (number of ones), write
$C_U=\sum_{j=1}^a 3^{a-j}2^{i_j}$ with $0\le i_1<\dots<i_a<n$ the
positions of the ones. Its affine action is $(3^a x+C_U)/2^n$.
Use two words $U,V$ of equal length and weight for an edge of
integer offsets
$$
              d\longrightarrow e
       \quad\text{if}\quad
              3^a d + C_U-13 C_V=2^n e.                 \tag{1}
$$
Call a nonempty edge from 12 to 12 a loop. Concatenating successive
edges gives a single edge by substitution. In particular, the set of
first words of loops is decidable by a finite calculation on the word.

**B1.** Let $x>13$ be an ordinary positive start. Put $r=x\bmod 13$
in $[0,12]$. Suppose its parity stream is the first word of an edge
$r\to12$ (possibly empty for $r=12$), followed by the first words of
an infinite sequence of loops, with independent choices and no bound
on length. If $x$ fails to reach one then so does
$y=\lfloor x/13\rfloor$. If $x$ escapes then $y$ escapes in a disjoint
component. In particular this stream is impossible at the least failure
or the least escape.

Indeed, let the incoming states satisfy $X=13Y+d$. If $X$ follows
$U$ to $X'$, then
$$
          2^n (X'-e)=13(3^a Y+C_V).
$$
Coprimality gives $13\mid X'-e$. The action of $V$ ends integrally
at $(X'-e)/13$ and hence is legal throughout. To see this, reduce
the endpoint numerator modulo two to check the first bit, take the
integer step, and induct. This proves the required simultaneous
induction from the **same** $y$ at every boundary. If $y$ reaches
one, late boundaries have $X=25$ or $38$, both of which reach one.
If $x$ escapes, the boundary subsequence of the $y$ orbit tends to
infinity. A bounded subsequence elsewhere would force eventual
periodicity by repetition. Finally, an intersection would make the
two tails equal up to a fixed shift of $b\ge0$ steps. On an infinite
subsequence of aligned boundaries fix the weight $h$ in that shift.
The limiting ratio 13 would be $3^h/2^b$ or its inverse, which is
impossible.

## The extension property

**B2.** Given *any* finite binary words $P,Q$, one can build a loop
in which $P$ and $Q$ start at the same position on the two sides.
The total length is $O(1+|P|+|Q|)$ with absolute constants. Thus
even the pair of streams can contain every finite string of paired
bits, in any prescribed succession with intervening connectors.
The language needs no common inserted word, no bound on runs, and
no forbidden finite factor. It is still constrained at the joins.

Here is the construction.

1. **Every $d$ goes to zero** in $O(\log(2+|d|))$ bits. At even $d$
   use $0,0$ to halve. For odd $d$ use $10,01$ or $01,10$ to obtain
   $(3d-25)/4$ or $(3d-11)/4$. Exactly one is integral. For $|d|>26$
   the magnitude decreases, with a uniform contraction outside
   $[-50,50]$. Each of the 53 offsets in $[-26,26]$ goes straight to
   zero in at most 11 bits by the checker.

2. **Zero goes to every $-m\le0$** in $O(\log(2+m))$ bits. The
   offsets $-27,\ldots,0$ are direct targets in at most 11 bits.
   For the rest take $n=11,a=7$. Among the $330^2$ word pairs, the
   positive differences $D=13C_V-C_U$ cover all residues modulo
   $2187=3^7$. The largest least positive representative from the
   list is 71087. Choose the least in the class of $2048m$.
   Then $D\le2048m$ for $m\ge35$, also checked for $28\le m<35$.
   So $j=(2048m-D)/2187$ is a nonnegative integer strictly below
   $(2048/2187)m$. We have $-j\to-m$. Induct backwards.

3. **The two reference offsets communicate.** The displayed pairs
   give direct checks by (1).

   | From | To | First word | Second word |
   |---:|---:|---|---|
   | 12 | 0 | 00001 | 00100 |
   | 0 | 1 | 11000000111 | 11110100000 |
   | 1 | 15 | 000001011111111 | 110111001110100 |
   | 15 | 12 | 010101110111101 | 111111011100100 |

4. **Insert the words.** Append bits on each side until both have
   the larger of the two zero counts and the larger of the two one
   counts. Call the padded pair $U,V$, with length $n$ and weight $a$.
   Choose $-2^n<d\le0$ by solving (1) modulo $2^n$, possible since
   $3^a$ is odd. Then $e$ is integral. Both offsets have
   $O(1+n)$ bits, since $C_U,C_V\le 2^{n-a}(3^a-2^a)$ by putting
   the ones last. Now follow $12\to0\to d\to e\to0\to12$ using
   these constructions. The empty request may use the loop $1,1$.

**B3. Growth and finite realization.** One can prescribe infinitely
many pairs as in B2 and still keep the product $3^{\#1}/2^{\rm length}$
strictly above one on **every** nonempty prefix, on both sides.
Before each constructed loop of length $L$ repeat the loop $1,1$
at offset 12 enough times that $(3/2)^b>2^{L+1}$. The product at
least doubles per group, with a linear length cost. Thus the
extension property is compatible even with unbounded growth of the
prefix multiplier and the elementary prefix inequalities for a
least escape. Every finite concatenation has arbitrarily large
ordinary realizations with $x=13y+12$. In fact the first word
selects one residue modulo $2^N$ for total length $N$, by the
affine formula and the legality test above. Combine with
$x\equiv12\bmod13$ and apply B1's induction on the finite string.

**OPEN.** These finite realizations may change with $N$. B2 does
not give an ordinary start with the prescribed infinite stream.
Conversely it does not let us choose the connectors in an already
fixed trajectory. The next question is whether one can **recognize**
enough returns on the actual stream of a putative least escape.
One test is to track $T^i(x)-13T^i(y)$ and the cumulative difference
in odd counts for $y=\lfloor x/13\rfloor$. Simultaneous returns to
$(12,0)$ are sufficient. An obstruction at a least escape would
have to concern the organization of whole prefixes or joins.
No enumeration of forbidden finite factors alone can separate the
loop streams from all other streams by their sets of factors.
