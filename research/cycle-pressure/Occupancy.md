# How often can a long positive Collatz trajectory stay near its minimum?

**Explore · PROPOSED.** The finite-segment bound below uses elementary
counting, irrational rotation and [an integer-only pressure bound](bounds.py).
The asymptotic cycle application uses a recent **source-qualified**
irrationality theorem. This is a restriction on positive integer
orbits, not an exclusion of all cycles.

## 1. Results

List consecutive odd states $x_i$ with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. Consider $k$ distinct successive
odd states, all at least $M>0$. Suppose $k\to\infty$ and
$M\le k^{2+o(1)}$. The following bounds hold simultaneously.

| Threshold $F$ | Lower limit of the fraction with $x_i>FM$ |
|---|---:|
| $2$ | at least 0.2758 |
| $5/2$ | at least 0.1461 |
| $3$ | at least 0.0515 |
| $7/2$ | at least 0.0129 |
| $15/4$ | at least 0.00146 |
| $19/5$ | at least 0.00043 |

The normalized reciprocal mass also satisfies
$$
                \limsup \frac1k\sum_i \frac M{x_i}
                                   \le 0.60728 .                    \tag{1}
$$
The scale hypothesis is automatic on long distinct segments of length
at least $\sqrt M$. For a primitive positive integer cycle take
$M=\min x_i$ and $k$ the least odd period. The same conclusions hold
along *any* sequence with $k\to\infty$ using the input in §4.
For example, the largest odd state then eventually exceeds $3.8M$,
so the raw maximum exceeds $11.4M$. See [Strip](Strip.md) for an
additional analytic threshold without the pressure computation.

For context, [rStation 210][210] gives a lower limit 6.35% for
odd states above $2M$ using earlier inputs. [rStation 181][181]
gives numerical occupation bounds for every nontrivial cycle.
Our estimates in the table are **asymptotic**, with no numerical
onset under the irrationality input. The distinction between
reciprocal mass and the number of states was highlighted in
[the discussion of cycle length][target]. The new ingredient here
is to keep the cost of a final rise in the count, with exactly the
weight required by a positive transfer operator.

## 2. Pressure on a rotation

Use binary logs, $\gamma=\log_2 3$, $\beta=\gamma-1$, and
$y_i=\log_2(x_i/M)=h_i+\theta_i$ with integral $h_i\ge0$ and
$0\le\theta_i<1$. Then
$$
 y_{i+1}=y_i+\gamma-a_i+\epsilon_i,\qquad
       \epsilon_i=\log_2(1+1/(3x_i)).
$$
In the limiting rotation put $R\theta=\{\theta+\beta\}$ and
$c(\theta)=\lfloor\theta+\beta\rfloor$. The allowed height moves
are $0\le h'\le h+c(\theta)$, and $a=1+c(\theta)+h-h'$.
The small error $\epsilon_i$ will be treated separately.

Use the reward $f(y)=1_{\{2^y\le F\}}$ or $f(y)=2^{-y}$. For a tilt
$t>0$ define the operator on functions of nonnegative integer height
$$
      (L_\theta v)(h)
           = 2^{t f(h+\theta)}
                  \sum_{j=0}^{h+c(\theta)} v(j),\qquad
                    \|v\|=\sup_h 2^{-h}|v(h)|.
$$
In particular $\|L_\theta\|\le 2^{t+2}$. For any fixed integer
$B\ge1$ set
$$
   P_B(t)= B^{-1}\int_0^1
     \log_2\|L_\theta L_{R\theta}\cdots L_{R^{B-1}\theta}\|\,d\theta .
$$
By positivity the norm is obtained on $v(h)=2^h$. At arbitrarily
large initial heights the norm is at least the product of the
geometric row factors $2^{1+c(R^i\theta)}$ in the limit, by induction
on the fixed number of steps and $f(y)\to0$. Hence $P_B(t)\ge\gamma$.
The integrand is bounded and Riemann integrable. Off finitely many
rotation and threshold cuts the transition choices do not change
and the weights are constant or uniformly log-Lipschitz in the phase.

