# Checkpoint 9: closed ordinary real supports and arithmetic comparisons

**Prior-work correction added at checkpoint 10.** The closed-support
conclusions below were already proved in PR193, and PR212 already had the
universal simple-segment version. PR193 also had the unit grade topology
and the all-dilation exponential class floor used in the next checkpoint.
The coordinator has now read those exact primary repository files. The
finite-source singular-mixture and sibling-carrier argument here is a
different reconstruction; no priority is claimed for the nullity
conclusions or for removing Weaver175's positive-length premise. See
[checkpoint 10, section 1](CHECKPOINT_10_REVIEW.md) for the exact source
pins and the distinction from the new finite-scale work.

The nine-hour pass remains active through **21:31:15 UTC on 28 November
2026**. No complete Collatz proof is established. This checkpoint preserves
six author commits after independent reconstruction. The principal result
extends nullity from a probability-one carrier to the entire closed real
coding set at every positive ordinary root, including exceptional rays.

All research paths below are relative to
`research/astra-global-pursuit-20261128`. VERIFIED means a reconstructed
written deduction with the stated external inputs. It is not a claim of
new analytic Lean verification.

| Author commit | Reviewed files | Verdict |
|---|---|---|
| ed740735264f971c4ebcf13f355bf722d60ad2cd | wild/SIBLING_CLOCK_SEPARATION.md | VERIFIED; the necessary positive-source clock budget and the negative-cycle calibration have distinct scopes |
| 8d1f25561fa3651767c640d510d6ce75d8fe9a7e | arithmetic/TERNARY_CYCLE_INTERSECTIONS.md; its exact checker | VERIFIED; cycle intersections and finite carry identities do not identify physical parity with a rotation word |
| 4134878150cac0e3e8417581da83f0312498f5b5 | dynamics/STATIONARY_MASS_AND_MAXIMUM_GAIN.md | VERIFIED with the stated inverse-density and Haar inputs; the large finite horizon is an outside certificate |
| b6fc24de7046cdadd845ddfc8641ce38e07b248c | dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md | VERIFIED with the minimum-cell singularity and pinned bounded-intercept density floor |
| b604af473a0a0952a0910aeb9f1340675c8ebafa | all-component strengthening in the same support note | VERIFIED; the uniform physical cutoff is essential to closing the union |
| ee668dda189ac3f2668ec7892a5fc751c228b5ae | wild/CLOSED_MARK_AT_NATIVE_MESH.md | VERIFIED with the fixed-total bounded-intercept word floor |

File hashes, finite replay counts, source pins, and formal scope appear in
[CHECKPOINT_09_EVIDENCE.json](CHECKPOINT_09_EVIDENCE.json).

## 1. Every positive ordinary root has a compact null real coding set

For the odd map U, fix a positive odd root a. For a finite first-hit inverse
word of depth q and total exponent S, write

    A = 3^q 2^-S,    R = a - A v,    f_a(v) = A v/a = 1-R/a.

The empty word is included. The closure of all such R is compact and has
Lebesgue measure zero. The closed set allowing repeated visits has the
same nullity. Thus the real coordinate of **every** legal infinite inverse
ray is in a compact null set, without a frequency or typicality hypothesis.
For a unit root these closed sets have Hausdorff dimension one; a nonunit
root has only the empty inverse word.

The coordinator reconstructed the following argument, including the two
places where ordinary positivity is needed.

### Singular subsequential laws

Normalize empirical f_a measures in the first-hit ancestor cone by the
full ordinary source cutoff, not by a selected sample. Take any weak
subsequential limit. Every contributing source has a forward global
minimum r at most a. There are only finitely many such r. On its minimum
cell, first-hit multiplicativity expresses f_a as a fixed positive
multiple of f_r. The factor depends on which of a and r is first reached;
only actual directed segments are used. A restricted empirical measure is
dominated by the full minimum-cell empirical measure. Weaver 175/v1's
singular cell laws therefore imply that every subsequential f_a law is
singular. Zero-density cells contribute zero. The argument does not need
uniqueness of the whole first-hit empirical limit.

### Every finite edge carries a uniform amount of ordinary mass

For an actual edge x to y=U(x) before the first hit of a, set

    I_x = [f_a(x), f_a(y)],    |I_x| = f_a(x)/(3x).

Among the first six sibling parents
`z=4^ell x+(4^ell-1)/3`, choose a unit nonperiodic z. Four of these
six are units, and at most one can be periodic. Moreover `4x+1<=z<=C x`.
An ancestor arriving at z cannot have hit a earlier, since that would
make z periodic. The pinned bounded-intercept carrier has lower natural
density at least `c/z` and correction beta at most one half. Its points
satisfy

    f_a(v)/f_a(y) = (3z/(3z+1))(1-beta/z)
                  >= (3z-3/2)/(3z+1)
                  >= 3x/(3x+1).

