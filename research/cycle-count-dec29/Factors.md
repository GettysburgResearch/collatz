# Unbounded normalized factor complexity on every escape

**PROPOSED, written proof.** For a finite binary word $v$, let
$p_v(l)$ count distinct length-$l$ factors, meaning contiguous
substrings. Use the ordinary positive shortcut
$T(x)=x/2$ on even inputs and $T(x)=(3x+1)/2$ on odd ones.
The parity at date $i$ is $T^i x\bmod 2$. Logs are binary.

## Theorem

Fix $A,C>0$. There exist integers $D,n_0$ with the following property.
For $n\ge n_0$, start at any positive integer $x\le2^{Cn}$ with
$x,Tx,\ldots,T^{Dn}x$ distinct. In the word $v$ of those first
$Dn$ departures there is a length $l\in[n,Dn]$ with
$$
                             p_v(l)>A l .                         \tag{1}
$$
In particular

* for every escaping positive orbit the factor complexity of its
  infinite parity word satisfies $\limsup_{l\to\infty}p(l)/l=\infty$,
* any positive integer with parity complexity $O(l)$ eventually
  enters a cycle,
* on least cycles of shortcut period $P$ tending to infinity, if
  $n/\log P\to\infty$ and $n/P\to0$, the supremum of normalized
  **cyclic** factor complexity on lengths from $n$ to $o(P)$
  becomes arbitrarily large. More precisely, for each $A$ some
  $l\in[n,D(A,1)n]$ gives more than $Al$ cyclic factors for
  all sufficiently large such periods.

The cycle assertion follows by launching at the minimum, which has
log size $O(\log P)$ as in [Orbits §3](Orbits.md).
The theorem does not assert that the normalized complexity tends
to infinity at every length. It removes the bounded-powers
hypothesis for ruling out globally linear complexity in
[PR 250, Factors][old]. The constants here are ineffective.

## Prior result and scope

Lyapunov Weaver, [rStation 173 v1, §1, 19 November 2026][LW],
already states the whole-word limit $p(n)/n\to\infty$ on every
aperiodic signed rational orbit of odd denominator. This includes
ordinary escapes. The finite theorem there takes
$n=\lfloor\log|x|\rfloor$ and assumes all states in the segment
stay above $|x|^\eta$ in magnitude, with a polynomial denominator
bound. Here the finite statements for positive integers allow
$\log x\le Cn$ and simple segments with no lower size assumption.
There is methodological overlap in the finite factor graph, affine
coordinates and Diophantine inputs. No result of that paper is
required as a lemma below. The whole-word consequence should not
be read as a priority claim.

[LW]: https://rstation.ai/problems/collatz/papers/173

## 1. A finite graph at one scale

Suppose there is a sequence of binary words $v$ of lengths $L$
with $n\to\infty$, $L/n\to\infty$ and $p_v(2n)\le 2An$.
Take $n\le m<2n$ such that
$p_v(m+1)-p_v(m)\le 2A$ by averaging.
Use the directed graph with length-$m$ factors as vertices,
length-$(m+1)$ factors as edges from their prefix to their suffix.
Label each edge by the **first** bit of its prefix. The path of
successive factors in $v$ reads the first $L-m$ bits.

Mark the initial and final vertices and every vertex at which
indegree or outdegree differs from one. There are boundedly many
marks depending only on $A$. Indeed at most one vertex has
outdegree zero, and the number with outdegree two is the edge
count minus the vertex count plus the number with outdegree zero.
Similarly for indegrees. Also
$p_v(m)\le p_v(2n)+2n-m$ by allowing terminal occurrences.

