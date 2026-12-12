# Cycles near fourfold spread

**Proposed written results, 12 December 2026.** A positive primitive cycle of minimum \(s\) and least odd period \(p\) obeys \(2^{a_i}x_{i+1}=3x_i+1\). Write \(d=\log p/\log s\), \(f=\#\{i:a_i=3\}/p\). In the first two estimates take a sequence of distinct cycles with only \(o(p)\) of its odd states at or above \(4s\). The real size of those exceptional states is unrestricted.

* [Grouped disjoint differences](GROUPED.md) proves \(\limsup d<0.38997\) for every f. The improvement from 0.393 uses joint vector carry moments over groups of seven return blocks.
* [Valuation frequencies](FREQUENCIES.md) proves \(d\le\min(0.3231+2.9f,0.5913-1.41f)+o(1)\). For \(f=o(1)\) this sharpens to \(d\le0.32+o(1)\). An estimate on arbitrary restricted binary alphabets permits the use of actual difference multiplicities.
* [Reciprocal Fourier products](RECIPROCITY.md) tests distinct segments with minimum at least S, length at least \(S^{1/3-o(1)}\) and at most one in a million states reaching \(4S\). A short mean must be unusually large at every binary and ternary cut, exceeding the complete mean by a factor \(Q^{0.026}\) at suitable lengths \(Q=3^n\). The complete mean exponent drops from 0.2284 to 0.211. The two short products at the opposite ends agree to exponential relative precision by reciprocity. Treating them as independent would overstate the test.

The period upper bounds use the classical rational Subspace Theorem. With the **additional** external bound \(\mu(\log_2 3)\le3\) as stated by [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11), \(d\ge1/3-o(1)\) and therefore \(\liminf f>1/300,\ \limsup f<0.183\). We did not independently verify that external theorem. The intermediate valuation range remains open, as does the short-interval upper bound at zero. These estimates do not exclude all cycles or address unbounded orbits.

## Comparisons between shifted parts of a cycle

* [Affine prediction](AFFINE.md) uses classical finite Diophantine type and allows \(o(p)\) visits at or above \(4s\). For any fixed m, an affine predictor of \(a_i\) from m shifted valuations has a positive lower bound on the entropy per date of every fixed-length error block in the limit, unless at least one shift has phase \(h(\sum_i a_i)/p\) within \(O_m((p/s)^{1/m})\) of a rational of bounded denominator. The test excludes only \(o(p)\) shifts. Coefficients may vary with the cycle.

The next results use strict fourfold spread, with extensions to \(o(p)\) large visits at the end of each note.

* [Mixed valuation differences](MIXED.md) gives positive-density separation for all sufficiently large shift orders using classical finite Diophantine type. With the Chudnovsky input the order cutoff drops to four. For any two chronological shifts h,k of additive orders at least four, \(a_i-a_{i+h}-a_{i+k}+a_{i+h+k}\) is nonzero on a positive fraction of dates. There is also a four-column criterion covering all quadruples with pairwise shift orders at least 13. With \(o(p)\) large visits the mixed result applies for every h whose winding order is at least four and all but \(o(p)\) k, uniformly.
* [Shared prime factors](RAYS.md) separately assumes [OpenAI, effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L252-L266). This is an unverified external preprint assumption. For fixed \(\epsilon,\delta>0\) only boundedly many shifts h can have \(\gcd(x_i,x_{i+h})\ge s^\delta\) on at least \(\epsilon p\) dates. This holds also for the radical test \(\operatorname{rad}(x_i x_{i+h})\le s^{2-\delta}\). Each exceptional shift forces one exact ratio from a fixed finite list on all but \(o(p)\) exceptional dates. The bounded number of exceptional shifts persists with sparse large visits.
* [Exact ratios](RATIO_WORDS.md) assumes the period lower bound for its ratio estimates. For a nonzero shift and any rational q, \(x_{i+h}=q x_i\) on at most \((1/6+o(1))p\) dates. At a hit a linear difference of the two lifted integers vanishes. Counting both forward and backward modular continuations excludes positive-density hits for every candidate ratio with a short return through five steps. With **both** external assumptions this gives the same fraction bound on the radical and gcd tests at every nonzero shift. Longer return gaps remain possible.

## Reproduction

Run the six Python scripts below from this directory with assertions enabled and Python 3.10 or newer. They use standard library integer and rational arithmetic. All passed in this checkout. These are finite checks accompanying written arguments.

~~~sh
python3 -B check_grouped.py
python3 -B check_frequencies.py
python3 -B check_wiener.py
python3 -B check_mixed.py
python3 -B check_affine.py
python3 -B check_rays.py
~~~

* The grouped test retained seven words with three long returns and one with four. Both endpoints of the final rate comparison were below 0.38997.
* The frequency test checked 65 positive polynomial coefficients, both mechanical return words of lengths 12 and 41 at all three tilt pairs, and both frequency margins.
* The Fourier test checked all 972 words of a twelve-date block at all eight cuts against the two modular recurrences. The certified regularized means for five and seven dates were at most 3.192085 and 5.044935.
* The mixed test checked the four wrap multiplicities, three exact Laurent polynomial identities and elementary shift-order calculations through period 80.
* The affine test checked prime dilations and elimination on 2,178 cyclic arrays, plus 1,836 lifted grade identities.
* The ratio test certified the phase-weighted upper rate below 0.528 bits per date for all 675 candidate slopes through five-step returns. It also checked 100 lifts of a two-step local example.
