# Many smaller positive integers must feed any cycle of odd spread at most 3.01

Let a nontrivial positive ordinary cycle have least odd state \(s\), greatest odd state \(X\), and least odd period \(p\). If \(X\le301s/100\), then **more than \(p/16384\) distinct positive odd integers strictly below \(s\)** enter that cycle in exactly one odd-to-odd transition. They all lie in the short physical interval
\[
            (2s-1)/3\ \le y\ \le (301s/100-1)/4 .
\]
Equivalently for this construction, more than \(p/16384\) of the cycle's departures have valuation three. The conclusion counts actual positive precursors. A cycle's least odd value need not be the least integer in its full component, so this condition can hold for a nontrivial cycle.

External inputs are Bařina's verified ordinary interval, the all-height logarithm bound audited [here](../square/WOODS_ALL_HEIGHT_AUDIT.md), and the Voutier and Mann theorems in the [effective sparse recurrence argument](EFFECTIVE_RANK_RECURRENCE.md). The existing asymptotic [three-sum theorem](https://github.com/GettysburgResearch/collatz/blob/f769b0c79059cc18b0be89e880ed6ea6a279e1c0/research/astra-critical-rigidity-20261128/cycles/THREE_SUM_RANK_ORDER.md) supplies the geometry. The new ingredient keeps most columns even when genuine valuation-three edges spoil two-date restrictions.

## Small minima

The unrestricted [finite strip proof](../creative/NARROW_FINITE.md) works with \(301/100\) in place of three after recomputing its constants. All valuations remain at most three. The lower clock-error bound \(1/(7s)\) holds since \(1/((9.03s+1)\ln2)>1/(7s)\) for \(s\ge2^{71}\). In the inverse bin test the upper multiplier is \(3.010001\) because the correction factor for at most 256 steps is at most \(1/(1-256/(3s))\). The five grades around the integer part of \(j\log_2 3\) still include every allowed value. The [integer replay](check_precursors.py) counts the word families in bins of width \(1/100\) with their endpoints and the final singleton. The full block count is below \(2^{160}\), with residual bounds \(2^{9+160j/256}\). Taking \(k=\lceil\log_3(2s)\rceil\) gives \(p\le2^{11}s^{2/5}\). In the 121 small octaves the least required-denominator/count ratio is \(137528045312/6777995264>20\), at octave 75. For \(2^{192}\le s\le2^{65536}\) the same continued-fraction certificate applies because \((32768+2)2^{22}<2^{39}\). Below \(2^{71}\) use the published verification. There is consequently no cycle in this strip throughout the finite range.

## Integer triple sums on the upper tail

Now \(z=\log_2 s\ge65536\). With the notation of the [ordinary rank chart](EVERY_CYCLE_ODD_SPREAD.md), set \(v=1/8, l=\log_2p, W=\lfloor p/l^6\rfloor, \rho=A/p, \alpha=\rho-1, e=1-\alpha\). Use the actual labels ordered in the fundamental octave and all \(W+1\) rank offsets. The [effective recurrence lemma](EFFECTIVE_RANK_RECURRENCE.md) applies to this integer chart. The tags at a base of rank fraction \(f\) are all one below, and all two above, the interval
\[
 I=[a,a+\beta),\qquad a=1/8-1/7000,\quad \beta=\{-199\rho\}=316-199\rho .
\]
The folded width is \(\log_2(301/200)<0.5900\). The constants of the rank chart give \(W/p\le 1/8192\) and rank discrepancy below \(2^{-17}\). These and the checks in the replay certify the two endpoints, including wrapped offsets.

Let \(H=P(E)Z\) for a difference of two distinct triple multisets. As in the earlier three-sum theorem, a zero can first become nonzero only by winding one, with next value \(\pm1\), at \(a\le f\le a+\beta-\alpha\). Both endpoints must have variable tags, by the parity of equal-length sums on constant-tag rows. Following that winding, the next windings are two and one, and their final arrival is strictly above \(I\). The first successor has magnitude one, the second is zero or has the same sign and magnitude one, and the third is zero, using the defect bound three and divisibility by four at the final arrival. If a zero occurred anywhere on the primitive circuit, every nonzero would therefore be at one of the first two successor fractions of a birth. Both are below \(0.90\). The whole spatial interval \(0.90<r/p<0.95\) would have \(P(E)Z_r=0\). This contradicts the effective recurrence lemma. In particular all the initial integer triple sums are distinct at **every** fundamental starting rank, with repetition permitted and permutations identified.

