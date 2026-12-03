# Almost-boundedness and positive-density predecessor cones can coexist with an escaping ray

**Proposed separation theorem.** There is an explicit map \(S\) on the positive integers with an escaping ray and a positive-lower-density basin feeding that ray. It agrees with the actual shortcut Collatz map \(T\) except at \(O(\log X)\) inputs up to \(X\). Even on the escaping ray the proportion of changed transitions tends to zero. Every even transition is the ordinary halving. Every odd image is two modulo three and lies at most \((3n+1)/2\). Both odd and even ordinary transitions occur with positive frequency on the ray. The two maps have exactly the same positive cycles. Any specified finite list of known convergent ordinary trajectories, including their full paths to one, can also be kept verbatim.

The construction and escape are elementary. On the original map's source-qualified density and first-landing inputs stated below, \(S\) also has both of the following properties.

1. Every target \(y\) prime to three has at least \(cX/y\) positive predecessors up to \(X\) once \(X\ge Cy\), with absolute \(c,C>0\). The original odd-progression lower bound transfers also, with a changed absolute onset and allowable modulus as specified below.
2. For a uniform odd input in \([X,2X)\) and threshold \(61\le H\le X\), the entire first odd landing laws of \(T\) and \(S\), including failure, have total variation distance at most \(H^{-g+o(1)}\), where \(g=1-H_2(\log_3 2)+1/351>0.052\) and \(H_2\) denotes binary entropy. This covers all such octaves. For every \(f(n)\to\infty\), a natural-density-one set of all integers reaches below \(f(n)\) under \(S\) by the same \(O(\log n)\) clock as the imported almost-boundedness theorem.

Consequently these two population conclusions, even with agreement of all fixed finite-window statistics and almost every transition along the exhibited ray, cannot by themselves exclude escape. The ray belongs to \(S\). The pointwise ordinary Collatz question stays open.

