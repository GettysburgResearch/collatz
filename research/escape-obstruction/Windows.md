# A strict entropy drop on proportional windows of every fixed strip

**Explore · PROPOSED, source-qualified written proof.** Use the
positive shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$. All logarithms
and entropies in this note use base two. Put $\gamma=\log 3$ and
$\theta=H_2(1/\gamma)<1$, with $H_2$ binary entropy.

We use the arithmetic observation of [Observation][obs] and its
finite-place Subspace Theorem input, and adapt the replacement
argument of [Replacement §§2–4][rep] and [Channel §§1–4][channel].
The strict gain (1) is an alternate proof of a consequence
of [Curvature §1][curv]. That source already obtains a half-length
gain from three readings and pair energy for odd states even in
a subpower strip. In a fixed strip, passing from odd to shortcut
sampling costs $o(m)$ entropy by recording the bounded delay from
the preceding odd state and adjusting the sampling weights. More precisely,
the delay gaps have bounded discrepancy on every $O(\log M)$
interval. Averaging their weights over a slowly growing number
$o(m)$ of odd dates changes the normalized word entropies by
$o(1)$ and makes the weights uniformly constant up to $o(1)$.
To see the first assertion, moving a word by $o(m)$ positions
only requires its shift and $o(m)$ boundary letters. The second
uses the telescoping log ratios on each interval. The claim
at proportional lengths below half then follows by concavity.

The new feature here is the use of **arbitrary block marginals**
as the references, with a predictable rule for grouping digits.
No product approximation by independent bits, entropy close to
one or ergodicity of a limiting process is assumed. The constants
from the proof can be very small.

## 1. Claim

Fix $F>1$ and $h_*>0$. Let $M\to\infty$ and take $N$ consecutive
**distinct** shortcut states in $[M,FM]$. Suppose $N\ge M^{h_*}$.
Read the parities at a uniformly random starting date, wrapping
cyclically through the segment to form words. Let $H_l$ be the
entropy of the length-$l$ word and set $m=\lceil\log(FM+1)\rceil$.
There are a fixed integer $K>1$ and $\epsilon>0$ depending only
on $F,h_*$ such that eventually
$$
      \boxed{\qquad \frac{H_{\lfloor m/K\rfloor}}{\lfloor m/K\rfloor}
                \ge \frac{\log N}{m}+\epsilon .\qquad}           \tag{1}
$$
The right-hand rate without $\epsilon$ is $H_m/m+o(1)$ by
the parity bijection, and follows without a strict gain from
entropy concavity. In (1) even a block of length proportional
to the whole input must be more random per date. In particular,
on every subsequence with a stationary limit of the parity
words, its entropy rate exceeds the upper limiting count
exponent along that subsequence by a fixed positive amount.
Compare every fixed length with $\lfloor m/K\rfloor$ by
concavity and use continuity at that fixed length.

An odd-return segment in $[M,FM]$ of distinct odd states on
one simple trajectory can be treated by inserting intermediate
shortcut steps. The larger upper endpoint $2FM$ suffices and
the entropy statement concerns the resulting **shortcut** words.
For a primitive cycle take one complete lap. The result by itself
does not exclude a positive count exponent, since a word can have
substantial dependence across proportional subintervals.

## 2. An entropy inequality for an adaptive group

Fix $\delta\in(0,1/2)$ and an integer $B\ge1$, to be chosen
later. Let $u$ denote the uniform law on $\mathbb Z/2^B$.
For any distribution $Q$ there with both parities of mass at
least $\delta$, convolution by $-Q$ satisfies
$$
         \|P f\|_q\le\|f\|_2,\qquad P f(a)=\mathbb E_Q f(a-Z)
                                                                    \tag{2}
$$
for some fixed $q>2$ depending only on $\delta,B$, with
norms relative to $u$. Indeed an odd difference occurs with
positive probability between two independent draws. Thus
every nonconstant Fourier mode contracts strictly in modulus,
uniformly by compactness of these distributions. It suffices
to consider $f\ge0$, $\|f\|_2=1$. Away from 1 use strict
contraction in the 2-norm and compactness. Near 1 write
$f=c+v$, where $c$ is its mean. Uniformly for $2\le q\le3$,
$$
 \|P f\|_q^2=c^2+(q-1)\|P v\|_2^2+O_B(\|v\|_2^3)
