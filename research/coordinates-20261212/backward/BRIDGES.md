# Conditioning two parity tapes on their terminal counts

**PROPOSED written theorem.** The inputs are the coupling through
first grade equality in [RATES §2](RATES.md) and the scalar
estimates of [PR231, PAIR §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md).
In this argument the intercept between the tapes can be
exponentially large. We only use the comparison **before**
the first grade equality, restarted as needed. No control
of a delay from that equality to a counted merger is assumed.

## 1. A power cost for repeatedly seeing long excursions

Use one Haar binary variable w and the shortcut T. Take two
affine starts x,y with integer intercepts and slopes nonnegative
powers of three. Fix k large and integer targets $r_x,r_y$
with $|r_x-k/2|,|r_y-k/2|\le C k^{1/4}$ for a constant C.
Require the ratio of the slopes at y and x to be $3^{r_x-r_y}$.
Write
$$
        D_j=r_x-r_y+Q_j(y)-Q_j(x),\qquad
      S_x(n)=r_x-Q_{k-n}(x)-n/2
$$
and define $S_y$ likewise. Thus $D_{k-n}=S_x(n)-S_y(n)$.
The functions $S_x,S_y$ are read on prefixes, whether or not
the terminal counts are actually attained. Under the prescribed
terminal condition they are the centered counts on the last n
departures.

Fix $A\ge32$ an integer divisible by eight. Use
$M=A^J\le k^{1/4}$ with J maximal, and
$$
     \mathcal S=\{s=A^{j+1}:\lceil J/2\rceil\le j\le\lfloor4J/5\rfloor\}.
$$
Write $L=\lceil C_0\log k\rceil$ for any fixed $C_0>0$.
For each $s\in\mathcal S$ take the integer dates
$$
                      [k-6s,k-s/2].
$$
Split the dates with $D_j\ne0$ there into maximal consecutive
intervals of lengths l, counting dates and clipping at both ends.
Put
$$
            U_s=\sum_{\text{these intervals}}
                    ((l+2L)/s)^{2/3}.
$$
For any fixed $\sigma>0$ there is $\epsilon>0$ such that
$$
 \boxed{\quad
 \Pr\left(Q_k(x)=r_x,\ Q_k(y)=r_y,\
           \#\{s\in\mathcal S:U_s\ge\sigma\}
                 \ge|\mathcal S|/2\right)
                           \ll k^{-1/2-\epsilon}.
 \quad}                                                          \tag{1}
$$
This is uniform in the two starts subject to the specified
slopes. No assertion is made that the two terminal counts alone
have this probability bound. Identical arms with equal targets
give probability of order $k^{-1/2}$ for those counts and
$U_s=0$ throughout.

First we show why the two conditioned laws have to differ
appreciably whenever the grade gap becomes macroscopic.

## 2. Comparing two bridges on one block

Let $P_x,P_y$ denote the original probabilities conditioned on
$Q_k(x)=r_x$, respectively $Q_k(y)=r_y$. Each conditioning
event has probability $\asymp k^{-1/2}$ by the binomial
formula. Fix a common prefix at date $k-6s$ and suppose
$$
                  |S_x(6s)|,\ |S_y(6s)|\le H\sqrt s                \tag{2}
$$
for some fixed H. On the block of digits between dates $k-6s$
and $k-s/4$, let $\Pi_x,\Pi_y$ be the two respective
continuation laws given that prefix. We claim that for all
sufficiently large s,
$$
        \Pi_x(U_s\ge\sigma)
             \le 1/16 + C_{H,\sigma}\|\Pi_x-\Pi_y\|_{\rm TV}.       \tag{3}
$$
The onset may also depend on $A,C_0$. We use total variation
equal to the supremum of absolute differences on events.

For fixed n write
$$
        p_n(v)=2^{-n}\binom n{n/2+v}
$$
with zero for disallowed counts. On the first l digits after
a prefix with n steps remaining, the x-bridge density relative
to fresh Haar is
$$
            \frac{p_{n-l}(S_x(n)-Z_x)}{p_n(S_x(n))},               \tag{4}
$$
where $Z_x$ denotes the centered x count of those l departures.
Indeed each arm has a fresh fair parity tape individually.
This formula also holds at any prefix stopping time by applying
it separately on each prefix. On our full block from (2),
the x-bridge density is bounded by a constant depending only
on H, by the central binomial bounds.

