# Few starts have any near-rational partner in a fourfold window

**PROPOSED written theorem with a finite certificate.** We use
[the two-word transfer](RATIO_TRANSFER.md), including its integer
test, and the classical p-adic Subspace Theorem through
[FREQUENCIES §2](FREQUENCIES.md). No irrationality-exponent
assumption or new arithmetic preprint is needed for the counting
statement. The result is about ordinary odd starts and finite
orbit segments. They need not be on cycles.

Write $\gamma=\log_2 3$. For a positive odd x use
$2^{a_i}x_{i+1}=3x_i+1$ with $x_0=x$ and $x_{i+1}$ odd.
Take $s\to\infty$ real and $N=\lfloor\log_3 s\rfloor$.
Call a path admissible through date t if
$$
  s\le x<4s,\quad x_i\ge s\ (0\le i\le t),\qquad
            \#\{0\le i\le t:x_i\ge4s\}\le\kappa N .
$$
There is no upper bound on the marked states in the last test.

**Theorem.** For every $\eta>0$ there exist a fixed integer L
and $\kappa>0$ such that for all sufficiently large s,
$$
 \boxed{\displaystyle
 \#\left\{x:\begin{array}{l}
     x,y\text{ both admissible through }LN
           \text{ for some odd }y,\ \text{and}\\
     |y-qx|\le s^\kappa\text{ for some positive rational }q=A/B,\\
     1\le A,B\le s^\kappa,\qquad q\notin\langle 2,3\rangle
 \end{array}\right\}
                 \le s^{0.528/\gamma+\eta}.}                        \tag{1}
$$
Here $\langle2,3\rangle=\{2^a3^b:a,b\in\mathbb Z\}$.
The count takes the **union** over the partners and the slopes.
The estimate is simultaneous even when the chosen slope depends
on x, and $0.528/\gamma<0.33314<1/3$. The exclusion of the
two-prime group is substantive. The slope 1 includes the diagonal,
and short orbit segments naturally give related slopes.

## 1. The two uniformity steps

We detail the versions of the two inputs needed below.

**Paired words.** In [RATIO_TRANSFER](RATIO_TRANSFER.md) take the
normalized situation $0<\delta\le1/2$, $q$ a 3-adic unit, and
$r=v_3(q-1)$. For a word of length J the rate 0.660 there holds
with $o(J)$ error in the logarithm along any sequence with
$r=o(J)$ and $J\to\infty$. Moreover on e specified dates one
may replace the relation by a prescribed equation
$$
              3D_i=2^{b_i}D_{i+1}+\text{fixed 3-adic constant}
$$
with any prescribed binary powers. Drop restrictions across
these dates, keeping the two tags there fixed. The added log
cost is $O(e)$. The estimate remains uniform in the terminal
discrepancy.

For $r<4$ use blocks of length six as before. Otherwise partition
a segment of length r into blocks of lengths 4 through 7
as in that proof. We can use the minimum of the bounds over
**all r possible starting offsets** of the periodic partition,
discarding at most two incomplete segments at the ends. The
loss from ends and the final pending choices is $O(r)$.
For the dropped terminal-end letters one may enumerate all
pairs of words there first, leaving a specified terminal value
at the start of the retained test. In backwards order, mark
any small block containing a changed date, specifying all
remaining tags there at cost at most $4^7$. Pending variables
scheduled for assignment on a marked block can simply be
enumerated at cost at most $4^7$ and no new variables are
scheduled there. The valuations on other variables propagate
unchanged since powers of two are units. On every unmarked
block the original transfer therefore applies, using an
incoming list of size one when there is no pending variable.

Average the log bound over the offsets of the partition. Each
block position of length l in the r-pattern samples **all**
possible dates with weight $1/r$, except for end effects
$O(r)$ in the total bound. For each $4\le l\le7$ the full
date average of its log cost is at most $0.660\,l+o(1)$
by ordinary equidistribution at the fixed step $\gamma$.
The error is uniform because there are boundedly many phase
cuts, and bounded costs. The sum of the lengths in the
pattern is r. This proves the uniform assertion even if the
rotation by $r\gamma$ happens to be close to the identity.
The direct case uses the fixed step $6\gamma$ and finitely
many residues.