$$
by Taylor expansion, since $\|v\|_\infty\le2^{B/2}\|v\|_2$.
Take $q$ close enough to two and then the neighborhood small.

Write $c_0=1-2/q\in(0,1)$. For any jointly distributed group
elements $U,Z$ and a reference $Q$ as above,
$$
 D(U-Z\Vert u)\le (1-c_0)D(U\Vert u)
                       +2\,\mathbb E D(Z\mid U\Vert Q).           \tag{3}
$$
Indeed for any test $g$, the expectation of $g(U-Z)$ conditional
on $U$ is at most twice the conditional divergence plus
$2\log(P 2^{g/2})(U)$. Use the variational formula on $U$
with test $q\log(P2^{g/2})$, then (2), and take the supremum
in the corresponding formula for $U-Z$. Without any hypothesis
on $Q$ the same inequality with $c_0=0$ holds by contraction of
divergence under subtraction (even with coefficient 1 instead of
2 on the conditional term).

Consider a length-$l$ parity block $W$ with fixed total $r$
under its reference law $Q_0$, now an arbitrary distribution on
such words. Its numerator is
$$
     Z(W)=\sum_{j<l} W_j\,2^j3^{r-\sum_{b\le j}W_b},
$$
omitting zero-letter terms. For an integer $d\ge l$ with
$Z(W)<2^d$, take any joint law of $U\bmod 2^d$ and $W$ with
the latter supported in the support of $Q_0$. At each word
position choose the next group by the following rule.

* If at least $B$ positions remain and the probability of a one
  under $Q_0$ given the actual preceding letters belongs to
  $[\delta,1-\delta]$, take the next $B$ letters as one active group.
* Otherwise take one inactive letter.

Move past the group and repeat. Declare the $d-l$ padding digits
inactive. Let $L(W)$ count the **positions** in the active groups.

At the start of each group expose the earlier letters and
earlier bits of $U$. They determine the earlier bits of
$U-Z(W)$. The group of output bits is subtraction modulo $2^B$
on a group of length $B$, with a known translation. Indeed
the terms from earlier letters and the subtraction borrow
are already known because the total $r$ is fixed. Higher terms
do not enter. The first digit of the group's contribution to
$Z$ is its first parity letter, because the multiplier on a
one is odd. Thus (3) applies exactly on an active group, with
conditional reference obtained by pushing $Q_0$ given the
letter history through this map. On other groups use its
unrestricted form.

This gives on $\mathbb Z/2^d$
$$
 \begin{split}
 D(U-Z(W)\Vert u)
  &\le(1-c_0)D(U\Vert u)
      +2\mathbb E D(W\mid U\Vert Q_0)
      +c_0 \mathbb E(d-L(W)).                                   \tag{4}
 \end{split}
$$
Here and below $u$ is the uniform law at the modulus in use.
For precision, at each fixed bit position one can condition
on the identity of its group, the two input histories before
the group and the earlier output bits of the same group.
These data determine all earlier output bits, so summing
the resulting conditional output divergences bounds the true
output divergence from above. The group length was chosen
before reading it, allowing the ordinary chain rule inside
each such group. On the right, revealing the input $U$ group
first and the word group second gives exactly the joint
divergence against $u\times Q_0$ if both terms carry weight
one and we use the full word group in the second term. The
lengths of that decision tree are predictable from its past.
The sum of the first terms alone is at least $D(U\Vert u)$
by the same fixed-bit conditioning argument. Their smaller
coefficient therefore gives (4), charging at most $c_0$ per
inactive bit.

Suppose every length-$B$ subword has $B/\gamma+O_F(1)$ ones.
For $W$ of law $Q_0$ we have
$$
 H(W)\le
    (\theta+\eta_B)\mathbb E L(W)+l H_2(\delta)+B,\qquad
                          \eta_B\longrightarrow0.                \tag{5}
$$
Indeed each active group has at most $2^{B(\theta+\eta_B)}$
possible continuations by binomial counting, irrespective of
its history. Each inactive bit costs at most $H_2(\delta)$
except possibly the last $B$ bits. Again the decision uses
only preceding letters, so no indexing cost occurs.

