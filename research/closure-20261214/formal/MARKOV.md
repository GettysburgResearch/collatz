# Fourier lifts with a Markov clock and a prescribed nonzero start

**PROPOSED written extension, source-qualified.** We give two
changes to the summable lift theorem [PR 237, CLOCKS (1)][C].
The first admits finite Markov clocks. The second permits a
specified nonzero initial phase of growing ternary denominator.
The latter change applies also to the original iid clocks.
In §6 we sum first powers over all nonzero initial phases of
order dividing $3^l$ with $l\le n^{1-\delta}$. This tests the
entire terminal trit distribution in [TERMINAL](TERMINAL.md).

This is a proof by modification of the pinned sources. It
uses their analytical arguments, including [PR 231,
GAPS][G], [CUTS][U], [PRESSURE][P], [FINITE][F], [CLOCKED][K]
and the Diophantine results used there. We have not independently
reverified that entire chain.

## 1. Statement

Take a stationary irreducible aperiodic finite-state Markov
chain of clock symbols $t_i$ with transition matrix $R$ and
marginal $\pi$. Attach to each symbol a grade $0\le r_t\le L$,
where $L$ is a fixed positive integer. Put
$$
        M=2^L,\qquad Q_t=3^{r_t},\qquad b_t=\log(M/Q_t).
$$
Assume $\bar b=\mathbb E_\pi b>0$ and the following local
bound uniformly for any starting state of the chain,
$$
           \max_a\Pr\Big\{\sum_{i<l}r_{t_i}=a\Big\}
                                  \ll (1+l)^{-1/2}.              \tag{1}
$$
Keep the digit lists $D_t$ of sizes $d_t$ from CLOCKS, with
distinct residues modulo $M$ and $D_t=\{0\}$ at grade zero.
Use the same masks
$$
 f_t(x)=\left|d_t^{-1}\sum_{d\in D_t}e^{2\pi i d x}\right|^2,
             \qquad w_t(x)=f_t(x)s_t(x),
$$
where $0\le s_t\le1$ is continuous, $s_t(0)=1$, and at
least one symbol has $s_t(x)=1$ only when $2^j x=0\bmod1$
for some fixed $j$.

Take $q>1$ finite and suppose
$$
       \rho\left(R\,\mathrm{diag}((Q_t/d_t)^{1/q})\right)<1,      \tag{2}
$$
with $\rho$ the spectral radius. Use the lift relation
$$
        Q_{t_i}x_{i+1}=M x_i+a_i,\qquad
        a_i\in\mathbb Z,\qquad -1/2<x_i\le1/2 .
$$
Let $Z_n(x_0)$ sum $\prod_{i<n}w_{t_i}(x_{i+1})$ over lifts
from $x_0$. Use either of the following conventions.

* Start at zero and require $a_0\ne0$ as in CLOCKS.
* Start at any fixed nonzero ternary fraction of additive order
  $3^m$ with $m\le n^{1-\delta}$, for fixed $0<\delta<1$.
  Allow all first labels.

Then in either case
$$
   \boxed{\qquad \mathbb E Z_n(x_0)^{1/q}\ll_{\delta,A}
                                 (1+n)^{-A}\qquad(A>0).\qquad}    \tag{3}
$$
The constants can depend on all fixed data. The second assertion
is uniform over the specified starts. It places the supremum
**outside** the expectation. For iid clocks (1) holds for any
nonconstant grade, and (2) reduces to the ordinary expectation
criterion in CLOCKS.

Condition (2) holds for some sufficiently large $q$ if
$\mathbb E_\pi\log(d/Q)>0$. Indeed the simple Perron
eigenvalue at exponent zero has derivative
$\mathbb E_\pi\log(Q/d)$ there, from the right and left
eigenvectors $\mathbf 1,\pi$. Reversing the stationary chain
preserves (2) by transposition and diagonal similarity,
and preserves (1) since every conditional start has bounded
density against the stationary law.

