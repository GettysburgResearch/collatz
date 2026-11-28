# Checkpoint 17 — one prescribed barrier and true conditional clock bridges

The requested nine-hour pass remains active through 21:31:15 UTC on
28 November 2026. This checkpoint records four independently reconstructed
written arguments. They do not prove Collatz. No new finite computation
or local analytic Lean compilation is claimed in this checkpoint.

## 1. A sharp scalar peak on every actual escape-record end

[SHARP_ESCAPING_RECORD_ROWS](../../research/astra-global-pursuit-20261128/wild/SHARP_ESCAPING_RECORD_ROWS.md)
retains the canonical corrected height `P`, an escaping component `C`,
its grade charge `H_C`, and `D=log(4/3)`. The entire all-integer cell
at height `p=P_0 3^(-d)2^l` consists of odd cells at heights `2^(-b)p`.
The fixed-component local limit and summation over `b` give, centrally,

\[
 \mathcal N_C(p)=2H_Cp\,g_d(l)+o(p/\sqrt d).
\]

The factor two is from actual initial powers of two. It is not a
change from odd-relative to all-integer density without counting those
sources. Fixed `b` uses the shifted local limit. The intermediate
dyadic tail is bounded by the absolute local upper; the final tail has
only `O(sqrt p)` possible integers.

Since `log p=Dd+O(sqrt d)` centrally and the maximum geometric atom is
asymptotic to `1/sqrt(4 pi d)`, the exact all-cell peak is
`H_C sqrt(D/pi)` in the normalization `sqrt(log p)/p`. Off-central
cells vanish at this scale, including large clock-to-depth ratios.
Every first-up common row at a high record lies in one whole source
cell with `p<= (1+o(1))y/H`, which proves the sharp upper for all
barriers and clocks.

For attainment at every record, fix one central cell temporarily. It
has finitely many ordinary members, all merging into the chosen spine.
At every sufficiently late strict record, one threshold exceeds all
their pre-merger maxima and is first reached there. A common corrected
height determines both clock exponents uniquely. Let the central cell
advance slowly enough to keep these finite-population statements true.
This gives attainment on every record with a moving barrier tending
to infinity and `y/H` tending to infinity.

The physical normalization is `H_C=(D/2)b_C`, where `b_C` is the
unnormalized all-integer mean of the survival correction `F=x/P(x)`.
The coordinator read Weaver12's primary equations (23)–(26): the fixed
nonperiodic root trace is `(D/2)r beta_r`. Division by `P(r)` removes
the terminal correction. Initial even divisions preserve `F`, and
the precursor sets exhaust the component as the fixed root advances.
The source's external profile and density hypotheses remain in force.

## 2. Every individual first-up row at one prescribed threshold

[EXACT_FIRST_UP_RECORD_ROWS](../../research/astra-global-pursuit-20261128/wild/EXACT_FIRST_UP_RECORD_ROWS.md)
is stronger than tuning a threshold in an open interval. Let `P_i`
be the corrected heights of successive strict records. For a row with
multiplier `A=3^q 2^(-t)`, source height `p=P_i/A`, and `X=y_i/H`,
the exact asymptotic is

\[
 M_H(y_i;t,q)=
 {\bf1}_{P_{i-1}<Hp\le P_i}(1-p_H)\mathcal N_C(p)
 +o_C(X/\sqrt{\log X}),
\]

uniformly as both the record index and `X` tend to infinity, with
`H<=A<3H/2`. Here `p_H` is the ever-crossing probability for the fair
raw parity walk, with equality included at the threshold. Outside
the displayed overshoot range the actual row is empty. The error is
additive, so no relative asymptotic is asserted when a very narrow
record gap contains no relevant height cell.

### Why a selected exact clock does not hide late pre-merger crossings

At a fixed nonperiodic odd root `r`, take a central root row of depth
`n`, total `s`, and nominal height comparable to `exp(Dn)`. For a
small fixed `k` proportional to `n`, an event inspecting the first
`n-(B+1)k` outward gaps has restricted gain at most

\[
 C_r n^{-1/2}\Pr_{h,r}(E)+O_r(n^{-2}).
\]

