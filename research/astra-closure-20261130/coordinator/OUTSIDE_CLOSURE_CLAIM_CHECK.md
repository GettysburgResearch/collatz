# An explicit obstruction to one outside bounded-clock axiom

The current full-proof search inspected [AIDoctrine's CollatzLayerA_v8_1_FINAL.lean](https://github.com/AIDoctrine/CollatzLayerA/blob/main/CollatzLayerA_v8_1_FINAL.lean), retrieved on 30 November 2026. The GitHub content API identifies the exact source as Git blob `09c4f01648d9fecc734c3905fb0e9c3fc658e1c7`. This is a source-level check; the outside Mathlib project was **not compiled locally**.

The source uses the unshortened map \(T(n)=3n+1\) on odd inputs and \(T(n)=n/2\) on even inputs. Its main theorem depends on two custom axioms. One assumes convergence below \(2^{109}\). The other, `odd_steps_certificate`, requires every \(n\ge2^{71}\) with \(n\equiv3\pmod4\) to have a prefix of length \(1\le k\le200\) with at most 44 odd operations and at least 71 even operations. The latter axiom is false.

Take
\[
 n=2^{100}-1=1267650600228229401496703205375.
\]
For \(0\le i\le100\), direct induction gives
\[
 T^{2i}(n)=3^i2^{100-i}-1.
\]
For \(i<100\) this state is odd, its next state is even, and the following division by two gives the displayed formula at \(i+1\). Hence the first 200 operations alternate odd and even. For every \(k\le200\), the odd count is \(\lceil k/2\rceil\) and the even count is \(\lfloor k/2\rfloor\). An odd count at most 44 forces \(k\le88\), so the even count is at most 44 and cannot be at least 71. The input satisfies both the size and residue hypotheses of the axiom.

An independent Python integer loop executed all 200 prefixes and checked these counts. At lengths 88, 89, 141, 142 and 200 the pairs were respectively (44,44), (45,44), (71,70), (71,71) and (100,100); there were no witnesses. The induction above supplies the mathematical explanation rather than relying on the finite execution alone.

This does not dispute that Lean can compile deductions from the declared axiom. It shows that the axiom cannot be imported as a true statement about the positive integers. No assertion about the truth or falsity of Collatz follows from this counterexample, and this outside file is not used as a proof input in the continuation.

## Local formal refutation added in the third checkpoint

[BoundedClockCounterexample.lean](BoundedClockCounterexample.lean) defines the unshortened map and odd-count recursion independently, then proves the negation of the outside axiom's full quantified statement. Its finite witness is evaluated by `decide +kernel`, and its arbitrary bounded witness is reduced to that finite domain. The coordinator compiled it with the official Lean 4.36.0 executable and warnings treated as errors. The audited theorem depends only on `propext` and `Quot.sound`. No custom axiom or imported outside project is used. This verifies the refutation of that stated axiom, not the Collatz conjecture.