They all lie in I_x. Portmanteau for this **closed** interval gives
`mu_a(I_x)>=c'/x>=c''|I_x|` for every subsequential law. No assertion about
an open-interval liminf is substituted for the required closed-set bound.

### The whole closure is null

Outside a countable set, any point t of the closed mark set is approached
from below by actual marks. Follow each corresponding finite ordinary
path toward a and take its edge crossing t. The lower endpoints approach
t. Those edges eventually leave every finite set of ordinary sources,
so their lengths tend to zero because `|I_x|<=1/(3x)`. A centered interval
of radius |I_x| contains I_x and has measure at least a fixed multiple of
its length. Therefore the upper symmetric derivative of mu_a is positive
at almost every point of the closed mark set, apart from the stated
countable exceptions. A singular finite measure has derivative zero at
Lebesgue almost every point. The closed mark set must have length zero.

If a is periodic, all-visit words consist of a first-hit word followed by
whole laps. In the complement coordinate a-R, these are powers of the
cycle product times the first-hit set. That product is less than one.
The countable union has only the additional accumulation point a, so its
closure is still null. The previously proved dimension-one canonical law
gives the dimension statement. Infinite-ray coordinates are limits of
finite-prefix coordinates already in the closed set.

### Comparison with prior scope

[Weaver 175/v1](https://rstation.ai/problems/collatz/papers/175) proves a
common null carrier for rays with the specified geometric frequencies
and mean two. Its Theorem 2 and final discussion leave positive length
of the full closed root support as a premise that would force very slow
terminating paths. The coordinator checked that source directly. The
present closed-support result removes that premise at every positive
ordinary root, subject to the stated outside inputs. This is stronger
than repeating the earlier typical-ray singularity theorem.

It also applies to the known basin of 1. Nullity alone therefore gives
no contradiction to an escaping component.

## 2. The support remains closed and null across all escaping components

On an escaping component put `F(v)=v/xi(v)`. A source with
`F(v)<=1-epsilon` must visit some positive odd a below an absolute
`B(epsilon)`: otherwise the distinct-orbit reciprocal packing estimate
makes the product defining F too close to one. At that visit,
`F(v)=F(a)f_a(v)`.

This is a finite root cover away from one. Crucially, B depends only on
epsilon, not on the component. The closure of the union of all escaping
F-values strictly below `1-epsilon` is therefore covered by finitely many
constant multiples of the closed null rooted sets. Adding the periodic
value zero and the possible endpoint one preserves nullity. Taking the
countable union over epsilon proves that the **global closed set** is
null. A bare countable union of component null sets would not prove this
claim; the uniform physical cutoff supplies the missing closure step.

A bounded complementary gap has a finite ordinary cut. If `(u,v)` is
such a gap and t is inside it, every source crossing t has an edge of
length at least `v-u`, hence `x<=1/[3(v-u)]`. These crossing sources form
a finite antichain and every source below the cut first crosses one of
them. At a periodic root its cones are stopped before the first root
hit; unrestricted recurrent basins cannot be used. The distribution and
barrier profiles are consequently locally constant on a dense open set.

## 3. Null support has substantial local thickness at the native mesh

The bounded-intercept word floor gives, at every escaping unit a and
at sufficiently small `h<=c/xi(a)`, the lower bound

    |E_r intersect [F(a)-h,F(a)]|
      >= c h / sqrt(1+log(h/r)),      0<r<=c h.

To reconstruct it, choose a legal unit sibling whose reciprocal corrected
height is comparable to h. Legal exponents have bounded gaps, so all
comparison constants are uniform. At that sibling, a central depth k
and total `2k` produce at least `c(4/3)^k/sqrt(k)` distinct ordinary
sources with bounded correction. Their marks have exact spacing at least
twice the reciprocal corrected-height mesh. Choose k so this mesh is
between r and `4r/3`; disjoint small neighborhoods give the bound.

At a fixed large ordinary root, about `sqrt(log(1/r))` different central
grades each give one such row at mesh r. Distinct grades have distinct
sources, but their real marks can crowd each other. Their integrated row
count has a positive lower bound. Because the complete closed support is
null, the mean number of these rows overlapping its r-neighborhood must
grow without bound. This conclusion identifies actual cross-grade
crowding; it does not convert the lower neighborhood bound into positive
length or an escape contradiction.

## 4. Disjoint sibling cones give a necessary native-clock summability

For an escaping forward unit ray, let D_j be its total exponent and let
`m_j(z)` be the least total exponent of a legal unit inverse word of exact
depth j. For its sibling `z_{j,ell}`, put

    b_{j,ell} = 2 ell + m_j(z_{j,ell}) - D_j.

These skipped sibling cones are pairwise disjoint. A selected shortest
ancestor has size at most `(4/3)xi(a)2^b`; the uniform ordinary
predecessor floor and finite-antichain additivity imply

    sum_(j,ell) 2^-b_{j,ell} < infinity.

A logarithmic upper bound for the best b on a positive lower density of
dates would contradict this necessary condition. No such bound is
claimed. Simply replaying the original word backward from a sibling is
integral precisely when `3^j` divides ell, by the exact numerator and the
valuation of `4^ell-1`; integrality alone does not guarantee a unit end.

The negative fixed point -1 gives a rigorous obstruction to a universal
modular shortcut. Distinct negative inverse paths satisfy a uniform
reciprocal packing bound, forcing
`b_{j,ell}>=j log_2(3/2)-O(1)` uniformly in ell. Counting sources by their
first hit of -1 also controls the excess beyond this linear term. The
note explicitly credits the related negative-cycle optimization in
[Weaver 108/v1](https://rstation.ai/problems/collatz/papers/108).

## 5. A second exact projective geometry for cycles and carries

The signed shortcut map has the exact coordinate identity

    2|2T(n)+1| - sign(2n+1) = 3^(n mod 2)|2n+1|.

On the ternary projective circle this is a fixed rotation followed by a
signed jump. The positive and negative jump cells have disjoint integer
types and triadic dilates with laminar interiors. Their endpoint weights
are one half, including each endpoint of a double contact.

For two cycles, telescoping a symmetric-floor potential expresses the
crossed period/odd-count determinant as a weighted containment or
intersection number. For positive cycles the determinant is the same
integer already measured by the dyadic lamination in pinned PR221.
Against the standard cycle it is `2q-t`. Opposite signs give nonnegative
weighted intersections. The coordinator checked signs and endpoint
conventions, including the zero and negative-one fixed points.

At an admissible even cut, an exact ceiling identity decomposes physical
odd count into an integer-height coboundary plus a binary carry count.
On high enough fixed-length segments the carry word is a mechanical
rotation word. On an actual escape it differs from the limiting rotation
word only by isolated `01` to `10` swaps, with gaps between swaps tending
to infinity and total discrepancy at most one. The physical parity word
retains the height coboundary and is not asserted to be Sturmian.

The exact checker passed normally and under Python `-O`, with identical
counts: 20 ordered cycle pairs, 1,536 signed segment identities, 3,207 cut
sums, 1,528 complete carry words, 2,920 finite swap controls, and 3,299 swap
hits. The finite swap amplitudes are freely chosen controls, not claims
that an escaping ordinary trajectory was constructed.

## 6. Stationary inverse mass can greatly exceed its largest gain

For a fixed ternary cylinder, let W_m be total inverse weight and B_m
the largest gain up to depth m. The complete ordinary harmonic trace h
has a uniform lower bound proportional to W_m on every completion. At
least three quarters of its large ordinary completions have complete
maximum gain

    G <= 2 max(B_m, sqrt(B_m W_m)),

with a sharper second-moment version. Repairing nonunit endpoints by a
two-division sibling gives the lower mass bound. Conditioning ternary
Haar at the exact depth and using its inverse-gain tail gives the upper
bound. Passing to ordinary sources uses a late **all-clock image union**,
not an estimate for the single image at the truncation clock.

Consequently a universal bound on `W_m/B_m` is equivalent, up to explicit
constants, to a universal bound on `h/G` for positive ordinary units.
Critical balanced words have linear forced stationary mass. The outside
division-minimality certificate in
[Weaver 139/v1, Theorem 5](https://rstation.ai/problems/collatz/papers/139/v1)
gives `B_m=1` through `M=114186137064`. The source-intercept spacing bound
controls the second moment by `(m+4)/3`, giving actual positive ordinary
completions with `h/(alpha G)>11000` at that finite horizon. The exact
integer margin for this final inequality is positive and is recorded in
the evidence file.

The coordinator checked the primary source statement and the Haar tail
in [Weaver 178/v1](https://rstation.ai/problems/collatz/papers/178/v1).
The enormous outside finite certificate was **not replayed locally**.
This ratio is h/G, not h/y; the claim does not establish a large cyclic
atom or resolve the conjecture.

## 7. Verification scope and continuing work

The bounded-intercept ordinary carrier used above is pinned to PR221
commit `41d227c97dc6614f904d20c3b6529dbed57ecf7a`, file
`research/astra-nine-hour-resolution-20261128/analysis/ESCAPE_ENDPOINT_MASS.md`.
The coordinator read and reconstructed its construction from the named
fixed-total word floor: a fixed large legal prefix gives correction at
most one half, and a central window of order square-root depth supplies
a uniform `c/z` lower density. Nonperiodicity makes the sources from
different depths distinct. The underlying published word floor remains
an explicitly identified outside analytic input.

There is no new local Lean compilation in this checkpoint. The thirteen
previously displayed local roots remain the formal receipt. Source
inspection, written reconstruction, finite exact replay, and outsider
certificate reports remain separate categories.

The full closed-support theorem makes a new global constraint available.
The team is pursuing its interaction with the unbounded forward ray,
source arithmetic, and cycle geometry. A generic null support, local
thickness, or a singular measure alone cannot settle Collatz, since the
known terminating basin supplies calibrations of those phenomena.
