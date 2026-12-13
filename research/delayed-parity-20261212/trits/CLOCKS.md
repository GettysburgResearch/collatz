# A prescribed fractional moment for the trit Fourier sum

**PROPOSED written theorem.** This is an extension of
[PR 231, PRESSURE][P]. It uses the analytical arguments
of that series including its version of the rational
Subspace Theorem, [GAPS][G], [CUTS][U], [FINITE][F] and
[CLOCKED][C]. The application to Collatz biases and the
sharp $L^v$ threshold through $v=2$ are in [TILTED](TILTED.md).
All logs here are natural.

## 1. A sufficient clock condition

Keep the setup of [PRESSURE][P]. In detail, let M be $2^L$
with fixed positive integer L. The iid clocks have positive
law $\pi$ on a finite alphabet. Each clock t has a nonconstant
grade function $0\le r_t\le L$, $Q_t=3^{r_t}$, and an integer
list $D_t$ of size $d_t\ge1$ with distinct residues modulo M.
At grade zero require $D_t=\{0\}$. Suppose
$$
             \bar b=\mathbb E_\pi\log(M/Q)>0.
$$
Put
$$
 f_t(x)=\left|d_t^{-1}\sum_{d\in D_t}e^{2\pi i d x}\right|^2,\qquad
 w_t=f_t s_t ,
$$
where the $s_t$ are continuous on the circle, take values in
$[0,1]$, and equal one at zero. For some clock and some
integer $j\ge0$, require $s_t(x)=1$ to imply $2^jx=0\bmod1$.
For a clock string of length n use labels $a_i\in\mathbb Z$
and phase representatives satisfying
$$
 x_0=0,\quad Q_{t_i} x_{i+1}=M x_i+a_i,\quad
                 -1/2<x_{i+1}\le1/2,\quad a_0\ne0.
$$
Write $Z_n=\sum_{\rm paths}\prod_{i<n} w_{t_i}(x_{i+1})$.

**Theorem.** Fix any finite $q>1$. Then
$$
 \boxed{\displaystyle
        \mathbb E_\pi (Q/d)^{1/q}<1
       \quad\Longrightarrow\quad
        \mathbb E Z_n^{1/q}\ll_A n^{-A}\quad(A>0).}               \tag{1}
$$
The condition implies $\mathbb E_\pi\log d>\mathbb E_\pi\log Q$.
The earlier [PRESSURE][P] conclusion for some unspecified q
follows as a special case by taking q large. The change here
is to **keep** the relative entropy cost of atypical clock
frequencies at positive jump density. A placement of sparse
stretches chosen from the clock itself can distort those
frequencies. The cuts of [CUTS][U] allow the cost to survive
this selection.

## 2. Preparing a jump limit

Give the clocks and admissible paths any joint law, writing
$\nu$ for the clock marginal and $D_n=D(\nu\Vert\pi^n)$.
Use J for the number of jumps $a_i\ne0$, $B=\mathbb E J$,
and K for the sum of conditional clock divergences given
all previous clocks and labels. Thus $D_n\le K$. Put
$$
 F_q= H(\text{labels}\mid\text{clocks})
         +\mathbb E\sum_{i<n}\log w_{t_i}(x_{i+1}) -qD_n.
$$
We first prove that some $c,C>0$ satisfy
$$
             B\ge C\log(n+1)\quad\Longrightarrow\quad F_q\le-cB. \tag{2}
$$
Otherwise take a sequence with $\log(n+1)=o(B)$ and
$F_q\ge-o(B)$. Write $H_i$ for the entropy of label i given
both pasts and the current clock. As in [PRESSURE §1][P]
the chain rule gives
$$
 H(\text{labels}\mid\text{clocks})-D_n
                         =\sum_i\mathbb E H_i-K.
$$
Use [GAPS (11)][G] with $\epsilon=1/2$ to get $K=O(B)$.
Pass to a subsequence on which $D_n/B\to\Delta<\infty$.

### Modified cuts

Use the marking of [CUTS §§2–3][U]. Its first two
conditions in (3) hold, and its third condition is replaced
by $D_n=O(B)$. We record the necessary changes.

An item consists of a jump and the following zero steps.
The marking only uses the first two conditions up to and
including the description Z of the resulting pieces in
[CUTS (7)][U]. In particular $H(Z)=o(B)$ and the expected
number of pieces is $o(B)$. The sum, over retained items
with gap length h above T, of $\log(1+h)$ is negligible
in expectation divided by B as first n then T go to infinity.
Given Z the total expected clock divergence is now $O(B)$,
by $D_n+H(Z)$. To predict the labels of a marked piece we
need to record failures of clock regularity. A piece with
last gap $h\ge A=A_n\to\infty$ fails with probability at most
$O(e^{-c_0h^{1/8}})$ under the product clocks on its given
physical interval. It costs at most $O(C_n\log^2(1+h))$
to supply its labels, where $C_n\le\log A$ is the parameter
of that marking. For the sum of these costs on failures
the conditional product-law exponential moment with multiplier
$A^{1/16}$ is bounded by two to the number of pieces for
large n. This uses disjoint intervals and
$A^{1/16}C_n\log^2(1+h)=o(h^{1/8})$ uniformly for $h\ge A$.
Thus the entropy variational inequality gives expected cost
$o(B)$. The augmented list W of [CUTS §3][U] still has
entropy $o(B)$. With W supplied, every marked label is
determined from the past and the current clock.