Here is a strict separation at a gap. At any new prefix with
$s/2\le n\le6s$, fix $a>0$ and $H_1<\infty$ and suppose
$$
  |D_{k-n}|\ge a\sqrt s,\qquad
             |S_x(n)|,\ |S_y(n)|\le H_1\sqrt s .                  \tag{5}
$$
The two continuation laws on the next $s/8$ digits have total
variation at least $c(a,H_1)>0$ for sufficiently large s.
In fact the total variation is half the Haar mean absolute
difference of the two densities (4). Along any sequence of
prefixes take a subsequence on which
$n/s\to v\in[1/2,6]$ and the two centered counts in (5) divided
by $\sqrt s$ tend to $u_x,u_y$, with $|u_x-u_y|\ge a$.
For $Z_x/\sqrt s=z$ in any compact set the binomial estimate
from Stirling's formula gives uniform approximation in (4)
by
$$
  \left(\frac{v}{v-1/8}\right)^{1/2}
             \exp\!\left(\frac{2u_x^2}{v}
                         -\frac{2(u_x-z)^2}{v-1/8}\right),
$$
and the y limit is the same expression in its own variable
with $u_y$. The admissible lattice in (4) already has the
correct parity.

Before the first grade equality, the joint increments on this
interval, scaled by $\sqrt s$, can be coupled with independent
Brownian motions of variance rate $1/4$ with vanishing error by
RATES (3). Its grade-range hypothesis follows from (5) and the
prefix restart. There is a fixed small box of terminal increments
strictly inside the region preserving the initial order on which
the two displayed limiting densities are separated by a positive
constant. Indeed these are nonconstant analytic functions of
separate variables. The Brownian event of ending in this box
and maintaining a fixed positive gap throughout the interval
has positive probability, for instance by the two-particle
reflection formula with a sufficiently small safety margin.
One may shrink to an inner box. On the good coupling event
this gives true pre-equality increments for the tapes as well,
since the auxiliary process agrees with them up to and including
the first equality. This contradicts any sequence with
variation tending to zero and proves the uniform separation.

Now stop at the first date in $[k-6s,k-s/2]$ with
$|D_j|\ge a\sqrt s$, recording failure separately. By (2),
the bounded density above, and the maximal fair-walk tail
bound for each arm, taking $H_1$ sufficiently large in
terms of H makes the $\Pi_x$ probability of stopping with
either centered count beyond $H_1\sqrt s$ less than $1/32$.
This choice works for every a. The total variation of the
continuations after stopping, averaged over the stopped
prefix under $\Pi_x$, is at most twice the variation of
the block laws. This is the triangle inequality, first
replacing the stopped-prefix marginal of $\Pi_y$ by that
of $\Pi_x$ while retaining its conditional laws, then
comparing the conditionals at common prefixes. Where (5)
holds both prefix laws are positive for all large s.
The next $s/8$ digits are available inside the block.
Thus the probability under $\Pi_x$ of such a large gap
anywhere in the tested window is at most
$$
                1/32 + (2/c(a,H_1))\|\Pi_x-\Pi_y\|_{\rm TV}.        \tag{6}
$$

## 3. Small excursions cannot pay for the tested cover

We show that
$$
         \Pi_x(U_s\ge\sigma,\ \max |D_j|<a\sqrt s)<1/32            \tag{7}
$$
for a sufficiently small fixed a depending on $H,\sigma$,
where the maximum uses the window in §1. Together with (6)
this gives (3). By the bounded density from (2), it suffices
to make the Haar probability arbitrarily small, with fresh
digits from the same prefix.

Use the embedded simple walk at mixed departures as in
RATES §1. The expected number of departures from zero in
the window is $O(\sqrt s)$, by the binomial point mass
bound on the first $6s$ jumps of the completed simple walk.
At the beginning of each resulting nonzero excursion the
absolute gap is one. Its duration T to the first return
to zero in physical steps, given the prefix there, satisfies
$$
       \Pr(T\ge l)\ll 1/\sqrt l .
$$
Moreover the expected time to hit zero or B from
$0<i<B$ is $O(iB)$ for integer B, and the tail bound
from i for the first hit of zero is $O(i/\sqrt l)$.
These are the gap estimates of PAIR §1. They are independent
of the current offset. Relabel the two arms at the start
to put the lower grade first.

Take $0<\theta<1/4$, $p=2/3$. Excursions of length at
most $\theta s$ contribute to $U_s$ in expectation at most
$$
      C\left(\theta^p+\theta^{p-1/2}
                          +\sqrt s (2L/s)^p\right).              \tag{8}
