# Randomized polynomial-time generation of the branching-program constants

**PROPOSED.** This is a uniformity supplement to [BRANCH](../BRANCH.md). It assumes the mathematical estimates there, with the local exchange implemented for instance by [XOR](XOR.md). The map and the two positive-integer deadlines are those of [COMPILER](COMPILER.md). The randomness is used when constructing the reduction, before any data assignment. We also give a version in which the long physical switch descriptions are sampled independently.

## 1. Statement

Given a deterministic polynomial-size branching program on a fixed list of polynomial-size clean programs, there is a randomized algorithm of polynomial time generating the packed affine map and its clock, count and endpoint reference. Assume the input programs satisfy the clean identities on every data assignment. For any fixed $c>0$, the generated program computes the desired bit on **all** assignments simultaneously except with probability at most $n^{-c}$, for size parameter $n\ge2$. If the given bits are trajectory observations and the clean programs are absent, first use [NESTED](../NESTED.md) with its own error budget. The output map with the generated constants is still a nonuniform $\mathrm{TC}^0$ many-one reduction to either target.

This concerns the **cost of obtaining the advice**. The generator may keep polynomially many records and their polynomial-bit coefficients. It is a Monte Carlo algorithm. A particular output description need not certify that it is correct on all inputs. No claim of logarithmic-space generation of the full branching construction follows here. In particular polynomial-time generation followed by a shallow data map does not by itself prove a hardness result under uniform weak reductions.

## 2. One reference history suffices for the generator

Convert the logical program to an ordered list of $g$ adjacent switches as in BRANCH §5. Compute the local descriptions for either required orientation at each occurrence. Choose the large polynomial parameter $w$ of BRANCH to dominate their sizes and clocks, the number of slots, and the number of data bits. Increase it so that
$$
                g\le w^{1/8},\qquad w\ge n^{8(\lceil c\rceil+2)} .
$$
Fixed multiplicative slack and a fixed minimum for $w$ are harmless. Use $L,N,U,R,A,D,B,P,H$ of BRANCH without changing their powers. In particular
$$
 R=U^2,\quad A=U^8,\quad D=U^{11},\quad B=U^{12},
 \quad P=\lfloor U^{16}/w^2\rfloor,\quad H=\lceil U^8/w^{5/2}\rceil .
$$
One can make $w$ an even perfect square for rounding convenience.

During a switch simulate every slot for the single canonical assignment $z_0$ of all raw bits zero. For a computed switch the two selected outgoing records are identical in ordered positions for every assignment, by the exchange identity. Their labels may of course be interchanged. Use just these records to bias the widening blocks. During the subsequent fair segment of length $B+P$ continue simulating only $z_0$. Then perform restoration on this reference list. If a required bound on this list fails, the algorithm can output a fixed dummy description. It performs **no enumeration or test of the other data histories**.

For the justification, condition on any successful past up to this switch. The tilted law for widening depends only on the two selected records, hence is exactly the same law used to prove the simultaneous estimates in BRANCH. The widening failure probability there is at most a polynomial times $\exp(-\Omega(w^2)+O(w))$ by the displayed Azuma bounds. For each successfully widened prefix the common fair segment fails to give the required mergers in some unselected slot with probability
$$
 O\big(w(1+H)/\sqrt P\big)+w\,2^{w+1}\exp(-\Omega(H^2/B))=O(w^{-1/2}).
$$
The other fair-segment exceptions cost at most a polynomial times $\exp(-\Omega(w^2)+O(w))$ for the count bounds, and $O(w/(B+P))$ for the canonical additive bounds by Markov. On their joint good event all actual outgoing records for all assignments coincide with the simulated records in their respective slots. Thus every later prescription computed from the reference list is valid simultaneously. The induction loses at most $O(gw^{-1/2})=O(w^{-3/8})$ before accounting for the finite samplers. The stronger choice of $w$ relative to $g$ ensures that summation over switches is legitimate.

## 3. The finite samplers

### Tracking

