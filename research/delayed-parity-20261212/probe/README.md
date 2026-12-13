# Delayed parity with a shared high part

Work with $T(2u)=u$, $T(2u+1)=3u+2$. **Open.** The estimates below
sharpen what a missed start would entail. They do not prove that the
signal of a missed start disappears.

* [Three arms](TRIPLES.md) classifies the vanishing cases for the
  first-merger coefficient of PR 233. [TripleTrap.lean](TripleTrap.lean)
  proves the exact survival congruence for the delayed triple.
  [The triple search](check_triples.py) also tests bounded configurations.
* [Large grade spreads](WIDE.md) extends the coupling of PR 233
  to spreads with sublinear logarithm in the elapsed time.
* [Four simultaneous arms](ALIAS.md) supplies a family whose
  survival coefficient loses at least a power of the logarithm
  relative to the initial Vandermonde despite all gaps growing.
  [The finite comparison](check_alias.py) tests the low-bit identity.
* [Reflection](REFLECTION.md) gives a lattice law at one fixed
  date, including both odd counts and $c\log n$ terminal bits.
  Until the grades meet, the law agrees with two independent fair
  walks killed at their first tie, with power accuracy relative
  to the surviving mass. [Finite characters](DUAL.md) derives the
  Fourier input adapting PR 233.
* [Fusion](FUSION.md) gives the terminal law on the rare event
  that an integer-offset pair is still unfused. The probability
  of a mismatch at date n is asymptotic to $H/\sqrt{\pi n}$
  for subexponential translations, with H the displacement capacity.
  Its last section gives a coalescing comparison also on the scale
  of a diffusive initial gap.
* [Moving slopes](MOVING.md) allows binary dilations outside the
  exact powers of 3 with sublinear maximum binary valuation.
  It also improves the empirical estimate to polynomial accuracy
  for words of length $c\log n$ when the valuations are logarithmic.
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
* [Reflection.lean](Reflection.lean) checks the integer mass
  recurrence under reflection, including the diagonal, and the
  binomial determinant solution for independent killed walks.
* [Finite tests](check_probe.py) check recovery including negative
  carry differences, and compute common-input mismatch moments
  exactly on small cubes.

Use Python 3.11 or later and Lean 4.36.0 with Mathlib at
[fc4f59e5](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842).
Run from this directory with the compiled Mathlib libraries on
the Lean import path.

~~~sh
python -B check_probe.py
python -B check_reflection.py
python -B check_fusion.py
python -B check_triples.py
python -B check_alias.py
lean -DwarningAsError=true Recover.lean
lean -DwarningAsError=true Reflection.lean
lean -DwarningAsError=true TripleTrap.lean
~~~

The finite script returned 31,674 decoder cases, of which 9,460 had
match length greater than the valuation and 15,030 had negative
carry difference. It also checked 432 common-tape laws.
The [reflection tests](check_reflection.py) checked 462 transitions
(230 with new hits), 264 independent kernels and the frequency
support on 13,482 coefficients, of which 2,247 were nonzero.
The [fusion tests](check_fusion.py) checked 47,905 determinant cells
and 70 laws including 352 cases of a date and law with a tie
without fusion. The triple search found paths to distinct grades of
range at least four on 12,908 nonexceptional configurations and
checked 65,535 survival residues. The four-arm test compared 12,282 pair histories,
including 685 with a merger, and tested an outer-only collision.
The three Lean files checked with propext, Classical.choice and
Quot.sound. No formalization of the asymptotic sampling results is
claimed.
