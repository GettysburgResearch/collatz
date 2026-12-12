# Decay of a real Fourier sum at nonconstant clocks

**Proposed written theorem.** Use the iid clocks, integer
digit lists and assumptions of
[REAL_CONTEXT](REAL_CONTEXT.md) and
[REAL_COST](REAL_COST.md). In particular the grades
are nonconstant with positive mean, the real log drift
has positive mean, and \(h_0=\mathbb E\log|D_i|>b\).
Assume for at least one clock symbol of positive probability
that
\[
                f_i(N,x)=1\quad\Longrightarrow\quad x=0
                                      \qquad(|x|\le1/2).         \tag{1}
\]
Take the finite rounded paths with
\(1\le u\le M,\ u_i=e^{S_i}u\ge1\) through date n.
For each clock string set
\[
 Z_n=\sum_{N_0,a_{[0,n)}}\sup_{\text{such paths for this word}}
                               \prod_{i<n} f_i(N_i,x_i).
\]
Sum over feasible words and use zero when there is no path.
There exists a finite \(q\ge2\) such that
\[
                   \mathbb E_{p^n} Z_n^{1/q}\ll_A n^{-A}
                                         \quad\text{for all } A>0.
                                                                  \tag{2}
\]

## 1. Contradiction setup

As in [PRESSURE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md), for an arbitrary
joint law on the above paths with clock marginal \(\nu\) put
\[
 F_q= H(N_0,a_{[0,n)}\mid\text{clocks})
       +\mathbb E\sum_{i<n}\log f_i(N_i,x_i)
                                -q D(\nu\Vert p^n).
\]
Use J for the number of jumps, \(B=\mathbb E J\), and
K for the total causal clock divergence given the initial
integer and preceding clocks and labels.
We show that for some fixed \(q,C,c\) with \(q\ge2\),
\[
                B\ge C\log(n+1)\quad\Longrightarrow\quad
                                            F_q\le-c B.        \tag{3}
\]
Otherwise take examples with \(q\to\infty\),
\(\log(n+1)=o(B)\) and \(F_q\ge-o(B)\).
The chain rule in the order initial integer, then clock
and label at each date, gives
\[
 H(N_0,a_{[0,n)}\mid\text{clocks})-D(\nu\Vert p^n)
                  =H(N_0)+\sum_{i<n}\mathbb E H_i-K .
\]
By REAL_COST (1) with \(\epsilon=1/2\) and \(f_i\le1\),
we have \(K=O(B)\) and \(D(\nu\Vert p^n)=o(B)\).
Apply [REAL_MARKS](REAL_MARKS.md) and obtain
\[
 -o(B)\le\sum_{i<n}\mathbb E\left[
    1_{\rm retained}H_i^W-D(p_i^W\Vert p)+\log f_i(N_i,x_i)\right].
                                                                  \tag{4}
\]
The total expected clock divergence here is \(O(B)\).

At retained dates the positive contributions of large
ages are negligible. Indeed code the label with jump
probability \((1+d_i)^{-2}\), divided uniformly over
the nonzero labels. Here \(d_i\) is the date distance
to the preceding jump, using \(i+1\) initially.
The nonjump cost after age l sums to \(O((1+J)/l)\)
on every path. For jumps after retained items the
log age costs at large ages are negligible in the
normalized integral by REAL_MARKS (3).
The first jump of each retained portion may instead
be discarded at bounded entropy cost per boundary,
since it is identified from W or the initial data:
the portion always starts with a jump. Their expected
number is \(o(B)\). All tests used are measurable in
the conditioning at that date, so the code bounds
the required entropy tails.

## 2. The stationary measure at retained and marked dates

For precision we give the steps of the limit argument
from PRESSURE §§2–4. Sum over the item origins on each
path and divide the expected sum by B. Record both ways
from each such origin the list of nonzero labels with
their following zero runs, including every date's clock,
phase, integer in \(\mathbb Z_3\) and flag (retained or
marked). Pad the ends. The item lengths have uniformly
bounded log moment by REAL_COST (1), hence are tight
at each fixed displacement. At bounded lengths all
the other data lie in compact spaces, allowing the two
phase endpoints. A weak subsequential limit therefore
exists. It is a probability invariant under shifting one
item by telescoping. Since the expected number of flag
changes is \(o(B)\), the flag is constant throughout
each limiting path. Count dates in each item to obtain
the stationary measure m on ordinary dates. The jump
event E has mass one, and \(\int_E\log(1+R)<\infty\)
for the return time by truncation. Almost every path
has infinitely many jumps in both directions. On each
bounded range of ages the expected sums over dates,
divided by B, converge against continuous local tests
to those for m. To see this, charge a date at age j
to its preceding jump and check that its item length
is at least j. Only boundedly many neighboring items
are needed and end effects at fixed age vanish, since
a bounded number of dates per end can contribute.
The initial zero portion contributes at most a bounded
number of dates at bounded ages. Local paths in the
limit satisfy the closed approximation requirement of
REAL_CONTEXT §3 by construction.

