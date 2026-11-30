# Critical mass collapses onto one actual forward spine

Assume a positive escaping forward component exists. Use its positive homogeneous height \(H\) and signed ternary grade \(g\), with any choice of origin. Thus \(n\le H(n)\le K n\) on the component, and the odd map \(U(n)=(3n+1)/2^{e(n)}\) raises grade by one with \(H(U n)=3H(n)/2^{e(n)}\). Heights and their identification with equal-clock, equal-grade classes are developed in [the dyadic-envelope note](../explorer_a/DYADIC_ENVELOPES_OF_COUNTED_SIBLINGS.md). Write \(V_i\) for the ordinary odd positive sources at grade \(i\) prime to three, and set
\[
                       W_i=\sum_{n\in V_i}H(n)^{-1}.
\]

**Written theorem.** The positive-grade masses tend to zero. Every negative tail beginning at any specified grade has mass bounded below at each grade by a positive constant depending on that specified grade. Moreover, transporting the individual critical weights from any fixed slice by the actual odd map eventually concentrates all its mass, up to a vanishing absolute error, at a single moving positive integer.

**Proof.** Distinct members of \(V_i\) cannot be ancestors of one another, since each odd step raises the grade. Their predecessor sets are consequently disjoint. Wren's uniform predecessor floor bounds \(\sum_{n\in V_i}1/n\le 1/c\), so \(0<W_i\le 1/c\). Every grade contains a unit because a unit has a unit odd predecessor in at most four raw steps. [Wren, Paper 10 v3, Theorem 1 and its antichain corollary](https://rstation.ai/problems/collatz/papers/10/v3).

For an odd positive unit \(z\), let \(R_k(z)\) be the sum of \(3^k2^{-E}\) over the legal \(k\)-odd inverse words from \(z\) whose outer source is also a unit. Here \(E\) is the total valuation. Wren's uniform critical atom floor gives an absolute \(c_1>0\) for the sum with unrestricted outer source. For \(k\ge1\), increasing the outermost gap of a word by two replaces its outer source \(u\) by \(4u+1\) and divides its weight by four. This injects words with nonunit source into words with unit source. Hence \(R_k(z)\ge c_1/5=:c_2\) at every unit target and every positive depth. One can reduce \(c_2\) to at most one for depth zero. [Wren, Paper 10 v3, uniform atom floor and its Wirsching interpretation](https://rstation.ai/problems/collatz/papers/10/v3).

The exact transfer of these finite ordinary source masses is
\[
 (U^k)_*\left(\sum_{n\in V_i}\frac{\delta_n}{H(n)}\right)
      =\sum_{z\in V_{i+k}}\frac{R_k(z)}{H(z)}\delta_z.
\]
Indeed every legal word at the positive target is a positive inverse path and specifies its source uniquely. The weight identity follows from the homogeneous height on that path. Summing shows \(W_i\ge c_2W_{i+k}\), giving the negative-tail assertion.

Fix \(b\in V_i\) and write \(z_k=U^k b\). Each \(a\in V_i\) eventually meets \(b\) at the same odd date. Forward-component membership gives a common odd state at possibly different odd dates; equality of starting grades forces these dates to agree. Once they meet they stay together. Consequently the sets \(\{a\in V_i: U^k a=z_k\}\) increase to \(V_i\). Finite total mass gives
\[
       \frac{R_k(z_k)}{H(z_k)}\ \uparrow\ W_i,
       \qquad \sum_{z\in V_{i+k}\setminus\{z_k\}}
                    \frac{R_k(z)}{H(z)}\ \longrightarrow\ 0.
\]
The uniform floor bounds \(c_2[W_{i+k}-1/H(z_k)]\) by the last sum. Positivity and escape give \(H(z_k)\ge z_k\to\infty\). This proves \(W_j\to0\) as \(j\to+\infty\).

The linear physical-height atom at a native endpoint is already identified in the PR222 finite-atom and stationary maximum-gain analyses, and the PR224 positive-cycle trace analysis treats the related return mechanism. The statement here concerns the entire absolutely summable integer slice, all its ordinary atoms and all the other terminal fibers at once. Its decay is compatible with abundant ordinary inverse precursors at large negative grades. It supplies no positive fixed-source cover and no contradiction to the existence of escape.
