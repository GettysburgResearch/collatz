# A smaller bad ninth multiple in the first depth-six crossing

Use the [shifted-minimum depth-six hypotheses](SHIFTED_MINIMUM_AT_THE_FIRST_CROSSING.md) at \(j=4\). Thus \(R=81v=64B-5\), the least ordinary bad integer satisfies \(s\ge4v-1\), and \(B,3B\) are good while \(4B-1,(9B-1)/2,9B\) are bad.

If \(B\equiv11\pmod{16}\), put
\[
                         A=(27B+7)/32 .
\]
Then \(A\) is an odd ternary unit, \(A\) and \(3A\) are good, and **\(4A-1,9A\) belong to the original bad component**. In particular \(A<B\) and
\[
                 u\le A=(2187v+583)/2048 .
\]
The same conclusion holds with \(A=(243B+83)/256\) on \(B\equiv31\bmod32\) if the first run from \((81B+1)/16\) has length one. In that case \(u\le (19683v+6527)/16384\).

Here are the physical steps. Any bad odd \(Y<8v-1\) has good lower neighbor, since \((Y-1)/2<4v-1\). Its exit is singleton and its run length is at most two by \(\operatorname{core}(Y+1)\ge v\). If also \(3Y+1<4(4v-1)\), the length cannot be one, since the next odd entry would be the bad \((3Y+1)/4<4v-1\). Thus the run has length two and its cofactor \(A=(Y+1)/4\) is odd. Its next entry \(Y'=(9A-1)/2\) is bad. If \(Y'<8v-1\), it too has singleton exit, so it shares its future with \(2Y'+1=9A\). This last comparison is an actual ordinary merger. In the cases below \(3A<4v-1\).

Set \(z=(9B-1)/2\), whose exit is singleton. At \(B\equiv11\bmod16\) its run has length one, giving \(Y=(3z+1)/4=(27B-1)/8=4A-1\). At \(B\equiv31\bmod32\) its run has length two, giving \(w=(9z+5)/8=(81B+1)/16\). Here \(w<8v-1\), so its exit is singleton. Under the stated length-one hypothesis this gives \(Y=(3w+1)/4=(243B+19)/64=4A-1\). In either case \(Y\equiv1\bmod3\) and hence \(3\nmid A\). Substituting \(B=(81v+5)/64\) verifies all strict height inequalities above for \(v\ge11\), the first admissible positive residue. In the first case the forced length-two singleton at \(Y\) also gives \(B\equiv27\bmod128\), so the originally surviving branch \(B\equiv11\bmod16\) has only that dyadic continuation. The length-two continuation at \(w\) in the second case remains open. [Exact affine and trajectory replay](check_smaller_bad_ninth.py)
