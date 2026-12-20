# Opposite clocks, finite images and merger counts

**PROPOSED, 20 December 2026.** All notes use the shortcut
$T(2a)=a$, $T(2a+1)=3a+2$. Each gives its own hypotheses
and links to the source claims. No positive counterexample,
cycle exclusion or proof of convergence is claimed.

| Question | Note |
|---|---|
| How many ordinary launches can give **one** answer at any deadline, even beyond the input length? | [Largest](LARGEST.md) gives a three-regime exponent, allowing a simultaneous exact odd clock. |
| How many answers have a given multiplicity? | [Multiplicity](MULTIPLICITY.md) gives the whole exponential spectrum through the input length by transferring a trit law. |
| How many different answers survive for a very long time? | [Images](IMAGES.md) gives a finite upper bound, an exact relation between eventual counts with and without the odd clock in an escape, and necessary linear and quadratic lower bounds. |
| Could the opposed witnesses of PR 249 have small differential clocks? | [Witnesses](WITNESSES.md) gives a power-saving exceptional set and a one-partner obstruction. |
| What if both relative clocks are limited independently? | [Corners](CORNERS.md) gives an exponent in terms of minimum clocks. A possible excess without a meeting deadline would force very late mergers. |
| When is a specified shell with a specified deadline as large as the limsup exponent? | [Contact](CONTACT.md) gives a test at one intermediate phase. |
| Can a finite count alone certify arrival at one? | [Counts](COUNTS.md) gives a two-congruence threshold with a small integer certificate based on PR 250. |

Run both finite checks with Python 3.11 or later, from this directory.

~~~sh
python3 -B check_contacts.py
python3 -B check_witnesses.py
~~~

These recompute the finite lower bound and compare identities on
small instances. They do not certify the cited analytic estimates.
In particular no upper bound forcing the eventual image counts
below the necessary thresholds, or covering the opposed
candidates at unbounded scales, has been obtained.