The proof retains the actual event as a true-future tag in a physical
multi-trit transfer. The buffer `Bk` is chosen large enough to pay
for all `k` retained ternary digits; a two-block shorthand would not
justify that precision. The small clock fraction is chosen afterward
to fit the physical source theorem. The transported endpoint fixes
the remaining first-hit depth, clock and tag, because `r` is
nonperiodic. This preserves the joint summed error rather than paying
one error for each possible event or residue.

The recent `k` gaps supply the geometric convolution. Its largest
atom is `O(n^(-1/2))`. The tag's unrestricted depth mass is bounded
by its canonical probability using the universal positive-unit floor
and one final inverse edge. Removing that last edge explicitly handles
nonunit leaves, which have no canonical continuation. The word
truncations keep actual positivity and exact residue legality; their
ordinary source error is smaller than the central row scale.

The canonical inverse growth law now controls a whole remote maximum
without any quantitative convergence rate. At outward dates at most
`n-(B+1)k`, corrected heights have logarithm at most
`D(n-(B+1)k)+o(n)`, while the source height has logarithm
`Dn+O(sqrt n)`. Raw states inside an odd gap are at most `3/2` times
its initial corrected height. Thus a late pre-root upward crossing
belongs to an event with canonical probability tending to zero, and
the displayed estimate makes it negligible in this same exact row.

The early source portion is governed by the already reviewed actual
cell prefix bridge. Its fixed initial segments approach fair raw
parity, conditional on the initial even run. Its remaining initial
tail is uniformly negligible by negative logarithmic drift and a
bounded conditional-kernel ratio. These arguments are uniform in
the threshold: a fixed initial horizon has only finitely many
threshold-induced events. The proportions of the initial even runs
are `2^(-b-1)`, recovering the unconditioned fair probability `p_H`.

Choose a sufficiently late fixed merger root. The full-cell population
missing it has arbitrarily small critical-scale mass by Checkpoint16.
After reaching that root, the exact first-crossing test is simply
`P_(i-1)<H p<=P_i`. This proves the row formula while retaining the
ordinary native path throughout. Dynamics independently obtained the
remote-event transfer by the marked heat argument below.

### The sharp fixed-threshold limsup

For every single prescribed `H>1`, the limsup on the component is

\[
 (1-p_H)H_C\sqrt{D/\pi}.
\]

At records with a fixed positive logarithmic gap, select near-central
cells whose heights approach `P_i/H` from below. The irrational rotation
of `d log_2 3` gives the needed height phase in a growing window of
width `(log P_i)^(1/4)`, still negligible relative to the central
clock width. The positive record gap then includes the selected cell.
If all record gaps instead tend to zero, assign each exact central
height `P_0(4/3)^d` to the first record above `H` times that height.
Its overshoot tends to zero. These alternatives supply the lower
matching the sharp upper.

Checkpoint16's finite-ray theorem upgrades this to the global formula

\[
 \limsup_{y\to\infty}
 \frac{\sqrt{\log(y/H)}}{y/H}M_H(y)
 =(1-p_H)\sqrt{D/\pi}\sup_{C\,\mathrm{escaping}}H_C.
\]

The empty supremum is zero. The fair gain martingale gives
`p_H<=1/H`, so any escaping component makes this positive, even at
the one fixed choice `H=2`. The formula identifies what a vanishing
estimate would prove; it does not establish that estimate.

## 3. Brownian bridges in true fixed-root rows

[ORDINARY_EXACT_CLOCK_BRIDGES](../../research/astra-global-pursuit-20261128/dynamics/ORDINARY_EXACT_CLOCK_BRIDGES.md)
proves a functional Brownian bridge for the entire outward clock,
under equal counting of genuine odd sources in one exact central
row at any fixed positive odd unit. A weak unconditioned limit alone
would not justify conditioning on a lattice atom of mass `N^(-1/2)`.

For a nonperiodic root, the stronger comparison is uniform over every
bounded mark `Z` of the first `k=floor(alpha N)` outward gaps:

\[
 W_{N,s}[Z]=h(a)\mathbb E_{h,a}
       [Zg_{N-k}(s-S_k)]+o(N^{-1/2}).
\]

