# Cancelling a source divergence against the next observation

**Explore · PROPOSED, written proof.** On a long single
trajectory, the law of a parity word nearly repeats at any
fixed short time shift. One can charge an extra divergence
on a **prefix** of the source and cancel it against entropy
of the next observation of the same length. The result below
improves [Tilt](Tilt.md) under a local criticality assumption.
All logs and entropies are binary.

## 1. Entropy statement

Let $k\to\infty$ and let $X$ have any finite law on positive
integers. Use $T(2u)=u,\ T(2u+1)=3u+2$. Write $W_j$
for the **word** of the first $j$ parities, $J_j$ for its
weight and $\gamma=\log 3$. Assume

1. $H(\lfloor X/2^k\rfloor)=o(k)$.
2. $\max_{0\le j\le k}|\gamma J_j(X)-j|=o(k)$ in probability.
3. The total variation distance of the laws of $X$ and
   $T^k X$ is $o(1)$.

Then
$$
                   H(X)\le(.9104+o(1))k .                       \tag{1}
$$
In (3) one can instead assume just
$H(W_s(T^k X))\le H(W_s(X))+o(k)$ at the length $s$
defined below.

In particular take $N$ distinct consecutive shortcut states
in $[M,M^{1+o(1)}]$ as $M\to\infty$. Then
$$
                           N\le M^{.9104+o(1)} .                 \tag{2}
$$
Indeed sample uniformly and use $k=\lceil\log(1+\max X)\rceil$,
where $\max X$ denotes the maximum in the segment.
If $N\le M^{.9}$ there is nothing to show. Otherwise a shift
by $k$ costs at most $k/N$ in total variation and all but the
last $k$ starts obey (2) of the hypotheses, by telescoping
the logarithm with total additive correction $O(k/M)$.
The odd-clock version follows by inserting the even dates,
which remain in $[M,2M^{1+o(1)}]$ and are distinct by their
next odd state and power of two. Thus a whole primitive
cycle in such a strip has the same bound on its period.
No arbitrary excursion or width hypothesis can be removed
by this argument alone.

## 2. Two different replacement prices

Set
$$
      p=.618,\qquad \lambda=.89445,\qquad
      \tau=1/(2-\lambda),\qquad s=\lfloor \tau k\rfloor,
 \quad L=-\gamma^{-1}\log p-(1-\gamma^{-1})\log(1-p).
$$
We have
$$
 \left(\frac2{1-\lambda}-1\right)(1-2p)^2<1,\qquad
               1-2\tau(1-L)<.9104                             \tag{3}
$$
by [check.py](check.py).

Take $W=W_k(X)$. In the first $s$ letters use a product
reference of bias $p$, exponent $b=2$ and independent
activations of probability $\lambda$ in the binary channel
of [Three §1](Three.md). In the remaining $k-s$ letters
use a fair-bit product reference, **price one** on the
divergence, and activate with probability one.
The choice of $s$ ensures
$$
               \lambda s+(k-s)=s+O(1).
$$

For precision, restrict first to starts satisfying the
second hypothesis with a common $o(k)$ tolerance and
probability tending to one. This selection changes
entropies of $O(k)$-letter words by $o(k)$.
Divide the prefix and suffix separately into $B$ blocks
each of equal lengths up to rounding. Condition on the
block weights and maximum suffix excesses, as in
[Hybrid §1](../compression/Hybrid.md). There are polynomially
many such records at fixed $B$. In every retained class
all block excesses, including maximal suffix excesses,
are $o(k)$ uniformly. Use $k\to\infty$ first and then
$B\to\infty$.

Use the numerator, binary replacements, and observation
$f$ of [Replacement](../compression/Replacement.md) with
observation length $t=\lceil s+B^{-1/4} k\rceil$.
Process right to left, forcing the last processed block
inactive. In the prefix use its §3 inequality with
$1-\lambda$ in place of $1/5$, as justified by (3)
and Three §1. In each suffix block of length $\ell_i$,
let $Z_i$ be its actual numerator and $U_i$ its fresh
uniform replacement on $d_i=\ell_i+o(k)$ bits. With
$G=f(T_0+v_i U_i)$ in the notation there we have
$$
                     I(U_i-Z_i\bmod2^{d_i};G)\le D_i+o(k).
