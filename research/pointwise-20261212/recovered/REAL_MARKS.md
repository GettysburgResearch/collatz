# Predicting rounding changes with the current clock

**Proposed written lemma.** Use [REAL_COST](REAL_COST.md)
and assume a sequence of path laws with
\[
     \log(n+1)=o(B),\qquad K=O(B),\qquad
                       D(\nu\Vert p^n)=o(B),                    \tag{1}
\]
where \(\nu\) is the full clock marginal. We will prove
the real analogue of [CUTS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md), including
an entropy estimate before revealing later clocks.

## 1. Two sparse continuations

For large h say a clock string of length at most \(h^4\)
is regular if on every subinterval of length
\(m\ge h^{1/4}\) the sum of r differs from \(m r_*\) by
at most \(m h^{-1/20}\). Independent clocks fail this
with probability \(O(e^{-c h^{1/8}})\) as in CUTS §1.

Fix \(C>0\). Suppose a rounded path has a regular clock
string, at most \(C\log h\) jumps, and at least h final
zero labels. At a current date in the string consider
all such paths sharing the history through the **current
clock**, in particular the current integer N, with the
same length and h. We claim that if the current label
is ambiguous, then along **each** candidate path the
next date is a jump and it is followed by at least
\(\lfloor h^{0.55}\rfloor\) zero labels, for h sufficiently
large depending on C.

