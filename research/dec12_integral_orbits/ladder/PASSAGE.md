# Summing all downhill runs before testing for a counterexample

**PROPOSED written result.** This uses the [three-fifths graph](GRAPH.md).
Here is a single countable matrix test for both kinds of failure, with
a norm bound on the cost of cutting off the downhill runs. We also give
a version that detects only escape. No spectral exclusion is claimed.

Use the shortcut map \(T(2z)=z,\ T(2z+1)=3z+2\), write
\(S_t=5Q_t-3t\) for the score and let
\[
 h=H_2(3/5)=0.97095059\ldots,\quad r=3^{3/5}/2,\quad
 d=(243/256)^{1/8}<1 .
\]
On the ordinary graph use **all** edges of (2) of GRAPH with both
endpoints in \(V=\{4u-1:u\ge81\}\). The path from source x to y
has duration n and slope \(a=3^{Q_n}2^{-n}\). Define two matrices
with the **target as the row**. Each edge adds the indicated quantity.
\[
 B_s(y,x):\ a^s,\qquad P_s(y,x):\ (y/x)^s .
\]
The first uses the linear part alone. The second uses the physical
ratio including the affine correction. All powers in this note have
real exponent \(s>0\). Matrices act on bounded functions. Stars
act on summable sequences by transpose.

For either matrix write \(K=G+D\), retaining only the edges 1 and 110
in G. Thus G has at most one nonzero entry in each row and column.
For **every \(s>h\)** form
\[
               L=(I-D)^{-1}G=\sum_{k\ge0}D^k G .                     \tag{1}
\]
Then the following hold.

* The series converges in operator norm. Even truncating by *total
  number of ordinary steps* in the downhill part, the omitted norm
  for durations at least N is
  \(O_s((N+1)d^{(s-h)N})\).
* For \(P_s\), a nonzero nonnegative summable solution of
  \(L^*\mu=\mu\) exists **if and only if** there is a positive
  integer missing 1.
* For \(B_s\), the same test is equivalent to existence of an
  escaping positive orbit. One can even allow arbitrary signed
  or complex summable solutions.
* If escape occurs, for every \(|\zeta|=1\) there is a nonzero
  summable solution of \(L^*\mu=\zeta\mu\) for the slope matrix.
  One may take all of them with the same absolute values.

The orientation in (1) counts paths with one uphill edge **first in
physical time**, then k successive downhill edges. All tests are
on the actual unbounded set V. The norm bound permits long downhill
runs to be summed uniformly at **all** heights. It does not justify
cutting off the vertex set. An infinite chain of uphill moves alone
would still be a counterexample.

## 1. Source counts independent of the target

Call a word positive if it satisfies the score requirement in GRAPH (2).
It has nonnegative score on the whole word and negative score on every
nonempty proper suffix. All prefixes therefore have nonnegative score.
The same prefix property holds for concatenations. In a single word
\(a=r^n3^{m/5}\) for \(m\in\{0,1,2\}\). In a downhill word n is either
\(5j\) with \(m=0,\ j\ge1\), or \(5j+3\) with \(m=1,\ j\ge1\).
Consequently the slope of every downhill word is at most \(d^n\).
Indeed it is enough to check length 5 and length 8, then multiply
by \(27/32\) for each further five steps.

For a concatenation of exclusively downhill words, every suffix of
length l has slope at most \(d^l\), by applying the same estimate
to the complete words and the bound \(r^i\) to a partial word of
length i. Here \(r<d\). Hence its full affine form \(ax+c\) has
\[
                 0\le c\le C=\frac1{2(1-d)}.                      \tag{2}
\]
Each odd step contributes half the slope of the suffix following it.
The same bound holds for a single positive word, uphill moves included,
since only proper suffixes are used.

Fix y, total length n, and odd count q. The possible integer sources
are in \([(y-C)/a,y/a]\), of width \(C/a\) independent of y.
Take \(k=\max(0,\lfloor\log_2(1/a)\rfloor)\le n\). On any \(2^k\)
consecutive integers the first k parity bits are a bijection to all
k-bit words. In fact two integers following the same bits through k
steps differ initially by a multiple of \(2^k\), since the multiplier's
numerator is odd. The interval is covered by a bounded number of these
blocks. At least \(3k/5\) ones are required. Thus there are at most
\(O(2^{hk})=O(a^{-h})\) possible sources, by the binomial bound.

For these data each source gives at most one path. Its raw tape is
unique. Starting at the right, stop the first time the running score
is nonnegative after a positive number of steps. This recovers the
last word, hence all cuts by induction. This **unique parsing** is
important even when summing over all possible numbers of edges.
No independence of words or residues has been used.

For an ordinary path in the section, \(y/x\le a/(1-C/320)\) by
(2), and \(C<80\). Hence both choices of weight on the entire path
are \(O_s(a^s)\), uniformly in the number of factors. Multiplying
the source count by this bound gives \(O_s(a^{s-h})\). For downhill
paths sum over at most \(n+1\) odd counts. For a single edge there
are at most three possible scores. We obtain bounded operators and
\[
 \left\|\sum_{k\ge1}D^k\big|_{\text{raw duration}\ \ge N}\right\|_\infty
       \ll_s\sum_{n\ge N}(n+1)d^{(s-h)n}.
\]
The norm denotes maximum absolute row sum, with supremum understood.
This proves the claimed tail, the Neumann identity and (1).
For instance, \(D^k\) uses at least \(5k\) raw steps.

