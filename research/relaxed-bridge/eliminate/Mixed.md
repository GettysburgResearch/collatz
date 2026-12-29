# No finite mixed progression table with one forward edit

**Explore · PROPOSED, elementary.** This strengthens
[the dyadic obstruction](Sharpness.md) to arbitrary integer moduli.
It uses the signed proof there, including its corrected weight, and
a second ordinary evaluation as in
[PR 146](https://github.com/GettysburgResearch/collatz/blob/90dc571ae9d40848b1b48d8cdbe63cf1f8df4d14/research/upper-bit-mergers/NEGATIVE_FIVE_CHECKPOINT.md).
No condition on the availability of a bounded stopping time for
ordinary trajectories is assumed.

Let $T$ be the ordinary shortcut. Set $N=n+1$ with $2^B\mid N$ and
$3^A\mid n$, $B\ge1$. Take $b\le B$ shortcuts at $n$. Allow one edit
$x\mapsto(27x+13)/2$ in place of an odd shortcut, counting three
multiplications there, or leave the entire path ordinary. Denote by
$a$ the resulting number of multiplications and by $Y$ the endpoint.

**Theorem.** Every positive $m<n$ with $T^L(m)=Y$ at any clock $L$
must use at least $a+A+1$ odd inputs. With an edit, even
$0<m\le 2n+1$ is impossible at cost $\le a+A$.

In particular, taking $n\equiv-1\bmod 2^{10}$ with $3^A\mid n$
for arbitrarily large $A$ gives an unbounded cost gap.
[Two edits](Two.md) at steps one and two on that class give an
ordinary meeting below $n$ at date ten with a two-step competitor.

## Proof

Use the signed calculation of [Sharpness](Sharpness.md). The output
is $Y=3^a N/2^b-c$. With an edit $c$ belongs to $\{5,7,10\}$,
while with no edit $a=b$ and $c=1$.

Let $p$ be the odd count of the competitor. If $p\le a$, the
edited case obeys (1) there with $d\le0$, hence
$m\ge5(8N/5-1)>2n+1$. Without an edit the same note gives $m\ge n$.

Suppose $p=a+d$ with $1\le d\le A$. Split the ordinary competitor
just after its $d$-th odd step. Write $z$ for this intermediate value,
$J$ for the prefix length and $H=L-J$ for the suffix length.
The suffix has exactly $a$ odd inputs, so we can undo it integrally
from both $Y$ and $-c$, just as in the signed calculation.
If $-M$ is its signed start, then

$$
                 z=2^h N-M,\qquad h=H-b.
$$

In the edited case equation (1) of that note applied to the suffix
with $d=0$ gives $2^h/M\ge 8/5$ and $M\ge5$, hence $h\ge3$.
Without an edit $H\ge b$ and $M\le2^h$ by the inverse branches
at $-1$. In either case $z_*=2^h-M$ is a nonnegative integer.

Now undo the prefix simultaneously from $z$ and $z_*$. Their
difference $2^h n$ is divisible by $3^d$, so the second inverse
is integral at every step. If $z_*=0$, even inverses preserve
zero and the first odd inverse is impossible. Since $d>0$ we
must have $z_*>0$. Every legal inverse at a positive integer
is positive, so the new starting point $m_*$ is at least 1.

The full inverse affine word evaluated formally at $-c$ has value
$-Q$, where $Q\ge1$, strictly greater than 1 in the edited case.
Indeed both inverse branches preserve $(-\infty,-1]$ and its
interior over the rationals. No integrality at this last evaluation
is needed. Affine subtraction gives

$$
        m=\alpha N-Q,\qquad m_*=\alpha-Q,\qquad
        \alpha=2^{J+h}/3^d.
$$

Thus $\alpha\ge2$, strictly in the edited case, and
$m=m_*+\alpha n$. This proves the theorem.

## Consequence for intervention budgets

Fix any two bounds, one on the forward halving count and one on
the ordinary competitor clock. A positive integer above any prescribed
cutoff can be chosen by the Chinese remainder theorem with $B$ at
least the first bound and $A$ at least the second. The theorem
rules out a smaller meeting with at most one edit. Prior to an edit
all the unedited departures are odd, so this rules out every
single violation during this initial run when both paths are compared
at shortcut boundaries. Raw meetings can be moved to a common
boundary by appending the next ordinary operations if needed.

Consequently even allowing arbitrary moduli and non-affine
selection cannot give a finite list of such word pairs covering
all starts. This establishes the optimality of two edits for bounded
forward and comparator clocks, with or without modular restrictions.
The result is silent about unbounded clocks and does not exclude
ordinary convergence.
