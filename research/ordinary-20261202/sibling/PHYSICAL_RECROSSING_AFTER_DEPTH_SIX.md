# A depth-six crest supplies a smaller core or a physical recrossing

In the first possible [depth-six shifted crossing](SHIFTED_MINIMUM_AT_THE_FIRST_CROSSING.md), write \(R=81v=64B-5\) and let \(C\) be the actual ordinary component of \(R-1\). Put \(M=3q\) for the least positive multiple of three in \(C\). Then either the actual forward trajectory of \(M\) crosses \(2M\) as in PR205, or **an integer in \(C\) has core strictly below \(20B/21\)**.

Indeed \(4B-1\in C\) has a length-two singleton exit (\(9B\equiv3\bmod4\)). Thus \(8B-1\in C\), and it is divisible by three since \(B\equiv2\bmod3\). Consequently \(M\le8B-1\). Every integer at most \(q\) is good, since \((8B-1)/3<4v-1\) and \(4v-1\) is the global bad-integer floor. The complement of \(C\) contains all positive smaller multiples of three by minimality of \(M\). These are the explicit indicator hypotheses of [PR205](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md). Its bounded alternative gives a genuine positive ancestor of that cycle with core below \(5q/14\le(40B-5)/42\). The ancestor belongs to the same component. The [three-eighths estimate](../cycles/CREST_CORE_DESCENT.md) alone already gives a strict descent below \(B\). On either [smaller ninth-multiple arm](SMALLER_BAD_NINTH_MULTIPLE.md), one may replace \(B\) by the smaller displayed \(A\) in the bound, since the length-two singleton \(4A-1\) yields the actual bad multiple \(8A-1\). [Five-fourteenths estimate](../creative/CORRECTED_CREST.md)

## The original crest's orbit returns above eight times the base

Suppose there is no smaller actual core than \(B\) in \(C\). Then \(s=4B-1\) is the least integer of \(C\), by the [component minimum theorem](THE_FIRST_NEGATIVE_CREST_OF_THE_LEAST_INTEGER.md). Starting at \(s\), the actual trajectory crosses \(8B-1\) at an odd-run entry within \(O(B^{0.321})\) ordinary shortcut clocks. At the first crossing entry \(y'\),
\[
                  8B-1<y'\le9B-4,\qquad y'\equiv4\pmod9 .
\]
The crossing belongs to the trajectory of \(R-1\) **after** its eighth shortcut. Indeed
\[
             T^4(4B-1)=T^8(R-1)=(27B-1)/4 .
\]
The initial run entry is \(s\), its first successor is \((9B-1)/2<8B-1\), and the displayed common state is the next odd site along this same trajectory or the even crest preceding its next entry. Directly \((27B-1)/4<8B-1\). The [depth-six identities](DEPTH_SIX_POSITIVE_TRANSLATE.md) or simple substitution give the common state.

Every odd entry \(y\le8B-1\) reached before crossing is one modulo six, since the preceding exit is singleton; this also holds at \(s\). Thus \(y\ne8B-1\), which is a multiple of three, and its half-neighbor is below \(s\). The current exit is therefore singleton. Since \(v=(64B-5)/81\) is the shifted floor of \(C\), its run length \(m\) satisfies \(2^m v\le y+1<8B\), whence \(m\le3\) for the admissible \(B\). A length-three run would have \(a=(y+1)/8<B\) and actual crest \(Q=27a<27B\). Every bare smooth power of \(a\) is outside \(C\). The [marked crest alternatives](THE_FIRST_NEGATIVE_CREST_OF_THE_LEAST_INTEGER.md) exclude depths four and six by \(Q\ge432B+27\) and \(Q\ge64B-5\). At depth five the positive member \((3Q-17)/64\) of \(C\) would be smaller than \(s\). Therefore every run, including the final crossing run, has length one or two. A length-one run decreases. A length-two run gives \(y'=(9y+5)/8=(9a-1)/2\); the stated upper bound follows from \(y\le8B-3\) and odd integrality.

If the entry never crossed, the bounded trajectory would repeat. Every odd state would lie between \(s\) and \((32B-5)/3\), since the last odd site before an entry \(y\) is \((4y-1)/3\). This gives a positive nontrivial cycle of odd spread below 2.94 for the admissible \(B\), contradicting the [unconditional cycle spread bound](../coordinator/EVERY_CYCLE_ODD_SPREAD.md). In particular the pre-crossing sites are distinct.

For the clock bound take \(k=\lceil\log_3(16B)\rceil\) consecutive accelerated odd transitions before the crossing. Their valuations are ones and twos, with no adjacent ones. Every site in the segment, even the last odd departure into the crossing, lies between \(4B-1\) and \(12B\). The exact telescoping identity for a word with sum \(L\) gives
\[
 L=k\log_2 3+\log_2(x_0/x_k)+\sum_{i<k}\log_2(1+1/(3x_i))
    = k\log_2 3+O(1).
\]
Thus the number of ones is \(l=(2-\log_2 3)k+O(1)\). For fixed \(l\) there are at most \(\binom{k-l+1}{l}\) words. Each determines the terminal residue modulo \(3^k\), hence at most one physical terminal in this band. Write \(\alpha=2-\log_2 3\), and \(H(t)=-t\log t-(1-t)\log(1-t)\). Stirling's formula gives exponential rate
\[
 \frac{(1-\alpha)H(\alpha/(1-\alpha))}{\log3}<0.321 .
\]
There are at most \(k\) initial odd sites lacking a full prior window. Distinctness, and the bound of two clocks per accelerated step, give the claimed physical deadline. This conclusion places no bound on the later orbit. [Arithmetic and native-path replay](check_depth_six_recross.py)
