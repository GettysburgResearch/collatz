# Cycles near fourfold spread

**Proposed written results, 12 December 2026.** A positive primitive cycle of minimum \(s\) and least odd period \(p\) obeys \(2^{a_i}x_{i+1}=3x_i+1\). Write
\[
 \gamma=\log_2 3,\quad P=\sum_i a_i,\quad g=\gcd(P,p),\quad
 M=\#\{i:x_i\ge4s\},\quad d=\log p/\log s,\quad
 f=\#\{i:a_i=3\}/p .
\]
The main regime as \(s\to\infty\) is \(M=o(p)\), with no upper bound on the marked states counted in M.

The key counting result is [WEDGE](WEDGE.md). The number of ordinary odd starts admitting even one partner near a rational multiple, with the conditions below, has exponent **strictly below \(1/3\)**. This gives [simultaneous restrictions on shifts](NONCONCENTRATION.md). The main open problem here is to force enough such partners, or find another contradiction in the remaining range of periods and valuation frequencies. We have no exclusion of all fourfold cycles or of unbounded orbits.

**Inputs.** The classical rational Subspace Theorem used here is ineffective. When a numerical period lower bound is specified we use \(p\ge s^{1/3-o(1)}\), implied by \(\mu(\log_2 3)\le3\) as stated by [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11). The December 11 preprint inputs below are separate from this bound and from one another. We have not independently verified those preprints or Chudnovsky's theorem.

## Near-rational partners and shifted equations

* [Two-word transfer](RATIO_TRANSFER.md) counts two folded binary tag strings with prescribed terminal discrepancy modulo \(3^n\). For each fixed positive rational 3-adic unit q other than a power of two, the rate is at most **0.660 bits per date**, uniformly in the starting phase and discrepancy. A choice inside a fibre of an exact block carry difference is postponed until it affects another residue. This improves the single-bit bound of [LAG](LAG.md).
* [WEDGE](WEDGE.md) takes the union over **all** partners and slopes. Both odd paths start in \([s,4s)\), stay above or at s for \(L\lfloor\log_3s\rfloor\) steps and have at most \(\kappa\lfloor\log_3s\rfloor\) marked dates there. For each \(\eta>0\) some L and \(\kappa>0\) give at most \(s^{0.528/\gamma+\eta}\) starts x with a partner y and a positive rational \(q\notin\langle2,3\rangle\) of height at most \(s^\kappa\) satisfying \(|y-qx|\le s^\kappa\). Here \(0.528/\gamma<0.33314\). This uses [FREQUENCIES §2](FREQUENCIES.md) and the classical Subspace Theorem. No period hypothesis is needed.
* [NONCONCENTRATION](NONCONCENTRATION.md) removes \(O(M+s^{1/3-0.0001})\) dates so **every** distinct pair of remaining states has gcd below \(s^{1-\xi}\) for some \(\xi>0\). At every nonzero shift and for any rational q, exact ratios \(x_{i+h}=q x_i\) occur \(O(M+s^{1/3-0.0001}+p/\log s)\) times. This is \(o(p)\) under the numerical period bound and \(M=o(p)\). It supersedes the earlier \(1/6+o(1)\) bound of [RATIO_WORDS](RATIO_WORDS.md) for these synchronized exact ratios.

* [ALMOST_ALL_SHIFTS](ALMOST_ALL_SHIFTS.md) handles any fixed number m of columns. For each \(\epsilon>0\), only \(o(p^{m-1})\) tuples of relative shifts admit **any** nonzero bounded-degree polynomial capturing \(\epsilon p\) dates in the fourfold range. This even tests affine planes chosen for each tuple. The proof uses stationary limits of independent starting dates and irrational rotation. It needs no period bound, Subspace Theorem or recent preprint.

The next three results assume \(M=o(p)\) and the numerical period bound, with no December 11 preprint input. Call shifts separated if their pairwise differences have distance tending to infinity from \((p/g)\mathbb Z\). Below eightfold spread \(g=1\).

