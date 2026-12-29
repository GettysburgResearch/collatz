# Choosing a single even move on a random parity prefix

**Explore · PROPOSED.** This is a finite probability lemma with an elementary proof.
It does not assume a theorem about the distribution of Collatz orbits at late times.
In particular, the probability bound is for a uniform prefix, with a different
prefix length at each scale. It says nothing about a fixed ordinary starting integer.

Use the positive shortcut $T(x)=(3^e x+e)/2$ with $e=x\bmod2$.
Let $X_j=T^j x$ and $Q_j$ be the number of odd departures by date $j$.
In raw steps we have $U(x)=3x+1$ on odd arguments and $D(2w)=w$.
The extra permission is to use $U$ once at an even argument.
For any $i\ge1$ the last raw step of shortcut $i$ is a division at $2X_i$.
Replace just that division by $UUD$. The middle $U$ has odd input. This gives
$$
                  E(w)=D U U(2w)=9w+2,\qquad w=X_i.
$$
Resume ordinary shortcuts after the replacement. Count $E$ as two additional
odd multipliers and no additional divisions. For the path with this one
replacement let $Y_j$ denote its state and $P_j$ its adjusted count after $j$
divisions, starting with $Y_i=9X_i+2,\ P_i=Q_i+2$.
The index $i$ identifies the choice of edit even when more than one is tested.

## The prefix lemma

Let $m\to\infty$ and take integers $b=b(m)\ge1$ such that
$$
 b=O(\log m),\qquad 2^b\le C(1+b)\sqrt m .                         \tag{1}
$$
Fix $0<a<A<\infty$ and tolerance $\epsilon>0$. For every sufficiently small
fixed $\delta>0$ put $h=2\lfloor \delta m/2\rfloor$.
For any integer $H\in[a\sqrt m,A\sqrt m]$ there is a set of $h$-bit residues
of probability at least $\eta>0$, uniformly in $H$ and large $m$, with
a choice of $i$ made from those bits alone such that
$$
\begin{aligned}
 1\le i\le h-b,\qquad &2^b\mid X_i,\\
 |Q_h-h/2+H/2|&\le \epsilon\sqrt m,\\
 |P_h-h/2-H/2|&\le \epsilon\sqrt m.                               \tag{2}
\end{aligned}
$$
The bound $\eta$ can depend on all the fixed parameters including $\delta$.
We may require the initial bit to be odd instead of uniform.
Here and below $h$-bit residues mean the low bits, with any positive extension.
For any prescribed $D>2$, we may also require that both final states
differ from their linear predictions $3^{Q_h}x/2^h,3^{P_h}x/2^h$ by at most $m^D$.

The timing is essential. For a single predetermined $i$, under fair bits,
the probability of a positive adjusted gap of order $\sqrt m$ at $h$ goes to
zero. Indeed the fresh pair has initial gap two, ordinary merger by the
remaining time fails with probability $O((1+h-i)^{-1/2})$ by the
[pair estimate][pair], and if $h-i=o(\sqrt m)$ no such gap is possible.
The argument below needs no merger estimate for (2).

## 1. A stopped comparison

Under a uniform binary prefix each new $X_j\bmod2$ is a fresh fair bit.
Inductively the state is affine with odd slope in the unread quotient,
since a division cancels the shift in the input. One may extend the prefix
by unlimited fair bits for the proof. Every test through date $h$ uses
only the prescribed bits.

Skip the first departure. Wait for $b$ consecutive even departures of the
base path, starting at a date $i\ge1$. At date $i+b$ start a comparison
using the hypothetical replacement at $i$. Its current gap $P-Q$ and state are
$$
 g=2+\lfloor b/2\rfloor,\qquad Y_{i+b}=3^gX_{i+b}+T^b(2).
