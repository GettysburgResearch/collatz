# Infinite matched prime and square trajectories with a physical quadratic relation between their inverse limits

**Proposed extension.** Independent review of the renewable mask, simultaneous pruning and infinite-ray conclusion is pending.

Fix \(0<\beta<1/20\) and \(C=1/\beta\). For either coordinate one may specify a fixed positive ternary-unit target \(y\). There are fixed positive odd minima \(a,b\), with the specified coordinate equal to \(m(y)\), and fixed integers \(d,e\), such that the following holds.

There is a branching family of infinite sequences of increasing primes \(p_i\), with \(\log p_{i+1}/\log p_i\to C\). Along every sequence the true minimum pair is always \((a,b)\). Consecutive primes' ordinary paths merge, and their exact squares' ordinary paths also merge, through the finite, counted calendar identities in [Two primes and both true squares](TWO_PRIMES_AND_BOTH_TRUE_SQUARES.md). Shared downstream states form true inverse rays from \(a,b\) after compressing their ordinary even steps. The prime itself, or its square, can be a short incoming branch to its respective ray. The two infinite real limits in the *absolute* endpoint normalization satisfy
\[
       B_b=2^d3^e B_a^2,\qquad
       \dim_{\mathrm H}\{B_a\}\ \ge\ {C-2\over 2(C-1)} .                \tag{1}
\]
Here \(B_a\) is the limit of \(3^G2^{-S}x\) on incoming states \(x\) at total grade \(G\) and raw time \(S\) to \(a\); similarly at \(b\). The same set of branches and the same two integers give (1). All the asserted minima, clocks, prime sampling and limit pairs use the actual positive integer graph. The unselected coordinate's fixed minimum may depend on the seed. The result does not establish that \(a=b=1\).

Prior work constructs half-dimensional inverse rays passing through prime squares at a single specified root. Independent terminal real corrections have an absolutely continuous two-copy sum, and typical independent rays satisfy projective nonalignment. Here the two inverse histories are deliberately selected together and their residuals satisfy one *exact quadratic identity*, realized by the same sequence of actual primes and squares. [Prior single-root prime-square rays](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/INVERSE_RAYS_THROUGH_PRIME_SQUARES.md) · [Independent correction laws](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md)

## A paired mask that also leaves the two native grades centered

