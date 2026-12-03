# Closing the bounded-cycle height interval down to the verified floor

**Proposed theorem with an exact replay.** On the specific bounded alternative of PR205, the minimum s of the nonstandard cycle must exceed 2^65536, using Bařina's external verification below 2^71. The new argument excludes every s from 2^71 through 2^199. The preceding certificate covers the rest through 2^65536. Both arguments treat all profiles and arbitrary common divisors of the odd and raw periods. The alternative in which the trajectory crosses the height ceiling has a separate analysis. [PR205](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md) · [Upper interval and clock bounds](BOUNDED_MINIMUM_INTERVAL.md) · [Bařina, 2025](https://doi.org/10.1007/s11227-025-07337-0)

## Count integers with an admissible past and future

Let L ≤ s ≤ U be a closed subdivision of an octave. Every odd site falls in [L,H], with H=floor((16U+7)/3). A site reached by a valuation-two step lies at or below H₂=4U+2. Divide [L,H] into disjoint intervals [a,b] of integers. Each length-k past of y in one interval prescribes one residue of y modulo m=3^k. Keep a list P of residues of all pasts passing the height tests below. A forward word of length l odd steps, with total valuation E, prescribes one odd residue of y modulo D=2^(E+1). Indeed the affine identity 2^E x_l=3^l y+C, together with oddness of x_l, gives 3^l y+C ≡ 2^E modulo D. Let N_E be the number of forward words passing the tests with grade E.

Fix such a word and write y=v+Dz for its prescribed residue v. The possible integers z lie in an interval containing at most J=ceil((b−a+1)/D) elements. Their residues modulo m must lie in D⁻¹P translated by −D⁻¹v. Therefore their number is at most the maximum number of entries of D⁻¹P in any J consecutive residue positions, including full turns when J>m. Write this maximum as W(P,D,J). Summing N_E·W(P,D,J) over E and over height bins bounds the number p of distinct odd cycle sites. All points of a least-period orbit are distinct. Different past words or forward words can be counted more than once without invalidating the upper bound.

The bound enforces an ordinary integer in a short interval satisfying both radix constraints. It can improve substantially on multiplying two word counts. For example, in the first eighth of the octave beginning at 2^71, any admissible raw-to-odd clock fraction must have reduced denominator at least 72,057,431,991. The replay puts the number of possible odd sites below this value before assuming coprimality or a mechanical word.

## Finite recurrences

At depth j let A be the current total valuation and let Q be the product of the odd corrections on that segment. If its horizon is K then 1 ≤ Q ≤ 3L/(3L−K). This is the same geometric majorant used in the preceding certificate.

* In reverse, the ancestor is y·2^A/(3^j Q). Keep a grade only if b·2^A ≥ L·3^j and a·2^A(3L−K) ≤ H·3^j·3L. Test H₂ at the current site before extending a reverse step of valuation 2. Starting with C=0, update C to 2^e C+3^j on a reverse step of valuation e. At depth k the resulting residue of y is 2^(−A)C modulo 3^k.
* In forward time the site is y·3^j Q/2^A. Keep a grade only if a·3^j ≤ H·2^A and b·3^j·3L ≥ L·2^A(3L−K). Test H₂ at the new site after a step of valuation 2. The recurrence adds counts at the two preceding grades where these conditions permit the transition.

Because H ≤ 7L and Q < 8/7, a realized grade satisfies 1/8 < 2^A/3^j < 8. The code tests a slightly wider grade range. All tests use outward bounds, so paths within the physical strip survive these screens even when their intermediate height is an endpoint.

## Certificate and scope

For each closed interval [L,U] use the proven clock range

    1/(12U) < h/p − log₂ 3 < 1/(2L).

The exact logarithm enclosure and simplest-rational algorithm in the upper-interval certificate give the smallest possible reduced denominator. The checked upper bound for p is strictly below it in every interval. The 128 octaves are split into eighths. Eight eighths receive a further four-way split, giving 1,048 closed cells. The closest comparison is in the last eighth of octave 152. Its upper bound for p is 31,136,893,574,254,747,534,335 and its necessary denominator is 31,150,961,018,190,238,869,556.

The parameter file supplies the past and future word lengths to try. The verifier checks the entire partition and every inequality. The modular products in the NumPy replay split their operands and check a 64-bit bound. All counts summed across words use Python integers. A separate C++/GMP implementation supplied the original parameter search. Independent finite checks reconstructed the cyclic occupancy, modular multiplication, past words and forward classes. These computations do not enumerate trajectories from every integer below the final height. [Verifier](check_mixed_window.py) · [Replay parameters](mixed_window_parameters.txt)

This result makes the minimum on the bounded least-disagreement alternative larger than the stated threshold. Extending the numerical threshold alone leaves that alternative open. The outstanding problem is a uniform exclusion at arbitrarily large heights or a proof that the other, growing alternative always descends.
