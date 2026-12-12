# A timed dyadic section for ordinary trajectories

**PROPOSED, kernel checked.** Every positive integer reaches an odd integer
\(y\) satisfying
\[
                 2^k\le y<\frac{65}{64}\,2^k
\]
for some nonnegative integer \(k\), within **739 odd departures**. The clock
counts actual shortcut steps whose inputs are odd. The shortcut map is
\(T(n)=n/2\) for even \(n\), and \((3n+1)/2\) for odd \(n\).

More precisely, either the trajectory reaches such a point after exactly
\(12i\) odd departures for some \(1\le i\le52\), or it reaches 1 within
739 odd departures. Every positive trajectory missing 1 would therefore
have repeated visits at positive gaps of at most 624 odd departures,
including when its values repeat. The first alternative need not be the
first visit.

The relative interval above is fixed. No conclusion about an interval
of fixed *absolute* length is implied. This is a finite quantitative
statement on one ordinary trajectory at a time. Qualitative density of
significands on escaping trajectories is prior work, as noted in
[PR227](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_c/CYCLIC_CONTINUATION_RECORDS_FORCE_LARGE_BRANCHES_AT_FIXED_ORDINARY_ROOTS.md).
The argument here has no dependence on that result, on an external
convergence range, or on a nonperiodicity hypothesis.

## Proof and replay

[Direct63Band.lean](Direct63Band.lean) defines a finite physical walk
inductively. Each edge applies \(T\), adding the parity of its input to
the clock. The main theorems are `Direct63.section_or_low`,
`Direct63.hit64_detail` and `Direct63.hit64`. From this directory run

```sh
lean Direct63Band.lean
```

The file was checked with Lean 4.36.0 and the standard library. The printed
axiom list for `Direct63.hit64` is `[propext, Quot.sound]`. The finite
test up to 2047 uses kernel reduction.

Here is the general estimate. If every state under consideration is at
least \(B\), then \(q\) odd departures, including all intervening halvings
and ending at an odd number \(y\), give
\[
           3^q n\le 2^a y\le (3+1/B)^q n
\]
for the actual shortcut length \(a\). This follows by multiplying the
odd-step factors \(3+1/x\) after clearing the factors of 2. Take positive
\(D,q,B\) and nonnegative \(p,L\) with
\[
  D(3B+1)^q\le (D+1)2^pB^q,\qquad 2(2^p)^L\le (3^q)^L .
\]
Divide the cleared values by an additional \(2^p\) per block. Each
successive rescaled value increases by a factor at most \(1+1/D\), and
after \(L\) blocks it is at least twice the initial value. At its first
crossing of the power of two strictly above the source, undoing the dyadic
rescaling therefore puts the actual odd endpoint in the required section.
The exponent is nonnegative since the endpoint is a positive integer
and the upper endpoint is strict. The Lean proof transports the power of
two through each actual block using only natural number inequalities.

Take \((D,q,p,L,B)=(64,12,19,52,2048)\). If any state first falls below
2048 during the 624 odd departures, its next 115 **shortcut steps** suffice
to reach 1 by the checked finite test. This gives the stated 739 bound.

**OPEN.** A smaller return for every section point above 1 would suffice
by strong induction. The crossing argument controls the significand and
the odd clock. It does not ensure the next section point is smaller.

## The actual return clocks

**PROPOSED, kernel checked.** Start at an odd section point \(n\) in
octave \(k\), so \(2^k\le n<(65/64)2^k\). Keep all states at least
2048 through 53 odd departures. This hypothesis holds on any positive
trajectory missing 1. Write \(q\) for the odd departures to an odd
section return \(y\) in octave \(l\), and \(a\) for the elapsed number
of shortcut steps.

A return exists after **41 or 53 odd departures**. Every return with
\(1\le q\le53\), including the first positive one, satisfies the table.

| \(q\) | \(a+l-k\) | Exactly when \(y<n\) |
|---:|---:|---:|
| 12 | 19 | \(a\ge20\) |
| 41 | 65 | \(a\ge65\) |
| 53 | 84 | \(a\ge85\) |

In particular, even when the octave is unchanged, a 41-odd-step
return decreases the actual value. The other two types increase the
value in that case.

To obtain a return, take 41 odd departures, ending at odd \(u\) after
\(b\) shortcut steps. If \(2^b u\ge2^{k+65}\), the upper envelope
\((6145/2048)^{41}<2^{65}\) puts \(u\) in the section. Otherwise,
take 12 further odd departures. The total lower multiplier is at least
\(3^{53}>2^{84}\), while the upper multiplier of the additional 12 moves
is at most \((65/64)2^{19}\). This proves the assertion even if an
earlier section visit occurs.

