# Recovering the inverse branch from the current state

**Proposed finite and conditional results.** For each ordinary
shortcut path we bound how well one can predict the previous
parity from the current residue modulo $6^n$. The cost depends on
the observed logarithmic drawdowns. The related [trit predictor](PREDICT.md)
uses only trits and a single table across all paths, at a larger
precision. Both proofs start with the same list estimate.

For stationary ergodic tapes the 3-adic state has exact pointwise
dimension even given the entire one-sided future. We give an
entropy formula and show that positive entropy suffices for a
nonatomic conditional law at **every** odd density. This is used
in [the normality theorem](TAPES.md).

**Prior work.** [Dependent gap codes][prior] already proves
unconditional exact dimension and recovery from the trit state
alone in the regime corresponding to $p\ge\log_3 2$, for general
stationary ergodic gaps. In particular the two-state recovery
argument below gives a short alternative for a weaker conclusion.
We also use the integer list method of that work. For independent
geometric gaps the entropy dimension formula covering the other
regime as well is due to Leen, as discussed in
[rStation 135](https://rstation.ai/problems/collatz/papers/135/v1).

More generally [PR 230, ERGODIC][sharp] and
[PR 231, ERGODIC][sharp2] give the **sharp** expression
$\min(\gamma,h/p)$ for the unconditioned information rate per
trit in (5) below. The proof here is independent of the separate
inverse entropy input of those notes and gives the lower bound
needed for normality. We explain how to combine the results in §4.
For recovery in the wider low-entropy regime see
[PR 231, PREDICTION][kepler].

[sharp]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/surplus/ERGODIC.md
[sharp2]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md
[kepler]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/PREDICTION.md
[prior]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/broad/DEPENDENT_GAP_DIMENSION.md

The results impose restrictions on limiting statistics. They leave
open whether any such law occurs on an escape. They do not exclude
positive entropy or solve Collatz.

## 1. A short list and an exact entropy identity

Write $e_i\in\{0,1\}$ for the departures, $S$ for the left shift,
$\gamma=\log_2 3$ and $\alpha=1/\gamma$. All logs below are binary.
For a word $w=e_0\ldots e_{n-1}$ define

$$
 Q_j=\sum_{0\le i<j}e_i,\qquad q=Q_n,\qquad
 B(w)=\sum_{i<n} e_i\,2^i3^{q-Q_{i+1}},\qquad
 D(w)=\max_{0\le i\le n}(i-\gamma Q_i).
$$

Thus $0\le D\le n$ and $B/3^q\le(n/3)2^D$. The shortcut
$2x_{i+1}=3^{e_i}x_i+e_i$ gives
$2^n x_n=3^q x_0+B(w)$.

For an arbitrary tape, let $X_i\in\mathbb Z_2$ be the 2-adic
integer giving precisely its future departures starting at $i$.
Indeed, the first $n$ symbols give
$X_i\equiv-3^{-q}B(w)\pmod{2^n}$ for their word $w$. These residues
are compatible as $n$ increases. The first symbol gives its parity
and the recurrence gives all successive parities, so this is a
bijection for every $n$. In particular $n,q,B$ determine $w$.

Let $Y_i\in\mathbb Z_3$ be the 3-adic state obtained from the past.
When $p>0$ there are almost surely infinitely many past odds, so the
recurrence determines $Y_i$ uniquely. Every word $w$ of length $n$
ending just before $i$ gives
$Y_i\equiv2^{-n}B(w)\pmod{3^q}$. These residues too are compatible.
Both states obey the same shortcut recurrence.

Given $Y_i\bmod3^n$ and $q$, we know $B(w)\bmod3^q$. If we also
know $\lceil D(w)\rceil=d$, there are at most $(n+1)2^d$
possibilities for the word, by the bound on $B/3^q$. In particular
for $W=e_{-n}\ldots e_{-1}$, with $n\ge1$,

$$
 H(W\mid Y_0\bmod3^n)
 \ \le\ 3\log(n+1)+1+\mathbb E D(W).                         \tag{1}
$$

The first two logarithms pay for $q,d$. This works for **any**
law on such words and terminal states satisfying the congruence.

The finite arithmetic is checked in [Branch.lean](Branch.lean).
In particular, for fixed $n,y$ and an integer $K$ bounding all
$2^i/3^{Q_i}$, `encode_injective` gives an injection of the
candidate words into the product of sets of sizes $n+1$ and
$nK+1$. The code is $(q,\lfloor B/3^q\rfloor)$. The declarations
`observed` and `suffix` connect this list and the later prediction
argument with ordinary residues. The probabilistic arguments below
are written proofs.

Here is why a sublinear cost gives exact one-step recovery. Write
$\mathcal F_i^+=\sigma(e_j\mid j\ge i)$ and
$b=H(e_{-1}\mid Y_0,\mathcal F_0^+)$. The chain rule read backwards
gives

$$
 H(W\mid Y_0,\mathcal F_0^+)
 = \sum_{j=1}^n H(e_{-j}\mid Y_{1-j},\mathcal F_{1-j}^+)
 =nb.                                                        \tag{2}
$$

In the $j$-th term, the later symbols of $W$ have already been read,
and the affine trit update along those symbols is **injective**.
This gives equality of the conditioning information in (2).
Stationarity gives the second equality.

The random variable $D(W)$ has the law of the maximum for the
first $n$ departures from zero. The ergodic theorem gives
$\mathbb E D(W)/n\to(1-\gamma p)_+$ by bounded convergence.
Indeed the maximal error in the partial sums compared to the line
$pi$ is $o(n)$ almost surely. Consequently

$$
 b\le (1-\gamma p)_+ .
$$

If $p\ge\alpha$ then $b=0$. The conditional law of the last bit
is a point mass almost surely. By (2) the same holds for every
finite past and therefore for the whole past. In particular the
map on $(X,Y)$ is invertible modulo null sets of the induced law.
The pair encodes the full two-sided shift.

## 2. Prediction on ordinary finite paths

Consider an arbitrary segment $x_0,\ldots,x_N$ of positive
shortcut states, with repetitions allowed. For $1\le n\le N$ let
$I$ be uniform on $1,\ldots,N$ and let $J$ be uniform on $n,\ldots,N$.
Put $W_J=e_{J-n}\ldots e_{J-1}$ and $a=(n-1)/N$. With $H_2$ the
binary entropy function, the finite test is

$$
 H(e_{I-1}\mid x_I\bmod6^n)\ \le\
 H_2(a)+a+(1-a)\frac{3\log(n+1)+1+\mathbb E D(W_J)}{n}.       \tag{3}
$$

Use (1) for $W_J$ and $x_J$. In the reverse chain rule the
$j$-th term is at least

$$
 H(e_{J-j}\mid x_{J-j+1}\bmod6^n).
$$

Indeed the latter residue supplies all $j-1$ later departures
of the word, by the binary parity bijection. Along these departures
it supplies $x_J\bmod3^n$, since two is a unit there.
The law of $J-j+1$ is uniform on a subinterval containing
$N-n+1$ dates from $1,\ldots,N$. Encoding its membership bit
and paying one bit outside bounds the left side of (3) by
$H_2(a)+a$ plus $1-a$ times the last displayed entropy.
Average over $j$. The best prediction by majority in each residue
has error at most half the left side of (3), since
$H_2(u)\ge2\min(u,1-u)$.

An alternative expression for the cost is available for ordinary
paths. On a word starting at $x_s$ we have

$$
 D\ \le\ \max_{0\le i\le n}\log(x_s/x_{s+i})
       +\sum_{j=0}^{n-1}e_{s+j}\log(1+1/(3x_{s+j})).
$$

This follows by taking logs of the multiplicative update. In
particular physical variation $o(n)$ and minimum state tending to
infinity suffice for sublinear cost, even without an empirical
limit law. Formula (3) then needs $n=o(N)$ to discard the two ends.

Suppose next that fixed-word frequencies along a sequence of
segments converge to a stationary ergodic parity law with
$p\ge\alpha$. For every fixed $n$, the joint law of
$(e_{I-1},x_I\bmod6^n)$ converges to the corresponding law
of $(e_{-1},X_0\bmod2^n,Y_0\bmod3^n)$. To see this, truncate the
past at $K$ bits. Its trit answer is exact if the past contains at
least $n$ odds, and the limiting probability of failure tends to zero
as $K\to\infty$. The binary answer needs $n$ future bits. The
finite number of boundary dates has vanishing mass.
Thus the majority predictor for the limiting law works on the
segments, taking first the segment limit and then $n\to\infty$.
For a single escape with a limiting ergodic law the assumption on
$p$ is automatic. The sum of the multiplicative corrections is
$o(N)$ because $x_i\to\infty$, and $x_N\ge1$.

For a nonergodic limit the same argument with (3) bounds the
limiting conditional branch entropy by the mean of
$(1-\gamma p_\omega)_+$ over ergodic components. The inequality
on the overall mean of $p_\omega$ alone gives no such vanishing.

## 3. Conditional local dimension of both states

We give the details since positive **mean** entropy by itself would
not exclude atoms. For a state $Z$ in base $l=2$ or $3$ and a
conditional probability law $\nu$ on that state, write

$$
 L_m(\nu,Z)=-\frac1m\log \nu\{z\mid z\equiv Z\bmod l^m\}.
$$

Use the realized state as center. Write $\mathcal P_i$ for the
strict past before $i$. For both the unconditioned law of $X_0$ and
its law given $\mathcal P_0$,

$$
 L_m(\nu,X_0)\longrightarrow h \quad\text{almost surely}.       \tag{4}
$$

Here and below $h=H(e_0\mid\mathcal P_0)$ is in bits, and the
conditional law is evaluated at the same sampled tape as the center.
Put
$$
 F=H(e_0\mid Y_0),\qquad R=H(e_0\mid Y_1).
$$

For both the unconditioned law of $Y_0$ and its law given
$\mathcal F_0^+$, if $p>0$,

$$
 \frac{h}{\max(p,\alpha)}
 \ \le\ \lim_m L_m(\nu,Y_0)=\frac{F-R}{p}
 \ \le\ \min(\gamma,h/p)
 \quad\text{almost surely}.                                   \tag{5}
$$

The local dimension is this limit divided by $\gamma$. For
$p\ge\alpha$ it is exactly $h/(p\gamma)$. Since $h\le H_2(p)<1\le p\gamma$ in
this regime, it is strictly below one. Positive $h$ gives
nonatomic conditional laws for **every** $p$. To see singularity
when the limit is below full dimension, fix any intermediate
exponent. The cells above its mass threshold cover the sample
eventually, but have summable total Haar measure over the levels.

We use the finite-alphabet Shannon–McMillan–Breiman and Birkhoff
theorems. For the actual word of length $n$ immediately preceding
zero, its unconditioned information is $hn+o(n)$ almost surely,
by Shannon–McMillan–Breiman for the reverse process. The same
is true given all symbols from zero onwards, and also given the
past strictly before the word. Indeed the conditional
log probabilities are sums of the one-step log probabilities
given respectively the future or the past. Apply Birkhoff in
backward time. Both one-step informations have mean $h$ by
the entropy chain rule and stationarity. The forward word version
gives (4) directly by the parity bijection.

For clarity, use the following elementary estimate repeatedly.
Suppose the good part of a probability on the level-$m$ cells
has mass at most $2^{-cm}$ per cell. The probability to sample
a good point in a cell of full mass above $2^{-c'm}$, $c'<c$,
is at most $2^{-(c-c')m}$ by counting cells. This estimate works
inside each conditional law and hence also after integration.
If the sample is eventually good almost surely, Borel–Cantelli
gives a lower limit of at least $c'$ for its information per digit.
Conversely there are at most $l^m$ cells, giving the universal upper
limit $\log l$ by the same summability argument.

First prove the unconditional lower bound in (5). Set
$\lambda=\max(p,\alpha)$, $n=\lfloor m/\lambda\rfloor$. On the
actual word $W=e_{-n}\ldots e_{-1}$,

$$
 \log(1+B(W))\ \le\ \max(1,p\gamma)n+o(n)
 \ \le\ m\gamma+o(n)
$$

almost surely. Indeed uniformly for prefixes, $Q_j=pj+o(n)$,
by subtracting backward sums and using the ergodic theorem.
Use the bound for $B$ at the start of §1.
For fixed $\delta>0$, call words good when the last bound
$\log(1+B)\le m\gamma+\delta n$ holds and their probability
given $\mathcal P_{-n}$ is at most $2^{-(h-\delta)n}$. The
sample is eventually good almost surely.

Condition on $\mathcal P_{-n}$, so $Y_{-n}$ is given. A terminal
cell of $Y_0\bmod3^m$ and a count $q$ specify $B\bmod3^m$
through $2^nY_0=3^qY_{-n}+B$. Thus there are at most
$(n+1)(1+2^{\delta n})$ good words per cell, by the uniqueness in
§1. Integrate this conditional mass bound. The good part of the
unconditional law has at most
$(n+1)(1+2^{\delta n})2^{-(h-\delta)n}$ per cell.
The elementary estimate and $\delta\downarrow0$ give the lower
bound.

To transfer an unconditional lower bound $c$ to the law
given $\mathcal F_0^+$ take a longer
word of length $K=\lceil(1+\delta)m/p\rceil$ immediately before
zero. Almost surely, eventually it has at least $m$ odds, so
determines the trit cell. Its conditional probability given
$\mathcal F_0^+$ is at most $2^{\delta m}$ times its
unconditional probability, by the two information statements
above. Call the sample good when the two
conditions on this word hold and its trit cell has unconditional
probability at most $2^{-(c-\delta)m}$. These are eventually true.
For each fixed future the good contribution per cell is bounded
by $2^{-(c-2\delta)m}$, by summing over the eligible words.
Use the estimate once more. Finally either law gives the actual
cell at least the probability of that longer word for all large
$m$. Let $\delta$ decrease to zero to obtain the remaining upper
bound $h/p$.

## 4. Exact information balance at every density

Here is an elementary version of the projection entropy argument
for this recurrence. We include it to identify the limit in (5)
also when $0<p<\alpha$. For the unconditioned trit law let
$I_j(Y_i)$ be the information of the occupied cell modulo $3^j$,
so $I_0=0$. Write $f_j$ and $b_j$ for the information in the
actual label $e_0$ given respectively $Y_0\bmod3^j$ and
$Y_1\bmod3^j$. The symbol $b_j$ here is a log probability cost.
All are finite almost surely on their realized events.

For $j\ge1$ one has the exact identity

$$
 I_j(Y_1)=I_{j-e_0}(Y_0)+f_{j-e_0}-b_j.                       \tag{6}
$$

Indeed, at fixed realized label the terminal cell and the source
cell at the indicated precisions specify exactly the same event.
Compute the joint probability of that event and label from each
side. This uses the unconditioned stationary law and no assumption
of conditional independence.

As $j\to\infty$, the costs $f_j,b_j$ converge almost surely to
$f,b$ of means $F,R$ by martingale convergence. Their suprema
are integrable. For instance, for either fixed label $a$, stop
at the first $j$ at which its conditional probability given the
source cell is below $2^{-u}$. On each disjoint first crossing
event the probability of additionally realizing $a$ is at most
$2^{-u}$ times its probability. Sum and take the union over the
two labels, giving $\Pr(\sup_j f_j>u)\le 2^{1-u}$. The terminal
case is identical.

Starting from $I_m(Y_0)$ telescope (6) backwards to the $m$-th
past odd. This takes $n_m\sim m/p$ steps almost surely, ends
with $I_0=0$ and adds the corresponding shifted costs. At a fixed
cutoff $J$ the steps whose source precision is below $J$ form a
last segment of length $o(n_m)$, since $n_{m-J}/n_m\to1$. Their
total absolute cost divided by $n_m$ tends to zero by Birkhoff
for the integrable suprema, subtracting the averages up to the two
endpoints. On the other steps, replacing the costs by the shifts
of $f,b$ has upper average error at most

$$
 \mathbb E\left[\sup_{j\ge J}|f_j-f|+\sup_{j\ge J}|b_j-b|\right].
$$

This follows again by Birkhoff and tends to zero with $J$.
Consequently $I_m(Y_0)/m\to(F-R)/p$ almost surely.

Apply the conditional lower-bound transfer in §3 with
$c=(F-R)/p$. The conditional upper limit is at most the
unconditional limit, since the probability of landing in a cell
whose conditional mass is less than $2^{-\delta m}$ times its
unconditional mass is at most $2^{-\delta m}$. Sum over cells at
each fixed future, then apply Borel–Cantelli. This proves (5).

In particular $p\ge\alpha$ gives $F-R=h$. The finite comparison
in [PREDICT (2)](PREDICT.md) gives $R=0$ there, hence $F=h$.
In the other regime the lower bound in (5) implies
$F-R\ge p\gamma h$, even for arbitrarily small positive $h$.
For example $h=1$ forces full local dimension.


**Comparison with the sharp gap formula.** Assume the proposed
theorem of [PR 231, ERGODIC][sharp2]. Then at every $p>0$
the limit in (5) equals $\min(\gamma,h/p)$ and therefore

$$
                         F-R=\min(p\gamma,h).
$$

Here is the transfer. Condition on an odd origin and use the
successive past gaps between odds, including the gap from the
origin to the first previous odd. The induced backward shift
preserves this law as in [MIXED §4](MIXED.md), and is ergodic
since saturating an invariant event between its visits gives a
shift-invariant event of the original process. The gap has mean
$1/p$ by partitioning the timeline between consecutive odds.
This gives finite entropy by comparison with the distribution
$2^{-j}$ on positive integers. A cylinder of $m$ successive gaps
of total length $n_m$ has induced probability exactly $1/p$
times the probability of the parity cylinder from $-n_m$ through
zero, inclusive. Hence the information rate is $h/p$, by
Shannon–McMillan–Breiman in reverse time and $n_m\sim m/p$.
This also identifies the entropy rate of the gap process by
the finite-entropy countable-alphabet version of the theorem.

The trit address at an odd origin is exactly the one in the gap
formula. Conditioning on the odd origin leaves the limit in
(5) unchanged for its unconditioned cell calculation. Indeed
the ratio of the odd-conditioned and ordinary cell masses is
the conditional probability of an odd origin given the cell,
divided by $p$. It converges to a finite positive number almost
surely **on the odd event**, by the martingale theorem. The
information per digit for the induced law converges also in
mean by the uniform tail bound $3^m 2^{-tm}$ above $t>\gamma$.
Comparing with the entropy limit in the cited theorem proves
the assertion. Thus this comparison includes arbitrary dates
and conditioning on the full future in (5).


## 5. What the determinism does and does not say

An ergodic component with $p\ge\alpha$ cannot carry positive
entropy **of the inverse branch given both states**. This is
compatible with positive entropy of the parity tape itself.
For example independent Bernoulli departures of bias
$p\in[\alpha,1)$ give positive entropy and satisfy all the
conclusions above as abstract tapes. For them $Y_0$ and the past
are jointly independent of the future, so even $Y_0$ alone
recovers the past. For general tapes this last conclusion uses the stronger
argument of [Dependent gap codes][prior] or [PREDICT](PREDICT.md).

A proof excluding a class of limits by branch uncertainty would
have to establish uncertainty in the actual limiting state law,
not just exhibit several legal inverse branches of individual
residues. The rate at which the local drawdown becomes sublinear can
depend on the law. The universal tables in [PREDICT](PREDICT.md)
therefore come without one fixed modulus for all laws and error
tolerances.