$$
Indeed $U_i-Z_i$ modulo this alphabet is uniform,
and its entropy given $G$ is at least its entropy given
$G,U_i$ and all remaining data. The latter is precisely
the conditional entropy of the actual block word given
the remaining data. Its fixed total and $Z_i$ determine
the word by reading low bits, and $Z_i$ fits in the
alphabet. Hence the loss is at most the conditional
divergence $D_i$ from fair letters, plus $d_i-\ell_i$.
The same lift and wrap argument as in Replacement now
gives the claimed price one for certain activation.

Let $D$ be the divergence of $W$ from the entire product
reference within one class, and $D_{\rm pre}$ that of
its prefix from the prefix reference. In the right-to-left
order, the prefix block costs sum **exactly** to
$D_{\rm pre}$ by the chain rule, since the suffix has
already been removed. The exponent two on the prefix
and one on the suffix therefore cost in total
$D+D_{\rm pre}$, up to negligible errors.

## 3. Entropy of the activated list

We give the details of applying [Runs](../compression/Runs.md)
in this slightly different partition. On any fixed list,
the full residue recovers the activations' uniform integers
up to $2^{o(k)}$ possibilities by reading modulo each
successive $3^{q_i}$, as in Runs §2 for nonnegative slopes.
Indeed $d_i-\gamma q_i=o(k)$ by criticality even if an
individual block has negative excess. The forced final
inactivity costs $O(k/B)$ expected length. The remaining
active length has variance $O(k^2/B)$ since activations
are independent. With probability $1-O(B^{-1/2})$ the
sum of active bit lengths is at most $t-B^{-1/4}k/2$
for sufficiently large $k$. On these lists the observation
distinguishes the full residues by Runs §3 with progression
step one. Its product estimate uses the exact individual
block lengths, the fixed block count, a positive observation
margin at fixed $B$ and the whole-window maximum suffix
excess, now $o(k)$. It needs no equality of lengths
across the two groups and no cap on run lengths here.
Bad lists have nonnegative entropy. Consequently
$$
                      H(f(N(W)))\ge s-D-D_{\rm pre}-o(k)
$$
in the stated double-limit sense. All subspace onsets
are ineffective. The estimates hold for arbitrary laws
in the retained classes.

Since the prefix has $\gamma J_s=s+o(k)$, in a class
$$
        D=sL+(k-s)-H(W)+o(k),\qquad
        D_{\rm pre}=sL-H(W_s)+o(k).
$$
Average over the records. Removing the conditioning
in the source entropies costs $O_B(\log k)$ and restoring
the discarded starts costs $o(k)$. The observation alphabet
also has $O(k)$ bits. We obtain for the original law
$$
          H(f(N(W)))\ge
               H(W)+H(W_s)+2s(1-L)-k-o(k).                     \tag{4}
$$

## 4. Cancellation

The observation is the low $t$ bits of the least residue
of $T^k X$ modulo $3^{J_k}$. One can supply $J_k$ at
$O(\log k)$ cost. The quotient of $T^k X$ by $3^{J_k}$
costs $o(k)$ bits, since the affine formula gives
$$
         T^k X/3^{J_k}=X/2^k+N(W)/(2^k3^{J_k})
$$
with final term in $[0,k]$, and the first hypothesis
controls the integer part of the first term.
Thus
$$
  H(f(N(W)))\le H(W_t(T^k X))+o(k)
      \le H(W_s(X))+(t-s)+o(k)
$$
by parity coding and the third hypothesis. Total variation
$o(1)$ changes a word entropy by $o(k)$ by coupling the
words, recording the mismatch flag and giving the word
on a mismatch. Combining with (4) cancels the prefix
entropy. Let $B\to\infty$ to absorb $t-s$ after division
by $k$. Finally $H(X)\le H(W)+o(k)$ by the first hypothesis
and the bijection between $W$ and $X\bmod2^k$.
This proves (1) by (3).
