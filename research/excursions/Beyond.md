# A larger range for late peaks by deleting rises

**Explore · PROPOSED.** The problem is a high crossing at an
unknown date, possibly shortly after the last truly fair bit,
before first descent. A bound for survival to a long horizon
does not handle these dates. We delete even pieces that rise.
We pay for their rise and use an **earlier stopping point**
to limit that price.

## 1. Result

Use the progressions and notation of [Late](Late.md), with $L$
in place of $k$. Its estimate (1) holds uniformly for
$$
                         0\le v\le .09109,                         \tag{1}
$$
with the same additional saving .000005 and the same freedom
of constant factors. Its survival estimate (2) holds with
saving $.09110$ at the longer horizon $180L$.
Consequently [Peak](Peak.md) holds through $H\le C 2^{.09109L}$,
with $.93L$ as the high-probability
end of the excursion.

We use [Sixteen](../tilted-compression/Sixteen.md) for the long
horizon and its positive-length stopping case, plus
[Omission](../tilted-compression/Omission.md) including
its fixed-prime stride convention, and the ternary channel
of [Three](../tilted-compression/Three.md). The strategy
combines the stopping argument of
[GAPS][gaps] with the two-prime choices in [BALANCE][balance].
Their binary and ternary moment bounds permit a related proof
with collision counts. We use entropy for both steps below.

Write $\Delta_j=\gamma J_j-j$, $\gamma=\log_2 3$. Discard
$x<2^{L/2}$ as in Late. While the lower floor holds, the
logarithm of the true ratio is $\Delta_j+o(1)$ through
$180L$ steps. Thus it suffices to bound, for each date
$L\le N\le 180L$, the count with
$$
       \min_{i\le N}\Delta_i\ge-O(1),\qquad \Delta_N\ge vL-O(1).
                                                                    \tag{2}
$$
Later peaks and the survival estimate are already paid
for by Sixteen (1).

Partition up to $N$ at mesh $\delta L$ and cut each piece
at a minimum of $\Delta$ on it, endpoints included.
Freeze lengths $\ell_i$, odd counts $h_i$, cuts and
minimum conditions. Write $s_i=\gamma h_i-\ell_i$,
$R_i=\max(s_i,0)$. A rising piece has $s_i\ge0$.
If the rising pieces have combined length at least
$1.84 L$, use the positive-length stopping case of
Sixteen §1, since $\rho<1.84$ there. This gives a saving
$.09110$, i.e. a count $O(2^{(1-.09110)L})$.

## 2. Two choices of reference measure

Up to any chosen piece endpoint $N'\ge L$, keep a set $A$
of pieces of total length $t L$, omitting the others as
gaps $G$. Use one of these rows, with $r=1/(1-a)$.

| row | Bernoulli bias $p$ | $a$ | $b$ | $s$ | pieces kept |
|---|---:|---:|---:|---:|---|
| I | .635 | $29/120$ | .0499 | .504 | arbitrary |
| II | .646 | .421 | .0493 | .126 | rising only |

For $1\le t\le r+O(\delta)$ we obtain a saving of at least
$$
      bt+s\sum_{i\in A} s_i/L-R(G)/L, \qquad R(G)=\sum_{i\in G}R_i,
                                                                    \tag{3}
$$
less $O(\sqrt\delta)+o(1)$. Here the prefix barrier cost
in Omission can be arbitrarily small by (2), using any
fixed small tolerance first. All uses are on polynomially
many frozen classes for fixed mesh, with limits in $L$
then in the mesh. Precise constants are checked in
[constants.py](constants.py).

For row II substitute $\lambda=2a$ into Omission (2).
With $B=-\log_2(1-p)-d$, $d=\log_3(p/(1-p))$, the saving
before rounding is $(1-B)t+(d-a)\sum_{i\in A}s_i/L-R(G)/L$.
The binary norm condition is unchanged.

For row I use the same proof with $\lambda=29/60$ but
activate a **ternary** uniform variable on a rising piece
and a binary one on a falling piece. We detail the changes.

* On the random half $J$ of $A$ use [Three §4](../tilted-compression/Three.md)
  with coefficient $31/20$ on the divergence, which may
  be increased to 2. For the binary blocks one can also
  use the ordinary two-point estimate at 2. The price of
  an active binary rise is zero since $R_i=0$ there.
  For a rising piece the ternary alphabet has size
  $3^{h_i}=2^{\ell_i+R_i}$. Thus the lift cost in
  [Runs §1](../compression/Runs.md) is $O(\log L)$, even
  for a large rise. The modular observation in Omission
  changes by a known translation and one carry bit after
  the lift is given, exactly as in its binary proof.
  Consequently the averaged divergence charge is bounded
  by $D(W_A\Vert Q_A)$ with **no** $aR(A)$ term.
* The fresh ternary variables are independent uniforms
  on integer intervals. The proof of Omission (3) needs
  only the low $\ell_i$ bits' worth of interval length.
  One rigorous reduction is to partition each ternary
  interval into consecutive bins of $2^{(\ell_i-\lceil\sqrt
  L\rceil)_+}$ integers. Discard a final incomplete bin
  at probability cost at most $2^{-\sqrt L}$ when the
  bin size exceeds one. Conditional on all bin indices the
  complete bins have independent uniform low parts and
  the known offsets translate the observation with at
  most one carry. This shortens the available lengths by
  $o(L)$ in total. The same within-bin separation applies
  since every exponent has only decreased. The length
  variance estimate in Omission is unchanged up to $o(L)$
  after taking the square root.

Thus row I gives the saving $(1-B)t+d\sum_{i\in A}s_i/L-R(G)/L$
before rounding. The total kept excess is nonnegative up
to $o(L)$ in every use of this row below. The small rounding
from $d$ to $.504$ is taken only for such lists.

## 3. Where to stop and what to omit

Measure all lengths and rises in units of $L$. Let $P$ be
the total length of rising pieces. The case $P\ge1.84$
was covered above. Otherwise take row I when $P\le1.62$
and row II when $1.62<P<1.84$.

If $P\le r$, keep every rising piece. For row I add
falling pieces as necessary to reach at least one unit
of length, possible by $N\ge L$. For row II none are
needed. The kept total excess is at least $v-o(1)$ and
there are no omitted rises. Thus the two savings in (3)
are at least $.0499+.504v$ and $1.62\cdot .0493+.126v$,
respectively, up to errors. Both exceed $v+.000005$ on
(1) with slack.

If $P>r$, first stop as soon as the rising length reaches
$r$ and keep all rising pieces up to that date, of total
rise $U$. Rounding errors in length are $O(\delta)$.
The saving there is at least $br+sU$ up to the usual
errors. If this is at least .09110 before errors, use this
stop. Otherwise $U<(.09110-br)/s$. Return to the full date
$N$ and delete falling pieces and the **least steep**
rising pieces of that first list until the retained length
is at most $r$ (with $O(\delta)$ rounding). There is enough
length in that first list since $P<2r$. Their omitted rise
is at most
$$
              U_{\rm del}\le
            \left(\frac{P}{r}-1\right)\frac{.09110-br}{s}
                               +O(\delta).
$$
Indeed their mean slope is at most the mean on the list.
Now (3) gives at least $br+s v-(1+s)U_{\rm del}$ up to
errors. Even at the largest $P$ in each range, this exceeds
$v+.000005$ with slack. The affine endpoint comparisons
are in [constants.py](constants.py). This proves the claimed
bound after a union over the dates.

[gaps]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/GAPS.md
[balance]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/BALANCE.md
