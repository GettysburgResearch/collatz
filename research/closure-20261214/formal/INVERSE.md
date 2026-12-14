# Recovering the inverse branch from the current state

**Proposed theorem.** Let a two-sided stationary ergodic shortcut
parity tape have odd fraction $p\ge\log_3 2$. Its **entire past**
is almost surely determined by the pair of states in $\mathbb Z_2$
and $\mathbb Z_3$ at the current date. This holds at positive and
at zero entropy. The proof gives a finite predictor test on ordinary
integers. It requires neither independence nor a mixing rate.

For example, suppose the empirical parity law of a single escaping
orbit converges to an ergodic law. For each $\epsilon>0$ there is a
finite $m$ and a function of the current state modulo $6^m$ that
predicts whether the last departure was odd with limiting error
at most $\epsilon$. The function may depend on the limiting law.
A quantitative version applies even to a finite interval, using its
average logarithmic drawdown. See §2.

The 3-adic projection has exact pointwise dimension
$h/(p\log_2 3)$, even given the whole one-sided future, where $h$ is
the entropy rate of the tape in bits per date. See §3. In particular
a nonzero entropy limit has a singular but nonatomic trit law. We
use the nonatomic conclusion in [the normality theorem](TAPES.md).
For comparison, the entropy dimension formula for **independent
geometric gaps** including the low-$p$ regime is due to Leen, as
discussed in [rStation 135](https://rstation.ai/problems/collatz/papers/135/v1).
The point here is to handle arbitrary ergodic tapes and also the
conditional law.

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
For both the unconditioned law of $Y_0$ and its law given
$\mathcal F_0^+$, if $p>0$,

$$
 \frac{h}{\max(p,\alpha)}
 \ \le\ \liminf_m L_m(\nu,Y_0)
 \ \le\ \limsup_m L_m(\nu,Y_0)
 \ \le\ \min(\gamma,h/p)
 \quad\text{almost surely}.                                   \tag{5}
$$

This yields the dimension in the introduction on dividing by
$\gamma$ for $p\ge\alpha$. Since $h\le H_2(p)<1\le p\gamma$ in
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

To transfer it to the law given $\mathcal F_0^+$ take a longer
word of length $K=\lceil(1+\delta)m/p\rceil$ immediately before
zero. Almost surely, eventually it has at least $m$ odds, so
determines the trit cell. Its conditional probability given
$\mathcal F_0^+$ is at most $2^{\delta m}$ times its
unconditional probability, by the two information statements
above. Write $c=h/\lambda$. Call the sample good when the two
conditions on this word hold and its trit cell has unconditional
probability at most $2^{-(c-\delta)m}$. These are eventually true.
For each fixed future the good contribution per cell is bounded
by $2^{-(c-2\delta)m}$, by summing over the eligible words.
Use the estimate once more. Finally either law gives the actual
cell at least the probability of that longer word for all large
$m$. Let $\delta$ decrease to zero to obtain the remaining upper
bound $h/p$.

## 4. What the determinism does and does not say

An ergodic component with $p\ge\alpha$ cannot carry positive
entropy **of the inverse branch given both states**. This is
compatible with positive entropy of the parity tape itself.
For example independent Bernoulli departures of bias
$p\in[\alpha,1)$ give positive entropy and satisfy all the
conclusions above as abstract tapes. For them $Y_0$ and the past
are jointly independent of the future, so even $Y_0$ alone
recovers the past. Equations (1)–(2) for general tapes retain the
future in the conditioning.

A proof excluding a class of limits by branch uncertainty would
have to establish uncertainty in the actual limiting state law,
not just exhibit several legal inverse branches of individual
residues. Likewise the order of limits in the predictor conclusion
does not furnish one modulus or one predictor for every law and
error tolerance.