Use an odd binary Haar input \(v\) and the mask from [the paired fusion proof](TWO_PRIMES_AND_BOTH_TRUE_SQUARES.md#native-mask-for-a-root-and-its-square-on-the-same-odd-binary-input). At scale \(X\) allow the entire rectangle of width \(A\sqrt{\log X}\) in exponent and \(\exp(A\sqrt{\log X})\) in shift. Write \(h=\lfloor\eta\log_2 X\rfloor\) for the first fusion time, \(2h+1\) for the second, and \(B=3h+1\). For every fixed \(A,\eta>0\) in the permitted range there is a set \(\mathcal R_X\) of odd classes modulo \(2^B\), of density at least a fixed \(\delta_{A,\eta}>0\), passing both fusions and satisfying
\[
 \left|Q_B(v)-B/2\right|,\quad
 \left|Q_{B+1}(v^2)-(B+1)/2\right|\le \sqrt{\log X}/100,
 \qquad E_B(v),\ E_{B+1}(v^2)\le(\log X)^4.                         \tag{2}
\]
The prescribed small centered-grade radius in (2) is independent of \(A\); its probability may depend on \(A\). The two fusion dates stay \(h,2h+1\).

With the first \(k\) bits of the odd input as filtration, the aligned centered grades at ticks \(k,k+1\) respectively have bounded martingale increments, each with conditional variance \(1/4\). Their time-averaged cross-variation tends to zero almost surely by the actual root-square binary pair-word theorem and its bracket argument. Hence on the final block from \(2h+1\) to \(3h+1\), its terminal conditional-variance sums divided by \(h\) converge in probability to \(I_2/4\). This conclusion also holds under any sequence of moving restrictions measurable before that block whose probabilities have a positive lower bound, by domination of the conditional laws. The increments remain martingale increments under the restricted law throughout this last block. Their boundedness supplies Lindeberg, so the ordinary vector martingale CLT there gives two independent centered normal increments after division by \(\sqrt h\). This is the same martingale theorem as in the native binary comparison; here the predictable event occurs *before* the new increments. [Polynomial diagonal, common filtration and bracket calculation](https://github.com/GettysburgResearch/collatz/blob/def68702/research/astra-open-range-20261130/explorer_b/POLYNOMIAL_DIAGONAL.md)

The prior paired mask has positive lower mass. By the ordinary maximal binomial bounds on the two marginal tapes, discard only half of it to put both centered starting grades inside \(D\sqrt{\log X}\) of zero for a fixed \(D\). Partition this square into a bounded number of boxes of side \(\sqrt{\log X}/400\), and retain a box of positive lower mass together with the mask. Under this restriction the final increment has positive probability bounded below of bringing both grades into (2). This follows from the CLT even for the varying box: take a convergent subsequence of normalized centers in a compact set and a strictly interior open rectangle of increments. Finally the unrestricted mean intercept at tick \(k\) on a fair tape is \(k/4\). Odd inputs and odd squares give bounded marginal Haar domination, so the loss at the two intercept checks is \(o(1)\). All tests in (2) are decided by the first \(B\) bits of an odd input. This proves the renewable mask assertion.

## Locality and restriction of the lifting lemma

Choose \(\eta\) a sufficiently small fixed positive constant throughout. Consider a lower scale \(V\), an upper scale \(P\) with \(L=\log P\), \(\log V\sim\beta L\), and \(t,j_*\) satisfying
\[
        A=3^{j_*}2^{-t}=V/P,\quad t\asymp_\beta L,
        \qquad j_*=t/2-R\sqrt L+O_R(1).                                \tag{3}
\]
The previous proof depends only on these comparisons and the corresponding linear and quadratic terminal exponents. Its phase and grade estimates remain valid with the bounded rounding error in (3).

First restrict the prime sites \(v\) to **any** interval \(J\subset[V,3V/2]\) of length at least \(V^{.8}\) and one eligible odd site class modulo \(2^{B_v}\le V^{.01}\). Second restrict the corresponding prime lifts \(p\in I_v\) to **any** single odd class modulo \(2^{B_p}\le P^{\eta_1}\) whose grades and intercepts satisfy (2) at the upper scale. Here \(\eta_1>0\) is absolute and may, for example, be taken smaller than \(\nu/100\); decrease \(\eta\) so \(3\eta<\eta_1/2\). The prime-pair normalization is now
\[
       { |J|\over 2^{B_v}\log V}\,
       {M\over 2^{B_p}\log P},\qquad M={P\over4V^2}.
\]
The total population is comparable to this number with absolute lower constant by the powerful-modulus short-interval prime theorem at both levels; both lengths after division by their moduli exceed the respective \(7/12\) powers with a fixed margin. All but any prescribed small fraction of this normalization meet the cut and rectangle conditions, uniformly over these choices, with a fixed \(R\) independent of the size or nature of a future mask producing the eligible upper classes.

For precision on these restrictions: the site rotation sum now has \(W\asymp |J|/2^{B_v}\ge V^{.79}\) cofactor length. The geometric estimate and the full cell and Selberg losses in the sparse-grid proof still save a fixed power wherever one was required. Its upper prime count on every fine bin of \(I_v\) is now taken inside the specified \(p\) class. The bin has real length \(\gg\min(M,2^s3^{-g})\ge P^{\nu/5-o(1)}\) at every later test, so Brun–Titchmarsh gives \(O(M/(H2^{B_p}L))\) for its \(H\)-way subdivision. The rotation itself and positive rational final shadow are unchanged.

For the square grid on each individual \(I_v\), the available ordinary cofactor interval has length \(M/2^{B_p}\). At a prospective multiplier \(\alpha=3^u2^{-s}\), the leading quadratic coefficient in that cofactor is \(\alpha2^{2B_p}\le P^{-\nu/5+2\eta_1+o(1)}\) after the first block. Its product with the square of the interval length is exactly \(M^2\alpha\), as previously. In the low regime \(Z<P^{.75}\) the counting error per small odd sieve modulus \(q\) becomes \(O(q2^{B_p}/M+q2^{B_p} Z/P)\), still saving a power. Each odd modulus gives one cofactor class. The nonnegative Selberg main term and the prime count are both on the \(M/(2^{B_p}L)\) scale. Before these grids, use the usual first block ending at \(\lfloor L/4\rfloor\). Its unread linear and adjacent square tapes after \(B_p,B_p+1\) have bounded Haar upper density separately, by Brun–Titchmarsh and the odd divided-difference permutation. The known initial grade offsets in (2) fit a fixed absolute \(O(\sqrt L)\) tolerance. Their initial intercepts are at most \(L^4\); the product of the fresh suffix multipliers has Haar expectation one, and its own mean intercept is \(O(L)\). Markov gives the polynomial reset (enlarge its exponent beyond four). The high cutoff for all earlier physical states follows by the crude halving bound on the prescribed prefix. This verifies the full restriction in both coordinates.

After fixing the tolerances for this lemma, choose \(A_0\) so that at the lower scale \(V\) its two required rectangles fit the paired mask with parameter \(A_0\); one may use the same constant throughout (3). Use the renewable mask with this \(A_0,\eta\) at every scale. The lower-label fusion is guaranteed by the mask, and the upper-label restriction is permitted by its neutral grades and polynomial intercepts. This order prevents any iterative loss of grade radius. On each lower prescribed class the total joint failures after averaging uniformly over *all* upper passing classes are at most a fixed multiple of the chosen error tolerance times the available normalization on those classes. Every individual fibre has \((1+o(1))\) its predicted prime count after summing the passing classes by Thorner–Zaman. Likewise for the site classes on \(J\). Thus, by choosing the tolerance sufficiently small, all except (say) one percent of the lower passing primes in **each such window** have at least half their upper passing fibre primes as successful children. The exact integers in (1) of the previous paper hold for all successful edges. The same bound on bad sites holds in an individual lower passing class before summation. The one percent may be replaced by any fixed small loss by selecting the earlier tolerances.

## Pruning a positive-branching infinite tree

Begin at any sufficiently large fixed scale \(P_0\). For the desired target coordinate, the [per-class target lower bound](TWO_PRIMES_AND_BOTH_TRUE_SQUARES.md#assigning-one-named-target-at-the-smaller-prime) holds on *every* odd site class, with a constant \(c_y>0\) independent of the fusion tolerances. Choose the preceding loss small compared with \(c_y\) at the outset. In the interior window \([1.1P_0,1.2P_0]\), some passing, successful parent \(p_0\) has the chosen coordinate first entering \([1,y]\) at \(y\). We may also arrange \(m(p_0),m(p_0^2)\le P_0^{1/2}\) by the finite prime minimum moments and the fixed positive density of the mask. Indeed the number of all octave sites violating this cutoff is \(o(P_0/\log P_0)\). Fix this seed and put \(a=m(p_0), b=m(p_0^2)\).

Given \(P_i=V\), set
\[
  t_i=\left\lfloor{1-\beta\over\beta\nu}\log V\right\rfloor,\quad
  j_i=\left\lfloor t_i/2-R\sqrt{(\log V)/\beta}\right\rfloor,\quad
  P_{i+1}=V\,2^{t_i}3^{-j_i}.
\]
These obey (3), since \(\log P_{i+1}=C\log P_i+O_R(\sqrt{\log P_i})\). At every scale label a passing prime site good when at least half its upper passing fibre primes are successful children. The seed above was chosen good under this same rule. At a good node \(v=p_i\), its child fibre \(I_v\) has length \(P_{i+1}/(4P_i^2)\ge P_{i+1}^{.8}\), and every child is in the upper passing mask by construction. Apply the bad-site estimate for the *next* lift on this very window. At most a fixed small proportion of passing primes in it are bad on the next level, so at least a third of its passing primes are both present children and next-good sites. This conclusion requires no independence. The passing prime count in the fibre is \(\gg P_{i+1}/(P_i^2\log P_{i+1})\) by the uniform individual progression PNT and the positive mask density. Keep these children at every node. The normalized coordinate \(p_i/P_i\) increases from one level to the next by at most \(1/(4P_i^2)\); choosing \(P_0\) large keeps every fibre interior to \([P_{i+1},3P_{i+1}/2]\). The tree therefore continues indefinitely with the asserted branching lower bound. The fixed lower minima occur after each merger since all earlier states exceed \(P_i^{1/2}\); induction propagates both minima and the specified first entry on all levels.

## Physical inverse limits and dimension

Let \(h_i=\lfloor\eta\log_2 P_i\rfloor\). The ordinary states \(x_i=T^{h_i}p_i\) form a backward chain: the child arrives at \(x_i\) at its raw time \(t_i+h_i\), whereas \(h_{i+1}<t_i\) for large starting scale. In the square coordinate use \(w_i=T^{2h_i+1}(p_i^2)\), with corresponding arrival at the child's time \(2t_i+2h_i+1\). Both chains continue toward their first global minima \(a,b\). Their finite pieces do not revisit an earlier vertex before the first hit, since any such repetition would make that orbit periodic before the hit and hence repeat the minimum earlier as well. Equivalently on the segment ending at the first hit of an attained orbit minimum, no repeated state can precede that minimum. The resulting infinite inverse rays may omit even vertices to read the odd map; an infinite tail of only inverse doublings would be inconsistent with the unbounded accumulated grades \(\sum j_i\) and \(2\sum j_i\). Shared states have unbounded size by the elementary halving bound. These observations also cover periodic target minima.

For a source \(z\) reaching its attained minimum \(a\), write \(D_a(z)=3^{G_a(z)}2^{-S_a(z)}z\), where \(S_a,G_a\) refer to the first hit. The exact paired clocks give along every edge
\[
 {D_a(p_{i+1})\over D_a(p_i)}
   ={P_i p_{i+1}\over P_{i+1}p_i},
 \qquad
 {D_b(p_{i+1}^2)\over D_b(p_i^2)}
   =\left({P_i p_{i+1}\over P_{i+1}p_i}\right)^2 .                     \tag{4}
\]
Thus the limits have the relation in (1) with \(d=2S_a(p_0)-S_b(p_0^2)\) and \(e=G_b(p_0^2)-2G_a(p_0)\). They are the real limits on the true rays just constructed. In fact the ratio of \(D_a(p_i)\) to the ordinate of its shared downstream state \(x_i\) is the product of \(3u/(3u+1)\) on its first \(h_i\) odd departures counted within those ticks, and differs from one by \(O(h_i2^{h_i}/p_i)=o(1)\). The square comparison at \(2h_i+1\) ticks has even smaller error. Equation (4) expresses the first limit as \(D_a(p_0)P_0/p_0\) times the limit of \(p_i/P_i\).

The latter normalized coordinate has tail at most \(O(P_i^{-2})\) after level \(i\). Distinct siblings at level \(i\) start at spacing at least \(1/P_i\), and their entire extension sets are separated by \(\gg1/P_i\) for large \(P_0\); distinct earlier parents are farther apart. Give each retained child equal conditional mass. With \(D=(C-2)/(C-1)\), the largest level-\(i\) mass is at most \(P_i^{-D+o(1)}\). Indeed the sum of all log branching lower bounds through the level is at least \(\sum_{j=1}^i(\log P_j-2\log P_{j-1}-O(\log\log P_j))=(D-o(1))\log P_i\), using \(\log P_{j}/\log P_{j-1}\to C\). At \(P_i^{-2}\le r\le P_{i-1}^{-2}\) a length-\(r\) interval meets at most one previous parent (up to a fixed factor). For \(r\le1/P_i\) it meets boundedly many children and its mass is \(O_s(r^s)\) for every \(s<D/2\). For \(r\ge1/P_i\) its mass is bounded by
\[
       M_{i-1}\min(1,C' r P_i / N_i),
 \quad N_i\gg P_i/(P_{i-1}^2\log P_i),
\]
where \(M_{i-1}\) is the maximum previous mass. Dividing by \(r^s\) and maximizing at the crossover gives \(O(M_{i-1}(P_{i-1}^2\log P_i)^s)=O_s(1)\). The mass distribution principle proves (1). Allowing \(\beta\downarrow0\) gives dimension supremum at least one half across the resulting countable choices of anchors and dyadic–ternary constants. The constants in the counting inputs and in the subspace theorem are not numerical onset bounds.
