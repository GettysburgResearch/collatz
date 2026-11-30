# Pulling a low-density interval back across a square gap

**Source-qualified conditional consequence.** Let \(f\) be a binary ordinary-component mark satisfying \(f(u)\le f(u^2)\) for every positive \(u\). Write \(p(I)\) for the number of marked *odd ternary units* in a real interval \(I\), divided by its real length. For \(J=[a,b]\subset[Y,2Y]\), let \(H=b-a>0\), and, for \(\sigma=0,1\), put
\[
 I_\sigma(J)=[\sqrt{2^\sigma a},\sqrt{2^\sigma b}].
\]
Uniformly for sufficiently large \(Y\) there are absolute \(C,D\) such that
\[
       p(I_\sigma(J))\le C(\log Y)^D p(J)+C/|I_\sigma(J)|.             \tag{1}
\]
The same result holds for the zero label under the reverse square comparison, on replacing \(f\) by \(1-f\). The two choices of \(\sigma\) are the two inverse branches of angle doubling when the upper logarithmic octave is folded by powers of two.

To verify the fixed power-of-two fold, take any marked odd unit \(m\) whose entire preceding square gap lies in \(2^\sigma J\). Use the [odd-unit population in every square gap](../explorer_a/ODD_UNIT_POPULATION_IN_EVERY_SQUARE_GAP.md). That proof pins the excess clock \(\ell\), grade \(g\), and carry bin, then puts the actual unit endpoint \(Z\) through the physical inverse row of depth \(g\), total \(\ell\), inverse factor \(A=2^\ell/3^g\). Apply the same input at total \(\ell-\sigma\) and depth \(g\). Its deviation \(|\ell-\sigma-2g|=O(\sqrt{g\log g})\) remains in the cited range. For each \(Z\) this gives \(\gg (A/2^\sigma)(\log m)^{-D_1}\) distinct odd unit sources \(w=(A/2^\sigma)(Z-\beta)\) with the same bounded nonnegative inverse correction. The proven \(\gg (m/A)(\log m)^{-D_2}\) distinct \(Z\)'s still have disjoint source rows at the one total \(\ell-\sigma\). Every \(2^\sigma w\) is in the preceding gap of \(m\) by the identical real formula and fixed positive margins in that proof. Also \(w\) reaches the same \(Z\) as a square of a true ancestor of \(m\), so the one-way premise gives \(f(w)=1\). This yields \(\gg m2^{-\sigma}(\log m)^{-D}\) different marked odd units \(w\) in \(J\) for each retained \(m\). For different \(m\) these scaled gaps are disjoint. There are at most two boundary root sites in \(I_\sigma(J)\) whose full gaps cannot be used. Sum the lower bounds and use \(|I_\sigma(J)|\asymp H/\sqrt Y\) and \(m\asymp\sqrt Y\) to obtain (1).

For any fixed \(t\), perform any succession of \(t\) such pullbacks. Their widths satisfy
\[
       H_j\asymp 2^{-j}H Y^{2^{-j}-1}.
\]
Indeed the composed endpoint map is \(x\mapsto c x^{2^{-j}}\) with \(1\le c<2\), and one applies the mean-value theorem. At intermediate levels the containing octave starts at a constant times \(Y^{2^{-j}}\). Consequently when \(H=Y^\kappa\) for fixed \(\kappa>1-2^{-t}\), a bound \(p(J)\le(\log Y)^{-P}\) gives uniformly on all \(2^t\) pulled-back intervals
\[
 p(I_t)\ll_t (\log Y)^{tD-P}
              +O_t\!\left((\log Y)^{tD}Y^{-(\kappa-1+2^{-t})}\right).
\]
In particular the [superlogarithmic purity construction](../explorer_a/FORCED_SUPERDIFFUSIVE_FUSION.md) for a complementary positive-density mark can be propagated backwards to any fixed number of square-root levels, choosing its initial purity exponent as large as required. This is conditional on the direction of square comparison used in (1). For a fixed \(\kappa<1\) and \(2^{-t}<1-\kappa\) the individual pulled-back intervals have width tending to zero. The incomplete end gaps in (1) then carry the whole bound. This prevents using this particular interval estimate for the long transfer chain in [the ordinary rounded-root discrepancy theorem](../explorer_c/ROUNDED_ROOT_COMPONENT_TRANSFER.md). A fixed-target or superpure high interval has not been shown to contain an opposite marked root at one of its own admissible preimages.

## A whole neighborhood at each selected square root

There is a pointwise consequence of the [stretched-exponential impurity bound](../explorer_a/SUBQUADRATIC_RECTANGLE_SYNCHRONIZATION.md). Choose fixed \(1/2<\gamma<1\). Suppose a selected ordinary center \(x\in[X,2X)\) has marked fraction at most \(\exp[-(\log X)^\eta]\) on every integer interval containing \(x\) of length at most \(X^\gamma\), for the fixed \(\eta>0\) in that theorem applied to the complementary mark. For each fixed \(0<c<1\), each \(\sigma=0,1\), and all large \(X\), every odd ternary unit \(m\) with
\[
        |m-\sqrt{2^\sigma x}|\le \exp[c(\log X)^\eta]
\]
is unmarked under the one-way square premise. Indeed a single interval containing \(x\) of length \(O(\sqrt X\exp[c(\log X)^\eta])<X^\gamma\) contains all their normalized preceding gaps. It contains at most \(O(\sqrt X\exp[-(1-c)(\log X)^\eta])\) marked sites. A single marked unit root there would supply \(\gg\sqrt X/(\log X)^D\) marked odd units by the folded inverse row above. For large \(X\) these bounds are incompatible. The neighborhoods are around the actual square roots of the selected centers; the existence of a center with an opposite marked unit in its neighborhood is still the missing input for a contradiction.