## 2. Replacing independence in the sparse estimates

In [GAPS][G] use the Markov reference law instead of the
product law. At each date after the first take relative
entropy against $R(t_{i-1},\cdot)$, and at the first date
against $\pi$. Work on permitted clock strings. Retain
$B=\mathbb E J$ for the expected number of nonzero labels
and write $\mathcal K$ for the sum of these causal divergences
given both clock and label pasts. It dominates
$D_n=D(\nu\Vert\mathbb P_R)$ for the clock marginal $\nu$,
with $\mathbb P_R$ the reference chain at length $n$.
The charging inequality GAPS (5) uses exactly $\mathcal K$
by the conditional chain rule, since the label kernel in
the comparison is unchanged.

Here are the needed changes by section.

* Concentration of bounded clock sums about their stationary
  means, uniformly from all states, follows with tails
  $C\exp(-c u^2/l)$ for deviations $u$ in length $l$.
  For any centered function solve $(I-R)v=f$ on the
  mean-zero subspace. The sum is a sum of bounded martingale
  differences plus a bounded endpoint term. Apply the
  bounded-difference tail inequality. This gives GAPS §2
  and the localization of exit times in §4.
* The nonzero ternary start keeps every phase nonzero since
  the ternary denominator order grows by a factor $Q_{t_i}$
  at each step. The depths
  $D_i=1+\log(1/|x_i|)$ are $O(n+1)$, as also holds after
  the first step for the original start. Hence the deterministic
  integrations of GAPS §§3–4, including the part beyond the
  terminal date, have the same bounds. The initial zero run,
  if any, has no preceding jump to charge. It can be included
  by starting the scan of §6 at date zero for a nonzero start.
  An extra disjoint interval in the estimates using (5) costs
  at most a constant. An unfinished first run costs at most
  $O(\log(n+1))$ in the sum of log lengths.
* The atom bound used at the end of GAPS §4 is (1). In
  §5 the future segment of length $\lceil\log R_0\rceil$
  at a candidate exit, where $R_0$ denotes the entrance
  depth, is sampled independently of the earlier clocks
  **given the preceding symbol**. Its conditional reference
  distribution is dominated by a fixed multiple of its
  stationary law, uniformly in that symbol. Thus in the
  union bound over candidate times we can use one common
  stationary future string at that constant cost, while
  retaining (1) on the prefix. Both estimates of §5
  follow as there, using the same finite irrationality type.
* For GAPS §7 there is a drift correction. Solve
  $(I-R)v=\bar b-Rb$ on the mean-zero subspace, then add a
  constant to make $v$ nonnegative. At dates $i\ge1$ use
  $\widetilde D_i=D_i+v(t_{i-1})$. At a zero step
  $$
       \widetilde D_i-\widetilde D_{i+1}
            =b_{t_i}+v(t_{i-1})-v(t_i).
  $$
  The right side has conditional reference mean $\bar b$.
  The error for the actual conditional law is at most a
  constant times the square root of its divergence.
  Apply the convexity calculation there to
  $1/(H+\widetilde D_i)$. At jumps both reciprocal terms
  and the possible loss are $O(1/H)$. The weights
  $(H+\widetilde D_i)^{-2}$ and $(H+D_i)^{-2}$ are
  comparable for $H$ large. This gives GAPS (13) and then
  (11)–(12), using a bounded entropy at the first step.

In particular the log-depth and log-gap estimates GAPS
(2)–(4) and entropy estimates (11)–(13) hold with these
conventions. When the first nonzero label is delayed, give
the length of the initial zero run as side information
at cost $O(\log(n+1))$. Those labels have no remaining
entropy, and only the nonpositive divergence and log mask
terms there can be discarded in an upper bound.

## 3. Passing through cuts and finite components

