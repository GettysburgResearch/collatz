# Certified periodic words have bounded runs on an actual address

Let \(W\) be a nonconstant primitive binary word of length \(l\) and let \(a/q\in(0,1)\) be the reduced value of \(0.\overline{W}\) in base two. Suppose there is a nonzero eventual rational shortcut cycle from a lower control \(-s/q\) and another from an upper control \((q-s')/q\), where \(s,s'\in a\langle2\rangle\bmod q\) are least positive residues. The two cycles can differ. The preceding rational-cut theorem uses these cycles to exclude an actually periodic address. They also exclude arbitrarily good symbolic approximations to the period along a **single actual** infinite address. [Two-cycle positive lift and deterministic merger proof](RATIONAL_PERSISTENT_CUTS_FORCE_RATIONAL_ESCAPE.md).

**Uniform finite obstruction.** Let \(e\) be the bit opposite to the final bit of \(W\). There is an effectively constructible \(K(W)\) such that \(eW^{K(W)}\) never occurs in the child digits of any persistent unlike positive integer edge, for any binary invariant coloring. This holds for each cyclic rotation of \(W\). The bound is independent of the edge, the earlier digits, and the coloring.

**Orbit-closure consequence.** On any one actual persistent address the lengths of *all* factors read from the periodic orbit of \(W^\infty\) are bounded, including the initial one. In particular that entire periodic orbit is absent from the closure of all the symbolic forward shifts of the address. The constant for the initial unbroken prefix may depend on the initial integer edge. The 745 certified primitive necklaces through binary period 24 inherit this conclusion unconditionally, along with any other period for which the two rational controls are certified.

## The mismatching bit controls the entire binary ambiguity

After reading \(e\), let \(m\ge1\) be the current lower endpoint. If the following \(Kl\) bits spell \(W^K\), set \(p=qm+a\). The first \(Kl\) dyadic brackets of \(p/q\) relative to \([m,m+1]\) are exactly the brackets prescribed by that run. Unlike persistence supplies the two opposite endpoint labels separately at every one of those dates. The parity of \(m\) is the bit \(e\) just read, since a child index is \(2m_{\rm old}\) plus its child bit. Also \(a\bmod2\) is the last bit of \(W\): before reduction the numerator is the binary value of \(W\) and its denominator is \(2^l-1\), which is odd. Therefore \(p=qm+a\) is **odd for every possible earlier prefix**.

Use the positive integer rows of (2)–(4) in the preceding proof. The initial dates \(n_1,n_2\), the balanced positive strides \(h_1,h_2\), the common odd increment \(E\), and \(b,d,D,u\) can all be fixed using just the two rational controls and \(a/q\), since \(p\equiv a\bmod q\). With \(v=v_2(3^{2E}-1)\), at the pair of dates \(n_i+2h_i j\) the two terminal values have the form
\[
                  X_j=(3^b (3^{2E})^j p+u)/q,\qquad 3^d X_j+D .
\]
As \(j\) varies the first component traverses its entire residue coset \(X_0\bmod 2^v\) to arbitrary binary depth. Here the depth \(v\) is fixed because \(p\) is odd. For each of the finitely many residues \(\eta\bmod 2^v\), construct one merger cylinder for the pair \(X,3^dX+D\) inside that residue. Let \(H\ge v\) be the maximum of their binary depths. Reduction modulo \(2^H\) has period \(2^{H-v}\), and **all** needed cylinders are hit with \(0\le j\le 2^{H-v}-1\). Hence a sufficient uniform exponent is
\[
        K(W)=\left\lceil\frac{\max_{i=1,2}\{n_i+2h_i(2^{H-v}-1)\}}{l}
                   \right\rceil .
\]
Only these finite bracket dates must have the opposite prescribed colors. The merger suffix follows the actual ordinary trajectories after those dates, at arbitrary later times independent of continued address matching.

For a factor that starts partway along an address, extend its matching periodic word as far **backwards** as it agrees. If it stops at a mismatching digit then the preceding finite obstruction applies at the appropriate one of the \(l\) phases. If it reaches the start of the address, either the initial periodic match has finite length or the entire address is eventually periodic with the given word; the latter was excluded in the preceding theorem since \(p>0\). This covers every occurrence and all lengths. A symbolic shift limit equal to a point on the periodic orbit would require arbitrarily long matching factors.

## Concrete four-bit certificate

For \(W=\mathtt{1011}\) use \(a/q=11/15\). The lower control \(-11/15\) at date 4 has odd count 3 and value \(3/15\). The upper control \(4/15\) at date 8 has odd count 5 and value \(57/15\). Raw strides 36 and 20 add exactly 12 odd steps in each arm while preserving its residues and phases. At dates \(4+72j,8+40j\) the two opposite-colored values would therefore be
\[
          X_j=(27\cdot 3^{24j}p+3)/15,\qquad 9X_j+2.
\]
Since \(p\) is odd, \(X_j\) is even and \(v=v_2(3^{24}-1)=5\). Sixteen computed cylinders, one for each even residue modulo 32, all count-merge \(X,9X+2\) with the required grade difference two. Their largest depth is 19. Consequently \(K=294895\) suffices. The number is an explicit upper bound from one proof, with no claim on the first prohibited repetition. [Direct finite checker](check_periodic_repetition.py) · [All sixteen cylinder residues and terminal states](../../../reports/astra-unbounded-20261130/explorer_c/periodic-repetition.json).

The conditional extension is structural. If positive rational trajectories of odd denominator are bounded, every periodic orbit except the constant and alternating ones is absent from the shift closure of each individual address. A positive rational escape is the remaining alternative for a periodic word without certified controls on both sides. Uniformly recurrent aperiodic words remain possible in this symbolic conclusion.