## 3. Replacement using the actual marginals

Use $m$ consecutive departures from a uniformly sampled
starting date after removing the last $2m$ starting dates
of the segment. For any fixed subinterval of these departures,
and also within the next $m$, the number $r$ of ones satisfies
$$
                     |\gamma r-l|=O_F(1)
$$
where $l$ is its length. This is uniform over all choices by
the endpoint log ratio and the sum $O(m/M)$ of the positive
logarithmic corrections. Conversely, the first $m$ parities
identify the sampled integer because it is less than $2^m$.
Removing dates here or translating a window by $O(m)$
changes the corresponding length-at-most-$m$ entropies from
those of cyclic sampling by $o(1)$, by coupling except on
$O(m/N)$ of the starts and paying the indicator entropy plus
$O(m^2/N)$ bits.

Split the first $m$ positions into $K$ consecutive blocks
$W_i$ of lengths $l_i=m/K+O(1)$ differing by at most one,
numbered **from the right**. Record the total $r_i$ of each
and its maximum suffix excess $P_i$ as in Replacement.
Call this side information $C$, of cost $O_K(\log m)$.
The excesses are bounded in terms of $F$. Condition on $C$
and use the respective conditional marginal laws $Q_i$ of
the blocks as references. Write $W$ for the whole word and
$$
    Z=\sum_i v_i Z(W_i),\qquad
    v_i=2^{\#\text{earlier positions}}3^{\#\text{later ones}},
    \qquad f(Z)=\big[[2^{-m}Z]_{3^{\sum r_i}}\big]_{2^t}.
$$
Brackets denote least residues, using the modular inverse at
the odd modulus. The exponents in $v_i$ use chronological order.
Take $1\le t\le m$ to be specified. By $2^m T^m X=3^{\sum r_i}X+Z$
the actual next $t$ bits are equivalent to $f(Z)$ up to $O_F(1)$
bits given $C$. Indeed $T^m X$ has only boundedly many lifts
above the inner residue, since $3^{\sum r_i}\asymp_F M$. Use
the parity bijection modulo $2^t$ after choosing the lift.

Take independent fresh uniforms $U_i$ of widths
$d_i=l_i+\lceil P_i\rceil+\lceil\log(m+1)\rceil$, as in
Replacement. These widths ensure $Z(W_i)<2^{d_i}$.
Process original blocks from the right. With the remaining
contribution $T_0$ excluding block $i$, including any fresh
uniforms already selected, put
$$
                 G=f(T_0+v_i U_i),\qquad B'=[U_i-Z(W_i)]_{2^{d_i}}.
$$
Then $B'$ is uniform. Given $B'$, one lift bit and one wrap bit
recover $G$ from $f(T_0+v_i Z(W_i))$ as in Replacement §3.
Apply (4) conditionally on $G$ with the **unchanged** reference
$Q_i$, and then average over $G$. The cost
$\mathbb E D(W_i\mid U_i,G\Vert Q_i)$ is at most $D_i$,
the mutual information of $W_i$ with all remaining original
blocks other than itself under the conditioning on $C$.
This uses independence of the fresh uniforms and data processing.
The expected coverage $L_i=\mathbb E L(W_i)$ has its original
conditional marginal value. Hence
$$
 I(B';G)\le (1-c_0)I(U_i;G)+2D_i+c_0(d_i-L_i).
$$
Since $H(G\mid U_i)\ge H(f(T_0))-1$ by reversing a known
translation at the inner modulus, it follows that
$$
 H(f(T_0+v_i Z(W_i)))
   \ge c_0 H(G)+(1-c_0)H(f(T_0))
                   -2D_i-c_0(d_i-L_i)-3.                         \tag{6}
$$
We can instead skip a block at cost $D_i+1$ by conditioning on
it and reversing the translation. Both inequalities keep the
unconditional marginal of the remaining blocks for this fixed
$C$. Thus their costs are deterministic and
$\sum_i D_i=\sum_i H(W_i)-H(W)$ in that conditional law.

## 4. A proportional entropy inequality

As in Replacement §4 run a stationary two-state chain with
transition probabilities $P(1\mid0)=c_0$, $P(1\mid1)=0$.
Include a stationary predecessor. Apply (6) on steps with
predecessor zero, choosing its two terms by that transition.
Otherwise skip the block. At block $K$ always skip.
The selected uniforms occupy a nonadjacent random set $I$
excluding $K$, each other index having probability
$a=c_0/(1+c_0)>0$. In particular the average cost of uncovered
bits in (6) is **$a$ times** their count.

Take $t=\lceil (1+\xi)a m\rceil$, with $0<\xi<1/2$.
Then uniformly over the side information,
$$
 \mathbb E_I H\left(f\left(\sum_{i\in I}v_i U_i\right)\right)
                \ge (a-o_{K\to\infty}(1))m-o_{m\to\infty}(m).
                                                                    \tag{7}
$$
The order is first $m\to\infty$ for fixed $K,\xi,a$, then $K$
large. To see this, the variance of the number of selected indices
is $O_{c_0}(K)$ by geometric decay of the covariance with ratio
$-c_0$. Thus $|I|/K\le (1+\xi/2)a$ except with probability
$o_{K\to\infty}(1)$. For each such list Observation gives
injectivity on all the selected uniform values. Indeed
$l_i+P_i<\gamma(r_i+r_{i+1})-.01m/K$ for large $m$.
The sum of $l_i+P_i$ over the list is below $t$ by at least
$\xi a m/3$. The bound $t\ge m/5$ in that source was used
to dominate a real difference of size $2^{m/10+O(\log m)}$.
Here the whole suffix excess is $O_F(1)$, so those real
differences are polynomial in $m$ and $t\ge a m$ suffices.
In detail, each nonzero $\Delta_i$ of Observation has log
magnitude at most $O_F(\log m)$ by its first real estimate,
whereas nonzero $J$ has magnitude at least $2^t$. All inactive
forms $Z_j$ there remain nonzero. The same two greedy bases
and product estimate apply unchanged with the new margin.
This checks the use of that argument even when $a$ is tiny.
The resulting entropy on a good list is $\sum_{i\in I}d_i$.
Averaging and bounding the omitted cost by the exceptional
probability times $m+O_K(\log m)$ proves (7).

Write $h=(\log N)/m$, $h_K=H_{\lfloor m/K\rfloor}/\lfloor m/K\rfloor$.
Return to the unconditional law by averaging over $C$. The
average of $\sum D_i$ is at most $(h_K-h)m+o(m)$ by §3 and
the cost of $C$. The combined average of the $L_i$ is at least
$$
                 \frac{h-H_2(\delta)}{\theta+\eta_B}\,m-o(m)
$$
by (5) since the sum of the block entropies is at least
$H(W\mid C)=hm-o(m)$. Using (6)–(7) and
$\sum_i d_i=m+O_K(\log m)$ yields
$$
 \frac{H_t}{m}\ge a\frac{h-H_2(\delta)}{\theta+\eta_B}
       -2(h_K-h)-o_{K\to\infty}(1)-o_{m\to\infty}(1).
$$
When $K>2/a$, concavity gives $H_t/t\le h_K$. Therefore
$$
 [2+(1+\xi)a](h_K-h)\ \ge\
 a\left(\frac{h-H_2(\delta)}{\theta+\eta_B}-(1+\xi)h\right)
        -o_{K\to\infty}(1)-o_{m\to\infty}(1).                    \tag{8}
$$
Choose $\xi$ small and $B$ large so that
$1/(\theta+\eta_B)>1+\xi$, and then $\delta$ sufficiently
small that the parentheses have a fixed positive lower bound
for $h\ge h_*/2$. These choices fix $a>0$. Take $K$ sufficiently
large and fixed, then $m$ sufficiently large. This proves (1).

The proof charges arbitrary dependence across large blocks.
It cannot just be repeated at input length $m/K$ because the
true endpoint then has many lifts of its trit residue. Removing
that cost or controlling the block dependence independently is
open. [check_windows.py](check_windows.py) checks the finite
grouping and numerator identities on small words.

[obs]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/compression/Observation.md
[rep]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/compression/Replacement.md
[channel]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/cycle-pressure/Channel.md
[curv]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Curvature.md
