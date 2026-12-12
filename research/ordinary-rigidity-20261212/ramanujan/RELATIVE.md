# Relative residue and prefix estimates inside sparse components

**Proposed written consequences of the cited inputs.** All constants here are independent of the chosen component and its density. Write \(T(2n)=n,\ T(2n+1)=3n+2\), and let \(Q_j\) count odd departures. Take a set \(F\) of positive integers with
\[
             x\in F\iff Tx\in F ,
             \qquad d=\overline{\operatorname{dens}}(F).
\]
One can change the set at each scale. The density in this note is the upper natural density, with no requirement on its convergence rate.

## 1. A uniform cap in terms of density

For every \(X\ge1\) we have
\[
     \#(F\cap [X,2X))\ll dX.                                      \tag{1}
\]
On **every** finite or infinite simple path of \(T\) in \(F\), including a single lap of a primitive cycle,
\[
                   \sum_{x\text{ on path}}1/x\ll d.       \tag{2}
\]
Thus a simple segment from \(x\) to \(y=T^s x\) in \(F\), with \(n=Q_s(x)\), satisfies
\[
  0\le \log\frac{2^s y}{3^n x}\ll d,\qquad
  0\le y-3^n2^{-s}x\ll y\,d.                              \tag{3}
\]
For example, if an odd component minimum \(m\) has component density \(O(1/m)\), the unnormalized real correction at every simple arrival there is \(O(1)\).