Consider paths of length $l$ starting with $x_0\in[M,2^A M]$,
remaining above $M$ through their endpoints, with $M\to\infty$,
$l\to\infty$ and $l=O(\log M)$. Here $A$ is a fixed constant.
Group them by starting phase in one of $l$ intervals of length
$1/l$, by the successive heights and by the carries
$\lfloor\theta_i+\beta+\epsilon_i\rfloor$. Thus each group determines
the word $a_0,\ldots,a_{l-1}$. Weight it by
$$
         2^{h_l}\sup 2^{t\sum_{i<l} f(y_i)},                       \tag{2}
$$
taking the supremum over its realizations. Then the sum of these
weights over all nonempty groups is at most
$$
                        2^{lP_B(t)+o(l)} .                        \tag{3}
$$

To see this, use the rotation from the interval's left endpoint
as reference. At each date the phase differs on the circle by
$O(1/l+l/M)=o(1)$. Partition into blocks of length $B$. A block
is exceptional if its reference starting phase lies in a shrinking
neighborhood of any of the finitely many discontinuities, including
all phase wraps and threshold cuts within that block. There are
$o(l)$ such blocks uniformly in the starting phase. This follows
by first using a fixed neighborhood and uniform equidistribution
of the irrational rotation $R^B$, then shrinking it. On the other
blocks the actual carries and threshold rewards agree with the
reference ones and the reciprocal reward has error $o(1)$ uniformly
in height. On exceptional steps allow both carries separately
and reward one, costing norm at most $2^{t+3}$ per step. Multiply
the norm bounds in chronological order on the terminal function
$2^{h_l}$. The mean log norm over the reference blocks tends uniformly
to $BP_B(t)$ by the same irrational rotation, first for continuous
functions and then by Riemann approximation. The unfilled final
block, $O_A(1)$ starting height choices and $l$ phase intervals
cost $2^{o(l)}$ in all. This proves (3) for the actual integer paths.

## 3. Why the terminal weight pays for a large rise

We give the argument for $M\le k^{a+o(1)}$ with any fixed $a\ge1$.
The result is
$$
          \limsup \frac1k\sum_{i<k} f(y_i)
                       \le \frac{P_B(t)-\gamma/a}{t}.              \tag{4}
$$
If the limiting upper average is positive, pass to a subsequence
attaining it. Some fixed interval $[M,2^A M]$ contains a positive
fraction of the states, because the reward vanishes at infinity.
By distinctness $M\gg k$ on this subsequence. We may choose $A$
arbitrarily large from now on. Put
$n=\lceil\log_3 M\rceil$ so that $n\asymp\log k$.

Count length-$n$ windows (requiring also the endpoint to be in
the segment) with average reward at least $u>0$. For small
$\eta>0$ choose $A$ with $f(y)\le\eta$ above $A$.
For each such window take its first date $i<n$ with $y_i\le A$.
The prefix before it contributes at most $\eta n$ in reward,
and the suffix of length $l=n-i\ge(u-\eta)n$ has reward at least
$(u-\eta)n$. Apply (3) just to this suffix.

For a fixed $i$ and group in (2), the odd valuation word on
the suffix forces **one** residue of $x_i$ modulo $2^{\sum a_j}$,
with the sum on the suffix. Unroll the ordinary recurrence and
invert the odd multiplier $3^l$ modulo this power of two. All
these $x_i$ lie in an interval of length $O_A(M)$ and are distinct
for different window starts at fixed $i$. Moreover
$$
           \sum a_j=l\gamma+y_i-y_n+\sum\epsilon_j
                         \ge l\gamma-h_n-1 .
$$
The number in this group is therefore at most
$$
          1+O_A(M3^{-l}2^{h_n})\ll_A 3^i 2^{h_n}.                 \tag{5}
