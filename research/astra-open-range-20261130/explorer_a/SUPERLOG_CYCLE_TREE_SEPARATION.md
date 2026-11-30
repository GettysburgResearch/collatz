# Superlogarithmic edit separation between a disjoint ordinary cycle and an inverse tree

**Status: PROPOSED written proof, 2026-11-29.** The external input is Schlickewei's established \(S\)-adic Subspace Theorem. The asymptotic is ineffective. The universal covering condition in Corollary 3 remains OPEN.

Use the shortcut map \(T(n)=n/2\) on even inputs and \(T(n)=(3n+1)/2\) on odd inputs. Length and grade count shortcut steps and odd shortcut departures. Alignments use matching columns, unit-cost substitutions and single-letter insertions/deletions. An alignment vertex records the pair of consumed indices, including holds.

## 1. Boundedly many edits preserve the leading ternary divisibility cost

**Lemma 1.** Fix a finite set \(F\) of positive native states and a nonnegative integer \(B\). Consider any pair of ordinary positive paths with an alignment using at most \(B\) edits. At every edit require both vertices of its *native* step/hold to lie in \(F\). The native heights at other columns are unrestricted. Assume that the two states differ at every aligned vertex. Let \(m,a\) be the length and grade of the comparison path, and let \(d_0\) be the difference (comparison minus native) at the **later**, forward-terminal pair of states. For every \(\epsilon>0\) there is a constant \(C(F,B,\epsilon)\) such that
\[
 a\log3\ \le\ \log(1+|d_0|)+\epsilon m+C(F,B,\epsilon).                \tag{1}
\]
The comparison's starting height, the lengths of individual matching runs, and all comparison interior heights are unrestricted.

**Backward columns.** Read a block in reverse. In a given column write \(u,u'\) for the later and earlier native states and \(y,y'\) for the corresponding comparison states. Put \(r=1\) for a comparison step and \(r=0\) for a hold, and \(e=1\) for an odd comparison step, zero otherwise. Then \(3^e y'=2^r y-e\). Hence for \(d=y-u,d'=y'-u'\),
\[
 3^e d'=2^r d+c,\qquad c=2^ru-e-3^eu'.                               \tag{2}
\]
On every matched column \(c=0\). On edits \(c\) belongs to a fixed finite set determined by \(F\). Index the edits in backward order. For edit \(j\), let \(r_j\) be the cumulative comparison length *through* that column and \(t_j\) the cumulative comparison grade *before* it. Iterating (2), with \(d_*\) the difference at the earlier/forward-initial vertex, gives the exact integer identity
\[
 3^a d_* = 2^m d_0+\sum_j c_j 2^{m-r_j}3^{t_j}.                       \tag{3}
\]
The two clocks are taken on the indicated sides of each edit, including when one arm holds.

**Contradiction and clustering.** If (1) fails, there is a sequence with \(m\to\infty\) and \(1+|d_0|\le 3^a\exp(-\epsilon m)\). Pass to a subsequence with fixed number of edits, fixed \(c_j\), and each successive nonnegative gap in \(0,r_1,\dots,r_h\) either fixed or tending to infinity. The fixed gaps form clusters. Within a cluster all grade differences are bounded, since they count at most the comparison steps between the two columns plus one. Pass again to make them fixed. Thus the terms \(2^{-r_j}3^{t_j}\) within a cluster are fixed rational multiples of one representative.

