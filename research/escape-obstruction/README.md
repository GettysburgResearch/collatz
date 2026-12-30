# Ordinary escape, inverse rows and delayed parity

**Explore · PROPOSED, source-qualified.** These are research
arguments for review. The ordinary escape question remains open.
No estimate here excludes one distinguished exceptional integer,
and no assertion about excluding all nontrivial cycles is made.

The two routes are independent. The first keeps the actual
positive integer at each trit address and identifies the
component masses that would remain in the limit. The second
forces a long interval of fair parity statistics from entropy
information, including for a prescribed exterior of letters.
A separate construction tests a proposed route through extremal
inverse families.

## 1. Ordinary representatives and entropy

For this route use binary logarithms, $\gamma=\log_2 3$ and
the shortcut $T x=(3^e x+e)/2$, $e=x\bmod2$, on positive
integers. $Q_m$ counts odd departures in the first $m$ steps.

Start with [Height §3](Height.md) for a counting consequence.
For each $\epsilon>0$ and compact interval in $(0,1)$ there
is $\eta>0$ such that at any grade $k$ with $k/m$ in that
interval, among the $\binom mk$ ordinary representatives
$1\le X<2^m$ of grade $k$, at most $\binom mk 2^{-\eta m}$
have
$$
               T^{m+\lfloor\gamma k/(1-\gamma/2)\rfloor} X
                              >2^{\epsilon m}
$$
for all sufficiently large $m$. This includes grades giving
positive multiplicative drift up to date $m$. The same note
addresses arbitrary upper integers and exterior parities,
and the information in leading ordinary digits after revealing
the last parity letters.

The proof order is as follows.

1. [Windows](Windows.md) gives an adaptive replacement inequality
   with arbitrary block references and a predictable grouping of
   binary digits. Its full-strip entropy gain is also a consequence
   of the earlier [Curvature][curv] result. The role here is the
   different proof and the reusable conditional inequality.
2. [Later §§2–5](Later.md) moves the observation to later times.
   A short additional coordinate in the Subspace Theorem records
   the ignored rounding interval. [Later §6](Later.md) uses the
   running minimum of the limiting log multiplier so suffix
   growth need not be assumed in advance.
3. [Erasure](Erasure.md) gives the general theorem, strengthening
   the supercritical conclusion of Later. It uses both binary
   and ternary groups and allows a random grade profile.
   Saturation in a proportional interval means conditional entropy
   within $o(m)$ of the local stationary entropy ceiling even with
   exterior parity letters and the complete upper integer given.
   Almost every ergodic component of the local law must have
   positive entropy. Then fixed-word frequencies are fair in
   cumulative counts up to $o(m)$ error throughout the next
   $\gamma Q_m/(1-\gamma/2)$ dates. A separate sufficient condition
   uses entropy of the terminal trit residue.
4. [Height](Height.md) uses the conditional estimate of Erasure §4
   at a shortened horizon, before removing the conditioning.
   This is essential for the leading-digit conclusion.
5. [Strip](Strip.md) treats proportional missing intervals on a
   long bounded-height segment, with either ordinary digits or
   parity letters outside the interval given. The comparison
   factor and entropy loss are uniform in the fixed length
   proportion. No positive entropy component assumption is needed
   in the fixed strip. The result still allows a population where
   small erased intervals are determined by the exterior.
6. [Return](Return.md) gives an exact ordinary counterexample to
   a local strengthening when the erased proportion tends to zero.
   The first $l$ parity letters of a saturated family can repeat
   exactly just after date $m$ when $l=o(m)$. This does not refute
   a discrepancy bound allowing $o(m)$ errors.

The shared arithmetic inputs are [Observation][obs],
[Replacement][rep] and [Channel][chan] at the base revision,
with the finite-place rational Subspace Theorem as used there.
The above files specify the modifications. No quantitative
height cutoff from that theorem is used or supplied.

## 2. Biased and complex trit rows

Here use natural logarithms, the odd return
$\Phi x=(3x+1)/2^{v_2(3x+1)}$ and the unique positive odd
representative below $2\cdot3^n$ of each address modulo $3^n$.
An escaping component consists of positive starts whose
trajectories meet a common nonrepeating ray, allowing time
shifts. The normalization of $H_C$ in [Landscape §1](Landscape.md)
uses the weighted mean over all positive integers in a component.

* [Expansion](Expansion.md) gives the finite biased law and
  all-order expansion in absolute sum norm. Its record split
  separates a uniformly controlled source term from the
  contribution of long records.
* [Landscape](Landscape.md) identifies the leading profile for
  varying small real tilts, with periodic endpoints retained.
  For positive tilts with $n\lambda\to\infty$, the limiting
  exceedance function in (9) recovers all $H_C$ with multiplicity.
* [Frequencies](Frequencies.md) gives the complex profile on
  the fair geometric-gap law. Formula (12) uses a sum of
  absolute values **after** internal phases at each lag have
  been combined. The integrated resonance formula (16)
  detects component powers without a real change of bias.

These use the proposed inputs of [PR 246, Transfer][transfer],
[Diagonal][diagonal], [Slices][slices] and [Flux][flux], pinned
in the respective notes with formula numbers. This route does
not depend on the entropy route. The unresolved step is to
preclude the surviving component contributions. Neither
sparseness of the record starts nor decay at Haar-typical
addresses does this.

## 3. Why partition tests alone do not exclude extremal masks

[Cascade](Cascade.md) gives a deterministic countermodel to
an attempted contradiction from [Packets §1][pack].
A four-child refinement gives density fluctuations on nested
scales. The partition inequality holds uniformly even for
arbitrarily many cuts, and the conditional active biases and
the ordinary sumset bound can be realized by parity words.
The cyclic trit sumset bound remains a separate arithmetic
constraint. The example does not assert that a flat inverse
family attains its proposed upper bound.

## 4. Replaying the finite checks

From the repository root use

~~~sh
for file in research/escape-obstruction/check_*.py
do
  python -X utf8 -B "$file" || exit 1
done
python -X utf8 -B tools/validate.py --regressions
~~~

The seven scripts check finite identities and constructions.
In particular [check_coalescence.py](check_coalescence.py)
computes the exact date of Height §3, filters by an integer
suffix condition, checks the endpoint diameter at each added
grade, and verifies the same-grade collision classes after
reducing or lifting the upper integer by multiples of the
relevant power of two. Its finite sample need not have a
small exceptional fraction.
These checks do not verify the cited research inputs, asymptotic entropy
arguments, transfer estimates, Subspace Theorem or ordinary
Collatz conjecture. The repository validator is a separate
integrity and regression check.

[curv]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Curvature.md
[obs]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/compression/Observation.md
[rep]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/compression/Replacement.md
[chan]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/cycle-pressure/Channel.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[diagonal]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[slices]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/SLICES.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[pack]: https://github.com/GettysburgResearch/collatz/blob/6f306cac595ebc5741d269ac1c06cdcf44970d02/research/cycle-obstruction/Packets.md