$$
The terminal cost in (5) is exactly the terminal weight of (2).
The discarded prefix need not be reconstructed or counted. Even
if its initial state was arbitrarily high, the cost of discarding
it is at most $3^i$, absorbed by $2^{iP_B(t)}$.

Sum (5) using (3) and the reward threshold, then sum over the
$n$ possible first dates. This gives at most
$$
                   2^{n(P_B(t)-t(u-\eta))+o(n)}
$$
such windows. If $P_B(t)-t(u-\eta)<\gamma/a$ this is $o(k)$
since $n\le(a/\gamma+o(1))\log_2 k$. The mean of all window averages
differs from the original segment mean by $O(n/k)$ since rewards
are bounded. Sending $\eta$ to zero proves (4).
In particular, no assumption that the orbit is usually confined
to a bounded number of octaves is needed.

## 4. Input for cycles

For a primitive cycle write $A_{\rm tot}=\sum_i a_i$. In natural
logarithms the product identity gives
$$
  0<A_{\rm tot}\ln 2-k\ln 3
     =\sum_i\ln(1+1/(3x_i)) < k/(3M).
$$
Use $\mu(\log_2 3)=2$, where $\mu$ denotes irrationality exponent.
This follows from the real curve-period theorem described in
[OpenAI Math 382][382], also applied to prime logarithms by
[TianChi Huang][huang]. The logarithms are periods by integrating
$dz/z$ from 1 to 2 and 3, their ratio lies in the stated field
and is irrational by unique factorization. Thus for any $\delta>0$,
$|A_{\rm tot}/k-\gamma|\ge k^{-2-\delta}$ eventually. Reduction
of the fraction causes no problem, since a smaller denominator
strengthens the bound and any finite set of rationals stays away
from $\gamma$. This gives $M\le k^{2+o(1)}$. We have not replayed
the external Lean development. Only this application to arbitrary
large cycles uses the period result.

## 5. Integer certificate

Run from this directory

    python -B bounds.py

The output integers are upper bounds rounded **up** in units of
$10^{-7}$. The following are the bounds on the right of (4) at $a=2$.

| Reward | $B$ | $t$ | Certified upper |
|---|---:|---:|---:|
| $x\le2M$ | 96 | $3/2$ | 0.7241695 |
| $x\le5M/2$ | 96 | 2 | 0.8538470 |
| $x\le3M$ | 96 | $5/2$ | 0.9484271 |
| $x\le7M/2$ | 96 | 4 | 0.9870457 |
| $x\le15M/4$ | 96 | 7 | 0.9985307 |
| $x\le19M/5$ | 192 | 10 | 0.9995661 |
| $M/x$ | 128 | $7/2$ | 0.6072757 |

The code partitions the phase in the variable $z=2^\theta$
using all inverse images of the wrap and threshold cuts, rational
because a step multiplies $z$ by $3/2$ or $3/4$. It takes the
right-hand value at the left endpoint on each interval, maximizing
all reciprocal weights there. The code uses a strict threshold at
cuts, harmless for the integral. It bounds the interval length in
$\theta$ by rounding up the log of the ratio of its endpoints.
Repeated squaring with normalization and upward rounding bounds
these logs. The final omitted binary fraction costs at most one
unit at the chosen precision. The exponential table starts with
an upper bound on $2^{1/1024}$ by exact integer powering and rounds
up at every multiplication.

For each partial product the code tracks upper bounds on its value
at heights $0,\ldots,H$ with $H=10$, and a bound $U$ on $2^H$
times its norm. The one extra value at $H+1$ needed by a carry is
bounded by $2U$. Beyond $H$ the new scaled norm is at most
$2^{t f(H+1+\theta)+1+c(\theta)} U$. This handles the entire tail
without setting a height cutoff on admissible paths.

[210]: https://rstation.ai/problems/collatz/papers/210/v1
[181]: https://rstation.ai/problems/collatz/papers/181
[target]: https://rstation.ai/r/collatz/posts/119
[382]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/382.md
[huang]: https://arxiv.org/abs/2612.29229
