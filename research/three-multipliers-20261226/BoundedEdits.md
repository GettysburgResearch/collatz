# A bounded additive change already suffices for undecidability

**Proposed strengthening of the unbounded-time result in [SparseMerger](SparseMerger.md).** The idea is to give each input its own sequence of reference magnitudes. The one-step selector then needs no stored tape. At a sufficiently large magnitude it can check a short simulation of the machine by testing all short transcripts in parallel.

## Statement

Write $T(2z)=z$ and $T(2z+1)=3z+2$. There is a fixed map on the positive integers of the form
$$
       W(2z)=z,\qquad
       W(2z+1)=3z+2+6d(2z+1),\qquad d\in\{-3,-2,-1,0,1,2,3\},
$$
with the following properties.

* The additive error is everywhere at most **18**. There are $O(n\log(n+2))$ changed inputs below $2^n$. Changes can be made to avoid any prescribed finite initial segment.
* $W=T\circ\pi$ for an involution $\pi$ fixing all evens. All immediate predecessor counts and types agree with those of $T$. Both $W$ and its odd inverse branch admit uniform $\mathrm{TC}^0$ circuits.
* Reaching 1 and having a finite forward orbit are both halting-complete. On the reduction inputs, nonhalting gives an orbit tending to infinity.

A second variant in §6 keeps the sparsity bound and exact initial odd-run lengths and agrees with $T$ modulo $3\cdot2^K$ for any prescribed fixed $K$. Its additive bound is a constant depending on $K$.

These results concern one fixed rule on integers with a selector of unbounded digit range. They do not establish undecidability for fixed residue selectors or for ordinary Collatz. Only the unbounded-time claims are made here. The reduction can require enormous launch lengths.

## 1. Near powers at widely separated dates

Use the integers in [SparseMerger §5, (11)–(12)](SparseMerger.md), rescaled as follows. For every sufficiently large positive integer $R$ and either fixed multiplier $d_0=1$ or $1218$, we can compute positive multiples $Q_R,H_R$ of $d_0$ with
$$
  2^{64R}\le Q_R,H_R\le 2^{1280R},\qquad
  |\phi_R|\le 2^{-5R},\qquad
  \phi_R=Q_R\log 3-H_R\log 2 .
$$
Use the same integral formula with $d_0$ in place of $\Delta$. The computation takes uniform threshold circuits on a bit budget polynomial in $R$. We will use the logarithm and exponential approximations from [§7 there](SparseMerger.md) as well. The logarithms here are natural when no subscript is shown.

First take $G=3/2,\ g=3/4$. Write $\lambda=\log_2 G$ and $\gamma=-\log_2 g$. Here the word giving growth is a single odd step, the word giving contraction an odd step followed by an even one. Use $d_0=1$.

For each sufficiently large input code $b$ let $B=2b$. Codes are positive integers obtained by prepending a one and, if needed, a fixed prefix to a binary universal-machine input. Only syntactically valid codes are used. Choose the following sequence once, independently of the input.
$$
    v_1=2,\qquad v_{m+1}=2^{C v_m},\qquad R_m=2v_m ,
$$
where $C=10^4$ suffices here. Keep sufficiently large indices only. Assign exponent $R_m$ to input code $b=v_2(m)$, where $v_2(m)$ in this expression denotes the exponent of two dividing $m$. Each code has infinitely many assigned exponents. Discard assignments not satisfying $R_m>2B$ or the sufficiently large lower bounds below. For $R=R_m$ assigned to $B$, set
$$
         a_R=2Q_R-H_R-B+R,\qquad s_R=H_R+B-R-Q_R .            \tag{1}
$$
These are positive integers with $a_R\sim\gamma Q_R,\ s_R\sim\lambda Q_R$. We have
$$
               2^B G^{a_R} g^{s_R}=2^R e^{\phi_R}.            \tag{2}
$$
In particular $(2^R e^{\phi_R})$ differs from $2^R$ by less than $1/8$ for large $R$. The intervals of magnitudes
$$
                    [\,2^R,\ 2^R e^{\phi_R} g^{-s_R}\,]       \tag{3}
$$
for distinct assigned $R$ are disjoint by very large factors. Indeed the binary logarithm of the upper endpoint is $R+\gamma s_R+O(1)<2^{1300R}$, while $R_{m+1}>2^{1300R_m}$ with ample room. This separation is the purpose of the fast sequence.

## 2. States and transitions

For every input code and integer $t\ge 2^B$ take the computation center
$$
                             A(B,t)=2^B G^t .
$$
When $t=a_R$ for one of its assigned exponents, ask whether the machine on this input halts within $\lfloor\log_2 t\rfloor$ steps. If it does, designate this a switch. Only the state at $t=a_R$ changes type. Larger $t$ on the same computation track are still defined even if the intended trajectory would already have left it.

Take the following starts, rounding to the nearest integer in a residue class and breaking ties downward.

