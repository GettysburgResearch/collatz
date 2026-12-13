# Almost exponential control of long matches

**PROPOSED.** This is a written proof. It uses no analytic mixing or
stopping-time assumption on Collatz. We work with the shortcut map
$T(x)=(3^e x+e)/2$, $e=x\bmod 2$, on the binary integers. Every
finite assertion is a statement about uniform bits. The result concerns
a pair driven by the **same** random input.

Fix a binary unit $a$ and binary integer $c$, allowed to depend on $n$.
Start at $X$ Haar and $Y=aX+c$. Write $p_t,q_t$ for the odd counts
before date $t$, and put
$$
 s_t=q_t-p_t,\qquad v(s)=v_2(a3^s-1),\qquad v_t=v(s_t).
$$
An exact equality gives $v=\infty$. Only **finite** valuations count
in the following estimate. Let $V$ bound the finite values for
$|s|\le n$, and let $J=1+\log^* n$, where $\log^*$ counts iterations
of $\log_2$ until the result is at most 1.

**Residence bound.** For each fixed $\delta>0$ there are $b_0(\delta)$
and $c_\delta>0$ such that, for $V\le\delta n/8$ and large $n$,
$$
 \Pr\{\#\{0\le t<n:b_0\le v_t<\infty\}>\delta n\}
       \le \exp(-c_\delta n/J).                                     \tag{1}
$$
The constants do not depend on the arithmetic size of the offset.
One can use any upper bound $V$ on a deterministic range containing
the visited levels. The exclusion of infinite valuations matters
when the arms coalesce.

This builds on the jump walk in
[PR 231, CLOCK §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md)
and the residence calculation in
[PR 225, TRUE_PREMINIMUM_PAIR_WORDS §1](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_b/TRUE_PREMINIMUM_PAIR_WORDS.md).
Compare the single-visit recovery in [Moving slopes §1](../slopes/PAIR_KERNEL.md).
The improvement here is to **charge many matching intervals to
disjoint earlier bits**, with the counts coded by increments. A
power of a logarithm in the exponential loss is replaced by an
iterated-log count even when the worst valuation is much larger
than a logarithm.

## 1. The jump walk and short visits

After reading $t$ binary digits of $X$, the first current arm is
fresh Haar and the second is affine in the first with slope
$a3^{s_t}$. The intercept is known, since each length-$t$ parity word
is determined by the low $t$ bits and
$$
 2^t T^t x=3^{Q_t(x)}x+B_t(x),\qquad
 B_t(x)=\sum_{i<t}e_i2^i3^{Q_t(x)-Q_{i+1}(x)} .
$$
Here $Q_t$ counts odd inputs among the first $t$ steps.
Each successive parity is a fresh fair bit on either marginal.
The two parities mismatch exactly when the affine intercept is odd.
This is known before reading the next bit. At a mismatch $s$ changes
by a fresh fair sign. Thus the successive levels during waits for
mismatches form a simple walk starting at zero. One may generate
the mismatch signs and the other bits from separate fair tapes,
padding unused signs after the horizon.

At level $s$ with finite valuation $v$, the number $W$ of consecutive
matches starting on arrival satisfies
$$
                   \Pr(W\ge r\mid\text{past})\le 2^{-(r-v)_+}.
$$
Indeed parity coding is bijective at every length, by solving one
bit at a time. Matching $r$ times is congruence modulo $2^r$, a
linear condition on fresh Haar with coefficient of valuation $v$.
Conditional on the sign tape, the same bound holds at the start of
each wait. In checking $r$ matches we use only non-jump bits.
One can dominate all the waits at finite levels by $v+G_i$ with
independent $\Pr(G_i\ge r)=2^{-r}$ for integer $r\ge0$, also
conditionally on the signs, by successive conditional quantiles.
A visit to an infinite level uses no such bound and may be terminal.

For $j\ge3$, the condition $v(s)\ge j$ is empty or a single
progression of step $2^{j-2}$. Indeed the order of 3 modulo $2^j$
is $2^{j-2}$ by successive squaring. Write $N_j$ for the number
of visits to this progression among the first $n$ positions of
the padded walk. We will use the following uniform estimate for
visits $N$ to any class modulo $d$,
$$
 \Pr\{|N-n/d|>u n+C d\}\le 2\exp(-c u^2 n).                         \tag{2}
$$
For the simple walk kernel $P$, solve $(I-P)g=1_{\rm class}-1/d$
on the cycle. The first differences have consecutive differences
$-2(1_{\rm class}-1/d)$ with zero sum, so one can choose them of
mean zero and magnitude at most 4. Thus $g$ has oscillation at
most $4d$. Telescope and use Azuma on the innovations
$g(S_{i+1})-Pg(S_i)$ bounded by 4. This argument also covers
period two.

Take an integer $b\ge8$ sufficiently large in terms of $\delta$,
and $L=\lceil A_\delta\log(2J)\rceil$, increasing the constant
to ensure $L\ge b$. Count the mismatch ending each visit and
at most its first $L$ matches. The resulting count at finite
$v\ge b$ is bounded by
$$
 (1+b)N_b+\sum_{j=b+1}^{L}N_j+\sum_{i<n:v(S_i)\ge b}G_i.             \tag{3}
$$
Counting more visits than actually used, including infinite levels
in the upper bound, does no harm. By (2) with $u$ a sufficiently
small constant times $\delta/L$, the first two terms together
are below $\delta n/16$ except with probability
$O_\delta(L\exp(-c_\delta n/L^2))$. Here $b2^{-b}$ can be made
arbitrarily small, and $L2^L=o(n)$. The geometric sum is below
$\delta n/16$ off another exponentially small set by conditioning
on the walk and using the exponential moment. Since $L^2=O_\delta(J)$
these costs fit (1).

It remains to bound long match intervals. Delete the first $V$
dates, truncating any interval crossing the cut, and discard the
first $L$ matches of each original wait as in (3). Pieces of length
less than $L$ after these deletions can instead be charged by
allowing a total of $2L$ matches per visit in (3), irrespective of
where the deleted fragment lies. The remaining intervals
are disjoint, have constant $s$, length at least $L$, and start at
$t\ge v_t$. Bounds below apply to any such intervals.

## 2. Large real intercepts cannot account for many dates

Use $R_t(x)=B_t(x)/2^t\ge0$. For either marginal
$$
 R_t(x)\le\sum_{h=1}^t 3^{Q_t(x)-Q_{t-h}(x)}2^{-h}.
$$
If $R_t(x)>2^{r/4}$ for large $r$, some suffix of length
$h\ge r/8$ ending just before $t$ has more than $3h/5$ ones.
Indeed shorter suffixes contribute at most
$\sum_{h<r/8}(3/2)^h$, and if there is no such excess, the others
contribute a bounded geometric sum since $3^{3/5}<2$.

Call a selected interval $[t,t+r)$ bad if either intercept exceeds
$2^{r/4}$. Except with probability $\exp(-c_\delta n)$ the total
length of bad intervals is at most $\delta n/8$, uniformly over
the selection. Otherwise on one marginal the associated suffixes
have rightward expansions by eight times their lengths covering
at least $\delta n/16$ sites. Greedily keep longest disjoint
suffixes, deleting those intersecting each chosen one. Each
deleted expansion lies within a fixed dilation of the chosen
suffix, so the kept lengths sum to $\gg\delta n$. For any such
disjoint collection the probability is $\exp(-c\sum h)$ by
independence on that marginal and the binomial bound. There are
at most $\exp(O(n\log L/L))$ possible collections, by encoding
the ordered endpoints of at most $8n/L$ intervals, allowing
equal endpoints for adjacent intervals. Choose $A_\delta$ large.
This argument avoids applying a marginal tail estimate at
a selected date.

## 3. Recovering digits earlier on the same input

Specify the times $t$, lengths $r$ and both counts $p_t,q_t$ at
the starts of a collection of good intervals. Consider one such
interval and abbreviate $v=v_t$, $p=p_t$, $q=q_t$. Set $j=t-v$.
The exact integer-at-two relation is
$$
 2^t(T^tY-T^tX)=
  2^v H X+3^q c+B_t(Y)-B_t(X),\qquad
 H=(3^q a-3^p)/2^v
$$
with $H$ a binary unit. Given the low $j$ bits of $X$, the
quantity $2^v H X$ is known modulo $2^t$. Consequently the
ordinary integer $B_t(Y)-B_t(X)$ is in a single residue class
modulo $2^t$. Goodness puts it in $[-2^{t+r/4},2^{t+r/4}]$,
giving at most $2^{1+r/4}+1$ choices.

On a match interval the left side vanishes modulo $2^{t+r}$.
For each choice the bits of $X$ in
$$
                       [t-v,t-v+r)                                  \tag{4}
$$
are determined, since $H$ is a unit. This applies also for $r>v$.
The list may depend on the earlier bits. It does not use any
unknown bits of $X$ in describing the list. If the intervals (4)
are disjoint, expose the actual input in increasing digit order.
The probability of the prescribed data and matches is at most
$2^{-M/2}$ for large $L$, where $M=\sum r$. This is an inclusion
in an event on the digits, without conditioning their law on
the counts being correct.

## 4. Separating the shifted intervals

Take $w_0=b$ and $w_{i+1}=2^{w_i-4}$, increasing $b$ to at least
10. Group finite $v$ by $w_i\le v<w_{i+1}$. There are at most
$C J$ groups since $w_{i+2}\ge 2^{w_i}$.
Within one group intervals (4) are disjoint. Indeed, if two
original intervals have equal level s, they undergo the same
translation. For unequal levels in the group, both solve
$a3^s=1\bmod 2^{w_i}$, so their difference in absolute value is
at least $2^{w_i-2}$. Each step changes the level by at most one,
and it is constant up to and including the end of a matching
interval. The separation thus exceeds either translation.

If the event on the left of (1) holds outside the exceptions
above, one group supplies good intervals with total length
$M\ge c\delta n/J$. It remains to pay for the data in §3.
For $l\le M/L$ intervals their ordered endpoints and each
nondecreasing list of counts cost together at most
$$
 \binom{n+2l+1}{2l}\binom{n+l+1}{l}^2
      \le\exp\big(C l\log(2n/l)\big)                                \tag{5}
$$
choices, using the times in chronological order for the counts.
The exponent is $O((M/L)\log(2LJ/\delta))$. Choose $A_\delta$
so large this is at most $M(\log 2)/4$. Summing over $l,M$
and the groups in (4) costs only a polynomial factor. This
proves (1).

## Limits of the proof

Intervals from different groups need not stay disjoint. We
have paid for one group only. Removing this loss or showing it
necessary remains open. In particular no distribution of ordinary
paths is inferred by conditioning on a very rare prescribed
prefix. The bound is for the fresh common input after such a
prefix has been accounted for.