$$
Indeed $X_i$ is a multiple of $2^b$ and $T^b(2)$ comes from the ordinary
two-cycle. During the comparison, at positive gap $j$ we have $Y=3^jX+c$
with known integral $c$. For the next base and comparison parities $u,v$,
$$
       j'=j+v-u,\qquad c'=(3^v c+v-3^{j'}u)/2 .
$$
The numerator is even. A change of gap is predictable, occurring exactly
for odd $c$. Its sign is fair under the original measure. Stop on reaching
$0$ or $H$ (for large $m$, $0<g<H$). At $0$ discard this comparison and
start waiting again on fresh digits. On reaching $H$ retain this comparison
and continue it and the base path ordinarily to the deadline.

The base path is always the same. A comparison which has been discarded
contributes no steps to the retained path. Thus the last selected $i$
uses precisely one extra move.

## 2. Finding the specified separation

Change the measure only while a comparison is active and about to change
gap. Give the upward sign probability $(1+\lambda)/2$, where
$\lambda=B/\sqrt m$ with $B$ a large fixed positive constant. Use fair
bits at all other dates, including after success.

The moving gap is a biased nearest-neighbor walk. At a visit to level
$j>0$, the conditional mean number of dates up to and including the
next change is at most $2+v_2(3^j-1)$. In fact the first $l$ parities
agree exactly when $(3^j-1)X+c\equiv0\bmod 2^l$. This has probability
at most $2^{-\max(0,l-v_2(3^j-1))}$ under the fair measure. The event of
agreement has the same probability under the new measure since no sign
has been drawn at a disagreement in those $l$ dates. The sum of these
mean bounds over $1\le j<H$ is $O(H)$ by
$v_2(3^j-1)=1$ for odd $j$ and $2+v_2(j)$ for even $j$.

Write $r=(1-\lambda)/(1+\lambda)$. At each moving visit to $j$ there
is conditional probability at least
$(1+\lambda)(1-r)/2=\lambda$ of stepping up and reaching $H$ before
returning to $j$. Thus the expected number of visits, **across all
comparisons**, is at most $1/\lambda$ at every $j$. The total expected
active time is $O(H/\lambda)$. Each comparison succeeds with probability
$(1-r^g)/(1-r^H)\ge c_0\lambda g$ for an absolute $c_0>0$, since
$\lambda g=o(1)$. Consequently the expected number $J$ of comparisons
through success is $O(1/(\lambda g))$. These gambler's ruin formulas
follow by stopping the martingale $r^j$ at the two boundaries.

Waiting for $b$ consecutive zeros in fresh fair bits takes mean
$2^{b+1}-2$ by the recurrence on the current run length. Including the
first skipped bit, the expected date $\tau$ of success is therefore
$$
       \mathbb E\tau\le 1+O(H/\lambda+2^b/(\lambda g))
                  \le 1+O_{A,C}(m/B),\qquad
       \mathbb E(gJ)=O(\sqrt m/B).                                 \tag{3}
$$
Memoryless trials for the entire orbit are not required. Each expectation
was bounded conditionally at the relevant stopping time.

## 3. The center of the two counts

Let $S$ be the sum of the signed changes on active comparisons through
success. Then $S=H-gJ$. On changed steps the centered base increment
$u-1/2$ equals minus one half of the signed change. At all other steps
up to success the base increment is centered fair, apart from the
possibly prescribed first bit. Thus, on $\tau\le h$,
$$
           Q_\tau-\tau/2=-H/2+gJ/2+M_\tau+O(1)
$$
where the stopped fair part has second moment at most $h/4$ through
$\tau\wedge h$. The retained count is then $Q_\tau+H$. After $\tau$
each arm separately uses fair increments, so the remaining centered
sums also have second moments at most $h/4$. Independence between the
two arms is unnecessary.

Choose $\delta$ sufficiently small in terms of $\epsilon$ using Chebyshev's
inequality, then $B$ sufficiently large in terms of the fixed parameters
using (3) and Markov's inequality. Under the tilted measure the event
$\tau\le h$ and (2) now has probability at least $1/2$ for all large $m$.
The likelihood ratio $L_h$ relative to fair bits has
$\mathbb E_{\rm fair}L_h^2\le (1+\lambda^2)^h\le e^{\delta B^2}$
by conditioning one step at a time. Cauchy–Schwarz gives fair probability
at least $e^{-\delta B^2}/4$. No parameter here depends on $H$ within
the stated range.

## 4. Real offsets

Under fair bits the intercept of the base trajectory has expectation
$O(h+1)$ by $D'=(3^uD+u)/2$. For each **fixed** candidate date the
replacement changes the intercept to $9D+2$. Later marginal increments
are again fair, since the new slope in the unread quotient is odd.
Hence each final intercept has expectation $O(h+1)$, even allowing
a prescribed first bit. A union bound over all $h$ candidates and the
base path gives exceptional probability $O(h^2/m^D)=o(1)$. Intersecting
with (2) only loses $o(1)$ from a fixed positive probability.

The displacement and holding calculation is related to David Leen's
[work on synchronization](https://doi.org/10.5281/zenodo.23268751) and
[PR 248][pair]. Here the count is restarted on the original path and
one successful comparison is retained. The tilt is a proof device.
The original integer map has no new randomness.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
