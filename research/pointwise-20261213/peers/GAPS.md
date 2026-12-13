# Unbounded gaps between disturbances at the all-odd word

**PROPOSED.** Use the shortcut $T$ and chronological input bits from
[DISJOINT.md](DISJOINT.md). Here the repeated letter is $1$, not the
negative-five cycle. No lower bound on the length of a gap is needed.
The first claim needs just two integer identities. The second adds an
exhaustive finite control.

Let the allowed blocks be $A=1$ and the following two words.

| Original block | Companion block |
|---|---|
| `1111110110101101010101011010101110` | `0111111111100111011101010110100010` |
| `111111011010110101010101101010110110` | `011111111110011101110101010110001010` |

1. Every ordinary positive $x$ whose entire parity sequence is an
   arbitrary concatenation of the allowed blocks has the smaller
   positive companion
   $$ y=49(x+1)/64-1. $$
   Both orbits escape and are disjoint. In particular the least
   divergent or least failing start is excluded, with no additional
   residue condition. The number of successive copies of $A$ may vary
   without bound.
2. Yet for **every finite** nonempty concatenation, among the ordinary
   starts realizing those bits with the next bit odd, the fraction
   with no smaller visitor through that endpoint is at least
   $0.996-O(X^{-1/200})$ in $[X,2X)$ conditioned on
   $x\equiv1\pmod{3^K}$. This is uniform for $K\ge256$ and
   $2^{S+1}3^K\le X^{1/32}$, where $S$ is the length in shortcuts.
   The visitor may take arbitrarily many steps.

## Affine identity at minus one

For any bit word $w$ of length $s$ with $p$ ones, write
$$
 T_w(z)+1=\frac{3^p(z+1)+E(w)}{2^s}.
$$
Appending a one triples $E$, and appending a zero adds $2^s$.
Each row above preserves length and weight. The respective defect
pairs are $(78564497984,60150943769)$ and
$(282938134208,216624509003)$. In both cases the second is $49/64$
times the first. The same holds on $A$ with zero defect.

At every boundary the next six bits are ones, forcing $64\mid z+1$
by the parity-class fact in DISJOINT.md. Thus the formula for the
companion is positive and integral, and remains so at the next
boundary by the defect identity. This also makes the companion word
legal, since a formal affine endpoint is integral only on its actual
parity class. All block gains are strictly above one, so both
trajectories escape. If they met, the limiting ratio $49/64$ at
aligned boundaries would be a product of integer powers of two and
three, by the fixed-shift argument in DISJOINT.md. This is impossible.

## Finite protection despite the disjoint descent

Use the argument of [README.md](README.md) with the following modified
cone. At a boundary, write $z$ for the original odd state. The rival
state after reversing the same number of odd steps from the common
endpoint has the form $2^h z+c$, with $h$ the excess division count.
Require
$$
 h\ge0,\qquad 0\le c\le16(2^h-1),\qquad
 c=1\ \text{if } h=1,2.
$$
At $h>0$ the offset is odd. Start at $(h,c)=(0,0)$.
We check that reversing any of the three blocks preserves the cone,
and that stopping partway through the reversal gives no smaller start.

For the original exponent $a$ and a legal rival exponent $b\ge1$ the
new exponent difference and offset are
$$
 d=h+b-a,\qquad c'=(2^b c+2^d-1)/3.
$$
For block $A$ we have $a=1$, $d\ge h$. Nonnegativity follows,
and the upper bound follows from
$15\cdot2^d+16\cdot2^b\ge47$.
At $d=0,1,2$ the integral possibilities give $c'=0,1,1$ respectively,
by checking $0\le h\le d$.

For the other blocks use [check_gaps.py](check_gaps.py). Here is the
coverage argument for the unbounded exponent choices. If $j$ original
odd steps remain, with total shortcut cost $s_j$, set
$$
 R_j=3+s_j-j.
$$
Once $h>R_j$, every later difference is at least four, since each
remaining step costs at most $a-1$ in difference. Nonnegative offsets
then remain nonnegative. For the final upper bound, an inequality
$c\le Q2^h-1$ propagates with $Q'=(2^a Q+1)/3$ by $2^b\ge2$.
Beginning with $Q=16$, the script verifies exactly that the final
$Q_*$ satisfies $(16-Q_*)2^4\ge15$. This gives the required upper
bound whenever the final difference is at least four. The same
argument applies to a path first crossing the cutoff, even if earlier
differences were negative.

Below the cutoff the exhaustive traversal represents the rival state
as $(2^{h_+}z+v)/2^{h_-}$, where $h_+=\max(h,0)$,
$h_-=\max(-h,0)$ and $v=2^{h_-}c$ is integral. The transition is
$$
 3v'=2^{b+d_- -h_-}v+2^{d_+}-2^{d_-}.
$$
Reject only nonintegral $v'$. The choices remaining below the next
cutoff are exactly $1\le b\le R_j-h+1$. The script verifies $v\ge0$
and $2^h3^j\ge2^{s_j}$ at every visited state, plus the cone at the
end. These inequalities also hold above the cutoff, using the checked
nonnegative prefix drift. Thus a partial reversal always reaches at
least the original block input, which is at least the original start.
The checks visit 1,532,435 and 3,084,940 states respectively. This is
a bounded certificate for all concatenations by induction.

Finally use the integer count in README.md with $R=1$ and the new
cone. A strict gain hit would have an odd seed $j<17$. At $h=0,1,2$
it would require $j<2$ and impossible gain from one. At $h\ge3$ it
would require gain above eight, excluded by checking the seeds below
17 through their first visit to one. Thereafter gains only decrease.
The first-crossing and late-arrival counts are unchanged. The
regrouped tail beyond 50000 is at most
$4\cdot17^2/(3\cdot100000)$, and the small-seed contribution at
$K\ge256$ is at most $(8/3)(3/4)^{2(K-120)}$ by
[check_peers.py](check_peers.py). Their sum is below $0.004$.

**Open.** This gives a positive pointwise implication on one infinite
language where even the entire inverse tree can miss cheaper sources
through long finite prefixes. It does not show that an ordinary start
realizes the infinite language, or force a least counterexample to
follow it.