Use [CLOCKS §2][C] with
$$
 F_q=H(\text{labels}\mid\text{clocks})
       +\mathbb E\sum_{i<n}\log w_{t_i}(x_{i+1})-qD_n.
$$
Under a proposed failure of the strict bound
$F_q\le-cB$ for $B\ge C\log(n+1)$ one takes
$\log(n+1)=o(B)$, $F_q\ge-o(B)$. The entropy chain rule
and GAPS (11) give $\mathcal K=O(B)$. Pass to a subsequence
with $D_n/B\to\Delta$.

For [CUTS][U] the deterministic causal prediction on a
specified interval only requires its entrance phase to
be known. This is still true for a specified start.
Regularity failure on an interval ending in a gap of
length $h$ costs probability $O(\exp(-c h^{1/8}))$ by
the concentration proved in §2 and the same union bound.
This holds conditionally on the earlier clocks at each
**given** interval. The disjoint-interval exponential
moment estimates for failures in CLOCKS §2 follow by
iteration in chronological order with the interval list
fixed, without conditioning the reference chain on the
event that the list was selected. The same entropy
variational comparison then permits the actual adaptive
list. Thus the augmented cut information costs $o(B)$.

In the limiting tower argument of [PRESSURE §§2–3][P]
use the preceding clock in every finite past partition.
Then the comparison transition is fixed on each atom of
the partition. The same upper semicontinuity holds,
including when some transitions have zero probability,
by working on the allowed edges. Dates near the left
endpoint that cannot supply the finite history can be
dropped at bounded cost per such date. For the initial
zero run there is no item before the first jump, and §2
has removed its label entropy. All other changes near
the first and last items have cost $o(B)$ as before.
In CLOCKS (4) the realized divergence is now
$$
       k_0=D(\mathcal L(t_0\mid\mathcal P)
                                 \Vert R(t_{-1},\cdot)),
$$
with $\mathcal P$ the past and current phase and flag
specified there. Its integral and the conditional label
entropy integral are finite as in that argument.

Replace the cost of a one-symbol marginal in CLOCKS (5)
by the following cost of a stationary pair marginal $\Gamma$,
with one-symbol law $\gamma$.
$$
        d_R(\Gamma)=\sum_{i,j}\Gamma_{ij}
                     \log\frac{\Gamma_{ij}}{\gamma_i R_{ij}} .
$$
Indeed on a block of physical length $l$ keep the $l-1$
internal transitions, and compute the same expression for
their empirical pair vector using its row sums in the
denominator. The expected exponential of $(l-1)$ times
this cost is at most $C(l+1)^{|\mathcal T|^2}$ under the
reference clocks, uniformly over any preceding state.
Here $\mathcal T$ is the alphabet. To see this, at fixed
transition counts and first symbol, a path is specified
by the ordered successor lists at each state. Multiply
the corresponding multinomial upper bounds by the
reference transition probabilities, and sum over the
first symbol and count matrices. Again iterate this
bound over disjoint intervals. Averaging over the offsets
of the $k$-item windows and taking the limit as in
CLOCKS §3 gives
$$
    \int_{\mathrm{retained,\ finite}}
        R_\lambda d_R(\Gamma_\lambda)\,d\rho_0(\lambda)
                         \le \Delta,                              \tag{4}
$$
where $\rho_0$ is the component distribution of the item
law, $R_\lambda$ the mean item length and $\Gamma_\lambda$
the pair law of clocks under the normalized date measure.
Dropping one transition per window does not affect this limit.


## 4. Strictness and summation

On a retained finite component the conditional clock
divergence on $l$ dates given the initial past now uses
the Markov reference from the last past symbol. Its mean
is at least $l d_R(\Gamma)$ by the chain rule and
conditioning down to the preceding clock. The all-lifts
entropy bound CLOCKS (7) uses arbitrary stationary ergodic
clocks and [FINITE][F]. Thus subtracting the additional
$(q-1)d_R$ cost from (4) gives the normalized upper bound
$$
       (\mathbb E_\gamma\log(Q/d))_+
             -q d_R(\Gamma)+\int\log s_{t_0}(x_1)
