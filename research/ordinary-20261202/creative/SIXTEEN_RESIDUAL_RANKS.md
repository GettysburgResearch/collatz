# At most sixteen ranks below three

Let \(s,M,p\) denote the least odd state, greatest odd state and primitive odd period of a nontrivial ordinary cycle. If \(M<3s\), its maximum lies between one and sixteen spatial ranks before \(3s+1\) in the [shared octave](RAW_TERNARY_CHART.md). Thus the exact displacement \(k\) of the [previous 369-rank theorem](FOLDED_TERNARY_GAP.md) satisfies
\[
                              1\le k\le16 .
\]
The proof uses the same verified lower-height theorem, the sparse-recurrence/period inputs of the earlier certificate, and the all-height two-logarithm estimate. Its new step finds an exact polynomial sequence after correcting each actual label by one of two bounded constants.

## A two-step identity on a whole arc

Suppose \(k\ge17\). Use exactly the shifted cutoff \(L'=S_{p-q-16}\) of the 369-rank proof, where \(q=A-p\), \(A\) is the total valuation and \(S\) denotes the rank chart in the common octave. We work on its upper range; the [finite fourfold theorem](EXACT_FINITE_FOUR.md) already excludes its complementary range. Write \(Z_r,c_r\) for the shifted labels and tags. The maximum's shifted rank is \(q+16-k<q\), all first sixteen shifted fundamental labels are odd, and all unwrapped tags in a length-17 window are one or two. In particular every base at rank \(r\ge q\) is forced two across the full stencil. Every winding-one arrival lies there.

Let \(E\) denote a spatial rank shift and set
\[
 P(T)=(T-1)^2(T^2-1)(T^3-1)(T^4-1)(T^5-1),\qquad H_r=P(E)Z_r.
\]
The [finite sign-run proof](ANCHORED_SIXTH_DIFFERENCE.md) now applies globally: the runs of the winding calendar have no consecutive ones and no three consecutive twos, every winding-one arrival is forced two, and the tag difference \(d_r=P(E)c_r\) has magnitude at most six. A single strict sign around the entire circle would imply \(s>p^6/2^{32}\), contradicting \(s<2p^{5.055}\) on this range. Thus every nonzero sign run begins after a zero or the opposite sign. Its first member can only be a winding-one source of magnitude one immediately following a second two. While the run continues its winding-one values have magnitudes one, two or three, each winding-one arrival has magnitude four, and the forced two after this arrival has successor of magnitude three. At a second two the successor has magnitude at most three. These assertions follow from \(2^bH'=3H+d\), \(|d|\le6\), and divisibility by four at every forced arrival. They include runs consisting of a single value; the zero sequence is harmless. In particular
\[
                        |H_r|\le4\qquad\text{at every rank}.             \tag{1}
\]

Write \(\alpha=q/p\in(.58,.59)\). For every final rank \(r\) with \(.80<r/p<.90\), its immediate predecessor is \(r-q\), whose fraction lies between .21 and .32 and whose winding is one. The predecessor before that has fraction \(r/p+1-2\alpha>.62>\alpha\), with winding two. Both the first and final rows of this two-edge segment are forced. Write their values as \(4g,4h\) with \(g,h\in\{-1,0,1\}\) by (1). The first edge yields middle value \(3g\). The second gives
\[
                  8h=9g+d_{r-q},\qquad |d_{r-q}|\le6.
\]
There is only one possible correspondence: \(g=h\) and \(d_{r-q}=-h\), including at zero. Therefore on this full spatial arc the **corrected integer array**
\[
                       V_r=Z_r+4c_{r-q}
\]
satisfies \(P(E)V_r=H_r+4d_{r-q}=0\). This is an exact homogeneous recurrence over every complete stencil in the selected arc. No chronological adjacency between different final ranks is being assumed.

## Two correction values cannot cover nine ternary lifts

Fix a starting rank with fraction in \((.81,.82)\). The next 5,000 ranks remain in \((.80,.90)\) on the stated large-period range. On these ranks \(V\) agrees with its rational homogeneous recurrence extension. Each root of \(P\) is a sixtieth root of unity and has multiplicity at most six. Consequently \(F(j)=V_{r+60j}\) is a rational polynomial of degree at most five on its available indices, either by the usual recurrence solution or by \(P(T)\mid(T^{60}-1)^6\). It is nonconstant: the anchored rank-angle error bound gives
\[
 Z_{r+60}/Z_r\ge2^{60/p-p/(2s)},
\]
and \(Z_r>s\), \(p^2/s<1\) imply \(Z_{r+60}-Z_r>4\). The corrections take values four and eight. The rational polynomial extension is integer-valued on all integers: its first six consecutive evaluations are integers, hence all its Newton binomial coefficients are integers.

Apply the [five-point derivative estimate](FOLDED_TERNARY_GAP.md) to \(G=120F\in\mathbb Z[T]\). Write \(v\) for the minimum ternary valuation of a nonzero coefficient of \(G'\). Some \(j_0\in\{0,1,2,3,4\}\) has \(v_0=v_3(G'(j_0))\le v+1\). The polynomial
\[
           J(u)=\frac{G(j_0+9u)-G(j_0)}{3^{2+v_0}}
\]
has ternary-integral coefficients, a unit linear coefficient and every coefficient of degree at least two divisible by three. Indeed if \(a_i\) is the translated degree-\(i\) coefficient, then \(v_3(a_i)\ge v-v_3(i)\), and \(2i-v_3(i)-(2+1)\ge1\) for \(2\le i\le5\). The difference \(J(u)-J(w)\) is therefore \((u-w)\) times a ternary unit for all distinct integers \(u,w\). The nine values \(J(0),\ldots,J(8)\) occupy every residue modulo nine.

Since \(v_3(120)=1\), the nine actual polynomial values \(F(j_0+9u)\), \(0\le u<9\), occupy every one of the nine lifts modulo \(3^{D+2}\) of a common residue modulo \(3^D\), where \(D=1+v_0\ge0\). All their tested indices lie within the 5,000-rank block. These polynomial values belong to the union of two translates of the set of genuine labels \(Z_{r+60(j_0+9u)}\), since \(V=Z+4c_{r-q}\) and \(c_{r-q}\in\{1,2\}\).

That entire true label set has the hereditary two-child property. To see it for this longer spatial span, use the auxiliary folded octave \([2^{7/8}s,2^{15/8}s)\) of the [rank-gap proof](FOLDED_TERNARY_GAP.md), whose first 5,000 fundamental labels are below \(2s\). Choose the starting fraction in \((.810,.811)\). The shifted cutoff is within \(17/p+p/s\) in logarithmic angle of \(2s\), and the anchored angle error is below \(1/p+p/s\). Thus all 5,000 labels have log-height relative to \(s\) between \(1.80\) and \(1.83\), strictly inside this auxiliary octave. They remain the same consecutive integer labels there. Across the complete chronological past of the auxiliary chart the unwrapped tags on such offsets are always one or two, including any wrap. The elementary inverse-edge argument in the cited proof forbids the complete three children of any occupied ternary prefix.

Translating a set by a fixed integer preserves this restriction. Within a fixed depth-\(D\) residue class such a translate can meet at most four of its nine depth-\(D+2\) lifts, by two successive two-child restrictions. Two translates cover at most eight. This contradicts the nine polynomial values, excludes \(k\ge17\), and proves the claim.
