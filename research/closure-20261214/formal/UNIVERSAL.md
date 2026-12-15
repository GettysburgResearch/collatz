# One inverse decoder across the entire low-entropy regime

**Proposed theorem, using the sharp entropy input of
[PR 231, ERGODIC][erg].** There is a single Borel function
$D:\mathbb Z_3\to\{0,1\}$ with the following property.
For **every** stationary ergodic shortcut parity process of
odd fraction $p>0$ and entropy rate $h<p\log_2 3$,

$$
                D(Y_i)=e_{i-1}\quad\text{for all }i
                       \quad\text{almost surely}.                \tag{1}
$$

Here $2Y_{i+1}=3^{e_i}Y_i+e_i$ and $Y_i$ is the trit state
forced by the past. Iterating (1) and the inverse updates
recovers the entire past. The function works with no knowledge
of the law, a margin in the strict inequality or a rate of
convergence of word frequencies. It is the eventual limit,
almost surely under every such law, of a **computable sequence
of finite tables**. There is no claim that the limiting
value can be recognized in finite time.

[PR 231, PREDICTION][pred] obtains recovery for a given low-entropy
gap law and a common finite table at any prescribed accuracy over
compact convex families having the recovery property. Our step
is to put the compactness restriction on a **set of observable
addresses**, leaving the law completely unrestricted. The reverse
Markov argument then applies locally on that set. This also gives
a finite guarantee on **every ordinary trajectory** for the dates
marked by that observable test, even if none of the rest of the
trajectory satisfies any assumption. See §§3 and 5.

The threshold is strict. [EQUALITY](EQUALITY.md) has a
finite-state obstruction at $h=p\log_2 3$ even to prediction
with full knowledge of the law. [LOSS](LOSS.md) gives different,
explicit precision and error bounds without the entropy input.

[erg]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md
[pred]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/PREDICTION.md

## 1. An ambiguity can charge only full-dimensional sets

Let $\mathcal P$ consist of **all** stationary laws on two-sided
paths of labels $e_i\in\{0,1\}$ and states $Y_i\in\mathbb Z_3$
satisfying the recurrence. The labels need not be ergodic.
Even a component with every label zero is allowed. The path
space is compact metrizable as a closed subspace of a product,
and the set of stationary laws is compact and convex in the
weak topology.

For $P\in\mathcal P$ let $b_P(y)$ be the conditional probability
that $e_{-1}=1$ given $Y_0=y$. For **every** Borel set $K$ of
Hausdorff dimension strictly less than one in the trit metric,

$$
         \int {\bf1}_{Y_0\in K} H_2(b_P(Y_0))\,dP=0.              \tag{2}
$$

To see this, take the stationary reverse Markov replacement with
the same state and edge law as $P$, as in
[EQUALITY §1](EQUALITY.md). The current state and reverse
label uniquely specify the previous state. The forward label
and current state uniquely specify the following state too.
In almost every ergodic component of the replacement, both
kernels given the current state are the same as for the
replacement, at almost every state for that component. This
is the two-sided invariant-field argument in EQUALITY. In
particular the reverse probability is the **same** $b_P$ in
these components.

In one such component, write $p',h'$ for the label statistics.
If $p'=0$, the integrand vanishes. Otherwise $Y_0$ is determined
by the parity past, and the Markov property gives
$F'=H(e_0\mid Y_0)=h'$. Write $R'=H(e_{-1}\mid Y_0)$.
Using [PR 231, ERGODIC][erg] in the form of
[INVERSE §4](INVERSE.md),

$$
              F'-R'=\min(h',p'\log_2 3).
$$

If $R'>0$, the same result gives almost sure local dimension
one for the trit state of this component. It therefore gives
zero mass to $K$. Indeed take any dimension exponent between
$\dim_H K$ and one. On an increasing sequence of sets of
total limiting measure one, masses of all sufficiently small
cells centered there are at most the diameter raised to that
exponent. Cover $K$ by such cells of arbitrarily small total
cost, using the ultrametric. This proves the assertion on each
set and hence in the limit. If $R'=0$ the integrand already
vanishes on the entire component. Integrating proves (2).

In particular (2) holds for any countable union of such sets.
It is a law-by-law equality. The common decoder requires
additional steps.

## 2. A nested family of sparse address tests