$$
as in CLOCKS §4. With positive expectation the first two
terms are at most $q$ times the log spectral radius in (2).
Indeed write $v_j=(Q_j/d_j)^{1/q}$ for clock symbols $j$.
For the positive right Perron vector $h$ with eigenvalue
$\lambda_*$, compare the conditional transitions of
$\Gamma$ to $R_{ij} v_j h_j/(\lambda_* h_i)$ by relative
entropy. The log vector terms cancel by stationarity.
For nonpositive expectation, equality in the first two
terms requires $\Gamma_{ij}=\pi_i R_{ij}$ by irreducibility.
Then the test clock with the dyadic mask has positive
frequency, giving strict loss as in PRESSURE §5.

On infinite components the average $k_i$ tends to zero
as in PRESSURE §4 by integrability. The empirical pair
frequencies of the actual clocks thus differ by $o(1)$
from the empirical row frequencies times the reference
transitions, by Pinsker and the bounded martingale
difference argument there, applied with each possible
preceding symbol. Every limiting row vector is stationary
and therefore equals $\pi$. This gives the same positive
drift and positive frequency of the dyadic test.
The entropy inequality PRESSURE (8) uses the Markov
reference conditional on the preceding symbol, and the
infinite-component conclusion of [CLOCKED][K] requires
only the positive limiting drift. Marked components have
only nonpositive terms. Equality there forces the true
Markov transitions given the past, so again the test clock
recurs. This proves strictness on every component by the
same dyadic argument and hence the bound for $F_q$.

Finally choose $1<q'<q$ still satisfying (2) by continuity.
In CLOCKS §5 require the drift lower bound at all dates
$k\ge n^{1-\delta/2}$. The exceptional probability is
$O(\exp(-c n^{1-\delta/2}))$. On the complementary clock
strings the minimum number of jumps divided by $\log n$
still tends to infinity. In fact in PRESSURE §6 replace
the denominator products $P_i=\prod_{j<i} Q_{t_j}$ by
$3^m P_i$ for the nonzero start. The numbers
$3^m P_i x_i$ remain nonzero integers. On each multiplicative
interval $[j,k)$ in the revised range,
$m=o(k)$ uniformly. Thus the exponential gain for
$M^{k-j}/(3^m P_k)$ survives for a sufficiently large
fixed ratio. The common factor $3^m$ in the jump terms
adds no dyadic valuation and is supported on the same
three places. The short-cluster coefficients are unchanged.
The Subspace Theorem contradiction in PRESSURE §6 therefore
applies on any such interval with boundedly many jumps.
There are still $\gg_\delta\log n$ disjoint multiplicative
intervals. This gives the same minimum-jump assertion,
also with the original convention at zero.