For a tracking block with nonzero error vector $v$, try independent fair $L$-bit words until the realized position increment $\Delta$ satisfies
$$ v\cdot\Delta\le-\|v\|_2,\qquad |\Delta_i|\le L/10\quad\text{for all }i. $$
For $v=0$ the first inequality is automatic. The quantitative probability assertion of [PR 248, STEERING][S] lower bounds the success probability by $1/(2000w)$ for all sufficiently large $w$, using $\sqrt L/16\ge1$ and $3\sqrt{L\log w}\le L/10$. Check rational inequalities exactly, testing the sign before squaring. Interpolate targets with a rational mesh, for example using $\lceil4\|\text{change}\|_2\rceil$ equal steps when the change is nonzero. The records are explicitly known at this stage. The hypotheses on separations are invariant under successful blocks by [PR 248, PHYSICAL §§2–3,7][P]. A cap of $w^4$ trials gives probability at most $\exp(-\Omega(w^3))$ of exceeding it per block. All exact two-record normalizations and the small tables have ordinary polynomial-time algorithms.

### Widening

The density $f_{\rm tilt}$ of BRANCH §2 lies between zero and two and has mean one under the fair word law. In the ideal sampler propose an independent fair $L$-bit word and accept it with probability $f_{\rm tilt}/2$. This has unconditional success probability $1/2$ at each trial, with the desired conditional law on acceptance. Use a cap of $w^2$ trials per block. The chance of a cap failure is at most $2^{-w^2}$.

To implement the acceptance decision with ordinary random bits, compute its probability to absolute error at most $2^{-w-2}$, clip to $[0,1]$ and round to a multiple of $2^{-w-2}$. A uniform integer of $w+2$ bits suffices for the resulting comparison. The computation is polynomial time. Indeed, for each date $r=s+t$ the selected count and intercept at $s$ are obtained by direct simulation using the proposed prefix. On $\mathbb Z/N$, $N=2^{t+1}$ polynomial in $w$, enumerate the $N$ possible inputs to the sign function with this intercept and slope. Its projection evaluated at the proposed window $x$ is
$$
 \frac{1}{N}\sum_{h\in 3^{p_i(s)}\mathcal B}\sum_{y\bmod N}
        \xi(y)\cos(2\pi h(x-y)/N).
$$
The symmetry of the frequency set cancels the imaginary part. The frequency membership tests, modular exponentiations and sign evaluations are finite polynomial-bit arithmetic. Reduce angles modulo $2\pi$ before approximation. For example compute $\pi$ by the arctangent series using $16\arctan(1/5)-4\arctan(1/239)$ and then use the Taylor series of cosine on bounded arguments. Polynomially many terms with rational arithmetic suffice for $w+O(\log(wLN))$ bits of precision. Compute $\sqrt N$ by bisection to the same precision. Choosing a sufficiently large constant in the extra precision absorbs the polynomial number of summands and fixed scalings. One may instead use $w^2$ bits throughout for large $w$.

Couple each implemented decision to the ideal one using a common uniform real threshold. Given agreement so far the chance of a discrepancy is at most $2^{-w-1}$ per trial. This costs only a polynomial times $2^{-w}$ over the full computation. No exact sampling of an irrational probability is required.

All schedules have polynomial deterministic caps by the lengths in BRANCH. Choose fixed constants in these caps to cover all its successful paths. On an invalid reference configuration, an arithmetic consistency failure or a cap failure output a dummy. The fixed-size loops and interpolation lengths are computable by polynomial-bit arithmetic. The affine intercepts have polynomial bit length as in BRANCH §5. The joint failure bound of §§2–3 is smaller than the required budget for sufficiently large $w$. Taking a larger absolute minimum for $w$ handles the finitely many smaller sizes. This proves the generation assertion.

## 4. Optional independent generation of the physical switches

There is a way to remove dependence on earlier switch descriptions during the generation of each individual one. It costs another polynomial segment per switch. This explains how the advice can be split across switches without enumerating every possible slot history.

