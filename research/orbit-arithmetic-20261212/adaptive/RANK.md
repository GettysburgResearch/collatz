# How many distinct shortcut endpoints do binary prefixes produce?

**PROPOSED theorem on paper, with the finite arithmetic in Lean.**
Apply $T(2x)=x,\ T(2x+1)=3x+2$. Throughout, $Q_j(x)$ counts odd
departures in the first j steps. The inputs for the positive-entropy
case are the three qualified results in [CAUSAL §3](CAUSAL.md).

Take a binary word $w_0\ldots w_{n-1}$. Write $P_i$ for the value
of its first i bits, most significant bit first. Count the distinct
affine functions
$$
    m\longmapsto T^i(2^i m+P_i)=3^{Q_i(P_i)}m+T^i(P_i),
                 \qquad 0\le i<n .
$$
Call this count $R_n(w)$. A collision works for **every ordinary
seed m simultaneously** and includes equality of the odd counts.
There is no assumed coloring.

## Sharp count and stability

For any $0\le u\le1$,
$$
      \lim_{n\to\infty}\frac1n\log_2
              \#\{w\in\{0,1\}^n:R_n(w)\ge un\}=1-u.             \tag{1}
$$
There is a unique asymptotic block law at this rate. For each
fixed binary word b of length d, outside a subset with strictly
smaller upper exponential rate the frequency of b is within any
prescribed $\epsilon>0$ of
$$
                 (1-u)2^{-d}+u\,{\bf1}_{b=1^d}.                \tag{2}
$$
The subset and the rate gap may depend on $u,b,\epsilon$.
Equivalently, any family satisfying the constraint and attaining
the exponent concentrates at these frequencies under uniform
sampling. The correlations at different dates in (2) matter.
For example $u=1/2$ gives frequency $5/8$ for 11 and $1/8$
for 10.

There is also a recurrence consequence. Let the input be a
two-sided stationary ergodic digit law of positive entropy.
Mark any subset of times in a jointly stationary manner, even
with extra randomness or with knowledge of the future. Almost
surely every marked time shares a common affine function with
infinitely many earlier marked times and infinitely many later
marked times. Here a pair may use **any common earlier cut**,
possibly depending on the pair. The same holds for a fixed
affine probe $m\mapsto A m+B$ with $A\ge1,B\ge0$ integers,
applied before taking the shortcut steps.

## 1. Composition

For a cut $k\le i$ write $P_{k,i}=[w_k\ldots w_{i-1}]_2$.
For a probe $(A,B)$ its key at that cut is the pair of
coefficients of
$$
  m\longmapsto
  T^{i-k}\big(A(2^{i-k}m+P_{k,i})+B\big).
$$
Explicitly, with $z=A P_{k,i}+B$ this pair is
$(A3^{Q_{i-k}(z)}, T^{i-k}(z))$. Let $R_n^{A,B}$ count distinct
keys for that probe at cut zero. Extending the cut back by j
digits replaces the function $F(m)$ by
$$
       T^j\big(F(2^j m+P_{k-j,k})\big).
$$
This preserves equality, so $R_n^{A,B}$ is subadditive on
concatenation. It is at most n. These facts are proved in
[Rank.lean](Rank.lean), using [Probe.lean](Probe.lean).
For Lean 4.36 with Std, run

~~~sh
output=$(mktemp -d)
lean -DwarningAsError=true -o "$output/Probe.olean" Probe.lean
LEAN_PATH="$output" lean -DwarningAsError=true Rank.lean
~~~

## 2. Vanishing rank rate for positive entropy

For any stationary ergodic positive-entropy law of w,
$$
                   \mathbb E R_n^{A,B}=o(n).                     \tag{3}
