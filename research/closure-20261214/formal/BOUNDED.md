# Inverse paths with a hard cap on every gap

**PROPOSED written theorem, source-qualified.** Use
$I_g y=(2^g y-1)/3$ on $U=\mathbb Z_3^\times$. Keep only
edges ending in $U$. Fix an integer $K\ge6$. Every gap in the
statements below belongs to $\{1,\ldots,K\}$, including every
transition between pieces. For a positive odd ordinary input
coprime to three, the construction gives actual positive odd
ordinary predecessors throughout.

The distinction from [PR 231, GENERIC][G] is the **hard cap**.
Rare large gaps need not change limiting frequencies or averages.
Here such gaps are forbidden altogether. We use a two-clock
application of [PR 231, PRESSURE][P], the supplied-root
pressure argument of [PR 230, SUPPLIED][S], and an extension
of [Weaver 127 v1, §§4–9][W] to policies acting in blocks.
Logarithms are natural.

## 1. Results

Let $\lambda$ be a stationary law of gaps on the capped alphabet,
with entropy rate $h$ and mean gap $a$. Define a generic path
by convergence of all empirical pattern frequencies to those
under $\lambda$. Use the binary-prefix metric, encoding a gap $g$
by $g-1$ zeros and a one. Words with longest common binary prefix
of length $t$ have distance $2^{-t}$.

* If $h\ge\log3$, **every** $y\in U$ has continuum many generic
  paths. Their set has Hausdorff dimension at least
  $(h-\log3)/(a\log2)$. Equality holds for almost every $y$
  and, when $\lambda$ is ergodic, for every $y$.
* If $h<\log3$, almost every $y$ has no such path. For ergodic
  $\lambda$, even at an exceptional $y$ their dimension is zero.

The upper bounds and the second assertion are inherited by
restriction from GENERIC. The new part is the lower construction.

Here is the finite pressure statement behind it. Group gaps
into disjoint blocks of $b\ge1$ letters, using the alphabet
$\mathcal A=\{1,\ldots,K\}^b$. Given arbitrary real scores
$\ell(u)$ on these blocks let
$$
 Z_N(y)=\sum_{u_1,\ldots,u_N\ \mathrm{legal\ from}\ y}
                      \exp\Big(\sum_{i=1}^N\ell(u_i)\Big).
$$
Then
$$
 \boxed{\quad
 \lim_{N\to\infty}\frac1N\log\inf_{y\in U} Z_N(y)
    = \max_{\rho:\ H(\rho)\ge b\log3}
              \big[H(\rho)-b\log3+\mathbb E_\rho\ell\big].
       \quad}                                                     \tag{1}
$$
Here $\rho$ ranges over all probability vectors on $\mathcal A$.
The same value is the limit of $N^{-1}\log Z_N(y)$ in unit Haar
probability.

For example, take $b=1$ and $\ell(g)=\log(3p(1-p)^{g-1})$.
If the geometric law conditioned on $g\le K$ has entropy
at least $\log3$, (1) gives exactly $\log(1-(1-p)^K)$.
This applies at $p=1/3$ for all sufficiently large $K$.
Thus the cap costs exponentially little in $K$ at this tilt
when **arbitrary** window lengths are allowed. Compare the
joint cap and window bound of [POLICY](POLICY.md).

The smallest limiting average gap achievable from **every**
unit with the hard cap is
$$
             a_K=\min\{\mathbb E_\rho g:H(\rho)\ge\log3\}.         \tag{2}
$$
The minimizing vector has weights proportional to $e^{-t g}$
where $t>0$ makes its entropy $\log3$. Its entropy decreases
strictly from $\log K$ to zero since the derivative is
$-t\,\mathrm{Var}(g)$. The variational assertion follows by
nonnegative relative entropy, and its iid law is realizable
by the first result. If a smaller mean were achievable from
every root, choose an intermediate $c<a_K$. The number of words
with mean at most $c$ is at most
$(n+1)^K e^{n(\log3-\epsilon)}$ for some $\epsilon>0$ by types
and compactness. Each word is legal on a unit Haar fraction
$3^{-n}$, being the image of $U$ under the associated affine
map of grade $n$. Summability excludes infinitely many such
words at almost every root.

