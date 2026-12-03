# The first shifted crossing of depth five

Use the ordinary shortcut; a bad positive integer misses 1. Let \(u\) be the least smooth core of a bad integer and \(v<u\) the least smooth core of a bad integer plus one, meaning \(v=\min_{z\text{ bad}}\operatorname{core}(z+1)\). The smooth core removes twos and threes. Suppose \(R=3^jv\) is the first bad shifted crest, so \(R-1\) is bad. In the branch \(v_2(R+5)=5\), one has **\(j\ge5\)**. If \(j=5\), the secondary valuation \(e=v_2((R+5)/32-1)\) belongs to **\(\{2,4,6\}\)**. The exclusions hold for every height and every original bare exponent.

The [ordinary depth-five reduction](../escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md) gives \(R\ge24u+3\) and hence \(j\ge3\), and writes
\[
 R=27(2^{e+5}D+1),\qquad 3^{j-3}v=2^{e+5}D+1
\]
with positive odd \(D\) and \(e\ge2\). For odd \(e\), the reduction gives \(D\ge u>v\), so \(3^{j-3}>2^{e+5}\) and \(j\ge9\). For even \(e\), put \(V=27\,3^{e/2}D\). Then \(K=2V+1\) is bad. The numerically least bad integer is at least \(4v-1\): it is odd, its smaller half-neighbor is good, and a singleton exit with initial run length one would descend below the minimum. Therefore
\[
 4v-1\le K=1+(3^jv-27)(3/4)^{e/2}/16 .
\]
For \(j\le4\), the upper bound is already too small at \(e=2\). For \(j=5\), it is too small at \(e=10\) and every larger even valuation. These comparisons hold for \(v\ge5\); the ordinary verification below \(2^{71}\) handles smaller bases for \(j\le5\). [Minimum argument](../sibling/SHIFTED_MINIMUM_AT_THE_FIRST_CROSSING.md)

## An actual merger removes the last large even valuation

Suppose \(j=5,e=8\). Then \(9v=8192D+1\), \(V=2187D\) is good since \(D<v\), and \(2V+1\) is bad. Its lower neighbor \(V\) is good, forcing a singleton exit. Since \(V+1<4v\), the shifted-core floor rules out \(4\mid V+1\). The odd run at \(2V+1\) thus has length two, and its singleton exit requires \((V+1)/2\equiv3\pmod4\). Equivalently \(D\equiv7\pmod8\). Its next entry \(y=(9V+7)/4\) is bad. The lower neighbor \((y-1)/2=3(3V+1)/8\) has core at most \((3V+1)/8<v\).

The integer \(A=729(2048D+1)=2187(3v+1)/4\) is good because \((3v+1)/4<v\) is integral. On the entire cylinder \(D\equiv7\pmod8\), its thirteen true shortcuts give
\[
 T^{13}A=(59049D+29)/4=T(2y+1).
\]
Thus both possible run neighbors of the bad \(y\) are good, a contradiction. The [integer replay](check_first_depth_five.py) checks the affine identity on the whole cylinder, including each intermediate parity.

For the three surviving choices \(e=2,4,6\), \(D=(9v-1)/2^{e+5}<v/14\). Each case has a genuine bad positive translate \(2\cdot3^{3+e/2}D+1\) despite every bare or negative-translated smooth multiple of \(D\) being good. Every earlier member \(2\cdot3^kD+1\), \(0\le k<3+e/2\), is strictly less than \(4v-1\). The cases at these three valuations remain open.
