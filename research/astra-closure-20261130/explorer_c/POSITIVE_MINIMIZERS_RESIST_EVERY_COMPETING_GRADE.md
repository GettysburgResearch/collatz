# Positive paths that resist every competing grade

Write \(T(n)=n/2\) on even \(n\) and \(T(n)=(3n+1)/2\) on odd \(n\). For a path \(p\) of \(s\) shortcuts and \(r\) odd departures put \(J(p)=2^s/3^r\). A counted sibling of \(x\) at date \(t\) is a positive source with the same \(t\)-step endpoint and the same number of odd departures.

**Theorem.** There are absolute \(c,C>0\) and \(N_0\) with the following property. For every positive \(b\) coprime to three and every \(N\ge N_0\), at least \(\exp(cN)\) distinct positive integers \(x\le b\exp(CN)\) eventually hit \(b\) and satisfy all three assertions at **every** date \(0\le t\le N\). Put \(z=T^tx\), \(q=q_t(x)\).

1. Each positive-time native prefix has \(3^q>2^t\).
2. Every positive path from any \(y\) to \(z\), of any length \(s\) and any odd grade \(r\), has \(2^s3^q\ge 2^t3^r\).
3. Every counted sibling of \(x\) at this date is at most \(x\).

In particular the assertions hold for exponentially many ordinary inputs of the verified basin of \(1\). After decreasing \(c\), one may also require \(x\ge\exp(cN)\), since there are fewer than \(\exp(cN)\) smaller positive integers. For fixed \(b\), the specified horizon is thus comparable with input bit length. Every start comes with a terminal state \(v\) on its path, at native date at least \(N\), and all these distinct states have the same **first** arrival clock and odd count at \(b\). The native clocks from \(x\) to \(v\) can vary.

## Minimize over all incoming positive paths

Fix any positive integer \(v\). For any positive arm \(p\) from \(y\) to \(v\), telescope the odd steps to obtain
\[
 J(p)=\frac yv\prod_{m\text{ odd departure on }p}
             \left(1+\frac1{3m}\right)\ge\frac yv.                 \tag{1}
\]
The empty arm has cost one. Only \(y\le v\) can improve or attain that cost. For each such \(y\) that visits \(v\), its first arrival has the least cost among its arrivals. Indeed a later arrival appends positive cycles based at \(v\), each of cost strictly greater than one by (1). Every positive cycle contains an odd departure. Thus the global minimum over *all* arms is attained among the finitely many first arrivals, and the set of minimizing sources is finite. Select its largest member \(x\) and write \(p\) for its first-arrival arm.

For a prefix \(p_t\) of \(p\) with endpoint \(z\), the suffix from \(z\) to \(v\) is an admissible arm. Minimality gives \(J(p_t)\le1\), strictly at positive times by unique factorization. An incoming arm \(p'\) to \(z\) with \(J(p')<J(p_t)\) could be concatenated with the same suffix, contradicting global minimality. Equality of costs forces equality of both integer clocks by unique factorization. A larger starting point in that equality would contradict the choice of \(x\). This proves all three assertions through the entire minimizing arm, with no budget on either clock of any competing arm.

If \(v\equiv-1\bmod 3^N\), then
\[
                 u=2^N(v+1)/3^N-1
\]
is a positive integer and takes exactly the prescribed first \(N\) odd shortcuts to \(v\). The successive states are \(2^{N-j}3^{j-N}(v+1)-1\) for \(0\le j\le N\). Therefore \(J(p)\le(2/3)^N\). Every arm of length \(s\) costs at least \((2/3)^s\), so \(p\) has length at least \(N\). Also \(x\le v(2/3)^N\). In the special elementary construction \(v=3^N-1\) this already yields \(x\le2^N-1\) for every \(N\), without specifying \(v\)'s fate.

## Prescribe the ordinary terminal component and the scale

