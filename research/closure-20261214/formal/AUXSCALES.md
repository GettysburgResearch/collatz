# Auxiliary residues at powers of the actual height

**PROPOSED written theorem, source-qualified.** The entropy
dimension result in [UNITS](UNITS.md) for a stationary limiting
law takes the trajectory limit before the modulus limit.
The result here uses ordinary positive shortcut trajectories and
moduli doubling in **bit length**, each length a fixed fraction of
the binary height. At many such scales, *every* modulus prime to
six gives close to full entropy, even conditionally on the parity
itinerary on a much longer interval. States may repeat. There is
no hypothesis on a limiting law.

The geometric inputs are the proposed [PR 232, RESTRICTION][rest]
and the argument of [ERASURE_SMOOTHING §§1–3][smooth].
Only consecutive low bits are needed and the use of the
Subspace Theorem there can be dropped. The entropy argument
combines the two-end walk of [UNITS](UNITS.md), originally
from [PR 233, AUXILIARY][aux], with a decrement along the
**ordinary** trajectory. The walk here uses the actual
conditional laws on the graph.

[rest]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md
[smooth]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/ERASURE_SMOOTHING.md
[aux]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/AUXILIARY.md

## 1. Statement and consequences

Write $T(x)=(3^e x+e)/2$ for the shortcut, $e=x\bmod 2$.
Use binary logs. For $L\to\infty$ integral let $X=2^L$.
Take $P\ge X^\eta$ consecutive departures, where $\eta>0$
is fixed, on an ordinary path with
$$
                  \log x_i=L+o(L),\qquad 0\le i\le P              \tag{1}
$$
uniformly. Take a uniform random date $I$ in
$[4L,P-4L)$, omitting boundary effects. Write $e_i=x_i\bmod 2$
and use the half-open interval convention for parity words.
For each fixed $j\ge2$, put $m=\lfloor 2^{-j}L\rfloor$,
$$
  D_j(L)=
   \sup_{\substack{m/2\le\log M\le m\\(M,6)=1}}
       \left(1-\frac{H\big(x_I\bmod M\mid
                   e_{[I-jm,I+jm)}\big)}{\log M}\right).
$$
The supremum runs over positive integers M. Then
$$
           \boxed{\displaystyle
       \sup_{J\ge2}\ \limsup_{L\to\infty}
           \sum_{j=2}^J\frac{D_j(L)}{j\log j}
                  \le C_\eta <\infty .}                          \tag{2}
$$
In particular for fixed $\epsilon>0$ the weighted fraction of
scales with $D_j(L)>\epsilon$ tends to zero, taking $L$ to
infinity first and then $J$ to infinity. Indeed the total weight
diverges. One may also extract, from any path sequence, a
subsequence with limits of all the $D_j$ and hence a convergent
weighted defect sum. We do **not** assert convergence for
every sequence $j=j(L)$, nor for any one prescribed j.

This is a statement about *every* deterministic choice of M in
the range at a good scale. For instance if $b\ge5$ is prime
to six, take $M=b^{\lfloor m/\log b\rfloor}$. This reads a long
block of low base-b digits, allowing the adjacent parity word
to be known first. The same bound works for a vector of observations
modulo pairwise coprime moduli with product M, even at different
dates selected by that parity word within $[I-jm,I+jm]$.
Indeed the word gives invertible affine updates at each of those
moduli, and the Chinese remainder theorem identifies the
simultaneous information with that of $x_I\bmod M$ conditionally
on the word.

For an information formulation, at a scale with $D_j(L)\le d$,
the probability that the observed cell given the word has
conditional mass exceeding $M^{-1+\epsilon}$ is bounded by
$(d+1/\log M)/\epsilon$. Apply the relative entropy comparison
with the product of the word law and the uniform residue.
The event has probability at most $M^{-\epsilon}$ under that
product. Full entropy up to $o(\log M)$ alone would not
imply total variation convergence to uniform.

## 2. A bound for signed sums of independent words

