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
## Starting from a prescribed prefix

**B4.** For each $r\in[0,12]$ and **every** first word $P$ of
length $n$, one can append $O(n+1)$ bits to complete an edge
$r\to12$. In particular, for $r=12$ the original $P$ can start
a loop, with no intervening bits. Here the corresponding second
word is forced, even in the initial segment. The same proof works
with a prescribed second word instead.

Track the odd-count difference $k$ (first minus second). At an
arbitrary intermediate date use
$$
             AX-BY=d,\qquad
       A=3^{\max(-k,0)},\quad B=13\cdot3^{\max(k,0)} .
$$
Start at $k=0,d=r$. Because both coefficients are odd, the current
bits $u,v$ satisfy $u-v\equiv d\bmod2$ and either determines the
other. Update $k$ by $u-v$. For equal bits, $d$ becomes $d/2$ or
$(3d+A-B)/2$ at $00$ or $11$ respectively, where the two bits here
are simultaneous. For the other possibilities the table gives
**twice** the new offset.

| $(u,v)$ | Old imbalance | Twice the new offset |
|---|---|---|
| $(1,0)$ | $k\ge0$ | $3d+A$ |
| $(1,0)$ | $k<0$ | $d+A/3$ |
| $(0,1)$ | $k>0$ | $d-B/3$ |
| $(0,1)$ | $k\le0$ | $3d-B$ |

These are identities from the two affine steps. In particular the
updates are integral. A finite string of freely chosen first bits
can always be realized at starts $x\equiv r\bmod13$ by the same
residue argument as in B3. The forced second bits follow by induction.
For prescribed second bits, choose $y$ realizing them, then $x=13y+r$.

After $P$ put $m=|k|$. To reduce a nonzero imbalance, first make
$d$ odd while keeping $k$ fixed. Put $h=\nu_2(A-B)$, finite since
13 is not a power of three. If $2^{h+1}\nmid d$, at most $h$
simultaneous zeros suffice. Otherwise take simultaneous ones once,
giving valuation exactly $h-1$, then $h-1$ simultaneous zeros.
Now choose the unequal bits which reduce $|k|$ by one. Repeat down
to zero.

This costs at most $6m+5$ steps. Indeed over the successive levels
$i=m,m-1,\ldots,1$ the valuations are either all $\nu_2(13\cdot3^i-1)$
or all $\nu_2(3^i-13)$. Each is at most $2m+4$. For $t\ge3$ the
levels with valuation at least $t$ occupy at most one class modulo
$2^{t-2}$, by the order of 3 modulo $2^t$. The order follows by
squaring from $\nu_2(3^2-1)=3$, each squaring increasing the
valuation by one. Summing the level counts bounds the total by
$$
       2m+\sum_{t=3}^{2m+4}\big(1+m/2^{t-2}\big)\le5m+2.
$$
Add $m$ unequal steps. When balance is restored, the two words
have equal length $N\le7n+5$ and weight. Their affine constants
give (1) with incoming $r$ and outgoing $d$, since the state
identity holds on their realizations. Thus $\log(2+|d|)=O(n+1)$
by the constant bound in B2. Finish by B2 steps 1 and 3.
[check_prefix.py](check_prefix.py) checks the updates and the
balanced identity on all 26,611 prefix and residue cases through
length ten.

**Consequence and limitation.** For each fixed residue, the first
streams in B1 contain a dense countable intersection of open sets
in the binary sequence space. Indeed, for each $N$ require some
prefix of length at least $N$ giving an edge $r\to12$. This is open
and B4 makes it dense. Two such dates on the same stream determine
a loop between them, by the forced second bits and balanced offsets.
Yet if $x$ and $\lfloor x/13\rfloor$ both reach one, every sufficiently
late pair of states lies in $\{1,2\}^2$ and no such late return
occurs. The extension theorem alone supplies no recurrence statement
for even one fixed positive start.
