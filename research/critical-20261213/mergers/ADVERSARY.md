# Linear synchronization despite adaptive bit prescriptions

**PROPOSED.** Use the shortcut $T(2z)=z,\ T(2z+1)=3z+2$ on integers.
There are absolute positive integers $D,K$ with this property.
Start every arm
$$
           3^h x+c,\qquad 0\le h\le H,\quad |c|\le2^H ,
$$
for integers $h,c$ and $H\ge1$. Give the arms initial grades $h$,
increasing by one at every odd departure. Prescribe arbitrarily
the first $r\le H$ bits of $x$, least significant first. On each
further date an adversary seeing all previous bits may prescribe
the next bit or leave it free. Require successive prescriptions
after the initial prefix to be at least $D$ positions apart.

**The free bits can be chosen online so that by time $KH$ all
grades and all endpoints agree.** This holds simultaneously for
every integer lift of the resulting cylinder. For ordinary positive
trajectories take lifts with all starts positive. One can equally
prescribe the parity on any one arm when exercising a prescription.

The order $H$ is necessary from the initial grade range. On the
other hand spacing six does **not** suffice, even for the two
arms $x,3x$ with no prescribed prefix. We make no attempt to
optimize $D$. This tests robustness to controlled interference.
It does not prescribe the outcome on an already fixed integer.

We use the formula contraction from [BLOCK](BLOCK.md), the choice of a reference
as in [LINEAR](LINEAR.md), the two-arm synchronization
input of [PAIR](PAIR.md), and a 15-bit integer check.
An important change is that we first compress to $O(H/\log H)$
formulas. This pays for interruptions costing $O(\log H)$ each.
Logs are natural except where indicated.

## 1. Pair control

After $t$ bits every arm has the form
$$
          3^k2^{-t}x+d,\qquad d'=(3^w d+w)/2                       \tag{1}
$$
where $k$ is its current grade and $w$ its next parity. Its
slope in the unread integer is odd. Thus any arm's parity specifies
the next bit bijectively. Equality at equal grades persists and
holds independently of the unread bits. Use branch weights on
the free choices, each probability in $[q,p]$ with
$p=.5001,\ q=.4999$. The adversary acts before the free choice
and may depend on the entire past.

For a pair of gap $g\ge0$ in grade, label the lower-grade value
$X$ and the other $Y=3^g X+B$, where $B$ is integral by (1).
At zero gap orient either way. A mixed date, when the parities
differ, is known before the choice since it means $B$ is odd.
Up to hitting zero gap, the updates in order of $X$ even or odd
are
$$
\begin{array}{c|cc}
 &\text{even}&\text{odd}\\ \hline
 B\ \text{even}&(g,B/2)&(g,(3B+1-3^g)/2)\\
 B\ \text{odd}&(g+1,(3B+1)/2)&(g-1,(B-3^{g-1})/2).
\end{array}                                                       \tag{2}
$$

For $g>0$ put $v(g)=v_2(3^g-1)$. This equals 1 on odds and
$2+v_2(g)$ on evens by successive factorizations. At entry to g,
the number of dates through the next mixed choice has expectation
$O(1+v(g))$. Indeed, matching parities for $v(g)+j$ dates
requires equal values modulo $2^{v(g)+j}$ by the parity bijection.
The difference has slope of 2-order $v(g)$ in the unread integer,
so for $j\ge0$ the next j bits must belong to one prescribed class
or the event is impossible. Its probability is at most
$p^{\lfloor j/2\rfloor}$ for spacing at least two, including
under adaptive choices.

We also use a deterministic version. If all the relevant gaps
have $v(g)\le m$, at most one bit is forced, and we wish to
move down on every mixed step, a mixed step can be reached in
at most $2(m+1)$ dates including its draw. Choose bits that
would produce a mismatch in $v(g)+1$ dates, restarting if the
prescription intervenes during the wait and leaves the gap
unchanged. At a mixed draw ask to move down. A forced mixed
draw can instead move up. At most one mixed move can then go up.