At a uniform launch as above write $W=e_{[I,I+m)}$.
For its odd count q and integer offset B we have
$$
      2^m x_{I+m}=3^q x_I+B(W),\qquad
      B(W)=\sum_{s=0}^{m-1} e_{I+s}2^s
                           3^{\#\{\text{ones after }s\text{ in }W\}} .
$$
On every subinterval of length t the odd count times $\log 3$
is $t+o(L)$ by (1), since the accumulated logarithmic correction
in $O(L)$ steps is $o(1)$. In particular $B(W)\le 2^{m+o(L)}$.

Fix $0<\kappa<1/4$. There is an even
$r=O_\eta(\log(2/\kappa))$ for which the following holds.
Draw $r$ independent words with this marginal law. For any
specified q and $z\bmod M$,
$$
 \Pr\left\{Q(W_s)=q\ (1\le s\le r),\quad
        \sum_{s=1}^r (-1)^{s-1} B(W_s)\equiv z\bmod M\right\}
       \le M^{-1} 2^{\kappa L+o(L)}.                             \tag{3}
$$
Here $Q$ counts ones. On this event the signed sum of offsets
takes at most $2^{m+o(L)}/M$ integer values up to a fixed factor.
Each determines the signed sum of the corresponding starting
states modulo $2^m$, since $3^q$ is a unit there. Such a
residue has at most $2^{L-m+o(L)}$ integer representatives
for these signed sums. For each representative, the probability
is at most $2^{-(1-\kappa)L+o(L)}$ by the floor case of
[RESTRICTION (2)][rest] or its independent-sample consequence
(3), using floor $2^{L-o(L)}$, length exponent $\eta/2$
and uniform weights. This proves (3), with errors uniform in
q, z and M. In particular there is no loss for the number of
possible congruence classes.

## 3. Walking with the true endpoint laws

Set $U=x_I\bmod M$, $V=x_{I+m}\bmod M$ and $Q=Q(W)$.
Fix the launch law, including all possible correlations.
We prove
$$
        \log M-H(U)\le
             r\big(\mathsf I(U;W)+\log(m+1)\big)+\kappa L+o(L).
                                                                    \tag{4}
$$
Here $\mathsf I$ is mutual information. The laws of $U,V$
differ in total variation by at most $m/(P-8L)$. In particular
$H(U)-H(V)=o(1)$ by the elementary entropy bound for a coupling
failing with probability $O(L/P)$ on at most $2^{O(L)}$ values.
The relation $2^m V=3^Q U+B(W)\bmod M$ gives inverse updates
in either direction when W is fixed. Thus $H(U\mid W)=H(V\mid W)$,
and $\mathsf I(V;W)=\mathsf I(U;W)+o(1)$.

Build an alternating walk, keeping Q fixed throughout. Start from
$(Q,U_0)$ with the law of $(Q,U)$. For odd s draw a fresh label
$W_s$ from the conditional law of W given Q and the current
left endpoint $U_{s-1}$ as U, then take the determined right
endpoint $U_s$. For even s use V as the current right endpoint
and invert to the left. Each edge has exactly the original
law with the indicated orientation, by induction. At the end,
$$
         \sum_{s=1}^r (-1)^{s-1}B(W_s)
                     = 3^Q (U_r-U_0)\pmod M .                     \tag{5}
$$

Compare the law of $(Q,U_0,W_1,\ldots,W_r)$ with the law
using the same $(Q,U_0)$ but independent unconditioned words.
The relative entropy in bits is exactly
$$
   r H(W)-\tfrac r2\big(H(W\mid Q,U)+H(W\mid Q,V)\big)
         \le r\big(\mathsf I(U;W)+\log(m+1)\big)+o(1)
$$
by the chain rule. In both laws retain $Q,U_0$ and output the
endpoint defined by (5), using a separate failure symbol if
any count is wrong. In the second law each nonfailure output,
given $Q,U_0$, has probability at most the right side of (3).
There is no failure in the first law. By data processing the
original relative entropy is therefore at least
$$
    \log M-\kappa L-o(L)-H(U_r\mid Q,U_0)
        \ \ge\ \log M-\kappa L-o(L)-H(U).
$$
This proves (4). No bound on the least edge probability was used.

## 4. Entropy at neighboring scales

Let $E_j=H(W)/m$ at length $m=\lfloor 2^{-j}L\rfloor$,
using also $j=0,1$. For every fixed finite range of j, after
passing to a subsequence these numbers have limits $e_j^*$.
They are nondecreasing in j and belong to $[0,1]$, by
subadditivity and a launch shift over one block. A shift by
$O(L)$ changes any of the joint entropies below by $o(1)$,
as in §3. Rounding a fixed list of lengths costs $O_j(1)$.

For $s\le j$ put $K=2^s$. Take a word of K consecutive blocks
of length m from the same launch and condition it on U. In the
chain rule the current residue in each block is known given U
and all preceding blocks. Hence
$$
 H\big(e_{[I,I+Km)}\mid U\big)\le K H(W\mid U)+o(1).
$$
More generally if we condition first on the residue at the
beginning of the long word and cut it into groups of b such
blocks, where $b\le K/2$, we get
$$
 \frac{\mathsf I(U;e_{[I,I+bm)})}{m}
     \le \frac{\log M}{m\lfloor K/b\rfloor}
          + b(E_j-E_{j-s})\,\frac{K}{b\lfloor K/b\rfloor}
          +o(1).                                                  \tag{6}
$$
Indeed if there are $d=\lfloor K/b\rfloor$ full groups,
the entropy conditioned on U is at most
$d H(e_{[I,I+bm)}\mid U)+(K-db)H(W)+o(1)$.
The unconditioned entropy of the long word is at least
$Km E_{j-s}-O_j(1)$. Use also
$H(e_{[I,I+bm)})\le bH(W)+o(1)$ and rearrange.

Use (6) first at $b=1$ for (4), then at $b=2j$ for the side
information in $D_j$. The latter word can be shifted backwards
by $jm$ because knowing the word makes its initial and middle
residues bijective. Choose $\kappa=2^{-2j}$ and
$s=\lceil 3\log(j+1)\rceil$, for sufficiently large fixed j
so $s\le j$ and $K\ge4j$. Then $r=O_\eta(j)$.
After passage to a subsequence with all relevant limits,
using $\log M\ge m/2$, we obtain
$$
       \limsup D_j(L)
          \ll_\eta j2^{-s}+2^{-j}
                          +j(e_j^*-e_{j-s}^*).                    \tag{7}
$$
The errors used in taking limits were uniform over M.

For a finite cutoff J take the subsequence first realizing
the limsup in (2) and then converging for all $E_i$ through J.
Write $d_i=e_i^*-e_{i-1}^*\ge0$. In the weighted sum of the
last terms of (7), a given $d_i$ occurs for at most
$O(\log(i+1))$ indices j since $j-s<i\le j$. Each weight
after cancellation of j is $1/\log j$. The total cost is
$O_\eta(1)$ since $\sum d_i\le1$. The first terms of (7) give
a convergent series and the bounded number of small j are
harmless. This proves (2).

The argument cannot take M of size $2^{L+o(L)}$ on a short
simple path. For example, if the launch entropy is at most
$aL$ with $a<1$, the residue alone cannot supply $L-o(L)$
bits. The restriction to many smaller scales and the coprimality
are substantive. There is no contradiction with biased parity
at the prime two or with a singular trit law.

## Arithmetic replay

[Auxiliary.lean](Auxiliary.lean) proves the ordinary launch and
forward and reverse residue identities. Its paired walk supplies
(5) and uniqueness of the resulting endpoint residue. For the
independent copies in (3), the modular target and the two integer
quotients in the lift count determine their signed starting sum,
by the theorem `Auxiliary.lifts`. The probability estimates, entropy
bounds and asymptotic arguments are outside Lean.