## Counting the actual exceptional edges

Choose the horizon \(n=\lceil(z+4)/\log_2 3\rceil+1\). Suppose at most \(p/16384\) odd departures have valuation three. Choose a fundamental base rank uniformly. For each offset the next \(n\) base dates visit on average at most \(n/16384\) such departures, since translation permutes the ranks at every date. Some base consequently has at least half of its \(W+1\) columns with at most \(n/8192\) such departures. This selects one genuine orbit calendar for all the following counts.

As in the [binary cycle proof](../cycles/BINARY_ODD_SPREAD.md), retain all \(k\) dates in \(I\). Make a disjoint match for every consecutive pair whose first fraction is in \([a+e,a+\beta)\), up to date \(n-2\), and call its size \(t\). These pairs have winding two. Their ordered tag bits normally belong to \(00,10,11\). Each occurrence of \(01\) is exactly a true valuation-three departure, because the native valuation is the common winding plus the logarithmic change in the unwrapped tag. Give each retained column the list of the matched starts where it has \(01\). There are at most
\[
 \sum_{j\le n/8192}{n\choose j}\le 2^{nH_2(1/8192)}\le 2^{15n/8192}
\]
lists. Here the first inequality follows by the binomial theorem with bias \(1/8192\) and the second uses \(-(1-x)\ln(1-x)\le x\). Thus a single list retains \(M\ge (W+1)2^{-1-15n/8192}\) columns. At each of its listed pairs every retained symbol is now identical. At all other pairs every symbol belongs to the three-element alphabet. The fixed pairs may be erased. Applying the same three-sum comparison and torus collision count as in the binary proof gives the conservative bound
\[
 3\log_2 M\le \log_2 6 + r k - d t,qquad
 r=\log_2(16/5)<1.6781,\quad d=2r-\log_2(243/31)>0.3855 .
\]
Indeed coordinate sum agreement forces agreement of the total tags on all \(n\) dates and makes the initial integer difference divisible by \(2^{B_n}\), where \(B_n\ge n\rho-1\) at every initial rank. At a translated starting rank, including a partly wrapped window, its labels lie between \(L\) and \(2L\,2^{1/8192+2^{-17}}<2.01L\). The difference of initial triple sums therefore has magnitude less than \(3(2.01L-L)<8s\). This modulus exceeds \(8s\), so the initial triple sums agree and the preceding argument identifies their multisets. Assigning an erased pair the larger three-symbol collision cost preserves the inequality.

The exact circle lengths \(\{-199\rho\}\) and \(\{-198\rho\}=\beta-e\) and the sawtooth oscillation bound give \(k<0.59247n+4, t>0.17741(n-1)-4\), uniformly in the initial rank. We have \(z>l\) from the four-bit strip count and \(l>(z-1)/5.055\) from the external logarithm theorem. Combine \(W+1>p/l^6\) with the preceding inequalities. Use \(6\log_2 l\le6(16+(z-65536)/32768)\), which follows by integration of the derivative of \(\log_2 z\) for \(z\ge65536\). The [exact replay](check_precursors.py) finds the resulting lower bound on \(l\) exceeds its upper bound by more than 25 bits at \(z=65536\), with a strictly larger slope throughout the tail. This proves the claimed frequency.

For each valuation-three departure \(x\), the integer \(y=(x-1)/4\) is positive and odd. If \(w=(3x+1)/8\) is the actual next odd state, then \(3y+1=2w\). Different departures supply distinct precursors. Since \(s\le w\) and \(x\le 301s/100\), these precursors have exactly the announced bounds.


Every one of these precursors is a ternary unit and is its own forward minimum. Indeed the cyclic predecessor of \(x\ge(8s-1)/3\) can only have valuation one: a valuation of at least two would put that predecessor at least \((4x-1)/3>3.01s\). Hence \(x\equiv2\bmod3\) and \(y\equiv1\bmod3\). The later odd states are all on the cycle above \(s\). The forward predecessor cones of distinct such \(y\) are disjoint, since an orbit visiting one immediately enters the cycle and never visits another. The external positive predecessor-density theorem for each fixed odd ternary-unit target consequently supplies more than \(p/16384\) disjoint positive-lower-density subsets in that same component. The densities are target dependent. [Fixed-target density input as used in prior work](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/LINEAR_PRIME_PREDECESSORS.md)