### Crossing an exceptional grade

If $2^{13}\mid h$ and the current gap is $h>0$ at a mixed date,
the free choices can force gap $h-2$ within 15 dates even with
one prescription in that interval. This is the finite test
[check_adversary.py](check_adversary.py). Here $3^h=1\bmod 2^{15}$.
With k dates left and gap $h+r$, (2) needs only $B\bmod2^k$
and $3^r\bmod2^k$, also for negative r. One move loses one bit
of precision. Stop successfully at $r\le-2$. To win, some child
must win with the same remaining prescription budget, and, if
one prescription remains, both children must win with budget
zero. Running `python3 check_adversary.py` gives one failure
at depth 14, residue 13653, and none among all 16384 odd
residues at depth 15.

## 2. A walk between widely spaced grades

Fix $R=2^{14}$. Use centers $jR$ for $j=0,1,\ldots$ and call a
positive center exceptional when $P\mid j$, for a fixed large
power of two P chosen below. Write $m=2+\log_2(PR)$. Outside
the exceptional centers $v(g)\le m$.

Starting at a positive center, stop on first reaching either
neighbor. A free rule is called **favorable** for a pair if on
every free mixed move the gap goes down with probability p.
There is no additional condition on free unmixed choices.
We claim that for large enough fixed spacing the following
estimates hold conditionally on every entering history.

1. At a regular center the exit is down with probability at least
   $3/4$ under a favorable rule. Even with arbitrary allowed weights
   the probability of a downward exit by a fixed deadline is at
   least $a=(q/p)^{R+2}/4$.
2. At an exceptional center $h$ the probability of a downward
   exit by $v(h)+C$ dates is at least $\delta>0$ even with arbitrary
   weights, for absolute $C,\delta$ independent of P.
3. Under any allowed weights the expected time to exit from a
   center or an interior point of its exit interval is at most
   $C_P(1+v(jR))$.

For the first assertion, in a time window admitting at most
one force, compare mixed moves with independent signs of
downward probability p for the favorable case, q otherwise.
Couple by fresh uniform draws at mixed dates, adding a dummy
draw at a force. In units of downward progress, the actual
walk stays above the comparison walk minus two up to exit.
For signs of probability p the chance to reach $R+2$ before
$-(R-2)$ exceeds $.99$. For q it exceeds
$(q/p)^{R+2}/2$, by the elementary gambler's ruin formula.
These estimates have slack. A sufficiently large fixed number
of signs suffices with arbitrarily small loss, and those moves
occur by a fixed physical deadline unless already exited,
again with arbitrarily small loss by the waiting bound above.
Take D larger than this deadline. This proves the first assertion.
The same argument in successive fixed windows, or the deterministic
downward rule in §1, bounds the mean time to exit any interval
of width at most $2R$ with no exceptional interior point.
Here a downward rule may exit the upper side first if a force
intervenes. Either exit suffices for the time bound.

At the exceptional center wait until mixed, reached within
$v(h)+C_0$ dates with probability at least $1/2$. Apply the
15-bit strategy to reach $h-2$. From there use the deterministic
rule to reach $h-R$. Even if the single force occurs in this
last part, the gap cannot return to h. In this range $v(g)\le
2+\log_2 R$. These instructions after the wait fit into a fixed
$C_1$ dates independent of P. Ensure $D>C_1$. The chance to
follow the instructions on every free bit is at least $q^{C_1}$.
This gives $\delta=q^{C_1}/2$. If the attempt fails, wait
until exit or return to h and try again, using the preceding
regular-interval bound. The expected time per attempt is
$O_P(1+v(h))$ and the number of attempts has a geometric tail,
proving the last assertion as well.

Choose P large enough that
$$
  3^{-(P-1)}/\delta<1/2,\qquad
  \frac{\log(1/a)}R+\frac{\log(1/\delta)}{RP}<.005 .              \tag{3}