For the converse restrictions set \(p=a+l-k\). The two endpoint
intervals and the multiplier calculation force \(p\ge0\) and
\[
     64\cdot 3^q<65\cdot2^p,\qquad
     64\cdot2^p 2048^q<65\cdot6145^q.
\]
These bounds give \(p<107\) when \(q\le53\). Kernel reduction checks
the finite set of pairs, leaving exactly the three displayed possibilities.
For each row the lower and upper cumulative multipliers lie in the same
interval \([2^c,2^{c+1})\), with \(c=19,64,84\) respectively. Comparing
the actual elapsed factor \(2^a\) proves the last column.

[Direct63Return.lean](Direct63Return.lean) formalizes the two physical
clocks, this gate, the table, and concatenation of actual returns of
types 41 and 53. To replay both files, using a temporary output directory,

```sh
out=$(mktemp -d)
lean -o "$out/Direct63Band.olean" Direct63Band.lean
LEAN_PATH="$out" lean Direct63Return.lean
```

The printed axiom lists for `return_gate`, `descends_iff`, `long_paths`
and `convergence_of_drops` are all `[propext, Quot.sound]`.

**OPEN.** On a concatenation of the two gate types, let \(G\) be the
sum of their table entries 65 and 84, and \(A\) the total shortcut
length. The final octave is exactly \(k+G-A\). The theorem
`convergence_of_drops` would give universal convergence if each section
point admitted a finite such path with \(A>G\), or with an actual exit
below 2048 within the next 53 odd departures. The first missing step is
to prove this assertion on each fixed ordinary source.

There cannot be a uniform bound on the number of gate transitions
needed. For any \(r\ge1\), take \(K=53r+1\) and
\(n=2^{K+6}+2^K-1\). This is a section point. Since
\(n+1=65\cdot2^K\), the first \(K\) shortcut steps are odd departures
and strictly increasing. The first \(r\) transitions, whichever
admissible ones are selected, cannot leave for a lower octave. For
\(r\) transitions **and** a further 53 departures take \(K=53(r+1)+1\)
instead. This construction uses changing positive sources.

## Arithmetic support at arbitrary fixed rank

[The Plücker support argument](PLUCKER.md) gives a proposed written
extension of the two-coordinate arithmetic estimate to all maximal
minors, with their common content removed. It uses the p-adic Subspace
Theorem and a fixed Laurent field. Its proof is separate from the Lean
section results. The additional cost of auxiliary columns in the bound
is explicit.

[Collective mismatch costs](MATCHING.md) uses the support bound on
integer difference quotients. Its local height inequality charges
neither the size of the mismatch nor a repeated post-state height.
On a sequence of cuts it keeps a basis of independent directions,
including in clusters. Uniform inclusion probabilities on the
dyadic bases are ruled out when every intervening binary clock has
a positive normalized limit. The cases with unbalanced dependence
remain open.

[Simultaneous polynomial representatives](POLYNOMIAL.md) uses the
[quotient estimate](../arithmetic/QUOTIENT.md) to retain every nonzero
column. [The Wronskian argument](WRONSKIAN.md) uses this to exclude
bounded disagreements under a proper rotation along primitive cycles
of increasing period. [The binary two-basis proof](BINARY_BASES.md)
gives a stronger bound independently, using the p-adic Subspace
Theorem directly. For any fixed number of disjoint agreement intervals
their combined length in odd steps has upper limiting fraction at most
\(2(\gamma-1)/\gamma\), with \(\gamma=\log_2 3\).
[Moving coefficients](SLOW.md) extends the two-basis method to
slowly growing rational sequences and records a cost for using larger
anchors.

## Predecessors and occupation

[The component-floor argument](BASIN.md) gives a proposed written
upper bound below the cube-root exponent for distinct launches near the
minimum of a positive component, with a sparse set of high excursions
allowed. It checks 855 word exclusions by alternative odd predecessors,
then uses a finite four-track count and arithmetic separation.
Importing the stated irrationality exponent bound of three for
\(\log_2 3\) gives positive asymptotic occupation above
\((4+2^{-42})m\) in primitive cycles, where m is the smallest
positive member of the whole predecessor basin. This statement
distinguishes the basin minimum from the minimum along the cycle.
The exact replay instructions are in the linked note.