Indeed take all odd \(y\in F\) prime to three in \([X,2X)\). By [FLOOR, the unrestricted input](../arrival/FLOOR.md#1-the-problem-with-applying-a-qualitative-comparison-directly), each has \(\gg B\) distinct starts below \(4BX\) with correction \(<1/32\), for any sufficiently large \(B\). Use \(\gg\sqrt{\log B}\) values of \(n\) within \(\sqrt{\log B}\) of \(\log B/\log(4/3)\), with the unique integer \(s\) giving \(2^s/3^n\in[B,2B)\). The strict first hit fixes \(n\), including for a periodic target. As in [DENSITY §1](../fiber/DENSITY.md#1-the-inverse-law-including-a-uniform-lower-bound-near-zero), these start sets are disjoint for the distinct \(y\). To check this directly, after visiting an earlier odd \(w\in[X,2X)\), a later hit of \(y\) uses a segment of slope \(\Lambda\). Its first odd step contributes \(\Lambda/3\) to the total correction. Thus \(\Lambda<3/32\) and \(y\le\Lambda w+1/32<X\), impossible. All these starts belong to \(F\). Divide by \(4BX\) and let \(B\to\infty\) for the odd unit part of (1).

Each odd multiple of three in \(F\) injects to the odd unit \(4x+1\) in \(F\), since the two have the same next odd value. This costs an absolute number of comparable octaves. For even integers sum over the possible initial halvings. The odd count on each interval \([X/2^i,2X/2^i)\) is \(O(dX/2^i)\), using (1) at scale one if \(1/2<X/2^i<1\). This gives (1) and the same \(O(dX)\) bound on \([1,X]\).

For (2) the coordinator suggested using disjoint off-path predecessor sets across **all** the octaves. Work first on a finite simple segment. For each odd unit \(y\) on it, choose an odd unit \(w_y=(2^e y-1)/3\) with \(1\le e\le12\), different from the preceding odd vertex of the segment if present and different from a periodic odd predecessor if there is one. Four choices before exclusions are available, since \(2^e\bmod9\) traverses the unit group twice, with two choices per traversal making \(2^e y\bmod9\) either 4 or 7. There is at most one periodic odd predecessor of any vertex. If an odd predecessor occurs in the segment after its vertex, it must be periodic. Hence no selected \(w_y\) occurs anywhere on the segment.

The selected odd parents are distinct and pairwise incomparable. For two vertices \(y_i,y_j\) in this order, \(w_{y_i}\) goes through \(y_i\) and on to \(y_j\) without encountering \(w_{y_j}\). A subsequent encounter would make \(w_{y_j}\) periodic. A visit to \(w_{y_i}\) from \(w_{y_j}\) would likewise make \(w_{y_i}\) periodic. Thus the sets of starts visiting the chosen parents are pairwise disjoint and contained in \(F\). Each has lower natural density \(\gg 1/w_y\gg 1/y\) by the same unrestricted capped arrival bound, taking \(B\) proportional to the counting cutoff divided by \(w_y\). Summing over this finite family bounds the sum of the odd-unit reciprocals by \(O(d)\).

Only the first odd state can be a multiple of three. Its reciprocal is \(O(d)\) by (1). Each intervening or initial halving string contributes at most the reciprocal of the odd state it leads to. A final incomplete string contributes at most twice the reciprocal of the last state, again \(O(d)\) by (1). This proves (2) by passage to finite prefixes. Sum \(\log(1+1/(3x))\) over the odd departures for (3).

## 2. A relative comparison at a moving contraction threshold

Take \(X\ge P\to\infty\), \(L=\log P\), and a fixed \(A\ge2\). Write
\[
 Y_j(x)=2^j3^{-Q_j(x)},\qquad
 \tau(x)=\inf\{j:Y_j(x)\ge P\},\qquad
 \mathcal E=\{x\in F,\ \tau(x)\le L^A\}.
\]
Use the infimum \(+\infty\) for no crossing. For a fixed \(B>0\) there is a \(c=c(A,B)>0\) such that the following estimate holds. Put \(l=\lfloor cL\rfloor,\ t=\lfloor(\log_2 P)/2\rfloor\). Use any odd \(a\le P^c\) and any \(r\bmod a\). Let \(I\subset[X,2X)\) be any interval and take a test of absolute value at most one:
\[
            G(x)=g(\text{first }l\text{ parity bits of }x,\ Q_t(x),T^t x).
\]
Write \(\bar G\) for the test after averaging the first word over uniform permutations, preserving its own number of ones and keeping the terminal pair unchanged. Then
\[
 \boxed{\quad
 \left|\frac aX\sum_{\substack{x\in I\cap\mathcal E\\x\equiv r\bmod a}}G(x)
    -\frac1X\sum_{x\in I\cap\mathcal E}\bar G(x)\right|
                       \ll_{A,B}d\,L^{-B}.\quad}                    \tag{4}
\]
In particular the odd residue can be removed with the same error while preserving the first word, by also using (4) at \(a=1\). All dates from \(t\) onward are readable from the retained pair, including the crossing, its grade and state, all later labels and any future hitting test. The relative scale of the bound is \(d\), even for densities much smaller than \(L^{-B}\).

### Proof

At a crossing by time \(L^A\), fixing the possible date \(s\), grade \(n\) and terminal state \(y\) fixes \(Y=2^s/3^n\in[P,2P)\). Every prefix through \(s\) has \(Y_i\le Y\). The additive correction of a step ending at \(i\) contributes at most \(Y_i/(2Y)\le1/2\) to the final state. Consequently
\[
            Y(y-s/2)\le x\le Yy,\qquad
            y\in F,\quad y\le 2X/P+L^A .                             \tag{5}
\]
There are \(O(L^{2A})\) clock pairs and by (1) at most \(O(d L^A X/P)\) possible terminal states. For each triple, restrict \(I\) to the interval in (5). Membership in the exact triple at the first crossing is a test of \(Q_t,T^t\): a crossing is impossible by \(t\), since \(2^t<P\). The mark \(x\in F\) is exactly \(y\in F\).

We record the interval estimate used here. On any positive integer interval \(J\) of real length \(D\ge P^{1/2}\), the analogue of (4) with no event restriction and normalization \(D\) has error \(O_{B'}(L^{-B'})\), for an arbitrarily large fixed \(B'\), by taking \(c\) sufficiently small. Indeed fix a prefix of length \(l\) with \(h\) ones. Its binary class together with the odd class determines a single residue modulo \(2^l a\). The image at \(l\) fills a progression of spacing \(3^h a\) in the interval \(3^h2^{-l}J+Z\), with \(Z\) constant on the word, \(0\le Z\le(3/2)^l\). The image length \(D'=3^h2^{-l}D\) is at least \(P^{1/3}\). Apply [PR225, Local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) at the remaining \(t-l\) dates. If \(D'\) is too large relative to this date, split into intervals of lengths in \([P^{1/3},2P^{1/3}]\). The hypotheses hold, since \(t-l\ge(\log_2 P)/3\) and \(3^h a\le P^{c(1+\log3)}\), with \(c\) chosen in terms of the local comparison exponent for \(B'\). Both endpoints may be rounded at an exponentially small cost. The progression law can thus be replaced by the ordinary integer law on its own image interval, with error \(O(L^{-B'})\) in the conditional normalization. Remove \(Z\) by another exponentially small rounding and translation error. The resulting test law for the terminal pair depends only on \(h\), and the original normalized weight of this prefix is \(2^{-l}+O(a/D)\). Summing over the words incurs total rounding error \(O(2^la/D)\). The same reduction holds at \(a=1\), proving the interval estimate by permutation symmetry. This argument is a version of [WINDOW](WINDOW.md) retaining a fixed prefix.

In a triple interval with \(D<P^{1/2}\) use the trivial unnormalized bound \(O(P^{1/2}+a)\). All others have \(D\ll P L^A\), so the total normalized error after summation is
\[
         \ll_{A,B'} d L^{3A}\big(P^{-1/2}+a/P+L^{A-B'}\big).
\]
Take \(B'>B+4A+1\). This proves (4).

The estimate does not assert that \(\mathcal E\) captures the component at a scale comparable to its minimum. A path whose initial product stays bounded away from zero can fail to cross even a fixed threshold.
