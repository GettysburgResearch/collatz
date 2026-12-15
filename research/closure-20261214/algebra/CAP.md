# Prescribed inverse statistics with a hard cap on every gap

**Proposed theorem, source-qualified.** The argument modifies [PR 231, GENERIC][G] at the two places that allow large exceptional gaps. Its inputs are that note and its dependencies, in particular [STATIONARY][S], [INVERSE][I] and [UNIVERSAL][U] at the same head. In the first carry construction we can reserve alternating positions, using one half to correct the emitted trits and the other half to keep enough hidden entropy. In the supplied-state construction we distribute the clock correction over a positive but arbitrarily small fraction of a block.

Fix an integer $B\ge50$. At a ternary unit $y\in\mathbb Z_3^\times$ a legal inverse gap $1\le g\le B$ takes y to $(2^g y-1)/3$, again required to be a ternary unit. At positive odd y these are genuine odd predecessors for the Collatz map. A path is read in this inverse order. Its binary word has ones at the cumulative gap totals, and the metric uses $2^{-t}$ for longest common prefix of t bits.

Let $\mu$ be any stationary law on two-sided strings on $\{1,\ldots,B\}$, with entropy rate h in natural units and mean a. Write $G^B_\mu(y)$ for the legal paths with this hard cap and with empirical frequencies of **all** gap patterns converging to their probabilities under $\mu$. For every unit y,
$$
 \boxed{\qquad h\ge\log3\quad\Longrightarrow\quad
       |G^B_\mu(y)|=2^{\aleph_0},\qquad
       \dim_H G^B_\mu(y)\ge\frac{h-\log3}{a\log2}.\qquad}           \tag{1}
$$
Equality in the dimension bound holds at almost every unit, and at every unit for ergodic $\mu$. When $h<\log3$ almost every unit has no such path, and for ergodic $\mu$ even the exceptional fibres have dimension zero. These upper results are immediate from GENERIC by inclusion since the finite alphabet gives convergence of means. The lower claim needs the modification below. A path generic for a supported law in the unrestricted sense could still contain unbounded gaps of zero frequency.

## 1. The latent actions

Take $h>\log3$ first. Fix a neighborhood testing finitely many pattern frequencies and the mean, each with positive tolerance. Use tighter tolerances as needed below. Fix $0<\epsilon<h-\log3$. As in GENERIC §1 we can choose arbitrarily large **even** r, and a list of $L>\exp(r(h-\epsilon/8))$ words of r gaps with a common total l close to $ar$ in relative terms. All are in the tighter neighborhood. Require their first two gaps and their last gap to be 6. Indeed concatenate many fixed-size words in rational proportions approximating the corresponding block distribution of $\mu$, using all orders. The entropy per gap approaches at least h. We can choose odd block length and an odd number of blocks with odd common denominator for those proportions, then add three fixed gaps to make r even. Boundary and fixed-gap errors on the finite tests can be made arbitrarily small. Equivalently one may pad by one further fixed gap to attain even r.

Let $Q=3^r$, and for each action of total l put $M=2^l$. With the r ones at positions $s_i$ numbered from 1, let
$$
                         d=\sum_{i=1}^r3^{i-1}2^{l-s_i}.
$$
In either action use the uniform distribution on its latent list. For fixed r,l distinct words give distinct d modulo M, by the first difference in increasing order of the powers of two. We allow a final edit changing $s_r=l$ to $l-h(e)$ with
$$
        e\in\{0,1,5\},\qquad h(0)=0,\quad h(1)=2,\quad h(5)=4 .
$$
This adds $Qe$ to d. Here $h(e)$ denotes an edit length, separate from the entropy rate. It is chosen at the next block. On the normal list also allow a current edit moving $s_1=6$ to 7. Its addition $\Delta=-2^{l-7}$ is a unit modulo Q. These changes respect the cap even when the previous final edit adds four positions to the first gap.

For the slow action take $D\in\{20,21\}$ with $l_s=Dr$ more than four away from the normal total. Use $M_s=2^{l_s}$ and the positions
$$
                   s_i=D i-j_i,\qquad 0\le j_i\le17 .
$$
The final $j_r$ and all odd $j_i$ (indices i odd) are initially zero. At the even indices $2,4,\ldots,r-2$ choose the $j_i$ independently and uniformly among all 18 possibilities. This gives $18^{r/2-1}>Q$ latent words for large even r. All gaps before or after the edits below are at least one and at most 38. The first gap including an incoming edit is at most 25.

The current edit of a slow block changes the **odd-indexed** positions only. It can add a known integer $\Delta$ to d, independent of the latent $j_i$ at even indices. At any original emitted residue z modulo Q we can arrange
$$
                    z + M_s e_{\rm prev}+\Delta \equiv t\pmod Q   \tag{2}