Use the finite variational formula
$q\log\mathbb E Z_n^{1/q}=\sup F_q$, valid with the
Markov reference and also on restricting the clock set.
On exceptional strings use
$F_q=F_{q'}-(q-q')D_n$, with
$D_n\ge c n^{1-\delta/2}-O(1)$. On all remaining strings
use $F_q\le F_{q'}$ and the minimum jump bound. This proves
(3) by the summation argument of CLOCKS §5.


## 5. Summing over all initial phases

There is a further gain. Let $\Xi_l$ be the nonzero characters
of order dividing $3^l$, identified with their fractions on
the circle. Put $U_n(x)=\mathbb E Z_n(x)^{1/q}$ using the
second convention. For all sufficiently large fixed $p$,
$$
 \begin{aligned}
    \sum_{x\in\Xi_l} U_n(x)^p&\ll_{\delta,A,p} (1+n)^{-A}
                    &&(l\le n^{1-\delta},\quad A>0),\\
    \sum_{x\in\Xi_l} U_n(x)^p&\ll_p (1+n)^{C_p}
                    &&(l\le c n,\quad c\log3<\bar b).
 \end{aligned}                                                     \tag{5}
$$
The constants in the second line can depend on $c>0$.
In particular the range of the polynomial bound goes up to
any fixed fraction below the mean real expansion expressed
in trits.

Here are details. For $l\le C_0 n$ the proof through strict
loss in §4 gives, uniformly at each specified start,
$$
                    F_q\le -c_1(B+\mathcal K)+C_1\log(n+1).
                                                                    \tag{6}
$$
The depth bound $O(n+1)$ is the only restriction on the
starting order used before the minimum-jump argument.
For (6) combine the strict $-cB$ bound above its logarithmic
threshold with a small positive proportion of the general
bound $C B-\mathcal K/2+C\log(n+1)$ from GAPS (11) and
the entropy chain rule. Below the threshold the general
bound itself suffices.

Restrict temporarily to clock strings with
$\sum_{i<n}b_{t_i}\ge l\log3+1$. In the variational formula
for $\sum_x U_n(x)^p$ one now has a random start $X$,
with conditional law on clocks and labels given $X$.
Multiplying the log sum by $q/p$ gives the supremum of
$$
                    (q/p)H(X)+\mathbb E_X F_q(X),               \tag{7}
$$
where all clock divergences and entropy terms of $F_q(X)$
are computed conditionally on that start. This follows by
applying the finite log-sum formula first within each
starting phase, then over starts.

Given the clock and label strings the start is unique.
Indeed distinct possible initial representatives are
separated by at least $3^{-l}$ and following equal labels
multiplies their difference by the total real expansion,
giving final separation greater than one. Write $T,A$
for the clock and label strings and average $B,\mathcal K$
over the starts. We obtain
$$
 \begin{aligned}
 H(X)&\le I(X;T)+H(A)\\
     &\le \mathcal K+C\big(B+\mathcal K+\log(n+1)\big).
 \end{aligned}                                                     \tag{8}
$$
The first cost is bounded by the average divergence of
the conditional clock strings from the fixed reference,
hence by the causal cost. For the second, encode all jump
positions and labels by a self-delimiting code for the
length of each intervening zero run and the nonzero symbol.
One may give the number of jumps and the initial zero length
at cost $O(\log(n+1))$. Each following run of length $h$
costs $O(1+\log(1+h))$ by giving the bit length in unary
then the binary digits. This one code works without knowing
the initial phase or the clocks. Its expected length has
the bound in (8) by GAPS (3) applied conditionally on $X$.
Taking $p$ large absorbs the resulting term in (7) into
(6), giving the polynomial estimate on these clocks.

For the first line of (5) impose also the drift requirement
at all dates $k\ge n^{1-\delta/2}$ of §4. Then
$B/\log(n+1)$ tends uniformly to infinity, giving every
power saving in (7). The excluded clock probability is
$O(\exp(-c_2 n^{1-\delta/2}))$. For the second line the
excluded probability is $O(\exp(-c_3 n))$ by the strict
margin on $c$. On each excluded set use $F_{q'}$ as in §4,
obtaining $q\log U_n^{\rm exc}(x)$ at most
$C\log(n+1)$ minus a fixed positive multiple of the
corresponding exponent. For the first line this absorbs
the count $|\Xi_l|\le3^{n^{1-\delta}}$ on summing the
powers. For the second choose $p$ sufficiently large also
relative to the margin to absorb $3^{cn}$. Splitting the
expectation over the two sets proves (5).



## 6. Recovering the initial phase many times

The first line of (5) holds for **every fixed $p>0$**, in
particular $p=1$. For every fixed $p>0$ the second line
holds as well when $c>0$ is sufficiently small depending on
the clock data, $q$ and $p$. The improvement uses repeated
decoding of the same initial phase. It is important to encode
changes of clock grade between jumps rather than giving a
full clock string or giving absolute grades at every jump.

Take a fixed large integer $R$ with
$(\log M)/R<\bar b/4$. Consider disjoint multiplicative
intervals $[j,k)$ with $k=Rj$, starting at an integer $j_0$
and multiplying the endpoints by $R$, with $k\le n$.
Write $s$ for the number of these intervals and
$T_i=\sum_{v<i}r_{t_v}$. Restrict to clocks with
$$
             k\log M-T_k\log3\ge k\bar b/2
                                \qquad (j_0\le k\le n).
$$
Choose $j_0$ so that $l\log3<j_0\bar b/4$.

On **each** interval, give $T_j,T_k$ and the dates,
labels and cumulative grades $T_i$ of the nonzero labels
within the interval. These data determine $X$ without any
other clocks. Indeed
$$
 3^{T_k-T_j}x_k
   =M^{k-j}x_j+\sum_{j\le i<k} M^{k-1-i}3^{T_i-T_j}a_i.
$$
Thus $x_j$ lies in an interval of length
$3^{T_k-T_j}/M^{k-j}$. Its denominator divides $3^{l+T_j}$,
and
$$
                     3^{l+T_k}< M^{k-j}
$$
by the drift assumption and choice of $R,j_0$. This determines
$x_j$ uniquely. The earlier lift equations give
$3^{T_j}x_j=M^j X\bmod1$. Multiplication by $M^j$ is bijective
on fractions of denominator dividing $3^l$, so this recovers
$X$.

For each interval use $O(\log(n+1))$ bits for the endpoint
grades, jump count, and first jump date and grade if present.
Encode every later jump by its nonzero label, distance from
the preceding jump and increase in $T$ since then. A gap of
$h$ intervening zeros makes the increase at most $L(h+1)$.
The self-delimiting code of §5 therefore costs
$O(1+\log(1+h))$ per later jump. Include the first nonzero
label as well. The interior gaps used by different intervals
are disjoint. Since each transcript recovers $X$, the entropy
of **each** transcript bounds $H(X)$. Add these inequalities
and use GAPS (3) conditional on the start to get
$$
        sH(X)\le C(B+\mathcal K+\log(n+1))+Cs\log(n+1).          \tag{9}
$$
The constant does not depend on $s$, $n$ or $j_0$.

For $l\le n^{1-\delta}$ take
$j_0=\lceil n^{1-\delta/2}\rceil$, increasing it by one if
necessary. Then $s\gg_{\delta,R}\log n$. Insert (9) in (7).
For any fixed $p>0$, the multiple of $B+\mathcal K$ can
now be absorbed into (6), leaving a negative multiple of
$B$ plus $O_p(\log(n+1))$. As in §4 the minimum number
of jumps divided by $\log n$ tends uniformly to infinity.
The excluded probability is at most $C e^{-c_4 j_0}$, so
the exceptional estimate of §5 still dominates the count
of starts. This proves every power saving, using an extra
constant when splitting a positive power of a sum.

For the polynomial bound, first choose a small fixed
$\epsilon>0$ and take $j_0=\lceil\epsilon n\rceil$.
By making $\epsilon$ sufficiently small we ensure $s$
is large enough to absorb the term in (9) for the given
$p$. Now choose $c$ sufficiently small for both the
condition on $l\log3$ and the exceptional estimate, which
has exponential cost in $\epsilon n$ before the sum
over the at most $3^{cn}$ starts. The logarithmic error
in (6)–(9) gives the asserted polynomial bound.


## 7. Rapid decay at linear depth

**Strengthening of (3), (5) and §6.** For every fixed
$c>0$ with $c\log3<\bar b$, the estimate (3) holds
uniformly on the initial orders $m\le cn$, and
$$
 \boxed{\quad\sum_{x\in\Xi_l}U_n(x)^p\ll_A(1+n)^{-A}
               \quad(l\le cn,\ A>0)\quad}                        \tag{10}
$$
for all sufficiently large fixed $p$ depending on $c$.
For every fixed $p>0$ it holds with sufficiently small
fixed $c>0$. Only the polynomial estimates of §§5–6
are directly needed to begin this improvement.

The key is to use **both** the number of jumps and the
logarithms of gap lengths in the final Diophantine step.
Write $T_i$ for the grade through the first $i$ clocks.
On any string with
$$
                 M^n\ge e^{\epsilon n}3^{l+T_n},
$$
for fixed $\epsilon>0$, every path from $x_0\in\Xi_l$
satisfies
$$
             J+\sum_{\rm gaps}\log(1+h)=\omega(\log(n+1))         \tag{11}
$$
uniformly as $n\to\infty$. Here $J$ counts jumps and
$h$ counts the zero dates between successive jumps or
after the last one.

Suppose otherwise along a sequence. There are $O(\log n)$
jumps and only boundedly many gaps longer than $\sqrt n$.
Thus the jump dates belong to a bounded number of groups
of diameter $O(\sqrt n\log n)$. Include date zero as
well, by adding a singleton. Take a subsequence on which
the number of groups is constant and their rescaled dates
converge. Unite groups whose limiting dates agree. This
gives boundedly many clusters of diameter $o(n)$ separated
by $\gg n$. With $m$ the exact starting order exponent put
$Y_i=3^{m+T_i}x_i$. These are integers prime to three, and
$$
      Y_n=M^nY_0+
             \sum_{0\le i<n}M^{n-1-i}3^{m+T_i}a_i .              \tag{12}
$$
Include the initial term in the first cluster. Sum within
each cluster and discard any later zero sums. The first
sum $V_0$ is nonzero since modulo three the initial term
is a unit and all others vanish. It is divisible by
$M^{n-o(n)}$, using an integer exponent. Each nonzero
later sum $V_j$ is
$$
                 M^{n-1-i_j}3^{m+T_{b_j}}d_j
$$
where $b_j,i_j$ are its first and last jump dates and
$d_j$ is a nonzero integer of size $\exp(o(n))$. This
uses only the diameter, bounded grades and bounded
labels. With just the first cluster the size bound
$|Y_n|\le3^{m+T_n}$ is impossible.

Pass to a subsequence with a fixed positive number of
later sums. Apply the rational Subspace Theorem at
$\infty,2,3$ to the vector of nonzero $V_j$, with the
coordinate forms except for replacing the first real
form by the sum, as in [PRESSURE §6][P]. The product
of the absolute values is at most
$$
       |Y_n| M^{-n+o(n)}\prod_{j>0}|d_j|
                           \le \exp(-\epsilon n+o(n)).
$$
The height is at most $\exp(O(n))$. A fixed nonzero
rational linear relation follows on a subsequence, which
is impossible. The last included cluster has strictly
least dyadic valuation even after multiplication by its
fixed coefficient, since the separations are linear
and $\log|d_j|=o(n)$. This proves (11).

For the fixed start restrict to clocks satisfying the
expansion condition with sufficiently small $\epsilon$.
For (10) use the same good clocks as in §5 with a fixed
linear margin in place of the additive one, or as in §6
with $j_0=\lceil\epsilon' n\rceil$. In each case the
good clocks satisfy the expansion condition above, for
a suitable fixed $\epsilon>0$. The exceptional estimates
used in §§5–6 are exponentially small after the indicated
choices of $p,c$. On good clocks the upper bound for the
variational objective, by (6) and absorption via (8) or
(9) if needed, is
$$
                 -c_2(B+\mathcal K)+C_2\log(n+1).
$$
By GAPS (3) conditional on the start, the expectation
of the left side of (11) is $O(B+\mathcal K+\log(n+1))$.
It follows that the displayed variational bound divided
by $\log(n+1)$ tends to $-\infty$. This proves (10) and
the strengthened (3).


[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[K]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md