$$
This is possible since the first summand is below .001.
Fix the corresponding spacing threshold, allowing future
increases. All constants below are uniform for larger spacings.

Two consequences are useful.

**Visits near zero.** From any positive gap g, with arbitrary
weights, the probability to reach zero within $C(g+1)^2$ dates
is at least $c\exp(-.005g)$. From a noncenter first reach one
of the two surrounding centers in bounded time with probability
at least half. Then require successive downward exits using
the deadlines in assertions 1 and 2. Their total length is
$O((g+1)^2)$, and multiplying the conditional bounds gives
the probability by (3).

**A potential for favorable motion.** There is a nonnegative
potential of size $O(g+1)$ up to the first tie, zero at that
tie. Its change at one physical step is at most $C\log(2+g)$
in magnitude, and its conditional expected decrease is at least
one under favorable choices, including whatever force the
adversary makes.

Here are details of the construction. Put $p_j=3/4$ at regular
centers and $p_j=\delta$ at exceptional ones. Write
$r_j=(1-p_j)/p_j$ and let $W_j=C_P(1+v(jR))$ majorize the
expected exit times in assertion 3. Define
$$
 s_j=\sum_{k\ge j}\left(\prod_{i=j}^{k-1}r_i\right)W_k/p_k,\qquad
 V_j=\sum_{i=1}^j s_i,\qquad V_0=0 .
$$
By (3) the products decay geometrically. Thus
$s_j\ll\log(2+j)$ and $V_j\ll j$. For the latter use
$\sum_{k=1}^j v_2(k)\le j$ and sum the geometrically weighted
terms past j. The identity
$p_j s_j-(1-p_j)s_{j+1}=W_j$ shows that the expected exit
potential plus the elapsed time is at most $V_j$.

On arriving at center j use $V_j$. During the passage to a
neighbor use the supremum, over all allowed favorable
continuations and adversary strategies, of expected remaining
passage time plus the exit potential. Retain the current
passage boundaries and remaining time until another force is
allowed as part of the state. This value lies between $V_{j-1}$
and $V_{j+1}+W_j$. It has the asserted one-step decrease by
conditioning on the next bit and using near-optimal
continuations on either branch. The same holds on leaving
the starting center by the expected exit estimate, and on
returning to that center during the passage one continues
the passage without restarting. For an initial noncenter use
the same supremum until first reaching a neighboring center,
with the bounded expected time already proved. These bounds
also give the asserted one-step oscillation, including at
passage boundaries. In particular the expected time to a first
tie under favorable choices is $O(g+1)$ by truncation.

## 3. A uniform occupation bound for one pair

Write g for the **absolute** grade gap and
$Z=\sqrt{|d_1|}+\sqrt{|d_2|}$ for the offsets in (1).
Before merger, under any allowed weights, put
$$
 S=\mathbb E\sum_t .99^{g_t},\qquad
 L=\mathbb E\#\{t:g_t=0\}.
$$
For the moment truncate both counts at an arbitrary common
deadline. The visits estimate gives $S\ll 1+L$.
Indeed, for each positive g, every visit except possibly
in the last $C(g+1)^2$ dates gives a conditional chance at
least $ce^{-.005g}$ of a tie in that many dates. Each tie
can be charged at most $C(g+1)^2$ times, counting the merger
itself once more if needed. Multiply by $.99^g$ and sum.

We also have
$$
   \mathbb E\sum_t .99^{g_t}Z_t
                \ll .99^{g_0}Z_0+S .                            \tag{4}
$$
At a free bit the conditional multiplier of each square root
in (1) is at most $\chi=q/\sqrt2+p\sqrt{3/2}<.967$, with
additive cost at most one. A force gives multiplier at most
$\sqrt{3/2}$. The weight changes by a factor at most $1/.99$.
Over 128 dates with at most one force the product of these
multiplier bounds is strictly below one. This argument permits
adaptive forcing. For clarity, in a block of fixed length,
divide the quantity by the running product of the predictable
multiplier bounds, using zero after merger. Conditional
expectations telescope with additive terms bounded by a
constant times the corresponding weights. Multiply back using
the deterministic product bound for a complete block. This
gives geometric contraction at block endpoints, and bounding
the intermediate dates by the same calculation gives (4).

