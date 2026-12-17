# Entropy of auxiliary trit lifts with prescribed intervals

**Proposed written estimate.** We use the sparse recovery theorem
[PR 231, Clocked][clocked], with its hypotheses from [Noise][noise].
The limiting arguments are modeled on [Pressure §§2–4][pressure].
There are two lift paths here. We sample time at jumps of the original
one even when bounding the entropy of the other. This distinction
allows the auxiliary entropy on an infinite tower to be zero without
asserting that the original labels have small entropy given only
the clocks.

## 1. Setup

Use base-two logarithms and entropies. Fix \(M=2^b\), a finite
clock alphabet with iid reference distribution \(\pi>0\), and a
power \(Q_t=3^{r_t}\), \(0\le r_t\le b\), for each letter.
Require
\[
               \bar d=\mathbb E_\pi\log(M/Q_t)>0 .
\]
For clocks \(t_0,\ldots,t_{n-1}\) abbreviate \(Q_i=Q_{t_i}\) when
indexed by date, \(Q_{[a,c)}=\prod_{a\le i<c}Q_i\) and
\(Q=Q_{[0,n)}\). Use the original paths
\[
   x_0=0,\qquad Q_i x_{i+1}=Mx_i+a_i,\qquad
         -1/2<x_i\le1/2,\qquad a_i\in\mathbb Z,\quad a_0\ne0 .
\]
Jumps are nonzero labels. Each item consists of one jump and
the h subsequent zero steps through the date before the next
jump or the horizon. Its length is \(1+h\).
Let J count jumps and \(B=\mathbb E J\). Consider arbitrary
joint laws of paths and clocks, along a sequence with
\[
 \log(n+1)=o(B),\quad
 K=\sum_{i<n}\mathbb E D(\mathcal L(t_i\mid t_{<i},a_{<i})\Vert\pi)
       =O(B),\quad
        \mathbb E\sum_{\rm items}\log(1+h)=O(B).                \tag{1}
\]
The last bound is available from [Gaps (3)][gaps] with its hypotheses.

We allow given clusters of consecutive whole items, disjoint
and of expected number \(o(B)\). Their positions are supplied.
Use the word free for all items outside these clusters. On free
items assume uniform integrability of log length, in the sense
\[
   \lim_{T\to\infty}\limsup_n B^{-1}\mathbb E
          \sum_{\rm free,\ h>T}\log(1+h)=0.                      \tag{2}
\]
For example, one can retain free items only below a sufficiently
slowly growing cutoff as in [Cuts (4)][cuts]. We assume that
the entropy of the supplied cluster positions is \(O(B)\),
as also follows from encoding the original item lengths and
one flag per item using (1).

An auxiliary path \(z_i\), with labels \(d_i\), uses the same
equations and clocks, with \(z_0=0\) and without the first jump
requirement. There is one path per terminal residue v modulo Q,
in the convention \(Mz_n\equiv v/Q\bmod1\). Indeed all the
phases are trit characters, and M is invertible on this group,
so the terminal phase determines them all by working backwards.
On each supplied cluster, given the clocks, original data and
incoming auxiliary phase, suppose there are at most \(2^{c_j}\)
allowed auxiliary continuations through that cluster, for costs
with
\[
                         \mathbb E\sum_j c_j=O(B).                \tag{3}
\]
The bound can also be used if the costs depend on the auxiliary
past, provided (3) holds under the conditional uniform path
sampling below. Uniformly bounded multiples of B suffice here.

We also allow the initial convention in [Jitter](../inverse/JITTER.md)
and [Thermal](../inverse/THERMAL.md). Place one extra date with
\(M_*=2,Q_*=3\) before the n ordinary dates, starting at zero.
Its original label is \(\pm1\), its auxiliary label may also be
zero. It supplies the initial item, with no jump required at
the first ordinary date. Include its factor three in Q, and
condition on its original label in (1), at worst increasing
the clock divergence bound by a constant. All intervals below
are on the n ordinary dates, dropping the extra date from a
full-item prescription if necessary. The auxiliary chain rule
then spends at most \(\log 3\) extra bits, and this single dated
symbol has zero limiting item weight.

