# A summable bound for primitive Fourier lifts

**Proposed written theorem.** We combine the two types of
stationary limits. The finite ones require clock strings with
the correct frequencies. On infinite components we use
[CLOCKED](CLOCKED.md) with the actual clocks, whether or not
they are independent under the limiting law.

Use the finite iid clocks of [GAPS](GAPS.md) and digit lists
of [FINITE](FINITE.md). Assume
\[
          0<\mathbb E_p\log Q<\mathbb E_p\log |D|,
                    \qquad \mathbb E_p\log Q<\log M.            \tag{1}
\]
As in GAPS, r is nonconstant. Use \(f_t\) of FINITE §3.
Let \(s_t\) be continuous functions on the circle with values
in \([0,1]\), equal to one at zero. For at least one clock
symbol of positive probability assume
\[
                s_t(x)=1\ \Longrightarrow\ 2^j x=0\bmod1          \tag{2}
\]
for some fixed integer \(j\ge0\). Write \(w_t=f_t s_t\).
Start at \(x_0=0\), use the lift equation GAPS (1), and
require \(a_0\ne0\). For a length n clock string let
\[
           Z_n=\sum_{\text{these paths}}\prod_{i<n}w_{t_i}(x_{i+1}).
\]
For some finite \(q\ge1\), and **every** \(A>0\),
\[
                          \mathbb E_{p^n} Z_n^{1/q}\ll_A n^{-A}. \tag{3}
\]
Thus the estimate is for a small positive moment over clocks.
An estimate for the first moment could be false.

## 1. A strict cost per jump

For a joint law of clocks and labels on the specified paths
write \(\nu\) for the clock marginal, B and K as in GAPS.
Put
\[
  F_q=H(\text{labels}\mid\text{clocks})
     +\mathbb E\sum_{i<n}\log w_{t_i}(x_{i+1})
     -qD(\nu\Vert p^n).
\]
Allow the value \(-\infty\). We claim that for some fixed
\(q\ge1,C,c>0\),
\[
                  B\ge C\log(n+1)\quad\Longrightarrow\quad
                                F_q\le-c B .                    \tag{4}
\]
Suppose otherwise. Take \(q\to\infty,\ B/\log(n+1)\to\infty\)
and examples with \(F_q\ge-o(B)\). In particular \(n\to\infty\).
The chain rule in the order clock then label gives exactly
\[
 H(\text{labels}\mid\text{clocks})-D(\nu\Vert p^n)
                              =\sum_i\mathbb E H_i-K.
\]
Use GAPS (11) with \(\epsilon=1/2\) and \(w_t\le1\). It follows
that \(K=O(B)\) and \(D(\nu\Vert p^n)=o(B)\). All hypotheses
of [CUTS](CUTS.md) hold. Give the list W constructed there,
including the partition into marked and retained portions.
By CUTS (9),
\[
  -o(B)\le \sum_{i<n}\mathbb E\big[
       1_{\rm retained} H_i^W-D(p_i^W\Vert p)
                                  +\log w_{t_i}(x_{i+1})\big].   \tag{5}
\]
Only the positive term needs an upper bound on its tails.
The sum of expected causal clock divergences is \(O(B)\).

## 2. Limits as seen at jumps

We include details of the measure used below. Choose a path
with weight proportional to J, then one of its J jumps
uniformly. Equivalently sum the laws seen from each jump
and divide by B. Record the two-sided list of items, each
starting with a nonzero label and containing all following
zero steps before the next jump. Include clocks, labels,
phases and the marked or retained flag. The last item stops
at the horizon. Pad missing items arbitrarily. For a fixed
number of neighboring items the end effects have probability
\(O(1/B)\) with a constant depending on that number.

The item distribution is tight. Indeed GAPS (3) bounds
the expected log item length, and at bounded lengths all
the data lie in compact spaces, allowing both endpoints
of the closed phase interval. The same applies at every
fixed offset by counting. Extract a weak limit on the
two-sided item sequence, using the disjoint union over
finite lengths as the item space. It is invariant under
item shift by telescoping. All equations and consistency
at successive item boundaries persist. The mark is constant
along the entire limiting sequence, since the expected number
of changes is \(o(B)\) by CUTS §3. The limiting item length R
has finite log moment by truncation.

Form a measure m by integrating counting measure on the R
dates of the item at the origin against this probability.
This is the usual tower with shift T at individual dates,
invariant by telescoping and item stationarity. It is
sigma-finite, with the set E of jumps of measure one.
Every path visits E infinitely often in both directions.
The measure is conservative by recurrence on the item base.
The phase representatives at half-integers are null as in
CLOCKED §1. We write \(d_i\) for the distance to the last jump
strictly before i. Its level sets are finite. On any bounded
range of d, integrals of continuous finite-window tests for m
are limits of their expected sums over the n dates divided by B.
Indeed charge a date with \(d_i=k\) to the preceding jump,
testing that the associated item length is at least k.
For that fixed k, neighboring data are read in finitely many
items. The two ends cost \(O(k/B)\) for bounded fixed windows.
This also describes how to use the age partition when a jump
is itself being tested.

