# The terminal phase determines the entire natural inverse path

**PROPOSED, conditional.** Under the inputs of [Center](CENTER.md)
and [Aliases](ALIASES.md), the natural phase laws of **any two
distinct positive-density orbit minima are mutually singular**.
In fact either of the clock phases in
[Weaver 175, §1](https://rstation.ai/problems/collatz/papers/175)
determines the minimum and the full infinite first-hit ray almost
surely. This is stronger than distinguishing the phase law of
minimum one from those of other minima. It allows arbitrarily many
mutually singular phase laws. It does not prove that only the first
minimum occurs.

## 1. The assertion before wrapping

For a natural first-minimum ray $X$ use
$$
 Q_s=\#\{1\le j\le s:X_j\text{ odd}\},\quad
 U=\lim_s3^{Q_s}2^{-s}X_s,\qquad
 V_s=X_s-2^s3^{-Q_s}U
$$
as in Center. For a second ray $Y$ use primes on these quantities.
Fix two positive-density cells, possibly the same. Take any joint
probability on pairs of rays whose marginals are each bounded by a
finite constant times the corresponding natural ray law. For any
integers $a,b$,
$$
    \boxed{\qquad U'=2^a3^b U\quad\Longrightarrow\quad
           a=b=0\ \text{ and }\ X=Y\qquad\text{almost surely}.\qquad} \tag{1}
$$
The joint probability may be singular with respect to the product
of its marginals.

The external assumptions are the common-landing construction and
identifications in [Weaver 175, §8](https://rstation.ai/problems/collatz/papers/175),
the joint clock and trit bound (J) of
[Source](../bridge/SOURCE.md), and the counted pair estimate cited
in [Aliases §1](ALIASES.md). We rely on these results with their
dependencies, without independent certification. We give the
coupling argument after those inputs.

Suppose (1) fails and condition on a positive-probability violation.
The marginals are still bounded as required. Lift the two rays to
the coupled sources used in Center by their conditional laws given
the rays. This preserves all the almost sure estimates in that note,
and upper bounds for source probabilities still hold up to a fixed
factor. All spaces here are countable products of standard Borel
spaces, so the conditional laws exist.

For large integers $s$ put
$$
             d_s=Q_s+b-Q'_{s-a}.
$$
The assumed identity gives the exact real relation
$$
             Y_{s-a}=3^{d_s}(X_s-V_s)+V'_{s-a}.                  \tag{2}
$$
After $h$ forward shortcut steps from these two states, their
adjusted level in Aliases is exactly $d_{s-h}$. There can be no
counted merging at sufficiently large remaining depths, almost
surely. Indeed equality of the states forces the two orbit minima
to be equal, since every state on either ray has that prescribed
minimum. Their first hitting times force $a=0$. Then their equal
forward words, at level zero, force $b=0$. In this case equality
at arbitrarily large depths would give identical entire rays.

## 2. Only finitely many zeros of the level

Use the anchor sources $W_i$ for $X$ with $N_i$ as in Center, and
write $N=N_i$. For each integer
$$
                       0.015N\le t\le0.020N
$$
write $s=s_i+t_i-t$ for the corresponding depth. By Center (1),
almost surely for all large $i$ these are consecutive depths in
$[6N,8N]$ and
$$
 X_s=T^tW_i,\qquad s=N/d-t+O(N^{0.51}),\qquad
 |V_s-C_t(W_i)|\le e^{-cN},
$$
where $d=\log 2-(\log 3)/2$ is the fixed drift. Also
$|d_s|\le\lfloor N^{0.53}\rfloor$ eventually for all the depths
by the clock bounds in Center. The letter $d_s$ always denotes
a level, distinct from the real drift $d$.

Almost surely, for every sufficiently late $i$, at least one of
these $t$ satisfies **both** the middle-window conclusion of Aliases
and $V'_{s-a}\le N^{0.02}/2$. Here are the details for selecting it
without any independence between the two rays.

* For the first condition the expected fraction of failures is
  $O(N^{-0.3})$ by Aliases applied at each deterministic $t$.
  These bounds sum over geometric $N_i$, so eventually the
  fraction is less than a quarter almost surely.
* For the second condition use the second ray's own anchors.
  As in Center §2, the corresponding intervals of inverse depths
  from that ray's sources with times $0.015N_j$ to $0.04N_j$
  cover $[5N,9N]$ eventually almost surely. Only a fixed bounded
  number of $j$ with $N_j$ comparable to $N$ are needed. For each
  such $j$ the expected number of dates in its interval of source
  times with intercept above $N^{0.02}/3$ is $O(N^{1-0.01})$
  by the half-moment estimate. The total divided by $N$ tends
  to zero almost surely by Markov's inequality and geometric
  summability. Center (1) transfers this to an $o(N)$ count of
  exceptional depths. Within the first ray's interval $t\mapsto s$
  is injective, so the same $o(N)$ bound suffices there.

For such a selected $t$, (2) puts $Y_{s-a}$ among the candidates
in Aliases (2), using the consumed prefix $t$ of $W_i$. Indeed
$3^{|d_s|}e^{-cN}=o(1)$, so the integral offset from the floor is
bounded by $\lceil N^{0.02}\rceil$. A zero at any depth $k$ in
$$
             (1/d-0.064)N\le k\le(1/d-0.031)N
$$
would be a zero at a forward time $s-k$ in the middle window of
Aliases. This would give counted merging with more than $5N$
remaining depths, which is eventually impossible. The displayed
depth intervals cover all sufficiently large integers, since the
ratio of successive $N_i$ is $1.001$. Thus $d_s$ has only finitely
many zeros, almost surely. Its increments lie in $\{-1,0,1\}$, so
its sign is eventually constant.

## 3. Centering rules out permanent separation

Condition once more on an eventual sign of positive probability,
again preserving bounded marginals. We claim
$$
                         d_s/\sqrt s\longrightarrow0
                                     \quad\text{in probability}. \tag{3}
$$
Indeed by Center (3) the left side differs almost surely by $o(1)$
from
$$
              B_s-\sqrt{(s-a)/s}\,B'_{s-a}.
$$
The omitted deterministic term $(a/2+b)/\sqrt s$ tends to zero.
The displayed variables have uniformly bounded second moments
and means tending to zero on this **fixed** conditioning. Multiply
by the eventual sign. Their negative parts tend to zero in probability
and hence in mean by uniform integrability. Their positive parts
therefore tend to zero in mean as well. This proves (3).

Use the same interval of source times $t$ as in §2, now averaging
their failure probabilities. Fix $B\ge4$ and $0<\delta\le1$.
The expected fraction with $|d_s|>\delta\sqrt N$ tends to zero
by (3), summing over the deterministic range $6N\le s\le8N$ and
using injectivity within the interval. By Center (2), the upper limit
of the expected fraction with $V'_{s-a}>B-2$ is $O(B^{-1/2})$.
All assertions about approximating the depths and intercepts that
hold eventually almost surely can be discarded on an event of
probability $o(1)$ in this calculation.

For every other time $t$, (2) gives a candidate with
$|d_s|\le\delta\sqrt N$ and integral offset at most $B$.
The nearby-level conclusion of Aliases fails on at most an
$O_B(\delta+N^{-1/2})$ expected fraction of times. Its success
would again give the forbidden counted merging with more than
$5N$ remaining depths. Taking upper limits gives
$$
                       1\le C B^{-1/2}+C_B\delta .
$$
First choose $B$ large and then $\delta$ small. This contradiction
proves (1).

## 4. What is recovered from one phase

Take a countable mixture of natural ray laws, one per
positive-density minimum. On the ray of minimum $z$, the first-hit
logarithmic correction $\rho_*$ in the natural terminal law is
$\log_2(z/U)$ under the identification of Weaver 175 §8.
Consequently its clock phase is
$$
       \rho_*-\log_2 z=-\log_2 U\pmod P,
        \qquad P\in\{\log_2 3,\log_2 6\}.
$$
For either choice take two conditionally independent samples given
that phase. If they differed with positive probability, one could
condition on fixed cell labels and a fixed integer difference of
the unwrapped phases in units of $P$, retaining positive probability
of different paths. These are countably many choices. The resulting
joint law, conditioned also on difference of the paths, has bounded
marginals relative to the respective natural laws. Equality of
wrapped phases gives $U'/U=3^k$ or $6^k$ for an integer $k$, contrary
to (1). Thus the conditional law is a point mass almost surely.
Equivalently a measurable function of the phase recovers the
entire ray. In particular the phase measures of distinct cells are
mutually singular (take a mixture giving both cells positive mass).

The same proof works for any period $P>0$ with $2^P\in2^\mathbb Z
3^\mathbb Z$. Before wrapping, the law of $U$ in any such mixture
is mutually singular to each nonidentity rescaling by $2^a3^b$.
Indeed a common positive part would couple two bounded sublaws at
that exact ratio, contradicting (1) after fixing the labels.

These are almost sure statements for natural terminal measures.
They make no assertion that the closed supports are disjoint, or
that an isolated integer launch can be decided from an approximate
value of the phase.
