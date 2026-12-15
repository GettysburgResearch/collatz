# Pointwise information at the other primes and normality in all bases

**Proposed theorem.** Under the hypotheses of
[MIXED](MIXED.md), the joint almost sure normality conclusion
holds for **every finite list of distinct integer bases at least
two**. The same extension to all bases holds for the ordinary
conclusion (7) there, with the segment limit first.

Here is the extra assertion on which this rests. Write
$C_i$ for the simultaneous residues of the current state away
from two and three. For a modulus $M$ prime to six let
$\rho_M$ be the law of $C_0\bmod M$. Use binary logs.
For every fixed $b\ge2$ prime to six,

$$
    \boxed{\displaystyle
      \lim_{m\to\infty}
        \frac{-\log \rho_{b^m}(C_0\bmod b^m)}{m\log b}=1
                \quad\text{almost surely}.}                   \tag{1}
$$

More generally one can use any prescribed sequence of moduli
$M_j$ prime to six with $\sum_j M_j^{-\kappa}<\infty$ for every
$\kappa>0$, replacing the denominator by $\log M_j$.
There is convergence in probability along arbitrary such coprime
moduli tending to infinity, uniformly over the stationary state
extensions of a fixed positive-entropy ergodic parity law. No
ergodicity is required of the full extension.

**Comparison.** [PR 233, AUXILIARY][aux] already proves full
**mean** entropy dimension at arbitrary moduli away from six in
the ergodic case. It also proves a stronger conditional Haar
result under an extra hypothesis about erasures of parity
blocks. We use its conditional independence observation, the
alternating transitions in [ALTERNATING][alt] and the same split
according to the sign of the mean log slope. The issue here is
that mean information by itself would not give (1). We count
alternating walks on graphs with both endpoints restricted to
cells of similar mass. A bound on signed sums of offsets from
typical words makes the exceptional probabilities summable on
the typical events. This includes the case of parity processes
in which every finite block can be recovered from its exterior.

[aux]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/AUXILIARY.md
[alt]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/ALTERNATING.md

## 1. A signed sum bound at the physical word length

Let $\mu$ be the parity law, $p$ its odd probability, $h>0$
its entropy rate, $\gamma=\log 3$ and $\lambda=\max(1,\gamma p)$.
Set $L=\log M$, $n=\lfloor L/\lambda\rfloor$. For a chronological
$n$-letter word $w$ write $q=Q_n(w)$ for its number of ones,
and use the integer $B(w)$ of [INVERSE §1](INVERSE.md), so

$$
                 2^n C_n=3^q C_0+B(w).
$$

**Lemma.** Given $0<\tau<1/4$, there is a fixed integer $k\ge1$
such that for all sufficiently small fixed $\epsilon>0$ there
are sets $\mathcal G_n$ of words satisfying the following.

* Almost surely the actual word from zero belongs to
  $\mathcal G_n$ for all sufficiently large $n$.
* Every word in the set has
  $2^{-hn-\epsilon L}\le\mu[w]\le 2^{-hn+\epsilon L}$,
  $|q-pn|\le\epsilon L$ and $B(w)\le 2^{L+\epsilon L}$.
* For each fixed $q$ and each $z\bmod M$, the number of tuples
  of $2k$ words in the set, each with $q$ ones, satisfying
  $$
                 \sum_{j=1}^{2k}(-1)^{j-1}B(w_j)
                            \equiv z\bmod M
  $$
  is at most
  $$
                     2^{2k(hn+\epsilon L)-(1-\tau)L}           \tag{2}
  $$
  for large $L$.

The probability and odd-count restrictions are eventually true
by Shannon–McMillan–Breiman and Birkhoff. The size bound for
$B$ follows from $Q_i=pi+o(n)$ uniformly through $n$, as in
INVERSE. These conditions can all be imposed using
$\lambda n$ in place of $L$.

For the last condition we use the block argument in
[MIXED §2](MIXED.md), specifying the finite-word tests it needs.
If $p\le1/\gamma$ use $l=2$, depth $d=n$, and the binary
integer $X_0$ from the future of zero. Otherwise use $l=3$,
depth $d=q$, and the trit integer $Y_n$ from the past of $n$.
The relations are

$$
 B(w)\equiv -3^q X_0\bmod 2^n,\qquad
 B(w)\equiv 2^n Y_n\bmod 3^q.                                \tag{3}
$$

Both have a common unit multiplier for the chosen count $q$.
The relevant depth satisfies
$d\log l\ge L-O(1)-\gamma\epsilon L$.

Choose $0<\beta<1/10$ small compared with $\tau$, a fixed
large block length $D$, and $s=\lfloor\beta D\rfloor$.
In the binary case at cut $i$, call it good when the largest
cell mass of $X_i\bmod2^s$ conditional on the symbols in
$[0,i)$ is at most $1/2$. In the ternary case use cut $i$ at
each odd date in $[0,n)$ and the largest cell mass of
$Y_i\bmod3^s$ conditional on the symbols in $[i,n)$. In this
case also allow the initial cut $i=n$ of the reverse reading,
which can simply be counted as bad. The $j$-th reverse cut
after it is the $j$-th previous odd, for $1\le j\le q$.

