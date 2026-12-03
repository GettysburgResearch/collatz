# Arbitrary sets of actual first odd landing labels on prime squares

Let \(\mathrm{Pass}_B(x)\) be the first **odd** state at most the integer \(B\) on the positive shortcut trajectory, or \(\infty\) if there is none. Write \(p\) for a uniform prime in the octave \((P,2P]\), and put

\[
   g=1-H_2(\log_3 2)+1/351\approx0.05289348.
\]

There is an absolute \(\delta_0>0\) such that for each \(\epsilon>0\), every \(2\le B\le P^{\delta_0}\), and **every** subset \(A\) of the odd integers in \([1,B]\),

\[
 \Pr\big(\mathrm{Pass}_B(p^2)\in A\cup\{\infty\}\big)
       \ll_\epsilon B^\epsilon\left(\frac{|A|}{B}+B^{-g}\right).        \tag{1}
\]

The test can change with both the octave and the barrier. Uniformly along any such moving barriers tending to infinity, the Shannon entropy of this actual finite-octave landing label is \((1+o(1))\log B\). Both assertions also apply to odd integer parameters. The constants and onset may be ineffective. [Paper 102, Theorem 1 and (6)–(7), ordinary setwise bounds and explicit Wren stage exponent](https://rstation.ai/problems/collatz/papers/102)

## The raw threshold costs one label per desired odd value

Use the [true first-passage run and notation](TRUE_FIRST_PASSAGE_POWER_RANGE.md). A failed initial passage to \(Y_0=P^{.9+o(1)}\) by its \(CL\) deadline costs \(O(P^{-\kappa})\), with \(L=\log P\). As long as its stages are good the run strictly lowers the threshold at total elapsed time \(O(L)\). If a good stage reaches a threshold below \(B\), truncate this last stage at the **first actual raw entrance** into \([1,B]\). Every earlier stage and its original square prehistory stayed above \(B\) until that entrance. The entrance is in \((B/2,B]\). Each desired odd label \(a\le B\) has exactly one dyadic multiple in this half-open interval, and halving down from that multiple produces the desired first odd label. Hence the eligible raw landing set has cardinality exactly \(|A|\).

Directly from the multiplicative count (4) in the linked proof, at any \(B\ge L^2\) and fixed true entrance date \(t=O(L)\), each such raw label costs \(O(1+PL/B)\) integer square parameters, including at most two possible grades. The same count applies if \(B\) was reached early, even if the nominal stage threshold had not yet passed \(B\). If a bad point occurs first its actual first-entrance threshold exceeds \(B\), and (3)–(5) there charge all such earlier failures by \(O(L^4B^{-g})\) on primes. Thus before removing the log factors the prime estimate is

\[
  O\!\left(P^{-\kappa}+L^4\left(\frac{|A|}{B}+B^{-g}\right)\right)
                  \qquad(L^2\le B\le Y_0).                             \tag{2}
\]

This uses the exact setwise Wren bad-stage count in Paper 102, §2, equation (6), with the displayed \(g\). A failure to reach any odd value at most \(B\) is included among the charged failures. Choose \(0<\delta_0<\min(.9,\kappa/g)\) as in the linked proof.

## Smaller barriers and entropy

Fix \(D>\max(2,4/\epsilon)\). Equation (2) proves (1) for \(L^D\le B\le P^{\delta_0}\). At \(2\le B\le L^D\) use the [square cut and control of surviving future tests](SHARPENED_MINIMUM_TRANSFER.md#a-square-cut-and-finitely-many-surviving-physical-labels). The indicator of \(\mathrm{Pass}_B\in A\cup\{\infty\}\) is invariant at every raw source above \(B\). The cut has the maximal grade bound (1) of that proof, so all its original square states up through the cut exceed \(P^{1/2-o(1)}>B\) outside the displayed error. All the subsequent comparison paths that require invariance also remain above \(B\) for their comparison clocks, exactly as checked for moving minimum marks there.

In every ordinary comparison octave the [ordinary landing theorem](https://rstation.ai/problems/collatz/papers/102) gives upper mean \(d=\min\{1,C\exp(C\sqrt{\log B})(|A|/B+B^{-g})\}\), increasing \(C\) as necessary. For all-start intervals of large height \(H\) and octave ratio \(2+o(1)\), strip off initial powers of two. Each odd part still sampled at height at least \(B\) obeys the same bound after covering by a fixed number of proportional octaves, with rounding costing \(O((\log H)/H)\). The remaining starts have total relative mass \(O(B/H)\), since their dyadic valuation must exceed \(\log_2(H/(CB))\). Here \(H=P^{c+o(1)}\) for some fixed \(c>0\), with uniform positive lower exponent in the contributing physical cells. These errors are smaller than any required inverse power of \(L\).

Take the grade tolerance a sufficiently large constant times \(\sqrt{\log(e/d)}\), and choose the arbitrary log-power errors there with exponent larger than \(D(g+2)\). Formula (3) of the square-cut proof then bounds the actual marked fraction by \(O(d\sqrt{\log(e/d)}+L^{-D(g+1)})\). Indeed only the ordinary octave upper mean and invariance above \(B\) were used after conditioning on each packed prefix. Since \(|A|/B+B^{-g}\ge B^{-g}\), the extra factors can be absorbed into \(B^\epsilon\). This completes (1).

For fixed \(0<\gamma<1\) let \(A\) consist of finite labels with probability greater than \(B^{-1+\gamma}\). It has at most \(B^{1-\gamma}\) members. Taking \(\epsilon<\min(g,\gamma)/2\) in (1) shows that the total probability of these labels and failure tends to zero. Every remaining outcome contributes at least \((1-\gamma)\log B\) per unit mass to the entropy. The support has at most \(B+1\) labels. Sending \(\gamma\) to zero gives the asserted entropy ratio. A fixed threshold and an individual pair of root and square outcomes are outside this moving entropy conclusion.
