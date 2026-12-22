# The quadratic substitution case

**PROPOSED.** We apply [the height bound](RAMPS.md) to an infinite
output of a substitution. This is complementary to the exponential
growth hypothesis of
[PR 250, MORPHIC](https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/scales/MORPHIC.md).
That proof is not used here. We give a sufficient test on the
substitution. The case with many nonmatching joins and strong
growth of the actual Collatz states remains open.

Let $\sigma$ be a nonerasing substitution of a finite alphabet,
$\sigma(a)=aW$, and $|\sigma^n(a)|=\Theta(n^2)$. Code the infinite
fixed word letterwise by zeros and ones. After passing to a power
and omitting a finite prefix, the coded word has the form

$$
            \prod_{k\ge 1} U_1^k J_1\cdots U_r^k J_r .            \tag{1}
$$

The finite data can be read off from the substitution as described
below. If its nonmatching joins number at most two, an odd-denominator
rational having this parity sequence under the shortcut Collatz map
must eventually enter a cycle. The same holds with any number $d>0$
of nonmatching joins if $\Delta>0$ in [the height bound](RAMPS.md).
A fixed prefix can be added or deleted. In particular the test works
when, in the expansion below, there is only one occurrence of a
letter with linear growth in the stabilized seed.

## Extracting the runs

Discard letters not reached from $a$. In the directed multigraph with
one edge per occurrence in a single image, the number of walks of
length $n$ from a letter equals the length of its $n$th image. Each
strongly connected component containing a directed cycle is a single
cycle, including multiplicities. Otherwise a vertex has at least two
internal outgoing edges. Completing each to a closed walk and repeating
to a common length gives two different walks of that length.
Concatenations give exponentially many walks along a subsequence,
impossible since the vertex is reached from $a$.

Pass to a power $\tau$ whose exponent is a common multiple of all
cycle lengths. The cyclic letters now have one self occurrence
and no return after leaving it. The other letters are transient,
with no path of transient letters longer than the alphabet size.
The word $\tau(a)$ begins with $a$ and has exactly one occurrence
of $a$. Write $\tau(a)=aZ$. The numbers $|\tau^n Z|$ are
nondecreasing by nonerasure and are $O(n+1)$ by comparison with
the later sum in $|\tau^{2n+2}(a)|$. Thus all letters reached
from $Z$ have at most linear growth.

Here is a more precise description, by induction up the acyclic
order after self loops are removed. Every letter reached from $Z$
has bounded or linear growth. A transient letter's image is a
concatenation of images of lower letters. A cyclic letter $b$
has $\tau(b)=P_b b Q_b$ with $P_b,Q_b$ over lower letters.
The length of $\tau^n(b)$ is one plus the sum of the lengths of
$\tau^j(P_b Q_b)$ for $0\le j<n$. No lower letter in this sum
can have linear growth, which would force quadratic growth of $b$.
So $b$ has linear growth precisely when $P_b Q_b$ is nonempty.
Bounded cyclic letters are fixed, and the images of bounded
transient letters stabilize by the same induction. In particular
there is a common $t$ after which all images of bounded letters are
fixed words.

For sufficiently large fixed $s$, all growing letters of $\tau^s Z$
are cyclic. A transient growing letter could occur arbitrarily late
only by descent from a cyclic growing letter, and such a letter
passes growth only to its own occurrence. Write
$\tau^s Z$ as the growing letters $b_1,\ldots,b_m$ in order,
interspersed with bounded words, allowing repeated letters.
At least one growing letter occurs, by quadratic growth at $a$.
For $k\ge1$,
$$
       \tau^{t+k}(b_i)=(\tau^t P_{b_i})^k\,
               \tau^t(b_i)\,(\tau^t Q_{b_i})^k .
$$
The other words stabilize. Applying the binary coding gives a
list of growing powers with fixed words interspersed. Delete
empty powers. Move the fixed initial segment to the end of each
preceding round, dropping its first occurrence. The result is (1),
since the original word is $aZ\,\tau Z\,\tau^2 Z\cdots$.
When $m=1$ there are at most two nonempty powers.

## Applying the bound

A rational trajectory with odd denominator passes to another such
trajectory on deleting a finite prefix. Conversely prepend a finite
prefix via its rational inverse affine map. Thus it suffices to
consider (1). For $d>0$ and $\Delta>0$, inequality (3) in the
height bound tends to infinity at a fixed launch as $K$ grows.
For $d=1,2$ this is automatic. If $d=0$, the tail is periodic and
its start equals the rational fixed point of $U_1$ by agreement
modulo all powers of two. This proves the test.

For a concrete example let $a\mapsto ab$, $b\mapsto ubv$,
$u\mapsto u$, $v\mapsto v$, and code $u,b,v$ by $1,1,0$.
After a prefix the parity word is
$\prod_{k\ge1}1^k\,1\,0^k$. Its two joins fail to align, so no
odd-denominator rational has this word even after a finite prefix
change. Other examples can use arbitrary fixed words on either side
of $b$ over fixed letters, with any binary coding. This argument
does not supply a substitution description for an arbitrary escape.

