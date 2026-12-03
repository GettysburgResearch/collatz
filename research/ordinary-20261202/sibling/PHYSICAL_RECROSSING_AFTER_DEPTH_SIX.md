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

## The first possible depth-four exponent

At the selected shifted crest of exact depth four, the bare cofactor bound \(R\ge432U+27\) and \(v<U\) require \(j\ge6\) (the common bound first gives \(j\ge3\), as required by that cofactor bound). At the first possible \(R=729v\), put \(D=(27v-1)/16\). Then the component of \(R-1\) contains \(9v-2,4D-1,8D-1,9D\). The first of these is the earlier physical source \(R/81-2\) from the [depth-four comparison](../escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md). In fact \(R\equiv43\bmod64\) gives \(v\equiv35\bmod64\); thus \(9v-2\equiv1\bmod8\) and its first singleton takes it to \((27v-5)/4=4D-1\). Since \(D\equiv3\bmod4\) and \(D\equiv2\bmod3\), \(4D-1\) has a length-two singleton exit, putting the triple \(8D-1\) in its component. The independent depth-four bare cofactor gives \(9D\) there too.

The least component triple is at most \(8D-1\). PR205 applies to this component: the general [same-component comparison for each positive bad integer](https://github.com/GettysburgResearch/collatz/blob/ec633e97/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md) gives \(2x+1\ge3q\) for every \(x\) in the component when \(3q\) is its least triple. Therefore every positive integer at most \(q\) lies outside it (\(3q>3\)), as do all smaller positive triples. The bounded alternative gives a genuine ancestor of core below \(20D/21\).

If the component has no core below \(D\), its bare floor is exactly \(D\), and its shifted floor is \(v>D/2\). Its numerical minimum is then \(4D-1\). The preceding recrossing proof carries over from the actual source \(9v-2\): after its first two shortcuts it is at \(4D-1\); below \(8D-1\), the shifted inequality \(v>D/2\) excludes run lengths of at least four, and the same marked depth alternatives exclude length three. Thus in \(O(D^{0.321})\) clocks an entry reaches \((8D-1,9D-4]\) in the residue four modulo nine. The earlier comparison guarantees a common future with \(R-1\); the asserted starting clock here is on the explicitly identified \(9v-2\) arm.

**The smaller-core alternative is forced unless the base equals minus one modulo 256.** This holds for the depth-six base \(B\) and the depth-four base \(D\). Denote either base by \(A\). Under the no-smaller-core hypothesis the first three maximal runs from \(x_0=4A-1\) all have length two. Indeed all three starting entries are below \(8A-1\), where the preceding proof permits only lengths one and two. After zero, one, or two consecutive length-two runs the entry is \(x_i=(9/8)^i(x_0+5)-5\). For \(i=0,1,2\) a singleton length-one successor \((3x_i+1)/4\) is strictly below \(x_0\), contrary to the component minimum. Three length-two singleton runs have third successor \(729(x_0+5)/512-5\), an odd integer. Thus \(1024\mid x_0+5=4(A+1)\), as claimed. Every other base has a genuine smaller bare core in the original component.

For use in finding that core, whenever a bad positive \(w<4A-1\) is actually encountered, there is a short positive procedure. Halve even inputs, and at an odd nonsingleton take the smaller half-neighbor. At a length-one singleton take the smaller successor. Since \(v>A/2\), any remaining odd input has a length-two singleton, with cofactor \(a=(w+1)/4<A\). At the next odd entry \((9a-1)/2\) the physical exit supplies either \(9a\), or \(3(3a-1)/4\), in the same component. Both have core strictly below \(A\). Each decreasing update reduces its positive input by a fixed factor up to an additive constant, so the procedure terminates in \(O(\log A)\) updates.