| Type | Center | Required residue of start |
|---|---|---:|
| Ordinary computation | $A(B,t)$ | $11\bmod12$ |
| Switch | $A(B,a_R)$ | $5\bmod12$ |
| Drain, $1\le j<s_R$ | $D(R,j)=2^R e^{\phi_R}g^{-j}$ | $1\bmod12$ |

All drain states are present whether or not a switch fires. The switch center is $D(R,s_R)$ by (2). For the drain, round a fixed rational approximation with absolute error less than $1/8$ to the stated residue. Such an approximation is given by the two Taylor truncations in [SparseMerger §7](SparseMerger.md) before taking the final integer part. In every row the distance from the exact center is at most $6+1/8$.

The prescribed successor $Y$ of a start $x$ is the following.

* From ordinary computation go to the start indexed by $(B,t+1)$, which may be a switch.
* From a switch go to the drain start at $j=s_R-1$.
* From a drain start with $j>1$ go to the drain start at $j-1$. From $j=1$ go to $Y=2^R$.

### Separation of the centers

Distinct computation centers are separated by more than any fixed constant at sufficiently large sizes. For a proof it suffices to consider centers within a factor of two of one another, with binary length about $n$. Then $t,t'=O(n)$, and $B,B'\le \log_2 O(n)$ by the delayed starts. Thus $|t-t'|=O(\log n)$ as well. Their ratio $2^{B-B'}G^{t-t'}$ is a rational with numerator and denominator polynomially bounded in $n$. It equals one only if both indices agree by unique factorization. The relative separation is therefore at least an inverse polynomial in $n$, enough for absolute separation tending to infinity.

Within the combined family of switch and drain centers, (3) separates different exponents, and successive centers for a fixed exponent have ratio $1/g$. We do not need separation between an ordinary computation and a drain. They will use disjoint residues modulo four.

## 3. The swaps, including their exact size

For ordinary computation set $x^*=(2Y-1)/3$. For a switch or drain set $x^*=(4Y-1)/3$. In the first case $Y\equiv2\bmod3$, in the second $Y\equiv1\bmod3$ since $R$ is even. The divisions are exact. Moreover
$$
 \begin{array}{c|c|c}
  \text{type}& x\bmod4 & x^*\bmod4\\\hline
  \text{ordinary computation}&3&3\\
  \text{switch or drain}&1&1
 \end{array}
$$
because the first destination is odd and the other formula has numerator $-1\bmod4$.

On a computation edge the next center is $3/2$ times the old one, and on a switch or drain edge it is $3/4$ times it, up to the terminal error $<1/8$ in (2). Treating that power as a destination within $1/8$ of the ideal center, we obtain
$$
 \begin{aligned}
  |x^*-x|&\le(6+1/8)+\tfrac23(6+1/8)+\tfrac13 < 12
                  &&\text{in ordinary computation},\\
  |x^*-x|&\le(6+1/8)+\tfrac43(6+1/8)+\tfrac13 < 16
                  &&\text{on a switch or drain}.
 \end{aligned}
$$
The displacements are multiples of four. Thus the largest possible absolute displacement is 12. Within each row of the residue table, the separation result ensures that the pairs $\{x,x^*\}$ are disjoint for different starts. Between the two rows they are disjoint modulo four. A pair with $x=x^*$ requires no change. Swap all the other pairs and fix everything else.

For $W=T\circ\pi$ the odd correction is $(3/2)(\pi(x)-x)$, exactly as claimed in the statement. At an ordinary computation start $W(x)=Y$. At a switch or drain start $W(x)=2Y$, whence $W^2(x)=Y$ by exact halving. No extra marker is needed. The first row of the construction can have infinite all-odd trajectories, so this version does change initial odd-run lengths.

## 4. Halting and sparsity

Launch at the start indexed by $(B,2^B)$. If the machine halts then some future assigned date tests long enough to detect it. The orbit goes down its prescribed drain to $2^R$ and then reaches 1 by halving. The edits avoid 1 and 2 by choosing a large enough minimum input code. If the machine never halts, the orbit tracks the computation centers forever and tends to infinity. Simulating until a hit or until a repeated value semidecides each unbounded question, as required.

At length $n$ there are $O(\log(n+2))$ possible $B$ and constantly many $t$ per $B$. By (3) at most one drain interval meets the length range, with constantly many drain indices because $1/g>1$ is fixed. Partners are at bounded distance from starts. Summing over bit lengths gives $O(n\log(n+2))$ edits below $2^n$. The cutoff excluding any finite initial segment can be made independently of the simulated machine input by adding a fixed leading prefix to its code.

## 5. One-step complexity

Given an input with $n$ bits, enumerate in parallel the polynomially many candidate indices that could produce its start or partner. Computation has $t=O(n)$ and $B=O(\log(n+2))$. A drain has $R,j=O(n)$. Test the tower sequence up to $O(n)$ without any large loops as follows. A candidate chain $v_1,\ldots,v_m$ ending at a value at most $O(n)$ can be written in $O(\log n)$ bits in a length-prefixed binary encoding. The final entry has $O(\log n)$ bits and each previous bit length is at most half of the next, up to a fixed initial exception. Enumerate all such short strings in parallel, checking consecutive terms by their power-of-two form and binary lengths. To make the layout explicit, for each candidate final bit length $l$ use right-aligned fields with capacities $l,\lceil l/2\rceil,\lceil l/4\rceil,\ldots$ in reverse chronological order and a fixed allowance of extra bits per field. Guess the number of fields as well. The capacities sum to $O(l)$, and all consecutive tests are simultaneous. The assignment from $m$ follows from counting its low zero digits. The arithmetic in (1) and (2) is that of [SparseMerger §§5 and 7](SparseMerger.md). For checking a possible switch at date $t$ one need only test $R\le t$, since $a_R>R$. Likewise the next computation center can be assigned its type by testing the next date.

The bounded simulation at a candidate switch has only $O(\log n)$ steps on a fixed universal single-tape machine. Guess all possible sequences of transition labels of that length in parallel. A label states the scanned symbol, control before and after, written symbol and head direction. Check transition legality and neighboring control agreement. Prefix sums of directions give all head locations. For each read, in parallel check the last previous write at the same location, or the corresponding initial symbol if no such write exists. There are only polynomially many label sequences and uniform constant-depth threshold circuits suffice for these tests. A stationary halting rule allows the same length to be used in every test.

All indices and field lengths have polynomial bounds, and the remaining operations are fixed-depth arithmetic and comparisons. Compare the input to each candidate pair and perform the unique swap if present. Odd inversion uses $\pi((2y-1)/3)$ on the ordinary odd image. This proves the one-step assertion without assuming the ability to decide an unbounded computation inside the selector.

## 6. Preserving any fixed precision and exact initial odd-run lengths

Here is a separate variant. Use the constants $G,g,k_C,k,q_C,q,\Delta,a_0,E$ of [SparseMerger §§1 and 4](SparseMerger.md) and take $d_0=\Delta$ in the approximation formula. Let $\Lambda=E\Delta$, $B=a_0+\Lambda b$, $R_m=a_0+\Lambda v_m$ with the tower constant $C=10000\Lambda$. Keep the same assignment of $m$ to inputs, delayed start at $t=2^B$, and large parameter cutoffs. Equations (13) and (14) of [SparseMerger §6](SparseMerger.md) replace (1) and (2) above. Thus
$$
             2^B G^{a_R}g^{s_R}=2^R e^{\phi_R}.
$$
The intervals (3) are still disjoint because $R_{m+1}>2^{1300 R_m}$ at large sizes. The use of the approximation formula and the slowly simulated input tests are unchanged.

Now all $(B,t)$ are computation starts of type $C$. At $t+1=a_R$, if the input halts within $\lfloor\log_2 a_R\rfloor$ simulated steps, the successor is a drain start of type 0 at $j=s_R$ instead of the computation start at $t+1$. Use only the word $w_0$ for all drains. The drain ends at the prescribed power as before. The separation arguments apply within each type. For computation the ratio of nearby centers still has polynomial numerator and denominator, as $G=3^{132}/2^{145}$ is fixed.

Apply [SparseMerger §2](SparseMerger.md) with a **fixed** lookahead length $L>\max(K,2k_C)$, zero extra data bits in (4), and nearest inward rounding there. The encoding is injective without payload. Within each type this follows from center separation, since the rounding modulus is fixed. Across types the first parity words are distinct. The same marker argument separates partners from starts, and the same interior checks give uninterrupted iteration. For a prescribed stream in a lookahead window it suffices to test constantly many switch dates by §5 above. In computing the rule simply enumerate candidates as in §5 rather than reading a payload.

The distance from each center is now bounded by a fixed constant. Hence (5) in the companion gives an additive constant $C_K$ for $|W-T|$ over every positive integer. The support bound, halting claims and predecessor counts are unchanged. This variant also has $W\equiv T\bmod 3\cdot2^K$ and exact initial odd-run lengths. It can satisfy an arbitrarily small global relative bound by increasing the minimum size.

## 7. Scope

These constructions use only finitely many additive corrections, but deciding where they apply is a global test. The first version, for example, can be written as one halving branch and seven rational affine odd formulas with slopes $3/2$. The set selecting the formulas is not periodic on a fixed modulus. Exact all-depth parity coding would also forbid these nonzero sparse changes by [SparseMerger §10](SparseMerger.md). The proof is proposed for independent review. It is not a Lean verification.


## 8. Exact finite pilot

Run `python3 -B check_bounded_edits.py`. The pilot takes $B=4,\ R=10,\ Q=665,\ H=1054$, giving $a=282,\ s=383$. Exact integer comparisons check the needed terminal approximation $|2^{10}3^{665}/2^{1054}-2^{10}|<1/8$. Four computation tracks include a computation and drain with identical ideal centers, separated by their residues. The replay checks 2,690 edges, all seven correction values, the involution, and a first visit to 1 at 1,042 steps. This deliberately finite test uses an explicit switch with exact rational centers in place of the tower and universal-machine tests. It is independent evidence for the rounding and swap mechanism.