## 2. Positive block policies from a supplied unit

A policy assigns probabilities to all legal $b$-blocks from a
state $x$, using $M\ge b+1$ trits and giving each legal block
strictly positive probability. In the finite transition rule,
append $b$ fresh independent uniform trits to the determined
$M-b$ output trits. The finite chain is primitive. In fact
using just gaps through six one can choose the next first trit
arbitrarily at each step using the first two input trits. At
$r$ raw gaps with $r$ a multiple of $b$ and $r\ge M-1$, choose
successive desired first trits, with the last one uniform on
the two units. From an initial $M$-window with independent Haar
tail, these decisions require at most the first $r+1$ trits,
and the unseen tail maps bijectively by a unit affine map to
the trits after the first. Thus one can reach every final
window. All transitions used have positive probability under
the policy in the finite chain. Its stationary window law
extends by a Haar tail to a stationary trit law.

We need uniqueness on the **actual trit space** too. We give
the details of the block adaptation of Weaver's argument.
Use an ergodic stationary two-sided process of actual states
$X_i$ and chosen blocks $A_i$, moving from $X_i$ to $X_{i+1}$.
It suffices to consider extreme stationary probabilities,
whose Markov chains are ergodic. Let $\mu$ be the state law,
$\beta=H(A_0\mid X_0)>0$, and $H_k$ the entropy of $\mu$ on
$k$ trits. Every state has at least two choices. For $k\ge M$,
$$
 H_{k+b}-H_k=H(A_0\mid X_1\bmod3^k)-\beta
                                      \ \downarrow\ bF .
$$
Indeed, given the block, source precision $k+b$ and output
precision $k$ determine one another. Thus $0\le F\le\log3$
and $H_k=kF+o(k)$. Similarly for $W_n=(A_0,\ldots,A_{n-1})$,
$$
 H(W_n,X_n\bmod3^M)=H_{nb+M}+n\beta.
$$
The source window on the right determines all choice
probabilities along a given word, with expected total
conditional entropy $n\beta$. Hence the block label process
has entropy rate $bF+\beta$.

We record the component concentration used below. Given a
source prefix of $k$ trits, let $s_{k,m}$ be the conditional
entropy of the next $m$ trits at that particular prefix. For
every $\varepsilon>0$ there exists a fixed large $m$ such that
$$
          \mu\{|s_{k,m}/m-F|>\varepsilon\}<\varepsilon
                             \quad\text{for all large }k.        \tag{3}
$$
For a proof let $\mathcal G_i$ be the entire past of blocks
strictly before $i$, and $J_{i,k}$ the negative log conditional
mass of the actual $k$-trit cylinder of $X_i$ given $\mathcal G_i$.
Bayes' rule and the same block bijection give, for $k\ge M$,
$$
 J_{i,k+b}=J_{i+1,k}
          +\log\Pr(A_i\mid X_i)-\log\Pr(A_i\mid\mathcal G_i)
$$
at the realized labels. The increment is integrable with mean
$bF$. By the ergodic theorem $J_{0,k}/k\to F$ in $L^1$,
since iterating down to precision in $[M,M+b)$ leaves a term
of bounded mean. For $k=nb+d$, $M\le d<M+b$, condition on
the source prefix and $W_n$. The remaining source tail is
independent of the chosen word given that prefix. It becomes
the output tail above $d$ by a unit affine bijection. The
conditioning pair is equivalent to $W_n,X_n\bmod3^d$.
Hence the distribution of $s_{k,m}$ equals the distribution
of the entropy of the next $m$ digits of $X_0$ given its first
$d$ digits and the preceding $n$ blocks. For fixed $d,m$ these
conditional vectors converge by the martingale theorem.
Their limiting entropy is
$\mathbb E[J_{0,d+m}-J_{0,d}\mid\mathcal G_0,X_0\bmod3^d]$.
After division by $m$ this tends to $F$ in $L^1$ as $m$
increases. Choose $m$ first and then $n$ large, using the
finitely many possible $d$. This proves (3).

Suppose $F<\log3$. Record $B=X_0\bmod3^{nb+M}$ and the total
gap sum $S$ in $W_n$. Conditional on $(B,S)$ the output is
a sum of independent terms
$$
 X_n=3^M2^S Z+(2^S B-C(W_n))/3^{nb},\qquad
 X_0=B+3^{nb+M}Z,
