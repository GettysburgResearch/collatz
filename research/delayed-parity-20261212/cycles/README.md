# Counting near fourfold spread and a reciprocal Fourier test

**Proposed written results, 12 December 2026.** A positive primitive cycle of minimum \(s\) and least odd period \(p\) obeys \(2^{a_i}x_{i+1}=3x_i+1\). Write \(d=\log p/\log s\), \(f=\#\{i:a_i=3\}/p\). In the first two estimates take a sequence of distinct cycles with only \(o(p)\) of its odd states at or above \(4s\). The real size of those exceptional states is unrestricted.

* [Grouped disjoint differences](GROUPED.md) proves \(\limsup d<0.38997\) for every f. The improvement from 0.393 uses joint vector carry moments over groups of seven return blocks.
* [Valuation frequencies](FREQUENCIES.md) proves \(d\le\min(0.3231+2.9f,0.5913-1.41f)+o(1)\). For \(f=o(1)\) this sharpens to \(d\le0.32+o(1)\). An estimate on arbitrary restricted binary alphabets permits the use of actual difference multiplicities.
* [Reciprocal Fourier products](RECIPROCITY.md) tests distinct segments with minimum at least S, length at least \(S^{1/3-o(1)}\) and at most one in a million states reaching \(4S\). A short mean must be unusually large at every binary and ternary cut, exceeding the complete mean by a factor \(Q^{0.026}\) at suitable lengths \(Q=3^n\). The complete mean exponent drops from 0.2284 to 0.211. The two short products at the opposite ends agree to exponential relative precision by reciprocity. Treating them as independent would overstate the test.

The period upper bounds use the classical rational Subspace Theorem. With the **additional** external bound \(\mu(\log_2 3)\le3\) as stated by [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11), \(d\ge1/3-o(1)\) and therefore \(\liminf f>1/300,\ \limsup f<0.183\). We did not independently verify that external theorem. The intermediate valuation range remains open, as does the short-interval upper bound at zero. These estimates do not exclude all cycles or address unbounded orbits.

## Reproduction

Run the three Python scripts below from this directory with assertions enabled and Python 3.10 or newer. They use standard library integer and rational arithmetic. All passed in this checkout. These are finite checks accompanying written arguments.

~~~sh
python3 -B check_grouped.py
python3 -B check_frequencies.py
python3 -B check_wiener.py
~~~

* The grouped test retained seven words with three long returns and one with four. Both endpoints of the final rate comparison were below 0.38997.
* The frequency test checked 65 positive polynomial coefficients, both mechanical return words of lengths 12 and 41 at all three tilt pairs, and both frequency margins.
* The Fourier test checked all 972 words of a twelve-date block at all eight cuts against the two modular recurrences. The certified regularized means for five and seven dates were at most 3.192085 and 5.044935.