Almost surely the fraction of bad cuts among the $d$ available
starting positions is eventually at most $\beta^2$. Indeed at
the origin let the conditioning length increase to infinity.
The conditional cell probabilities converge by the martingale
theorem to the corresponding conditional laws in MIXED. By their
nonatomicity, choose $s$ large enough that the limiting maximum
exceeds $1/3$ on a set of measure below $p\beta^2/8$. Then
choose $J$ such that the event that **any** conditioning length
at least $J$ gives a maximum above $1/2$ has measure below
$p\beta^2/4$. Apply Birkhoff to this one event in chronological
time, discarding at most $J+1$ boundary positions. In the
ternary case the number of odd positions is asymptotic to $pn$.
We add the resulting finite test to $\mathcal G_n$.

Take $2k$ independent unconditioned tapes. In the binary case,
reveal the symbols one by one from zero. In the ternary case
reveal previous odd locations one by one from date $n$,
continuing before zero as needed on the full tapes. At the
$j$-th cut in this latter filtration the revealed word is
exactly the segment from the $j$-th previous odd through $n-1$.
Splitting by its starting position justifies use of the
conditional probabilities above. In either case the next $D$
digits of the selected integer are a unit affine image of the
corresponding integer at the cut, with constants fixed by the
information so far. Thus being good is decided before the
next block is read.

For $k$ large enough depending only on these fixed tests, when
at least half the samples have good cuts, the probability of
a prescribed block in their alternating sum is at most
$l^{-D+s}$ conditionally on all histories. This is exactly
the finite Fourier bound in MIXED §2, with signs only changing
unit multipliers. For tuples of good words with the indicated
common $q$, some alignment has at least
$(1-3\beta^2)(d/D-2)$ such good blocks. The product of successive
target indicators multiplied by $l^{D-s}$ at each good block has
expectation at most one, by conditioning at the cuts.
Summing over the $D$ alignments bounds the probability of such
tuples with a specified alternating sum in (3) by

$$
                  D\,l^{-(D-s)(1-3\beta^2)(d/D-2)}.
$$

We did not condition the independent tapes on their final odd
counts in this probability estimate.

The congruence modulo $M$ in the lemma allows only
$O_k(2^{\epsilon L})$ different integer lifts of the signed
sum, by the size bound. Each lift specifies the value needed
in (3). Taking $\beta$ small and then $\epsilon$ small gives
probability at most $2^{-(1-\tau)L}$ in total for large $L$.
Each counted tuple has probability at least
$2^{-2k(hn+\epsilon L)}$. This proves (2).

## 2. Comparing cell information at the two ends

Write $I_M(u)=-\log\rho_M(u)$ for occupied residues. We use the
following extra typical events for the actual word $w$. Its
conditional probability given all symbols before zero is
at most $2^{-hn+\epsilon L}$, and so is its conditional
probability given the entire future from date $n$. These
hold almost surely eventually. Apply the chain rule in each
direction and Birkhoff to the information in the actual symbol
given its strict past or its strict future. Both means are $h$.
By [AUXILIARY §2][aux] or [MIXED §1](MIXED.md), adjoining
$C_0\bmod M$ to the past, or $C_n\bmod M$ to the future,
does not change those conditional probabilities.

Let $u=C_0\bmod M$, $v=C_n\bmod M$. On the typical events,
including $w\in\mathcal G_n$, the probability of the given edge
$(u,w,v)$ is bounded by

$$
              \min(\rho_M(u),\rho_M(v))\,2^{-hn+\epsilon L}.   \tag{4}
$$

For example the past-conditioned bound follows by integrating
given the past and $u$, restricting to histories where the
conditional probability of the specified word meets its bound.
Apply the other direction separately. Each word gives a
permutation of the residue set. The probability on the typical
events of $|I_M(u)-I_M(v)|>4\epsilon L$ is at most
$2^{1-2\epsilon L}$. Indeed for $\rho_M(u)<2^{-4\epsilon L}\rho_M(v)$
use (4) with this bound, sum over $v$, and then over at most
$2^{hn+\epsilon L}$ words. Interchange the endpoints for the
other inequality.

## 3. Alternating walks through heavy cells

Take $0<\delta<1/2$, $\tau=\delta/4$ and the resulting $k$
in §1. Fix $\epsilon>0$ small enough for (2) and
$\epsilon<\delta/(100k)$. On the remaining typical events, if
$I_M(u)\le(1-\delta)L$, both endpoint information values
belong to one of a bounded number of intervals

$$
                   [aL,(a+5\epsilon)L],\qquad 0\le a\le1-\delta .
$$

Use $a$ rounded down from the smaller normalized information to
the preceding multiple of $\epsilon$.