$$
For an initial incomplete excursion charge $(\theta+2L/s)^p$.
For later ones use the tail from gap one, giving
$\mathbb E\min(T,\theta s)^p\ll(\theta s)^{p-1/2}$ by
integration, with $\theta s\ge1$. Sum at their starting
prefixes and use the expected number of starts above.
Clipping an excursion at the right boundary is harmless.

Under the maximum restriction a long initial excursion
costs probability $O(a/\sqrt\theta)$ by the tail from its
starting gap. If the initial gap already violates the
restriction there is nothing to bound. A subsequent
excursion seen for more than $\theta s$ dates without
violating the restriction avoids both zero and
$B=\lceil 2a\sqrt s\rceil$ for that length up to rounding.
Conditionally at its start the probability is
$O(B/(\theta s))$ by the expected exit time bound from one.
Summing over starts costs $O(a/\theta)$ for large s.
Choose $\theta$ sufficiently small using Markov's inequality
in (8), then a sufficiently small. The last term in (8)
tends to zero uniformly in (2) of ACTIVITY since
$L=O(\log k)$ and the tested s grow at least as a fixed
power of k. This proves (7).

## 4. Adding up the costs

Let $m=|\mathcal S|\asymp_A\log k$. Take H so large that
under $P_x$ the event
$$
          \#\{s:|S_x(6s)|>H\sqrt s\}>m/32                        \tag{9}
$$
has probability $O(e^{-m})$, and similarly for y under $P_y$.
Here are details of this bound. Under the x-bridge,
$S_x(6s)$ counts the actual centered x suffix. The law of
the entire last $6M$ bits of the x parity word is bounded by
an absolute multiple of their independent fair law, by the
central binomial bounds on the total and complementary
counts. On the independent tape order the scales increasingly
as $s_i$. Write $X_i$ for the centered count of the new bits
added at $6s_i$, divided by $\sqrt{s_i}$. The $X_i$ are
independent and satisfy $\mathbb E e^{c X_i^2}\le C_1$
for some absolute $c>0$ by the binomial tail bound. For
$Y_i$ the total centered suffix count divided by $\sqrt{s_i}$
we have
$$
     Y_i=\sum_{j\le i} A^{-(i-j)/2}X_j,\qquad
     \sum_i Y_i^2\le (1-A^{-1/2})^{-2}\sum_i X_i^2
$$
by the triangle inequality in Euclidean norm. Exponential
Markov proves (9) on taking H large.

Suppose now that the probability in (1) exceeds
$k^{-1/2-\epsilon}$, where $\epsilon>0$ will be small.
Write Q for the law restricted to that event and normalized.
It is the same restriction of either bridge. Thus by (9)
under Q the expected number of scales failing (2) is at most
$m/16+o(m)$, provided $\epsilon$ is sufficiently small.
Indeed each change of probability from a bridge to Q costs
at most $O(k^\epsilon)$ on event bounds.

The relative entropies of Q with respect to $P_x$ and $P_y$
are each at most $\epsilon\log k+O(1)$. Let $Q_s$ denote
the conditional law on the block in §2 given the leading
prefix, and similarly use the conditional laws $\Pi_x,\Pi_y$
there. The blocks are disjoint, so
$$
 \sum_s\mathbb E_Q\left[
       \|Q_s-\Pi_x\|_{\rm TV}^2+\|Q_s-\Pi_y\|_{\rm TV}^2\right]
                                \le 2\epsilon\log k+O(1).          \tag{10}
$$
For clarity, the entropy chain rule here just expands the log
probability ratio into conditional log ratios on the successive
blocks and intervening pieces of the binary word. Each expected
conditional entropy is nonnegative and dominates squared
variation. The latter bound follows from
$-\log u\ge 2(1-\sqrt u)$ on summing against the first law,
which gives the sum of squared differences of square roots,
followed by Cauchy–Schwarz on the variation sum.

Apply (3) at the good prefixes, using the trivial bound
elsewhere. The error in replacing $\Pi_x$ by $Q_s$ on the
left is at most their variation, and on the right use the
triangle inequality through $Q_s$. By (10) and Cauchy–Schwarz,
$$
 \sum_s Q(U_s\ge\sigma)
    \le m/8+o(m)+C_{H,\sigma}\sqrt{m(\epsilon\log k+O(1))}.
$$
With $\epsilon$ sufficiently small in terms of the fixed
parameters this is below $m/2$, contrary to the conditioning.
This proves (1).

The proof uses only the possibility of seeing the nonzero
excursions on many scales. It allows exact grade agreements
lasting for long random intervals on the other scales.