For a prescribed interval \(I=[s,t)\) of dates, let
\[
 c_I=M^{s-n-1}Q_{[t,n)}\pmod Q ,
\]
using modular division. We impose on the auxiliary residue the test
\[
          \|v c_I/Q\|_{\mathbb R/\mathbb Z}
                        \le M^{-(t-s)}/8 .                      \tag{4}
\]
The prescribed strings themselves may be arbitrary.
Only (4) is used for auxiliary paths.

## 2. Conclusion

One may first pass to a subsequence of the original laws. For
every \(\eta>0\) there is a finite \(C_\eta\) with the following
property for **every** \(\eta'>0\). Take H sufficiently large,
depending on the two parameters.

* Prescribe the zero runs at free items with \(h\ge H\).
* We may additionally prescribe the full original label strings on
  disjoint intervals of consecutive free items. Where an entire
  interval is prescribed in this way, omit the individual zero runs
  inside it.

The extra data for choosing and giving the additional strings
have entropy at most \(\eta B\), and the expected number of
prescribed intervals outside the supplied clusters is at most
\(\eta'B\), for all sufficiently large n. For the count \(N_0\)
of allowed auxiliary paths obeying (4) on these intervals,
\[
             \boxed{\quad \mathbb E\log\max(1,N_0)
                                          \le C_\eta B.\quad}    \tag{5}
\]
In particular this coefficient does not grow with H or with
\(1/\eta'\). The additional strings are supported on rare
portions whose limiting item components have **finite but large**
mean length. We do not give the full strings on components of
infinite mean.

The first bullet itself may be described at entropy \(o_H(1)B\)
in the iterated limit. To see this, encode the locations in jump
order of the large free items and their lengths, with the clusters
treated as separators. The indicator cost is \(o_H(1)B\) by the
count bound from (1), binary entropy and the entropy
\(O(\log(n+1))\) of J. The cost of the large lengths follows
from (2). Give the physical lengths of the intervening free
pieces as well. A piece of j small items has length at most
\(j H\). There are \(O(1+\#\text{clusters}+\#\text{large free})\)
such pieces. The expected total cost of their \(\log H\) terms
is \(o_H(1)B\) by (2) and the count of clusters, taking n to
infinity first. The \(\log(1+j)\) terms cost \(o_H(1)B\) by
concavity. One can give the jump counts of the free stretches
between clusters at \(o(B)\) cost by the same concavity bound.
Thus even if this first description is charged to the entropy
budget, the bound holds by reducing the intermediate parameter.

## 3. What the test forces

For interval I of length l set
\[
   L_I=\max\left(\{0\}\cup
       \{j:1\le j\le l,\ Q_{[t-j,t)}>M^j\}\right).
\]
Up to a terminal portion of length at most \(L_I+1\), all the
auxiliary labels on I are zero. Indeed let \(\theta\) be the
centered representative of \(v c_I/Q\). At each date
\(s\le i\le t\) the phase \(z_i\) is the centered representative
of
\[
                       M^{i-s}Q_{[i,t)}\theta .
\]
For \(i=t\) or \(t-i>L_I\) this already has absolute value
at most \(1/8\). Consecutive such representatives obey the
recurrence with zero label. A one-step allowance in the terminal
length avoids any indexing issue at the last bad suffix.

For any disjoint selection of prescribed intervals whose list
has entropy \(O(B)\) and expected count \(O(B)\), one has
\[
                          \mathbb E\sum_I L_I=O(B).              \tag{6}
\]
The implied constant is uniform for bounded coefficients in these
assumptions and (1). Indeed the marginal clock divergence from
\(\pi^n\) is at most K. Its expected divergence after conditioning
on the list is at most K plus the list entropy by the chain rule.
Given the list, under reference clocks each \(L_I\) has a bounded
exponential moment for a fixed small positive exponent. Use
bounded-increment concentration on each suffix with mean drift
\(\bar d>0\) and sum the resulting geometric bound. The moments
multiply by disjointness. The entropy variational inequality proves
(6). In our uses the list can even be given by the whole original
label string in \(O(B)\) expected bits by (1), together with an
item flag list and the extra block boundaries. This proof is
uniform in H.

## 4. Choosing the additional prescriptions

Form the item limits as in [Pressure §2][pressure]. Namely sum the
laws seen from each item origin and divide by B. Record the item
length, original clocks, labels, phases and the cluster flag.
For fixed neighboring offsets the two ends cost \(O(1/B)\).
Lengths are tight by (1), phases lie in a compact interval
allowing both endpoints for limits, and all other symbols at
bounded lengths have finite alphabets. Take a stationary
subsequential limit \(\mathfrak p\) in the two-sided item lists.
It gives a constant cluster flag on each path since the number
of flag changes is negligible. The log length is integrable by
truncation. The subsequence in §2 is this one.

Use the ergodic decomposition of \(\mathfrak p\). Let R be the
component mean item length, possibly infinite. It is also the
almost sure limiting average length, using truncation for the
infinite case. Choose large \(R_0\), a continuity point for
finite R, so that
\[
   \int_{\{\text{free},\ R_0<R<\infty\}}
                  (1+\log(1+h))\,d\mathfrak p
\]
is as small as required in terms of \(\eta\) and the fixed
alphabet. This choice uses only \(\eta\), not H. After H has
been chosen, choose another continuity point \(R_1>R_0\) so
large that
\[
                  H\mathfrak p\{R_1<R<\infty\}<1 .              \tag{7}
\]

Partition each free stretch into full blocks of k consecutive
items and at most two incomplete end blocks. The starting item
indices of full blocks have a common offset modulo k, using the
item numbering of the whole path. Choose the offset uniformly
and independently. On each full block with physical length
in \((k R_0,k R_1]\) prescribe its entire label string.

We take \(k=k_n\to\infty\) sufficiently slowly that the
selected-item flag in the item limit is exactly
\[
                      \{\text{free},\ R_0<R\le R_1\}.            \tag{8}
\]
Here is the diagonal argument. At fixed k, a uniformly sampled
offset places a given interior item at each of the k positions
of its block with equal probability. The count of items within
k of transitions or endpoints is negligible in expectation
relative to B. On the remaining items the test uses just a
window of length at most \(2k\) and integer lengths. It passes
to the limit for fixed k. For almost every limiting path the
length averages on blocks containing the item tend to R, uniformly
over the offsets. For finite R use the two-sided ergodic averages
and divide the sum of the two errors by k, with the maximum
of the errors up to k being \(o(k)\). For infinite R do this
for each bounded truncation. Hence (8) holds in the iterated
limit, including jointly with each fixed finite-window test.
Diagonalize on a countable determining family and choose k
slowly enough that the expected number of incomplete-block
items is \(o(B)\). The new flags have \(o(B)\) changes.
One may use deterministic offsets as well, since for a typical
item the limiting test is insensitive to all offsets by this
same argument. Alternatively keep the random choice as part
of the data and of the expectations in (5).

We verify the coding cost. Give the physical length and a selection
flag for each block, including incomplete ones. Their positions
in a free stretch are then known. Use an end flag or a count
per stretch if necessary. There are at most \(J/k\) complete
blocks and \(O(1+\#\text{clusters})\) incomplete ones.
A self-delimiting code for the length of any block costs
\[
          O\left(1+\log k+
              \max_{i\text{ in block}}\log(1+h_i)\right).
\]
The first two terms cost \(o(B)\) by slow diagonal choice.
Split the maximum at a fixed threshold and bound its excess by
the sum of the free log-length tails there. By (2) the total
cost is \(o(B)\) in expectation. The offset costs at most
\(O(\log(n+1))\). In selected blocks give each jump label and
its following length, costing at most
\(C(1+\log(1+h))\) per item. By (2), (8), and the choice
of \(R_0\), the expected cost is below \(\eta B/2\) for large n,
using sufficient slack in that choice. Expected code length
bounds entropy. The count of added intervals is \(o(B)\),
and (1) gives at most \(O(B/\log(1+H))\) other intervals
in expectation. Choose H sufficiently large for §2.

## 5. An entropy bound at the original item origins

Given all original data and the prescriptions, sample an auxiliary
path uniformly among the \(N_0\) paths. When the count is zero
use the constant zero path, with an empty-set flag. Thus the
conditional entropy of the full auxiliary labels is exactly
\(\mathbb E\log\max(1,N_0)\). Reveal these labels in chronological
order given the same data. The incoming auxiliary phase at each
date is known from its past. The cluster portions cost \(O(B)\)
by (3), using the chain rule for whole portions. On the prescribed
intervals the cost is \(O(B)\) by §3, since the label alphabet
is finite. The remaining dates are in unselected free items
and there are at most H such dates per item. Indeed a long
gap contributes only its initial jump date. We must control
their conditional entropy without paying the full factor H.

For each fixed H take a further item limit, along a subsequence
attaining the upper limit of this entropy divided by B. Include
the auxiliary label and phase data as well as the flags.
The marginal is still \(\mathfrak p\) with (8), and compactness
and stationarity hold as before. At item origins also record the
indicator of each remaining date in the item. This is just a
function of the flags, its length and the date within the item.

On a limiting item component count the individual dates in the
item to obtain the shift-invariant date tower, normalized to give
mass one to the original item origins. Its total mass is R.
It is conservative by recurrence on the finite item base.
Let \(\mathcal D\) at date zero include the entire original
sequence with flags and item locations, the entire clock string,
the auxiliary past labels and phases and the current auxiliary
phase. In particular it includes the date within the current item.
The normalized upper limit of the remaining entropy is at most
the component average of
\[
             \int 1_{\rm remaining}
                        H(d_0\mid\mathcal D)\,dm ,               \tag{9}
\]
where m denotes the component date tower and H inside the
integral denotes realized conditional entropy.

To justify this limit, first keep only remaining dates in items
of bounded length. The neglected amount divided by B tends to
zero as the bound increases, for fixed H, by tightness of lengths
and the bound H on the number of remaining dates per item.
On this bounded-length slice, condition at each finite date on
coarse partitions from a fixed number of neighboring items of
the data in \(\mathcal D\). These data were available in the
finite chain rule, including the current auxiliary phase and
the full original sequence. Passing to a common finite partition
and pooling sites only increases the integrated entropy by
concavity. Use partitions with null boundaries, available on
the finite restrictions, and pad the finite ends, whose cost
vanishes. The upper bound passes to the limit since finite
conditional entropies are continuous in the joint masses.
Refine the partitions by martingale convergence and remove the
length cutoff. The component is measurable in this conditioning
by backward ergodic averages over the complete previous joint
items. This gives (9) with the component conditional laws.

In **finite** components only those with \(R\le R_0\) or
\(R>R_1\) can have remaining dates. Thus the component average
of (9) on these components is at most
\[
             (R_0+1)\log |\mathcal A| ,
\]
where \(\mathcal A\) is a fixed auxiliary label alphabet. Use
the bound H on the number of remaining dates per item and (7)
for the second group. This bound is independent of H.

## 6. Recovery on infinite towers

On **infinite** components the integral (9) is zero. We give
the hypotheses of the recovery argument explicitly.

First the clocks have average drift \(\bar d\) almost surely on
these towers. This is [Pressure §4][pressure], and only the
original data are needed. Indeed the integrated causal clock
divergence in the original tower, conditioning on the original
strict past and current phase, is finite by (1). Use bounded
slices of the time since the last original jump, then finite
partitions of that past followed by refinement, as in §5,
using convexity for divergence. Do not include flags that
could depend on future clocks in this argument. The conditional
divergence averaged per date tends to zero on each infinite
component, by applying the probability ergodic theorem to its
nonnegative item sum, since the number of items per date tends
to zero. A last incomplete item is bounded by its full reward,
whose contribution divided by the number of complete items tends
to zero by integrability. Pinsker's inequality then gives the
reference clock frequencies in the averaged conditional laws.
Bounded martingale differences give the same actual frequencies
by the martingale strong law, restricting first to each finite
age slice known to the forward pasts. These almost sure assertions
about original paths also hold in the joint tower, since its
projection has the original marginal and the event of infinite
mean length is identified by the original time averages.

It suffices to consider free infinite components. Under the
joint tower, the set of auxiliary jumps has finite mass on
almost every such component. In fact in the finite sampling
its expected count on free items is bounded by
\[
                      H B+\mathbb E\sum_I(L_I+1)=O_H(B).
\]
Pass to bounded item slices and increase them. The cluster
flag is constant along a limiting component. If the auxiliary
jump set has measure zero, (9) vanishes there already.

Otherwise write E for the auxiliary jump set in the component.
It has finite positive mass and is visited infinitely often in
both directions by conservativity and ergodicity. Its return
time has integrable logarithm. To check this let F be the union
of E and the original item origins. This still has finite mass.
For a date in F that is also an original item origin, the
return to F is at most that item's length. The possible extra
dates of E within the item are in its initial position or in a
single terminal portion of consecutive dates, by §3. For
clarity, one can avoid any dependence on the possible number
of extra dates by the following argument.

In a free item of length at most H bound the sum of log return
lengths to F, over the visits to F there, by H. In a longer
free item the visit at the original origin costs at most
\(\log(1+h)\) using the logarithm of the return length.
Every further visit is in the terminal bad portion. The
successive returns from those visits up through the next
original origin have total length at most \(L_I+1\) for
the prescribed gap. Here all free infinite components are
unselected by (8). On bounded item slices the restriction
and the cutoff \(L_I\) pass from the finite paths by the
finite clock and label data. Their costs are integrable
on almost every such component by (1), (6) and monotone
convergence. Thus the log return to F is integrable over F.
Replacing log length by log one plus length costs at most
another constant per visit to F. Now each return from E
to E is a sum of the intervening return lengths to F.
Use
\(\log(1+\sum u_i)\le\sum\log(1+u_i)\)
and the return decomposition of F over E to obtain
the required integrability on E.

The auxiliary equation and bounded phases hold in the limit
by continuity, allowing both endpoints. Endpoint ties are
null on this tower since a tie leads immediately to a trit
rational modulo one and cannot recur. The hypotheses of
[Clocked (1)–(2)][clocked] and [Noise (2)][noise] now hold
for the auxiliary process. If projecting to its labels, phases
and clocks, this remains a conservative infinite ergodic
system, with the same finite positive jump mass and return
integral. The field generated by the past auxiliary labels,
all clocks and the current phase therefore determines the
auxiliary label. The larger field \(\mathcal D\) does as
well. Thus (9) vanishes on the infinite components.

Together with §5 and (6), this proves (5) after enlarging
\(C_\eta\) by a fixed amount. This separation of the two
parameters permits a large fixed H even when the original
jumps see a nonintegrable physical length.

## 7. The progression index

Here is a direct way to use (5). Suppose the complete list
of prescribed intervals, including any used in the given
clusters, has length r. For each take
\(A_I=\max(1,\lceil M^{|I|}/8\rceil)\).
Let P be the progression
\[
                \sum_I j_I c_I\pmod Q,\qquad 0\le j_I<A_I.
\]
Suppose the cluster bound (3) holds for paths satisfying (4)
on the listed intervals there. Then deterministically
\[
                \log(Q/|P|)\le \log N_0+O(r) .                   \tag{10}
\]
Indeed take independent uniform coefficients in P with output
law \(\sigma\). By Cauchy and orthogonality,
\[
 Q/|P|\le Q\sum_y\sigma(y)^2
              =\sum_{v\bmod Q}\prod_I
    \left|A_I^{-1}\sum_{j=0}^{A_I-1} e(j v c_I/Q)\right|^2.
\]
Partition each coordinate \(v c_I/Q\bmod1\) into
\(64 A_I\) equal intervals. Within a product cell all
differences pass (4), so there are at most \(N_0\) residues
in the cell. For a coordinate cell at distance j bins from
the nearer end of \([0,1)\), counting from zero, the geometric
sum squared is at most \(C/(1+j)^2\), by the usual sine
bound and the trivial estimate one. The sum of these bounds
over a coordinate is bounded absolutely. This gives (10).
The argument includes coefficients of range one. If only
tests for some intervals are actually imposed in the
definition of \(N_0\), it suffices that every difference
passing all tests is counted.

**Finite checks.** Running `python3 -B check_dual.py` checks the
test in §3 and the cell and progression identities in §7 over
3,199 choices of clocks and disjoint intervals. It enumerates
119,697 auxiliary paths, of which 10,327 meet the corresponding
tests. No asymptotic implication is verified by this calculation.

[clocked]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md
[noise]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/NOISE.md
[pressure]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[gaps]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[cuts]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