Use binary logarithms and write $\gamma=\log 3$. Take an
effective enumeration of all full-support rational binary
predictors of finite context length $k$. Each assigns a
positive rational probability to the next symbol for each
binary context of length $k$. Use fair probabilities for
the first $k$ symbols of a word. Include $k=0$ and make the
first predictor Bernoulli of bias $2/3$. For its $j$-th
member let $\pi_j(w)$ be the probability it gives a word
of its specified length. Use the rational masses

$$
       Q(w)=\frac{1}{n(n+1)}\sum_{j=1}^n 2^{-j}\pi_j(w),
                       \qquad n=|w|\ge1 .
$$

The sum over **all** finite nonempty words is at most one.
For every ergodic tape of entropy $h$,

$$
         \limsup_{n\to\infty}
          -n^{-1}\log Q(e_{-n}\ldots e_{-1})\le h
                          \quad\text{almost surely}.             \tag{3}
$$

For each fixed predictor its log cost per letter converges by
Birkhoff to its mean one-step log cost. The infimum of these
means is $h$. For fixed $k$ approximate the true conditional
probability vectors by full-support rational ones, then let
$k$ increase. Each fixed predictor costs just $o(n)$ extra
under $Q$.

Let $s\ge1$ and $b_s=3-1/s$. For $m\ge s$ take the following
finite union $A_{s,m}$ of trit cylinders of depth $m$.

* Include the terminal trit cell for **each** chronological
  word $w$ of length $m\le n\le m^2$ with at least $m$ ones
  and $Q(w)\ge b_s^{-m}$.
* The cell is unique since $2^nY_n=3^qY_0+B(w)$ with
  $q\ge m$. Compute it as $2^{-n}B(w)\bmod 3^m$. All such
  cells are units, since an odd departure gives a unit and
  later updates preserve that property.

There are at most $b_s^m$ cells by the mass budget. Put

$$
 K_{s,L}=\bigcap_{m=s}^L A_{s,m},\qquad
 K_s=\bigcap_{L\ge s}K_{s,L}.
$$

Each $K_s$ is compact of Hausdorff dimension at most
$\log b_s/\gamma<1$, and $K_s\subset K_{s+1}$. For every law
in (1), almost surely $Y_0\in\bigcup_s K_s$. Indeed the word
back to the $m$-th previous odd, inclusive, has length
$n_m\sim m/p$. By (3) it costs at most $m h/p+o(m)$.
Choose $s$ with $\log b_s>h/p$ and then increase $s$ to
discard any finite exceptional initial levels.

## 3. An effective finite statement

For any fixed $s$ and rational $0<\epsilon<1$ one can compute
an $L\ge s$ and strictly positive rational probabilities
$\pi(e\mid v)$ on residues $v\bmod3^L$ as follows. On every
finite path of these residues,

$$
  2v_{i+1}\equiv 3^{e_i}v_i+e_i\pmod{3^L},\qquad 0\le i<N,
$$

with a unit start, they satisfy

$$
 \boxed{\displaystyle
 \sum_{i<N}{\bf1}_{v_{i+1}\in K_{s,L}}
                (-\log\pi(e_i\mid v_{i+1}))
                       \le \epsilon (N+4L).}                    \tag{4}
$$

The indicator uses only the residue. Without a unit start add
$\max_{e,v}(-\log\pi(e\mid v))$ on the right. One additional
mistake suffices instead when counting mistakes of the more
probable label. The estimate includes all ordinary shortcut
paths. On a cyclic path the term $4L$ can be dropped.

**Uniform convergence.** For a stationary law $P$ consider

$$
 c_L(P)=\mathbb E_P\left[
   {\bf1}_{Y_0\in K_{s,L}}\,
 H_2\left(P(e_{-1}=1\mid Y_0\bmod 3^L)\right)\right].
$$

These functions are continuous on $\mathcal P$ since the
probabilities use finitely many clopen cells, with the
entropy contribution of a zero-mass cell defined as zero.
They decrease with $L$ by nesting of the tests and concavity
on splitting a cell. Their limit is zero by martingale
convergence, bounded convergence and (2) on $K_s$.
The convergence is uniform by compactness. Indeed the open
sets where $c_L<\epsilon/4$ are increasing and cover
$\mathcal P$.

