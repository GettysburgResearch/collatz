# Sharp synchronization scale for growing blocks

**Proposed written theorem.** For Haar \(x\in\mathbb Z_2\), let
\(T_D\) be the first time when all of
\(x,x+1,\ldots,x+D-1\) under the shortcut map have the same
state and have taken the same number of odd steps. For all
\(D\ge2,\ t\ge0\),
\[
 \boxed{\displaystyle
   \Pr(T_D>t)\asymp
           \min\left(1,\frac{\log D}{\sqrt{t+1}}\right).}         \tag{1}
\]
Both constants are absolute. In particular any median is of
order \((\log D)^2\). For \(0<p<1/2\) the p-th moment is of
order \((\log D)^{2p}\), with constants depending only on p.
For \(p\ge1/2\) it is infinite. The fixed-family tail capacity,
when defined by the limit of \(\sqrt t\Pr(T_D>t)\), is of order
\(\log D\). See [RANGE](RANGE.md) for the leading comparison with a finite count range.

This matches the two scales in
[Weaver, paper 13, Theorem 10](https://rstation.ai/problems/collatz/papers/13)
and sharpens the growing-family upper bound of
[Weaver, paper 124, Theorem 1](https://rstation.ai/problems/collatz/papers/124).
The scalar chain is due to Said Duran and the uniform pair bound
to Leen, *Exact rates in Collatz synchronization*
([DOI](https://doi.org/10.5281/zenodo.23268751)), stated as
(3) of paper 124. See also Leen,
[Late synchronization and the geometry of Collatz families](https://doi.org/10.5281/zenodo.23268753)
for the fixed-family limit. We use only the pair bound for (1)
and give a derivation in [PAIR](PAIR.md) for completeness.
We use no claim of independence between different pairs.

### The idea

After \(O(\log D)\) dates there are only \(O(\log D)\)
different surviving affine maps **in expectation**. Within
one odd count their offsets are separated by integers. A
fractional moment contracts except for a bounded cost per
map, and the same moment controls the number of maps outside
a fixed interval of offsets. Once this has been used, order
the **remaining maps by count**, regardless of their original
positions in the family. The gaps then telescope.

## 1. A packing estimate at each date

Use \(T(z)=(3^e z+e)/2,\ e=z\bmod2\). Write
\(q_i(j)\) for the odd count from \(x+i\) through j steps.
After reading the first j low bits of the common x, each
start has the representation
\[
          T^j(x+i)=3^{q_i(j)}2^{-j}x+B_i(j),\qquad B_i(0)=i.
\]
The offsets are **nonnegative real dyadic rationals** when
regarded at the real place. At fixed count any two differ
by an integer. Indeed substituting the same ordinary lift of
the j bits gives two integers with the same first term.
With every further bit the offset update is
\[
                    B'=(3^e B+e)/2 .                            \tag{2}
\]
All these assertions are statements about affine branches
on a cylinder. Conditional on the j revealed low bits, the
next e of **each** branch is fair since the unseen input has
odd coefficient \(3^q\) after dividing out \(2^j\). Equal pairs
\((q,B)\) stay equal. They correspond exactly to equal states
and counts, for any lift in that cylinder.

Count each distinct pair once. Put \(N_j\) for the number
of such pairs and \(S_j=\sum B^{1/2}\) over the pairs. If
\(\mathcal F_j\) is the revealed information, concavity or
subadditivity in (2) gives
\[
 \mathbb E[S_{j+1}\mid\mathcal F_j]\le \chi S_j+N_j,\qquad
       \chi=(2^{-1/2}+(3/2)^{1/2})/2<1 .                       \tag{3}
\]
New coincidences can only reduce the sum. At each of the
\(j+1\) counts at most \(L+1\) offsets lie in \([0,L]\) for
an integer L, by the integer spacing. The larger offsets
contribute at least \(\sqrt L\) apiece. Thus
\[
                      N_j\le (L+1)(j+1)+S_j/\sqrt L .           \tag{4}
\]
Fix L with \(\chi+1/\sqrt L=\chi'<1\). Iteration gives
\[
         \mathbb E[S_j+N_j]\ll j+1+(\chi')^j D^{3/2}             \tag{5}
\]
since \(S_0\le D^{3/2}\). In particular choose
\(J=\lceil C_0\log D\rceil\) with \(C_0\) a sufficiently large
absolute constant. At this date the expectation is \(O(\log D)\).

## 2. Ordering the remaining pairs

At date J, order the pairs by nondecreasing q, with any
fixed rule within a tie. For adjacent pairs \((q,B),(q',B')\)
the second state in terms of the first is
\[
              Y=3^k X+c,\qquad k=q'-q\ge0,\qquad
              c=B'-3^k B\in\mathbb Z.
\]
Integrality follows by substituting a common ordinary lift.
The first state X is conditional Haar by the odd-coefficient
argument. The initial counts differ by k. By the pair bound,
at s further dates this edge has not fused with probability
at most
\[
    \frac{C(1+k+(|c|/3^k)^{1/2})}{\sqrt{s+1}}
         \le\frac{C(1+k+\sqrt B+\sqrt{B'})}{\sqrt{s+1}}.
\]
Whatever the dependence, the number of distinct classes
after s more dates is at most one plus the number of these
edges still unfused. Each offset occurs at most twice in
the sum, and the sum of gaps is at most J. Taking expectations
and using (5) proves the stronger estimate
\[
             \mathbb E(N_{J+s}-1)
                            \ll\frac{\log D}{\sqrt{1+s}} .       \tag{6}
\]
For \(t\ge 2J\) this gives the upper bound of (1). Below \(2J\)
use probability at most one and enlarge the absolute constant.

## 3. A lower bound at every horizon

Let \(k=\lfloor\log_2 D\rfloor\). The first \(2^k\) members of
the block cover all input classes modulo \(2^k\), hence all
parity words of length k, by the triangular parity dictionary.
Select the all-even and all-odd words. The selection is known
from the first k bits of x. At date k their count gap equals k,
which in particular proves \(T_D>k\).

After that date the **signed** count difference stays put at
matches and moves by a fair unit step at mismatches. Whether a
mismatch occurs is known before each new input bit, since
flipping it flips both parities. Use an independent fair tape
at mismatch times, extending it if necessary. Thus survival of
a simple symmetric walk from k above zero for t steps implies
that the pair has not fused after t further dates. By reflection
the survival probability is
\(\Pr\{-k<S_t^{\rm rw}\le k\}\), where \(S_t^{\rm rw}\) is a
simple symmetric walk from zero. This is bounded below by
\(c\min(1,k/\sqrt{t+1})\) by the central binomial estimates,
including the parity lattice. This proves (1). For the median
lower bound the probability of hitting zero within
\(\lfloor k^2/4\rfloor\) steps is at most \(1/4\) by the
square maximal inequality. Integrating (1) gives the moments.

## 4. Ordinary starts and an adaptive choice

Every probability through t steps transfers exactly to an
ordinary block of \(2^t\) consecutive anchors. For a uniform
anchor in any interval of X consecutive positive integers,
the absolute error is at most \(2^t/X\), by splitting into
complete periods. For example, take
\(t=\lfloor(\log_2 X)/2\rfloor\). If
\(\log D=o(\sqrt{\log X})\), then all D trajectories have the
same state and count at date t with probability tending to one,
uniformly over translations. An arbitrary choice of one of these
D starts made **after seeing the entire anchor** then has the
same future as the first start, with the same error bound. This
improves the exponent \(1/8\) in the growing-block transport
of paper 124 to \(1/2\). The lower bound shows why this scale
arises even before any extra conditioning.

Conversely if \(D\ge2^{c\sqrt{\log X}}\) for fixed positive c,
then even at this date a positive fraction of anchors have at
least two classes. These statements concern ordinary trajectories
at specified clocks. They give no deterministic deadline for
the last unfused pair at a specified anchor.

### Lean checks

[Packing.lean](Packing.lean) checks the finite argument giving (4)
and the drift after substituting (4) into (3). It takes an arbitrary
finite set of pairs with the count bound, nonnegative offsets and
integral differences at each count. The two children are simultaneous
updates with opposite parities on each arm, including deduplication.
With \(L=10000\) the checked coefficient is \(98/100\). The
iteration, the probabilistic pair argument and the tail comparison
are written proofs.
