# Predicting the last gap from both ends of the next integer

**Explore · PROPOSED.** This is a consequence of
[ReverseGaps](ReverseGaps.md), using the same arithmetic input.
None of these predictors sees all the bits.

Take primitive cycles of the ordinary positive odd map with odd
minimum $M\to\infty$, odd maximum $M^{1+o(1)}$ and odd period
$K\ge M^{1/2-o(1)}$. The last hypothesis is conditional as
explained in ReverseGaps if one starts just with growing narrow
cycles. Write $n=\lceil\log_3 M\rceil$, $\gamma=\log_2 3$,
$2^{g_i}x_{i+1}=3x_i+1$, $\pi_i=g_i\bmod2$. Use binary logs
and the uniform odd date.

## 1. A constant error probability

For some fixed $c>0$, even with the cycle known, every rule
based on $\pi_i$ and the next $r=\lfloor cn\rfloor$ gaps
misidentifies $g_i$ on **more than one date in ten thousand**
for all sufficiently large cycles in the sequence. In particular
more than this fraction of all gaps are at least three, by trying
the rule odd $\mapsto1$, even $\mapsto2$.

Indeed the mean gap is at most $2$ eventually by telescoping.
Given a predictor with error probability $p$, issue the
error flag and, on an error, the actual positive integer.
A geometric law maximizes the entropy at fixed positive mean
by nonnegative divergence. Hence the conditional entropy is at most
$$
        H_2(p)+p\log(2e/p)\le p\log(2e^2/p^2).
$$
The limit at zero is zero. For $0<p\le10^{-4}$ the last
expression is increasing and at most $.0031$ by $e<3$ and
$18\cdot10^8<2^{31}$. This contradicts (45).

## 2. Adding real precision

Let $0<\delta<1/2$ and $B=2^{\lfloor(1-\delta)\log M\rfloor}$.
In addition reveal $L_i=\lfloor x_{i+1}/B\rfloor$. For every
$r=o(n)$,
$$
 \liminf H(g_i\mid\pi_i,g_{i+1},\ldots,g_{i+r},L_i)
     \ \ge\ \frac{(1/2-\delta)\gamma-1-\log(203/200)
                               +(2/5)(\gamma-1)}{1+2/5}.         \tag{54}
$$
At $\delta=.001$ this is greater than $.0023$ by the same
bounds on the logarithms as in [the grid check](check_trit_norm.py)
and $\gamma<1.6$. It holds with lower bound $.0023$ at
$r=\lfloor c'n\rfloor$ for sufficiently small fixed $c'>0$
by the diagonal argument used in (45). Consequently the error
in that case is more than $1/20000$, using
$18\cdot20000^2<2^{33}$. This includes any rule given both
$$
         x_{i+1}\bmod (3\cdot2^r),\qquad
                             \lfloor x_{i+1}/B\rfloor .
$$
Indeed $\pi_i$ fixes $x_{i+1}\bmod3$ by the last step, and
the $r$ following gaps fix at least $r$ low binary digits.

**Proof of (54).** The main issue is that $L_i$ could appear
to be fresh side information at each date. We give a single
label $Z$ for the whole $2n$-step window, at entropy cost
$\delta\log M+o(n)$, which supplies all these readings once
the relevant cumulative gap sums are known.

Write $s_j=\sum_{0\le i<j}g_i$. By (48) and its offset bound
we have, uniformly for $1\le j\le2n$,
$$
         x_j=3^j2^{-s_j}x_0+O(M^{o(1)}),\qquad
                     s_j=\gamma j+o(n).
$$
For every $j$ and every integer $s$ in these allowed ranges
partition the input interval $[M,M^{1+o(1)}]$ at the changes
of $\lfloor3^j2^{-s}x_0/B\rfloor$. The combined partition
has at most $M^{\delta+o(1)}$ pieces by counting the cuts and
using $O(n^2)$ pairs $(j,s)$. Include the piece number in $Z$.
If any of the true outputs $x_j$ are within the error bound of
a multiple of $B$, include a flag and the entire $x_0$ on this
event. There are at most $M^{\delta+o(1)}$ such possible
integer outputs per date, and the date is uniform on $K$
distinct integers. The union bound gives probability $o(1)$
and the extra entropy cost is $o(n)$. Thus $Z$ supplies
$L_i$ given $s_{i+1}$.

Run (49)–(53) with $Z$ in the initial record together with all
block totals. Record also the total of the future word used
in the upper bound, at cost $O(\log n)$. The lower bound (49)
loses at most $H(Z)$. Every cross-entropy term for the block
reference is now conditioned on $Z$, all recorded totals and
the already-read later gaps of that block. These data give
$s_{i+1}$ by subtraction, so they supply $L_i$. The same is
true while encoding the future word in reverse. Thus away
from the same $o(n)$ boundary cost, the two conditional entropy
sums in (53) can use the stationary quantity on the left of
(54). Let $\tau\downarrow4/7$ as before. This proves (54).

## 3. Consequence for the price envelope

At a date with $g_i\ge3$, the odd launch is $x_i=4u+1$ with
$u$ odd. It has three shortcut parities $100$ and the smaller
launch $4u$ has $001$. After three shortcuts both give
$(3u+1)/2$, each with one odd departure. Thus at the shortcut
date $j$ corresponding to $x_i=Y_j$, the ratio in
[Quarter](Quarter.md) satisfies
$$
               R(2^j t)\ge\frac{x_i+t}{x_i-1+t}>1
                             \qquad(1/4\le t\le1/2).
$$
We use the unrestricted price here. If launches are required to
be prime to three, the smaller launch additionally needs
$3\nmid4u$.

The preceding lower error bound consequently excludes the
no-loss branch in Quarter for narrow, long cycles under the
stated hypotheses. Together with (39) it forces positive
measure of comparisons of both signs. It does not exclude the
synchronized rivals in (40) or the possibility of loss at
the vast majority of dates.
