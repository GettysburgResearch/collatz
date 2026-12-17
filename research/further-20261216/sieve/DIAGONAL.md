# A nonquantitative extension beyond fixed powers

**Proposed conditional corollary of [Crossings](CROSSINGS.md).**
Keep its inputs, including those of [Flood](FLOOD.md) and
[Islands](ISLANDS.md). Logs are binary. There is **one** function
$g:[0,\infty)\to[0,\infty)$, chosen using only the jump
and prediction estimates in these arguments, satisfying
$$
          \sqrt t\le g(t)=o(t)\qquad(t\ \text{sufficiently large}),
$$
such that
$$
   \Lambda(m)\ll (m+2)2^{-8g(\log(m+2))}
             \quad\Longrightarrow\quad\sup_j L(j)<\infty .       \tag{1}
$$
Thus a specific size allowance larger than every fixed power
$m^\alpha$, $\alpha<1$, can be used throughout the proof.
The allowance is non-effective and still far smaller than
$m/\log(m+2)$. We do not know that the hypothesis holds.

## 1. Choosing the function

Use the block length b fixed in Flood §2. For each integer
$j\ge32$ choose a finite threshold $t_j$ so large that for
every $t\ge t_j$ both of the following apply.

* At integer $n=2^t$ every law of the clocks, labels and
  phases of Flood §2 satisfying Flood (8) with right side
  $-j\log(n+2)$ has $B_n\ge n^{1-1/(4j)}$. Here require
  the same entropy inequalities after conditioning on any
  event of probability at least $1/2$, allowing one extra
  bit as there. This follows by contradiction on sequences
  at fixed j. Crossings §1 uses only these inequalities
  and the model of phases and clocks. In particular this
  threshold need not refer to any record counts.
* Islands (1) at $\rho=1/(2j)$ and precision $\epsilon=1/j$
  applies to lists of intervals of lengths $r\ge2^{t-2}$.
  The constant there multiplying the sum of log lengths
  may be taken at most $2^{t/8}$. Also
  $\lceil r^{1-\rho/16}\rceil\le r/10$.
  Increase the threshold so that
  $1+s^{1-1/j}\le r^{1-1/(2j)}$ whenever $s\ge2^t$
  and $r\ge s/2$.

Take these thresholds strictly increasing to infinity and
$t_j\ge j^2$. For $t\ge t_{32}$ let $j(t)$ be the largest j
with $t_j\le t$, using 32 at smaller t. Take
$$
 g(t)=\int_0^t\frac{du}{j(u)},\qquad
 f_a(x)=x\,2^{-a g(\log x)}\quad(x\ge1,\ 0<a\le8).
$$
Then $g(t)\ge t/j(t)\ge\sqrt t$ for large t and $g(t)=o(t)$.
Each $f_a$ is increasing, subadditive on positive integers
by its decreasing ratio to x, and
$$
                f_a(2x)\ge 2^{3/4}f_a(x).
$$
On every failure sequence for fixed C, the constant in
Flood (8) is eventually at most $j(\log n)$, including
the indicated conditional version. Thus
$B_n\ge f_{1/4}(n)$ eventually.

## 2. Charges and markings

Assume (1)'s hypothesis. The physical cost in Flood (12)
may use $f_8(2+u)$ in place of the power there, by the same
single-block argument. In Flood (13) use $f_4(2+x)$ at each
charge. Indeed the complementary gap cost before Fisher
is $O(f_8(2+x))$, which covers the logarithmic costs too.
In Flood (14) sum dyadic lengths k with weight $f_8(k)$.
For each generator with log length h, terms below h
cost $O(f_8(2+h))$ by geometric summation. Above h, use
$$
  \sum_{k=2^i\ge h,\ i\ge0}\frac{f_8(k)}k
      \le 2^{-4g(\log(\max(1,h)))}\sum_{i\ge0}2^{-4g(i)}.
$$
This bounds the cost there by $O(f_4(2+h))$ after
multiplication by h. The error sum converges as well.
For the initially excluded gaps of Flood (14) use
$f_8(x)=o(x)$ and the same total length and count bounds.
The large suffix and any other fixed number of charges
$O(f_4(2+N))$ cost $o(B)$ by §1. Fixed rescalings of lengths
affect upper bounds only by constant factors.

Use the first crossing of $m\ge f_1(L)$ in Crossings §2.
Its suffix count bound is now $m\le1+f_1(L)$, and its
geometric argument gives
$$
       \sum_i f_1(L_i)\ll J_n+f_1(n+2)
$$
by $f_1(P/2)\le 2^{-3/4}f_1(P)$. Therefore
$\mathbb E\sum_i f_4(2+L_i)=o_H(B)$ as there, since
$f_4/f_1\to0$. The position costs and frequency of changes
are negligible by the same estimate.

## 3. Prediction and completion

Use the intervals of Crossings §3. For an interval constructed
from a suffix of s dates with $s>h\ge H$, its length r is
between $s/2$ and s at large H. With $j=j(\log s)$, its
jump count is at most
$$
             1+f_1(s)\le1+s^{1-1/j}\le r^{1-1/(2j)} .
$$
The omission allowance of §1 fits in the overlap with
the next interval, or with the known terminal zeros.
The charge in log lengths, even with its variable constant,
is $O(s^{1/8}\log(2+s))$ per interval. The geometric sum
on a piece is $O(L_i^{1/8}\log(2+L_i))=o(f_1(L_i))$.

Here are details to avoid paying for the whole clock
divergence at each value of j. Take each of the two disjoint
lists separately. Give all positions and lengths, including
the h values, as metadata Z of entropy $o_H(B)$. Condition
on a particular Z. Group intervals according to j.
Use Islands (1) on each group with the **marginal clock
divergence on its own dates**, given Z. This localization
also follows directly from its proof. The deterministic
coding in §§2–5 there uses only positions and labels of
the piece and the earlier history at prediction. The only
use of divergence is for the failure moment bounds on
clocks **inside** its disjoint pieces. Under the reference
law these are independent across pieces and their moments
multiply. Thus given a fixed schedule one can apply exactly
those bounds on the marginal clocks, with the same constants.
The shifts are supplied as in that proof at log cost.
The data may use codes conditional on Z.

At fixed Z the sum of marginal divergences is at most
the divergence of the whole conditional clock law by the
product reference. Averaging over Z costs at most
$D_n^*+H(Z)=O(B)$ by Flood (10). All coding weights sum
to $O(B)$ in expectation as in Crossings §3. The coefficients of
both these costs are at most $1/j(\log H)$,
which tends to zero. This proves the same causal
prediction conclusion as in that section.

For the extra index blocks of Flood §6, $f_4(k'R_1+2)/k'$
tends to zero at fixed $R_1$. For the physical partition
of Crossings §4 take, for example,
$$
                  k=\left\lceil 2^{(\log H)^3}\right\rceil .
$$
Then $f_8(2+(H+1)k)/k\to0$ by $g(t)\ge\sqrt t$ at
large t. Subadditivity gives the analogue of its (7)
and k is still fixed in the inner limit. These changes
establish all the negligible charges in Crossings.
The rest of its argument, including the fixed-window
approximation and the limiting contradiction of Flood §8,
applies without change. This proves (1).
