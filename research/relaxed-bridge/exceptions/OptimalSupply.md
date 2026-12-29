# Reaching the entropy threshold with prescribed inverse targets

**Explore · PROPOSED, source-qualified.** The new ingredients are
the square-integrable law in [Blocks](Blocks.md) and a finite
search before each selected word. The search allows the coding
density to vanish on part of the space. The supplied-state
step uses [Weaver, Paper 127 v1, Theorems 1 and 5][weaver].
The method of passing from conditional code entropy to a finite
controller comes from [Tilted entropy transfer][tilt] and
[Weaver §12][weaver]. No effective thresholds are obtained.

## 1. Scope and formulas

All logarithms here are natural. Put
$$
  H(a)=a\log a-(a-1)\log(a-1),\qquad H(a_*)=\log3,\qquad
                   \theta_*=1/a_* .
$$
The unique solution above one is
$a_*=1.64179412077\ldots$, $\theta_*=0.60908976792\ldots$.
Indeed $H$ increases strictly from zero to infinity. We have
$a_*>\log_2 3$, since $H(a)\le a\log2$ with equality only at
$a=2$.

Use $U=\mathbb Z_3^\times$ and normalized Haar probability $h$
on $U$. A letter $g\ge1$ at $y$ is legal if
$I_g y=(2^g y-1)/3$ lies in $U$. For a word $w=(g_1,\ldots,g_n)$,
apply the letters in order, requiring legality throughout.
Put $S(w)=\sum_i g_i$. From a positive odd integer unit, every
state along such a word is a positive odd integer unit. Reversing
the word gives exact ordinary odd returns. In particular different
words of the same length from a fixed such target have different
launches by deterministic forward valuations.

The proposed main conclusion is the following. For **each**
$a>a_*$ and $\varepsilon>0$, all sufficiently large $n$ and
**every** $y\in U$, there are at least
$$
            \exp(n(H(a)-\log3-\varepsilon))                      \tag{1}
$$
legal length-$n$ words with $|S(w)/n-a|<\varepsilon$.
All letters can be bounded in terms of $a,\varepsilon$ only.
[Coefficient](Coefficient.md) applies this to first visits in
ordinary positive trajectories. Statement (1) is a lower
bound, with no exact-total requirement.

## 2. A positive-measure source of words

Fix small $\delta>0$. Choose a large integer $b$ and $u$ the
nearest integer to $ab$. Take **all** compositions of $u$ into
$b$ positive parts as the digit dictionary of Blocks. Then
$$
 \frac ub\to a,\qquad
       \frac1b\log M=\frac1b\log\binom{u-1}{b-1}\to H(a)
$$
by Stirling's formula. Require errors $<\delta$ and
$M>3^b$. Hold $b,u$ fixed thereafter.

Use the random concatenation from Blocks. The coded point $Y$
is a unit, and the inverse letters successively erase the gaps
of the code. Let $\rho$ be the density of $Y$ relative to $h$,
supplied by [Blocks (2)](Blocks.md). On deleting $k$ whole
blocks, $N=kb$ letters, the new point $Y'$ has the same law.
For any prescribed $k$ dictionary digits, concatenate them to
a word $w$. Given $Y=y$, its conditional probability is
$$
            3^N M^{-k}\frac{\rho(I_w y)}{\rho(y)}                \tag{2}
$$
on legal words, for almost every sampled $y$, and zero on
illegal words. Indeed the coding map from the suffix is affine
of slope $3^N2^{-ku}$ and sends $U$ bijectively onto the legal
source cylinders for $w$. Its Jacobian in additive Haar measure
is $3^{-N}$. This gives the formula simultaneously for all
counts and words by change of variables.

