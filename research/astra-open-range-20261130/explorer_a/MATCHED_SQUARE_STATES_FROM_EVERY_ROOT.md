# Many distinct matched-clock square endpoints from every ordinary unit root

**Proposed source-qualified written theorem.** Take a sufficiently large odd positive \(m\) prime to three. Set \(q=\lceil40\log m\rceil\), \(r=(3/4)^q\). There are an integer \(\Delta\), a nonnegative integer \(b\), and absolute constants \(c,C,D>0\) such that
\[
 |\Delta|\le C\sqrt{q\log q},\qquad b\le q^D,\qquad
 \#\{T^{4q}(u^2):u\in\mathcal U_m\}
       \ge c\, m3^\Delta/q^{D+2},                                            \tag{1}
\]
where the following properties all hold on \(\mathcal U_m\):
\[
 \begin{split}
 &u>0\text{ odd},\quad U^q(u)=m,\qquad S_q(u)=2q,\qquad
 E=m-r u\in[0,F],\\
 &Q_{4q}(u^2)=2q+\Delta,\qquad
 b\le T^{4q}(u^2)-3^\Delta(m-E)^2<b+1 .
 \end{split}                                                           \tag{2}
\]
Here \(U\) is the odd Collatz map, \(S_q\) its total halving exponent, \(T\) the one-halving shortcut and \(Q\) its odd count. The numerical value of \(F\) is the absolute bounded-offset constant of the source below. In particular these are distinct physical positive integers in
\[
       [3^\Delta(m-F)^2+b,\;3^\Delta m^2+b+1],                         \tag{3}
\]
an interval of length \(O(m3^\Delta)\). They occupy at least an inverse fixed power of \(\log m\) of this interval. The signed \(\Delta\) and carry bin can depend on the root. No claim specifies the grade difference beforehand.

## The true inverse population is a local thinning by only a square root

