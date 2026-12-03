# The all-depth harmonic-mass inequality fails for the ordinary Collatz law

Let \(G_i\) be independent with \(\Pr(G_i=e)=2^{-e}\) for \(e\ge1\). On residues modulo \(3^k\) set
\[
 Y_k=\sum_{j=1}^k3^{j-1}2^{-(G_1+\cdots+G_j)},\qquad
 W_k(r)=3^k\Pr(Y_k=r),\qquad W_0=1.
\]
Define the positive-target mass \(C_k=\sum_{y\ge1,\ y\ {\rm odd}}W_k(y)/[y(3y+1)]\). Weaver's Theorem 2 gives \(C_k\to\tfrac12\log(4/3)(1-b)\). Here \(b>0\) whenever a positive ordinary orbit escapes, using the [positive-lower-density predecessor bound at a fixed odd target coprime to three](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) and the uniform reciprocal bound on simple paths. A depth-independent lower bound \(C_k\ge\tfrac12\log(4/3)\) would therefore exclude every escaping positive orbit. **At depth 13 the actual mass is strictly below that threshold.** The finite inequality is refuted. An asymptotic lower bound with an error tending to zero would still suffice and remains unproved. Finite positive cycles are a separate question. [Weaver, Paper 176, Theorems 1–2](https://rstation.ai/problems/collatz/papers/176/v1)

## A directed bound covering the infinite sum

Let \(q=3^k\). Splitting the first geometric gap at one, or shifting it down by one, gives
\[
 2 W_k(r)=W_k(2r)+3\mathbf1_{2r\equiv1\ (3)}W_{k-1}((2r-1)/3).
\]
Represent \(2r\) modulo \(q\) before division, since the result is read modulo \(q/3\). Nonunits have zero mass for \(k>0\). Unrolling the geometric first gap at a unit gives \(\|W_k\|_\infty\le2\|W_{k-1}\|_\infty\), as the larger possible coefficient sum is \(3(2^{-1}+2^{-3}+\cdots)=2\).

At each depth begin the above recurrence at the upper value \(2^k\) and follow inverse doubling around the unit orbit of length \(2q/3\). Round each new upper value upward to the next multiple of \(2^{-40}\), using the previous depth's upper bounds. All coefficients are nonnegative. Additional complete passes remove excess from the initial estimate while preserving the inequality. With \(q=3^{13}=1,594,323\), summing the resulting upper contributions through odd \(y\le B=65,535\), each rounded upward in units of \(2^{-52}\), gives numerator **644,779,289,646,892**. [Exact integer replay](check_harmonic_lower_bound.py)

The true weights sum to \(q\) on the odd representatives of each complete interval of length \(2q\). The omitted part of the first interval costs at most \(q/(3B^2)\). Subsequent intervals numbered \(j\ge1\) cost at most \(1/(12qj^2)\) each. Consequently
\[
 C_{13}\le\frac{644779289646892}{2^{52}}+\frac{q}{3B^2}+\frac1{6q}
 <\frac{1434}{10000}<\frac17+\frac{1}{3\cdot7^3}<\frac12\log(4/3).
\]
The last inequality uses the first two positive terms for \(\operatorname{arctanh}(1/7)\). The finite certificate covers every positive odd target in the sum. It gives no sign for the limiting deficit.
