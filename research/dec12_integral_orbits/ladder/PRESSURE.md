# The exact norm growth of the downhill and passage operators

**PROPOSED, source-qualified written theorem.** All definitions of
[the graph](GRAPH.md) and [the passage operators](PASSAGE.md) apply.
The only outside mathematical input beyond standard probability and
entropy facts is the proposed stationary gap theorem of PR 231,
specified below. Here and throughout, the shortcut map is
\(T(2z)=z,\ T(2z+1)=3z+2\). Norms are maximum absolute row sums,
using a supremum on infinite sets.

For the ordinary **slope** matrix at exponent one, with both endpoints
in \(V=\{4u-1:u\ge81\}\) and the floor 320 throughout, the radii are
\[
 \boxed{\qquad
 \rho(D)=243/256,\qquad \rho(G+D)=3/2,\qquad
 \rho((I-D)^{-1}G)=3/2 .
 \qquad}                                                        \tag{1}
\]
Here \(\rho(A)=\lim_k\|A^k\|^{1/k}\). All three equalities also hold
for the ordinary **physical** weights \(y/x\). They are unaffected by
whether or not a counterexample exists.

For example, the tail \(\sum_{k\ge R}D^k\) has norm
\((243/256)^{R+o(R)}\), even allowing an unrestricted total raw
duration. The count R is the number of completed drops. The weaker
direct duration estimate in PASSAGE is used to prove (1).

There is also a concentration statement. In k passages (one uphill
move followed by any number of drops per passage), sum the weights
of all paths with at least \(\epsilon k\) passages other than the
single odd step. Uniformly over the final vertex, the sum is
\[
                O_{\epsilon}((3/2)^k e^{-c_\epsilon k})
                       \qquad(0<\epsilon\le1).                  \tag{2}
\]
In particular, a worst-case row of the k-th power is exponentially
dominated by paths spending almost every passage on just one rule.
This does not imply that an escaping component must have that pattern.
The fixed-point tests on the transpose in PASSAGE take place at
eigenvalue one, below the growth in (1).

## 1. A pressure formula for reverse words

Read bits in reverse time. Each allowed finite binary word ends in
a one, so it consists of positive gaps \(g_1,\dots,g_q\), each giving
\(g_i-1\) zeros followed by a one. The total raw length is n.
For a current trit state \(Y\in\mathbb Z_3\), a gap g is legal when
\(2^gY-1\) is divisible by three, in which case the next state is
\((2^gY-1)/3\). Each word w is legal on one cylinder modulo \(3^{q(w)}\).
The full inverse branch is a bijection from this cylinder onto
\(\mathbb Z_3\). Haar measure conditional on the cylinder is carried
to Haar measure by the branch.

Let \(\mathcal A\) be any countable prefix-free family in this
reading order. Give each word a positive weight \(b(w)\), independent
of Y. Assume that for some positive \(\eta,C\)
\[
 |\log b(w)|\le C n(w),\qquad
 \sup_Y\sum_{w\ {\rm legal\ at}\ Y} b(w)e^{\eta n(w)}<\infty.      \tag{3}
\]
Use natural logs. Let A sum over legal words, multiplying the value
of the input function at the next state by the word weight. Then
\[
 \boxed{ \rho(A)=\max\big\{\sup_w b(w),\
                    \sum_w b(w)3^{-q(w)}\big\}. }                \tag{4}
\]
To get the first lower bound repeat a given word k times and choose
a state in its nonempty cylinder. For the second integrate \(A^k1\)
against Haar. For the upper bound we can assume the alphabet is
nonempty.

### Weighted paths and a stationary limit

Choose a starting state with row sum at least half the maximum at
power k. On the legal k-word lists use probability proportional to
the product of the b's. Denote the resulting row sum by \(Z_k\).
The mean total raw duration is \(O(k)\). Indeed its exponential
moment at \(\eta\) is at most the k-th power of the row bound (3)
divided by \(Z_k\), and a single repeated word bounds \(Z_k\)
exponentially from below. Use Jensen's inequality. In particular
the path entropy is finite, since binary strings with k cuts and
given total length l number at most \(4^l\). We have
\[
 \log Z_k= H(W_0,\ldots,W_{k-1})
                         +\sum_{i<k}\mathbb E\log b(W_i).          \tag{5}
\]

At each date i record the state \(Y_i\) and word \(W_i\). Pad the
list on both sides with a fixed word and a fixed state. Choose a
uniform date of the list as origin and pass to a weak subsequential
limit on the space of two-sided lists. Tightness follows at each
coordinate by the mean length bound and compactness of the state
space, then for all coordinates using summable tail tolerances.
This yields a stationary law of finite mean length. The legal branch
relations pass to the limit since membership is clopen for each
word, the branch is continuous on its domain, and only the end of
the list could violate the relation. The state at each index is
determined by its entire future word sequence, by nested trit
cylinders of increasing depth.

