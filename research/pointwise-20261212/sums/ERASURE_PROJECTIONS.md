# Arbitrary macroscopic erasures on a critical Collatz segment

**Proposed written theorem.** Take positive shortcut segments of length \(N=O(L)\) whose heights are \(2^{L+o(L)}\) throughout. Logarithms in this note are binary. Observation of the parity words on *any* fixed number of intervals totaling more than \((1+\epsilon)L\) dates, plus a sublinear amount of side information, recovers the segment. This remains true for observation of sums of affine numerators, with the same additive relations before and after projection. A weighted form allows portions of the information to come instead from real intervals and from divisibility by 2 and 3. The proof is ineffective.

The contiguous \(L+o(L)\) case for individual parity words follows immediately from the ordinary residue bijection. For noncontiguous intervals the main tool is the rational subspace theorem, as in the earlier [three-block calculation](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CRITICAL_CRT.md). Controlling several separated blocks at once requires excluding all proper rational dependencies among the terms that remain. The small partition below handles that step and also permits balanced sums with a growing number of terms.

## Statement

Fix \(D<\infty\) and a positive integer \(J\). Take a family of shortcut segments
\[
 Y(t+1)=(3^{p_t}Y(t)+p_t)/2,\quad p_t=Y(t)\bmod2,\qquad
 0\le t<N,\quad N\le DL ,
\]
with
\[
                       \max_{0\le t\le N}|\log Y(t)-L|=o(L)
\]
uniformly over the family. Use any common partition \(0=t_0<t_1<\cdots<t_J=N\). Let \(Y_j=Y(t_j)\), \(\ell_j=t_j-t_{j-1}\), \(q_j=\sum_{t_{j-1}\le t<t_j}p_t\), and
\[
 C_j=\sum_{t_{j-1}\le t<t_j,\ p_t=1}2^{t-t_{j-1}}
                  3^{\sum_{t<u<t_j}p_u},
 \qquad 2^{\ell_j}Y_j=3^{q_j}Y_{j-1}+C_j .
\]
For a nonzero integer \(z\) let \(s(z)=|z|2^{-v_2(z)}3^{-v_3(z)}\), and set \(s(0)=1\). Fix in advance any \(K=K(L)\ge2\) with \(\log K=o(L)\).

One can partition the family into \(2^{o(L)}\) classes with all \(q_j\) fixed on each class. On a class, take **any** balanced integer combination \(\Delta\) of the rows with sum of absolute coefficients at most \(K\). Balanced means that the coefficients sum to zero. Then either all \(\Delta Y_j,\Delta C_j\) vanish or all \(\Delta Y_j\ne0\) and
\[
 \boxed{\displaystyle
 \sum_{j=1}^J\big(\ell_j-\log s(\Delta C_j)\big)
       +v_2(\Delta Y_J)+(\log 3)v_3(\Delta Y_0)
 \ \le\ \min(\log|\Delta Y_0|,\log|\Delta Y_J|)+o(L).}              \tag{1}
\]
The \(o(L)\) is uniform in the chosen combination, the class and the cuts. In particular the right side is at most \(L+o(L)\). In the nontrivial alternative each summand on the left is nonnegative for all sufficiently large L.

### Consequences

* For an arbitrary subset of the blocks of total length \(>(1+\epsilon)L\), projection to just those \(C_j\)'s preserves *and reflects* every such balanced relation. This is simultaneous for all subsets. In the language of additive combinatorics the projection on a class is a Freiman isomorphism of order \(\lfloor K/2\rfloor\). It gives exactly the same cardinality of each \(r\)-fold sumset as the initial heights in that class, \(2r\le K\).
* More generally let \(0\le u_j\le\ell_j\). A comparison with \(|\Delta C_j|\le2^{\ell_j-u_j+o(L)}\) and \(2^{a_j}3^{b_j}\mid\Delta C_j\) saves at least
\[
        \min\{\ell_j,\ u_j+a_j+b_j\log 3\}-o(L)
\]
bits in (1). Thus for the individual rows one can read the interval index at precision \(2^{\ell_j-u_j}\) and the residue modulo \(2^{a_j}3^{b_j}\) in each block. A sum of the savings above \(L+\epsilon L\) suffices. For comparisons of sums, use the corresponding bound on the differences of the sums themselves.
* Inside a parity block, its first \(a\) bits determine \(C_j\bmod2^a\) if \(q_j\) is fixed, and a known suffix containing \(b\) odd departures determines \(C_j\bmod3^b\) if its position is fixed. The first assertion follows by deleting the later terms and the second by deleting the earlier ones. Equivalently refine the common partition at the observation boundaries. For individual words the number of possible auxiliary records, including any fixed number of observation boundaries chosen separately for each row, is still \(2^{o(L)}\). To compare additive relations, the same cuts must be used throughout one class.
* For example, for uniform \(X\) in any family of distinct starts, observing any fixed number of parity intervals with total length \(>(1+\epsilon)L\) gives \(H(X\mid\text{observations})=o(L)\). Likewise one can restrict to a largest class to retain the full cardinality exponent and get injectivity there.

## Proof

