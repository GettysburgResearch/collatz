# Exact rates on the slow side with a one-sided clock constraint

**Proposed written theorem.** We give an upper bound for individual
supplied targets. Combining it with [SUPPLIED](../ramanujan/SUPPLIED.md)
gives matching rates for some slower-than-typical ordinary first
arrivals. The upper bound extends the ladder argument of
[LADDER](../noether/LADDER.md) past its real-drift cutoff by encoding
a long excursion with its first few physical parity bits. The entropy
input is [ERGODIC](../surplus/ERGODIC.md), in particular its formula
for the conditional entropy of a stationary gap block.

Use bits throughout. Set
\[
 \gamma=\log_2 3,\quad
 H(a)=a\log_2 a-(a-1)\log_2(a-1),\quad
 B(a)=H(a)-\gamma,\quad
 P(r)=-\gamma-\log_2(2^r-1).
\]
Here \(a>1,\ r>0\). Let \(a_*\) be the root of \(B(a)=0\).
At \(r=H'(a)=\log_2(a/(a-1))\) we have \(P(r)+ra=B(a)\),
and \(P(r)+ru\ge B(u)\) for every \(u\ge1\) by concavity.

Fix parameters satisfying
\[
 \gamma<c<2,\qquad
 \chi=h_2(1/c),\quad C=\chi(c-\gamma),\qquad
 P(r)+rc\ge C,\qquad d=(C-P(r))/r .                             \tag{1}
\]
Here \(h_2\) is binary entropy. In particular \(d\le c\).
There is room for \(r>1\) since \(P(1)+c=c-\gamma>C\).
This strict saving on a long excursion is important for the result.

For a supplied ternary unit \(y\) follow positive gaps backwards by
\(z\mapsto(2^e z-1)/3\), requiring every new state to be a ternary
unit. Write \(S_i\) for the sum of the **first i inverse** gaps and
\(L_i(y)\) for its minimum over legal words of that length, with
\(L_0=0\). For \(t\le A n\), \(A\) fixed, the number of legal
length-n words with \(S_n=t\) and
\[
                  S_i\ge d i-D\quad(0\le i\le n),\qquad D\ge0,
\]
is at most
\[
                    \boxed{\,2^{P(r)n+rt+rD+o(n)}.\,}             \tag{2}
\]
The error is uniform in y, t and D. The same conclusion holds on
positive odd targets by reading the actual integer predecessor
tree. This upper estimate requires no typicality of the supplied
root and imposes only a **lower** bound on inverse clocks.

## 1. The extra saving on a long excursion

Read the word now in **forward** order, writing \(T_j\) for its
prefix sums. Legality through n inverse steps depends only on the
root modulo \(3^{n+1}\), so for counting use any positive odd
representative of that residue. Every inverse edge then gives a
positive odd integer predecessor of exactly the prescribed
valuation, since \(3x+1=2^e y\). The forward odd map is
\(U(x)=(3x+1)/2^{v_2(3x+1)}\).

In a piece of length l with terminal Y and total t, assume
\(T_j\le cj\) for \(0\le j<l\), with the clock restarted at its
left endpoint. There is no bound on the last jump. The possible
starts satisfy
\[
          x=2^t3^{-l}Y-\sum_{j=0}^{l-1}2^{T_j}3^{-j-1}.
\]
They lie in an interval of length at most
\(\sum_{j<l}2^{(c-\gamma)j}/3=O_c(2^{(c-\gamma)l})\).
Take an integer \(k=(c-\gamma)l+O_c(1)\) with \(2^k\) larger
than this length. For large l put \(q=\lfloor k/c\rfloor<l\).
Since \(T_q\le k\), each start's first k shortcut parities
contain at least q ones. Here the shortcut step is \(x/2\)
for even x and \((3x+1)/2\) for odd x.

Two starts with the same k-bit parity word and odd count h have
\(3^h(x-x')\) divisible by \(2^k\), by subtracting the two
iterates. Hence they agree, and the forward dynamics determines
the piece. The binomial tail for \(q/k=1/c+O_c(1/k)>1/2\)
therefore bounds its number of possibilities by
\[
              \sum_{u=q}^k\binom{k}{u}\le 2^{C l+O_c(1)}.         \tag{3}
\]
For instance give each parity word its product probability at bias
\(1/c\), which is at least \(2^{-\chi k-O_c(1)}\) on this tail.
Enlarge the constant for bounded l, using the interval bound.
This proves (3) uniformly even for an arbitrarily large last jump.

## 2. Completing the entropy estimate

Split the forward word at each first later date with
\(T_j-cj\) at least its height at the preceding split. Every
completed piece has total at least c times its length. There
may also be one unfinished piece. In every piece all proper
prefixes satisfy the hypothesis for (3).

Use the uniform law on the counted words and argue along an
arbitrary sequence with \(n\to\infty,\ t\le An\). Omit the
unfinished piece and all completed pieces longer than \(M_n\),
where \(M_n\to\infty\) is chosen slowly as in LADDER §2.
Explicitly pass to a subsequence on which the expected fractions
of dates in completed pieces of each fixed length converge. Take
\(M_n\) so that the expected retained fraction tends to the sum
\(\lambda\) of these limits. Then lengths at a random retained
date are tight if \(\lambda>0\).

Record endpoints and totals of the omitted pieces. This takes
\(o(n)\) bits since there are \(o(n)\) such intervals and the
combined totals are \(O(n)\), by the binomial bounds on lists of
ordered endpoints and compositions. Work in the reverse chain rule
conditional on this record. Each omitted piece has known terminal
from the previously read suffix, so by (3) its entropy costs at
most \(C l+O_c(1)\). For a completed piece of total b this is at
most \(P(r)l+rb+O_c(1)\) by (1). For the unfinished piece it is
at most \(P(r)l+rb+rD+O_c(1)\), since this piece is an initial
segment of the inverse word and \(b\ge dl-D\).

For clarity we give the retained-date argument, including how to
compare means when a large gap escapes in the limit. Suppose
\(\lambda>0\). Mark each retained gap with its position and
piece length and read the law from a uniform retained date,
sampling first the word and an independent uniform date and then
conditioning on retention. Use a dummy symbol outside retained
intervals. Tight lengths, the first moment bound and diagonal
extraction give a two-sided stationary limit. Indeed any fixed
window meets a dummy or an outside endpoint with probability
\(o(1)\) since there are \(o(n)\) omitted intervals. This same
boundary estimate gives asymptotic shift invariance. Every date
in the limit belongs to a finite completed piece, with nonnegative
total excess of the gaps over c.

Let \(u_\xi,h_\xi\) be the gap mean and gap entropy rate of the
ergodic components of this marked law, integrating with their
mixing probability \(\Pi\). The rates refer to the **projection**
onto gaps. We have \(u_\xi\ge c\) almost everywhere by distributing
each gap minus c equally among the dates in its piece. The total
received is nonnegative and the expected absolute mass sent
finite, so summing by relative offsets gives this inequality on
each component of finite mean. Also
\[
  \lambda\int u_\xi\,d\Pi \le
    \liminf_n n^{-1}{\mathbb E}\!\sum_{\rm retained} e_i
\]
by truncation of the nonnegative gaps.

The retained contribution to the reverse chain rule, divided by
n, has upper limit at most
\[
                        \lambda\int(h_\xi-\gamma)_+\,d\Pi .        \tag{4}
\]
Indeed for fixed m use retained m-windows, leaving only \(o(n)\)
retained gaps near the omitted pieces and endpoints. These
leftovers cost \(o(n)\) bits by the total bound. In the reverse
chain rule each known suffix determines the local terminal modulo
\(3^m\), the Syracuse sum of the m gaps read in reverse. Hence
the conditional entropy is bounded by the m-word entropy given
just that sum. Average over the m alignments and use concavity of
conditional entropy to mix positions and records. This bounds
the normalized upper limit by \(\lambda/m\) times the limiting
m-word entropy given the sum, as in LADDER §3. Finite-window
entropies converge since a uniform first moment on positive
integers gives a uniform entropy tail, by comparison with masses
proportional to \(j^{-2}\). Now apply ERGODIC (2) to the reversed
gap process and send m to infinity to get (4).

The entropy bound \(h_\xi\le H(u_\xi)\) follows by comparison with
the geometric law at that mean. Thus
\[
 (h_\xi-\gamma)_+\le P(r)+r u_\xi
\]
by the tangent inequality and \(P(r)+rc\ge0\). By the lower
limit on the retained gap sum, the retained entropy is bounded by
the expected sum of \(P(r)+r e_i\) on its dates plus \(o(n)\)
in the upper-limit sense. For \(\lambda=0\) the retained entropy
is \(o(n)\) by encoding a vanishing fraction of the positions as
a composition, and its budget is nonnegative by completion.
Combining both contributions proves (2).

## 3. Exact guarded rates for ordinary first arrivals

Take \(a>a_*\), \(r=H'(a)\) satisfying (1) and \(d<a\).
If \(t/n\to a\) and \(D_n\to\infty,\ D_n=o(n)\), then the
count in (2) is exactly
\[
                        2^{n B(a)+o(n)} .                         \tag{5}
\]
The same holds with any prescribed positive cap on the real
offset \(\sum_{i=1}^n 3^{i-1}2^{-S_i}\). For the lower bound
[SUPPLIED §3](../ramanujan/SUPPLIED.md) supplies, at any fixed
loss in the exponent, the exact total and a uniform additive
bound on \(|S_i-i t/n|\) for all i. These words meet the
constraint eventually. Send the fixed loss to zero. For a fixed
\(a\) and clocks \(t=an+O(1)\) one can equivalently require a
two-sided deviation \(o(n)\) with any prescribed allowance tending
to infinity.

For the physical version let y be a positive odd unit, take
\(X/y\to\infty\), and set
\[
 n=\left\lfloor\frac{\log_2(X/y)}{a-\gamma}\right\rfloor,\qquad
 t=\left\lceil\log_2(X/y)+\gamma n\right\rceil.
\]
Count \(x\in[X,2X)\) first hitting y at shortcut date t or
\(t+1\), with exactly n odd departures. For each \(1\le i\le n\)
let \(S_i\) be the number of steps from the ith-last odd
departure up to arrival at y. Require \(S_i\ge di-D_n\).
Then the count is
\[
                       (X/y)^{B(a)/(a-\gamma)+o(1)}.               \tag{6}
\]
Indeed for the upper bound strip any initial halvings and
the first odd gap, leaving \(n-1\) legal inverse steps because
an odd successor is a ternary unit. There are only \(O((t+1)^2)\)
choices for these two removed lengths, determining the input
from the remaining path. Use (2) with the remaining total at most
\(t+1\), retaining all its endpoint constraints. For the lower
bound take the words in (5) with offset at most some
\(0<\eta<1/4\). Their odd starting integers are in
\([(1-\eta/y)X,2X)\). Their assigned visits to y are first visits
since every earlier odd state is at least
\((y-\eta)/(3\eta)>y\) by the offset bound, and earlier even
states exceed y as well. Double once those starts below X,
injectively since they were odd. This preserves all the
\(S_i\) and adds just one initial halving. This gives (6).

For example \(c=7/4\) works for \(1.987\le a\le2\), so (6)
includes a range of **slower** first hits than the central
coefficient \(2/\log(4/3)\) in natural logarithms. In fact at
\(a=1.987\) the difference \(P(H'(a))+cH'(a)-C\) exceeds
\(10^{-4}\) bits. As a increases to two it increases, by
\(P'(r)=-2^r/(2^r-1)=-a\) and the decrease of \(H'(a)\).
One can replace d by c in this example by imposing the stronger
lower bound and using the same supplied words.

## 4. Arbitrary supplied rows and the minimum clock profile

Set \(Z_n(y,r)=\sum_w 2^{-r S_n(w)}\) over all legal inverse
words of length n. For parameters (1) with \(r<H'(a_*)\),
let \(d_0=-P(r)/r\). Then
\[
 \begin{split}
   r\max_{i\le n}(d_0i-L_i(y))-o(n)
        &\le \log_2 Z_n(y,r)-nP(r)\\
        &\le r\max_{i\le n}(di-L_i(y))+o(n).                       \tag{7}
 \end{split}
\]
The lower estimate follows by taking a minimizing prefix of
length i and using SUPPLIED on the remaining letters at
\(a=2^r/(2^r-1)>a_*\). Its error is uniform over the choice of
length, since the supremum of absolute errors \(o(k)\) over
\(0\le k\le n\) is \(o(n)\). For the upper estimate take the
displayed maximum without r as D in (2), then sum over
\(t\le A n\). The rest costs at most
\(2^{-rAn/2}(2^{r/2}-1)^{-n}\) by the unrestricted composition
sum, negligible for A sufficiently large.

In particular for any fixed target with
\(\liminf L_i(y)/i>\gamma\), all sufficiently small **positive**
\(r-1\) give exact individual pressure \(P(r)\), since one may
choose c strictly between \(\gamma\) and that lower limit.
The corresponding exact-total rate \(B(a)\) holds there without
imposing the clock constraint. The argument works uniformly
over varying targets with the maximum on the right of (7)
equal to \(o(n)\).

The gap between d and \(d_0\) in (7) is \(C/r\). We do not have
a matching formula throughout this gap. In particular (6) does
not count trajectories with an arbitrarily slow, unguarded final
segment. No uniform stopping bound or exclusion of a divergent
trajectory follows here.

## Lean checks

[Guard.lean](Guard.lean) verifies the excursion code in §1.
For an integer B bounding \(2^{T_j}3^{-j}\) at all proper
prefixes, take \(2^k>l B\). This uses \(O(\log l)\) more bits
than the geometric-sum bound. If \(T_q\le k\) throughout a
family of distinct starts of cardinality N with common final
total and terminal, the checked conclusion is
\[
               N a^q b^{k-q}\le (a+b)^k
\]
for natural weights \(a\ge b\). At \(c=7/4\) take \(a=4,b=3\).
The code is the set of clock positions below k, with no
probabilistic assumption on the inputs. [GuardLog.lean](GuardLog.lean)
checks the strict numerical margin in §3 at \(a=1.987\) using
real logarithms and finite series bounds. Both files replay
under Lean and Mathlib 4.36.0 with warnings treated as errors.
The axiom lists for the displayed theorems are
`propext`, `Classical.choice` and `Quot.sound`. The asymptotic,
stationary entropy and supplied-target arguments are written proofs.
