# Checkpoint 16: rare pure windows and a shared physical carry

**Independent coordinator reconstruction. VERIFIED at the stated source-qualified written scope. Collatz remains open.** The parent is PR225 at 95836ea73ef61280f52a2978dfa407dec1fd9426, tree 015f6af842e034ce2b8bc7b35fa9a480e21c31dd. This review covers the exact file contents identified below; it makes no claim of a new formal proof of the analytic statements.

| Reviewed file under research/astra-open-range-20261130 | SHA-256 |
|---|---|
| explorer_a/FORCED_SUPERDIFFUSIVE_FUSION.md | a025f2793160d612ab4ffe3652e4231aed589106fc7afd5ede9036ff3b03b42c |
| explorer_b/COMMON_CARRY_SIGNED_ARMS.md | 3df6dfa67e3a0cb8018bb7a0bcb3dc1327fded2f815032c89efb52e95c221f1a |
| explorer_a/ODD_UNIT_POPULATION_IN_EVERY_SQUARE_GAP.md | ebcfff9231a3ee112e77300eabc6f3eb93ff7f3b269e88408f4b51e91a265625 |

## 1. Exact forcing of mixed moves

For two live arms \(X,3^dX+a\), \(d>0\), a common parity step decreases the binary valuation of their difference by exactly one. Thus the first mixed departure occurs at
\[
t=v_2((3^d-1)X+a).
\]
If \(v_2(a)<v_2(3^d-1)\), the former valuation fixes \(t\). Otherwise the first input bit can make \(t=v_2(3^d-1)\). At a positive mixed date the bit at position \(t\) remains free and selects which arm is odd. At date zero no earlier bit was imposed. Choosing the lower-grade arm odd decreases the effective-grade difference by one on a nonempty cylinder.

The exact valuations are \(v_2(3^d-1)=1\) for odd \(d\), and \(2+v_2(d)\) for even \(d\). Their sum over \(1\le d\le D\), including one departure per move, is \(O(D)\). The forcing cost is therefore linear in the starting grade gap. This is an existence statement for a selected binary extension, not a typical hitting-time estimate.

## 2. The complete superdiffusive family

The pinned PR222 packing recurrence, followed by the scalar counted nonfusion bound, leaves \(M=O(H/\sqrt L+1)\) representatives, grade diameter \(O(H)\), and polynomial residuals on a prefix set of fixed positive mass, for \(H=C_0\sqrt{L\log L}\). The neighbor/Fatou argument from the earlier all-arm note controls the expected diameter; it does not require independence between pairs.

After rebasing at a lowest-grade state, all intercept logarithms are \(O(H+\log L)\). After \(w\) additional dates, any selected pair has grade gap and intercept logarithm \(O(H+w)\). The preceding forcing reaches resonance in \(O(H+w)\) dates. At resonance the original variable's coefficient cancels exactly. The arbitrary-displacement counted-translation estimate from the pinned coalescing-path source then gives a successful state-and-grade fusion extension of another \(O(H+w)\) dates. Previously fused arms stay fused.

The length recurrence \(H+w_{\rm next}\le C(H+w)\) gives
\[
J\le H\exp(O(M))=L^{1/2+o(1)}.
\]
Choose one successful extension per good prefix and pad to a common length. Its mass is at least \(2^{-J}\). The full binary horizon is still a fixed small fraction of \(\log_2Y\), so the ordinary sampling error \(O(2^b/Y)\) is smaller than this rare event. The local odd-progression theorem reads the prescribed invariant mark on each successful cylinder with a fixed positive conditional fraction. All paths remain above the fixed mark boundary.

This verifies the genuine ordinary supply \(Y\exp[-L^{1/2+o(1)}]\). The proof uses the pinned scalar and packing inputs, rather than extending a fixed-particle Brownian limit to a growing family.

## 3. Every power length with prescribed inverse-logarithmic impurity