**Rebasing.** At a restored boundary let the ordered records be $b_i+3^{a_i}V$, with $|a_i-K/2-iD|\le U$ for the local clock $K$. Put
$$
 V=(H_{\rm next}-b_0)3^{-a_0}.
$$
Then the incoming list for the next stage is
$$
 B_i+3^{d_i} H_{\rm next},\qquad
 d_i=a_i-a_0,\qquad B_i=b_i-3^{d_i}b_0.
$$
By the canonical additive identity of PHYSICAL §2, $B_i$ is an ordinary integer and
$$
 |d_i-iD|\le2U,\qquad
 \log(2+|B_i|)=O(wD+L+\log(B+P))=O(wD).
$$
Here that identity uses the **local** history starting from the dummy grid below. In particular at slot zero the record is exactly $H_{\rm next}$.

**Generate one stage.** Begin with dummy records $3^{iD}H$ at grid positions $iD$ and expose a fresh common segment of $P$ fair bits by substituting $H=W+2^P H'$. This segment comes before the usual approach to the two selected slots. With probability $1-o(1)$ its centered count increments on all dummy records have absolute value at most $A/8$, and its additive contributions are at most $P^2$. The errors are at most $2w\exp(-\Omega(w^2))$ and $O(w/P)$ respectively. Their ordering and separations $\gg D$ are preserved at its end. Restore these dummy positions to the grid by the same tracking blocks, at cost $O(\sqrt w A L)=O(U^{12})$. The additive bounds remain valid. Then generate the entire usual switch including restoration with these dummy-derived records, using fresh randomness. Each stage, including this preliminary segment, is generated independently of all earlier stages conditional on the logical program and clean control descriptions.

**Why the actual inputs work.** For each next stage, condition on every earlier choice and on success so far. The preceding ordered output list after rebasing is fixed and shared by all assignments. Compare its slot $i$ to the dummy slot $i$ on the next fresh $P$ bits. Their initial count gap is at most $2U$, and the integral displacement after orienting by count is either $B_i$ or $-3^{iD-d_i}B_i$ in the case $iD\ge d_i$. Its logarithmic magnitude is $O(wD)$. The logarithmic displacement estimate of [PR 248, PAIR][Q] gives merger failure probability
$$
   O\left(\frac{1+U+\sqrt{wD}}{\sqrt P}\right)
$$
per slot. Summing over all slots and stages is negligible with the chosen scales. The argument first fixes the **one** incoming list from the preceding stage, then uses independence of the new fair bits. It does not need a single word good simultaneously for every conceivable integer $B_i$. No conditioning on success of the new stage's own tracking is used for this estimate. Its own failure probability is added separately.

When the pairs merge, the records have the same exponent and value for every residual continuation. Thus on actual inputs every operation after the preliminary segment has exactly the effect planned on the dummy grid, preserving the entering permutation of labels. The dummy initial grid also works as the actual initial grid for the first stage. This proves the induction with the same polynomial error budget.

**Composition.** Suppose stage $j$ has local launch $C_j(z)+2^{K_j}V_j$ and restored output records $b_{j,i}+3^{a_{j,i}}V_j$. For every stage except the last substitute
$$
 H_j=C_j(z)-2^{K_j}3^{-a_{j,0}}b_{j,0}
                +2^{K_j}3^{-a_{j,0}}H_{j+1}.
$$
For a transition from incoming slot $i$ to outgoing slot $l$ the actual odd count in the stage is $a_{j,l}-d_i$, by equality of exponents on the residual continuation. This telescopes from slot zero. Through the final readout the total count is the sum of the earlier $a_{j,0}$ and the common final local exponent after aligning the designated pair. The total clock is additive. The initial launch is obtained by expanding the displayed affine recursion. Its exponents, denominators and bit lengths are polynomial, and the free continuation has exactly the common count as its exponent. For a list with no switches the constant computation needs no such composition.

The factorization permits the physical descriptions to be sampled independently after fixing the local clean programs. Within each stage the tracking procedure is still adaptive and can store the full slot list. A reduction of its space or parallel time is open here.

[S]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/STEERING.md
[P]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/programs/PHYSICAL.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