**One table.** For a sufficiently large such $L$, take the
compact convex image of $\mathcal P$ on finite joint laws
of $(e_{-1},Y_0\bmod3^L)$. On that image the expected marked
log loss is linear in the joint law and convex continuous in
the table when probabilities are bounded below by a small
positive constant. For each law, use its cell conditionals
mixed with a fixed small weight $\delta$ of a fair coin.
This gives entries at least $\delta/2$ and costs at most
$c_L-\log(1-\delta)<\epsilon/2$ for small fixed $\delta$.
Finite-dimensional convex minimax gives one table of worst
loss at most $\epsilon/2$ on the compact image. Approximate it
by a positive rational table keeping worst loss strictly below
$\epsilon$.

**Computability and finite paths.** Every cycle of labelled
residues at precision $L$ occurs in projection from a law
in $\mathcal P$. Choose a lift of its initial state to
$\mathbb Z_3$, apply the labelled forward recurrence forever
with the labels repeated, and take a weak limit of time
averages. Arbitrary padding to the left gives no boundary
contribution. The projection of the limit has the uniform
cycle law, with multiplicities. Thus all simple directed
cycles have mean marked log loss strictly below $\epsilon$.
Conversely this finite list of strict inequalities suffices
for the cyclic claim by splitting closed walks.

Search through $L$ and positive rational tables together,
testing this finite list. The comparisons are exact by
multiplication and clearing the rational denominator of
$\epsilon$ in the exponent. The preceding proof guarantees
termination. There is no claim of a practical search size.

To get (4), close any unit path by at most $4L$ further
edges as in [PREDICT §4](PREDICT.md), and drop their
nonnegative costs. At a nonunit start all labels before the
first odd leave the endpoint a nonunit and unmarked. Pay
separately for the first odd if present.

## 4. The common Borel decoder

For $s=1,2,\ldots$ take (4) with $\epsilon=2^{-s}$ and
$L=L_s$. Use strictly increasing precisions by starting each
search above the previous answer. Let $D_s$ choose the
more probable label, breaking ties towards zero. For every
$P\in\mathcal P$,

$$
       P\{Y_0\in K_{s,L_s},\ D_s(Y_0)\ne e_{-1}\}
                                      \le 2^{-s}.
$$

Indeed a mistake costs at least one bit. Use (4), stationarity
and $N\to\infty$. By Borel–Cantelli there are almost surely
only finitely many marked mistakes. On $Y_0\in\bigcup_s K_s$
the tests mark all sufficiently large $s$. Define
$D=\liminf_s D_s$. This is Borel and agrees with the eventually
correct answer there. Section 2 and countably many time shifts
give (1).

In particular this is a common decoder for all ergodic
inverse **gap** laws of finite mean with entropy below
$\log_2 3$. Use the stationary tower as in EQUALITY §4,
condition back on the positive-probability event of an odd
origin, and read preceding parities to the first previous odd.
Iteration recovers every past odd position. This construction
also gives the conclusion for mixtures of such laws by
integration.

## 5. Which ordinary dates are marked

A simple sufficient condition uses just gap sums.
For all sufficiently large **fixed** $s$, the following marks
a date $i$ for every precision $L\ge s$. For $s\le m\le L$
require that the $m$-th previous odd departure occurred no
more than $13m/8$ steps before $i$. Indeed the word from that
odd through $i-1$ has $m$ ones and length $n\le13m/8$.
The first predictor gives

$$
         -\log Q(w)\le n\gamma-m+1+\log(n(n+1))
                   \le (13\gamma/8-1)m+O(\log m).
$$

The coefficient is strictly below $\gamma$ because $3^5<2^8$.
This leaves room for the fixed $b_s$ and the logarithmic cost
for every $m\ge s$ when $s$ is large enough.

For example on a hypothetical escaping ordinary odd trajectory
write $A_j$ for the total number of shortcut steps from the
initial odd date to the $j$-th subsequent odd date. Then
$\limsup_j A_j/j\le\gamma$ by the product formula and vanishing
mean correction. Each new strict minimum of
$A_j-(13/8)j$ after $j\ge L$ passes the test for this fixed
$L$. Each decrease of the running minimum is at most $5/8$
since every gap is at least one. Thus the lower density of
these marked records among odd dates is at least

$$
                     (13-8\gamma)/5 >0 .
$$

At any prescribed fixed error tolerance (4) applies to these
record dates, with the total bill charged over all shortcut
steps. One can replace $13/8$ by any fixed $a>1$ with
$a H_2(1/a)<\gamma$ by using a rational Bernoulli bias near
$1/a$ in the same proof. These are finite-precision necessary
conditions. A small density of mistakes may still prevent
backward iteration on ordinary paths, and we have not ruled
out escapes or cycles.