$$
for an arbitrary desired residue t. Here $e_{\rm prev}$ is the deferred edit at the preceding block.

* Put $a_1=2^{l_s-D}$. Choose $e_{\rm prev}$ so $t-z+a_1-M_s e_{\rm prev}$ is a unit modulo three. Set $j_1$ in $0,\ldots,17$ so $a_1 2^{j_1}$ matches that unit modulo 27, using the order of two there.
* For $i=3,5,\ldots,r-1$ choose $j_i=2b$, $0\le b\le8$. The added amount
$$
                  3^i\,2^{l_s-D i}\,(4^b-1)/3
$$
can specify the next two trits, at indices $i,i+1$ starting from index zero. Indeed $(4^b-1)/3\bmod9$ runs through all nine classes. At the last marker use just the required trit. The edits preserve all previously matched digits.

The final edit at r remains free. At the initial block we will have $z\equiv a_1\bmod3$ and require t a unit. In that case (2) works with $e_{\rm prev}=0$.

## 2. Exact Haar units and many paths

Use [STATIONARY (1)–(2)][S] with the two latent sets above, starting at $X_0=0$ and its point-mass law. Thus at block i, M and d for its action give the emission $z_i=(M_i X_i+d_i)\bmod Q$ and the hidden update $X_{i+1}=(M_i X_i+d_i-z_i)/Q$. Take the **first** block slow, then use the Feller rule of [INVERSE §2][I] on the posterior of $X_i$ given actions and emissions. The normal action is used only when every predicted residue probability differs from $1/Q$ by at most $1/(8Q^2)$. The fraction of slow blocks tends to zero almost surely. Starting from the posterior after the first block changes nothing in the empirical argument, which uses uniqueness of the stationary filter law and compactness. The latent sets meet both hypotheses of STATIONARY (1).

At the initial block choose t uniformly on the unit residues and use (2) with no preceding edit. Later choose t uniformly on **all** residues in a slow block. In a normal block take $e_{\rm prev}=0$. The two current options $0,-2^{l-7}$ suffice to make $z_i+\Delta_i$ uniform given the observed past and the current action. Indeed, on the cyclic order with step $-2^{l-7}$, send a mass $v_z$ to the next point with $v_z-v_{\rm previous}=p_z-1/Q$, where the $p_z$ are the predictive probabilities. Starting one flow at $1/(2Q)$ keeps all flows between zero and $p_z$ by the normal action bound. All choices depend on original emissions and fresh randomization alone, without revealing latent positions or carries.

For $P_i=\prod_{0\le j\le i} M_j$, the trit series of the resulting word satisfies
$$
   Y=\sum_{i\ge0}\frac{Q^i}{P_i}(d_i+\Delta_i+Q e_i)
    =\sum_{i\ge0}\frac{Q^i}{P_i}(z_i+\Delta_i+M_i e_{i-1}),
          \qquad e_{-1}=0 .
$$
The equality telescopes the hidden update. Each next base-Q digit in the second series is a known translate of a uniform digit multiplied by a known unit. At the first digit the translate is zero and the digit is uniform among units. Thus **Y has exactly Haar probability on the units**, without using an unbounded shift of the first gap to enlarge a positive-measure set. Its trit expansion by the gap formula gives an infinite legal path since every tail is a unit.

Almost surely the realized path eventually passes the finite tests with room to spare. The normal words have the desired frequencies, only a bounded number of their gaps change per block, and slow blocks have vanishing frequency. In a prefix of m whole blocks the physical word determines the action sequence and all normal latent words. Indeed the position of each successive r-th one determines the block duration and the edit length since the two durations differ by more than four. One can undo the first normal edit because its initial gap was fixed, and the previous edit length is known. Thus on prefixes with at most $\delta m$ slow blocks, each particular output word has probability at most $L^{-(1-\delta)m}$. This uses the independent uniform choice at each normal draw conditionally on all earlier variables and the current action. It allows arbitrarily many slow choices hidden from the output.

Take $\delta$ sufficiently small. At $n=mr$, fewer than $\exp(n(h-\log3-\epsilon/2))$ successful n-gap paths ending at a unit in any given trit class of depth $n+1$ cost probability at most that number times $L^{-(1-\delta)m}$ on these prefixes. Summing over at most $3^{n+1}$ classes gives an exponentially small bound. Borel–Cantelli and the eventual slow fraction prove that for almost every y the count exceeds this threshold at all large multiples of r. For lengths in between, extend by gaps at most six keeping units. This preserves distinctness and proves the count with exponent $h-\log3-\epsilon$ for all large lengths after allowing the original tolerances.

## 3. Exact totals under a cap at supplied sources

