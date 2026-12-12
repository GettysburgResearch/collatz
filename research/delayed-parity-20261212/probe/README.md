# Delayed parity with a shared high part

Work with $T(2u)=u$, $T(2u+1)=3u+2$. **Open.** The estimates below
sharpen what a missed start would entail. They do not prove that the
signal of a missed start disappears.

* [Joint word frequencies](JOINT.md) applies to the delayed test of
  PR 234. Conditional on still being outside the pair at date
  $24m$, the proposed fraction of disagreements against the reference
  arm concentrates near $1/2$. Every fixed word pair has the
  independent frequency. A growing-word variant is included.
* [Residence](RESIDENCE.md) gives the probability estimate, with
  explicit treatment of long agreements and earlier bit recovery.
* [Recover.lean](Recover.lean) checks the signed integer implication
  in §3. Two candidates with the prescribed information have equal
  input bits throughout the recovered interval. This is a deterministic
  lemma for integer coefficients. The probability, entropy and
  covering arguments are written proofs.
* [Finite tests](check_probe.py) check recovery including negative
  carry differences, and compute common-input mismatch moments
  exactly on small cubes.

Use Python 3.11 or later and Lean 4.36.0 with Mathlib at
[fc4f59e5](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842).
Run from this directory with the compiled Mathlib libraries on
the Lean import path.

~~~sh
python -OB check_probe.py
lean -DwarningAsError=true Recover.lean
~~~

The finite script returned 31,674 decoder cases, of which 9,460 had
match length greater than the valuation and 15,030 had negative
carry difference. It also checked 432 common-tape laws.
The Lean declaration checked with propext, Classical.choice and
Quot.sound. No formalization of the asymptotic sampling results is
claimed.