Insert a buffer of `N^eta` gaps with `eta<1/4`. The exact marked
recursion thereafter is free geometric convolution plus signed
forcing. Physical source mixing retains the entire marked history,
because the exposed forward segment is separated from that history
by the buffer. Nonperiodicity makes each remaining hit unique.
Small sources occur at only finitely many depths. Very high octaves
whose depths are too short have exponentially small unsigned mass.
The resulting forcing has total norm `o(1)`, uniformly over the marks,
and a rapid bound at nominal heights at least `exp(bN)`.

Early forcing pays the remaining kernel maximum `O(N^(-1/2))`.
Late forcing either lies at high nominal height, where the rapid
bound applies, or has too little remaining clock to reach the final
central height, where a geometric Chernoff bound applies. The short
buffer has centered total `o_P(sqrt N)` by canonical functional
tightness and a direct last-gap tail. Its removal therefore costs
`o(N^(-1/2))`, even for arbitrary bounded marks. This gives the
comparison in total variation on the whole initial macroscopic history.

The local Gaussian factor tilts canonical Brownian motion into the
bridge with the observed endpoint. Tightness near the source end
uses the true recent-prefix comparison at the fixed first-hit root;
an exponentially rare maximal-fluctuation event remains rare after
the stated exact-row normalization. For a periodic root, discard
arbitrarily long initial cycle laps and condition on finitely many
exit prefixes. Their geometric canonical tail and shifted fixed-root
local limits reduce to nonperiodic roots. The result includes `a=1`.

## 4. Moving roots retain their actual trunk, and a positive calibration

[MOVING_EXACT_CLOCK_BRIDGES](../../research/astra-global-pursuit-20261128/dynamics/MOVING_EXACT_CLOCK_BRIDGES.md)
gives the corresponding bridge after an actual escaping root's
deterministic reversed trunk. At `a_j=U^j a_0`, use depth `j+N`
and total `E_j+s_N`, with `s_N` central at `N`. The full-component
cell law bounds the count above; the fixed-root law at a late fixed
`a_b` bounds it below by sources copying the whole native path back
to `a_b`. Their leading charges agree as `b` advances. This squeeze
works for arbitrary relative speeds of `j,N`. It leaves an `O_P(1)`
clock discrepancy along the initial trunk and the Brownian bridge
afterward. It does not randomize the trunk.

The separate unconditional calibration is ordinary and positive:
at every sufficiently large `N`, every odd `y=-1 mod 3^N` has
central row `(N,2N)` whose outward word begins with at least `cN`
ones with probability at least `1-exp(-c'N)`. In particular one may
take `y=2*3^N-1`. Thus uniform fixed-root bridge conclusions on
depths of order `log y` are false.

The proof uses the signed root `-1` only to count a congruence class.
Its repeated one-gap loop amplifies gain. A fixed departure to `-11`
is followed by long blocks with totals just above twice their length.
The selected fixed-total floor gives a uniform block lower. If a
block ends at a nonunit, increasing its final gap by two makes its
new endpoint a unit; the next block removes that excess from its
requested total. Leave the final block unrepaired. This bookkeeping
gives exactly `2N` total and an exponential lower for the central
row. The pinned signed first-hit bound makes paths with only a short
initial loop exponentially negligible. Legality depends only on
the terminal ternary residue, and every integral inverse from a
positive odd target remains positive. The same word distribution
therefore occurs in the stated positive rows.

The coordinator opened the primary selected-floor equation (39) of
Weaver12 and used the already read PR221 signed first-hit bound at
commit `96b55be5efe90dfdae0892a2e49de6b287ae8b8b`. Wild independently
reconstructed both bridge notes, including the block excess repair
and the ordinary congruence transfer, and found no gap.

## Verification boundary

This checkpoint records written reconstruction, not a new numerical
certificate of asymptotic statements. Its [source receipt](CHECKPOINT_17_EVIDENCE.json)
pins the four author commits and final note hashes. The sixteen earlier
displayed locally compiled Lean roots are unchanged. External analytic
inputs and outside-reported formal claims have not been silently
promoted to local Lean verification.

The team continues testing direct exclusions on the finite ordinary
escape rays, positive analytic identities, and the common cycle/escape
ladder statistic until the requested deadline.