* [Plane curves](NONCONCENTRATION.md) of bounded degree contain only \(o(p)\) pairs of states at separated shifts, even with coefficients varying by cycle.
* [MULTICOLUMN](MULTICOLUMN.md) extends the test to any fixed number of separated shifts. A relation of bounded degree capturing positive density must contain a rational affine two-plane projecting onto every coordinate pair. This rules out irreducible nonlinear surfaces in three coordinates.
* [LOG_DIVISORS](LOG_DIVISORS.md) allows **any** fixed number of distinct shifts. Outside \(o(p)\) dates, all nontrivial integer monomials simultaneously have rational height greater than \(\epsilon_s\sqrt s\) for any prescribed \(\epsilon_s\to0\). Also, the states are multiplicatively independent modulo any fixed finite set of primes, with a uniform lower bound on weighted sums of valuations. This extends to irreducible polynomial values on separated shifts and describes the short-branch relations when \(g=1\).

[G26](../grid/SHORT_PERIODS.md) strengthens THIN_CURVES below. The power saving holds on **any** primitive cycle and **every** shift, when the product of the tested states is at most $s^{3-\tau}$ for fixed $0<\tau<1$. It covers one arbitrary fixed-degree complex equation with no linear factor, and separately the union of small irreducible integral equations. In particular the gcd application of THIN_CURVES no longer needs its numerical period restriction. The gcd application retains its original deletion for visits at or above $4s$.

* [LINES](LINES.md) handles the remaining linear factors, using the integer determinant to count visits near progressions of any large modulus. On two paths above s of length at least $s^\epsilon$, the only line factors that can occur frequently in a fixed size range have small rational slope and intercept. On a cycle the near-partner result above further restricts the slope to powers of 2 and 3 after a common deletion. The tests also control all long rational digit blocks in any fixed base.
* [PRIME_POOLS](PRIME_POOLS.md) bounds the number of dates with a large part of a polynomial value supported on any one chosen set of at most $(\log_2s)^{1+\eta}$ primes, even with arbitrarily large primes or polynomial coefficients. It needs only classical finite Diophantine type, including in the cycle specialization.

## Period, valuations and short Fourier means

For the first two estimates assume \(M=o(p)\).

* [Grouped disjoint differences](GROUPED.md) proves \(\limsup d<0.38997\) for every f. The improvement from 0.393 uses joint vector carry moments over groups of seven return blocks.
* [Valuation frequencies](FREQUENCIES.md) proves \(d\le\min(0.3231+2.9f,0.5913-1.41f)+o(1)\). For \(f=o(1)\) this sharpens to \(d\le0.32+o(1)\). An estimate on arbitrary restricted binary alphabets permits the use of actual difference multiplicities.
* [Reciprocal Fourier products](RECIPROCITY.md) tests distinct segments with minimum at least S, length at least \(S^{1/3-o(1)}\) and at most one in a million states reaching \(4S\). A short mean must be unusually large at every binary and ternary cut, exceeding the complete mean by a factor \(Q^{0.026}\) at suitable lengths \(Q=3^n\). The complete mean exponent drops from 0.2284 to 0.211. The two short products at the opposite ends agree to exponential relative precision by reciprocity. Treating them as independent would overstate the test.

The period upper bounds use the classical rational Subspace Theorem. With the numerical lower bound they give \(\liminf f>1/300,\ \limsup f<0.183\). The intermediate range remains open, as does the short-interval upper bound at zero.

## Comparisons of shifted valuations

* [Affine prediction](AFFINE.md) uses classical finite Diophantine type and allows \(o(p)\) visits at or above \(4s\). For any fixed m, an affine predictor of \(a_i\) from m shifted valuations has a positive lower bound on the entropy per date of every fixed-length error block in the limit, unless at least one shift has phase \(h(\sum_i a_i)/p\) within \(O_m((p/s)^{1/m})\) of a rational of bounded denominator. The test excludes only \(o(p)\) shifts. Coefficients may vary with the cycle.

* [Mixed valuation differences](MIXED.md) under strict fourfold spread gives positive-density separation for all sufficiently large shift orders using classical finite Diophantine type. With the Chudnovsky input the order cutoff drops to four. For any two chronological shifts h,k of additive orders at least four, \(a_i-a_{i+h}-a_{i+k}+a_{i+h+k}\) is nonzero on a positive fraction of dates. There is also a four-column criterion covering all quadruples with pairwise shift orders at least 13. With \(o(p)\) large visits the mixed result applies for every h whose winding order is at least four and all but \(o(p)\) k, uniformly.