Write \(\mathcal P\) for the entire strict word past in this law.
Then
\[
           \log\rho(A)\ \le\
             H(W_0\mid\mathcal P,Y_0)+\mathbb E\log b(W_0).       \tag{6}
\]
Here the unbounded alphabet requires care. In (5) expand entropy
by the chain rule. Conditional on the full prefix of the sampled
list, the current trit state is known. Merge all words longer than
R into one symbol. If their conditional probability is p, the
removed entropy plus the removed expectation of log weight is at most
\[
 p\log\sum_{w:\ n(w)>R,\ {\rm legal\ at}\ Y_i} b(w)\le0
\]
for R sufficiently large, by (3) and the entropy bound for weighted
choices. For \(p=0\) the removed contribution is zero. For the
remaining finite symbol one may condition on only the preceding r
merged symbols and the first d trits of \(Y_i\). All are known from
the prefix and the date. Now average over dates, drop the date from
the conditioning, and take the weak limit. Conditional entropy of
these finite variables and the expectation of the retained log weight
pass to the limit. Send R to infinity at fixed r,d. The cost in
entropy of undoing each merge tends to zero in the limiting law by
finite single-word entropy, and log weight is integrable by (3).
Finally let r,d tend to infinity by convergence of conditional
entropy. This proves (6) without interchanging a limiting path law
and an unbounded expectation.

### Entropy per word on an ergodic component

The ergodic component is measurable from the strict word past, by
backward time averages of cylinders. The states are determined by the
words. Thus the right of (6) averages the corresponding expressions
over ergodic components. Fix one with finite mean duration and write
\(h=H(W_0\mid\mathcal P)\), \(c=H(W_0\mid\mathcal P,Y_0)\).
We claim
\[
                      c=(h-\mathbb E q\log 3)_+.                 \tag{7}
\]
We give the time change explicitly since the number of gaps is
variable. Expand every word into its gaps, marking its last gap.
For any test on the expanded two-sided list, take its expected sum
over the \(q(W_0)\) choices of origin inside word zero and divide
by \(\mathbb E q\). This law is stationary by telescoping, and
ergodic since a gap-invariant event restricts at word starts to a
word-invariant event and is constant along the intervening shifts.
The unmarked gap process has finite mean
\(\mathbb E n/\mathbb E q\) and finite entropy per symbol.

The marked entropy rates, without and with the current trit state in
the conditioning along with the strict marked past, are respectively
\(h/\mathbb E q\) and \(c/\mathbb E q\). Indeed a marked past
identifies the completed words and the partial prefix in the current
word. At a given offset the expansion gives exactly the original law
conditioned on reaching this offset and on those data. The state
there and the state at the word start determine each other given
the intervening gaps. Apply the entropy chain rule within each
word and average the resulting information over its offsets. For
unbounded lengths this follows first by stopping after l gaps
(with a terminal symbol on shorter lists), then by increasing l.
The complete marked gap representation is one-to-one.

Both rates are unchanged if the marks are erased. On a string of r
gaps the first word start in the string, or its absence, determines
every mark except possibly that on the last gap, using prefix
freeness. This costs at most \(\log(2(r+1))\). For the rate with
state use
\[
 \frac1r H(G_0,\ldots,G_{r-1}\mid Y_0)
   =\frac1r\sum_{i<r} H(G_i\mid G_0,\ldots,G_{i-1},Y_i).
\]
Here G stands for either gap alphabet. The equality follows from
the invertibility given the past gaps. By stationarity the right
side converges to the rate conditioned on the infinite past and
current state. The cost of the marks remains sublinear even given
\(Y_0\).

