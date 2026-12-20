# How long can one positive integer execute the critical program?

**PROPOSED.** Use the shortcut $T(2z)=z,\ T(2z+1)=3z+2$. Here $X$ is a positive integer at a **body letter boundary** in [CRITICAL](CRITICAL.md), possibly with a nonzero incoming label. This question makes no assumption that the encoder was used to produce $X$, or that the number of steps is at most its bit length.

**Finite bound.** Allow arbitrary choices of the three instructions at each letter. Use the rotation rule of CRITICAL §2 for short versus long letters, starting anywhere in the indicated interval. Set
$$
 m=\min\{j\ge1:4X\le2^{311j}\},\qquad B_m=5(m+1)3^m .
$$
If $X$ executes $N$ consecutive legal letters then
$$
             N<B_m+m,\qquad
             N=O((1+\log X)X^{(\log_2 3)/311}).                \tag{1}
$$
The exponent is less than $0.0051$. In particular the inverse construction for arbitrarily long programs cannot be stabilized to a single positive launch. Even possible positive cycles are covered. The proof excluding a repetition uses an external logarithmic-form estimate. On any ray of distinct states, (1) is elementary.

**Escape test without a schedule.** Drop the rotation rule and allow all six choices at every letter. If a single escaping orbit did this forever then among its first $N$ letter boundaries the maximum height would be
$$
                  \Omega\!\left(N^{311/\log_2 6}\right).
$$
The exponent exceeds 120. In fact among all its boundaries at most $O(Y^{(\log_2 6)/311})$ can be at height $\le Y$. This assertion does not rule out such growth.

## 1. A count of words that can occur on one orbit

Regard each letter as a prescribed pair of legal input rows, with the label passed to the next row according to the tables, as in CRITICAL. A sequence of $m$ letters with one specified initial label fixes one residue modulo $2^{311m}$. This follows by solving the anchor recurrences backwards with free terminal anchor, since the total length is at least $311m$. It also follows from the bijection between parity strings and residues.

Without scheduling there are at most $5\cdot6^m$ such residues. On an escape every visit is distinct. Choosing $m$ minimal with $2^{311m}>Y$ gives the unscheduled estimate, hence the maximum-height conclusion. More generally any family with at most $W(m)$ possible length-$m$ strings from all its boundary states, each fixing $a m$ low bits, has at most $W(m)$ **distinct** boundary values below $2^{a m}$ with at least $m$ letters yet to run. No independence is required.

For the scheduled case let $\theta=(D+1)/b$ in the notation of CRITICAL. It evolves by addition of $a/b$ modulo one with $-1<a/b<0$. The number of long choices in the first $i$ positions is $-\lfloor\theta+i a/b\rfloor$. For $1\le i\le m$ these floors have at most $m$ breakpoints in the half-open unit interval in all. Thus at most $m+1$ length strings occur. The bound on the number of residues improves to $B_m$.

## 2. Forcing a repeat

Suppose $N\ge B_m+m$. Look at the first $B_m+1$ boundary values, including $X$. The cumulative score $\lambda Q_t-t$, $\lambda=\log_2 3$, is between $-1$ and $1$ at each boundary, and exceeds $-33$ throughout, by the 30 prefix checks in CRITICAL. Thus every value inside this segment is greater than $2^{-33}X$. At a boundary after $t$ steps the exact affine expansion gives
$$
                     T^t X < 2X+2^{33} t .
$$
Indeed each odd departure contributes half the multiplier from just after it to this boundary, bounded by $2^{34}/2$. Since $t\le312B_m$ and $2^{33}\cdot312 B_m <2^{311m-1}$, every boundary considered is below $2^{311m}$. The numerical inequality holds at $m=1$ and the left side grows by a factor less than five per increment. Every boundary has at least $m$ letters remaining. Two values must coincide by §1. This already proves (1) for distinct rays.

## 3. Ruling out a short cycle here

Use the estimate
$$
       |p\ln 2-q\ln 3|>(484q^{13.3})^{-1},\qquad p,q\ge1
$$
from Rhin via Simons and de Weger, in the form given in [Lagarias, *Ternary Expansions of Powers of 2*, proof of (2.4)](https://arxiv.org/pdf/math/0512006#page=11). We use this published input without rechecking its proof. For a return in $p\le312B_m$ steps with $q$ odd departures, $q\ge1$ since successive halvings cannot return. Multiplying the true height ratios round that segment gives
$$
 0<p\ln 2-q\ln 3
   =\sum_{\rm odd\ departures}\ln(1+1/(3x_i))
   \le\frac{2^{33}q}{3X}.
$$
Therefore $X<2^{41}(312 B_m)^{15}$.

For $m=1$, $312 B_1<2^{14}$ so $X<2^{251}$. But **one** legal letter requires $X\ge 2^{307}$. This last finite check is included in [critical.py](critical.py). For initial row $(59,34,r,w,g)$ and return anchor $r'$ of length $k'$, take
$$
   r+d_i+2^{59}((r'-w)3^{-34}\bmod 2^{k'})
$$
modulo $2^{311}$ and check the lower bound in all 30 cases.

For $m=2$, $312 B_2<2^{16}$ so $X<2^{281}$ whereas minimality of $m$ gives $X>2^{309}$. For each increment of $m\ge2$ the upper bound grows by a factor at most $4^{15}$ and the lower bound by $2^{311}$. This proves the contradiction for every $m$.

**Boundary.** The restriction is on the *actual sequence of rows*. Having a critical odd density, doing a complicated computation, or never descending does not imply using this language. A general solution by this technique would need a restriction on windows of one putative exceptional orbit, with a demonstrable conflict between the number of available strings and the actual height range. No such restriction is supplied here.
