# The exact valuation lattice and degrees of real radicals

**Proposed written corollary.** Assume [FourPower](../words/FOURPOWER.md). Fix a positive odd launch X. There is a constant \(\delta_X>0\) such that the following holds for all \(n_0<n_1<n_2<n_3\) with \(n_0\) sufficiently large. Write \(c_i=C_{n_i}\). Delete any subset of the primes dividing \(6X\) and any further set of primes of total binary log weight below \(\delta_X n_0\). Put \(a_i\) equal to \(c_i\) with all powers of the deleted primes removed. Let V have columns \(v_i=(v_p(a_i))_p\), retaining just the rows meeting the support of at least one column.

The four Smith invariants of V are
\[
 \boxed{\quad
  (1,1,1,1)\quad\text{if }\prod_i c_i\text{ is nonsquare},\qquad
  (1,1,1,2)\quad\text{if }\prod_i c_i\text{ is square}.
 \quad}
\]
Thus the lattice of the four columns is saturated in the first case. In the second case a basis for its saturation consists of any three columns and the valuation vector of \(\sqrt{\prod_i a_i}\).

For any integers \(k_i\ge 2\) take the positive real roots. Then
\[
 \boxed{\displaystyle
   [\mathbb Q(a_0^{1/k_0},a_1^{1/k_1},a_2^{1/k_2},a_3^{1/k_3}):\mathbb Q]
    =\frac{\prod_i k_i}{D},\qquad
    D=\begin{cases}
     2 & \prod_i c_i\text{ square and all }k_i\text{ even},\\
     1 & \text{otherwise}.
    \end{cases} }
\]
In particular one may take the original offsets, with no deletions.

## Proof

Choose the smaller threshold in FourPower and [Coefficients](../words/COEFFICIENTS.md), and take the initial date beyond both cutoffs. A nonzero kernel vector modulo a prime p must involve all four columns. Otherwise apply Coefficients at its last nonzero date, which is at least \(n_0\). The fixed primes of \(6X\) cost only \(O_X(1)\), absorbed by halving the threshold. Now FourPower forces \(p=2\) and the original product square. Conversely in that case the all-ones vector is in the kernel modulo two, even after deletion. Thus V has rank four over the rationals, and the only possible prime divisor of a Smith invariant is two, occurring on just the last invariant in the square case.

If this invariant were divisible by four there would be a kernel vector modulo four with an odd entry, by pulling back a coordinate vector through the unimodular column operations. Its reduction modulo two must be all ones. FourPower now applies at \(n_3\) with reduced modulus four, a contradiction. This proves the invariants. In the square case replacing any column by the half sum enlarges the lattice by index two, which proves the asserted basis.

For the degree calculation the monomials \(\prod_i a_i^{j_i/k_i}\), \(0\le j_i<k_i\), span the field over the rationals. Their span is a finite dimensional algebra in a field and hence itself a field. Two have rational ratio exactly when the difference of the vectors \((j_i/k_i)_i\) maps under V to an integer vector. By the saturation calculation the possible differences modulo \(\mathbb Z^4\) are zero and, in the square case only, the all-halves vector. The latter occurs in the grid exactly when all \(k_i\) are even. This gives \(\prod_i k_i/D\) distinct classes.

For completeness, choose one positive representative from each class. They are linearly independent over the rationals. Indeed put \(k=\operatorname{lcm}_i k_i\), let \(E=\mathbb Q(\zeta_k)\) and work in the splitting field over E of the kth-power equations for all representatives. Each representative is an eigenvector for the Galois group over E, since all kth roots of unity are in E. Two characters agree exactly when the ratio lies in E. Distinct character spaces are independent, so a rational linear relation splits into separate relations within each character.

Divide one such relation by one representative. Each resulting number u is real in E with \(u^k\in\mathbb Q\). All its conjugates are real because complex conjugation commutes with the abelian Galois group of E over the rationals. Hence they are \(\pm u\), so each u is an eigenvector for this group with rational eigenvalues. The characters are distinct because no two of the original representatives have rational ratio. Independence of the distinct character spaces over the rationals proves the claim and the degree formula. In both uses, independence follows by applying a group element distinguishing two characters to a shortest relation and subtracting a scalar multiple of the relation.
