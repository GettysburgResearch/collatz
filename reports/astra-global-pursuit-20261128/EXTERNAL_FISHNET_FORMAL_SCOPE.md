# Scope of the outside fishnet Lean artifact

Retrieved on 28 November 2026:
[software record](https://zenodo.org/records/21960729),
[complete 323-line Lean source](https://zenodo.org/records/21960729/files/CollatzProof.lean?download=1).
The record identifies Lean 4.33.0 and lists MD5
`8a01a91a5ee927b346a1d4916924a961`. The coordinator read the complete
displayed source. Its outside build was not replayed.

The exported declaration named `CollatzConjectureIsTrue` concludes only
that the natural number supplied by the uninterpreted function
`traj_len` equals some natural number. Its witness is that same value.
It contains no assertion that an actual Collatz iterate reaches one.

Separately, `nR_bounds_for_gt1` assumes that a natural power of two lies
strictly between three and four whenever `x>1` and `x mod 4=1`.
Taking `x=5` satisfies both premises, while no natural number lies in
that interval. Thus the displayed axiom is inconsistent, independently
of the trajectory definitions. Several further substantive statements
are also declared as axioms.

This artifact supplies no imported convergence theorem. The newer
[paper record](https://zenodo.org/records/22173704) is a separate prose
version; this assessment concerns the identified Lean file only.
It does not refute Collatz.
