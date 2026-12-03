# Coding a monotone fourth difference excludes the upper eight remaining ranks

Assume the [external two-logarithm estimate](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) and the elementary and finite-period inputs of the [fifteen-rank proof](../coordinator/EXTREME_RANK_MASKS.md). Let \(s,M,p\) denote the least odd, greatest odd and primitive odd period of an ordinary positive nontrivial cycle. If \(M<3s\), the shared rank displacement of the maximum satisfies \(1\le k\le7\). The physical heights in the other cases are incompatible with a code formed from fourth differences of the actual integer labels.

Suppose \(8\le k\le15\). Use \(q=A-p\), with \(A\) the total valuation, \(l=\log_2 p\) and \(z=\log_2s\). Then \(l>33,554,432\), \(p^2<s\), and \(5l-120<z<1+5.055l\), by the [positive fifth-difference theorem](POSITIVE_FIFTH_VARIATION.md) and the external clock. Natural logarithms are written \(\ln\).

## Many values in a short interval

Use first the octave beginning ten positions below \(2s\), with ordered labels \(Z_r\), native tags \(c_r\), and \(V_r=Z_r+4c_{r-q}\). Write \(E\) for the rank shift, and
\[
  Q=(T-1)^2(T^2-1)(T^3-1)^2,\qquad K=(T-1)(T^2-1)(T^3-1)(T^5-1).
\]
The fifth-difference theorem gives \(Q(E)V\ge0\) on the high arc and excludes any run of 5,000 consecutive zeros there inside \((.810p,.811p)\). Let \(a\) be any positive multiple of three with \(\log_2a<28800\). The quotient
\[
                (E^{5000}-1)K(E^a)/Q(E)
\]
has nonnegative integer coefficients. Match the five numerator strides \(5000,a,2a,3a,5a\) respectively to denominator strides \(1,1,2,3,3\). The quotient contains all offsets from zero to 4,999 with positive weight by its first factor. Thus on every progression of step 5,000 the integer array \(K(E^a)V\) is strictly increasing while the affected support stays in the tested arc.

Take \(N=\lfloor p/2^{25}\rfloor\), \(R\) uniform on the integers \(0,\ldots,N-1\), and put \(r=\lceil.8102p\rceil\). The offsets through \(N+11a+5000\) fit on that arc. The variable \(X_a=K(E^a)Z_{r+R}\) differs from \(K(E^a)V_{r+R}\) by the integer \(-4K(E^a)c_{r+R-q}\) of magnitude at most 16. There are at most 5,000 residue classes of indices on which the latter expression in \(V\) is strictly increasing. Hence the maximum multiplicity of any value of \(X_a\) is at most \(33\cdot5000\), and
\[
            H(X_a)\ge\log_2 N-\log_2(165000)>l-44 .                    \tag{1}
\]
All entropies are in bits. This multiplicity estimate applies for every chosen dilation separately.

By the [anchored angle estimate](ANCHORED_SIXTH_DIFFERENCE.md), \(Z_j=Z_0 2^{j/p}+e_j\) with \(|e_j|<2p\) on the fundamental arc. The eight nonzero coefficients of \(K\) are four ones and four minus ones, so
\[
 |X_a|\le 4s\prod_{j=1,2,3,5}(2^{ja/p}-1)+16p
        \le120s(a/p)^4+16p .
\]
Consequently the diameter of \(X_a\) is less than \(a^4 D\), where \(D=2^{126}s/p^4\), by \(s>2^{-120}p^5\).

## One native calendar for the entire code

For the following coding calculations switch the cutoff to exactly \(\Theta=N+11a_{\max}+20\) ranks below \(2s\). On the initial arc the labels used above and their order are identical in this chart; the base rank shifts by the fixed integer \(\Theta-10\). All the first \(\Theta\) fundamental labels are odd, so their doubles have tag two across a wrap. At every chronological date whose base is \(f\), the entire row of unwrapped tags \(c_{f+i}\) for \(0\le i<N+11a_{\max}\) therefore consists of ones and twos. The spatial identity \(Z_{i+A}=3Z_i+c_i\) gives a common winding for the row, taken at the leftmost base \(f\). Every signed digit is \(Y_{t,a}=K(E^a)c_{f_t+R}\). If \(f_t>q+\Theta-k\), all its entries are forced two, since every unwrapped fundamental label beyond the maximum is even and any wrapped label uses the doubled initial odd ranks. Then every signed digit is zero.

Take \(n=\lceil\log_3(2D)\rceil+1\) future edges. Their cumulative winding \(B_n\) is at least \(\lfloor n\log_2 3\rfloor\), hence \(2^{B_n}>D\). The exact affine edge implies that two equal signed words determine equal initial \(X_a\) modulo \(2^{B_n}\): iterate the common winding and use that \(3^n\) is odd. A residue class intersects the range of \(X_a\) in at most \(1+a^4\) possible integers. Thus
\[
           H(X_a)\le 1+4\log_2 a+\sum_{t=0}^{n-1} H(Y_{t,a}).         \tag{2}
\]
No independence between dates or between true tag columns is assumed.

At most \(.585028 n+2\) of the dates can contribute a nonzero row. The arc of integer ranks \([0,q)\) contains at most \(nq/p+1\) of the \(n\) dates, by telescoping the winding indicators: along the rotation by \(q\) a previous addition wraps exactly when the arrival lies in this arc. The remaining arc through \(q+\Theta-k\) has length less than \(.000059p\). Any 15,601 consecutive dates meet it at most once. Indeed \(\|j\log_2 3\|_{\mathbb R/\mathbb Z}>.00006\) holds for \(1\le j<15601\) by the [finite spacing check](../coordinator/BEYOND_FOUR.md), and \(j|A/p-\log_2 3|<15601/(2s)\). Thus the frequency is at most \(q/p+1/15601\) up to two endpoint dates. The [integer logarithm enclosures](check_fourth_difference_code.py) give the stated decimal.

## Variance and the remaining constants

Choose \(a\) independently of \(R\) using the [explicit finite spectral averaging law](../coordinator/DILATED_FOURTH_DIFFERENCE.md). It is supported on multiples of six, with \(\log_2 a_{\max}<28800\) and \(\mathbb E\log_2 a<14400\). For each date its binary row is available on all \(N+11a_{\max}\) indices. Since \(11a_{\max}/N<1/8192\), the finite-row Parseval estimate there gives
\[
                        \mathbb E_a\operatorname{Var}_R(Y_{t,a})<2.009 .   \tag{3}
\]
The [integer Gaussian entropy estimate](../edits/INTEGER_ROW_ENTROPY.md) therefore bounds the averaged conditional entropy of any variable date by 2.556 bits. Each date may have its own tag correlations and its own conditional distribution.

Averaging (1) and (2), substituting (3) and the active count, gives
\[
  l-44<1+57600+2.556[.585028 n+2],\qquad
  n\le(z-4l+127)/\log_2 3+2 .
\]
The [exact arithmetic replay](check_fourth_difference_code.py) shows that this is incompatible with \(z<1+5.055l\) at \(l\ge33,554,432\), with a strictly growing margin. This excludes every displacement from eight through fifteen, proving the claim. The lower seven ranks remain open.
