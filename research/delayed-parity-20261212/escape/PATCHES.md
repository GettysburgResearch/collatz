# Copying substrings with arbitrary intervening bits

**PROPOSED written theorem.** Use the positive shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$, and $\gamma=\log_2 3$.
This strengthens the dictionary tests for escaping paths by
allowing a positive fraction of the tape to be specified
freely. It uses the arithmetic estimate in
[HEIGHT_COST §§1–3](HEIGHT_COST.md) with its classical inputs.
It does not exclude escape.

## 1. Test on successive parity words

Fix $B,D\ge0$, an integer $r\ge1$, and
$$
                   0\le\alpha<\frac{1}{2\gamma}
                                       =0.31546\ldots .
$$
Choose a reference string of at most Dn bits. At every aligned
n-block of the observed departure parities, starting at dates
$0,n,2n,\ldots$, try to obtain the block by concatenating at
most r nonempty pieces. A piece may be either of these.

* A literal string, with all its bits arbitrary.
* A positive integer power of a string obtained by concatenating
  at most r nonempty **substrings of the reference**, at any
  positions and in any order. One copy is allowed.

Require the total literal length in each block to be at most
$\alpha n$. The **same** reference must serve all the blocks.
It can be chosen after seeing the path. Its length also allows
a library of strings of total length at most Dn by concatenation.
The piece boundaries, source positions and exponents can vary
without any consistency requirement between blocks.

**Theorem.** For sufficiently large n, on any path from
$x_0\le2^{Bn}$ passing this test at all full aligned n-blocks,
all states are at most $2^{Cn}$ for a fixed C. An incomplete
final block can be unrestricted. The threshold depends on
$B,D,r,\alpha$.

Consequently, on every fixed escaping orbit, for each sufficiently
large n and **every** reference as above, some aligned n-block
needs more than $\alpha n$ literal bits in any such description.
In particular the shortest reference length ensuring success
on all aligned blocks, divided by n, tends to infinity.
The minimum exists since listing all n-words works. For example
with $r=2$ one can already form arbitrarily chosen cuts of two
strings, giving many more possible outputs than the number of
substrings in the reference.

If the hypotheses hold only on a tail, the same conclusion
holds with the initial value of that tail as start and
alignment measured from it. For a fixed escape this permits
deleting an arbitrary fixed initial part.

## 2. A local upper bound from shared material

We first give the cost estimate for a single segment, allowing
its scale n to vary. Fix $K>0$. Suppose the segment has
$\lfloor K n\rfloor$ steps, its initial height divided by n
tends to m in binary logs, and all states on it are at least
$2^{(m-o(1))n}$. Suppose its parity word is a concatenation
of a bounded number of pieces, each a positive power of a
concatenation of boundedly many substrings of a common reference
of length at most $L n$, for L fixed. All strings and powers
can depend on n. Then
$$
                           m>\gamma L
                              \quad\Longrightarrow\quad
                           K\le m+\gamma L .                      \tag{1}
$$
The savings here come from charging each **reference position**
at most once, even for overlapping substrings.

Pass to a subsequence fixing the numbers of pieces and selected
substrings within them, and taking limits of the unpowered
lengths divided by n. For each piece with positive limit the
power exponent is bounded. Expand these pieces into lists
of substrings. Cut the reference at **all** their endpoints,
so each substring is now a concatenation of entire reference
intervals. Subdivide further so that intervals have length
at most $\theta n$ for a small fixed $\theta>0$. The number
of intervals is bounded and the sum of their lengths is
at most L n. For the remaining pieces the unpowered lengths
are $o(n)$. Retain their powers, regardless of exponent.

As in HEIGHT_COST §4, for a reference interval w of length l
and grade q use the label $C_w/3^q$ from the affine rule
$2^l x'=3^q x+C_w$. For a retained power use the fixed point
$C_w/(2^l-3^q)$ of the corresponding unpowered word. Clear
all short fixed-point denominators by a common $D_n=2^{o(n)}$.
Use the resulting labels, discarding zeros and adding 1.
The total normalized cost h from HEIGHT_COST is at most
$\gamma L$ in the limit. Indeed a reference interval costs
at most $\gamma l/n+o(1)$ by $C_w\le3^l$ and each short
fixed-point label costs $o(1)$. The individual real weights
are at most $\gamma\theta$.