The quantity $\log\rho$ is finite almost surely under the
sampled law. Thus $(\log\rho(Y')-\log\rho(Y))/N\to0$ in
probability. Except on a set of sampled sources of measure
tending to zero, at least half of the conditional mass is
therefore on words with probability at most
$\exp(-N((\log M)/b-\log3-\delta))$. All these words have
total $ku$. Let $G_N$ be the set of sources with at least
$$
                     \exp(N(H(a)-\log3-3\delta))                 \tag{3}
$$
legal words from this dictionary. For large $k$ we have
$\Pr(Y\notin G_N)\to0$. The test for $G_N$ uses only the first
$N+1$ trits. Put $A=\{0<\rho<\infty\}$. We get
$$
                   h(A)>0,\qquad h(A\setminus G_N)\to0 .         \tag{4}
$$
For example, restrict first to $\rho\ge\epsilon$ and then send
$\epsilon\downarrow0$. Nothing here gives $h(G_N)\to1$.

## 3. Searching for a good source

Let $P_6$ choose uniformly among legal letters through six.
It has exactly two choices at each unit. By Weaver Theorem 1
the unique stationary law is $h$. In particular, from $h$ the
probability of avoiding $A$ throughout times $0,\ldots,L$ tends
to zero as $L\to\infty$. Here is one proof. The probability
$f$ of avoiding it forever satisfies $0\le f\le\mathbf1_{U\setminus A}$
and $f\le P_6 f$. Stationarity gives equality almost everywhere,
and equality in the integrated quadratic Jensen inequality gives
$f(Y_1)=f(Y_0)$ almost surely under stationarity. A nontrivial
level set would support another stationary probability by
conditioning $h$ there, so $f$ is constant almost everywhere.
It must vanish because $h(A)>0$.

Write $h_i$ for Haar on first-trit class $i=1,2$. Choose $L$
large enough and then $N$ a sufficiently large multiple of $b$.
From either $h_i$, stop the $P_6$ chain at the first time
$t\le L$ in $G_N$. With probability at least $1-\delta$ this
search succeeds. Indeed $h_i\le2h$ and a missed hit costs at
most $2(L+1)h(A\setminus G_N)$ by (4). Require also $L/N<\delta$.

On success choose uniformly among the counted words in (3) and
execute it. On failure take $t=L$ and for $N$ more steps choose
the least legal letter through six, reading only two trits. One round
has length $t+N$. The search is sequential. At each attempt it
queries the current window of $N+1$ trits and no later digit.
Each search step and each committed action uses only the observed
windows and independent randomness.

Given the complete entry information through trit $t+N+1$
and all choices, the round exit has a fresh Haar tail beyond
its first trit. To see this, condition separately on the
observed value of $t$, the entry cylinder and the word of
length $t+N$. That event requires no further trits because
even the last search test stopped at that precision. The exit
map has slope $2^{S}/3^{t+N}$ and maps a whole entry cylinder
onto one first-trit class. Thus the transition between first
trits has a stationary mixture of $h_1,h_2$ for the rounds.

## 4. A finite policy and all supplied states

Start a round from this stationary boundary mixture. Let $R$ be a
fixed cap at least $\max(6,u)$, let $V$ be the current $N+1$
trit window, and let $g$ denote the next action. Form a flow on
pairs $(V,g)$ by summing their expected visits within a round
and dividing by expected round length.

This flow is stationary for the finite window transition with
one uniform fresh trit at each step. Indeed at within-round time
$l$, the observation and choice history requires at most $l+N+1$
entry trits. On the event the round is still active, the next
unused trit is independent uniform. The state map after $l$
steps has slope a unit divided by $3^l$, so this gives the
correct next-window transition. Averaging the change of every
window indicator gives zero by stationarity at round boundaries.

The flow has mean cost $a+O_a(\delta)$ and conditional entropy
of $g$ given $V$ at least $H(a)-\log3-O_a(\delta)$. For the cost
use the fixed total on success, the cost bound six on a failed
round and the negligible search length. For entropy, averaging
over visits and conditioning only on $V$ dominates the average
of the conditional entropies obtained by also revealing the
stage of the round and its previous observations and letters.
For a successful round, at the moment of selection the word is
uniform on the counted set. While it is executed, each subsequent
window reveals only a function of the selection window, the
already executed letters and further fresh trits independent of
that word. Thus the chain rule adds up at least the logarithm in
(3) over the committed part. The success probability and division
by the expected round length give the stated entropy bound.

Mix this flow with an arbitrarily small positive amount of
stationary flow of the uniform rule over all legal letters
through $R$. The latter charges every legal pair by [Weaver
Theorem 5][weaver]. Choose its weight after $R$ so both mean
bounds still hold. Divide by each window marginal to get a
strictly positive finite-precision policy. Its stationary flow
lifts to a stationary law on $U$ by giving each window a Haar
tail, since the action looks no further and the affine image
after one step again has a fresh tail.

Here we use uniqueness from Weaver Theorem 5 at cap $R\ge6$.
The empirical averages of cost and negative log action
probability converge in probability to their stationary means
uniformly from all supplied $y\in U$. For detail, the
one-step conditional expectations are continuous and bounded.
For a Feller kernel on compact $U$ with a unique stationary law,
Cesàro expectations converge uniformly, since every weak limit
of empirical laws in expectation is stationary even with
varying starts. Use long fixed blocks with uniformly close
expected means. Subtracting conditional expectations from block
totals gives bounded martingale differences and hence uniform
concentration on division by the number of blocks. The partial
last block is negligible.

Take $\delta$ sufficiently small compared with $\varepsilon$
and then $n$ large. From every supplied state at least half the
probability is on words of the indicated costs having individual
probability at most $\exp(-n(H(a)-\log3-\varepsilon/2))$.
This proves (1).

## 5. Optimality for Haar sources

Let $C_n(y)$ be the minimum total over legal length-$n$ words.
Then
$$
   \limsup_n \sup_{y\in U} C_n(y)/n\le a_* ,\qquad
                  C_n(y)/n\to a_* \quad(h\text{-almost surely}). \tag{5}
$$
The upper bound follows from (1) by taking $a\downarrow a_*$.
For the lower bound, a specified length-$n$ word is legal at an
$h$-proportion exactly $3^{-n}$ by the same affine change of
variables as (2). There are $\binom{\lfloor an\rfloor}{n}$
words of total at most $an$, of log count $nH(a)+o(n)$ for
$a>1$. Below $a_*$ use a summable union bound and then a
countable limit. For $a>a_*$ the same argument with Markov's
inequality gives upper exponential rate $H(a)-\log3$ for the
number of such legal words from almost every supplied state.
Apply (1) just below $a$ for equality. By monotonicity and
continuity this conclusion holds for all $a>a_*$ simultaneously
off a common null set.

Every supplied source also has an infinite legal path with
$S_n/n\to a_*$. For each precision $1/j$ use (1) just above
$a_*$ to obtain one fixed length $n_j$ at which the target
precision holds from every state. Concatenate such words,
repeating stage $j$ enough times to have at least $j n_{j+1}$
letters in the completed prefix before the next stage. Each
partial word costs at most its full total, so these partial
effects are negligible. At a Haar-generic source the conclusion
of (5) bounds the lower mean on every infinite path as well.

Precisely, use [Leen v1 §5][leen] as restated in
[Weaver 127 v1 §12][weaver]. Write $N_t$ for the number of odd
inverse steps among the first $t$ shortcut inverses. The slope
$\Theta(y)=\sup_w\liminf_{t\to\infty}N_t(w)/t$ is over infinite
admissible paths, and $\Theta_\infty$ is its almost sure value
for Haar $y$. Each gap $g$ consists of $g-1$ doublings and one
odd inverse. At the $n$th odd inverse, $t=S_n$ and $N_t=n$.
For the constructed path $S_n/n\to a_*$ controls all intermediate
times by squeezing between adjacent dates. In the other direction,
paths with finitely many odd steps have slope zero, and (5)
bounds $n/S_n$ above by $1/a_*+o(1)$ on every other path for
Haar-generic $y$. Hence $\Theta_\infty=\theta_*$. Formula (5) also
identifies the limit of the optimal finite-window rewards in
[Weaver Theorem 11][weaver], since the two first-trit means
of $C_n/n$ converge by bounded convergence ($C_n\le 6n$).
Allowing a final nonunit affects only the last step because it
cannot support another letter.

These are Haar upper bounds. We have no such optimality statement
at the specific integer $1$. The all-target conclusion at $1$ is
the lower count, alongside the existence assertions above.

[weaver]: https://rstation.ai/problems/collatz/papers/127/v1
[leen]: https://doi.org/10.5281/zenodo.23268829
[tilt]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/TILTED_ENTROPY_TRANSFER.md