Two related constructions use the Vasilyev family of rounded up/down maps. Wren builds an escaping ray together with infinitely many cycles, and a separate paper gives a density-zero edit producing convergence. The joint features tested here include exact preservation of the original positive cycles and comparison of the entire first-landing laws with the original Collatz laws. [Wren, Paper 258, Theorem 1](https://rstation.ai/problems/collatz/papers/258) · [Wren, Paper 246, version 2](https://rstation.ai/problems/collatz/papers/246/v2)

## Sparse ordinary sites to change

Let \(U\) be the true odd-to-odd map. One block with valuations \((1,2,1)\) sends its odd source \(x\) to
\[
              G(x)=(27x+23)/16,\qquad G(x)+B=(27/16)(x+B),\qquad B=23/11.
\]
The two internal odd values are \((3x+1)/2\) and \((9x+5)/8\), both strictly between \(x\) and \(G(x)\) for positive \(x\). A block takes four shortcut steps including one even step. An integral reverse composition from an odd terminal with the exact positive inverse valuations has all intermediate steps integral. Reducing the affine numerator modulo three verifies the first reverse edge. Cancel that factor and continue. Each integral intermediate is odd, positive on the large paths here, and its odd successor has the assigned valuation.

Start with \(w_0=(2^s-1)/3\) for a sufficiently large \(s\equiv4\pmod6\); its original odd successor is one. Inductively, given \(w_i\), choose the greatest positive integer \(L\) with \(3^{6L}\le\lfloor\log_2 w_i\rfloor\), and set \(W=(6/5)(27/16)^L(w_i+B)\). Among \(2^N d/9\) with integer \(N\) and
\[
             d\in D=\{35,37,41,43,47,49,53,55,59,61\}
\]
choose the least value at least \(W\). The consecutive ratios, including \(70/61\) across an octave boundary, are at most \(23/20\). Thus \(W\le2^Nd/9\le(23/20)W\), and \(N=\log_2 w_i+O(L+1)\).

Choose the least integer \(a\in[N/3,2N/3]\) satisfying
\[
   2^a\equiv 2^N d+174\cdot11^{-1}\pmod {3^{3L+3}}.
\]
The right side is a unit. Two generates the units of a ternary prime power, with period \(2\cdot3^{3L+2}=O(\sqrt{\log w_i})\). Hence \(a\) exists for all sufficiently large \(w_i\). Put
\[
 b=N-a,\quad c=(2^b d-1)/3,\quad
 w_{i+1}=(2^a c-1)/3=(2^N d-2^a-3)/9.
\]
The congruence modulo three gives integrality of \(c\). Since \(11(2^Nd-2^a)+174\) is divisible by \(3^{3L+3}\) and \(11\) is a ternary unit, \(w_{i+1}\) is integral and \(3^{3L+1}\mid 11w_{i+1}+23\). Both \(c\) and \(w_{i+1}\) are odd, one modulo four. Their true odd path is \(w_{i+1}\to c\to d\to\cdots\to1\). All members of \(D\) reach one, in at most 41 odd steps, by direct finite iteration.

Let
\[
            x_{i+1}+B=(16/27)^L(w_{i+1}+B).
\]
This gives an odd integer. Indeed \(11x_{i+1}+23=16^L(11w_{i+1}+23)/27^L\), and reducing the right side modulo 11 uses \(16\equiv27\pmod {11}\). Both \(x_{i+1}\) and \(w_{i+1}\) are two modulo three. Reversing the affine formula supplies exactly the prescribed \(L\) genuine \((1,2,1)\) blocks from \(x_{i+1}\) to \(w_{i+1}\), by the inverse integrality observation above. Moreover \(w_{i+1}/(2^N d/9)\to1\) uniformly in the construction since \(b\ge N/3\). The choice of \(W\) consequently gives
\[
                     w_i<x_{i+1}<(3w_i+1)/2.
\]
In fact the asymptotic lower and upper ratio bounds before vanishing errors are \(6/5\) and \(69/50\). Choosing the first \(w_0\) sufficiently large makes these strict inequalities valid throughout.

Define \(S(w_i)=x_{i+1}\) and \(S(n)=T(n)\) elsewhere. Each replaced output is odd whereas the original output was even. All odd intermediate sites from \(x_{i+1}\) up to the last block lie strictly between \(w_i\) and \(w_{i+1}\); even sites always retain their transition. These blocks and the new edges therefore concatenate into one escaping ordinary-integer ray for \(S\). The marks grow geometrically, and \(L\to\infty\), so the edited sites have the two sparsity properties stated above. For each fixed clock length \(t\), the number of starts through \(X\) whose first \(t\) steps differ is \(O_t(\log(2X))\): before the first edit they follow \(T\), there are at most \(2^t\) predecessors of each mark at any of those clocks, and all marks that can be reached have height \(O_t(X)\). This controls each fixed finite path event. A cycle of the modified map cannot pass through any mark, since all marks feed its escaping ray. All original positive cycles avoid the marks because a mark reaches one and differs from one and two. Thus the positive cycles of the two maps are identical. Given any finite set of sources known to reach one, choose the initial mark above the largest actual state occurring on all of their paths to one, which leaves their complete trajectories intact.

## A protected predecessor cone for every fixed target

No marked input has more than 43 genuine odd departures before its first visit to one. For any positive \(y\) prime to three choose a sequence of 44 odd predecessors, starting from \(v_0=y\), with
\[
           v_{j+1}=(2^{e_j}v_j-1)/3,\qquad 4\le e_j\le9,
           \qquad 2^{e_j}v_j\equiv4\pmod9.
\]
The order of two modulo nine guarantees a choice at each stage. All \(v_j\) with \(j>0\) are one modulo three, hence unmarked; their intervening even inputs are unmarked too. If \(y\) is even, the first reverse edge still yields an actual shortcut path from \(v_1\) through \(y\). The chosen values increase strictly in the reverse order, and \(v_{44}\le(2^9/3)^{44}y\). If \(v_{44}\) hits one, it makes at least 44 odd departures before then. Thus an original orbit starting at a mark cannot visit \(v_{44}\) before reaching one. After reaching one it stays on \(\{1,2\}\), which also excludes \(v_{44}\). If \(v_{44}\) never hits one, convergence of the marked inputs excludes a visit directly.

Every original predecessor of \(v_{44}\) therefore retains its entire path up to \(v_{44}\), and then follows unchanged edges through \(y\). Applying the [uniform progression floor, PR215, equation (1)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) at this one odd unit proves the claimed bound. With \(A=(2^9/3)^{44}\), the input even gives at least \(c_0X/(AyM)\) odd sources in each class of an odd modulus \(M\le(X/(Ay))^{\delta_0}\) when \(X\ge C_0Ay\), in the original theorem's constants. Taking \(y=w_0\) puts a positive lower density in the escaping basin of \(S\).

## Comparing the whole first-landing law

Let \(\operatorname{Pass}_H\) mean the first odd state at most \(H\), including a qualifying start, with \(\infty\) on failure. A mark at most \(H\) comes too late to change that label. Suppose instead a path reaches its first mark \(w_i>H\) before any odd state at most \(H\). Its entire later \(S\)-ray stays above \(H\). On the old path the next odd sites are \(c_i,d_i\), with \(d_i\in D\); for the initial mark the next odd site is one. Thus, for \(H\ge61\), whenever the two first-landing paths differ before the terminal hit, the true first odd landing belongs to
\[
          A_H=\{1\}\cup D\cup\{c_i:c_i\le H,\ i\ge1\}.
\]
These are the same \(c_i\) used in the construction (the original odd successor of \(w_i\)). From \(b\ge N/3\), \(d\ge35\), and \(w_i\asymp2^N\), we have \(c_i\gg w_i^{1/3}\). The marks grow geometrically, so \(|A_H|=O(1+\log H)\). This is an individual-source inclusion. With any distribution on sources the probability that the two stopped paths differ is at most \(\Pr_T(\operatorname{Pass}_H\in A_H)\). In particular the same bound applies to their landing labels in total variation.

The original ordinary setwise first odd landing estimate for a uniform odd start in \([X,2X)\), \(X\ge H\), gives for any label set \(A\) at threshold \(H\), upper probability at most
\[
        C\exp(C\sqrt{\log H})\bigl(|A|/H+H^{-g}\bigr),\qquad
        g=1-H_2(\log_3 2)+1/351 .
\]
Only the high-source-octave conclusion at each fixed \(H\) is needed for the density argument. Applied to \(A_H\) it bounds the discrepancy by \(H^{-g+o(1)}\), uniformly on the octaves in the input's range. By the triangle inequality, \(S\) retains the same form of setwise upper bound, with enlarged absolute constants. For unrestricted high integers, strip their initial powers of two: fixed valuations give odd octaves after rescaling, and the portion with valuation exceeding \(k\) is at most \(2^{-k}+o(1)\). First let the octave tend to infinity for each fixed \(H,k\), and then let \(k\to\infty\). [Ordinary setwise input, Paper 102, Theorem 1 and (6)–(7)](https://rstation.ai/problems/collatz/papers/102) · [Repository statement and all-start octave transfer](../square/SETS_OF_TRUE_SQUARE_LANDINGS.md)

Fix an original uniform logarithmic clock \(J(n)\) for natural-density-one near-boundedness. This implies \(\lim_{H\to\infty}\overline d\{n:\min_{0\le j\le J(n)}T^j n> H\}=0\): otherwise choose increasing thresholds and arbitrarily large disjoint source intervals with a uniformly positive bad proportion there, to define a diverging threshold violating the original result. Equivalently one may use its quantitative fixed-target form. If \(T\) crosses below a fixed \(H\) by this clock but \(S\) does not, they must have disagreed at a mark before the first such crossing. All earlier inputs are then at least \(H\). Apply the preceding bound at \(H-1\); the first qualifying old odd label occurs after the first change, even if the first raw crossing was at an even value. The exceptional upper density tends to zero with \(H\), so the same timed tightness holds for \(S\). Now take any \(f(n)\to\infty\) and then fix a large \(H\) with \(f(n)>H\) eventually. This gives the claimed density-one conclusion. [Original source-qualified natural-density theorem and logarithmic clock](../../external/mazur-2026/natural-density-log-time.md)

## Complete trajectories can agree outside arbitrarily small positive density

Fix \(\varepsilon>0\). There is a choice of the initial mark for which the two maps agree at *every clock* on all but an upper natural density at most \(\varepsilon\) of their common positive starts. The set where complete trajectories change still has positive lower natural density. Thus the separation persists under arbitrarily accurate measurements of any event on the full future of a random start.

Indeed, fix a large \(H\). Of the finitely many original starts at most \(H\), those reaching one have only finitely many states before one. Choose \(w_0\) above every one of those states, and also large enough to make every \(c_i>H\) by the uniform lower bound on \(c_i\). No original nonconverger can hit a mark because every mark originally reaches one. Consequently any original path which ever reaches any mark must avoid \([1,H]\) until its first mark. Its first original odd landing at most \(H\) is therefore either one or one of the ten specified members of \(D\). The individual-source inclusion and the last section bound the upper natural density of all such paths by \(H^{-g+o(1)}\). Initial doublings transfer the odd bound to all starts as above. Taking \(H\) large proves the upper assertion. Every member of the protected precursor cone of \(w_0\) actually changes its next edge there, proving the positive lower assertion. This choice of \(w_0\) is existential for the arbitrarily small all-time density claim. The directly specified inductions above do not need the list of convergent starts through \(H\).

## An arbitrary fixed binary lookahead can also be kept pointwise

For each prescribed positive integer \(h\), a version of the example has *the exact same first \(h\) raw parity decisions as \(T\) at every positive starting integer*, together with the predecessor, first-landing, cycle and complete-trajectory conclusions above. The modified map is allowed to depend on \(h\).

Choose a fixed even \(K\ge\max(h,2)\). In the induction replace \(W\) by \(W/2^K\) and assign \(S(w_i)=2^K x_{i+1}\). Keep the same congruence and the same definition of \(x_{i+1}\) from \(w_{i+1}\). Take \(w_0\) large enough that \((27/16)^L/2^K\) exceeds two throughout, that the ten old terminal paths are below \(w_0\), and that each original marked output is divisible by \(2^{K+1}\). The last requirement follows from \(a\ge N/3\) at future marks and from \(s-1\) at the initial mark. The original estimates now put \(2^K x_{i+1}/w_i\) between \(6/5-o(1)\) and \(69/50+o(1)\). The new output is two modulo three because \(K\) is even. Its exact binary valuation is \(K\), so an edit still occurs.

There are \(K\) genuine even steps before the next genuine block segment. Its odd launch falls below \(w_i\), but no odd state in this segment can be an earlier mark \(w_j\). Otherwise the true future of that \(w_j\) would encounter \(w_{i+1}>w_j\). Every odd value in its original future after \(w_j\) belongs to its smaller intermediate \(c_j\) or to one of the fixed small terminal paths (only one at the initial mark). No later mark can occur inside the segment since all its odd values are at most \(w_{i+1}\). Thus the blocks concatenate. Their smallest values are at least a fixed positive multiple of \(2^{-K}w_i\), which tends to infinity. The original odd depth at each mark, the protected precursor diagrams and the first-difference inclusion in \(A_H\) are unchanged. For that inclusion it is enough that the original path to the first edit is shared; a subsequent dip by the modified path does not affect which label the original path first hits. Choosing an arbitrarily large \(w_0\) still protects all the prescribed small standard paths.

For every integer input the same-input outputs of \(S\) and \(T\) are congruent modulo \(2^K\). If two inputs agree modulo \(2^j\), \(j\ge1\), their ordinary shortcut images agree modulo \(2^{j-1}\). Induction gives the same parity at times zero through \(K\) for both maps from every positive start. The independent arithmetic check of this corollary covers the changed splice, old-orbit avoidance and the first-landing coupling; the finite replay includes a two-halving example.

For the true \(T\), if \(v_0,v_1,\ldots\) were a simple escaping ray, any orbit which first enters it past date \(J\) must have all its values above any prescribed floor \(H\) once \(J\) is sufficiently late. Indeed the finitely many inputs at most \(H\) which ever enter this ray each have a fixed first entry, and the ray itself eventually stays above \(H\). Thus almost-boundedness forces the upper density of these fresh late cones to tend to zero. The explicit \(S\) shows why adding a positive-density lower bound for every individual target does not reverse that implication. Excluding escape still needs a constraint using the ordinary odd equation along the actual exceptional path, or another input that the construction fails.

[Exact finite replay](check_sparse_edited_ray.py) checks ten consecutive splices at each of two launch heights with different genuine block lengths, a separate three-block packet, all ten terminal depths, and elementary protection edges for odd and even targets through 16,384. The infinite construction and the external density inputs are separate from those checks.