Renumber the current date zero and consider two candidates
with different current labels. At least h further steps
remain. Write \(u,v\) for their current unrounded values.
Since their current integer agrees, \(|u-v|\le1\).
First we show
\[
                            |u-v|<e^{-h^{0.6}}.                 \tag{2}
\]
Use unprimed and primed notation for the clocks and labels,
\(P_i=3^{\sum_{j<i}r_j}\), with the sums starting at the
new zero. Set
\[
 Z_i=P_i N_i-P_i'N_i',\qquad
             Z_{i+1}=M Z_i-a_i P_i+a_i' P'_i .
\]
The integers \(Z_i\) are divisible by \(\gcd(P_i,P'_i)\),
and
\[
              |Z_i-M^i(u-v)|\le(P_i+P'_i)/2 .
\]
If (2) fails, at every \(h^{0.75}\le i\le h\)
one has \(0<|Z_i|\le 2M^i\), since both P products
have log \((d+o(1))i\), with
\(0<d=r_*\log3<\log M\).

Here is the arithmetic argument. We use the rational
p-adic Subspace Theorem as in
[CUTS §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md), cited there to
[Evertse and Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
Along a hypothetical sequence of failures take a fixed
integer R large enough that \((\log M)/R<d/2\).
Of the disjoint intervals
\([j,k)=[R^s,R^{s+1})\subset[h^{0.75},h]\)
one has a bounded number of nonzero labels in both strings
together. Expand the recurrence on it. On a subsequence
group the summands by limiting date divided by k,
including the initial term at \(1/R\). As in CUTS §1,
this first cluster gives
\(Y_0=M^{k-l}Z_l\ne0\) by moving the initial date
past it to \(l=j+o(k)\). Discard zero clusters.
Every other surviving cluster \(Y_i\), at limiting
ratio \(\theta>1/R\), is an integer divisible by
\[
               M^{(1-\theta)k+o(k)}
                    3^{r_*\theta k+o(k)}
\]
with integral exponents (take the minimum exponents in
the cluster). It is bounded by this quantity times
\(e^{o(k)}\) in absolute value. Thus its product of
absolute values at infinity, two and three is at most
\(e^{o(k)}\), and its 2-order divided by k tends to
\(L(1-\theta)\). If only \(Y_0\) survives, divisibility
of \(Z_k\) by \(\gcd(P_k,P'_k)\) is impossible by the
bound \(|Z_l|\le 2M^l\) and coprimality.

Otherwise use all coordinate forms at the three places
except for replacing the first form at three by their
sum. The product is at most
\[
           |Z_l|\,e^{-dk+o(k)}
              \le \exp(((\log M)/R-d+o(1))k).
\]
The height is at most exponential in k. Hence a fixed
nontrivial rational relation holds on a subsequence.
The last participating cluster has uniquely least
2-order after multiplication by the fixed coefficients,
since \(v_2(Y_0)\ge L(k-l)\). This is impossible.
This proves (2).

As the clock at zero agrees, distinct labels imply distinct
next integers. By (2), at date one each phase lies within
\(M e^{-h^{0.6}}\) of one of the two half-integers.
Evolve the exact nearby half-integer using the same successive
labels as the actual path. Through \(3h^{0.55}\) dates
the resulting phases differ from the actual ones by
at most \(M^{3h^{0.55}+2}e^{-h^{0.6}}\).
From date two these new phases are rationals of denominator
dividing a power of three, with denominator bounded by
\(3^{L(3h^{0.55}+2)}\), so they lie strictly between the
half-integers. This uses the lower bound on a nonzero
difference of such a rational and a half-integer.

If any such phase is nonzero by date
\(2+\lfloor h^{0.55}\rfloor\), its first occurrence
starts a primitive trit lift. Indeed the numerator at that
date is a nonzero integer of size less than the corresponding
Q, after applying M to the previous zero or half-integer
and adding the label. There are \(\lfloor h^{0.55}\rfloor\)
further dates available. The regularity assumption gives
uniform positive log growth on the initial segments of
this subpath from its square-root length onward.
Thus [FOURIER_GAP](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FOURIER_GAP.md), in its nonzero-carry
form, forces more than \(C\log h\) jumps for large h.
To check the form used here, the lifted phases satisfy
\(Q_{i+1}y_{i+1}=M y_i+a_i\) in the indexing there,
with integer numerators nonzero by primitivity. The proof
of FOURIER_GAP directly contradicts a logarithmic bound
on the nonzero carries. This argument needs no bound on
the length of a run away from zero.
Consequently all the new phases in this initial range
from date two are zero. The label at date one compensates
the half-integer, so is nonzero, and the following labels
are zero for at least the claimed length. This proves
the assertion.

## 2. The minimum number of jumps on typical strings

For the original paths with \(1\le u\le M\), whenever
\(\log P_i=(d+o(1))i\) uniformly for
\(\sqrt n\le i\le n\), we have \(J/\log n\to\infty\)
uniformly. Indeed take \(Z_i=P_i N_i\) instead of the
difference above, so
\(Z_{i+1}=M Z_i-a_iP_i\), \(0<Z_i\ll M^i\) at those
dates, and \(P_i\mid Z_i\). The identical argument on
multiplicative intervals within \([\sqrt n,n]\) proves
the assertion. Independent clocks fail these estimates
with tolerance \(n^{-1/10}\) with probability
\(O(e^{-c n^{1/4}})\), by the bounded concentration
inequality and union bound.

## 3. The partition

Give the length of the initial zero string at cost
\(O(\log(n+1))\). For the remaining items, each a jump
followed by h zero steps, use [CUTS §§2–4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md).
We record the details of the reduction. The expected sum
of \(\log(1+h)\) is \(O(B)\) by REAL_COST (1). Thus
under normalized item counting, meaning expected counts
divided by B, the lengths are tight and along a subsequence
one can choose \(A_n\to\infty\) slowly enough that
\[
   \lim_{T\to\infty}\limsup_n B^{-1}\mathbb E
          \sum_{T<h<A_n}\log(1+h)=0 .                          \tag{3}
\]
For each item with \(h\ge A_n\) mark the preceding
\(\lceil C_n\log(1+h)\rceil\) items including that item,
clipping at the first, with \(C_n\to\infty\) still
slower, \(C_n\le\log A_n\), so §1 applies throughout
at \(2C_n\). Partition their union by CUTS §2. Pieces
ending in h zeros have physical length \(\le h^4\),
at most \(2C_n\log h\) jumps, and
\[
           \sum_{\rm pieces}\log(1+h)
                            \ll J/C_n+\log(n+1).
\]
The list of physical positions, lengths and terminal
zero counts has entropy \(o(B)\) by CUTS §3.
Extend it by regularity failure flags and the labels in
failed pieces. The resulting list W, including the initial
zero length, still has entropy \(o(B)\). Indeed conditional
clock divergence after giving the position list is
\(o(B)\) by (1), and the reference probabilities of
the failures on these disjoint intervals are
\(O(e^{-c h^{1/8}})\). The exponential moment argument
of CUTS §3 pays for \(O(C_n\log^2(1+h))\) coding
cost on each failure. Call unmarked items retained.

## 4. Conditional entropy and clock tests

At each date i let \(H_i^W,p_i^W\) be the realized label
entropy and clock prediction as in REAL_COST, including W
in the conditioning. The total expected causal clock
divergence is \(O(B)\) by (1) and \(H(W)=o(B)\), using
the chain rule for mutual information.
We have
\[
 H(N_0,a_{[0,n)}\mid\text{clocks})
    \le o(B)+\sum_{i<n}\mathbb E\left[
          1_{\rm retained}H_i^W-D(p_i^W\Vert p)\right].         \tag{4}
\]
Indeed order each step clock then label as in CUTS (9).
The initial integer costs a bounded amount. The initial
zeros and failed pieces have known labels. Within a
regular marked piece a nondetermined label requires the
event of §1, since all paths in the conditional support
have the given past, current clock, known piece length
and h. Every such actual date has its **next** date a
jump followed by at least \(\lfloor A_n^{0.55}\rfloor\)
zero steps. Their normalized expected count is
\(O(1/\log A_n)=o(1)\) by REAL_COST (1). Thus all marked
label entropy is \(o(B)\) even without later clocks in
the conditioning. Subtract the clock-string entropy,
which differs from expected negative log product likelihood
by \(o(B)\), to get (4).

The clock-frequency test of CUTS §4 applies verbatim
on the retained items using (3): for every fixed clock
word, tolerance and \(D_0\), the normalized expected
count of retained starts whose next k items including
the start are retained, have length at most \(D_0 k\)
and fail the frequency test tends to zero in the iterated
limit, first n then k. Its coding and exponential moment
proof uses only (3), the clock divergence and the small
entropy of W. It imposes no restriction on the dependence
of labels on later clocks.