Absorb the bounded initial cluster adjoining zero into
\[
 g=d_0+\sum_{j\text{ in initial cluster}}c_j2^{-r_j}3^{t_j}.
\]
By (3) restricted to the prefix through the last such edit this is \(3^{a'}2^{-m'}d'\), where \(m'\) is bounded and \(d'\) is an actual nonzero aligned difference. With no initial edit it is just \(d_0\). In particular \(g\ne0\), its denominator divides a fixed power of 2, and \(|g|\le |d_0|+O(1)\). Combine each remaining cluster and discard those of zero combined coefficient. With fixed nonzero rationals \(h_i\) the identity becomes
\[
 3^a d_*=2^m g+\sum_{i=1}^{k} h_i2^{m-R_i}3^{U_i},                   \tag{4}
\]
where \(R_1\to\infty\) and all \(R_{i+1}-R_i\to\infty\) when the corresponding indices exist. All \(R_i,U_i\) are nonnegative and at most \(m\). With \(k=0\), (4) implies \(v_3(g)\ge a\); its bounded denominator and \(g\ne0\) give \(|g|\gg3^a\), a contradiction.

**Subspace Theorem.** For \(k\ge1\) take the integral vector
\[
 X=(2^mg,\ 2^{m-R_1}3^{U_1},\dots,2^{m-R_k}3^{U_k}).
\]
Integrality of the first coordinate holds eventually since the denominator of \(g\) is bounded and dyadic. At infinity and at 2 use all coordinate forms. At 3 retain coordinates 1 through \(k\) and replace coordinate 0 by \(X_0+\sum h_iX_i\). At each place the forms are independent. Each pure \(\{2,3\}\)-unit coordinate contributes 1 upon multiplication across the three places. The full local product is at most
\[
 |g|\,|g|_2\,3^{-a}\ll(1+|d_0|)3^{-a}\ll\exp(-\epsilon m).
\]
Here \(|g|_2\ll1\) even though its numerator is variable. Further, \(\|X\|_\infty\le\exp(Cm)\) for an absolute \(C>0\) eventually along the sequence by \(|d_0|\le 3^m\). With a smaller fixed \(\eta>0\) the local product is at most \(\|X\|_\infty^{-\eta}\). Schlickewei's \(S\)-adic Subspace Theorem yields a fixed nontrivial rational linear relation along a subsequence. The primitive-vector version suffices: division by the integer gcd \(G\) divides the local product by \((G|G|_2|G|_3)^{k+1}\ge1\) and does not increase the sup norm.

After division by \(2^m\) this relation is among \(g,2^{-R_i}3^{U_i}\). If any coefficient on the latter terms is nonzero, choose the largest such index. Its 2-adic valuation after multiplication by its fixed rational coefficient is strictly smaller than those of the other nonzero summands eventually, since the gaps tend to infinity and \(v_2(g)\) is bounded below. A unique term of minimal valuation cannot sum to zero. The only remaining possibility would force \(g=0\), already excluded by the actual aligned vertex. This proves (1).

## 2. Arbitrarily many edits per block

**Theorem 2.** Fix a positive ordinary cycle, a phase on it, and a positive integer \(b\) outside it. Let \(D_b(N)\) be the least Levenshtein distance of the first \(N\) parities at that phase to the word of any positive ordinary path ending at \(b\), allowing every depth. Then
\[
 \lim_{N\to\infty}\frac{D_b(N)}{\log N}=+\infty.                       \tag{5}
\]

Let the cycle have length \(P\) and grade \(k>0\), set \(\rho=k/P>0\) and \(\delta=\log2-\rho\log3>0\). Positivity of \(\delta\) follows by multiplying the cycle's step gains, whose correction \(\prod_{u\ {\rm odd}}(1+1/(3u))\) is strictly greater than 1. No state of a path ending at \(b\) can agree at any aligned vertex with the cycle.

Choose any fixed block budget \(B\ge1\), and read an alignment in reverse in at most \(\lfloor s/B\rfloor+1\) successive blocks, each containing at most \(B\) edits, where \(s\) is total edit cost. For a block let \(m,a\) denote its comparison length and grade. The native length differs from \(m\) by at most \(B\), its grade differs from \(a\) by at most \(B\), and periodicity bounds its deviation from \(\rho\) times its native length by \(P\). Thus \(a=\rho m+O_{B,P}(1)\). Take \(\epsilon=\rho\log3/2\) in Lemma 1. With \(Y=\max(2,\max(\text{native cycle}),y_{\rm later})\), (1) gives
\[
 m\le L\log Y+C_B,\qquad L=2/(\rho\log3),                               \tag{6}
\]
with \(L\) independent of \(B\).

Each actual comparison predecessor is at most its pure inverse multiplicative gain times its successor, also on holds. Therefore \(y_{\rm earlier}\le y_{\rm later}2^m/3^a\). Since \(\delta>0\), the new maximum satisfies
\[
 \log Y_{\rm next}\le\log Y+\delta m+C'_B
              \le R\log Y+C''_B,\qquad R=1+\delta L>1.                  \tag{7}
\]
The initial backward value \(Y=\max(2,\max(\text{cycle}),b)\) is fixed. Summing (6) under (7) shows that total comparison length, and also total native length \(N\) (at most \(B\) extra per block), are at most \(K_B R^{\lfloor s/B\rfloor+1}\). In particular
\[
 \liminf_{N\to\infty}D_b(N)/\log N\ \ge B/\log R .
\]
The geometric base \(R\) is the same for every \(B\). Take arbitrary fixed \(B\) before the limit. No uniformity in the ineffective constants \(K_B\) is asserted. This proves (5). A fixed finite preperiod changes the comparison to the periodic tail by at most its length.

**Corollary 3.** Positive Collatz convergence is equivalent to the assertion that for every fixed positive \(x\) there exists a finite constant \(K_x\) such that \(D_1(N)\le K_x\log(N+2)\) for all \(N\). Convergence gives an eventual bound 1. A nonstandard eventual cycle contradicts (5). On an infinite simple positive orbit, the PR224 record-time square-root lower bound rules out any such \(K_x\). The latter source's elementary harmonic-sum variant also suffices for this asymptotic conclusion. Existence of the proposed upper bound for arbitrary ordinary \(x\) is OPEN.

## Provenance

* PR224, full commit 897d387afab16df2479220f5c77ec4cd2d6c1cd8, research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md. Equations (4)–(7) give simple-orbit record separation and a finite logarithmic cycle coefficient. The arbitrary-\(B\) block bound above is additional.
* H. P. Schlickewei's 1977 \(p\)-adic Subspace Theorem in the primitive integral formulation of J.-H. Evertse, [The p-adic Subspace Theorem, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf). Use equal numbers of forms and variables, and the three places infinity, 2, and 3.
* No Lean formalization of the Subspace Theorem, limiting argument, or coverage is being claimed.

## 3. Elementary simple-orbit input for Corollary 3

Here is a direct proof of the required divergent-orbit implication, which removes the external interval-compression theorem from the list of dependencies. Let \(x_0=x,\ldots,x_N\) be pairwise distinct positive integers on a raw forward path disjoint from the tree of \(b\). Choose a comparison alignment to a path \(y_0,\ldots,y_m=b\) with \(s=D_b(N)\). Write \(Z_N=\max_{i\le N}x_i\) and \(\alpha=\log_2 3\). Absolute implicit constants below also allow fixed \(x,b\).

A native step has gain \(3^{e}/2\) times the correction \(1+1/(3x_i)\) when odd and 1 otherwise. On any aligned suffix the product of all native corrections is at most \(N+1\): if its distinct odd inputs are \(z_1<\cdots<z_j\), then \(z_i\ge i\) and
\[
 \prod_{i=1}^j(1+1/(3z_i))\le \prod_{i=1}^j(1+1/i)=j+1\le N+1.
\]
All comparator corrections are at least 1. The ratio of the two products of pure gains is at most \(3^s\), since on each column the gains are in \(\{1/2,1,3/2\}\) and matched columns cancel. Hence \(x_N y_0\le xb\,3^s(N+1)\). Applied to an aligned suffix, starting at the pair \((i,j)\), the same argument gives
\[
 y_j\le b\,3^s(N+1)x_i/x_N .
\]
At a record \(x_N=Z_N\), all \(x_i/x_N\le1\). Consequently every state on both paths is at most \(xb\,3^s(N+1)\). At the start of a matched run of length \(\ell\), the nonzero integer state difference is divisible by \(2^\ell\). Positivity and the common height bound give
\[
 \ell\le\log_2(xb)+\alpha s+\log_2(N+1).
\]
There are at most \(s+1\) such runs, and at most \(s\) native letters consumed in edit columns. Therefore
\[
 N\le s+(s+1)[\log_2(xb)+\alpha s+\log_2(N+1)] .
\]
In particular the record liminf of \(D_b(N)/\sqrt N\) on an escaping fixed ordinary orbit is at least \(1/\sqrt{\log_2 3}\). Along any subsequence on which \(s/\sqrt N\) stays bounded the logarithmic error divided by \(N\) tends to zero; unbounded ratios need no estimate.

**Finite formal check.** SparseEditBlocks.lean was compiled locally with Lean 4.36.0 and Std. It verifies (2), the vanishing correction on a matched column, and the complete arbitrary-list sparse product identity (3) in recursive form. Its axiom reports contain only propext, Classical.choice, and Quot.sound as applicable. The analytic and asymptotic results are written proofs.

The finite actual-path replay in `check_sparse_edit_blocks.py` tests 31,360 raw alignments and their prefix identities using explicit exceptions, and also passes under Python optimization. QUANTITATIVE_INVERSE_PERIODIC_PIECES.md gives a stronger order for the cycle term.
