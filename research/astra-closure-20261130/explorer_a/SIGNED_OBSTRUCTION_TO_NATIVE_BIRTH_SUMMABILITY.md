# Native binary certificates cannot give a summable cover of signed births

**Priority.** Lean Assurance Lab's signed sibling-variation theorem already proves the strong-limit and multiplicative-invariance argument for both signs, applies the distinct negative cycle basins, and uses sign conjugacy on complete binary periods. Below, the exact two-child birth recursion converts the sibling bound into a statement about the entire birth count, and translating complete negative octaves to positive ones excludes every universal residue majorant of signed births, including deeper descendant tests. The signed zero-one principle and its two fixed-target density inputs are prior. [Signed sibling variation, both cycle signs, and binary sign conjugacy](https://rstation.ai/problems/collatz/papers/212) · [PR182, oriented branching, births and signed transport](https://github.com/GettysburgResearch/collatz/blob/a30402b7849c437edf245974d9f436d1f105e08e/research/high-variance-closure-20261124/BOUNDARY_RAYS.md).

The negative ordinary integers provide a sharp test of the proposed harmonic-birth argument. The **same** shortcut map on them, including the same \(+1\) and every one of the same affine cylinder formulas, has two verified distinct cycles, through \(-1\) and \(-5\). For an invariant mark that distinguishes these cycles, the harmonic mass of true births diverges. This rules out a summable estimate based only on residue classes covering the signed configurations. The proof uses positive lower density of the two visiting sets reported by El Jaouhari. It does not require the existence of their natural densities or completeness of the known negative cycles.

## Vanishing refinement costs would imply an invariant real limit

Let \(f\) be any binary invariant mark for the shortcut map on the positive or negative integers; include zero with an arbitrary invariant value if it appears at the boundary of a negative octave. Put \(B(n)=|f(n+1)-f(n)|\) and let a birth mean \(f(n)=f(n+1)\ne f(3n+2)\). Use the base interval \(I=[1,2)\) or \(I=[-2,-1)\) according to the chosen sign. For \(n\in 2^k I\) let \(E_k,C_k\) count the boundaries and births. The exact recursion
\[
                 E_{k+1}=E_k+2C_k
\]
holds for either sign since the fine interval is the union of both children of each coarse interval. Thus \(\sum_k2^{-k}C_k<\infty\) implies \(\sum_k2^{-k}E_k<\infty\).

Define \(g_k(x)=f(\lfloor2^k x\rfloor)\) on the open half-line of that sign. On \(I\), the integral of \(|g_{k+1}-g_k|\) is bounded by \(2^{-k-1}E_{k+1}\): a change is possible only in the odd child of a parent whose even and odd child left endpoints disagree. The sum of these integrals is therefore finite. The same holds on each fixed dilate \(2^m I\), using a shift of the index \(k\). The fields converge almost everywhere and in local \(L^1\) to a binary mark \(G(x)\). The identity \(g_k(2x)=g_{k+1}(x)\) gives \(G(2x)=G(x)\) almost everywhere.

The odd branch gives a second exact relation between different mesh cells. For \(n=\lfloor2^k x\rfloor\) write \(\lfloor2^k 3x\rfloor=3n+s\), \(s\in\{0,1,2\}\). From \(f(3n+2)=f(2n+1)\) and \(f(n)=f(2n)\),
\[
 |g_k(3x)-g_k(x)|\le B(3n)+B(3n+1)+B(2n).
\]
After integration over \(I\), or any fixed dyadic dilate, each right-hand term is at most a constant times the normalized boundary counts of a bounded number of adjacent octaves. These tend to zero by the summability above. Hence \(G(3x)=G(x)\) almost everywhere as well.

Under \(u=\log_2|x|\), the first equality makes \(G\) a circle function. The second makes it invariant under rotation by the irrational \(\log_2 3\). Its nonconstant Fourier coefficients vanish, and its almost-everywhere binary value is one fixed \(c\in\{0,1\}\). The anomalous proportion with \(f(n)\ne c\) therefore tends to zero in every successive octave \(2^k I\). A geometric sum of these octave proportions gives natural density zero for the anomaly on the chosen half-line. Thus two colors of positive lower natural density force divergence of the birth harmonic sum.

This also supplies an independent proof of the [positive summability criterion](HEREDITARY_COMPONENT_BOUNDARIES.md) using only positive lower predecessor densities. The stronger statement there about almost every individual ray uses the separately cited existence of the natural convergence density.

The dyadic-limit and irrational-rotation mechanism has a direct predecessor in the project: [the tripling-defect limit argument](https://github.com/GettysburgResearch/collatz/blob/7d04c4dd756cfe495eb3eee78eba35a99085cd2a/research/upper-bit-mergers/THREE_RAY_DENSITY.md) already treats summable dyadic changes and sparse failures of positive tripling. Here the exact birth recursion supplies the costs, the odd midpoint supplies the rotation error directly, and the negative model makes a universal native majorant impossible.

## An unconditional sign test within the cited predecessor framework

The negative cycles needed here can be checked by hand:
\[
                    -1\mapsto-1,\qquad
                    -5\mapsto-7\mapsto-10\mapsto-5.
\]
Use \(f=1\) on the visiting set of \(-1\), zero otherwise. By the negative-target part of Applegate–Lagarias Conjecture A as proved in the cited manuscript, both the visiting set of \(-1\) and that of \(-5\) have positive lower natural density in the corresponding magnitude parameter. Negation conjugates the action on negatives to the \(3x-1\) shortcut map on positives. In particular \(f\) and its complement both have positive lower density on the negative half-line. The preceding argument proves
\[
                  \sum_k 2^{-k}C_k^-=\infty .
\]
[El Jaouhari, paper and external Lean sources, negative targets](https://github.com/neljaouh/ConjectureA) · [Independent source discussion, Corollary 5 and proof](https://www.preprints.org/manuscript/202610.2552). The external formalization and density estimates were not rebuilt here; no negative density uses the positive-only Corollary 4 of the latter paper.

For each \(k\), take **any** set of residues \(A_k\pmod{2^k}\) with the following property: the residue of every genuine negative birth in \([-2^{k+1},-2^k)\) belongs to \(A_k\). Then
\[
                 \sum_k\frac{|A_k|}{2^k}=\infty.
\]
Indeed that octave is a complete residue system. The positive octave \([2^k,2^{k+1})\) is another complete residue system and has exactly the same fractions in these sets. The literal translation between the octaves is subtraction of \(3\cdot2^k\). This remains an obstruction to summability of Haar fractions when the modulus is \(2^{k+s_k}\) for bounded nonnegative \(s_k\): distinct negative-octave parents are still distinct residues, so Haar mass is at least \(2^{-s_k}2^{-k}C_k^-\). The exact matching of *positive* and *negative* octave fractions uses modulus \(2^k\).

There is no bound here on how many hereditary descendants, tripled boundary points, or auxiliary affine arms a residue test can examine. Its decisive hypothesis is coverage of actual signed births. For example, whenever the rejection certificate is an identity between opposite marked affine trajectories valid on **every** signed lift, the true negative birth with its own actual labels, including its entire inherited subtrees, cannot be rejected. Conversely a certificate using a specifically positive comparison, the leading positive lift, a negative-specific excluded terminal, or extra information past native periodicity need not have this coverage. The divergence result does not establish a positive birth. A successful proof via the positive harmonic criterion must exploit information distinguishing those possibilities.