## Shared primes and radicals

* [INTERSECTIONS](INTERSECTIONS.md) strengthens the multiplicative estimates of LOG_DIVISORS by interpolating an auxiliary polynomial through the root grids of several gcd tests. Combined with [RETURN_HEIGHTS](RETURN_HEIGHTS.md), which bounds the distance in time between small nonlinear equations on two paths, this gives for every fixed \(\delta>0\)
  \[
      \sup_{0<h<p}\#\{i:\gcd(x_i,x_{i+h})\ge s^\delta\}
            \ll_\delta M+s^{1/3-0.0001}+\frac{p\log\log s}{\log s}.
  \]
  This needs **no December 11 preprint**. With \(M=o(p)\) and the numerical period bound this gives \(o(p)\) at **every** nonzero shift. For any fixed list of irreducible polynomials evaluated on arbitrary shifts, group their values modulo S-units for a suitable fixed S. Outside \(o(p)\) dates the representatives have no multiplicative relation modulo S-units, with a nearly sharp weighted valuation bound. For repetitions of one irreducible polynomial of degree at least two on distinct shifts even the numerical period input drops out. In this last case the elementary bound on two arbitrary odd trajectories is \(O(\log\log s)\) dates with such a large gcd and distinct states in the test range per \(\lfloor\log_2s\rfloor\) consecutive dates.
* [RECTANGLES](RECTANGLES.md) bounds all the tested pairs in the Cartesian product of two windows of \(H=\lfloor\log_2s\rfloor\) dates, with \(O(\log H)\) exceptions after the common deletion in NONCONCENTRATION. Under \(s^{0.32}\le p\le s^{0.39}\), [THIN_CURVES](THIN_CURVES.md) gives **\(O(p/H)\) large-gcd pairs summed over any H consecutive nonzero shifts** after the same deletion. For each fixed shift a power-saving fraction of dates suffices to cover the union of all nonlinear irreducible equations of bounded degree and sufficiently small power-law coefficient growth.
* The ordinary **rational abc conjecture** together with INTERSECTIONS suffices for the corresponding near-full radicals and private primes in [CATALOG](CATALOG.md) and for the radical estimate in [NONCONCENTRATION](NONCONCENTRATION.md) under the same cycle hypotheses. The earlier proofs below used a stronger input.

* [RAYS](RAYS.md) assumes [OpenAI, effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L252-L266). For \(M=o(p)\) and fixed \(\epsilon,\delta>0\), only boundedly many shifts h can have \(\gcd(x_i,x_{i+h})\ge s^\delta\) or \(\operatorname{rad}(x_i x_{i+h})\le s^{2-\delta}\) on at least \(\epsilon p\) dates. With the numerical period bound [NONCONCENTRATION](NONCONCENTRATION.md) removes all nonzero exceptional shifts.
* [CATALOG](CATALOG.md) under the same two inputs and \(M=o(p)\) treats a fixed list of irreducible polynomials on arbitrary shifts. Group the values modulo S-units for a suitable fixed S. Outside \(o(p)\) dates the representatives have nearly full radicals, private primes and no multiplicative relation modulo S-units. For repetitions of one irreducible polynomial of degree at least two on distinct shifts, that proof of independence requires only Theorem A.
* [NORMS](NORMS.md) and [PAIRS](PAIRS.md) assume [OpenAI, moving binary forms over number fields](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L166-L201). For two arbitrary odd trajectories, test pairs in \([s,4s)^2\) in a square of side \(\lfloor\log_2 s\rfloor\) dates. Any squarefree integral homogeneous form of fixed degree k and sufficiently small power-law coefficient growth has radical above \(s^{k-\delta}\) apart from a power-saving fraction of the square, even for differences of powers. NORMS gives a synchronized window estimate with a gcd correction for forms without positive rational roots prime to six. With the gcd bound of INTERSECTIONS, the numerical period bound and \(M=o(p)\) it gives nearly full radicals for every power sum \(x_i^k+x_{i+h}^k\) outside \(o(p)\) dates at **each** nonzero shift.

