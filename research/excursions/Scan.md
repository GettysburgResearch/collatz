# A transition over a single period and nested ternary truncations

**Explore · PROPOSED, SOURCE-QUALIFIED.** For ordinary shortcut
Collatz let $T(2x)=x,\ T(2x+1)=3x+2$, $J_k$ count odd departures
before date $k$, $\gamma=\log_2 3$ and $\mu=1-\gamma/2$.
Write $p$ for the natural density of integers reaching 1.
The two sides of the transition below arise from **integer**
and **nonintegral rational** starting values for the second
word. Our observations are all made on positive integers.

## 1. An unconditioned test, with a movable boundary

Let $m=8k$, $0\le q\le k$ and
$$
 D_q=2^{k+m}+[3^{-q}]_{2^{k+m}},\qquad
 X_q=D_q z,\qquad z\text{ uniform on }\{1,\ldots,2^k\}.
$$
Use least nonnegative residues in brackets. Write $R_q$ for
the longest alternating suffix of the $m$ departure bits
**after** the first $k$ bits from $X_q$. The stride is odd
and polynomial in the number of terms. For all but an
exponentially small fraction of starts every state through
date $k+m$ is at least $2^{k/2}$ by halving alone.

Let $g=\sum_{n\to 1} G(n)$, the probability of ordinary
convergence for the **explicit** positive mass function of
[Grid §1](Grid.md). No equality between $p$ and $g$ is assumed.
Let $q=\lfloor k/2-\lambda\sqrt k/2\rfloor$ for fixed real
$\lambda$. For any fixed $s\ge0$ we obtain
$$
 \begin{aligned}
  \lim_{k\to\infty}\Pr(m-R_q\le s\sqrt k)
   &= p\big(\Phi(2\mu s/\gamma-\lambda)-\Phi(-\lambda)\big)\\
   &\quad+g\big(\Phi(-\lambda)-\Phi(-s-\lambda)\big),\\
  \lim_{k\to\infty}\Pr(R_q\ge4k)
   &=p\,\Phi(\lambda)+g\,\Phi(-\lambda).                         \tag{1}
 \end{aligned}
$$
Here $\Phi$ is the standard normal CDF. At $q=\lfloor k/2\rfloor$
the second limit is **$(p+g)/2$**. No grade conditioning or
additional periods are needed. At the two displaced strides,
for fixed real $s$, the formulas are
$$
 \begin{array}{ll}
 q=\lfloor k/2-k^{3/5}\rfloor:
    &\displaystyle\Pr\left(m-R_q\le\frac{\gamma}{\mu}
                  (k/2-q+s\sqrt k/2)\right)\to p\Phi(s),\\[3pt]
 q=\lfloor k/2+k^{3/5}\rfloor:
    &\displaystyle\Pr\left(m-R_q\le 2(q-k/2)+s\sqrt k\right)
                                    \to g\Phi(s).
 \end{array}                                                     \tag{2}
$$
In the two rows the probability of $R_q\ge4k$ tends to $p,g$,
respectively. Compare [Alternation](Alternation.md), which permits
much more information to be retained on the prefix at the cost
of extra periods. Compare [Shadow](../tilted-compression/Shadow.md)
for the different law **on** the single central grade.

The integer side uses [Renewal §§2.1,3.1 and (2)][ren] and
[Pair (P)][pair] of PR 248. The rational side uses the continuous
density input in [Grid](Grid.md). Thus $g=1$ implies ordinary
Collatz directly by positivity at each integer, without a
positive density theorem for ordinary basins. For example a
lower bound $1-o(1)$ even on a subsequence for the central
unconditioned test would suffice. This is a reduction. We do
not have that bound.

## 2. The simultaneous experiment and its exact identities

Draw just one $x$ uniformly from $1,\ldots,2^k$. For each $q$
take $z_q$ to be the representative of $3^q x$ modulo $2^k$
in $1,\ldots,2^k$ and use it in place of $z$. This preserves each
marginal. Every $X_q$ agrees with $x$ modulo $2^k$, so **the whole
first word is shared**. Put
$$
 J=J_k(x),\qquad U=T^k x,\qquad Z=2^k U-3^J x,\qquad B=Z/2^k.
$$
Then the second word from $X_q$ agrees exactly with the first
$m$ departures from
$$
             Y_q=B+3^{J-q}z_q/2^k.                                 \tag{3}
$$
For a fraction of odd denominator use the parity of its numerator
and the same affine branches. Multiply the affine formula for
$T^k X_q$ by $2^k$ and reduce modulo $2^{k+m}$, clearing odd
denominators. Division gives agreement with (3) modulo $2^m$.
In particular (3) has odd denominator by the defining
congruence for $z_q$.