Fix such a bin and a common odd count $q$. Use two copies of
the occupied residues in the bin, each side of size at most
$H=2^{(a+5\epsilon)L}$. Include every edge labelled by a good
word with this count and endpoints in these copies satisfying
the congruence

$$
                        2^n v=3^q u+B(w)\pmod M.
$$

If there are $N>0$ edges, counting multiplicities, delete
vertices of current degree below $N/(4H)$ until none remain.
At most $N/2$ edges are removed. Starting on the left,
the count of walks of length $2k$ is therefore at least
$(N/2)(N/(4H))^{2k-1}$.

Conversely, fix both endpoints of the walk. Alternately
subtract the edge equations. This specifies the signed sum
in (2) modulo $M$. Each ordered list of edge labels gives at
most one walk from the specified initial vertex, since each
transition works in either direction. Therefore

$$
        \frac N2\left(\frac N{4H}\right)^{2k-1}
            \le H^2 2^{2k(hn+\epsilon L)-(1-\tau)L}.
$$

In particular

$$
 N\le 4H\,2^{hn+\epsilon L}
                 2^{-(1-\tau-a-5\epsilon)L/(2k)}.
$$

Each of these edges has typical-event mass at most
$2^{-aL-hn+\epsilon L}$ by (4). Our choice of $\epsilon$
leaves an exponential saving after multiplication. Sum over
the bounded number of bins and $n+1$ counts. Together with
§2 this gives some $\kappa>0$ for which

$$
 \Pr\{ I_M(C_0\bmod M)\le(1-\delta)L,\ 
              \text{all typical events hold}\}\le M^{-\kappa} \tag{5}
$$

for large $M$. The typical events depend only on the tape
and $M$, and occur almost surely eventually. Borel–Cantelli
proves the lower bound of (1). The upper bound follows from
the elementary probability bound $M^{-\delta}$ for landing
in a cell of mass below $M^{-1-\delta}$. The same estimates,
without summation, give the convergence in probability uniformly
over the stated extensions.

## 4. Deduction for all bases

First suppose that all the active bases $b_j$ are prime to six.
Fix nonzero integer frequencies $h_j$. Put $b=\prod b_j$,
$M=b^N$. We verify a counting estimate for the test

$$
             U_n(z)=\exp\left(2\pi i\sum_j h_j z/b_j^n\right),
                  \qquad 1\le n\le N.
$$

For every $\eta>0$ there is $\xi>0$ such that the number of
residues $z\bmod M$ with
$|\sum_{n\le N} U_n(z)|\ge\eta N$ is at most $M^{1-\xi}$ for
all large $N$.

To see this, take $z$ uniformly at random modulo $M$, and choose
a prime $l$ dividing an active base. Put $A=\max_j v_l(b_j)>0$,
$u_j=b_j/l^A$ for the indices attaining that maximum. For
a fixed $D$ and $n>D$, condition on the coordinates away from $l$
and the first $An-D$ digits at $l$. The terms with smaller
exponents at $l$ are known. By the Chinese remainder theorem the
conditional mean of $U_n$ vanishes unless

$$
                    \sum_{v_l(b_j)=A} h_j u_j^{-n}
                                    \equiv0\bmod l^D.
$$

The upper density of these exceptions tends to zero as
$D\to\infty$. This is immediate for one term. For several terms
use [MIXED §3 (4)–(5)](MIXED.md), whose valuation argument works
for any prime $l$. The bases are distinct, so the units $u_j$
here are distinct.

Fix $D$ making the number of exceptions together with the
initial dates below $\eta N/2$ for large $N$. On the remaining
dates split into classes modulo $D+1$. In each class the real
and imaginary parts are bounded martingale differences with
respect to the successive disclosures through $An$ digits.
The bounded-difference inequality on each class and a union
bound give probability at most $O_D(\exp(-c_{\eta,D}N))$ for
the displayed deviation, with $c_{\eta,D}>0$. This proves
the counting estimate.

Return to the law of $C_0$. By (1) it eventually lands in
cells of mass at most $M^{-1+\xi/2}$ almost surely. The
probability of landing in such a cell that fails the test
is at most $M^{-\xi/2}$, summable in $N$. Thus the averages of
$U_n(C_0)$ tend to zero almost surely, using countably many
tolerances and modes. By uniform convergence in probability of
the information ratios in §3 the convergence of each average
also holds in mean absolute value uniformly over the stationary
state extensions under consideration.

Finally when a character uses some base divisible by two or
three, absorb **all** its factors from bases prime to six into
the bounded weights allowed in MIXED. The uniform expectation
argument of MIXED §5 is unchanged. The character criterion and
the same box approximations as there prove the two assertions
of our theorem.

The proof concerns an empirical average over the **depth** of
digits. It does not show that the extra coordinates have Haar
law, that they are independent of the parity tape, or that
a single nonescaping or escaping integer orbit has a
positive-entropy empirical law.