### Subexponential partition

At each odd departure the logarithmic correction beyond the multiplicative rule is \(\log(1+1/(3Y(t)))\). Summing gives, on every subinterval of length \(l\) with \(q\) odd departures, \(q\log 3=l+o(L)\) uniformly. In particular
\[
 C_j\le 2^{\ell_j+o(L)},\qquad
 Y_i=\lambda_{ik}Y_k+R_{ik},\quad
        |\lambda_{ik}|,\ |\lambda_{ik}^{-1}|,\ |R_{ik}|\le 2^{o(L)}
\]
for every pair of cuts. The latter affine coefficients \(\lambda_{ik}\) are fixed when the \(q_j\)'s are fixed. This follows by composing the block formulas and taking inverses when needed.

Choose \(r=r(L)\to\infty\), \(r=o(L)\), sufficiently large to dominate by a factor tending to infinity the uniform nonnegative logarithmic errors in these bounds and \(\log K\). Partition by all counts, all \(Y_j\bmod2^r\), and the interval indices of \(C_j\) at width \(2^{\ell_j-r}\), using half-open intervals starting at integer multiples of this width. These records have \(o(L)\) bits, including when a width is less than one.

Within a class a nonzero \(z_j=\Delta C_j\) satisfies \(|z_j|\le K 2^{\ell_j-r}\). Each \(d_i=\Delta Y_i\) is either zero or has magnitude at least \(2^r\). The affine approximation then shows that if any \(d_k=0\), all the \(d_i\) are zero, so every \(z_j=0\). Otherwise all \(d_i\ne0\).

### Eliminating proper relations

Assume the second alternative. Write \(Q=\sum q_j,\ Q_j=\sum_{k\le j} q_k\). Concatenation gives
\[
                X_0+\sum_{j:z_j\ne0}X_j+X_*=0,                      \tag{2}
\]
where the nonzero integers are
\[
 X_0=3^Q d_0,\qquad X_j=2^{t_{j-1}}3^{Q-Q_j}z_j,\qquad X_*=-2^N d_J .
\]
Pass to any subsequence with fixed support. On this subsequence **no fixed rational relation independent of (2) can hold infinitely often**. Indeed subtract a multiple of (2) to remove \(X_0\), and clear constant denominators. If an internal term is left, take the first such index j, with nonzero coefficient c. All later terms are divisible by \(2^{t_j}\). Consequently \(2^{\ell_j}\mid c z_j\), impossible by \(0<|c z_j|\le |c| K 2^{\ell_j-r}<2^{\ell_j}\) eventually. A nonzero multiple of \(X_*\) alone cannot vanish.

### The product estimate

Use the rational case of the [Subspace Theorem, Evertse and Ferretti §1.1 (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2), with places \(\infty,2,3\). In particular for integral nonzero vectors of maximum coordinate at most \(2^{O(L)}\), if the product of the absolute values of a fixed basis of rational linear forms at each place is \(<2^{-\epsilon L}\), the vectors belong to finitely many proper rational subspaces. This follows immediately from (1.1) since at omitted places the vector norms are at most one. Equivalently divide by the common gcd, which cannot increase the product.

Use (2) to eliminate \(X_0\), so the remaining terms are the coordinates. At infinity and at 2 take all forms except \(X_0\), and at 3 take all forms except \(X_*\). Each list is a basis, since the one relation has nonzero coefficient at every term. Their product is exactly
\[
  3^{-Q}\ |d_J|\,|d_J|_2\,|d_0|_3
                  \prod_{j:z_j\ne0}s(z_j).                         \tag{3}
\]
Indeed each internal term is used at all three places, canceling all its powers of 2 and 3 by the product formula. The last term occurs at infinity and 2, and the initial term only at 3. In this calculation \(|X_0|_3=3^{-Q}|d_0|_3\), and \(3^{-Q}=2^{-N+o(L)}\).

This product is at least \(2^{-o(L)}\). Otherwise pass to a subsequence with a fixed exponential saving. There are finitely many supports. On one support the subspace theorem would give a fixed additional rational relation on a further infinite subsequence, which was just excluded. In dimension one the product for a nonzero integer over the three places is at least one directly. This yields (1) with \(\log|d_J|\) on the right. Since \(d_J=\lambda_{J0}d_0+O(2^{o(r)})\), with both endpoint magnitudes at least \(2^r\) and \(|\log\lambda_{J0}|=o(r)\), the two logarithms differ by \(o(L)\). This proves (1).

## Limit of the result

The projection theorem alone permits a set of rows of cardinality \(2^{aL}\) for \(0<a<1\), even when the observation budget is much larger than L. It gives a recovery rule in terms of information already present in the path. It does not prove that a prescribed positive orbit descends.

[ErasureCoordinates.lean](ErasureCoordinates.lean) checks concatenation of the aggregate block equations and the finite exclusion of an independent relation by the binary divisibility argument. It takes the narrowness inequalities after clearing denominators as hypotheses. Run `lean -DwarningAsError=true ErasureCoordinates.lean` with Lean and Mathlib 4.36. The asymptotic partition and the application of the Subspace Theorem are on paper.
