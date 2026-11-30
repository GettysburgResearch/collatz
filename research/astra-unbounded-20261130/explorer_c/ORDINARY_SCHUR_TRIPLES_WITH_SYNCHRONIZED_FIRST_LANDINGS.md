# Ordinary inverse Schur triples with two odd departures per arm

Let \(n,m>0\) be ordinary integers with \(n\equiv m\not\equiv0\bmod3\), so \(n,m,n+m\) are all ternary units. For any \(L\ge1\) and **any two** residues \(u_0,v_0\bmod3^L\), every sufficiently late common raw date \(s\) admits positive ordinary integers \(u,v\) with
\[
 u\equiv u_0,\quad v\equiv v_0\pmod {3^L},\qquad
       (u,v,u+v)\ \longmapsto\ (n,m,n+m).
\]
Each of the three genuine paths **first enters its own interval** \([1,n],[1,m],[1,n+m]\) exactly at date \(s\), at its specified endpoint, with exactly **two native odd departures**. The sum identity is ordinary addition at both ends. The intermediate states need not add. The raw-date onset is \(O(3^L)\), independent of the sizes of \(n,m\).

There are also infinitely many such dates with one of \(u,v\) odd and the other even, so the triple has no common factor two. Those dates are selected in a residue class depending on the targets and ternary marks. A general assertion about \(\gcd(u,v)\) is not needed. Grade two is the least positive common grade permitting arbitrary ternary residue prescriptions uniformly over these targets. If any one of the three final targets is a multiple of three, first arrival at that target after a positive number of ordinary odd departures is impossible.

## The carry identity and all ternary classes

At grade two a word with odd dates \(i<j<s\) has ordinary carry \(3\cdot2^i+2^j\). For \(0\le a<b\) use the triple of carries
\[
 C_1=3\cdot2^a+2^b,\qquad C_2=7\cdot2^b,\qquad
 C_3=3\cdot2^a+2^{b+3}=C_1+C_2 .
\]
The three odd-date pairs are \((a,b),(b,b+2),(a,b+3)\). Either of the first two arms may be put first. These explicit words solve the following arbitrary-precision local issue. Given unit residues \(A\equiv B\bmod3\) modulo \(3^l\), \(l\ge2\), at least one of \(7A-B,7B-A\) is divisible by three and not by nine: if both vanished modulo nine, \(48A=0\bmod9\), impossible for a unit. Orient the pair with \(v_3(7A-B)=1\). Then choose
\[
             2^b\equiv B/7\pmod {3^l},\qquad
             2^a\equiv (A-2^b)/3\pmod {3^{l-1}} .
\]
Both are unit discrete logarithms because 2 generates the units of every ternary power. First choose the class of \(b\); take \(a\) to be its own least nonnegative solution, then \(b\) its least admissible value greater than \(a\). Writing \(P=\varphi(3^l)\), one has \(a<P/3\) and \(b<a+P+1\). This realizes \(C_1\equiv A,C_2\equiv B\bmod3^l\) and the exact ordinary carry sum.

Take \(l=L+2\), \(A=2^sn-9u_0,\ B=2^sm-9v_0\bmod3^l\), orienting both targets and marks together. They are units agreeing modulo three. The three inverse values are precisely
\[
        u=(2^s n-C_1)/9,\qquad v=(2^s m-C_2)/9,\qquad
        (2^s(n+m)-C_3)/9=u+v
\]
in the chosen orientation. They are ordinary integers in the required ternary classes. These are true native words, since each inverse branch of the shortcut map at a binary endpoint has the prescribed parity.

For example \(s\ge 2P+12\) suffices uniformly. Let \(D=b+3\), the last possible odd date. Each carry is less than \(5\cdot2^D\). For each initial value \(x\) and its own endpoint \(y\), the displayed formula and \(s-D\ge5\) imply \(x>2^Dy\). During the first \(D\) ticks, every positive shortcut update is at least half its input, so all states through date \(D\) strictly exceed \(y\). After the last odd the remaining proper states are pure halving ancestors \(2^j y\), \(j>0\). This proves all first-entry statements and positivity.