A positive ternary unit \(b\) has a nonperiodic positive odd unit parent \(b'\) at a raw distance \(e\le14\) with one odd departure, and \(b'\le2^{14}b/3\). Indeed choose \(e_0\in\{3,\ldots,8\}\) with \(2^{e_0}b\equiv4\bmod9\). The exponents \(e_0,e_0+6\) give two distinct odd parents \((2^e b-1)/3\), both \(1\bmod3\), larger than \(b\), and both passing through only even states before their first visit to \(b\). At most one can be on \(b\)'s cycle, since a cycle has a unique preceding odd phase before the specified cycle occurrence of \(b\). If \(b\) is nonperiodic both parents are nonperiodic. Choose a nonperiodic one. A forward visit from \(b\) to \(b'\) would close a cycle through \(b'\) and is impossible.

We use the fixed-total inverse-word sampling estimate of Weaver and Wren in the formulation of Paper 200, Input 3.3. For a word of \(k\) positive inverse exponents read outward from \(b'\), let \(D\) be their sum, and write its source as \(2^D(b'-\beta)/3^k\). For absolute \(\delta,c_1>0\), all large \(k\), \(D=2k\), \(0\le h\le\delta k\), and every ternary unit class \(\rho\bmod3^{k+h}\), at least \(c_1 2^D/(3^{k+h}\sqrt k)\) words have \(\beta\equiv\rho\bmod3^{k+h}\). The cited estimate also bounds the real offset, which we do not require. If \(\beta\equiv b'\bmod3^k\), each inverse step is legal and positive and each odd exponent exact. Words of this fixed odd length give distinct positive sources by deterministic forward iteration. [Weaver and Wren, Paper 200/v1, equations (3.2)–(3.4) and Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1).

Choose an absolute integer \(B\) so large that \(\delta B\ge1\) and \(B\log(4/3)>\log3\). Take \(k=BN,\ h=N,\ D=2k\), and specify the unit class
\[
             \rho=b'+3^k2^{-D}\pmod{3^{k+N}} .
\]
The resulting positive odd sources \(v=2^D(b'-\beta)/3^k\) satisfy
\[
 v\equiv-1\pmod{3^N},\qquad v\le b'(4/3)^k,\qquad
 \#\{v\}\ \ge\ c_1\,\frac{(4/3)^{BN}}{3^N\sqrt{BN}} .
\]
Each \(v\) first reaches \(b'\) in exactly \(D\) raw steps with \(k\) odd departures, because \(b'\) is nonperiodic. None can visit \(b\) earlier, since \(b\) never visits \(b'\). Each therefore first hits \(b\) in \(D+e\) raw steps with \(k+1\) odd departures.

Use the positive minimization above at each \(v\). The new source \(x\) cannot visit \(b\) before \(v\), as that would give a visit from \(b\) to \(b'\). On its own orbit the unique state exactly \(D+e\) raw steps before its first visit to \(b\) is \(v\). This proves injectivity of \(v\mapsto x\), also when \(b=1\). Inequality (1), the all-odd competitor and the bound for \(b'\) give \(x\le b\exp(CN)\). The displayed count proves the theorem.

## Relation to earlier results and scope

Weaver used the global corrected-height minimum of a hypothetical escaping component and its highest physical equal-height representative to exclude smaller visitors on positive lifts at the original deadline. PR 227 gave arbitrarily high sources in such a component with a maximal counted-sibling condition and a one-extra-odd inverse deadline. Its signed \(-5\) example realizes their opposite tests at every date and transfers them through each finite horizon to positive cylinders. The elementary extremization here uses true finite positive predecessor trees and applies through a winning arm of variable length. The synchronized supply of positive endpoints uses the outside fixed-total theorem just cited. [Weaver, Paper 207/v1, §1](https://rstation.ai/problems/collatz/papers/207/v1) · [PR 227, positive frontier](https://github.com/GettysburgResearch/collatz/blob/5b0abf490c036595d835091bbfb339103e80e6eb/research/edit-cover-20261130/explorer_a/ONE_EXTRA_ODD_AT_THE_NATIVE_DEADLINE.md) · [PR 227, signed and finite positive constructions](https://github.com/GettysburgResearch/collatz/blob/5b0abf490c036595d835091bbfb339103e80e6eb/research/edit-cover-20261130/explorer_b/FIXED_SIGNED_CLOCK_FRONTIER_AND_POSITIVE_EXCURSION_PAIRS.md).

Earlier odd-ascent constructions force any physically smaller visitor to carry an arbitrarily large grade surplus or pass a high physical peak. Division-minimality for balanced valuation words concerns comparison at specified odd depth. A strict improvement of the homogeneous inverse cost tested here can use arbitrarily many extra odd steps and arrive arbitrarily late. These distinctions concern the comparison predicate as well as the deadline. [Weaver, Paper 177/v1, Lemma 2](https://rstation.ai/problems/collatz/papers/177/v1) · [Paper 139/v2, Theorems 4–5](https://rstation.ai/problems/collatz/papers/139/v2).

The result establishes long witness-free intervals at genuine positive inputs with a prescribed later visit. The inputs can vary with the horizon. It leaves open the eventual existence of a witness for every required fixed ordinary input, and gives no exclusion of a nonstandard cycle or escape. The analytic theorem is written outside Lean. [Finite exact replay](check_positive_minimizers.py).
