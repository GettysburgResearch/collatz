# The leading zeros and the extra survival cost

**PROPOSED.** This applies [Phase](PHASE.md) to strict growth of ordinary integers. In particular the two costs in [PR 252, Sandwich (1)](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/SANDWICH.md) would coincide. A small **fixed linear** extension works too. The additional argument for unlimited incoming clocks is in [Ancestors](ANCESTORS.md).

## 1. Main claim

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$. For $1\le x<2^n$ define two populations
$$
 \begin{aligned}
 G(t;n)&:\quad T^i x>x\quad(1\le i\le t),\\
 A(t;n)&:\quad x\in G(t;n),\quad
                  T^j m\ne T^t x\quad(0<m<x,\ j\ge0).
 \end{aligned}
$$
For either $E=G,A$ put $E_t=E(t;t)$. Define
$$
 \lambda=\log_2 3,\qquad p=1/\lambda,\qquad H=h_2(p),\qquad
 M_t=2^{Ht}(1+t)^{-3/2},
$$
where $h_2$ is binary entropy in bits. For some fixed $\delta>0$ and every fixed $D>0$, uniformly in $0\le k\le\delta t$,
$$
             |E(t;t-k)|=2^{-k}\big(|E_t|+O_D(t^{-D}M_t)\big).    \tag{1}
$$
For the $A$ estimate in (1) we need the extra reasoning in Ancestors, but no prior lower bound on $|A_t|$.

