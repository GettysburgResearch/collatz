# Causal prediction on intervals with very few jumps

**Proposed written estimate.** We use the prediction argument in
[PR 231, Cuts §1][cuts], with its rational Subspace Theorem input.
Here the number of jumps on a piece can be much larger than a
constant times the logarithm of its length. The price is side
information, bounded using the entropies of nested interval
partitions. [Flood](FLOOD.md) gives an application to an inverse
tree. All logarithms and entropies are in bits.

## 1. Setup and result

Use fixed $M=2^b$ and a fixed finite clock alphabet. Write $Q_t=3^{k_t}$
with $0\le k_t\le b$. Let $\pi$ be a positive reference law with
$\bar d=\mathbb E_\pi\log(M/Q_t)>0$. We use
$$
 Q_{t_i}x_{i+1}=M x_i+a_i,\qquad -1/2<x_i\le1/2,\qquad
                     a_i\in\mathbb Z .
$$
The label alphabet is finite. A jump means $a_i\ne0$. Use finite
laws of paths and clocks on $0\le i<n$, with an initial phase known
at the start of the decoding. Put $D$ equal to the divergence of the
clock law from $\pi^n$.

Let Z give disjoint intervals P of lengths L, and for each P specify
whether at least its last $\lceil L^{3/4}\rceil$ labels are known to
be zero. In the other case allow a last portion to be omitted in
the conclusion. On an interval with m jumps write
$$
      C(P)=\sum_{j\in P:\ a_j\ne0}\big(1+\log(2+h_j)\big),
$$
where $h_j$ counts the zeros following that jump in the original
path, up to the next jump or the end. We need not reset this count
at the ends of the intervals.

Consider a sequence of these laws and numbers $B\to\infty$, with
$$
 \begin{gathered}
 D=O(B),\quad H(Z)=o(B),\quad
 \mathbb E\sum_P C(P)=O(B),\quad
 \mathbb E\sum_P\log(2+L)=o(B),\\
 \min_P L\longrightarrow\infty,\qquad
            \max_P \frac{\log(1+m)}{\log L}\longrightarrow0.      \tag{1}
 \end{gathered}
$$
The last two limits are uniform on the support. An empty list is
permitted. There are additional data of entropy $o(B)$ such that on
each listed interval the labels, except possibly its final
$\lceil L^{3/4}\rceil$ dates in the omission case, are determined by
the data, the clock and label pasts, and the current clock.
The earlier history gives the entering phase. We use the word
causal for this order of prediction. The result does not state
that the whole strings have small entropy given just the clocks.

The following fixed-parameter form will be useful. In place of
the last limit in (1) allow $\log(1+m)\le\beta\log L$.
For any $\epsilon>0$ one obtains the same prediction with
conditional entropy cost given Z at most
$$
 \epsilon\left(D+H(Z)+\mathbb E\sum_P C(P)\right)
   +C_\epsilon\beta\,\mathbb E\sum_P C(P)
   +O_\epsilon\left(\mathbb E\sum_P\log(2+L)\right).              \tag{2}
$$
Here L must be sufficiently large depending on $\epsilon$.
All constants may also depend on the fixed clock model. This
implies the first version by taking parameters slowly enough.

## 2. Recovering a block from the next strip

Fix a large positive integer R. At scale r, let I consist of at
most r consecutive dates and let J consist of the next $Rr$ dates.
Say their clock test passes if
$$
                      Q_{I\cup J}<M^{Rr},
$$
with subscripts on Q denoting products. Under reference clocks
the failure probability is $O(2^{-cRr})$, where $c>0$ is independent
of sufficiently large R. This follows from bounded increments
with mean drift $\bar d$.

Give the list of all jump positions and labels in J. For every such
position give the cumulative grade from the start of I up to
**but excluding** that position. If the test passes, this information
predicts all labels on I causally. To prove this, take two matching
sets of data with a common past through the clock of the first
disagreement i in I. Renumber from i, and let
$$
 P_u=\prod_{l<u}Q_{t_l},\qquad
 A_u=P_u x_u-P'_u x'_u .