For a fixed \(\gamma<1\) and \(P>0\), the linear terminal cells have width
\[
X^\gamma\exp(B(\log3)\sqrt{\log X\log\log X}+O(1)).
\]
Inside **each** complete cell, the initial native bits have bounded likelihood. Later candidate-grade tests have the monotone grid upper bound. The compressed intercept reset handles all possible old shifts before selecting the actual trajectory. Choosing its exponent above \(P+8\) pays the polynomial candidate count and the logarithmic number of blocks. The block square-root lengths sum to \(O(\sqrt{\log X})\); the final unexamined stretch has length \(O(\sqrt{\log X\log\log X})\).

Consequently each cell has exceptional fraction \(O((\log X)^{-P-3})\). This uniformity is essential: subtracting a global polynomial exceptional fraction from the rarer supply would be invalid. Applying the all-arm supply to terminal cells gives the stated \(X\exp[-(\log X)^{1/2+o(1)}]\) total location count. The integer weak maximal inequality removes only \(O((\log X)^{-3})\) of each selected cell's centers. Boundary strips of width \(X^\gamma\) are negligible. Every remaining center has impurity at most \((\log X)^{-P}\) on every interval containing it of length at most \(X^\gamma\).

The selected locations depend on the mark. No bound pairs them with an opposite-mark root whose own preceding square gap is the relevant interval.

## 4. Opposite signed grades at the same carry

The common-row note imposes \(z\equiv-1\bmod3^H\), \(H=o(q)\), on one actual central inverse row. Its retained density within the common cofactor interval is still \(\gg q^{-1/2}\). The negative arms use odd substitutions \(3^{H-h}v\); the positive odd-\(h\) arms use \(3^{H-1}v\). The previously proved physical square estimates remain uniform because every additional coefficient has logarithm \(O(H)=o(q)\).

For \(h\ge2\), odd substitution preserves the binary permutation property. For \(h=1\), the quadratic coefficient can be odd, but restriction to each parity class has odd divided difference. Each binary output therefore has at most two preimages, sufficient for bounded likelihood. The late image variation remains at least \(V^{0.07}\) past the common onset. A union over \(2H\) arms with per-arm failure \(O(q^{-3})\) loses \(o(q^{-1/2})\).

The root carries differ from the same \(\beta\) by at most \(r(3/2)^H\). Since \(q=\lceil40\log m\rceil\), \(mr(3/2)^H=o(1)\), so all their unsplit square centers agree up to \(o(1)\). Their square-grade errors are centered at \(-h\) and \(h-2\), with error \(O(\sqrt{q\log q})\).

This preserves one common physical angular point across both signs. It provides no unit-resolution intermediate-value principle, no prescribed exact zero grade, and no component identity.

## 5. The even-root extension

The dense gap theorem now permits every sufficiently large positive \(m\) prime to three. The bounded graft \(m'=(2^dm-1)/3\), with \(2^dm\equiv4\) or \(7\bmod9\), is an odd ternary unit whether \(m\) is odd or even. Its first step is \(2^{d-1}m\), followed by \(d-1\) halvings to \(m\). It has exactly one odd departure and the same carry identity used in the prior proof. Every remaining estimate was applied at \(m'\), so the extension changes no later argument.

No comparable ancestor statement for a root divisible by three is claimed: all of its ancestors are pure dyadic multiples, since an odd departure and all its subsequent even departures are ternary units until the next odd departure, which is again a unit.

## Evidence and publication

The coordinator reconstructed the new arguments against the exact earlier scalar source, the packing recurrence, local progression law, and compressed carry reset. There are no new computational or Lean claims in this checkpoint. The local total remains 46 selected Lean roots plus the two separately counted PR224 roots. The previous checkpoint's complete-checkout receipt is archived alongside this review. The new frozen tree receives the same eleven-command checkout gate before publication; that gate checks repository integrity and bounded regressions, not the full written mathematics.
