# Genuine tripling joins on exponential families of ordinary cofactors

Let \(T\) be the shortcut Collatz map on positive integers. Fix an odd positive integer \(b\), and write \(q_k=2^k b-1\), \(k\ge3\). In **every** interval containing \(K\ge2\) consecutive exponents \(k\ge3\), all but
\[
                       O\!\left(K/\sqrt{\log(2+K)}\right)
\]
give a genuine synchronous meeting \(T^{k+j}q_k=T^{k+j}(3q_k)\) with \(0\le j\le\lceil\log_2 K\rceil+2\). The constant is absolute, independent of \(b\) and the first exponent. In fact every other exponent gives a meeting two steps after \(k\), precisely when \(3^{k-1}b\equiv3\bmod4\). Every ordinary join of these arms, including asynchronous joins, must attain height at least \(3^{k-1}b-1\). Thus the proved implications \(R(q_k)\Rightarrow R(3q_k)\) include cofactors for which any ordinary comparison visits heights of order at least \(q_k^{\log_2 3}\) for fixed \(b\).

Paper 232, §5, already writes both complete rise formulas and the two-step meeting at the crest. It states the result for \(3^{k-1}b\equiv-1\bmod64\) to prove the exact least height, and the same two steps in its proof visibly work on the favorable class modulo four above. Neither the rise nor that favorable meeting is claimed as new here. It finds examples in every sufficiently large physical octave, including polylogarithmically many examples from a multiple-block construction. Its physical finite-cap law monitors arbitrary cofactors in an octave. Here the high odd part \(b\) can be prescribed once and for all. The averaging variable is the exponent inside a single geometric sequence, and the following theorem identifies the full limiting excess-clock law on that sequence. The proof imports the published native pair coupling. [Paper 232, §5](https://rstation.ai/problems/collatz/papers/232) · [Paper 124, scalar bound (3)](https://rstation.ai/problems/collatz/papers/124).

## The rise and the binary exponent parameter

At dates \(0\le i\le k\), the first arm equals \(2^{k-i}3^i b-1\). At dates \(3\le i\le k\) the second equals \(2^{k-i}3^{i-1}b-1\), since its small offset \(-3\) takes the three steps through \(-4,-2,-1\), and \(-1\) is fixed. Put \(A=3^{k-1}b\) and \(z=A-1\). The two states at time \(k\), in reversed order, are
\[
                                 z,\qquad 3z+2.
\]
There is no meeting with both clocks \(<k\). When both formulas with offset \(-1\) apply, equality would force equal dates by taking the 2-adic valuation after adding one, and then the factors of three disagree. The first two positive-date states of the second arm are even, whereas the whole first arm is odd before \(k\). Equality to the second arm's initial \(3\cdot2^k b-3\) would require \(2^{k-i}b(3^i-3\cdot2^i)=-2\). For \(i=0,1,2\) the left side cannot equal \(-2\), and for \(i\ge3\) it is positive. At least one of the two forward paths therefore reaches date \(k\) on any ordinary join. In a finite functional graph restricted to a height cap, two vertices are connected only if their forward paths meet before leaving the cap. Indeed each weak component of the finite partial functional graph has one terminal cycle or one final vertex with no outgoing edge. The two forward paths meet there at the latest. The same lower bound holds for the least height of an ordinary connecting path.

For \(t\ge3\), \(3\) has order \(2^{t-2}\) modulo \(2^t\): \(v_2(3^{2^m}-1)=m+2\) for \(m\ge1\) by factorization. Its powers comprise the two unit classes \(1,3\bmod8\) and all their lifts. Hence \(z\) runs through a fixed union \(E_b\) of two classes modulo eight, uniformly in each full period. These classes are \(\{0,2\}\) if \(b\bmod8\in\{1,3\}\), and \(\{4,6\}\) otherwise. On a partial interval of length \(K\), every occupied residue occurs at most \(\lceil K/2^{t-2}\rceil\) times.

For a dyadic Haar variable \(z\), let \(\tau(z)\) be the first counted fusion of \(z,3z+2\), with the latter started at formal odd grade one. In the scalar canonical chain this is the state with level one and intercept two. The native estimate gives \(\Pr(\tau>t)\ll1/\sqrt{1+t}\). Its success event is a union of whole classes modulo \(2^t\): on each class the two affine endpoints and the two total formal counts are prescribed, and equality with matching counts persists under lifting. Every successful positive-integer lift therefore gives a true common state. Using \(t=\lfloor\log_2 K\rfloor+2\) for large \(K\) bounds the exponent failure fraction by at most eight times the unrestricted Haar tail. Smaller \(K\) are absorbed in the constant.

On the classes \(z\equiv2,6\bmod8\) the arms meet after exactly two steps: the first arm uses even then odd, and the second uses two halvings, both ending at \((3z+2)/4\). The other two classes have formal grade gap two at date three: at \(z=8v\) the states are \((v,9v+1)\), and at \(z=8v+4\) they are \((3v+2,9(3v+2)-1)\). Members of each pair have the same fresh Haar high part with odd lower stride. Thus the explicit good parity of \(k\) holds at every exponent of that parity.

## Limiting law including unrestricted physical meetings

Let \(M_k\) be the least \(\max(i,j)\) over ordinary equalities \(T^iq_k=T^j(3q_k)\), with infinity allowed. For every fixed integer \(r\ge0\), the limit on arbitrary intervals of \(K\) consecutive exponents, as \(K\to\infty\), is
\[
 \frac1K\#\{k:M_k-k>r\}
       \longrightarrow \Pr_{z\text{ Haar on } E_b}\{\tau(z)>r\}.
\]
The estimate is uniform over odd \(b\) and the interval location for each fixed \(r\). This conditional survival probability is of order \((1+r)^{-1/2}\) with absolute positive constants.

To verify the ordinary clock assertion, consider a putative meeting by date \(k+r\) with at least one date \(\ge k\). Its post-rise arm is at least \((A-1)2^{-r}\). Except for the first three dates already written, a pre-rise value at date \(k-h\) is \(C A(2/3)^h-1\) with \(C=1\) or 3. It cannot meet a post-rise arm for \(h>c(r+1)\), with absolute \(c\). The remaining three early dates have size \(O(2^kb)\), also below the post-rise floor for all sufficiently large \(k\) depending only on \(r\).

It suffices to test dates \(k+s,k+t\) with \(-c(r+1)\le s,t\le r\). Each value is affine in \(A\) on the suffix word, and its slope has 2-adic valuation \(-s\) or \(-t\), including the negative-date formulas. There are only finitely many slopes and intercepts in this fixed window, independently of \(b,k\). Unequal slopes cannot give equality once \(A\) exceeds the maximum of the finitely many single intersections. Equal slopes force the same clock, then equal accumulated formal grades. The pre-rise arms are disjoint. The post-rise equality must therefore be precisely a native counted fusion. Conversely every such fusion gives a positive ordinary meeting. The fixed-suffix cylinder and the power period give the asserted limit; the finitely many small exponents contribute \(O_r(1/K)\).

The upper tail follows from the imported scalar estimate and the density of \(E_b\). For the lower tail, half of each \(E_b\) has positive level two after the first three steps. Up to level zero, on mixed-parity steps the signed grade difference makes fair \(\pm1\) jumps according to the fresh anchor bit, and on all other steps it waits. Extend the fair jumps independently if the sequence stops. The probability of still being positive for the first \(r\) jumps is \(\gg(1+r)^{-1/2}\) by the reflection principle from level two; at most \(r\) jumps can occur in \(r\) physical ticks. Counted fusion needs level zero. This proves the lower estimate and distinguishes the typical exponent statement from an all-exponent certificate. Already \(b=1,k=3\) gives \(7,21\), whose first hitting times of 1 are eleven and six. Their ordinary trajectories intersect, but they never synchronously meet.

## Other signed periodic offsets

Let a fixed nonzero signed integer \(d\) and its triple \(3d\) both be eventually periodic under the signed shortcut map, and suppose their eventual mean odd fractions agree and are positive. For every fixed odd \(b>0\), the same exponent-density-one genuine synchronous tripling conclusion holds for \(2^k b+d\) whenever these inputs are positive. The constants may depend on \(d\), uniformly in odd \(b\). Only odd \(d\) give odd cofactors.

Indeed at date \(k\) the two genuine positive endpoints are
\[
 3^{Q_k(d)}b+T^kd,\qquad 3^{1+Q_k(3d)}b+T^k(3d).
\]
Split large \(k\) into the finitely many classes of a common cycle period \(L\). On each, the two intercepts and their grade difference are fixed. Both grades increase by the same \(P>0\) per period. Using the lesser initial grade as slope reference gives the canonical pair \(z,3^a z+c\) for fixed \(a\ge0,c\in\mathbb Z\). The reference input progresses as an odd constant times \((3^P)^j\) plus a fixed intercept. The closed subgroup generated by \(3^P\) has finite index in the dyadic unit group: its images have order \(2^{t-O_P(1)}\) modulo \(2^t\), by the same valuation formula. The previous local period count and the native bound for the fixed canonical state prove the claim. This applies to \(d=1,-1\) using the explicitly known positive standard and negative fixed cycles respectively.

The successful exponents supply pointwise true tripling implications. To resolve convergence using capped ordinary component minima one still needs, at every required minimum, a joining cofactor whose triple is in its bounded component and whose cofactor is below the prescribed ceiling. A typical or even alternating successful exponent on a geometric family does not assure that the demand set contains that exponent.