If $a=J-q\ge0$, $Y_q$ is the unique integer in $(B,B+3^a]$
congruent to $U$ modulo $3^a$. Indeed $3^q x-z_q$ is divisible
by $2^k$. At $q=0$ this gives $U$ itself. At $q=J$ it gives
$1+\lfloor B\rfloor$. As $a$ increases by one the value
increases by $0,3^a$ or $2\cdot3^a$. At $q=J+h$, $h>0$,
$Y_q$ is the first multiple of $3^{-h}$ strictly above $B$.
It is an integer precisely when $3^h\mid z_q$. Otherwise
its reduced denominator stays unchanged on halvings and
loses one factor of three at each odd step, as long as that
denominator exceeds one.

**The denominator can disappear.** To decide the suffix test we
must account for that possibility. In particular it is incorrect
to infer failure at positive $h$ from nonintegrality alone.

## 3. Reading the suffix and the integer side

Write $\tau$ for first entry into $\{1,2\}$ by $Y_q$, with
infinity on misses. With probability $1-o(1)$,
$$
             R_q\ge4k\ \iff\ \tau\le4k,\qquad
                   m-R_q=\tau\quad\text{on this event}.            \tag{4}
$$
Indeed $B$ is bounded by $k^6$ except on $o(1)$ by the
uniform square-root moment of [Shadow §2](../tilted-compression/Shadow.md).
With the nominal denominator $b=3^{(q-J)_+}$ we have
$b(Y_q+1)\le (k^6+2)3^k$. At any $t\le4k$,
$$
       b(T^t Y_q+1)\le (3/2)^t b(Y_q+1)<2^{8k-t}
$$
for large $k$ since $5\gamma<8$. An alternating suffix from
$t$ specifies the residue of 1 or 2 modulo $2^{8k-t}$, by
the parity bijection, valid also with an odd denominator by
clearing it. The inequality (and $2b<2^{8k-t}$) forces
equality. The converse follows from the two-cycle.

Restrict $|J-k/2|\le C\sqrt k$ and set aside
$|J-q|<\epsilon\sqrt k$. The omitted probability goes to zero
as $C\to\infty,\ \epsilon\downarrow0$ by the fair prefix law.
For $a=J-q\ge\epsilon\sqrt k$ the following estimates hold
on the retained grades, with absolute errors averaged with
their original probabilities:
$$
 \Pr(\tau<\infty\mid J)=p+o(1),\qquad
       \tau=\gamma a/\mu+o_{\Pr}(\sqrt k)\quad\text{on hits}.       \tag{5}
$$
Here and below the error on hits is the probability of a hit
with the indicated deviation. We detail the comparison because
conditioning on $J$ alone need not give a uniform launch.

Take $K=\lceil k^{1/10}\rceil$. By [Renewal §2.1][ren], in
the joint law with $J$ one may replace $U\bmod3^J$ by a
sample with the true low $K$ trits and conditionally uniform
remaining trits, at total variation cost $o(1)$. Apply the
full block there with no initial ternary multiplier. The
exchange of 0 for $2^k$ costs at most $2^{-k}$. By §2,
$Y_q$ can be replaced by the least representative of
$U\bmod3^a$, except when this representative is at most $k^6$
or the moment bound failed. This new error is $o(1)$ since
$a\ge\epsilon\sqrt k$. Thus the model for $Y_q$ is
$$
            r+3^K V,\qquad 0\le r<3^K,\qquad
        V\text{ uniform in }[0,3^{a-K})\cap\mathbb Z .
$$
No claim of uniform low trits is needed.

Add a uniform integer in $[0,3^K)$ to this model. The result
is within $o(1)$ in TV of a uniform integer in $[1,3^a]$.
The first $\lfloor\gamma a/4\rfloor$ bits on the original
model are within $o(1)$ in TV of fair bits by counting full
periods, uniformly in $r$. Thus [Pair (P)][pair] at that horizon
couples the two trajectories at equal clocks except with
probability $O(\sqrt{(1+K)/a})+o(1)$. Neither can reach
$\{1,2\}$ earlier except with exponentially small probability
by halving alone. For a uniform integer up to $3^a$, the mean
and two-sided time estimate of [Renewal (2), §3.1][ren]
give (5) since $a=O(k^{3/5})$. To pass from octaves discard
a fixed small lower fraction, use finitely many full octaves
for upper bounds on deviations, then send the fraction to zero.
Entry into $\{1,2\}$ differs from first visit to 1 by at most
one step on hits. This proves (5).

## 4. Sampling the rational side

Now $h=q-J\ge\epsilon\sqrt k$. For every retained $J$, the
distribution of $Y_q$ is within $o(1)$ in total variation
of $\mathcal D_h F$, using [Grid](Grid.md) notation. The
error is uniform here. Indeed (3) gives
$$
                    Y_q=3^{-h}(1+\lfloor3^h B\rfloor).