The estimate for the slope matrix even holds with **no** floor or
section condition, with target any element of \(\mathbb Z_3\) and
inverse branches tested only for trit legality. For each fixed n,
all legal inverse choices depend on the target modulo \(3^n\).
Represent that class by a large positive integer and use the same
count. This gives a bounded operator on continuous functions, since
the individual finite sums are continuous and the tails uniform.

## 2. Ordinary support of the transpose

First test \(K^*\nu=\nu\). An atom with nonzero coefficient requires
a nonzero coefficient at some successor. It therefore lies on an
infinite directed walk. Its state is a root by GRAPH, and among
successors only the unique next root can carry a coefficient.
Conversely, any edge into a root has source a root, since all prefix
scores of the edge are nonnegative. Thus **after** this argument
the equation on nonzero coefficients is a scalar identity
\[
             \nu(x)=w(x,Fx)\nu(Fx),                                \tag{3}
\]
where F is the next root and w the chosen edge weight.
Zero coefficients obey the same identity on roots. The off-root
equations then hold automatically. The reasoning also works for
complex coefficients with no positivity assumption.

The set E of all roots satisfies
\[
                  \sum_{x\in E} x^{-s}<\infty \qquad(s>h).         \tag{4}
\]
Indeed, on \([2^k,2^{k+1})\) apply the prefix count just proved.
For physical weights \(x^{-s}1_E(x)\) solves (3), proving the
equivalence for \(P_s\) before elimination of D.

For slope weights a periodic orbit of F cannot carry mass. Its
affine composition fixes a positive integer and has positive
intercept, so the slope product around the cycle is strictly less
than one. An infinite path with any repeated vertex therefore cannot
carry a nonzero coefficient either. Any bounded ordinary orbit has
only finitely many states and forces repetition. An unbounded
ordinary orbit must escape since any return would make it eventually
periodic, and a sequence of distinct positive integers tends to infinity.

Conversely suppose a root x escapes. Put
\[
 U(x)=\prod_{i\ge0:\ T^ix\ {\rm odd}}\frac{3T^ix}{3T^ix+1}.
\]
This is positive here by a short direct argument. Between consecutive
roots x and y every proper nonempty suffix of length l has negative
score. Hence by (3) of GRAPH, for each interior state z at distance
l from y we have \(1/z\le (31/32)^l/y\). All visited roots are
distinct and their reciprocal sum is finite by (4) with \(s=1\).
So the reciprocal sum of all intermediate states is finite too.
This proves the product assertion. On this edge,
\[
                   U(x)/x=a\,U(y)/y .
\]
Therefore \((U(x)/x)^s\) on the escaping roots, zero elsewhere,
satisfies (3) and is summable. A single escape supplies a root by GRAPH.

## 3. Elimination and phases

For the eigenvalue one, take \(\mu=(I-D^*)\nu=G^*\nu\).
Then \(\mu=L^*\mu\), and conversely
\(\nu=(I-D^*)^{-1}\mu\) gives a fixed point for \(K^*\).
Both maps on nonnegative solutions preserve nonnegativity.
The inverse is bounded, so the correspondence preserves nonzero
solutions. In particular \(\mu\) is supported on sources whose
next root is reached by an uphill edge.

For the last assertion work in one escaping component of F, where
two roots are in the same component when their paths merge.
Choose a base root and assign it integer label zero. Along F let
the label increase by one on an uphill step and remain unchanged
on a downhill step. Since paths merge and there is no cycle, this
defines a consistent integer label b even at earlier ancestors.
Multiply \(\nu\) on this component by \(\zeta^{b(x)}\). Then
\(\nu=D^*\nu+\zeta^{-1}G^*\nu\) by (3). Thus
\(\mu=(I-D^*)\nu=\zeta^{-1}G^*\nu\) obeys \(L^*\mu=\zeta\mu\).
Its modulus on uphill sources is exactly the original \(\nu\).
There are uphill sources on the path since strict descent cannot
continue forever on the positive integers.

## 4. Comparison with Haar measure

There is a genuine contraction at exponent one on ternary Haar
space for the full **unrestricted**, uncompressed slope operator B.
It helps identify the gap in applying a spectral argument.
For any physical word w of length n and q ones the inverse domain
has Haar probability \(3^{-q}\), and conditional on it the inverse
source is Haar. Thus its coefficient after integration is \(2^{-n}\).
The sum over words is just the probability of ever crossing the
weak nonnegative boundary in reverse reading order under fair bits.
This probability is strictly less than one. After a first zero
the score is \(-3\), and for \(z=11/10\) the exponential of the
score with base z is a supermartingale since
\((z^2+z^{-3})/2<1\). Stopping at the first crossing or a bounded
time gives crossing probability at most \(z^{-3}\) from \(-3\).
In particular the \(L^1\) norm is at most \((1+z^{-3})/2<0.876\).

This implies no bound of the same size on a point of the ordinary
support. Already the all-ones path gives growth \((3/2)^k\) at
the fixed trit point \(-1\) for k iterations of the uncompressed
matrix. The positivity and support restrictions in the tests
above cannot be dropped in favor of an almost-everywhere test.

The use of homogeneous weights on components has precedents in
[PR 227](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_a/CRITICAL_ATOMIC_EIGENMEASURES_ON_POSITIVE_INTEGERS.md)
and its references. The present clock gives a finite positive
measure even for powers below one and imposes no exponential
growth assumption on an escaping component. The operator estimates
and equivalences in this note are written proofs. The [Lean
file](Ladder.lean) covers the underlying graph reduction.
