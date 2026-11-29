# Two external complete-proof claims: statement-level intake

**29 November 2026. Read-only primary-source inspection. Neither external Lean package was rebuilt locally.** The requested pass permits reliance on outside reports of successful Lean compilation. These two claimed complete proofs were checked for the mathematical statements and assumptions they actually supply. Compiler acceptance and a proof of the intended conjecture are separate questions.

## Raghavachary, archived Lean v1

Sources: [software record 21960729](https://zenodo.org/records/21960729), [the linked Lean file](https://zenodo.org/records/21960729/files/CollatzProof.lean?download=1), and the [paper's later v2 landing page](https://zenodo.org/records/22173704).

The software record reports Lean 4.33.0. Accepting that compilation report does not supply unconditional Collatz convergence. The final theorem's conclusion only says that the natural number returned by an axiomatic function called traj_len equals some natural number. Its witness is that same function value; the statement does not assert that an iterate reaches 1.

There is also a directly inconsistent imported assumption. The axiom nR_bounds_for_gt1 assigns a natural power of two a value strictly between 3 and 4 whenever its argument is greater than 1 and congruent to 1 modulo 4. The argument 5 meets those hypotheses. No natural number lies strictly between consecutive integers. Other central dynamical claims are also declared as axioms.

**Disposition:** this archived source is not an unconditional complete-proof input, regardless of whether it compiles. This is a scope and assumption audit of that exact Lean file. The later paper v2 was located, but its full mathematical argument and any separate updated formal development were not audited here.

## Reed, archived structural-parity Lean file

Sources: [record 18601487](https://zenodo.org/records/18601487) and [its linked Lean file](https://zenodo.org/records/18601487/files/Collatz_%231.lean?download=1).

The file proves four conditional algebraic facts about a defined balance equation: propagation of balance backward over one supplied Collatz edge, uniqueness of a residue in that equation, the consequence of balance with an empty word, and the fact that an odd power of two equals 1.

The backward propagation assumes that the successor is already balanced. The file does not prove that every positive starting integer has a finite legal valuation word with the required balance, or that repeated forward iteration reaches the empty-word case. Thus its displayed declarations do not provide the missing universal termination assertion. Their conditional algebra can be correct while that assertion remains open.

**Disposition:** the source offers conditional finite identities, not a complete convergence theorem. No claim of a local build, a compiler failure or a refutation of those algebraic identities is made.

## Intake consequence

Neither source triggers a complete-resolution handoff. Their relevant missing information is visible in the supplied theorem statements and assumptions; no prolonged rebuild is needed to identify that boundary. This does not change the source-qualified use of separately named external analytic or formal results elsewhere in the pass.