$$
The first $t=\lfloor k^{4/5}\rfloor$ reversed prefix bits
under the prescribed total $J$ are within $o(1)$ of fair bits.
For a fair sample of these bits with count $i$, the likelihood
ratio is
$$
  \frac{\Pr(\operatorname{Bin}(k-t,1/2)=J-i)}
       {\Pr(\operatorname{Bin}(k,1/2)=J)} .
$$
On $|i-t/2|\le L\sqrt t$ this tends uniformly to one for each
fixed $L$ by the local binomial estimate. Let $L\to\infty$.

In the fair model and under this conditioning the remaining
real tails past $t$ of the affine sum have square-root
expectations $O_C(\sqrt k\,r_0^t)$, with
$r_0=(1+\sqrt3)/(2\sqrt2)<1$. This follows by dividing
the fair moment estimate by the probability of the total.
Thus we may couple $B$ to the infinite sum with density $F$
within $2^{-k^{7/10}}$ except with probability tending to
zero. On any fixed compact interval the chance of that sum
being so close to a grid boundary is $o(1)$ by bounded
density and $h=O(k^{3/5})$. Truncate to a compact interval
then enlarge it. Rounding the sum and applying Grid §2 proves
the comparison.

Let $S_h$ denote the date just after the $h$th odd departure
from this rational state. Its value there is an integer $A$.
On any interval of the standardized grades of limiting
positive probability within this side, the conditional weights
on $h$ satisfy [Grid (2)](Grid.md) by binomial unimodality.
Hence $A$ tends in total variation to $\pi_0$ on every such
interval. This is enough for joint convergence with the
standardized grade. In particular the chance of hitting
$\{1,2\}$ tends to $g$ there, and on hits
$$
                    \tau=S_h+O_{\Pr}(1).                          \tag{6}
$$
Indeed after date $S_h$ this follows by tightness of $A$,
since each fixed successful integer takes a fixed finite time.
For earlier hits, the number of factors of three cancelled
at the start is tight, since under $\mathcal D_h F$ the mass
of numerators divisible by $3^i$ is $O(3^{-i})$ by integral
comparison. A hit cannot precede the clearing of the reduced
denominator. After any hit the alternating cycle requires at
most twice the remaining odd count plus one steps to complete
the prescribed $h$ departures. This proves (6).

## 5. The clock and the limit

We record a stronger bound for [Grid (4)](Grid.md):
$$
                      S_h=2h+O_{\Pr}(\sqrt h).                    \tag{7}
$$
Under $\pi_d$ the next $b=\lfloor d/4\rfloor$ waiting times
through successive odd departures have a joint law dominated
by a constant times the iid geometric law on tuples of total
length at most $d$, for large $d$. Indeed each such tuple
prescribes a residue modulo $2^l$ for its total length $l$.
By the bound for $G$, summing along that progression costs at
most $C(3^{-d}+2^{-l})\le C'2^{-l}$. The event that the total
exceeds $d$ has probability $O(e^{-cd})$ by applying the same
argument to the first $d$ bits and a binomial tail bound.
The individual waiting times each have bounded second moment
by the grid flow and its tail estimate. Thus by Cauchy–Schwarz
the expected absolute deviation of the sum from $2b$ is
$O(\sqrt d)$, including the exceptional event. Repeat at the
deterministic remaining levels $d-b$ using only the marginal
law there. Sum the geometric series of square roots down to a
fixed level. This proves (7) under $\pi_h$. The first-wait and
absolute continuity argument of Grid §3 transfers it to
$\mathcal D_h F$.

Finally $Z_k=2(J-k/2)/\sqrt k$ tends to a standard normal.
On the integer side of (1), $2a/\sqrt k=Z_k+\lambda+o(1)$
and (5) applies. On the other side $2h/\sqrt k=-Z_k-\lambda+o(1)$
and (6)–(7) apply. Substituting in (4) gives the two intervals
of normal mass in (1), by approximation with fixed grade
intervals and continuity at the endpoints. The identical
argument with the boundary moved to either side gives (2),
since $\sqrt h=o(\sqrt k)$. The central window set aside in
§3 is harmless after sending $\epsilon$ to zero. No interchange
with a limit at fixed initial integer is required.

[ren]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md

## Finite replay

Run `python -X utf8 -B research/excursions/scan.py` from the
repository root. It checks (3) and the parity words for all
indices through ten bits and for samples through 256 bits.
It checks (4) under its finite growth condition and tests the
inverse grid formulas in [Grid](Grid.md). The density input
and all limiting estimates are outside this test.
