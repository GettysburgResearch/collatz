# Iterated sums along one orbit attain exponents arbitrarily close to one

**Alternative proof of an existing project theorem, with a proposed application in §5.** Equation (1) below is [PR 230, SUMPRODUCT §6, equation (14)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SUMPRODUCT.md). The key is to take a smallest possible growth exponent over full-size subsets and transfer the short-shift dilations to a larger sumset. Coarse and fine interval bounds then come from different summands. This version uses a convolution for the two scales. The earlier proof obtains both bounds on the uniform measure by a translation argument. See also its §8 on zero-entropy components.

Fix \(0<a<1\), let \(X=2^L\to\infty\), and assume a segment
\[
 y_{i+1}=T(y_i),\qquad 0\le i<P-1,\qquad P=X^{a+o(1)}
\]
of distinct positive shortcut states, **all** of height \(X^{1+o(1)}\), uniformly. For every subset \(A\) of these states with \(|A|=X^{a+o(1)}\),
\[
      \lim_{r\to\infty}\liminf_{L\to\infty}
                     \frac{\log |rA|}{\log X}=1.                 \tag{1}
\]
Here \(rA\) is the sum of \(r\) copies, with repetitions allowed. Equivalently, every integer sequence \(r_L\to\infty\) with \(r_L=X^{o(1)}\) gives \(|r_L A|=X^{1+o(1)}\). For every fixed \(\epsilon>0\) a fixed number of copies depending only on \(a,\epsilon\) suffices to reach \(X^{1-\epsilon}\) eventually. This does not assert positive density at any fixed order.

## 1. A minimal exponent and its stability

Suppose the result fails. By monotonicity and diagonal selection we have a sequence with \(|rA|\le X^{1-\epsilon}\) eventually for each fixed \(r\), for some fixed \(\epsilon>0\). The same reduction applies to failure of the uniform assertion, by choosing successively larger orders with errors in the hypotheses tending to zero.

Consider all subsequences with arbitrary subsets of these A's of exponent \(a\) and such that the exponents for every fixed sumset order converge. Such subsequences always exist by boundedness and diagonal selection. For such a family take the supremum of the limiting exponents over the positive integer orders. Let \(b\) be the infimum of these suprema over all families, so \(a\le b\le1-\epsilon\).

A family attaining b exists. For each \(n\) choose a family with supremum below \(b+1/n\), take one sufficiently late member with the first \(n\) orders of exponent at most \(b+2/n\) and size exponent within \(1/n\) of a, and ensure the original indices increase. Pass to a subsequence converging at all fixed orders. This gives at most b, hence exactly b. Call the resulting sets A again. We can shrink them further to one octave \([H,2H)\), \(H=X^{1+o(1)}\), and then to one representative of each represented odd grade, the grade being the number of preceding odd ticks. Each operation retains size exponent a by the octave count and the \(O(L)\) maximum run of halvings. The fixed-order upper bounds persist.

