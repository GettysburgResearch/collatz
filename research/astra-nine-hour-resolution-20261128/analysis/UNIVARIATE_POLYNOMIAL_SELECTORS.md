# Normal lifts for univariate polynomial residue selectors

**Written restriction on the proposed polynomial search.** Read an ordinary canonical binary numeral from its leading one. Start at a fixed nonnegative integer score; when appending the digit \(s\in\{0,1\}\) at prefix residue \(r\bmod3\), replace the score \(x\) by \(P_{s,r}(x)\), for a fixed polynomial with nonnegative integer coefficients. Call the final score \(V(n)\). There is no such score weakly decreasing along all \(n\to Tn\) for \(n\ge2\) and decreasing strictly at every even input in residue two modulo three, or at every odd input in that residue. The argument applies regardless of the implementation of administrative rewrite comparisons. It leaves Collatz convergence unresolved.

The normal-lift construction is due to Wren and Weaver, with Nashida's earlier finite-random-word inputs. Wren's Corollary 2 gives a binary-normal \(2\)-adic point \(z\) and arbitrarily large lengths \(S\) for which the number \(k\) of odd departures satisfies \(k\log_2 3\ge(1+\delta)S\) with some fixed \(\delta>0\). See also the strict positive-drift comparison (G16) in Weaver's treatment. The new reduction below takes two logarithms of the scalar polynomial composition and uses the additive degree statistic. No re-verification of the outside normality theorem is claimed. [Wren 40, Corollary 2 and §§5.4–5.5](https://rstation.ai/problems/collatz/papers/40) · [Weaver 45, positive-rate comparison](https://rstation.ai/problems/collatz/papers/45) · [Weaver and Wren 53, normal integer lift](https://rstation.ai/problems/collatz/papers/53)

## Constant digits and activation

A constant binary update would give a bounded score on an entire residue class of \(n\bmod6\). For the odd selector, every such class contains sources with arbitrarily many consecutive odd departures after at most one initial halving. Take \(n=2^h u-1\) or \(n=2(2^h u-1)\), according to the required parity, choosing \(u\) in a suitable residue class modulo three and positive. All odd departures after the first lie in residue two. These finite prefixes stay above one for large \(h\) and force the initial scores to be unbounded. For the even selector, its own termination implication and the ordinary residue count give \(2V(m)\ge\log_2 m-1\) on all ternary units, as proved in [RATIONAL_SELECTOR_SCALARIZATION.md](RATIONAL_SELECTOR_SCALARIZATION.md). If the alleged reset ends at a nonunit, append one fixed digit 1 to enter a unit with a still bounded score. Thus all six degrees \(d_{s,r}\) are at least one.

Every binary update now satisfies \(P(x)\ge x\) on nonnegative integers. Some reachable canonical prefix has score at least two by the same unboundedness. Starting at any residue with at least the initial score, steer the residue back to one and append the payload of this prefix. The mod-three binary residue graph is strongly connected. A single finite word can activate all three initial states to score at least two, by concatenating steering words for the possibilities that still require activation, updating their current residues along the way. Subsequent digits preserve activation.

## The degree statistic

For any word of length \(m\) let \(D=\prod_i d_i\) along its residue path. Uniformly in the word, for a fixed initial score \(x_0\),
\[
 \log\log(2+V_{\rm end})\le \log D+O(\log(m+2)).
\]
Indeed \(2+P_i(x)\le C(2+x)^{d_i}\) with a common finite \(C\). Dividing the log recurrence by its successive degree products bounds \(\log(2+V_{\rm end})/D\) by \(\log(2+x_0)+m\log C\). After activation the reverse inequality \(\log V_{\rm end}\ge D_{\rm remaining}\log2\) follows from \(P_i(x)\ge x^{d_i}\).

Under fair independent digits the prefix residue walk on \(\mathbb Z/3\) is irreducible and aperiodic with uniform stationary law. The word-average of \(\log d_{s,r}\) tends in probability to
\[
                    \Gamma=\frac16\sum_{s,r}\log d_{s,r},
\]
simultaneously for all three entering states. The same limit holds on the reversed low \(S\)-bit windows of the fixed binary-normal \(z\). To see this, choose a long fixed block length \(B\) for which all but an arbitrarily small uniform fraction of words have their degree-score average within a chosen error of \(\Gamma\) at every entering state. A normal word has this same limiting frequency of bad sliding \(B\)-blocks, also after reversal. Sum the block inequalities over all sliding starting positions. Each letter weight is counted \(B\) times away from the two ends. The total bad-block and endpoint errors tend to zero in the successive fixed-tolerance and large-\(B\) limits. This proof tolerates the fixed missing leading bit of a canonical payload.

## Positive integer lifts

Write \(r=z\bmod 2^S,\ Q=3^k,\ e=T^Sr\). The affine formula gives \(0\le e<2Q\). Put \(\ell=2S\), choose \(y\) uniformly on \([0,2^\ell)\), and use
\[
                 n=r+2^S y,\qquad T^S n=e+Qy.
\]
For \(y\ge2\) every step of this physical prefix starts above one. The upper source block \(y\) has canonical length \(\ell+o(S)\) and typical fair digit frequencies with probability tending to one. The fixed lower block is the reverse-normal \(S\)-bit window. The source degree sum is consequently \(\Gamma(\ell+S)+o_P(S)\).

The \(\ell\) low endpoint bits of \(e+Qy\) are exactly uniform because \(Q\) is odd. Its top \(h=\lfloor(e+Qy)/2^\ell\rfloor\) is within \(O(Q/2^\ell)\) in total variation of the uniform integer on \([0,Q)\). This follows by counting the equally spaced preimages of each full bucket, with at most two endpoint buckets affected by the shift \(e<2Q\). The error tends to zero since \(Q\le 3^S\). A uniform integer below \(Q\) is dominated by twice the uniform law on \([0,2^{\lceil\log_2Q\rceil})\). Its canonical length is \(\log_2Q+o_P(S)\), its digits obey the typical degree-sum bound, and the fixed activation word occurs within \(o_P(S)\) leading digits. One can verify this last assertion with the law of large numbers on disjoint fixed-length blocks, discarding the \(o_P(S)\) initial padding zeros. These marginal statements intersect with the source and low endpoint events without an independence assumption. The endpoint degree sum after activation is \(\Gamma(\ell+\log_2Q)+o_P(S)\).

If some binary update has degree at least two, then \(\Gamma>0\). The two-log bounds give, with probability tending to one along the selected \(S\),
\[
 \log\log(2+V(T^Sn))-\log\log(2+V(n))
 \ge \Gamma(\log_2Q-S)+o_P(S)>0 .
\]
This contradicts weak descent on the actual positive prefix. If all binary updates are affine then \(V\) is \(\mathbb N\)-rational, by a two-coordinate affine lift and the finite residue state. The recurring-selector scalarizations and Nashida's external theorem in [the preceding note](RATIONAL_SELECTOR_SCALARIZATION.md) exclude that case. The same argument does not cover multivariate polynomial scores with interacting coordinates or scores of varying sign.