$$
where $B$ uses ordinary representatives and
$C(w)=\sum_{i=1}^{nb}3^{i-1}2^{S-g_1-\cdots-g_i}$.
Call these terms base and noise. At fixed total the integer
$C$ determines the word by successive binary valuations,
and $0<C<2^{Knb}$ by geometric summation. At depth $L=Knb$
the noise thus determines the word under the conditioning.
Its mean entropy at that depth is at least
$n\beta-\log(Knb+1)$, by the choice entropy given $B$
and the cost of $S$.

At each depth $i\ge M$, a component of the base corresponds
to a source component at depth $nb+i$, with the next $m$
digits permuted. Averaging over the conditioning and lower
base trits therefore recovers the component entropy distribution
in (3). We recall why this forces entropy growth.

* At levels $M\le i<L$, consider the conditional entropy of the
  next noise trit given its lower $i$ trits. With threshold
  $\alpha=\beta/(4Kb)$, the sum of probabilities of having this
  entropy at least $\alpha$ is at least
  $[n\beta-\log(Knb+1)-M\log3-L\alpha]/\log3$ by the chain rule.
* Choose $\varepsilon$ in (3) less than both
  $(\log3-F)/2$ and $\beta/(4Kb\log3)$. Requiring in addition
  base component entropy at most $m(F+\varepsilon)$ costs at
  most $\varepsilon L$ in this sum. There remain $\gg n$
  overlaps in expectation.
* On each overlap the entropy of the sum of the two next
  $m$-digit components exceeds that of the base by at least
  a fixed $\delta>0$. Indeed on $\mathbb Z/3^m\mathbb Z$,
  equality under convolution would force invariance of the
  base under a difference in the noise support prime to
  three. This forces the uniform distribution. Compactness
  gives the strict gap. Conditioning separately on both lower
  prefixes gives precisely such a convolution up to a carry,
  and conditioning only on the sum's lower prefix can only
  increase the averaged entropy.

Write $g_j$ for the mean entropy gain of output over base
at precision $j$, conditional on $(B,S)$. Its increments
are nonnegative by the last argument with $m=1$.
The overlaps give $\sum_{M\le i<L}(g_{i+m}-g_i)\gg n$.
But the left hand side is at most $m g_{L+m}$, while
$$
 g_{L+m}\le H_{L+m}-H_{L+m+nb}+H_{nb+M}=o(n).
$$
Here the base entropy was computed by dropping the known
source prefix, and stationarity bounds the unconditioned
output entropy. This contradiction proves $F=\log3$.

Now each $H_{k+b}-H_k$ for $k\ge M$ must equal $b\log3$.
All digits beyond the first $M$ are therefore fresh under
$\mu$. Finite uniqueness identifies this law. This proves
uniqueness on $U$ by ergodic decomposition. Uniform Cesàro
convergence of expected continuous tests follows by compactness
and the Feller property, since any contrary sequence of
occupation laws would have a stationary limit. Bounded
continuous state and block tests also have empirical averages
converging in probability uniformly in the starting unit.
Indeed first choose a fixed large time chunk with the desired
uniform expectation bound. Subtract conditional means in
successive chunks, using the bounded martingale-difference
variance bound, and drop the incomplete final chunk.


## 3. The pressure at a supplied unit

Let $P$ be the supremum of $\beta+\mathbb E\ell(A_0)$ over
positive policies of §2, with arbitrary finite window. These
quantities use their stationary laws. Gibbs' inequality gives
$$
                 \liminf_N \frac1N\log\inf_y Z_N(y)\ge P,
$$
since the expected total score plus block-choice entropy
per step converges uniformly from supplied roots by §2.

Conversely let $m_j(N)$ be the Haar mean of $\log Z_N$ on
unit trit $j=1,2$. The two means differ by a bounded amount.
Indeed one initial $b$-block using just gaps through six can
reach either trit, using only the first $b+1$ input trits
and leaving the subsequent Haar tail fresh. Therefore
$$
  \min\ell +m_i(N)\le m_j(N+1)\le m_j(N)+\log\sum_u e^{\ell(u)}
                         \qquad(i,j=1,2),