Now apply [PR 231, ERGODIC (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md)
to the unmarked stationary ergodic gap process. Its state is precisely
the required series \(\sum_{j\ge1}3^{j-1}2^{-g_1-\cdots-g_j}\).
Multiplication by \(\mathbb E q\) gives (7).

If \(c=0\), the contribution in (6) is at most \(\log\sup b\).
Otherwise by (7) it is
\[
 h+\mathbb E\log(b(W_0)3^{-q(W_0)})
   \le H(W_0)+\mathbb E\log(b(W_0)3^{-q(W_0)})
   \le \log\sum_w b(w)3^{-q(w)} .
\]
Both bounds survive averaging. This proves (4).

## 2. Applying the formula to the ordinary graph

Use as alphabets the single drops, the single edges, or the reverse
words comprising zero or more drops followed by one uphill edge.
They are prefix-free. In the last case the first uphill edge parsed
in reverse ends the word. Use slope weights \(b=3^q/2^n\).
Condition (3) for the single edges follows from the duration tail
in PASSAGE. For the last alphabet use the same estimate on the
whole run of drops and then the bounded lengths and weights of
uphill edges. These estimates hold uniformly on the trits,
as shown there. Multiplying the weights by any bounded factor
bounded away from zero also satisfies (3).

For the slope weights, each fixed power has **exactly the same
norm** on the ordinary graph as on the trits. One inequality is
restriction. For the other, take any finite selection of legal
lists in a row. Choose a positive integer target with the same
trit residue through the largest grade, also \(3\bmod 4\), as
large as needed. Each inverse odd branch yields an odd integer
when the trit condition holds, and each inverse even branch yields
an even integer. All intermediate states exceed 320 for a sufficiently
large lift since the slopes are positive. Each physical word of
length at least two starts with 11, so its source is \(3\bmod4\).
A one-step word 1 ending at an odd target also starts at a source
\(3\bmod4\). Thus every required section condition holds
simultaneously. Taking the supremum over finite selections proves
the equality. This argument works for other weights depending
only on the word as well.

For D the largest single slope is \(243/256\), attained at duration
eight, for instance by the physical word 11111000. For K and L
it is \(3/2\), attained by 1. The Haar contribution of each word
is \(2^{-n}\). Write \(H_D\) for this sum over D. The sum for K
is \(5/8+H_D<0.876\) by PASSAGE §4, where \(5/8\) comes from
the two words 1 and 110. The sum for L is
\((5/8)/(1-H_D)<1\). Thus the first term in (4) wins all three
times. For L one can even multiply the weight of every passage
other than the single 1 by \(t=51/50\). Its new slope weight is
at most \(t\max(9/8,(3/2)(243/256))<3/2\). The Haar term increases
by at most a factor t. So the radius remains \(3/2\).

## 3. Physical weights and loops

For the three alphabets, including L with the additional t factor,
let B and P denote the slope and physical operators respectively.
Every word has affine form \(y=ax+c\) with \(0\le c\le C<80\)
as in PASSAGE. For a whole passage the same bound applies because
every proper suffix is a run of drops possibly preceded by a proper
suffix of an edge, with slope at most \(d^{\text{length}}\).
Hence the ratio of the physical and slope weights on one word is
\(1/(1-c/y)\), irrespective of the t factor.

On a path of **distinct graph vertices** \(x_0,\ldots,x_k\) the
product of these ratios is bounded by one absolute constant.
Indeed among the vertices in \([2^j,2^{j+1})\), all except at most
j have j or more raw steps still to go. Each such vertex starts
a raw tape with at least \(3j/5\) odd departures in its first j
positions. This follows from nonnegative prefix scores within a
word and at every concatenation. Distinct vertices in this octave
have different j-bit parity tapes. Thus
\[
       \sum_{i=0}^k \frac1{x_i}
          \le \sum_{j\ge0}2^{-j}(j+2^{jH_2(3/5)})<\infty .
\]
Use \(-\log(1-c/y)\le 2C/y\). In particular D, which is strictly
decreasing, needs no further argument.

For K or L call a vertex live if an infinite walk starts there.
Any path ending at a live vertex has only live vertices. Every
live K vertex is a root and has a unique edge into the live set,
by GRAPH. A live L vertex must in addition use an uphill edge next
on the root chain. From it the entire next passage ending at a live
L vertex is forced, since each subsequent drop is forced until
the first next uphill source. There cannot be an infinite run of
strict drops. This proves the same uniqueness for L, including
the choice of its duration.

In a finite walk, any repeated vertex is live by repetition of
the intervening loop. Its live initial portion is deterministic,
and after leaving the live set there is no repetition. In the
live portion erase the full laps of its single cycle if present,
leaving a path of distinct vertices. Given the erased path, the
number j of edges erased and an insertion position, the full walk
is determined, because all erased edges are live. Physical weights
telescope on the full laps, giving one apart from at most \(t^j\)
in the tilted case. It follows for K and L, taking \(t=1\) when
untilted, that
\[
 \|B^k\|\le\|P^k\|\le C'(k+1)\sum_{j=0}^k t^j\|B^{k-j}\|.
\]
Since \(t<3/2\), taking k-th roots proves (1) also for P and
gives the tilted L radius \(3/2\). Removing the tilt on the
specified paths costs \(t^{-\epsilon k}\), proving (2), for
example with \(c_\epsilon=(\epsilon/2)\log(51/50)\).

The same argument for D gives concentration on duration eight.
One can multiply all other slope weights by \(51/50\) because
their maximum before tilting is \(27/32\). The comparison of
physical and slope weights on simple paths is unchanged.

All assertions in this note are written proofs. The general
pressure formula uses the stationary projection result, and the
physical comparison uses no hypothesis on the existence or number
of positive cycles. The selection of an arbitrarily large lift
in §2 is for a *finite* family of lists only.