Writing $p_i^W,H_i^W$ for the causal clock laws and conditional
label entropies with W supplied, the chain rule now gives
$$
 F_q\le o(B)+\sum_i\mathbb E\left[
        \mathbf1_{\rm retained} H_i^W-D(p_i^W\Vert\pi)
                          +\log w_{t_i}(x_{i+1})\right]-(q-1)D_n. \tag{3}
$$
Indeed the joint entropy less the expected negative product
clock log likelihood is the conditional label entropy less
$D_n$. The total causal clock divergence after supplying W
is bounded by $K+H(W)=O(B)$.

### Limit measure

Take the limit of the item lists seen from jumps, summing
over the jumps on each path then taking expectation divided by
B. We use the construction and upper semicontinuity argument
of [PRESSURE §§2–3][P] unchanged. More explicitly, item lengths
are tight by [GAPS (3)][G], all flags have $o(B)$ expected
changes and the phase interval can first be closed at both
ends. Extract a stationary item limit and integrate counting
measure on the dates in the current item. This gives the
conservative tower measure m with mass one on jumps. Every
flag is invariant modulo null sets. The equations hold and
half-integer phases are null as in [CLOCKED §1][C].
At date zero take $\mathcal P$ to include the strict past
of clocks, labels and phases, the current phase and flag.
Write
$$
 h_0=H(a_0\mid\mathcal P,t_0),\qquad
 k_0=D(\mathcal L(t_0\mid\mathcal P)\Vert\pi)
$$
for the realized quantities. Then $\int h_0,\int k_0<\infty$
and
$$
 (q-1)\Delta\ \le\
          \int [\mathbf1_{\rm retained} h_0-k_0
                       +\log w_{t_0}(x_1)]\,dm.                  \tag{4}
$$
Indeed the hypotheses of the argument passing to the limit
are still $K=O(B)$, expected causal divergence $O(B)$ after W,
and $\log(n+1)=o(B)$. They control the positive entropy tails
by [GAPS (3),(4),(12),(13)][G]. The date age from the preceding
jump is known in the past, and its bounded slices have finite
measure. Finite partitions of the past there only increase
the entropy and decrease the divergence. Equation (4) is
that limit of (3), with the scalar $(q-1)D_n/B$ retained.
## 3. Recovering the cost of finite components

Disintegrate the stationary item probability over ergodic
components $\lambda$ with probability measure $\rho$, and write
$m_\lambda$ for the corresponding date tower. The flags are
constant on each component. When $R_\lambda=m_\lambda(1)$
is finite, denote the one-clock law under $m_\lambda/R_\lambda$
by $\gamma_\lambda$. We claim
$$
 \boxed{\displaystyle
 \int_{\rm retained,\ finite} R_\lambda
         D(\gamma_\lambda\Vert\pi)\,d\rho(\lambda)\le\Delta .}    \tag{5}
$$

To prove (5) use [CUTS §4][U]. Partition each consecutive
retained portion into blocks of k items, allowing initial
and final parts, and give their physical lengths plus flags
marking the shorter parts. Use any one of the k offsets for
the subdivision. The enlarged list $W_k$ satisfies
$$
        \lim_{k\to\infty}\limsup_n H(W_k)/B=0
$$
uniformly over offsets. The same proof of [CUTS (10)][U]
applies by the retained log-gap bound. Conditional clock
divergence given this list averages at most $D_n+H(W_k)$.
Keep all full blocks with physical length $l\le D_0 k$ for
some fixed $D_0$ and let $\widehat\gamma$ denote the empirical
clock law on a block. Given the list, the blocks' locations
are specified. On product clocks
$$
         \mathbb E\exp(lD(\widehat\gamma\Vert\pi))
                          \le(l+1)^{|\text{alphabet}|}
$$
by the multinomial type bound. Thus on the selected blocks
the expected sum of $lD(\widehat\gamma\Vert\pi)$ under the
actual law is at most
$$
 D_n+H(W_k)+|\text{alphabet}|(B/k)\log(1+D_0 k).
$$
Here the blocks are disjoint given the list, their expected
number is at most $B/k$, and we used the entropy variational
inequality.

Average over offsets. Every k-item window of consecutive
retained items is used once. After division by B the left
side becomes the normalized expected sum over these window
origins of
$$
          \mathbf1_{l\le D_0 k}\,(l/k)D(\widehat\gamma\Vert\pi).
$$
For fixed k this quantity is bounded and determined by a
finite window of items, so we may pass to the stationary
item limit. Send k to infinity and use Fatou. On a finite
retained component $l/k\to R_\lambda$ and the empirical
law converges to $\gamma_\lambda$ by the item ergodic theorem.
We thereby obtain (5) restricted to $R_\lambda<D_0$. Increase
$D_0$ to conclude.