$$
where the upper bound comes from dropping the final block.

For completeness we verify the flow comparison of
[SUPPLIED §1][S] here with $b$-blocks. On a window of
$Nb+1$ trits choose a legal $N$-block plan with probability
proportional to its weight in $Z_N$. Use fresh trits after
each block. Begin with Haar tails above the first trit.
At the end of the plan the tail above the new first trit is
again Haar and independent of that trit, since all decisions
used just the initial window. Take a stationary two-class
mixture at plan boundaries. The averaged state and action
flow over the $N$ steps is a stationary flow for the fresh
finite rule. Its conditional choice entropy is at least the
plan entropy divided by $N$. Indeed condition further on the
position, the initial window and the previous choices.
The new digits disclosed along the way were independent
of the stored plan, so the chain rule gives the assertion.
The average objective is thus at least $\min_i m_i(N)/N$.
Mix with an arbitrarily small fraction of an everywhere
positive stationary flow, available by §2. Finite entropy
continuity gives $P\ge\min_i m_i(N)/N$.

This proves convergence of the infimum and of both normalized
class means to $P$. Subtraction of the infimum then gives
convergence in Haar probability. In a stationary flow the
window and chosen block, plus the fresh $b$ trits, are
equivalent to the new window and the chosen block. Hence
$$
            \beta+b\log3=H(A_0\mid X_1\bmod3^M)
                              \le H(A_0).
$$
This proves the upper bound of (1).

## 4. Matching the entropy bound with two clock values

Take any probability vector $\rho$ on $\mathcal A$ with
$H(\rho)>b\log3$. We use the following consequence of
[PR 231, PRESSURE][P] and [AC §§1–2][A]. For iid clocks
of a single physical length $d$, let each clock have trit
grade $j$ and an integer digit uniformly drawn from its list
of size $L_j$, plus an independent fair displacement of
either zero or $2^{d-2}$. The map is
$z\mapsto(D+3^j z)/2^d$ with this final digit $D$.
It suffices here to take two distinct positive grades at
most $d$ and lists with distinct elements modulo $2^d$.
If
$$
              \mathbb E(j\log3)<\min(d\log2,\mathbb E\log L_j),
                                                                    \tag{4}
$$
then the limiting trit law has an absolutely continuous density.
Indeed the extra squared mask is
$\cos^2(\pi 2^{d-2}x)$, whose ones occur only at dyadic phases.
The clock has nonconstant grade and positive mean real drift.
PRESSURE gives rapid decay of a fixed positive moment of
the primitive lift sum. By AC this sum equals the squared
$L^2$ norm of the conditional density increment through
that many blocks, with reversed clock list. Reversal preserves
the iid law. The norms are therefore summable almost surely
by using sufficiently high polynomial thresholds in Markov's
inequality and Borel–Cantelli. The conditional density
converges in $L^2$ and defines the conditional law by testing
cylinders. Mixing gives absolute continuity.

We construct the two lists using only permitted gaps.
Take $m$ blocks with prescribed integer counts adding to $m$
and proportions tending to $\rho$, in all possible orders.
Let $L$ be the resulting number of words. Then
$\log L=mH(\rho)+o(m)$ and all have a common total.
Prepend $2b$ gaps consisting of a fair pair $(1,2)$ or
$(2,1)$ followed by ones. Append independently either
$b$ twos or $2b$ ones, with equal probabilities.
The physical total $d$ is fixed. The grades are
$j=(m+3)b,(m+4)b$.

For each choice of suffix, fix the initial pair to $(2,1)$
to form its list of $L$ translations
$D=\sum_{i=1}^j 3^{i-1}2^{d-g_1-\cdots-g_i}$.
They are distinct modulo $2^d$ by the same successive
valuation argument, since all exponents are below $d$.
Changing the pair to $(1,2)$ adds exactly $2^{d-2}$.
For sufficiently large $m$ we have $\log L>j\log3$ for
both grades, giving (4) also since $\log L\le d\log2$.