$$
In fact the column test in CAUSAL §3 counts **keys** directly.
Use w in place of its v tape and its one probe $(A,B)$.
Among times $0\le i<n$, mark the exceptional visits and the
bad edges of the test with thresholds $H,L$. At the cut $-L$
all nonexceptional visits in a component of two or more columns
have *equal keys*. This follows from equality of the final
intercept and grade there. A singleton component uses at most
$2H+1$ keys, one per slot. Thus the number of keys at cut $-L$
is at most
$$
      \#\text{exceptional visits}+
      (2H+1)(1+\#\text{bad edges}).
$$
To count all $n+L$ visits starting at $-L$, add at most L. By
stationarity the enlarged count has the law of $R_{n+L}^{A,B}$.
Divide by $n+L$ and apply the two mask estimates in CAUSAL §3,
first taking $n\to\infty$, then $L\to\infty$, then $H\to\infty$.
This proves (3). Subadditivity also gives $R_n^{A,B}=o(n)$ on
**every** generic sequence for the law. Indeed for fixed r one
can average the r decompositions into consecutive r-blocks with
different initial phases. The end pieces cost at most $2r$,
so the upper limiting rate is at most $\mathbb E R_r^{A,B}/r$.

For recurrence define $i\sim j$ by equality of keys at some common
earlier cut for the given probe. Composition shows transitivity
and the relation is shift covariant. If a marked time is first in
its class among marked times, that occurrence is distinguished by
a stationary rule. Any two such first occurrences in $[0,n)$ have
different keys at cut zero. Their expected number is at most
$\mathbb E R_n^{A,B}=o(n)$. Stationarity forces their probability
per date to be zero. The same holds for last occurrences. There
are countably many times, proving the assertion.

## 3. Entropy bound and equality

For an arbitrary stationary law $\mu$ on the binary shift write
$$
  r(\mu)=\lim_n\frac1n \mathbb E_\mu R_n
        =\inf_n \frac1n\mathbb E_\mu R_n .
$$
The limit and infimum agree by subadditivity. The rate is affine
under ergodic decomposition by bounded convergence. So is the
entropy rate $h(\mu)$, in bits. We have
$$
                    h(\mu)+r(\mu)\le1 .                         \tag{4}
$$
Indeed on an ergodic component of positive entropy the second
term is zero by (3). The first is at most 1, with equality only
for the fair Bernoulli law. On a component of zero entropy,
$r\le1$. Equality forces the all-ones law. To see this, appending
a zero literally repeats the preceding key for $(A,B)=(1,0)$
by the even shortcut step, so $R_n\le1+\sum_{i<n} w_i$.
Conversely the all-ones law has $r=1$ since
$$
       T^i(2^i(m+1)-1)=3^i(m+1)-1
$$
gives distinct keys. Rank.lean proves this identity and the
lower bound from any leading run of ones. Thus equality in (4)
occurs exactly on mixtures of the fair law and the all-ones law.

## 4. From stationary measures to finite words

For any nonempty collection of length-n words satisfying the rank
constraint, take a uniform word, pad it arbitrarily on both sides
and average its shifts from $0$ to $n-1$, obtaining $\mu_n$.
For fixed d, the phase averaging argument of §2 and its ordinary
entropy counterpart give
$$
 u\le\frac{\mathbb E_{\mu_n}R_d}{d}+\frac{2d}{n},
 \qquad
 \frac{\log_2(\text{collection size})}{n}
       \le \frac{H_{\mu_n}(w_0,\ldots,w_{d-1})}{d}+\frac{2d}{n}.
$$
The second inequality uses entropy subadditivity for each phase
and concavity on averaging block laws. Any subsequential limit
along lengths tending to infinity is stationary. Taking that
limit first, and then the infimum over d, gives $r\ge u$ and
bounds the limiting upper rate by h when the subsequence has
been chosen to attain that rate. Inequality (4) gives the
upper bound in (1). Words beginning with $\lceil un\rceil$
ones, with completely free suffix, give the matching lower bound.

If the upper bound is attained, the limiting measure has $r=u$
and equality in (4), so its d-block law must be (2). A collection
with a one-sided deviation by $\epsilon$ on b would retain that
deviation in every limit, since padding affects only $O(d/n)$ of
the block frequencies. Hence either one-sided exceptional set
has strictly smaller upper exponential rate. Their union does too.

This is a statement about varying binary prefixes, with exact
collisions applying at any common hidden seed. It does not assert
that the future of one fixed positive integer is a prefix path of
positive entropy, nor that two consecutive launches must ever
coalesce. Neither a runaway orbit nor a nontrivial cycle is
excluded by (1).
