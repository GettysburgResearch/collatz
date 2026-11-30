# Consecutive rational phases cancel the whole half-period plus factor

**Written theorem.** Fix any finite set of primes \(S\). There are arbitrarily long primitive positive rational shortcut cycles of length \(2s\) and weight \(2u\), with a phase \(x\) that reaches \(x+1\) after exactly \(s\) steps and returns to \(x\) after another \(s\). In both halves the odd count is \(u\). Their real logarithmic gap satisfies \(s\ln2-u\ln3\asymp_S 1/s\) and their minimum tends to infinity. The whole factor \(2^s+3^u\) of the period determinant divides every rotation numerator. The reduced rational denominator is coprime to every prime in \(S\).

Along these rows there are \(\exp(\Omega(s))\) distinct unpointed examples whose reduced denominator is at least \(\sqrt{(2^s-3^u)/5153}\). Their Hamming distance from every nonidentity cyclic shift is at least \(cs\) for an absolute \(c>0\), and they have a window deviating by at least two from its integer mean at every scale in Paper 252. These are simultaneous statements. The constants in the counts can be taken absolute on sufficiently late rows for fixed \(S\).

In the notation \(A=2^s,B=3^u\), their two half-word numerators satisfy the exact equality \(\beta_U-\beta_V=A+B\). This provides actual positive rational cycles at the nonzero boundary of the two-block numerator-difference condition, near the critical slope. The six-bit sharpness example in Paper 252 already gives a single cancellation at the plus factor. [Wren, Paper 252, Theorem 2 and its sharpness example](https://rstation.ai/problems/collatz/papers/252)

## Two ordinary residue classes

Start the two arms at \(z,z+1\), in increasing order. A raw word below is written in time order.

| Class of the smaller input | Raw steps | Odds in each arm | First arm word | Second arm word | New smaller input | Arm order |
|---|---:|---:|---|---|---|---|
| \(z=1\bmod4\) | 2 | 1 | 10 | 01 | \(I(z)=(3z+1)/4\) | Preserved |
| \(z=126\bmod4096\) | 12 | 8 | 011111100011 | 111111101000 | \(E(z)=(6561z+12994)/4096\) | Reversed |

Indeed the first roots \(1,2\) reach \(1,2\), and the second roots \(126,127\) reach \(206,205\). A lift of the smaller input by \(2^t h\) adds \(3^k h\) to both outputs for a row with clocks \(t,k\), proving each affine identity. This also proves it for binary integral rationals in the indicated class.

Use \(a\) copies of \(I\) and \(b\) copies of \(E\) in any order, with \(b\) odd. The composite on the smaller input is \((Bz+C)/A\), where
\[
 s=2a+12b,\quad u=a+8b,\quad A=2^s,\quad B=3^u .
\]
When \(A>B\), its positive fixed point is \(x=C/(A-B)\). Each cyclic shift of the cell list has a positive fixed point of the same form and odd denominator; applying a cell sends one such fixed point to the next by affine composition and uniqueness. At a cell with raw length \(t\), its output is binary integral, so its input satisfies the residue class in the table: reducing the affine numerator modulo \(2^t\) uniquely determines the input, and the listed ordinary root realizes that residue. Consequently every displayed raw step is the actual rational shortcut step. At the end the sorted pair is again \((x,x+1)\) and the arms have exchanged places.

Writing \(U,V\) for the words first followed by \(x,x+1\), the swap gives \(A(x+1)=Bx+\beta_U\), \(Ax=B(x+1)+\beta_V\). Thus \(\beta_U=C+A\), \(\beta_V=C-B\), and the full raw word \(UV\) has numerator
\[
 B\beta_U+A\beta_V=(A+B)C .
\]
The unreduced determinant is \((A-B)(A+B)\). Rotation preserves divisibility by any factor of that determinant, since its primes are coprime to 6 and \(2\beta_{\rm next}=3^{w_0}\beta+w_0(A^2-B^2)\).

## Choosing the counts, period and real floor

Let
\[
 \gamma=\frac{8\ln3-12\ln2}{2\ln2-\ln3}\in(0,2).
\]
Irrationality follows from the multiplicative independence of 2 and 3. Take \(L\) divisible by 4 and by all the orders of 2 and 3 at primes of \(S\) above three. We choose coprime positive integers \(a,b\) with
\[
 (a,b)\equiv(-6,1)\pmod L,\qquad
 0<a-\gamma b\asymp_L 1/b .
\]
Here and below the two-sided bound has positive constants.

For a direct construction take upper convergents \((p_i,q_i)\) to \(\gamma\), paired with their preceding lower convergents. The columns are unimodular, so the desired residue vector specifies a residue class for coefficients \(H,K\) in \(H(p_i,q_i)+K(p_{i-1},q_{i-1})\). This coefficient pair is primitive modulo \(L\) because \((-6,1)\) is. Choose \(-L\le K<0\) in its prescribed class. Choose \(H>2L\) in its class and congruent to 1 at every prime dividing \(K\) but not \(L\), using the Chinese remainder theorem. At each prime dividing both \(K\) and \(L\), its specified class is already a unit. Thus \(\gcd(H,K)=1\), and \(H\) can be bounded in terms of \(L\). It follows that \(\gcd(a,b)=1\) and \(b\asymp_L q_i\). The convergent errors have opposite signs. The previous absolute error lies between \(1/(q_i+q_{i-1})\) and \(1/q_i\), and the current error is less than \(1/q_i\). Both contributions to \(a-\gamma b\) are positive, proving the claimed bounds.

We now have \(b\) odd and \(a\equiv2\bmod4\). Since \(s-2u=-4b\) and \(\gcd(u,b)=1\), one gets \(\gcd(s,u)=2\). Every repetition multiplicity of the full raw word divides \(\gcd(2s,2u)=4\). A proper repetition would make the two halves identical. Their first bits represent opposite parities, so their actual period is \(2s\). At each prime of \(S\) above three the exponents are congruent to \(s=0,u=2\) modulo the relevant multiplicative orders, giving \(A-B\equiv-8\) there. Also \(A-B\) is coprime to 6. This proves local integrality at the entire finite list.

The logarithmic gap is \((2\ln2-\ln3)(a-\gamma b)\), so \(A-B\asymp_L 2^s/s\). If \(m\) is the least rational cycle state, it is odd because an even positive state descends. Multiplying the true step factors over the two halves gives \(2(s\ln2-u\ln3)\ge\ln(1+1/(3m))\). Therefore \(m\gg_L s\).

## Many distinct large denominators

Contrast cells \(I,E\) in the first two positions with \(E,I\), and leave the suffix the same. Both outputs have the same orientation. Their smaller-input numerators at that two-cell deadline differ by
\[
 (6561+4\cdot12994)-(3\cdot12994+4096)=15459=3\cdot5153 .
\]
After the common suffix the difference is multiplied by a power of three. The two resulting fixed points therefore differ by a rational of reduced denominator at least \((A-B)/5153\). The product of their individual reduced denominators is at least the denominator of their difference, so one of them has denominator at least the claimed square root. The full plus factor is cancelled for both. Distinct orders give distinct pointed words: when the current arm is the smaller one, the two possible first two bits are 10 and 01. On the larger arm they are 01 and 11. Read the cell then toggle the known orientation exactly when it was \(E\).

Here is an ensemble for simultaneously enforcing the shift tests. Take \(R=\lfloor\min(a,b)/100\rfloor\), proportional to \(s\). Place the variable leading pair, then \(R\) fixed strings each consisting of four consecutive \(IE\) pairs, then \(R\) independent pairs each chosen as \(IE\) or \(EI\) with equal probability. Append the unused \(I\) cells and then the unused \(E\) cells. All these lists have the prescribed counts. Half of the \(2^{R+1}\) choices have the large-denominator bound by the preceding two-cell comparison.

For a shift \(h\bmod 2s\) whose distance modulo \(s\) from zero is at least 14, compare the first bit of each of the \(R\) independent pairs in the first half with its shifted partner. The bit at each such start varies fairly with its own choice, at either orientation. Its partner cannot depend on that same choice, since a variable pair occupies 14 raw positions modulo \(s\). The first-bit starts are cyclically separated by at least 14, so each partner variable occurs in at most one comparison; deterministic partners require no variable. A greedy matching retains at least a third of the comparisons with disjoint variable sets, even when the leading pair is included as a possible partner. On this matching the mismatch indicators are independent fair bits. The probability of fewer than \(R/12\) mismatches is exponentially small in \(R\), uniformly over all these shifts.

For the remaining shifts use the \(R\) disjoint fixed strings. In each, the first arm follows two repeats of a 28-bit word, up to a shift by 14. The second arm follows the same word shifted by 14. Its first and second 14-bit parts are 10011111100011 and 01111111101000. Direct comparison with its 27 nonidentity rotations gives minimum Hamming distance eight. For a shift of signed size at most 13 relative to 0 or \(s\), compare the 28 positions starting at local index 13 inside each 56-step fixed string. The partner stays in the corresponding fixed string on the proper arm. Every nonzero shift under consideration yields a nonidentity shift modulo 28, supplying at least eight disagreements per string. A union bound over all large shifts thus leaves a fraction \(1-o(1)\) of lists with linear Hamming distance for every shift. Intersecting with the denominator half and dividing by at most \(2s\) for choices of phase still leaves exponentially many distinct cycles.

At window multiplicity two, the equal-weight halves have cumulative difference zero at each cell boundary. Within \(E\) their running grade difference reaches absolute value two, as can be read from the two 12-bit words. The identity between that running difference and the change in the half-window count yields the required two-unit deviation. The only other multiplicity dividing \(\gcd(2s,2u)\) is four. The final uninterrupted \(E\) segment has length \(12(b-5R-1)>s/2\) for all late rows, since \(s/b\to12+2\gamma<16\). A window of length \(s/2\) taken there has weight \((2/3)(s/2)+O(1)\), because each full 12-cell contributes eight ones. Its expected integer weight \(u/2\) is \((u/s)(s/2)\), with \(u/s\to\ln2/\ln3<2/3\). The difference tends to infinity. This verifies all the applicable scales of the stated window test, without assuming randomly sampled ordinary orbits. [Wren, Paper 252, Theorem 1](https://rstation.ai/problems/collatz/papers/252)

## What the remaining factor measures

An integer cycle from this construction would require \(A-B\mid C\). This is the precise condition left over after the complete exponentially growing plus divisor and the finite local tests. The lower-denominator estimate explicitly prevents it in the selected subfamily. No statement here asserts that every other cell itinerary also fails, that every integer-cycle candidate has such an itinerary, or that an unbounded ordinary orbit is excluded. The random high-complexity ensemble and the unbounded real floor in the [separate fixed-local theorem](LOCAL_INTEGRALITY_AND_ALL_ROTATIONS_AT_THE_CRITICAL_SLOPE.md) do not depend on this two-cell construction. The present proof is written mathematics; its finite identities have an exact [checker](check_plus_swap_cells.py).

## Verification and relation to the block exclusion

The [Lean file](SwapCells.lean) proves the two ordinary residue identities for all nonnegative lifts, including the two endpoint grades. It compiled locally with Lean 4.36.0. The two root-pair computations are axiom-free. The general binary lift and the two universal cell theorems use only \(\texttt{propext}\) and \(\texttt{Quot.sound}\) in the reported axiom audit. The rational-cycle, counting and asymptotic arguments above are written proofs.

The checker replays both order choices at \(a=2242,b=1369\), across 41,824 raw ticks each. The selected word has 26,388 odd departures and least all-shift Hamming distance 580. The cancelled plus factor has 20,913 bits. The remaining reduced denominator has 20,904 bits, congruent to 2 modulo 5 and 3 modulo 7. Python's normal and optimized modes give identical results. The two-block comparison attains the exact width \(A+B\) in the contemporaneous [convex block exclusion](https://github.com/GettysburgResearch/collatz/blob/11e80091b5d4fda21b6147cd832692e1b9b7a72c/research/astra-closure-20261130/explorer_c/CONVEX_DIGITS_FOR_CYCLE_BLOCKS.md). Higher multiplicity cofactor divisibilities are separate conditions.

The subsequent [long-run minimum estimate](https://github.com/GettysburgResearch/collatz/blob/029b0170857b021fc49ead170bac559aa681c664/research/astra-closure-20261130/explorer_c/GUARDED_SWAP_MINIMUM.md) strengthens the denominator conclusion for every order in the displayed ensemble, including both choices of the leading pair. In \(v=(x-1)/15459\) coordinates, \(I(v)=3v/4\) and \(E(v)=(6561v+1)/4096\). The start of the long final \(E\)-run is a minimum among cell boundaries, bounded by \(O_S(s^2)\) from the real gap. Since each \(E\) multiplies \(2465v+1\) by \(6561/4096\), the resulting binary divisibility gives \(\log_2 q\ge0.74s\) on sufficiently late rows. The leading-pair commutator bound above also applies to arbitrary common suffixes with the same cell counts. The long-run estimate uses the stated order of the guard blocks and the terminal pure runs.
