# Critical-size modular lifts force ordinary hits on frequent precisions

Use the positive shortcut map and write \(g=4/3\), \(\theta=\log_g3\). For a standard source \(y\), let \(m(y)\) be the first shortcut clock at 1, \(q(y)\) its odd grade and \(d(y)=m(y)-2q(y)\). These definitions include \(m(1)=q(1)=0\). Appending any number of laps at 1 preserves \(d\). For all such sources,
\[
                 y=2^{d(y)}g^{q(y)} f(y),\qquad
 f(y)=\prod_{u\text{ odd before first hit}}\frac{3u}{3u+1}.            \tag{1}
\]
Initial powers of two do not affect \(f\), since the corresponding edges are even.

**Imported closed-set theorem.** The closure of the values \(f(y)\) of all positive first-hit sources is a compact Lebesgue-null set \(F\subset[c,1]\), with \(c>0\). Closed nullity is the earlier ordinary real-fibre theorem at root 1, which in turn credits PR193 and PR212. Its real intercept is \(1-f(y)\), initially defined on odd sources. The lower bound follows separately from the uniform correction bound on positive simple paths. A singular distribution supported on a nonclosed null set would be insufficient here. [Ordinary real-fibre support, PR222 head df768cc, blob b2fe7d81](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_SUPPORT.md) · [Elementary lower bound on first-hit survival](CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md)

## Uniform obstruction for every small residue at once

Fix a finite set of integers \(H\), a positive integer \(J\), and any nonnegative sequence \(\epsilon_k\to0\). Let \(B\) consist of those precisions \(k\ge1\) for which **some** standard source \(y\), with \(d(y)\in H\), satisfies
\[
             |y-j3^k|\le \epsilon_k3^k \quad\text{for some }1\le j\le J.  \tag{2}
\]
Then \(B\) has upper Banach density zero, explicitly
\[
           \lim_{L\to\infty}\ \sup_{M\ge0}
                 L^{-1}\#(B\cap(M,M+L])=0.                            \tag{3}
\]

By (1), each of the corresponding phases \(\log_g y\bmod1\) lies in the fixed compact null subset of the circle
\[
      E=\bigcup_{d\in H}\left(d\log_g2+\log_g F\right)\bmod1.
\]
The logarithm is Lipschitz on \([c,1]\). For (2) to hold, the phase \(k\theta\bmod1\) must be within \(O_g(\epsilon_k)\) of \(E'=\bigcup_{1\le j\le J}(E-\log_g j)\). This is again compact and null. The number \(\theta\) is irrational by multiplicative independence of 2 and 3. For any \(\delta>0\), cover \(E'\) by finitely many open intervals of total length less than \(\delta\), and choose a still smaller open neighborhood of \(E'\) whose closure lies inside their union. Irrational rotation visits those intervals with limiting upper frequency at most \(\delta\), uniformly in starting phase. For instance, this follows from the geometric-series sums of all nonconstant Fourier characters and continuous upper approximations of the finitely many interval indicators. The shrinking perturbation is inside the neighborhood at all sufficiently large \(k\). The finitely many exceptions change a length-\(L\) count by \(O(1/L)\). Let \(\delta\downarrow0\).

**Ordinary extraction.** Fix a positive source \(x\), and at each precision allow any chosen family of actual forward iterates of \(x\) of height at most \(\epsilon_k3^k\). Suppose on a set of positive upper Banach density the inverse tree of 1 supplies some standard \(y\) with \(d(y)\in H\) that satisfies \(y=z+j3^k\) for an allowed iterate \(z\) and \(0\le j\le J\). Then \(x\) reaches 1. All false lifts \(j\ge1\), regardless of the native times used, lie in the single set (3). At a remaining precision \(y=z\) is an actual hit. Conversely, if \(x\) reaches 1, one can take the constant test iterate and output \(z=y=x\), \(H=\{d(x)\}\) and \(\epsilon_k=x3^{-k}\) at every precision. In particular, convergence of a fixed \(x\) is equivalent to this positive-density bounded-lift supply with existential fixed \(H,J\) and \(\epsilon_k\to0\). The positive implication also holds if only the single residue \(x\bmod3^k\) is tested, or if the supply hypothesis holds on long consecutive blocks at arbitrarily large scales.

## A strict additive barrier for balanced modular routing

For a concrete standard integer, take \(x=5\), with first-hit shortcut path \(5,8,4,2,1\) and \(d(5)=2\). For any balanced root-1 route of odd grade \(b\) and clock \(2b\) ending in the residue class \(5\bmod3^k\) in the reverse direction, its supplied positive source \(y\) has \(d(y)=0\). The size satisfies \(y\le g^b\) directly from the product on the displayed route, including repeat visits. At large \(k\), \(y=5+j3^k\) with \(j\ge1\). If \(b\le k\theta+C\), then \(j\le g^C\). Thus for every constant \(C\) the precisions admitting any such route have upper Banach density zero. The minimal balanced route length to this one fixed residue exceeds \(k\theta\) by an amount tending to infinity in density, even though 5 reaches 1.

A simultaneous conclusion holds at **all** sufficiently large precisions for uniform coverage of unit residues. For a fixed finite \(H\), let \(A_H(X)\) count first-hit sources \(y\le X\) with \(d(y)\in H\). Then \(A_H(X)=o(X)\). Indeed the integer set in \(tF\) has cardinality \(o(t)\) as \(t\to\infty\), by covering \(F\) by finitely many intervals of arbitrarily small total length. In (1), \(t=2^d g^q\le X/c\). Sum \(o(t)\) over finitely many \(d\) and the corresponding geometric scales, whose total is \(O_H(X)\). Thus if \(b_k\) is a budget in balanced odd grade for routing from 1 to every unit class modulo \(3^k\), even allowing different lengths up to that budget, then
\[
                     b_k-k\theta\longrightarrow+\infty .               \tag{4}
\]
Otherwise a subsequence has \(b_k\le k\theta+C\), while its distinct outputs require at least \(2\cdot3^{k-1}\) elements of \(A_{\{0\}}(g^C3^k)=o(3^k)\).

Weaver and Wren prove that a common balanced length \(b=O(k+1)\) does route from any supplied positive odd ternary unit to every unit class modulo \(3^k\), using legal ordinary inverse steps. Their theorem bounds the maximum individual exponent as well. The additive barrier (4) and the stronger fixed-residue statement for 5 locate a limit on tightening that result to force small ordinary representatives. The remaining constructive question is whether the wider, source-adaptive supply in the extraction theorem holds, allowing finitely many surpluses, nearby native iterates and a bounded cofactor. Modular routing alone supplies none of those simultaneous height guarantees. [Weaver–Wren, paper 48 v2, Theorem 8](https://rstation.ai/problems/collatz/papers/48/v2)

**Status.** Written deductions from the named compact-null theorem and ordinary affine identities. No asymptotic assertion here was Lean checked.