## 3. Conditional entropy in the limit

At a date i of a limiting path write \(\mathcal P_i\) for
the strict past of clocks, labels and phases together with
the current phase and the mark. Let
\[
 k_i=D(\mathcal L_m(t_i\mid\mathcal P_i)\Vert p),\qquad
 h_i=H_m(a_i\mid\mathcal P_i,t_i)
\]
denote the realized divergence and entropy. All the pasts
are sigma-finite since they contain the age. We claim
\[
 \int k_0\,dm<\infty,\qquad
 0\le\int \left[1_{\rm retained}h_0-k_0+
                                      \log w_{t_0}(x_1)\right]dm . \tag{6}
\]
Here \(h_0\) is integrable because \(H(a_0\mid d_0)<\infty\)
by the hazard calculation in NOISE §1.

We first check that no positive entropy in (5) escapes the
bounded-age regions. At large depths use GAPS (12), valid
also with W. At bounded depths \(D_i\le R_0\), the expected
number of dates is \(O_{R_0}(B)\) by GAPS (13). Among all
dates with \(d_i>l\) the expected number of jumps is
\(O(B/\log(1+l))\) by GAPS (3). On the intersection, entropy
is at most the binary entropy of the jump indicator plus
its probability times a fixed log alphabet size. Concavity
and the two counts bound its integral by \(o_l(B)\) for fixed
\(R_0\), uniformly along the sequence. The intersection is
measurable from the past. The initial date adds only a
bounded amount. This proves the tail claim by taking
\(R_0\) large first.

On \(d_0\le l\) use finite past partitions, including the age,
the mark, the current phase in a finite partition, and a
finite window of previous symbols and partitioned phases.
Choose interval endpoints null under the corresponding
finite restricted measures, and refine to generate the
indicated fields. All data at a finite date were known before
drawing its clock, given W. Thus passing to these coarser
conditionings increases the integrated entropy term and
decreases integrated divergence by concavity and convexity.
The bounds pass to the limit by §2, since the conditional
functionals on finite partitions are continuous in their
atom masses, including at zero masses. The first bounded
window of dates may be discarded at bounded cost. For the
log term truncate below at a finite negative constant, then
remove that truncation by monotone convergence for its
negative. Refine the past partitions by martingale
convergence on the finite restrictions. The \(O(B)\) bound
on the divergences gives integrability of \(k_0\) by
increasing l. Dropping the nonpositive terms outside the
bounded-age sets and using the tail claim gives (6).

## 4. Component information

Take the ergodic decomposition of the item probability,
then count dates on each component. This gives the ergodic
components used here, all normalized to give E measure one.
The component is determined by the past, by backward time
averages of a countable family of item tests over the
complete previous items. Thus the conditional laws in (6)
are the corresponding component laws. For precision,
disintegrate on each finite age slice first, noting that
the component is already measurable there from the past.
This also applies to the same past with all clocks included.
On almost every component the log return integral, causal
clock divergence and integrated entropy are finite.

On a **retained finite-mass** component the clock process
under normalization to probability has iid law p. Indeed
CUTS §4 applied at item origins passes for fixed k to the
item limit. The test for k items having length at most
\(D_0 k\) and atypical clock frequency uses only finite
discrete data on this event. The possible change of mark
within those k items has probability tending to zero.
By the ergodic theorem on each finite component, as k tends
to infinity the length divided by k tends to the component
mean R, and clock frequencies tend to the normalized clock
frequencies there. Use strict tolerance violations and any
integer \(D_0\) strictly above that mean. Fatou and the
countable family of all such tests prove the assertion.

On **infinite-mass** components,
\[
            n^{-1}\sum_{i<n} b_i\ \longrightarrow\ \bar b
                                                       \quad\text{a.e.} \tag{7}
\]
Indeed \(\int k_0<\infty\) implies the averages of \(k_i\)
tend to zero by the pointwise ergodic theorem in infinite
measure. Equivalently, sum the integrable reward over an
item and apply the probability ergodic theorem there.
The number of items per date tends to zero by truncation
of the infinite mean length. A last partial item is bounded
by its complete nonnegative reward. By Pinsker and
Cauchy–Schwarz the average conditional clock law thus tends
to p. Bounded martingale differences between actual and
predicted clock frequencies have vanishing averages,
by the martingale strong law after restricting to each
initial age, known to all the forward pasts. This proves
(7) and positive limiting frequency of the clock in (2).

## 5. Strict negativity on every component