Choose integers \(s=s_L\to\infty\) so slowly that \(s=X^{o(1)}\) and
\[
                      |k s A|\le X^{b+o(1)}
                      \quad\text{for every fixed }k\ge1.           \tag{2}
\]
For example raise s to n only after all orders through \(n^2\) have exponent at most \(b+1/n\) from then on. For every family of subsets \(A'\subset A\) retaining exponent a we have
\[
                             |sA'|=X^{b+o(1)}.                     \tag{3}
\]
Otherwise pass to a subsequence falling short of b by a fixed amount and extract limits for every fixed order. By monotonicity this contradicts the definition of b. This reasoning is uniform across any collection of choices satisfying the size assumption uniformly, by selecting a worst case on a violating subsequence. In particular no upper bound on the number of choices is needed.

## 2. Transporting the short shifts

Put \(E=H^{-1}A\), \(B=sE\) and \(F=B+E\). Then
\[
   |B|,|F|=X^{b+o(1)},\qquad |kF-lF|\le X^{b+o(1)}
                                                                   \tag{4}
\]
for every fixed pair of nonnegative integers \(k,l\). For the latter use the elementary inequality
\(|kF-lF|\,|F|\le |(k+1)F|\,|(l+1)F|\) from the difference injection and (2). The convention is \(0F=\{0\}\).

Apply SUMPRODUCT §§1–3 to obtain the shifts of **E**, before taking any sums. By the rotation estimate there is a fixed \(c>0\), which can be reduced to satisfy \(c<\min(1-b,a)/4\), such that
\[
     \sup_x\Pr\{U_E\in[x,x+\rho]\}\le X^{o(1)}\rho,
                 \qquad \rho=X^{-c},                             \tag{5}
\]
for \(U_E\) uniform on E. In fact the angles differ from the pure rotation of step \(\log_2 3\) by \(O(P X^{-1+o(1)})\), a power saving. Its discrepancy has a power saving by the two-logarithm estimate there. Passing to a full-exponent subset of grades loses only \(X^{o(1)}\).

Take fixed \(0<\beta<c/4\), \(\delta=X^{-1+\beta}\), \(Q=\lfloor X^{\beta/3}\rfloor\). For \(QX^{-o(1)}\) distinct \(q\le Q\) there are
\[
         E_q\subset E,\quad |E_q|=X^{a+o(1)},\quad
         \lambda_q E_q\subset E+[-e,e],\qquad e=X^{-1+\beta/3+o(1)}.
\]
Here \(\lambda_q=2^{k+\{q\log_2 3\}}\) with a fixed bounded integer k. This is SUMPRODUCT (4)–(7). The estimate comes from counting pairs in Q-grade windows, pigeonholing the integer part of the drift in the common octave, and adding the per-step logarithmic errors on the q odd ticks. All estimates on these sets are uniform.

Now \(B_q=sE_q\) has exponent b by (3), and \(\lambda_q B_q\subset B+[-\delta,\delta]\) since \(se=o(\delta)\). Take a maximal disjoint collection of translates \(f+B_q\) with \(f\in F\). Its size is at most \(|F+B|/|B_q|=X^{o(1)}\). Maximality covers F by that many translates of \(B_q-B_q\). Consequently \(\lambda_q F\) is covered by \(X^{o(1)}\) translates of
\[
                            B-B+[-2\delta,2\delta].
\]
For each bounded number of additions, subtractions and multiplications of these scalars we obtain, uniformly in the resulting z,
\[
                        N_\delta(F+zF)\le X^{b+o(1)},             \tag{6}
\]
where \(N_\delta\) is covering number by intervals of length \(\delta\). Indeed for zF induct on the operations with a covering by translates of \(kF-lF+[-C\delta,C\delta]\). One can replace \(B-B\) by \(F-F\). At a product apply one dilation to the covering for the other, using the covering for each dilated F. Every scalar and number of copies stays bounded. Use (4) at the end.

The separated-slope argument of SUMPRODUCT §3 gives a bounded \(\delta\)-separated set D of such z with \(|D|\ge\delta^{-1}X^{-o(1)}\). To recall the construction, fix J large enough that rotation discrepancy on Q dates is \(o(\delta^{1/J})\). At spacing \(d=\delta^{1/J}\) keep a d-separated set of \(d^{-1}X^{-o(1)}\) slopes. Its least gap g is in \([d,d X^{o(1)}]\). Thin to spacing at least \(10(1+\operatorname{diam})g\), retaining the size exponent. The sums of J such digits times \(1,g,\ldots,g^{J-1}\) have separation at least \(g^J\ge\delta\), by bounding the tail after the first differing digit. They use a bounded number of operations since g itself is a difference of slopes.

## 3. Collision using two scales

Use independent \(U_E,U_B\) uniform on E and B respectively. The law \(\mu\) of \(U_E+U_B\) is supported on F. It has both bounds
\[
 \sup_x\mu([x,x+\rho])\le X^{o(1)}\rho,
 \qquad
 \sup_x\mu([x,x+2\delta])\le X^{-b+\beta+o(1)}.                   \tag{7}
\]
For the first bound, condition on \(U_B\) and use (5). For the second bound, condition on \(U_E\) and count the \(H^{-1}\)-lattice points using (3). No regularity of the uniform law on B at the coarse scale is needed.

Take four independent samples \(U,U',V,V'\) of \(\mu\) and independently z uniform on D. By (6) and Cauchy–Schwarz the probability of
\[
                      |U-U'+z(V-V')|\le\delta
\]
is at least \(X^{-b-o(1)}\). When \(|V-V'|\le\rho\), the cost of this restriction times the conditional bound on \(U'\) from (7) gives at most \(X^{-b+\beta-c+o(1)}\). On the complementary event the conditional probability over z is at most \(X^{o(1)}\delta/\rho\) by separation and cardinality. Both are smaller by a fixed power since \(\beta<c\) and \(b+c+\beta<1\), a contradiction.

## 4. Remaining difficulty

The assertion concerns ordinary integer sums. In particular if starts are restricted by freezing \(o(L)\) bits at a fixed number of cuts, a most frequent restriction still satisfies the theorem. This does not by itself generate a long arithmetic progression inside a prescribed order of sums. In a proposed use of high-order additive relations, the number of frozen bits needed to make the relations exact can depend on the order of the sums. Taking that order as a function of a density obtained *after* freezing can be circular. We claim neither a polynomial-length progression of prescribed order nor exclusion of a long trajectory from (1) alone.

## 5. Consequence for projections of additive relations

Apply [the erasure theorem](ERASURE_PROJECTIONS.md) to windows of length \(O(L)\) on the segment in §1. Discarding the final \(O(L)\) starts is harmless. For any subexponential order \(r_L\to\infty\) take its relation budget \(K=2r_L\). Intersect any set of starts of full exponent a with a most frequent partition class. There are still \(X^{a+o(1)}\) points and (1) still applies. Thus for every choice of blocks with total length above \((1+\epsilon)L\), the number of distinct coordinatewise sums of \(r_L\) projected numerator vectors is exactly \(X^{1+o(1)}\), in the sense of exponents. Both bounds follow from the equality with the number of ordinary sums of starts on the class.

One can omit the low-residue records of \(Y_i\) in the partition for the basic zero-relation test. If one \(d_i=0\), the small sizes of \(z_j/2^{\ell_j}\) and of \(z_j/3^{q_j}\) propagate this equality to the two neighboring cuts by integrality, and hence to all cuts. This observation by itself does not remove the issue of choosing the precision in advance.