With X and Y the initial and final states, let
$z=D_n X,\ Z=D_n V_*Y$ where $V_*=2^{\lfloor Kn\rfloor}3^{-q_*}$
and $q_*$ is total grade. Each prefix inverse multiplier
$V=2^{\rm length}3^{-\rm grade}$ has normalized real log at
most $o(1)$ by the product formula and the floor, since
$m>\gamma L\ge0$. The difference $Z-z$ is a sum of boundedly
many terms of the form V times a label or a difference of
two such multipliers times a label for a power. Thus its
real weight is at most $\gamma\theta$ when nonzero.
Choose $\theta$ so $\gamma\theta+\gamma L<m$.
Use these multipliers, the labels, z, Z and the difference
when nonzero, with the extractions of HEIGHT_COST §1.
The hypotheses there hold with log heights $O(n)$ and
integrality outside $S=\{\infty,2,3\}$.
Now HEIGHT_COST (6) gives $K\le m+\gamma L$ since the
endpoint is integral. This proves (1).

## 3. A last crossing supplies the segment

Choose a large fixed K and put
$$
                      L=D+\alpha(K+2).
$$
We can arrange
$$
                        K>\max(B,\gamma L)+\gamma L
$$
since $2\gamma\alpha<1$. Fix
$\max(B,\gamma L)<m<K-\gamma L$. If the theorem failed
we could take $n\to\infty$ with maximum height greater
than $(m+K+2)n$. On the way to such a high date, start
immediately after the last state below $2^{mn}$. Each step
increases binary log height by at most one, so we have
starting height $mn+O(1)$ and room to take $\lfloor Kn\rfloor$
steps staying above that floor. These steps lie entirely
in full aligned n-blocks.

At most $K+2$ such blocks meet the segment. Append all their
literal strings to the reference, increasing its length to
at most L n. Now every literal is an ordinary substring.
Clipping the outermost pieces at the segment endpoints
still gives the description required in §2. A cut power
splits into an initial partial copy, a power of the same
word and a final partial copy, omitting empty pieces. Each
partial copy is a concatenation of at most r substrings
of the reference. All piece counts remain bounded in terms
of K and r. Thus (1) contradicts the choice of m. For
example $C=m+K+2$ works in the theorem.

## 4. A finite high excursion costs literal positions

Independently of any aligned-block scheme, suppose N
departure parities from a fixed start are obtained as
boundedly many powers of concatenations of boundedly many
substrings of a reference of length $R_N$. Then
$$
            \max_{0\le i\le N}\log_2 x_i
                    \le \gamma(2\gamma-1)R_N+o(N).                \tag{2}
$$
Indeed suppose there is a fixed positive gap after dividing by N.
Extract $R_N/N\to L$ finite, since the left side is $O(N)$.
Take $m>\gamma L$ and $K>m+\gamma L$ sufficiently close
to their lower endpoints that the maximum height in units
of N exceeds $m+(\gamma-1)K$ by a fixed margin. Start just
after the last crossing of $mN$ before this maximum. Above
there, rises per date are at most $\gamma-1+O(2^{-mN})$.
Hence there is room for $\lfloor K N\rfloor$ dates at that
floor. Use §2 with scale N, allowing a small fixed increase
in L to absorb the convergence error. This is impossible.

## 5. Bounded instruction lists and nested powers

The local estimate (1) and hence (2) still hold when the
reference is used in a bounded-size expression tree with
substring leaves and two operations, concatenation and
positive integer powers. Exponents can grow without bound.
To see this, clipping any node to a substring yields a tree
of bounded size in terms of the old size. At a concatenation
clip the children. At a power keep the whole-copy part as a
power and recurse on at most two partial copies. The depth
does not grow during this recursive call, and the size has
a bound by induction on the original tree.

In §2 extract length limits at all nodes after fixing the
bounded tree shape. Descend from the root, splitting
concatenations. At a power with unpowered length $o(n)$
stop and use its rational fixed-point label exactly as there.
Otherwise the exponent is bounded because the whole segment
has length $O(n)$. Expand the copies and continue. The depth
is bounded, so only boundedly many leaves and short powers
result. Cut and charge the shared reference as before.
This proves the stated extensions.

For example take a fixed bound on the number of instructions
writing an ordinary parity prefix. Each instruction either
writes a literal word or copies a contiguous substring
already written. Overlap is allowed at a fixed positive
backward displacement within one copy instruction. Then
the copied part is a power of the previous suffix of that
displacement length followed by a possible partial copy,
or just a shorter substring. By the clipping rule and
induction on instructions, the result has a bounded-size
expression tree with leaves in the concatenation of the
literal words. Thus (2) charges the **total literal length**
even with nested overlapping copies. It gives no bound
uniform in an unbounded number of instructions.
