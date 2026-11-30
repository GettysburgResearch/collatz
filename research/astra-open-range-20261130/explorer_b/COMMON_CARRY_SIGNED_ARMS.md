# Two-sided square-grade steering at one fixed inverse carry

**Source-qualified written corollary.** For a large positive odd ternary unit \(m\) use \(q=\lceil40\log m\rceil\), \(r=(3/4)^q\), \(K=\sqrt{q\log q}\). Let \(K\le H=o(q)\) be an integer. On at least \(c r^{-1}3^{-H}/\sqrt q\) distinct *individual* central ancestors \(z\) of \(m\), the following statements hold at once for the same real point \(\beta=m-rz\in[0,F]\). Every integer \(1\le h\le H\) gives the genuine ancestor
\[
    u^-_h=(2/3)^h(z+1)-1,
\]
and every odd \(1\le h\le H\) also gives
\[
    u^+_h=(2^h z-1)/3.
\]
At the common root date \(s_h=2q+h\), each reaches \(m\). Their respective root grades are \(e^-_h=q+h\) and \(e^+_h=q+1\). There are constants \(C,D\) independent of \(H\) such that simultaneously
\[
 \left|Q_{2s_h}((u^-_h)^2)-2e^-_h+h\right|\le CK,\qquad
 \left|Q_{2s_h}((u^+_h)^2)-2e^+_h-(h-2)\right|\le CK.
\]
At all these clocks the actual square carries are at most \(q^D\). The root-side smooth square centers, before applying the signed powers of three, all equal \((m-\beta)^2+o(1)\), uniformly. This couples the different pilot lengths to one common physical inverse row, avoiding the selection of unrelated offset points for opposite grades.

Indeed require \(z\equiv-1\bmod 3^H\) in the [fixed-total bounded-offset floor](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md), writing \(z=3^H v-1\). The lower population above is still a fraction \(\gg1/\sqrt q\) of the common interval of \(v\)'s. The minus root is \(2^h3^{H-h}v-1\), and the plus root is \(2^h3^{H-1}v-(2^h+1)/3\), with the latter residue integral and odd for odd \(h\). The \(h\)-step root formulas in the [two-pilot proof](SIGNED_PILOT_INVERSE_ROWS.md) apply literally. Hence their exact root carries are \(\beta+r((3/2)^h-1)\) and \(\beta+r2^{-h}\), respectively. Uniformly \(mr(3/2)^H=o(1)\), which proves the claim about the common squared center.

The square after \(h+1\) fixed bits is the postprefix polynomial displayed in the same proof, now at \(3^{H-h}v\) or \(3^{H-1}v\). Each substitution is odd multiplication, so its binary permutation property is preserved for \(h\ge2\). When \(h=1\) the quadratic coefficient can be odd, but the divided difference on each parity class of \(v\) remains odd, giving at most two preimages per output on every binary grid. All leading coefficients have logarithm \(O(H)=o(q)\). The common parameter interval still has right endpoint \(V=(m/r+1)/3^H\) and width \(\asymp V/m\); hence \(0.079<\log m/\log V<0.081\) eventually. Through all required dates the smallest late physical variation is \(m\exp[-O(H+K)]\ge V^{0.07}\). Thus the same early quadratic and late Jacobian tests, bounded-block grade induction and polynomial maximal carry estimates apply uniformly to each arm, with failure \(O(q^{-3})\) in the full common cofactor interval. A union over at most \(2H\) arms costs \(o(q^{-1/2})\), absorbable in the same actual inverse row. Subtracting the known individual root grades proves the displayed estimates.

For \(H/K\to\infty\), the observed signed grade differences come within \(O(K)\) of every integer in \([-H,H]\) on each retained single row. The argument supplies no intermediate-value principle at unit grade resolution. For example a hypothetical error of size \(CK\) on each arm can leave an empty interval of width comparable to \(K\). The result preserves a common angular point but does not determine a square's component from its root's component. The [unscaled square-gap incidences](../explorer_a/GENUINE_INCIDENCES_IN_EVERY_SQUARE_GAP.md) and the [odd-unit reverse-row construction](../explorer_a/ODD_UNIT_POPULATION_IN_EVERY_SQUARE_GAP.md) instead give actual component points through extra true clocks.