If $g_t=0$ and $Z_t\le J$, then $|B|\le J^2$. Such a tie has
a uniformly positive conditional probability of merger in
bounded time, provided D is large enough in terms of J.
For each of the finitely many integral differences choose a
finite merging continuation by the two-arm input of BLOCK §3.
Should a bit be forced on that continuation, choose a new
finite merging continuation from the resulting state by the
same input. There are only finitely many alternatives by (2)
and reorientation. Take D greater than the maximum total length,
so there is at most one force during this plan. Every free
decision has probability at least q. Counting preceding dates
of the one merger and allowing the short final boundary gives
an $O_J(1)$ bound on the expected number of these ties.
The other ties are bounded by (4) divided by J. Thus
$$
        L\le C_J+C(.99^{g_0} Z_0+S)/J.
$$
Choose J large enough to absorb the S term using $S\ll1+L$,
then increase D as just specified. Removing the truncation gives
$$
          S+L\ll 1+.99^{g_0} Z_0 .                              \tag{5}
$$

If we always choose favorably up to each tie, for whichever
arm currently has lower grade, the expected time to merge
is $O(g_0+1+.99^{g_0}Z_0)$. In fact the first tie takes
$O(g_0+1)$ in expectation. Every later excursion from a tie
starts at gap one and lasts a bounded expected time. Use
(5) to sum these costs.

## 4. Compressing the list

We may assume H is sufficiently large. Give all free choices
equal weights for now. Retain one copy of each distinct formula
at each grade. Write $n_t$ for the list size and $M_t$ for
the sum of $\sqrt{|d|}$ over the list. As in BLOCK, for any
fixed small $\epsilon>0$,
$$
             n_t\le\epsilon M_t+C_\epsilon(H+t+1).
$$
Indeed at each grade the offsets differ by integers.
By (1) the expected next sum is at most $\chi M_t+n_t$
at free steps and $\sqrt{3/2}M_t+n_t$ at forces.
Use the 128-step calculation of §3 with multipliers
$\chi+\epsilon,\sqrt{3/2}+\epsilon$, taking $\epsilon$
small enough. Since $M_r\le 2^{O(H)}$, for a sufficiently
large fixed $K_0$ we obtain
$$
         \mathbb E(M_t+n_t)=O(H)\qquad
                (K_0H\le t\le(K_0+1)H).                          \tag{6}
$$
Also, with probability tending to one all grades are at least
H at time $K_0H$. For each original arm the free parities
are conditionally fair. The number of free bits is at least
$(K_0-1)H/2-O(1)$, so a binomial bound and union over at most
$(H+1)(2^{H+1}+1)$ arms suffice, increasing $K_0$.

For an integer $l\ge1$, consider a pair with $g\le l$ and
$Z\le 2l$. Under the same adversary but favorable free weights
for that pair, the end of §3 gives probability at least $1/2$
of merger within $Cl$ steps for a fixed C. Thus under fair
free bits its conditional probability of merger is at least
$2^{-Cl-1}$, by comparing branch weights on the same finite
tree. No common favorable rule is needed for different pairs.

Take $l=\lfloor c\log H\rfloor$ with c small so this last
lower bound is at least $H^{-1/2}$. During the window (6) use
successive batches of $Cl$ steps. At a batch start order by
grade and pair consecutive entries disjointly. At most $O(H/l)$
pairs have gap above l, by the total span. At most $M_t/l$
pairs have $Z>2l$. Each merging pair reduces the list by at
least one, counting disjoint pairs even if several pairs
merge to the same formula. Thus
$$
 \mathbb E n_{t+Cl}\le
      (1-H^{-1/2}/2)\mathbb E n_t + O(H^{1/2}/l).