* [DIFFERENCES](DIFFERENCES.md) assumes Theorem A for an upper bound on low-radical differences from **any** fixed integer \(z\) with \(|z|\le4s\). With \(H=\log_2s\), the limsup exponents in H for \(\operatorname{rad}(y_j-z)\le s^{0.9}\) in a tested row and for differences across a square are \(1-1/\mu_*\) and \(2-1/\mu_*\), where \(\mu_*\) is the actual irrationality exponent of \(\log_2 3\). Matching elementary lower examples require no preprint and can have an entire interval of low radicals at a selected nonzero shift.

* [POLYNOMIALS](POLYNOMIALS.md) extends the sharp bound to primitive squarefree polynomials of bounded degree with coefficients of polynomial size, using Theorem A for bounded-degree points. [ROOTS](ROOTS.md) uses rational moving forms to characterize the fixed squarefree polynomials with a global logarithmically weighted estimate, including on paths with no imposed size range. The obstruction comes from periodic rational roots of either sign.
* [Clocks.lean](Clocks.lean) verifies that a halving word with odd final quotient specifies one residue class. See [DIFFERENCES §4](DIFFERENCES.md#4-why-there-really-is-a-loss-at-one-target) for the exact finite examples and Lean command.

## Sparse carry relations and effectivity

* [CARRY_BUDGET](CARRY_BUDGET.md) has no spread assumption. On m aligned shifts a bounded collection of disjoint arcs with the specified sparse carry identities and nonvanishing condition obeys
  \(\sum_{\rm selected}(A_\pi+(\gamma-1)L)\le m(\gamma-1)p+o(p)\)
  for their lengths L and chosen pivot clocks \(A_\pi\). For instance on one track a bounded number of positive sparse carry decompositions of low odd-part cost cover at most \(1-1/\gamma+o(1)\) of the odd dates. There are also bounds for open paths. The classical proof uses the Subspace Theorem.
* [TANGENT](TANGENT.md) assumes the separate **Short logarithmic tangent vectors** theorem (2) in the December 11 Vojta preprint. It gives a proposed effective Subspace Theorem for rational points, computing actual exceptional rational subspaces for fixed algebraic forms. Section 3 gives an outside-prime refinement and a cancellation estimate charging each summand's truncated prime orders once. This allows the effective version of CARRY_BUDGET with radical costs outside 2 and 3.

## Reproduction

Run the eight Python scripts below from this directory with assertions enabled and Python 3.10 or newer. They use standard library integer and rational arithmetic. All passed in this checkout. These are finite checks accompanying written arguments.

~~~sh
python3 -B check_grouped.py
python3 -B check_frequencies.py
python3 -B check_wiener.py
python3 -B check_mixed.py
python3 -B check_affine.py
python3 -B check_rays.py
python3 -B check_ratio_transfer.py
python3 -B check_differences.py
~~~

* The grouped test retained seven words with three long returns and one with four. Both endpoints of the final rate comparison were below 0.38997.
* The frequency test checked 65 positive polynomial coefficients, both mechanical return words of lengths 12 and 41 at all three tilt pairs, and both frequency margins.
* The Fourier test checked all 972 words of a twelve-date block at all eight cuts against the two modular recurrences. The certified regularized means for five and seven dates were at most 3.192085 and 5.044935.
* The mixed test checked the four wrap multiplicities, three exact Laurent polynomial identities and elementary shift-order calculations through period 80.
* The affine test checked prime dilations and elimination on 2,178 cyclic arrays, plus 1,836 lifted grade identities.
* The ratio test certified the phase-weighted upper rate below 0.528 bits per date for all 675 candidate slopes through five-step returns. It also checked 100 lifts of a two-step local example.
* The transfer test checked 477 direct cases and twelve delayed bounds on blocks of four to seven dates. The direct upper rate was 0.654176 and the maximum delayed rate before the endpoint allowance was 0.658989. All certified bounds were below 0.660.
* The differences test constructed examples at \(H=240,984,6996\) with 26, 126 and 6,792 qualifying unordered pairs. The last example had 822 consecutive hits at shift 53.
