# Adding the contributions of all inverse paths on one ternary input

**PROPOSED.** Use the positive shortcut $T(2a)=a,\ T(2a+1)=3a+2$ and the [ternary test](Collatz-ternary-holes.md) from [PR #259, Anchor](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/ancestors/ANCHOR.md). Every mark and inverse path uses the same uniform $U\in\mathbb Z_3$. We determine the hit probability up to constants for fixed $m$. The lower estimate uses all contributing integers, at all dates and clocks.

## 1. Statement

Fix $m\ge32$, $J\ge1$. Put $y_t=T^t m$ and keep the distinct marks up to just before the first repetition as in the first note. Call a hit **ordinary at scale $J$** if it takes at most $Q_t(m)+J$ inverse odd steps from some mark $t$. Such a hit is a true integer merger with a smaller start, valid for every $U$.

Take the set $\mathcal C_J$ of triples $(a,t,\ell)$ with $a$ positive and **odd** and
$$
  T^\ell a=y_t,\quad T^i a\notin\{y_0,\ldots,y_t\}\ (i<\ell),
  \qquad Q_\ell(a)-Q_t(m)=J .
$$
This marks the instant of the last exact inverse division by three. Write $k=\ell-t$ for a triple and
$$
 W_J=\sum_{\mathcal C_J}(m/a)^2.
$$

**Theorem.** In the absence of an ordinary hit at this scale,
$$
       \boxed{\quad c\,W_J/m\ \le\ P_J(m)\ \le\ C W_J.\quad}       \tag{1}
$$
Here $c,C>0$ are absolute. More generally take any subset of these triples and count hits **through** that subset, meaning that the exact cut after $Q_t(m)+J$ inverse odd steps is one of the specified triples. The same bounds hold with the restricted sum. In particular at one triple the hit probability is comparable to $(m/a)^2$ with absolute constants, by the one-triple refinement below. In the ordinary-hit case $P_J=1$.

Thus in the hypothetical minimum case, the size of the holes in aggregate is decided by a sum over ordinary integers. The remaining task is to control that sum from below as $J$ grows, or force an ordinary hit. This theorem alone supplies neither conclusion.

## 2. Preliminaries on actual paths

Until the cut every legal ternary division is also a true integer division. In the absence of an ordinary hit all states through this part of the path are at least $m$, and every triple in $\mathcal C_J$ is available for every $U$. Its marked pair after reversal is
$$
                   (a,\ a+2^k U).
$$
The two-pair argument in [the first note, §3](Collatz-ternary-holes.md) gives at most two triples for a fixed $a$ even as $J$ varies. The upper bound in (1) follows from the continuation estimate there with $f(x)=(x+2)^{-2}$. It suffices to prove the lower estimate on arbitrary finite sets of triples.

We need a uniform comparison
$$
                    a/m\asymp 2^k/3^J.                             \tag{2}
$$
Here is a proof to include finite paths that meet a cycle. On any finite trajectory segment of distinct positive integers, the number of states below $2^h$ is $O(2^{Hh})$, where $p=\log_3 2$ and $H=h_2(p)<1$. Ignore the last $h$ positions. At most $O(2^{Hh})$ potential starts below $2^h$ have $Q_h>ph-2$ by the parity bijection and the binomial tail. For every other start the state $h$ steps later is below $2^{h-1}$ for large $h$. Indeed with $q=Q_h$ the linear term is below $3^q$, and placing the odd steps last bounds the additive term by $(3/2)^q$. The shifted positions are distinct. Iterating the resulting count bound downward proves the assertion. This argument is also used in [PR #259, Escape §2](https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/ancestors/ESCAPE.md).

The sum of reciprocals over such a segment is bounded absolutely by dyadic summation. Consequently the product of $1+1/(3x)$ over its odd departures lies between 1 and an absolute constant. Both paths to $y_t$ are simple, since a repetition on the incoming path would force an earlier occurrence of the terminal mark. Comparing their multiplicative formulas for $y_t$ proves (2).

## 3. Many inverse words of bounded additive correction

For a forward binary word $w$ of length $n$, with $q$ ones, write
$$
 F_w(x)=M_w(x+R_w),\qquad M_w=3^q2^{-n},\qquad
 R_w=\sum_{i:w_i=1}\frac{2^i}{3^{Q_{i+1}(w)}}.
$$
Indices start at zero. Put $R_\varnothing=0$. The inverse actions of a word are read in reverse. A word is positive when every nonempty forward prefix has multiplier greater than 1.

**Stopping lemma.** For every real $X\ge1$ there is a family of positive words with
$$
      X<M_w\le(3/2)X,\qquad R_w\le K,\qquad
      \sum_w 3^{-q}\gg X^{-2}                                      \tag{3}
$$
for an absolute $K$. The same family works for every target at that threshold. We can restrict to $n\le C(1+\log X)$ with an absolute $C$.

Generate letters in inverse order independently, with probability $3/4$ of an odd letter. Write $S_i$ for the log multiplier of the first $i$ generated letters, with increments $\log(3/2)$ and $-\log 2$. The drift is strictly positive. Stop at the first $S_n>\log X$ and reverse to get $w$. Every proper suffix has multiplier at most $X$, so $w$ is positive. The probability of that stopped word is $3^q4^{-n}=M_w^2 3^{-q}$.

We justify the uniform bound on $R_w$ with positive probability. The expected number of visits by this random walk to any interval of length $\log(3/2)$ is bounded absolutely. After its first entry, any return after $j$ steps requires an independent displacement at most $\log(3/2)$, an exponentially small probability in $j$ by the exponential moment with negative argument. For a prefix of length $i$ of the reversed stopped word, let $L_i=S_n-S_{n-i}>0$. Its contribution to $R_w$ at the next letter, if odd, is $e^{-L_i}/3$. For each fixed $i\ge1$, sum over all possible split times $n-i$. For any fixed final $i$ letters with log multiplier $L>0$, the earlier level must belong to
$$
                  (\log X-L,\ \log X+\log(3/2)-L].
$$
Drop all other stopping requirements. Independence at each deterministic split and the visit bound give
$$
 \mathbb E[{\bf1}_{n\ge i}e^{-L_i}]
 \le C\,\mathbb E[{\bf1}_{S_i>0}e^{-S_i}]
 \le C\left(\tfrac34\sqrt{2/3}+\tfrac14\sqrt2\right)^i .
$$
The base is less than 1. Including the empty prefix shows $\mathbb E R_w=O(1)$. The same exponential moment gives $\Pr(n>N)\le X^{1/2}\mathbb E e^{-S_N/2}$, so absolute choices of $C,K$ retain at least half the probability under both restrictions. This proves (3).

## 4. Placing the words at each cut

At any cut $a$ choose a single inverse letter $D$ from $A(x)=2x$ and $B(x)=(2x-1)/3$ whose output is outside the **entire** marked orbit. Such a choice always exists. If both outputs were marks, their common image $a$ would be the cycle entry, the only possible mark with two marked predecessors. The cycle entry cannot itself be a cut. It cannot reach a mark earlier than itself, and as a starting mark it would violate the avoidance condition when the target index is at least its own. Here $\ell>0$ by $J>0$.

After this letter no further inverse word can encounter a mark. Indeed on $\mathbb Z[1/3]$ the forward map uses parity modulo 2, and each of $A,B$ is a right inverse. A mark subsequently encountered would iterate to $D(a)$, contradicting forward invariance of the marked set.

Use (3) with $X=2a/m\ge2$. Follow $D$ by the inverse of each chosen $w$. In forward order the combined word is $v=w$ followed by the letter for $D$. Let $n=|v|$, $q=Q_n(v)$, $L=k+n$. The real terminal value and the corresponding ternary coordinate are
$$
 b=D(a)/M_w-R_w,\qquad b+2^L3^{-q} U.
$$
We have $-K\le b<m$, $b\in\mathbb Z[1/3]$. Paths reaching below $m$ earlier already succeed. The condition that the final coordinate is ternary integral suffices for every intermediate one, by the forward affine branches. This is a single congruence class of $U$ modulo $3^q$ since $3^q b$ is integral. Call this event $E$. These labeled events have total mass $\gg W_J$ by (3), allowing for $D$. Additionally (2) gives
$$
  3^q\asymp 2^L3^{-J},\qquad
  L-J\log_2 3=n+\log_2(a/m)+O(1),\qquad
  0\le\log_2(a/m)\le n\log_2(3/2).                              \tag{4}
$$

## 5. Overlap across different cuts and clocks

This is the step that permits adding different integers on a common ternary input. Fix one event $E$. Sum its intersections with all labeled $E'$ having $q'\ge q$, using primes for the latter data. Write $e=q'-q\ge0$, $\Delta=L'-L$. From (4),
$$
                    2^\Delta\asymp 3^e .
$$
For fixed $e$ there are a bounded number of $\Delta$, and negative $\Delta$ are bounded. An intersecting event has conditional mass $3^{-e}$ given $E$.

First take $\Delta\ge0$. Elimination of $U$ at a common point gives
$$
                  c=3^e b'-2^\Delta b\in\mathbb Z,\qquad
                  |c|\ll m2^\Delta.                               \tag{5}
$$
In fact the difference belongs to both $\mathbb Z_3$ and $\mathbb Z[1/3]$. For fixed $e,\Delta,c$, the number $b'$ is fixed. Its forward parity sequence uniquely determines the first $n'$ steps for **each** possible length. There is at most one such length because the first $n'$ letters have $q'$ ones and the state immediately afterwards is **odd**, namely $a'$. Two candidate lengths would force an additional odd departure. Thus $a'$ is fixed and there are at most two choices of the original triple. This argument works even if $b'$ is negative, since parity determines forward iteration throughout $\mathbb Z[1/3]$.

By (4), $\Delta\le(1+\log_2(3/2))n'+O(1)$. Hence for all sufficiently large $\Delta$ take $r=\lfloor\Delta/2\rfloor\le n'-1$. The first $r$ forward letters of $b'$ form a positive prefix of $w'$. There are at most $2^{Hr}$ such prefixes by the binomial tail. Each fixes $b'\bmod 2^r$ in $\mathbb Z[1/3]$ by the parity bijection, hence fixes $c\bmod2^r$ by (5). The interval in (5) thus permits
$$
                 O\big(m\,2^\Delta 2^{-(1-H)r}\big)
$$
values of $c$. Bounded nonnegative $\Delta$ use just (5). For bounded negative $\Delta$, use $2^{-\Delta}3^e b'-b\in\mathbb Z$ instead, with $O(m)$ possibilities. Multiplying by $3^{-e}$ and summing the resulting geometric series yields
$$
            \sum_{E':q'\ge q}\Pr(E\cap E')\ll m\Pr(E).
$$
If $Z$ counts all the events that occur, this proves $\mathbb E Z^2\ll m\,\mathbb E Z$. Cauchy–Schwarz gives $\Pr(Z>0)\gg W_J/m$, proving (1). All sums can first be taken over finite sets of triples and then increased to include every triple.

**One triple.** For a fixed cut and fixed preliminary letter, the $m$ loss can be removed. In (5) the contribution of $D(a)$ cancels exactly because $M_{w'}/M_w=3^e2^{-\Delta}$. The remaining terms use $R_w,R_{w'}\le K$. This replaces $m$ by an absolute constant, also for negative $\Delta$, proving the stated refinement.

## 6. Interpretation

The $3/4$ tilt makes the exponent two the actual probability cost of continuing from any one cut. Even the common-input overlap among all cuts costs at most a factor depending on the fixed launch. A lower bound based only on the existence of a single cheap cut can still miss the contribution of many different ancestors. The arithmetic question is how much weighted mass appears at a particular excess $J$, with no replacement of the actual endpoint by fresh independent trits.