$$
Iteration over $\lfloor H/(Cl)\rfloor$ batches gives
$\mathbb E n_{(K_0+1)H}=O(H/\log H)$ by monotonicity.
By (6) and Markov's inequality, with probability at least
half we may now work from a prefix of length $b=(K_0+1)H$
on which
$$
      \min k\ge H,\qquad n_b\ll H/\log H,\qquad M_b\ll H.         \tag{7}
$$

## 5. Finishing all arms together

On such a prefix $x=a+2^b z$ introduce the auxiliary reference
$$
 Y=3^{k_*}z+\lfloor 3^{k_*}a/2^b\rfloor,\qquad k_*=\min k-H .
$$
Its offset has magnitude at most one. The initial signed gaps
$G=k-k_*$ of retained arms relative to it are between H and
$O(H)$. Continue using (1) on the reference.

On free bits give the reference odd parity weight p, except
when **some** arm has negative signed gap. On such dates instead
give reference even parity weight p. Call every date with
a negative gap somewhere an interruption, whether the bit
is forced or free. This rule is favorable for each negative
arm as long as it is negative. Every negative excursion begins
at $-1$ after a count tie, so its expected duration is bounded
conditionally by §2. By (5) and (7), the expected total number
of interruptions plus the expected total number of unmerged
tie dates over the list is
$$
                O\big(n_b+.99^H(M_b+n_b)\big)
                             =O(H/\log H).                       \tag{8}
$$

Take a further $N=K_1H$ steps with $K_1$ fixed large.
For each retained arm use the favorable potential of §2
during each positive excursion from the reference, setting
it to zero whenever $G\le0$ and after merger. At positive
gap outside interruptions its expected decrease is at least
one. On interruption and tie dates the increase is at most
$C\log(2+H+N)$ even deterministically. All single-step
changes are bounded by this quantity. The initial potential
is $O(H)$. By Azuma on the centered changes, except with
probability $O(H)\exp(-c N/\log^2(2+H+N))$ simultaneously
for all arms, the number of noninterrupted positive dates
of any arm is at most
$$
          C H+C\log(2+H+N)\,J_*+N/4,
$$
where $J_*$ counts interruptions and all unmerged ties over
the list. By (8), with probability at least $3/4$ we have
$J_*\le C' H/\log H$. Choose $K_1$ sufficiently large.
An arm still unmerged at N would require N dates in the
displayed count plus $J_*$, impossible on the joint good
event. This proves positive probability of complete merger
against every adaptive adversary. Increasing the absolute
time constant covers bounded H by embedding smaller lists
in one sufficiently large list.

For the online statement the game is finite and merger persists.
If the free player had no winning strategy, backward induction
would give the adversary a deterministic strategy for failure
against every sequence of free choices, contradicting the
positive probability just proved. Equivalently one may search
the finite game tree. The result makes no efficiency claim
about this search.

## 6. An obstruction at spacing six

For the two arms $x,3x$, the only possible final move from
distinct labels to equality is $(g,B)=(1,1)$ with X odd,
by (2). At a tie with $B\ne0$ equal parities cannot produce
equality, and mixed parities give different grades.
Whenever $(1,1)$ is reached, force X even, sending the pair
to $(2,2)$. A return to $(1,1)$ takes at least five more
steps. Indeed the first step from $(2,2)$ gives
$(2,1)$ or $(2,-1)$, and the second gives one of
$(3,2),(1,-1),(3,-1),(1,-2)$. The only predecessors
of $(1,1)$ are $(1,2)$ and $(2,5)$, and none of these
second-step states has either as a child. At zero gap this
predecessor check uses the mixed options
$(1,(3B+1)/2)$ and $(1,(1-3B)/2)$ after reorientation.
Thus consecutive forces in this strategy are at least six
dates apart, and merger never occurs.