**Arbitrary alphabets.** We use [FREQUENCIES (6)](FREQUENCIES.md)
on intervals of $L_0N$ dates with $L_0$ a sufficiently large
fixed integer. The same proof allows a common maximum block
length $J=o(N)$ in place of $\sqrt N$. Indeed a cut costs
$O(J)$ by the cube estimate (3), including a cut in any
of the four segments. Each interior block is covered by
$n+O(J)$ windows in the averaging step with n there of order N,
and the total log weights are $O(L_0 N)$. Both effects therefore
give $o(N)$ in log counts for each fixed interval multiplier.
The arithmetic injection and its spacing estimate are unchanged.
The iteration uses only finitely many fixed multipliers before
taking the limit. In particular, in the notation of that proof,
for any $\epsilon>0$ we have
$$
        \frac{\log_2 M}{N}\le
         \epsilon+\frac45\frac{\sum_B\log_2|B|}{L_0 N}+o(1).        \tag{2}
$$
Here B is the chosen alphabet of the first track on a block.
The requisite distinctness at every date is checked below.

## 2. Reducing the ordinary paths to paired words

Choose $\epsilon<\eta\gamma/2$ in (2), then fix $L=L_0+1$.
If (1) failed for every $\kappa>0$, we could take a sequence
$\kappa\to0$ with $s\to\infty$ violating the count. Work on this
sequence. Choose a witness y and reduced q for each x.
We may fix q throughout at a loss of at most $s^{2\kappa}=2^{o(N)}$
in the family size. All subsequent choices with $2^{o(N)}$
possibilities will likewise be fixed by keeping a largest class.

Fold both paths into $[2s,4s)$, writing
$$
 Y^x_i=2^{g^x_i}x_i,\quad z^x_i=\log_2(Y^x_i/(2s)),\quad
 2^{b^x_i}Y^x_{i+1}=3Y^x_i+2^{g^x_i}
$$
and likewise for y. Off the marked dates $g^x_i=0$ or 1,
with tag $2^{g^x_i}=1+w_i$. The windings satisfy
$$
  z^x_{i+1}=z^x_i+\gamma-b^x_i+\log_2(1+1/(3x_i)),
              \qquad b^x_i\in\{1,2\}.
$$
The correction is $O(1/s)$. Hence every winding interval
sum differs from $\gamma$ times its length by $O(1)$.
On unmarked adjacent dates $a_i=b^x_i+g^x_{i+1}-g^x_i\ge1$
gives exactly the required monotonicity at a winding one.

The marked positions and their grades can be fixed at cost
$2^{o(N)}$. For clarity, in a marked run grades are negative,
can decrease by at most one at a step by the formula for
$a_i$, and can start only at $-1$. Total downward change from
zero on the run, and therefore total upward change, are each
bounded by the run length. These changes have at most
exponentially many descriptions in the number of marked dates
by integer compositions. Their positions cost $o(N)$ bits by
the binomial bound. In particular $|g^x_i|,|g^y_i|\le 1+\kappa N$.

The two winding sequences can also be fixed at this cost.
Each is the ideal rotation from its starting phase except
at $o(N)$ positions, by equidistribution and the $O(N/s)$
accumulated phase error. The ideal schedules have only $O(N)$
possible words as the initial phase varies. This assertion uses
fixed L, uniformly in the initial phase.

### Allowing powers of three in the slope

Let $m=v_3(q)$ and start the x and y tracks at offsets
$u=\max(m,0)$ and $v=\max(-m,0)$ respectively. Both offsets
are $O(\kappa N+1)$, so $L_0N$ further steps are available.
Also fix the initial x tags through the u skipped departures
at a cost of $2^{o(N)}$. The new multiplier is $q_*=q3^{-m}$.
It is a 3-adic unit, not a power of two, and has logarithmic
height $O(1+\kappa N)$.

Indeed in real logs the initial estimate gives
$\log_2(y/x)=\log_2 q+O(s^{\kappa-1})$, since $y\ge s$.
By summing the two log recurrences we therefore have
$$
  z^y_{i+v}=z^x_{i+u}+\log_2 q_*-k_i^*+O(s^{\kappa-1}+N/s)
                                                                    \tag{3}