Since $|G_t|\asymp M_t$ by §2, and using the [bit-horizon bound](PROFILE.md#6-recovering-the-bit-horizon-lower-bound-within-this-argument) $|A_t|\asymp M_t$ for the $A$ corollary, we obtain for some absolute $\delta'>0$,
$$
 \boxed{\displaystyle
   \frac{|E(n+k;n)|}{|E_n|}\asymp 2^{-(1-H)k}
                 \qquad (0\le k\le\delta' n).}                   \tag{2}
$$
Thus the additional exponential cost is $1-H=0.05004447\ldots$ bits per step throughout this range, with only a bounded log error. Formula (1) keeps any oscillation in the leading constant at the later date. An explicit description of the oscillating factor for $G$ and a limiting formula for $A$ are given in [Profile](PROFILE.md). The thresholds are ineffective. No extension to the exclusion of individual growing orbits follows.

## 2. Counts, weights and ordinary launches

We recall details from [PR 252, first note §§2–3](https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/Collatz-Mixing-After-Survival.md). Write $w_i=T^i x\bmod 2$, with $Q_j,q,D(w)$ as in Phase. Use $D(w)$ with an argument for the affine numerator to distinguish it from the accuracy exponent $D$. A length-$t$ word selects a unique $X\in[0,2^t)$, since adding $2^i$ leaves all bits before $i$ unchanged and changes $T^i X$ by an odd number $3^{Q_i}$. Define
$$
 S_i=\lambda Q_i-i,\quad S(w)=S_t,\qquad R(w)=D(w)/3^q.
$$
The endpoint satisfies
$$
 Y=T^t X=2^{S(w)}(X+R(w)),\qquad
 R(w)=\tfrac13\sum_{i:w_i=1}2^{-S_i}.
$$
Call a word positive if $S_i>0$ for all $1\le i\le t$. Then $R(w)\le t/3$ and $X$ belongs to $G_t$.

Conversely at $X\ge2^{0.8t}$ strict growth implies positivity. The log correction through $O(t)$ steps staying at least $X/2$ is $O(t/X)$. A nonzero score at these lengths has absolute value at least $2^{-o(t)}$. Indeed apply the Subspace Theorem as in Phase to $(2^l,3^q)$ with forms $X-Y,Y$ at infinity and coordinates at 2 and 3. The product is $|2^l-3^q|/2^l$, and each possible exceptional line fixes the exponents. This proves separation from zero by more than $2^{-\epsilon t}$ for every fixed $\epsilon>0$ at sufficiently large $t$. It applies also to differences of scores, using differences of exponents when they have the same sign. Opposite signs give immediate separation. Nonempty word scores cannot equal zero.

Under the independent Bernoulli-$p$ law $\Pr_p$ the conversion from mass to counts on a word is multiplication by
$$
                       2^{Ht}\rho^{S(w)/\lambda},
             \qquad \rho=(1-p)/p<1.                              \tag{3}
$$
We use the ballot bound for $h,a\ge0$
$$
 \Pr_p\big(h+S_i\ge0\ (i\le l),\ h+S_l\in[a,a+1]\big)
                    \ll (1+h)(1+a)(1+l)^{-3/2}.                 \tag{4}
$$
For completeness, a centered bounded walk started at $h$ stays nonnegative for $r$ steps with probability $O((1+h)/\sqrt{1+r})$. For $h\le\sqrt r$ stop on exit from $[0,\sqrt r]$ or at time $r$. The upper exit probability is bounded by the stopped first moment. The expected stopped time is $O((1+h)\sqrt r)$ by the quadratic $(x+C)(\sqrt r+C-x)$ with increment bound $C$, whose expected decrement per step is the variance. For (4) use the first third, the reversed walk with negated increments from height $a+1$ on the last third, and the largest atom of the middle binomial count.

Summing against (3) gives $O(M_t)$ words even allowing $S_i\ge-2$ at all dates. At $q=\lceil pt\rceil$ any word has at least one positive cyclic rotation by starting after the minimum partial score. This gives a fraction at least $1/t$ of the fixed-count words, with binomial mass of order $t^{-1/2}$ before the restriction. Hence $|G_t|\asymp M_t$.

## 3. Decoding the relative estimate

Retain $Z$ as in Phase, optionally allowing the visible intervals of its §7. Write
$$
 L_b=\lfloor 2^b X/2^t\rfloor,\quad C_K=X\bmod 3^K,\qquad
 F_s=(T^{t+i}X\bmod 2)_{0\le i<s}.
$$
Put $m=2^{b+s}3^K$, where the nonnegative integer parameters have $m\le2^{\delta t}$ for sufficiently small fixed $\delta$ depending only on the band geometry in Phase. Use $B=(L_b,C_K,F_s)$ for the label. For **any** event $E$ of the form in Phase §1, including arbitrary visible events, we have
$$
 \sum_z \max_\beta
 \left|m\,\Pr_p(E,Z=z,B=\beta)-\Pr_p(E,Z=z)\right|
                               \ll_{D}t^{-D}                     \tag{5}
$$
for every fixed $D$, with dependence on band geometry implicit.

To check this, $F_s$ is a permutation of $Y\bmod 2^s$. The definition of $\theta$ and $2^tY=3^qX+D(w)$ give
$$
 2^s3^K\theta=(X+R(w))/2^t+d,\qquad
 d\equiv -Y3^{-q}\pmod {2^s},\qquad d\equiv-X2^{-t}\pmod {3^K}
$$
for an integer $d$, taking the indicated representative of $\theta$. Thus with $q$ fixed by $Z$, the label specifies the cell of length $1/m$ containing $(X/2^t+d)/(2^s3^K)$ modulo one, and conversely. The difference from $\theta$ is bounded by $R(w)/2^t<2^{-q}$, since the $j$th one in one-based order has zero-based position at most $t-q+j-1$. Omit $q<pt/2$ at exponentially small cost even after multiplying by $m$, choosing $\delta$ small. Expand and shrink each cell by $2^{-pt/2}$ on each side for the other records. Both lengths are admissible in Phase (1) if $\delta$ is strictly smaller than its exponent. This proves (5).

Consequently the count on $G_t$ satisfies the stronger record-wise estimate
$$
 \boxed{\displaystyle
 \sum_z\max_\beta\left|
 m\,\#\{x\in G_t:Z=z,B=\beta\}-
       \#\{x\in G_t:Z=z\}\right|\ll_D t^{-D}M_t .}               \tag{6}
$$
Indeed positivity is a product of allowed orientation tests for each $Z$, since only the intermediate score inside each pair can change. Multiply (5) by (3) on each record. The multiplier is at most $2^{Ht}$ on the relevant records, and any polynomial loss is permitted by taking a higher accuracy in (5). The at most $2^{0.8t}$ small-launch errors remain negligible even when multiplied by $m$. The same proof works for any subpopulation defined by additional visible or per-pair restrictions on the positive words.

This is a mean over records of the **maximum relative cell error** for a linear number of bits. For instance, it transfers to any nonempty subset of the next $s$ parity words with relative error $O_D(t^{-D})$, even for an exponentially small fair probability. It gives no guarantee for an adversarially prescribed individual record.

## 4. Leading zeros and the half-height tail

Take just $b=k$ in (6), requiring the all-zero label. The count on the left is for genuine launches $0<X<2^{t-k}$. This proves (1) for $G$.

A second consequence for the same range is
$$
 \#\{0<X<2^{t-k}: T^i X\ge X/2\ (0\le i\le t)\}
                             \ll 2^{-k}M_t.                      \tag{7}
$$
For large $X\ge2^{0.8t}$ the scores are all at least $-2$ by §2. That weaker condition still factors on each record, with conversion weight $O(2^{Ht})$ and total count $O(M_t)$. Use (5) as before, absorbing the small $X$.

One cannot directly infer (1) for $A$ by throwing away an unconditionally small fraction of $G_t$. An additive inverse-power error can exceed the **entire** mass of the specified leading zeros. [Ancestors](ANCESTORS.md) addresses this separate issue.