Read iid copies of this construction. At their infinite
trit address all actually sampled gaps are legal because
the remaining tail is always a unit. Let $N$ count ordinary
$b$-blocks. For any fixed $\epsilon>0$ take $m$ sufficiently
large. Every realized prefix of $N$ blocks, as $N\to\infty$,
has score at least
$N(\mathbb E_\rho\ell-\epsilon)$ and probability at most
$\exp(-N(H(\rho)-\epsilon))$. Indeed only a bounded number
of extra blocks per group were used and the final incomplete
group costs $O(m)$ blocks. For the probability bound,
each complete group costs a factor at most $1/L$.
The parsing is unique because the first suffix gap is
two or one according to which suffix was used.

The event that $N^{-1}\log Z_N$ exceeds $P+\epsilon$ has
vanishing probability for the sampled address by absolute
continuity and §3. On the other hand, there are at most
$3^{Nb+1}$ input cells needed for legality. The probability
that the sampled prefix belongs to a cell supporting fewer
than $\exp(N(H(\rho)-b\log3-2\epsilon))$ distinct realized
prefixes is at most $3 e^{-N\epsilon}$ by the prefix bound.
A cell meeting both good tests exists for large $N$.
Comparing its total score weight to $Z_N$ gives
$$
                P\ge H(\rho)-b\log3+\mathbb E_\rho\ell-4\epsilon .
$$
Let $\epsilon$ decrease to zero. Mixture with a small
uniform component handles $H(\rho)=b\log3$. This proves (1).

## 5. From a score to a full process

Take first a positive vector $\rho$ on blocks with
$H(\rho)>b\log3$. Set $\ell(u)=\log\rho(u)$.
The maximum in (1) is then $-b\log3$, attained uniquely by
$\rho$. For positive policies whose stationary objectives
approach that maximum, the stationary block marginals tend to
$\rho$ and $\beta\to H(\rho)-b\log3$. Indeed the distance in
objective from the maximum is the sum of two nonnegative
terms, the relative entropy of the marginal against $\rho$
and $H(A_0)-\beta-b\log3$.

Fix a small tolerance $\epsilon>0$. Under one sufficiently
good policy, uniformly from every supplied unit, with
probability at least $1/2$ for all sufficiently large $N$,
the empirical block frequencies lie within $\epsilon$ of
$\rho$ in total variation and the realized word has probability
at most $\exp(-N(H(\rho)-b\log3-\epsilon))$. This uses §2 for
the frequency indicators and the bounded negative log choice
probability. Thus each root has a corresponding list of at
least $\tfrac12\exp(N(H(\rho)-b\log3-\epsilon))$ such words.

Given a stationary law $\lambda$ with $h\ge\log3$, specify a
finite list of pattern tests and a tolerance. Choose $b$ large
enough that patterns crossing block boundaries contribute
negligibly. The $b$-letter marginal of $\lambda$ has entropy
at least $bh$. Mix it with a small positive fraction of the
uniform law on $\mathcal A$ to obtain the $\rho$ just used,
without reducing that entropy. This gives the prescribed
statistics to the requested tolerance by averaging the counts
within blocks. Consequently for arbitrarily small $\epsilon'>0$
and arbitrarily large fixed raw lengths $n=Nb$, every root
has a list of at least
$\exp(n(h-\log3-\epsilon'))$ legal words meeting the tests.
We can also require at least two words, by taking the policy
accuracy smaller than the strict entropy surplus.

Finally take a succession of such lists of lengths $n_i\to\infty$
and tolerances decreasing to zero, exhausting the finite tests.
Use each type a sufficiently large finite number of times
before switching, with at least $i n_{i+1}$ gaps accumulated
before type $i+1$. At each boundary use the list at the actual
unit reached. Every history is generic. The incomplete last
piece is negligible, and the boundary effects vanish. Distinct
histories give distinct paths and at least two choices occur
at every boundary. With uniform independent choice given the
current list, each cylinder through $s$ complete gaps at a
piece boundary has mass at most
$\exp(-s(h-\log3)+o(s))$. Its binary length is $as+o(s)$,
and the next piece contributes at most $K n_i=o(s)$ bits
when of type $i$ at large stages. The mass distribution
bound gives the claimed dimension. No assertion on a fixed
positive **forward** trajectory follows from this inverse
construction.

[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/GENERIC.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[A]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
[W]: https://rstation.ai/problems/collatz/papers/127/v1