We now implement the uniform-source transfer of [UNIVERSAL §§1–5][U] and GENERIC §3. The transfer uses base words of r gaps with a prescribed total, last gap at least five, and deferred edits from the same set $\{0,1,5\}$. We must also leave room for the **first** gap to increase by up to four. Here r is a new large block length.

A padding fact suffices. Given a unit v, any $d\ge2$ and prescribed integer cost R with $15\le R/d\le18$, there is a base word of d gaps legal at v with total R, last gap at least five and all gaps at most 42. Its last state need only be integral. Write $a'=R/d$. Through the first $d-2$ gaps keep the discrepancy from $a'$ times the length within six in absolute value. If the discrepancy is nonnegative choose a unit-preserving gap in $[\lfloor a'\rfloor-5,\lfloor a'\rfloor]$, otherwise in $[\lceil a'\rceil,\lceil a'\rceil+5]$. Any six consecutive positive gaps contain such a choice by reduction modulo nine. The remaining total lies in $[24,42]$. Split it as in UNIVERSAL §4 by choosing the next gap $1\le g\le6$ with the parity required for legality and making its unit successor have the residue required for the last gap. The three possible g give all three successor residues modulo three. Thus the last gap is at least 18.

For a normal block first choose from a unit y a unit-preserving gap $g\le6$ by a fixed rule modulo nine. The new unit has a law absolutely continuous with respect to Haar for Haar y, by the finitely many affine branches. Put $d=\lceil\eta r\rceil$, $p=r-d-1$ for small fixed $\eta>0$. Use §2 on this new unit with p gaps, requiring mean error below $\eta/4$ and tighter pattern and exponent errors. The fraction of y for which that list is unavailable tends to zero. The test uses at most r trits. Complete each word to total
$$
                        l=\lceil a p+16d\rceil
$$
using d padding gaps. Indeed $l-g$ minus the p-gap cost divided by d, with the entire difference in the numerator, lies between 15 and 18 for large r. For the slow option use padding alone with total $16r$ or $17r$, choosing the duration farther than four away from l. This works at every unit. All the incoming and outgoing deferred edits now fit the cap.

More explicitly, given the auxiliary state Y of UNIVERSAL (3), choose uniformly between the two e with $Y-e$ a unit. If both units have normal lists, choose uniformly within the corresponding list, otherwise use a fixed compatible slow word at each of the two choices. The proportion of slow states in Haar measure tends to zero by translation invariance. There are at least two positive choices everywhere. The exact separation and uniform empirical laws (UNIVERSAL §§2–3, §5) apply to these finite lists with the prescribed durations. The first edit is supplied by a preliminary slow block at the given unit. This supplies arbitrarily large lengths N where every unit has at least
$$
                     \exp(N(h-\log3-\epsilon))
$$
distinct unit-ending capped paths in the desired neighborhood. To spell out the losses, first require a smaller exponent error in §2, then take $\eta$ so small that replacing an $\eta+o(1)$ fraction by padding costs less than the remaining tolerances and exponent allowance. Choose r large enough that the slow proportion and boundary errors do the same. The average negative log choice probability per gap then exceeds $h-\log3-\epsilon/2$. Uniform convergence in probability for the empirical costs, frequencies and negative log probabilities gives at least half the probability on good strings with mass at most $\exp(-N(h-\log3-3\epsilon/4))$ apiece for large numbers of blocks. End at an allowed last edit, deleting only its zero to four trailing bits. Parsing as in UNIVERSAL and the known preliminary block recovers the random choices.

For $h=\log3$ mix in an arbitrarily small positive fraction of the iid uniform process on the capped alphabet, choosing the process once. This increases entropy rate by concavity and keeps the finitely many tests within tolerance. We therefore have at least two choices everywhere even at the endpoint.

## 4. Concatenation

Apply the preceding lists with tolerances and entropy errors tending to zero, exhausting all patterns. Choose their lengths $N_j$ tending to infinity and at each stage repeat the given type enough times to enter stage $j+1$ with at least $jN_{j+1}$ gaps already written. Each piece ends at a unit, allowing genuine concatenation. Boundary errors vanish, an unfinished piece is negligible and every infinite choice sequence is generic. Distinct choices give distinct paths. Giving the choices equal conditional masses bounds the mass of a cylinder through n gaps by $\exp(-n(h-\log3-o(1)))$, since it specifies all earlier complete pieces. Bit lengths through n gaps are $an+o(n)$ uniformly and each individual gap is bounded. The usual mass bound for Hausdorff dimension yields (1).

All cap constraints are imposed on every actual gap. In particular applying this to an integer y says nothing about forward escape from y. [cap.py](cap.py) checks the slow correction on finite grids, the padding rule and the finite edits.

[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/GENERIC.md
[S]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/STATIONARY.md
[I]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/INVERSE.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md

