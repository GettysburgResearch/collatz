# Scalar exponential modulus proof review

**Verdict at the inspected text — no mathematical gap found.**
I checked the proposed scalar fixed-weight assertion in
[EXPONENTIAL](../jets/EXPONENTIAL.md), SHA-256
\(\mathtt{da80ac74f3e91726b8ab287e80d73ad4de219f01d93ca985f1ed8cd0753e47d5}\).
This is a written reconstruction. I contributed to the block-code
discussion, so it is not a fully independent review.

1. The pair of words 10 and 01 has common slope and numerator difference
   one. Fourier pullback therefore costs \(|\cos(\pi y/d)|\) on a
   one-label edge with the frequency convention in Section 1. The weight
   twist is constant there. Passing to \(3y\) preserves invertibility
   and being hot forces a genuine row loss.
2. In the block code the sum of the cold labels suffices, because the
   two endpoint differences after a cold stretch obey the same
   homogeneous equation. The product along a block makes the initial
   difference divisible by \(4^{b-1}\), forcing zero. This controls
   **unconditional** endpoint entropy. Knowing only a code conditional
   on all labels would not justify the final entropy estimate.
3. Real returns require a bounded final log displacement. At the critical
   bias, optional stopping at a bounded horizon controls the expected
   distance below the barrier on survival. The binomial maximal atom
   controls the remaining narrow strip. The likelihood ratio on return
   is bounded separately at each length before summing disjoint exits.
4. Binary runs ending by divisibility failure have deterministic remaining
   length from any specified cold site. In reverse order the analogous
   length is random. Holding the **relative** buffer fixed lets one use
   the residue restriction on the reverse length over the entire central
   window. At each candidate length the prebuffer sum and buffer labels
   are independent. Summing their unrestricted probabilities gives an
   upper bound even though the first crossing uses the first buffer label.
5. A designated run ending inside a paid buffer either lies wholly there
   or leaves a suffix with the same exit type. The inequality
   \(\log(1+u+v)\le u+\log(1+v)\) pays the omitted part. Extending the
   final trial beyond the horizon overcharges at most the hot sites
   in its buffer, or one site for an ordinary exit. The polynomial refund
   is sufficient.
6. With the tilted law, \(D_++W=\mathcal H(y_0)-\log S_M\), and the
   reverse cost differs by \(O(\log M)\) since the two endpoints determine
   one another given the total label. The moment estimates bound
   \(\mathbb E Q\) by a constant times this cost plus \(O(\log M)\).
   The block code bounds endpoint entropy by a constant times
   \(\mathbb E Q/m+O(\log M)\). Those constants do not depend on
   the number \(m\) of blocks. The deterministic lower bound
   \(Q\ge m\log(1+b)\) now gives every fixed polynomial saving by
   first fixing a sufficiently large \(m\).

For bounded prescribed ends one may explicitly use the bias interval
\([\eta/2,1-\eta/2]\) on the free middle to cover endpoint weights and
choose the polynomial saving with slack. The imprimitive fraction
remains exponentially small. No claim about the full cycle determinant
or one infinite ordinary trajectory follows.