$$
The differences obey
$$
 A_0=0,\qquad A_{u+1}=M A_u+P_u a_u-P'_u a'_u.
$$
Thus $A_1$ is a nonzero integer of magnitude strictly less than
$Q_{t_0}=Q_{t'_0}$, by centering and the common clock. All later
differences are integers nonzero modulo $Q_{t_0}$. During J the
two additive terms cancel, since the supplied grades agree after
subtracting the common prefix before i. At the end the difference
has magnitude at least $M^{Rr}$. This contradicts centering and
the product test on both paths.

The data for this method cost
$$
                    O_R(1+\log r+C(J)).                          \tag{3}
$$
Indeed give the jump count, first offset and first cumulative grade
in $O_R(1+\log r)$ bits. Then give each nonzero label at fixed
cost, and between successive jumps give the distance and grade
increment using $O_b(1+\log(1+\text{distance}))$ bits. One can
use self-delimiting integer codes throughout. Giving I itself
without prediction costs $O(1+\log r+C(I))$ by the same argument.
The constants on $C(I)$ and $C(J)$ can be taken independent of R.

## 3. Blocks needing no data

Fix any $T>0$. If there are at most $T\log r$ jumps in
$I\cup J$ and the clocks there are regular at r as in Cuts §1,
then all labels on I are determined causally within this class
for all sufficiently large r. We specify the small change to
that argument. Require on every subinterval of length
$l\ge r^{1/4}$ that the grade sum differ from $l\mathbb E_\pi k_t$
by at most $lr^{-1/20}$. Failure under reference clocks has
probability $O_R(\exp(-c r^{1/8}))$ by bounded-increment tails
and a union bound.

In the disagreement argument of Cuts §1 the final run of at
least r zeros guarantees that at a disagreement there remain
at least r dates to compare. This is already so for any
disagreement in I because of J. More explicitly, use the
recurrence for $A_u$ in §2. It remains nonzero modulo the
first Q, and for $r^{1/4}\le u\le r$ its absolute value is
at most $2^{(d+o(1))u}$ with $d=\mathbb E_\pi\log Q_t<\log M$.
There are only $2T\log r$ indices with a nonzero increment of
either path. Take disjoint annuli $[L^s,L^{s+1})$ in
$[\sqrt r,r]$, for a fixed integer $L>1$ satisfying
$(1-1/L)\log M>d$. One annulus has boundedly many increments.
These are exactly the data used in the remaining expansion,
grouping and Subspace Theorem contradiction of Cuts §1. That
argument does not require the increments inside these annuli
to vanish identically. If the mean grade is zero all Q equal
one, and a common phase and clock already force a unique label.

A block covered by this rule needs no information, including
no list of jump positions. The locations of the exceptions to
the rule will be encoded in the next section.

## 4. Paying for a list of exceptions

On each P choose a grid of intervals of length r, with
$L^{1/4}\le r\le L^{1/2}$ dyadic, and an integral shift.
Intersect the intervals with P, permitting a partial first
block. Use I only where J fits inside P. The unused dates are
a terminal portion of at most $(R+1)r$ dates. For large L this
is within the allowance in §1. If the last portion is known
zero no data are needed for its prediction. Choices of r and
shift, even depending on the entire realization, cost
$O(\log(2+L))$ bits.

Use §3 by default. Give the list of exception blocks, their
indices and the choice of method on each at cost
$$
 O\left(\log(2+L)+\#\{\text{exceptions}\}\log(2+r)\right).
$$
Indeed give the count, then list indices in a grid with at
most $L+2$ cells, and use $\log L\le4\log r$. The four cases
are as follows.

* A block is light if $I\cup J$ has at most $T\log r$ jumps.
  On light blocks failing regularity give all the labels in I,
  coding positions. The cost including its index is
  $O_{R,T}(\log^2(2+r))$ per such block.
* All other light blocks use the default.
* On nonlight blocks failing the product test give all the
  labels in I by listing the positions and nonzero labels.
* On the remaining nonlight blocks choose the cheaper of
  the I and J methods of §2. Besides
  $O_b(\min(C(I),C(J)))$ the cost including the index is
  $O_R(\log(2+r))$ per block.

For fixed r on each P the enlarged blocks $I\cup J$ overlap
at most $R+1$ times. Thus the last logarithmic overhead is at
most $O_R(T^{-1}\sum_P C(P))$ deterministically.

We may suppose $\beta\le1/64$ in proving (2). For larger
$\beta$ the conclusion follows by giving all labels using the
code in §2 for whole pieces and increasing $C_\epsilon$.
Consequently even the full nonlight failure list **in one
block**, with its index, costs at most
$$
     O_b((1+L^{1/64})\log(2+L))=o(r^{1/8}).
$$
The light failure costs are also $o(r^{1/8})$ at fixed T.
On any fixed choice of positions and grids use these
deterministic cost bounds on the clock failures alone.
Under product clocks, for each fixed $A>0$ the exponential
moment at base two and parameter A of one such cost is
$1+O_{R,T,A}(\exp(-c r^{1/8}))$. Use the probability estimates
of §§2–3. Color the starting blocks cyclically in $R+2$
colors within each P. Enlarged blocks of the same color
are disjoint across the whole list. Hölder with $R+2$
factors, using the same moment estimate at parameter
$A(R+2)$, gives a log moment at most $O_{R,T,A}(\#\{P\})$.
Indeed there are at most $L+2$ starting blocks per piece,
and $r\ge L^{1/4}$.

Condition on Z and the grid choices under the actual law.
The mean clock divergence after conditioning is at most D
plus the entropy supplied, by the chain rule. The entropy
variational inequality applied to this moment shows that
the two failure charges in expectation sum to at most
$$
 \frac{D+H(Z)}A+O_{R,T,A}\left(\mathbb E\sum_P\log(2+L)\right).
$$
This accounts for path-dependent choices of the positions
and the grid. We can take R fixed sufficiently large for the
clock test, then T and A arbitrarily large.

## 5. A dyadic bound on the minimum

We give the deterministic choice of grids to complete the
proof. Place a measure of mass $C=C(P)$ on P with the
displayed weights of §1 on the m jump sites. If $C=0$ there
is nothing to bound. Put $\mu=C(\cdot)/C$. Shift all dyadic
partitions by the same random integral shift, uniform modulo
a power of two containing the largest partition size used.
Write $\mathcal G_j$ for the partition of the integer line
at length $2^j$. In entropy calculations take the intersections
with P.

Fix an integer $s$ with $2^s>R$. For $r=2^j$ call the last
R children in each parent of length $2^{j+s}$ boundary
children. Their expected $\mu$-mass over the shift is
$R/2^s$. Every other child I used in §4 has J inside its
parent. For that child the minimum of $\mu(I),\mu(J)$ is
at most the smaller of its own mass and the mass of the
other children. Consequently
$$
 \sum_{I\ \mathrm{used}}\min(\mu(I),\mu(J))
 \le \mu(\mathrm{boundary\ children})+
       2\big[H_\mu(\mathcal G_j)-H_\mu(\mathcal G_{j+s})\big].
                                                                    \tag{4}
$$
Indeed, within a parent of positive mass use its conditional
child probabilities. The sum of the smaller of each probability
and its complement is at most twice one minus twice their
maximum, bounded by twice the child entropy. The formula
uses only the support of the measure inside P, so a partial
first block causes no difficulty.

For each shift the sum of these entropy differences over
the indicated j is at most $s\log m$, by telescoping and
the m-point support. There are at least $(\log L)/5$ choices
for large L. Averaging over the shifts and the scales, a
choice is therefore available with
$$
       \sum_I\min(C(I),C(J))
           \le \big(R\,2^{-s}+10s\beta\big)C(P).
$$
One may fix the first pair satisfying the bound in a specified ordering.
First choose s sufficiently large, then combine this deterministic
estimate with §4 and the expected-length bound for entropy.
This proves (2) and hence the assertion in §1.

The support-size calculation is important. At positive
$\log m/\log L$ the second term in this estimate need not be
small. Neither the calculation nor the prediction theorem here
rules out a path with a small *ordinary* density of jumps but
a large entropy of their locations across scales.

[cuts]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
