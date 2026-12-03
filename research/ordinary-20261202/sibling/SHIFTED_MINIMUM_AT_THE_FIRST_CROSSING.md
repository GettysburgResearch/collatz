# The first crossing separates the bare and shifted minima

Let a positive integer be bad when its ordinary shortcut orbit misses 1. Write \(u=\min_{x\ {\rm bad}}\operatorname{core}(x)\), where the core removes the factors 2 and 3, and \(v=\min_{x\ {\rm bad}}\operatorname{core}(x+1)\). The least bare exponent \(h\) is the first \(h\) for which \(3^hu\) is bad. If \(h=1\), then
\[
                         64v\le 3u+1 .
\]
On the independently selected first bad shifted crest \(3^jv-1\), all exponents through five are excluded. Exact depth six requires \(j\ge7\), and exact depth four requires \(j\ge9\). Here depth means \(v_2(3^jv+5)\).

Indeed the [least-core three-run argument](../coordinator/LEAST_CORE_CROSSING.md) supplies a bad odd launch \(x=2^m a-1\le3u\) with singleton exit, \(m\ge2\) and \(a<u\) odd. On the recentered alternative this is the initial smaller bad site. On the direct alternative any preceding length-one runs decrease the launch. Its native crest \(Q=3^m a\) has \(Q-1\) bad and all bare powers of its cofactor good. The [two physical lower-neighbor comparisons](../escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md) give \((Q-3)/24\ge u\). If \(m\le5\), then \(Q=(3/2)^m(x+1)\le243(3u+1)/32<24u+3\) for \(u\ge4\); the smaller bare bases are excluded since 3 and 9 reach 1. Thus \(v\le\operatorname{core}(x+1)\le(3u+1)/64\).

The selected \(R=3^jv\) itself has \(R\ge24u+3\) by the same lower-neighbor comparisons. The first-exponent definition ensures the needed earlier crests and bare powers are good. The same inequalities exclude \(j\le5\). In depth six the [physical cofactor descent](DEPTH_SIX_POSITIVE_TRANSLATE.md) gives \(R\ge64u-5\), which excludes \(j\le6\). In depth four, once \(j\ge6\) is known, the [bad bare cofactor](../escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md) gives \(R\ge432u+27\), excluding \(j\le8\). These inequalities hold already for \(u\ge4\). For the original launch itself, the depth-six bound forces \(m\ge8\) and the depth-four bound forces \(m\ge13\) by direct comparison with \((3/2)^m(3u+1)\), using \(27\mid Q\) from \(m\ge6\).

## The first possible depth-six exponent

At every shifted minimum, the numerically least bad positive integer \(s\) satisfies \(s\ge4v-1\). It is odd, and its smaller half-neighbor is good. Hence its first exit is singleton. Its initial odd run cannot have length one, since the next entry \((3s+1)/4<s\) would be bad. Thus \(4\mid s+1\) and \((s+1)/4\ge v\).

Suppose the selected depth-six crest has \(j=4\). Put \(B=(81v+5)/64\) and \(D=(2B-1)/27\), so \(B\equiv3\bmod4\). Then \(B\) and \(3B\) reach 1, while \(9B\) misses 1. Indeed the depth-six result supplies \(B\) good, \(9B\) bad and \(u\le B\). Also \(3B<4v-1\) whenever \(v\ge7\); the only positive integral \(v<7\) with \(81v+5\equiv0\bmod64\) would have to equal \(11\bmod64\), so there are none. Consequently the least-core exponent is at least two, independently of whether its orbit is bounded.

The bad odd \(z=(9B-1)/2\) has lower neighbor \((z-1)/2=3(3B-1)/4\), whose core is at most \((3B-1)/4<v<u\). It must therefore have singleton exit. Also \(v\le\operatorname{core}(z+1)\le(9B+1)/2^t\), where \(t=v_2(9B+1)\). Since \(B\equiv3\bmod4\) and \(9B+1<16v\), one has \(t=2\) or \(3\). The singleton test is \(3^{t-1}(9B+1)/2^t\equiv3\bmod4\). It gives \(B\equiv11\bmod16\) in the first case and \(B\equiv31\bmod32\) in the second. Equivalently \(D\equiv15\bmod32\) or \(D\equiv7\bmod64\). Every deeper continuation \(v_2(D+1)\ge5\) is impossible, for all heights. The two displayed classes remain candidates. [Integer replay](check_shifted_minimum_crossing.py)