Consider first a retained component and use integrals on
it. For every positive integer l the chain rule gives
\[
 l\int(h_0-k_0)\le
       H(a_{[0,l)}\mid\mathcal P_0,t_{[0,l)}).                  \tag{8}
\]
Indeed disintegrate given the past and use the identity
for joint conditional entropy in the order clock then label,
subtracting the expected negative log product clock
likelihood. The result equals the right hand side less the
conditional divergence of the l-clock law from \(p^l\).
All these identities hold on conditional probabilities
before integration. The state at every intermediate date is
determined from the preceding states, clocks and labels.
Integrability follows from the finite integrated h and k.
In particular the right side is at most \(l\int h_0\)
by the chain rule and conditioning.

On a finite component, normalize to probability and apply
the entropy variational inequality to lift strings given
the data on the right of (8). The starting phase is known.
Hence
\[
 l\int (h_0-k_0+\log f_{t_0}(x_1))
          \le\mathbb E\log A(\mathbf t,0)=o(l)
\]
by FINITE (4) and §4, using the normalized integrals.
On an infinite component, divide (8) by l and use the chain
rule for the right hand side. The result there is the
Cesàro average of
\[
      H(a_0\mid\mathcal P_0,t_{[0,j)}),\qquad 1\le j\le l .
\]
These tend to zero by CLOCKED using (7). The conditioning
includes the current phase, past labels and in the limit
all clocks. Additional past phases do not increase entropy.
Martingale convergence applies on finite age slices, with
tails controlled by the integrable age entropy. Hence
\(\int(h_0-k_0)\le0\).

For either type of retained component the remaining term
\(\log s_{t_0}(x_1)\) has **strictly negative** integral.
Otherwise at every occurrence of the clock in (2) the
next phase has dyadic order at most \(2^j\) almost surely.
Here order means additive order modulo one. There are
infinitely many such occurrences ahead almost surely.
Working backwards through (1) of GAPS shows every phase is
dyadic. Going forward from any one dyadic phase, the order
of the dyadic part is reduced by the factor M at each step
until trivial, since each Q is odd. All future phases are
dyadic, so eventually all phases and labels are zero.
This contradicts the infinite future jumps. On a marked
component the integrand in (6) has only nonpositive terms.
Equality would require \(k_0=0\) a.e., hence the same clock
occurs infinitely often by the conditional law p, giving
the identical contradiction.

Thus every component under consideration has strictly
negative integral. The decomposition of (6) is legitimate
since the positive part is integrable. This contradicts
(6), proving (4).

## 6. From strict cost to a summable moment

By the finite Gibbs variational formula on the clock string
and then on its possible lift strings,
\[
               q\log\mathbb E Z_n^{1/q}=\sup F_q .              \tag{9}
\]
The same identity holds on restricting to any specified
set of clock strings, using zero on the complement.
An empty positive-weight support is harmless.

The probability that the sum of b through any date
\(k\in[\sqrt n,n]\) is below \(\bar b k/2\) is
\(O(e^{-c_1\sqrt n})\). On all the other strings the minimum
number of jumps of a primitive path, divided by \(\log n\),
tends to infinity uniformly. This is the argument of
[FOURIER_GAP](../kepler/FOURIER_GAP.md) directly on the
nonzero carries. For clarity, if there were only \(O(\log n)\)
jumps, write \(Y_i=P_i x_i\), \(P_i=\prod_{j<i}Q_j\).
Then \(Y_i\) is a nonzero integer for \(i\ge1\), bounded
by \(P_i\), and
\(Y_{i+1}=M Y_i+a_iP_i\).
On a multiplicative interval \([j,k)\subset[\sqrt n,n]\)
of sufficiently large fixed ratio and with boundedly many
jumps one has \(M^{k-j}/P_k\ge e^{c_2 k}\).
Cluster neighboring nonzero summands whose indices stay a
bounded distance apart along a subsequence, absorbing the
first cluster if adjoining j into the initial term. All
other surviving clusters are fixed nonzero rational
multiples of \(M^{k-1-i}P_i\) at the last index i, since
clock ratios within a cluster range in a finite set.
Use the coordinate forms and replace the initial real form
by the sum, exactly as in CUTS §1. The product is at most
\(O(P_k/M^{k-j})\), and a fixed relation is impossible
because of the uniquely least 2-order of the last included
cluster. With just the initial term the size bound already
fails. This gives the asserted minimum.

For the exceptional strings of probability
\(O(e^{-c_1\sqrt n})\), one must also control the weights.
The general GAPS (11) and the chain rule in §1 give
\[
        F_q\le C_4 B+C_4\log(n+1)
                      -(q-1)D(\nu\Vert p^n).
\]
If B is above the threshold in (4), one may also use (4)
with a smaller q by **increasing** the q in (9) by one
after (4) has been proved. Thus for the enlarged q the
supremum on the exceptional strings is at most
\(O(\log(n+1))-c_3\sqrt n\) since the clock divergence
alone is at least \(c_1\sqrt n-O(1)\). On the other strings
(4) and the minimum number of jumps give an upper bound
whose ratio to \(\log n\) tends to minus infinity. Applying
(9) to the two restrictions proves (3).