Use \(\mathcal P_i\) for the strict past of clocks,
labels and integer coordinates together with current
integer coordinate and flag. Define realized quantities
\[
    k_i=D(\mathcal L_m(t_i\mid\mathcal P_i)\Vert p),\qquad
    h_i=H_m(a_i\mid\mathcal P_i,t_i).
\]
Then
\[
     \int k_0<\infty,\qquad
        0\le\int\left[1_{\rm retained}h_0-k_0+
                                      \log f_0(N_0,x_0)\right]dm .
                                                                  \tag{5}
\]
Indeed for fixed bounded ages use finite partitions of
the indicated conditioning data, with a bounded past
window and finite ternary residues. All are known from
the finite causal history and W; in particular the
**real phase is omitted**. The coarsening increases
integrated entropy and decreases integrated divergence,
by concavity and convexity, including averaging over
dates. Finite entropy and divergence functionals pass
on these partitions by continuity in the masses.
Truncate the log potential below and pass it by local
continuity. Refine by martingale convergence and remove
the truncation. The divergence bound gives integrability
by increasing the age cutoff, the age entropy is
integrable by the hazard calculation using the log
return moment, and the positive tails of (4) vanish by
§1. Drop nonpositive terms outside the cutoff and
then increase it to prove (5).

## 3. Components and the strict loss

Use the ergodic decomposition of the item law followed
by counting dates. To justify disintegration of the
conditional laws, the component is measurable from the
past in \(\mathcal P_0\). The past item law of clocks,
integer coordinates and labels is recovered by backward
averages. The past phases are then irrelevant for
identifying the component once the positive mean real
drift on the required components is established. Here
is an order of argument avoiding any such assumption.

First decompose the **projected** items omitting real
phases. Their component is known from the indicated
past by backward averages of complete items. Thus
\(h_0,k_0\) disintegrate on those components, using
finite age slices. For retained finite components,
normalized to probability on dates, the clock marginal
is iid p by the frequency test of REAL_MARKS §4. Indeed
for each fixed length k in items, the event that its
physical length is at most \(D_0 k\) and that a specified
word frequency differs by more than a tolerance is
a finite discrete test on that event. The ergodic theorem
on each finite component gives the limiting frequencies
and limiting mean item length. Apply Fatou using an
integer \(D_0\) above that length, and the countable
family of word and tolerance tests, as in PRESSURE §4.
On infinite components the causal divergence is integrable,
so almost surely the average of \(k_i\) tends to zero
by the return tower ergodic theorem in infinite measure.
For detail the divergence summed over a full item is
integrable on the item base, while the number of items
per date tends to zero by the infinite mean length.
A last partial item is bounded by its full reward.
Pinsker and Cauchy–Schwarz give that the conditional
clock laws average to p. Actual symbol frequencies
agree by the bounded martingale difference strong law,
applied on each initial finite age since this is known
to the forward pasts. Thus both drift and grade have
the required positive means. On any remaining marked
finite component with zero integrated k, the conditional
clock law is p and yields the same frequencies.

On each of the components just described the real
phase is uniquely determined from the future clocks
and labels: solve the affine recurrence backwards,
whose terminal error is bounded by \(e^{-S_n}/2\)
and tends to zero. Thus any lift of these projected
laws to the actual limiting phase process is the
unique ergodic one. All log potentials there can be
integrated on that lift. Marked finite components with
positive integrated k already have strictly negative
contribution, regardless of the conditional phase law.

On a retained component we claim
\[
          \int(h_0-k_0)\le H_m(a_0\mid\mathcal P_0,\mathcal E)
                                                                  \tag{6}
\]
using that component's measure. Indeed for l steps the
chain rule for joint conditional entropy given
\(\mathcal P_0\), minus expected negative log product
likelihood for the clocks, gives
\[
        l\int(h_0-k_0)
         \le H_m(a_{[0,l)}\mid\mathcal P_0,t_{[0,l)}).
\]
The missing term is the nonpositive negative divergence
of the conditional clock law for the l steps. Work on
the conditional probability kernels before integrating,
as in PRESSURE (8). The intermediate N coordinates are
determined by the previous ones, clocks and labels.
Expand the right side by the label chain rule, divide
by l and use the Cesàro average of conditioning on the
remaining clock windows. The integrable age entropy
allows convergence to (6) by martingale convergence on
age slices.

For finite retained components, REAL_CONTEXT (5) implies
\[
                   \int(h_0-k_0+\log w_0(N_0,x_0))\le0 .
\]
The past integer data are redundant given \(N_0\),
past labels and clocks, and the formula scales with
normalization. For infinite retained components
[REAL_INFINITE](REAL_INFINITE.md) gives zero on the
right of (6), hence the same inequality. In both cases
replace \(\log w_0=(1-1/k)\log f_0\) by \(\log f_0\)
to get a **strict** inequality. Indeed on each such
component the clock symbol in (1) occurs infinitely
often in the future. If the log potential had zero
integral, at each such date the phase would be zero
almost surely. Yet after a jump out of zero the next
phase has a nontrivial ternary denominator which cannot
be lost, since M is a unit at three. Two zero phases
can therefore enclose no jump. This contradicts the
infinitely many future jumps. The same argument gives
strict loss on all marked components with zero k.
Thus (5) is impossible, proving (3).

## 4. The moment

By the finite entropy variational identity on the clocks
and then on the words,
\[
                q\log\mathbb E_{p^n}Z_n^{1/q}=\sup F_q .
\]
If word suprema are not attained take approximating
points, since only finitely many words occur. This also
holds on restricting to a set of clock strings.
Increase q by one after proving (3). On the typical
strings of REAL_MARKS §2, the minimum jump count divided
by \(\log n\) tends to infinity, so (3) gives a uniform
upper bound whose ratio to \(\log n\) tends to minus
infinity. On the exceptional strings the divergence of
the clock marginal alone is at least \(c n^{1/4}-O(1)\).
The increase in q pays this amount even when using (3)
at the original q. If B is below the threshold of (3),
REAL_COST (1) and the entropy chain identity of §1 still
give \(F_q\le O(\log(n+1))-c n^{1/4}\). Splitting the
expectation proves (2).