For the avoidance of a common even dilation, orient now using \(7n-m\), with valuation one by the same swap test. Impose \(a=0\). Choose \(s\) in a class solving
\[
        2^s(7n-m)\equiv21+9(7u_0-v_0)\pmod {3^{L+2}} .
\]
Both sides have valuation one, so a solution exists modulo \(\varphi(3^{L+1})\). For any sufficiently large such \(s\) take \(b>0\) in the class \(7\cdot2^b\equiv2^sm-9v_0\bmod3^{L+2}\). The displayed raw condition gives \(3+2^b\equiv2^sn-9u_0\) as well. The first arm and sum have an odd departure at date zero; the other does not.

The grade-one obstruction is exact. Carries would have to satisfy \(2^i+2^j=2^k\), forcing \(i=j,\ k=i+1\). Hence \(u-v=2^s(n-m)/3\), so when \(n=m\) the two starts are equal regardless of date. Unequal ternary marks already prevent grade one. If a final target is divisible by three, its last odd departure cannot exist on an ordinary source: the state after that departure is a ternary unit and all subsequent even halvings preserve the unit.

## Consequences for genuine ordinary trajectories

Choose any \(L\ge1\). At each successive backward stage prescribe any two ternary residues that agree and are nonzero modulo three. The theorem iterates indefinitely on all three coordinates. It gives three actual backward rays with an exact ordinary sum at every marked return, a common physical clock and two new odd departures on each arm per return. The raw duration may be kept fixed at \(2\varphi(3^{L+2})+12\) for all stages in the unrestricted construction. Alternatively one can require an odd initial summand at each return and take durations in a fixed bounded interval depending only on \(L\): increase the preceding onset by at most one period to hit the required raw residue. Every marked incoming state first enters the original endpoint interval at its original endpoint, by composition of the strict first-entry statements. Intermediate common-even or all-ordinary divisors have not been suppressed.

If a positive integer misses one, take its least such value \(z\). It is odd. Take \(y=z\) when \(3\nmid z\), and \(y=(3z+1)/2\) when \(3\mid z\). The second value is a ternary unit, also misses one, and obeys \(y<2z\). It is odd, since otherwise the following halving gives a bad integer smaller than \(z\). We may assume \(z\ge 17\) by directly checking the smaller positive starts. Choose \(n,m\) with \(n+m=y\) in the requisite common nonzero ternary residue (namely \(2y\bmod3\)), within two units of \(y/2\) each. This is possible by choosing \(n\) nearest to \(y/2\) in that residue and putting \(m=y-n\). Then \(n,m<z\), since \(y\le(3z+1)/2\) and \(z\ge17\). Both therefore converge to one. The theorem gives actual arbitrarily deep synchronized inverse triples in which both summands converge and their exact sum misses one. This includes the versions with prescribed ternary itineraries and with no common even dilation.

The third *terminal* \(y\) in this construction is fixed. The exact starting totals \(u+v\) vary along its incoming tree. The [independent rational-summand construction](TWO_INDEPENDENT_TARGETS_AT_ALL_FINITE_PLACES.md) fixes the starting total instead and has growing reduced ternary denominators. Passing from the present ordinary triples to a contradiction at the least bad \(z\) would require an additional constraint on genuine addition of the two contributing trajectories.

The [binary-cylinder and every-scale extension](BINARY_CYLINDERS_ON_ORDINARY_SCHUR_TRIPLES.md) selects the three genuine starting integers in arbitrary binary and ternary product classes and in a narrow tube around the terminal ratio line. [Exact checks](../../../reports/astra-unbounded-20261130/explorer_c/ORDINARY_SCHUR_REPLAY.md).
