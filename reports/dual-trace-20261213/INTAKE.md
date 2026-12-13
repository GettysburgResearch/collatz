# Survey and recovery, 13 December 2026

The working branch starts on main at `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`.
I enumerated 219 remote-tracking references (including symbolic HEAD)
and 196 pull-request heads, 226 distinct tip commits. Recursive tree
listings across those commits contained 18,727 distinct blobs. Classifying
by the last encountered path gave 8,640 Markdown and 2,306 Lean blobs.
This is inventory coverage. I did not check every proof. Source notes
below concern exploratory work.

I checked the following Git trees against the
[recovery record](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/RECOVERY.md).

* [231](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212) has dimer/j190.txt and noether/powers/PowerOrbit.lean.
* [232](https://github.com/GettysburgResearch/collatz/tree/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212) has nine recovered notes and Marked, Uniform and Window in marked/.
* I verified presence. The earlier compilation receipts and mathematical
  claims have their original scope. Unwritten work cannot be recovered by a Git survey.

The main comparison sources for the finite determinant project are
[PR 180, grouped cycle product](https://github.com/GettysburgResearch/collatz/blob/7cfd911d35382d9d3bc988060ba88ade78a4267e/research/closing-step-20261123/CYCLE_RESOLVENT_BRIDGE.md),
[PR 182, counting](https://github.com/GettysburgResearch/collatz/blob/a7fd3ac9e5bff7412858df23d776bb847e9c1371/research/whole-repo-round3-20261123/GLOBAL_ORBIT_COUNT.md),
and [PR 237, two traces](https://github.com/GettysburgResearch/collatz/blob/c94fe436ec675082be44a27f914552f376fce88f/research/delayed-parity-20261212/poles/TRACE.md).
I also checked the two additional commits through
[PR 237 at intake of pull-request heads](https://github.com/GettysburgResearch/collatz/tree/a4c5c7fde87173115717387793fd82f5c66a6b0f).
The main development below uses no predecessor density input.

[Lichtman's manuscript](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
treats polynomials over finite fields of sufficiently large odd characteristic power.
Section 2 cancels a common boundary in two descriptions of a trace
difference, and gets control of eigenvalue moduli and multiplicities
from different descriptions. Here the boundary is a family of ordinary
integer trajectories crossing the top of a finite graph. The comparison
uses congruences, real ordering, and the parity permutation. No theorem
on primes over function fields, announced abc result or external
formal verification is assumed for this argument.