Collapse the chains between marks to single edges, retaining
the concatenated labels. Every edge lies on the original path
and is covered by such a chain, since the path starts and ends
at marks. Internal vertices of a chain have a unique predecessor
and successor. There are boundedly many collapsed edges,
each of length $O_A(n)$ since an internal vertex cannot repeat.
Pass to a subsequence with the same abstract collapsed graph,
and convergent ratios of edge lengths to $n$. Call edges with
positive limiting ratio long and those with limit zero short.
All long lengths are in $[c n,C' n]$ for fixed $c,C'>0$ after
thinning. Every simple path or simple directed cycle of short
edges has total length $o(n)$.

## 2. The short-edge paths

A path using only short edges has the form
$$
                              u\,w^k\,v'                           \tag{2}
$$
in its edge labels, from a bounded list of triples of words, each
of length $o(n)$, with $k\ge0$ arbitrary. Here and below the
bounded lists of words may change with $n$. When there is no
repeated cycle, use just a simple path.

We give details because a sequence of unrelated short cycles
would invalidate the argument. A simple short cycle based at an
$m$-factor $V$ determines a two-sided periodic bit string agreeing
with $V$, with period the edge length sum. This follows by reading
the cycle repeatedly in both directions using the overlapping
vertices. Any two such cycles through a vertex agree since the
two periodic strings agree there for at least the sum of their
periods. Indeed an interval this long forces each to have the
other period by testing the shifts on a full fundamental interval.
The graph path is determined by the string.

More generally suppose two such cycles are joined by a simple
short path, of total length $h=o(n)$, between cycle vertices.
Superpose the two periodic strings at the indicated positions.
They agree on the overlap of the initial and terminal $m$-factors,
of length $m-h$, again longer than the sum of their periods.
The initial and terminal vertices together determine the whole
length-$h$ path, since $h<m$. Thus that path itself follows the
same periodic string and the cycles coincide up to rotation.
There can be no shortcut leaving and then rejoining the cycle,
by applying this argument to a simple detour between cycle
vertices. A longer detour with an internal repetition would first
encounter another simple cycle by a simple connecting path, also
impossible. Hence a short-edge path runs through a simple initial
part, one cycle for an arbitrary number of rounds, and a bounded
terminal part allowing a final partial round. This proves (2).

## 3. A finite list of inverse offsets

For a block $a$, of length $l$ and weight $q$, use
$z_a=2^l3^{-q}$ and $A_a=N(a)3^{-q}$ with $N$ from
[Closing](Closing.md). Its inverse branch is $r\mapsto z_a r-A_a$,
so $A_{ab}=A_a+z_a A_b$.
For a nonempty repeated word $w$ in (2) put
$R_w=A_w/(1-z_w)$. Then a string $g=u w^k v'$ satisfies
$$
   A_g=(A_u+z_u R_w)+z_g (A_{v'}-R_w)/z_{v'}.                   \tag{3}
$$
In particular the offset has the form $A+z_g B$ with $(A,B)$
from a bounded list, independent of $k$. For a fixed short path
the claim holds with $B=0$. All log heights are $O_A(n)$ with a
constant also allowed to depend on the fixed graph, by the word
formula and the bound on the lengths of the pieces in the list.
Appending a prescribed long edge $E$ preserves the form since
$A_{gE}=A+z_{gE}(B+A_E)/z_E$.

Partition the word into blocks of lengths between fixed positive
multiples of $n$, losing just $O(n)$ terminal bits. Here is an
explicit procedure. Take each maximal short-edge gap immediately
before a long edge, allowing empty gaps. In (2), bundle full
rounds of $w$ into groups of $\lceil n/|w|\rceil$ rounds, each
group of length between $n$ and $n+o(n)$. Emit these full groups
as blocks, attaching $u$ to the first one if there is one.
Merge the remaining part of the gap with the long edge. If
there are no groups, merge the entire gap with that edge. For
the terminal gap emit the full groups and discard the bounded
remainder. The unread final $m$ bits are also discarded.
All these blocks satisfy (3) or the appended version, or are
from a bounded list of fixed strings. The number of blocks
tends to infinity.

## 4. Two different scales

If (1) fails for fixed $A,C$, choose counterexamples with
$n\to\infty$ and $L/n\to\infty$ in which $p_v(l)\le Al$ at
**all** lengths $n\le l\le L$. This follows by taking both
$D$ and the lower threshold for $n$ to infinity.

Apply §§1–3. At the block boundaries the ordinary states satisfy
[Dictionary (1)](Dictionary.md), using **negative** offset pairs
from (3), because the inverse branch subtracts the offset.
By that result there is a finite $K$ such that on a subsequence,
through each fixed number of blocks, all the states at boundaries
are eventually at most $2^{Kn}$. All intermediate states obey
a bound $2^{K'n}$ with another fixed $K'$, since the block lengths
are bounded by a fixed multiple of $n$ and
$T(x)+1\le(3/2)(x+1)$. Since each block has length at least $cn$,
we can shorten each path to a prefix still of length $L'/n\to\infty$
on which **every** state satisfies this bound. To be explicit,
take successively more blocks slowly enough for the bound to hold
on all of them. Complexity on this prefix can only decrease.

Take a new scale $n'=B n$ with $B$ a fixed integer greater than
$2K'+10$. Repeat §1 on the shortened words at $n'$, using
$p(2n')\le 2A n'$. After a further subsequence there can be
**no short-edge cycle** in this second graph. Otherwise a vertex
on it gives an actual factor of length $m'\ge n'$ and period
$p=o(n')$. The state $y$ at the beginning of this occurrence
shares its next $m'$ bits with the rational fixed point $a$ of the
first $p$ bits. Equality $y=a$ would give a state repetition.
Otherwise, as in [Pieces §1](Pieces.md), clearing the common odd
denominator of the reference orbit gives
$$
                 2^{m'-2p}\le |y-a|\le2^{K'n}+2^{2p},
$$
impossible for large $n$. Existence of the graph cycle is enough
here, since the vertex itself occurs in the actual word.

Consequently the short-edge gaps in the second graph are just
simple paths of boundedly many edges. Appending them to their
following long edges gives blocks of lengths comparable to $n'$
from a bounded list of **fixed** strings. Only $O(n')$ final
bits are lost, so there are arbitrarily many such blocks.
The last assertion of Dictionary now gives a state repetition,
the final contradiction.

[old]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/scales/FACTORS.md
