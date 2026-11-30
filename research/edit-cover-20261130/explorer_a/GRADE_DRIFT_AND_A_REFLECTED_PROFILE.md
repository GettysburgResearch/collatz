# Grade-conditioned drift and a reflected profile

On a hypothetical escaping component, let \(h_g=h_*2^{p_g}3^g\) be its smallest height at odd grade \(g\). Write \(J(x)=p(x)-p_g\) for the dyadic excess of an odd source of that grade. Put
\[
 W_g=\sum_{x:\,g(x)=g,\ x\ {\rm odd}}H(x)^{-1},\qquad
 \pi_g(x)=\frac1{W_gH(x)} .
\]
The reciprocal grade sums are positive and finite by antichain packing. In the uniform exponential frontier alternative, the narrow integer slices and the uniform power saving on their populations also give an exponential tail in \(J\) and uniformly bounded Shannon entropy for \(\pi_g\). The negative drift below holds on every grade, without that extra alternative. [Grade measure and narrow slices](../explorer_c/DEEP_INVERSE_CLOCKS_OR_NARROW_ORDINARY_SLICES.md).

## Exact change of distribution

For an odd positive unit \(z\), let \(e_0(z)=1\) when \(z\equiv2\bmod3\) and \(e_0(z)=2\) when \(z\equiv1\bmod3\). Its positive odd predecessors have precisely the exponents \(e=e_0+2j\), \(j\ge0\), including any predecessor divisible by three. Define \(b(z)=2,1,0\) at residues \(2,1,0\bmod3\), respectively. The identity \(H(I_ez)=2^eH(z)/3\) gives
\[
 \frac{d\,U_*\pi_g}{d\pi_{g+1}}(z)=\frac{b(z)}{\alpha_g},
 \qquad \alpha_g=\frac{W_g}{W_{g+1}}=\mathbb E_{\pi_{g+1}}b .
\]
Conditionally on a successor of a sample from \(\pi_g\), the integer \(j=(e-e_0)/2\) has probabilities \(3\cdot4^{-j-1}\), independently of the chosen successor. Its mean is \(1/3\). Thus on every grade
\[
 \mathbb E_{\pi_g}\log\!\frac{H(Ux)}{H(x)}
 =\log3-(\log2)\mathbb E_{\pi_g}e
 \ \le\ \log3-\tfrac53\log2<0 .                         \tag{1}
\]
The next grade conditioned afresh has the distribution \(\pi_{g+1}\); the actual image has the displayed residue bias. In particular (1) cannot be summed as a drift under a stationary distribution on physical starts.

Indeed \(d_g=p_g-p_{g+1}\) gives \(J(Ux)=J(x)+d_g-e(x)\). When the excess means are bounded and \(h_{g+k}\ge c e^{ak}h_g\), telescoping the corresponding identities for \(\mathbb E J\) gives
\[
 \frac1k\sum_{i=g}^{g+k-1}
 \left(\mathbb E_{\pi_{i+1}}J-\mathbb E_{U_*\pi_i}J\right)
 \ \ge\ \tfrac53-\log_2 3+\frac{a}{\log2}-O(1/k).
\]
This is a necessary persistent shift toward lower excess at the successors. It can coexist with concentrated finite-entropy grade laws and every local inverse branch.

## An exact profile with growing nominal height

For an ordinary odd \(r>0\) put \(V(r)=(3r-1)/2^{v_2(3r-1)}\). Use the complete positive basin of its fixed point \(1\). If \(r\) first reaches \(1\) in \(k\) steps with total division count \(D\), put \(J(r)=D-k\). Set \(J(1)=0\). Every edge, including the fixed loop, has \(J(Vr)=J(r)+1-e(r)\). Induction backwards along a first-hit word gives \(r\le2^{J(r)}\): for a true parent \(r=(2^e r'+1)/3\) and \(r'\le2^{J'}\), this follows from \(2^{e+J'}+1\le3\cdot2^{e+J'-1}\).

Take an abstract grade \(g\) for each integer, a nominal height \(h_g=(3/2)^g h_*\), and put a copy of every \(r\) in excess \(J(r)\) on each grade. Its offset below \(2^{J(r)}h_g\) is \(r\), so its offset divided by \(2^{J(r)}\) lies in \((0,1]\). The formal ternary residue for the root is \(-r\bmod3\). All its true reflected parents \(r=(2^e r'+1)/3\) are exactly the admissible ones for this residue. Their excesses satisfy the same rule \(J=J'+e-1\). Consequently \(\pi(r)\propto2^{-J(r)}\) has exactly the conditional geometric law above, and the change-of-distribution formula holds with \(\alpha=3/2\). The nominal minimum grows by \(3/2\) each grade.

For completeness the number \(N_J\) of such \(r\) is \(O(2^{(1-\delta)J})\) for some absolute \(\delta>0\). Along a simple reflected first-hit path the product \(\prod(1-1/(3r_i))\) is bounded below by an absolute positive constant. The ordinary positive octave packing proof applies with the minus sign. For \(l=\lfloor\log_2Y\rfloor\), paths with at most \(0.55l\) odd departures send an initial state at most \(Y\) below \(O(Y^{0.55\log_23})\). The other parity words occupy \(O(Y^{H_2(0.55)})\) residues by the same parity bijection. On a distinct path the \(l\)-step images are distinct, up to the last \(l\) dates. Iterating this counting bound and summing reciprocals over dyadic octaves yields a uniform reciprocal bound. A first-hit path therefore satisfies \(r\le C2^J(2/3)^k\) by the affine product. For \(k\ge J/10\) the physical bound counts at most \(C2^J(2/3)^{J/10}\) integers. For \(1\le k<J/10\) sum the weak-composition counts \({J+k-1\choose k-1}\), exponentially below \(2^J\) by the binary entropy bound. This proves the claim, an exponential \(\pi\)-tail in excess, and finite Shannon entropy. The negative-integer trace at \(-1\) and the reflected simple-path bounds also occur in [Freelan, Paper 200, §4](https://rstation.ai/problems/collatz/papers/200).

Any chosen finite portion of this profile, including its selected edges, has simultaneous ordinary **positive** realizations. Shift its grade indices to \(0\le g\le G\), choose a large integer \(h_*\) divisible by sufficiently high powers of two and three, and set \(n(g,r)=2^{J(r)}(3/2)^g h_*-r\). The initial power of two makes the valuation of \(3n+1\) equal \(v_2(3r-1)\) on every specified edge, and direct substitution gives its prescribed image. The power of three matches the chosen finite ternary precision. Increasing \(h_*\) makes all numbers positive. These integers realize the finite edges. Their genuine global heights and their full counted classes are undetermined by the construction. The underlying infinite template has its level-zero spine at the signed point \(-1\). An infinite positive lift of that spine with exponent one at every step is impossible, since \(U^k n+1=(3/2)^k(n+1)\) would force every \(2^k\) to divide \(n+1\).

Thus (1), bounded entropy, exponential concentration in the excess, narrow real intervals, and validity of every specified finite ordinary edge cannot alone contradict a growing frontier. A successful use of the distributions would have to retain the single fixed positive starting condition throughout the unbounded sequence of grades.