## 4. Strict loss on each component

As in [PRESSURE §§4–5][P], ergodic components are measurable
from the past, and on an infinite component the time
averages of $\log(M/Q)$ converge almost surely to $\bar b$
with all clock frequencies those of $\pi$. Only the finite
integral of $k_0$ is needed for this latter assertion. On
every retained infinite component,
$\int(h_0-k_0)\,dm_\lambda\le0$ by [CLOCKED][C] and
[PRESSURE (8)][P]. Hence the integral on the right of (4)
is strictly negative on each such component. Indeed vanishing
of $\log s_{t_0}(x_1)$ would force dyadic phases at infinitely
many future dates, then dyadic phases throughout by going
backwards. Their orders decrease going forward until all
labels vanish, contrary to recurrence of the jumps.
On a marked component all terms are nonpositive, and equality
would force the conditional clock law $\pi$, giving the same
contradiction on both types of tower.

### Finite retained components with arbitrary clock law

Normalize one such component to probability, with one-clock
law $\gamma$. We need the bound
$$
 \int [h_0-k_0+\log f_{t_0}(x_1)]\,dm_\lambda/R_\lambda
    \le (\mathbb E_\gamma\log(Q/d))_+-D(\gamma\Vert\pi).          \tag{6}
$$
For any l the entropy chain rule as in [PRESSURE (8)][P]
gives, under this probability,
$$
 l\int (h_0-k_0)
   = H(a_{[0,l)}\mid\mathcal P,t_{[0,l)})
      -\mathbb E D(\mathcal L(t_{[0,l)}\mid\mathcal P)\Vert\pi^l).
$$
The divergence is at least $l D(\gamma\Vert\pi)$ by convexity
and the chain rule. Given the past and clocks, the initial
phase is known. By the variational inequality, the entropy
on the right plus the expected sum of the log masks f is at
most $\mathbb E\log A(\mathbf t,0)$ with A as in
[FINITE §3][F]. Here A is the sum of the mask products over
**all** lifts including the all-zero path at zero. Its maximum
over starting phases is attained at zero.

We justify
$$
    \limsup_l l^{-1}\mathbb E\log A(\mathbf t,0)
                    \le (\mathbb E_\gamma\log(Q/d))_+ .           \tag{7}
$$
The proof in [FINITE §2][F] applies to an arbitrary stationary
ergodic clock with positive mean grade, giving a limsup for
the log maximum count per date of at most
$(\mathbb E_\gamma\log(d/Q))_+$. Indeed [FINITE (3)][F] is a
relative entropy identity before imposing the positive
entropy surplus, and each digit entropy is bounded by
$\mathbb E_\gamma\log d$. The identification of the reversed
collision probability in [FINITE §3][F] multiplies by
$\prod Q_i$ and divides the maximum count by $\prod d_i$.
Use the same argument for the time reversal of this ergodic
clock and apply bounded convergence for the upper limit
since $0\le l^{-1}\log A\le L\log3$. If the mean grade is
zero, $A=1$. This proves (7), and hence (6).

Combine (6) and (5). Relative to the normalized integral of
the right side of (4), subtract a further
$(q-1)D(\gamma\Vert\pi)$ on each finite retained component.
The resulting integrated quantity over all towers must be
nonnegative by (4)–(5). But the resulting normalized quantity
here is bounded by
$$
 (\mathbb E_\gamma\log(Q/d))_+
         -q D(\gamma\Vert\pi)+\int\log s_{t_0}(x_1).
$$
If the expectation is positive, the first two terms sum to at
most $q\log\mathbb E_\pi(Q/d)^{1/q}<0$ by the variational
inequality. If it is nonpositive we still have strict
negativity unless $\gamma=\pi$, in which case recurrence of
the clock with the dyadic test forces strict loss from s by
the same phase argument. Every component therefore has
strictly negative contribution. This contradicts (4) and
proves (2).

## 5. Summation

By strictness in (1) choose a slightly smaller $q'>1$ still
satisfying the clock condition, so (2) holds for $q'$.
The variational formula [PRESSURE (9)][P] states that
$q\log\mathbb E Z_n^{1/q}=\sup F_q$, also on restricting
the clock strings. Follow [PRESSURE §6][P]. Except on a set
of clock probability $O(e^{-c_1\sqrt n})$, the sum of the
log real drifts up to every $k\in[\sqrt n,n]$ is at least
$\bar b k/2$. There the minimum number of jumps of a
primitive path divided by $\log(n+1)$ tends uniformly to
infinity, by the Subspace Theorem argument in that section.
Use $F_q\le F_{q'}$ and (2). On the exceptional set,
$D_n\ge c_1\sqrt n-O(1)$ and
$F_q=F_{q'}-(q-q')D_n$. The first term is at most
$O(\log(n+1))$, by (2) for large B and [GAPS (11)][G] for
smaller B. Both restricted moments therefore satisfy (1).

[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[C]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md