$$
with integers $k_i^*$ satisfying
$k_{i+1}^*-k_i^*=b^y_{i+v}-b^x_{i+u}$. Normalize by a power
of two and possibly exchanging the columns as in RATIO_TRANSFER
§1. Denote the resulting multiplier by Q with
$0<\delta=\log_2 Q\le1/2$. Write the normalized folded columns
as $Y,Y'$ with phases $z_i,z'_i$, windings $b,b'$ and the
corresponding integers $k_i$. Then
$$
 z'_i=z_i+\delta-k_i+O(s^{\kappa-1}+N/s),\qquad
                  k_{i+1}-k_i=b'_i-b_i.
$$
The $k_i$ are bounded and can be fixed by fixing $k_0$.
Both the logarithmic height of Q and $r=v_3(Q-1)$ are
$O(1+\kappa N)$, the latter by applying the size bound to
the numerator of $Q-1$.

Use ideal calendars from $z_0$ and $z_0+\delta$. The actual
$b_i,b'_i,k_i$ differ from the ideal triples on $o(N)$ dates
by uniform equidistribution, including phases close to the
endpoints. Fix also this ideal pair of schedules, of which there
are $O(N)$ possibilities. Declare the discrepant dates and
all marked dates in either shifted column exceptional and fix
both tags there with an additional $2^{o(N)}$ loss.

## 3. Specifying discrepancies and counting starts

Put
$$
                       D_i=2^{k_i}Y'_i-QY_i .
$$
This is 3-adically integral and has real magnitude
$O(s^\kappa+N)$ by (3) after normalization. Its denominator
divides a common power of two of exponent $O(1+\kappa N)$
times the fixed denominator of Q. At each date there are
therefore at most $2^{O(1+\kappa N+\log N)}$ possible values.
Subtracting the two folded updates gives exactly the discrepancy
equation of RATIO_TRANSFER, with fixed corrections at exceptional
dates.

Split the interval of $L_0N$ dates into blocks of length
$$
                J=\left\lceil\sqrt{N(1+\kappa N+\log_2 N)}\right\rceil
$$
and a possible remainder. Thus $J=o(N)$ and $r=o(J)$.
Fix the terminal discrepancy of each full block at a total
cost of $o(N)$ bits. On a full block with e exceptional dates
the two-track count of §1 gives an alphabet of size at most
$2^{0.660 J+o(J)+O(e)}$ for the **original x track**, whether
or not the columns were exchanged. Indeed projection of the
set of pairs cannot increase its size. At marked x positions
put a common zero bit. The last shorter block costs $o(N)$
bits. Since the number of exceptional dates is $o(N)$, we have
$$
                       \sum_B\log_2 |B|\le 0.660 L_0 N+o(N).
$$

The actual x-column states on this interval are $Y^x_{i+u}$,
dyadic rationals in $[2s,4s)$. At a marked position they
need not be integers. For (2) subtract one fixed folded
x-column throughout the family. The resulting states have
absolute value below $2s$ and **are integers**. Indeed continue
through the first common unmarked x-position at or after
$u+L_0N$, available within $\kappa N+1$ more steps by the
mark bound and spare length. There all differences are integral.
At every preceding step the difference of tags is integral,
including zero at fixed marked positions. Thus three times the
preceding difference is integral, so that dyadic difference
itself is integral. Backwards induction proves the assertion.
Subtracting a common column preserves the pairwise difference
recurrence of FREQUENCIES with the same assigned bits.

The states are distinct across starts at **every** date.
If two folded values coincide, the common winding and the
equation at the preceding date force the preceding tags to be
equal modulo three. They are either both fixed or in $\{1,2\}$,
so are equal. Hence the preceding values coincide as well.
Continuing through the fixed initial prefix recovers the same
original odd part x. This argument does not require the
whole odd map to be injective.

Apply (2) and restore the $2^{o(N)}$ losses. The log count
divided by N is at most
$$
                 \epsilon+(4/5)0.660+o(1)=\epsilon+0.528+o(1).
$$
Since $\log_2 s\ge\gamma N$, this contradicts the chosen
violations. This proves (1). No claim is made about paths
frequently leaving the window or about infinite trajectories
from a finite survival count.
