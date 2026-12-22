# The normalization is exactly one

**PROPOSED.** We evaluate $\mathcal B$ in [Marks (4)](MARKS.md).
What matters here is the starting date of a maximizing word. Even
if different words maximize, that date is unique.

## 1. A shift-invariant measure

Use doubly infinite tapes indexed by $\mathbb Z$. At date zero put
$S_0=0$, with $S_{i+1}-S_i=e_i-p$ at every date. Give the past
the measure $\nu$ of [Walk](WALK.md). Independently give the future
the measure $\nu^{\rm f}$ constructed in exactly the same way using
the negative of the forward score for the ceiling. In particular
on paths with $S_i\ge-g$ for $i\ge0$ its prefix weights are
$$
    P(w)\,\mathbf1_{\{\min_{0\le i\le |w|} S_i\ge-g\}}\,
                                    \bar U^-(g+\sigma(w)).
$$
At integer $g\ge0$ these are exactly the forward weights of Marks §2,
because $g+S_i$ cannot be zero at positive dates and cannot equal
a nonempty negative record loss because such an equality would require
$p(i+j)$ integral for some record length $j$.
At $g=0$ the restricted future is the probability $\mathcal Q$.

The product $\mathcal N=\nu\otimes\nu^{\rm f}$ is sigma-finite.
It is invariant under moving the cut one letter in either direction.
Indeed each unrestricted half splits off its first letter next to
the cut at cost $P(e)$ times the same half-measure. Thus specifying
the older past, crossing letter and remaining future gives identical
product measures at both cuts. This is invariance of measures on
tapes, with heights recentered at the cut each time.

By Walk (6), $S_i\to+\infty$ as $i\to\pm\infty$ almost everywhere.
There is a unique global minimizing date $r$ by irrationality.
The section $r=0$ has mass one, with law $\eta\otimes\mathcal Q$,
because the past has all suffix scores nonpositive and the future
all prefix scores nonnegative. The translates of this section partition
a full-measure set.

## 2. An eventual winning date

Let $M_i$ and $I_i$ be the maximum eligible score and winning length
at the ternary point $Z_i$ of the past up to $i$. They are finite at
every date almost everywhere by [Matching §1](MATCH.md) and shift
invariance. The sequence
$$
                         \Delta_i=M_i-S_i
$$
is nondecreasing, since any eligible word extends by the actual
letter. We claim it is eventually constant as $i\to+\infty$.

It suffices to work on $r=0$. Count strict marks of Marks §1 using
$g=0$ and $H_i=S_i$, allowing **any** $M_0$ on this section. The
older ceiling is $C\le0$, which is all the probability bound needs.
For $t\ge0$ the mass of a strict mark at $t$ of length $j$ is at most
$$
                   C_1 L_t \exp(-c_1 j^{1/4}).
$$
Condition on the prefix to $t$ and the past. Use Walk (1) up to its
height $h$, Marks (2) next and the harmonic weight $O(1+h+j)$ at
the end, summing $h$ against the exponential. For $t=-d<0$ and
$t+j>0$, split off $d$ older symbols as in Marks §2. At height
$h=-\sigma(u_d)\ge0$ the remaining older mass is at most
$\bar U^+(h)$. Apply Marks (2) to the $j$ fresh product letters,
paying $O(1+h+j)$ at the end. Summing over the unit grid costs
$O(\exp(-c_2 j^{1/4}))$ for each $1\le d<j$. Both series are
summable. There are almost surely only finitely many strict marks
ending after zero.

If $\Delta_i>\Delta_0=M_0\ge0$ at $i>0$, take a winning word and
cut it at first fusion with the actual block of the same length.
The cut date $l$ cannot be at or before zero, since extending
the winning prefix by the actual letters to zero would give score
$\Delta_i>M_0$ there. Hence a strict mark ends at $l>0$, and
$\Delta_l=\Delta_i$ by the prefix score and monotonicity. Thus every
strict increase above $\Delta_0$ is accounted for by the finite
list of marks. This proves stabilization.

After stabilization every winning word extends to a winning word
at the next date. All winners at that next date have the same length.
Therefore
$$
                        t_* = i-I_i
$$
is eventually constant, a finite integer. Like $r$, this date shifts
by minus one when the cut moves forward one step. In particular
the section $t_*=0$ also has mass one. Explicitly, shift each piece
of its partition by $r=k$ to the section $r=0,t_*=-k$ and sum over
$k\in\mathbb Z$. This calculation uses only countable additivity
and the shift invariance above.

## 3. Identify the section counted by the initial tests

For fixed $g$ the measure in Marks §2 is exactly $\mathcal N$
restricted to
$$
           M_0\le g,\qquad \min_{i\ge0} S_i\ge-g.
$$
The sum there retains the integer label $g$. The indicators $D_L$
converge to the event that an equal mark occurs and no strict mark
ends at any nonnegative date. Their integrals converge to the
integral of this indicator by the summable variation in Marks (3).

On this event the winning score at every sufficiently late date $i$
is $g+S_i$ and a word of length $i$ attains it, by the first-fusion
criterion of Marks §1. Hence $t_*=0$. Conversely if $t_*=0$, at
large $i$ the winner has length $i$. Thus $g=\Delta_i$ is an integer
and $g\ge M_0\ge0$. At every earlier date $l$, $0\le M_l\le g+S_l$.
So the measure restrictions hold, no strict mark is possible and
cutting any sufficiently late winner at fusion gives an equal mark.
Only this one $g$ can work.

Consequently the sum over $g$ counts the section $t_*=0$ exactly once.
We obtain
$$
                       \boxed{\mathcal B=1}.
$$
The section argument neither samples Haar measure at an endpoint of
$\nu$ nor equates an infinite tape with an ordinary integer.