The [bounded-real, fixed-total, physical atom floor, PR215 (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) gives at least \(c r^{-1}/\sqrt q\) distinct odd unit ancestors \(u\) satisfying the first line of (2). Use one extra ternary digit to prescribe the unit source class, and recall that every selected word has weight \(2^{-2q}\). These are physical ancestors even at periodic roots. A first visit to \(m\) at exactly this clock is unnecessary. They all lie in
\[
                    I=[(m-F)/r,m/r],\qquad N=m/r,\quad L=\log N.
\]
Increase \(F\) to at least one. The interval has length \(M=F/r\asymp N/m\). With this choice of \(q\),
\[
       0.079<\frac{\log m}{L}<0.081,\qquad N^{0.919}<M<N^{0.922}
                                                                         \tag{4}
\]
for all sufficiently large \(m\), with the constant \(F\) absorbed. All the following tests concern the entire contiguous interval \(I\) before restricting to the true inverse row. In particular an \(O(q^{-3})\) exceptional proportion on \(I\) discards only \(o(r^{-1}/\sqrt q)\) of its ancestors.

## Square grades and carries up to date \(4q\) on that interval

For uniform odd parameters \(u\in I\), outside a proportion \(O(q^{-3})\),
\[
 |Q_{4q}(u^2)-2q|\le C\sqrt{q\log q},\qquad
 0\le E_{4q}(u^2)\le q^D,\qquad
 E_s(u^2)=T^s(u^2)-3^{Q_s(u^2)}2^{-s}u^2.                              \tag{5}
\]
Here and below constants can be increased independent of \(m\). This is the square grid argument on a translated interval with \(\gg\log m\) bits of variation still available at the final cut. We give the local count, since a whole-octave error estimate alone would lose a factor \(m\).

Take \(s_0=\lfloor L/4\rfloor\). The odd square map has at most four odd roots per residue modulo \(2^{s_0}\); the projected sample is bounded by an absolute multiple of Haar on its native initial residues because \(M\gg 2^{s_0}\). At a later prospective cut \(s_0\le s\le4q\) and any \(k=s/2+O(\sqrt{q\log q})\) put \(\alpha=3^k/2^s\), \(Y'=\alpha N^2\). Uniformly there is \(c_0>0\) such that every preassigned test on \(\lfloor\alpha u^2\rfloor\bmod P\), \(P=2^h\), \(h\le c_0 L\), has probability equal to its Haar grid mass up to \(O(N^{-c_0'})\) for some fixed \(c_0'>0\). The onset may depend on the fixed constant in the grade window.

Indeed \(\alpha\le e^{-\nu s+O(\sqrt{q\log q})}\le N^{-0.03}\) for all large \(m\), \(\nu=\log2-(\log3)/2\). If \(Y'\ge N^{3/4}\), then \(M^2\alpha\gg Y'/m^2\ge N^{0.58}\) by (4). The real quadratic second-derivative estimate on odd parameters at frequency \(j\) gives the normalized error
\[
               O(\sqrt{j\alpha/P}+1/(M\sqrt{j\alpha/P})+1/M).
\]
Taking for example \(j\le N^{1/100}\), \(P\le N^{1/1000}\), summing the one-dimensional Erdős–Turán discrepancy over the \(P\) cells gives a negative power. If \(Y'<N^{3/4}\), the derivative \(2\alpha u\ll N^{-1/4}\) and the real image length \(W\asymp \alpha NM\gg m\exp(-O(\sqrt{q\log q}))\ge N^{0.07}\). For the last inequality use \(e^{-4q\nu}=r^2\) and \(s\le4q\). Deleting incomplete periods costs \(O(P/W)\), and the inverse Jacobian has relative variation \(O(M/N)=O(1/m)\). Counting odd integers in the \(O(1+W)\) preimage intervals adds \(O((1+W)/M)=O(1/M+\alpha N)\). This proves the count. [Quadratic and monotone comparisons on physical square fibres, §2](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md)

For completeness the cut induction here needs only a bounded number of blocks: partition \([s_0,4q]\) into integer blocks of lengths between \(c_0 L/3\) and \(c_0 L\). Their number is bounded since \(q\asymp L\). On a fair word of length \(h\), the maximal centered grade is \(O(B\sqrt{q\log q})\) with exceptional mass \(O(q^{-cB^2})\), and its final physical carry has expectation \(h/4\). The latter follows directly by the recursion \(E'=(3^d E+d)/2\) for the next independent fair bit \(d\), starting from zero. The initial fair-word bounds transfer at \(s_0\). If the accumulated old carry is \(\le q^{D_j}\), every actual next start is \(\lfloor\alpha u^2\rfloor+d\) with integer \(0\le d\le q^{D_j}+1\). Union the grid tests for all these shifts and all \(O(q)\) candidate grades. Choose \(B_j\) large enough to absorb these polynomially many tests, and use Markov's inequality to bound the new block carry by \(q^{D_j+9}\) with the same total \(O(q^{-4})\) failure. For large \(q\) the block multiplier \(3^{Q_h}/2^h\) on the grade-good event is below one, since \(h\gg L\) here and \(\sqrt{q\log q}=o(L)\). The total carry is thus \(\le q^{D_j+10}\). Only a fixed number of exponent increases occur. Adding the maximal grade tolerances proves (5). All tests were united before the physical grade and shift were selected.

## Pinning a physical grade and separating its outcomes

Remove the exceptions in (5) from the inverse row. At least \(c' r^{-1}/\sqrt q\) true ancestors remain. On each, exact substitution gives
\[
  T^{4q}(u^2)=3^{Q_{4q}(u^2)-2q}(m-E)^2+E_{4q}(u^2),\qquad E=m-r u.
\]
There are \(O(\sqrt{q\log q})\) possible grade differences and \(O(q^D)\) possible integer parts of \(E_{4q}\). One pair \((\Delta,b)\) thus retains at least \(c r^{-1}/q^{D+2}\) distinct \(u\). Along that bin the smooth part of the last display, as a function of the integer \(u\in I\), has derivative \(2\cdot3^\Delta r^2 u\asymp m3^\Delta r\). Consequently at most \(O(1+(m3^\Delta r)^{-1})\) different \(u\) produce any given terminal integer, since their physical carries lie in the same interval of length one. By (4), \(m3^\Delta r\to0\) uniformly in (5). Dividing the lower count by this multiplicity proves (1) with denominator \(q^{D+2}\); (3) follows from \(0\le E\le F\). Rounding endpoints or the carry bound changes only the absolute constants.

For a full invariant mark with \(f(z)\le f(z^2)\) everywhere, every marked unit root \(m\) has \(f=1\) at all the distinct integers counted in (1). The reverse comparison gives the corresponding propagation of its zero label. This is an actual match of a fixed inverse clock and a square clock at integer resolution. It does not give a prescribed difference \(\Delta\), an ordinary positive fraction independent of \(m\), or a choice of mark on the output independent of the input.