[Repeated differences](DIRECTIONS.md) uses the actual cycle minimum s
and allows arbitrary predecessor basins. If the fraction of sites
above \((4+o(1))s\) tends to zero along distinct cycles, the proposed
bound on \(\limsup\log p/\log s\) is below 0.397. This argument
allows integer pair differences to have high multiplicities and
controls their representations by applying the same count on earlier
dates. [The Lean file](Direct63Directions.lean) checks the two finite
weighted calculations and the numerical rate. The asymptotic
inequality, including arithmetic separation, is a written proof.

## How crowded can the rotation samples be?

[The frequency calculation](CROWDING.md) accompanies the two rotation
tests in [SPREAD](../arithmetic/SPREAD.md). Unless its four-term count
is already large, neighboring sample frequencies have subpower average
multiplicity, even on each long subinterval in one row. A physical
window under the fourfold hypothesis would then have to concentrate
almost all of its sampled fourth-power Fourier mass on a polynomially
sparse set of frequencies. The rational product step is
[kernel checked](Direct63Cluster.lean). This still leaves the required
upper bound for those exceptional Fourier weights open.

[The uniform calendar alphabet](MASK.md) gives a further local test.
Its fourth Fourier moment over any sample interval of the length in
SPREAD saves a factor of order \(P^{0.399}\) over the complete sum.
The proof uses a two-coordinate p-adic Subspace Theorem estimate and
[three kernel-checked calculations](Direct63Mask.lean) with no axioms.
The bound controls a comparison distribution even if the actual
launches use only a small fraction of its words.

[The weighted pair test](TILT.md) changes both sampling lengths.
For the same physical windows it requires
\(E(P)M_*(P)\ge P^{2.172}\), where \(M_*\) now uses
\(P^{0.718}\) shifts and multipliers through \(P^{1.564}\).
The test keeps pairs agreeing at many letters and takes the maximum
weight on overlapping residue neighborhoods. The
[finite comparison and margins](Direct63Tilt.lean) are kernel checked.
An upper bound on the corresponding rotation counts remains open.

[Short arithmetic progressions](PROGRESSIONS.md) reach the weighted
sampling range by packing near-equal rational products. Using the
irrationality exponent input stated there, the mean multiplicity is
subpolynomial on every interval of length at least \(P^{1.436}\).
It also gives savings on substantial arithmetic progressions. The
[rational packing step](Direct63ClusterBins.lean) is kernel checked.

[Clock discrepancy](DISCREPANCY.md) gives a different necessary
condition under the same irrationality exponent input. On a sequence
of cycles with all but a vanishing fraction of sites near the fourfold
range, the centered partial sums of \(s/x_j\) cannot spend a positive
fraction of dates in any interval of radius \(s^{0.14/3}\). The note
also covers much wider ranges at a smaller radius and gives a joint
test with no occupation assumption. The
[endpoint residue and numerical margins](Direct63Discrepancy.lean)
are kernel checked. The distribution estimate is a written proof.

[Visits above any fixed ratio below four](PARITY_RANK.md) gives
a proposed bound on the length of any consecutive run of odd
cycle states in \([s,Rs]\) for fixed \(R<4\), with s the actual
minimum. In particular, along any sequence of distinct cycles
there must eventually be more than \(s^{0.002}\) visits above
\(Rs\) per least odd period. The proof uses the stated
irrationality exponent input, Dobrowolski's theorem, a rank
estimate for a finite sign string and a four-term recurrence.
The [sign lift, transfer and constants](Direct63ParityRank.lean)
have finite kernel checks. No effective threshold on s or
positive fraction of excursions follows.

[Conditioning on a shorter prefix](PREFIX_SPREAD.md) raises that
count above \(s^{0.0136}\), and above \(s^{0.0036}\) even at
the moving ratio \(4-s^{-0.01}\). It also gives a local estimate
for any segment of distinct odd states. In particular, at arbitrarily
large scales B, for every fixed \(R<4\), the number of consecutive
distinct odd states staying in \([B,RB]\) is \(O_R(B^{0.32})\)
without any irrationality exponent input. The
[local agreement and numerical checks](Direct63PrefixSpread.lean)
are finite formal results. The local estimate is a written theorem
using Dobrowolski's lower bound.

[One exceptional date](SEAM.md) shows a boundary of the
backward argument at ratio four. Four distinct ordinary
trajectory segments can have a single date of three tags
in an arbitrarily long window and matching pair sums on both
sides, yet unequal sums inside. The
[local table](Direct63Seam.lean) is kernel checked. These
segments do not provide four shifts on a common cycle.
