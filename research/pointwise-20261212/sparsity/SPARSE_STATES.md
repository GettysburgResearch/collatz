# Sparse states force long intervals of periodic parity

**Proposed written theorem.** This concerns the integers along a single orbit, with no upper limit on their size in terms of the observation time. We work even with negative integers and zero. All logarithms in the argument are binary. Use
\[
           T(z)=(3^{e}z+e)/2,\qquad e=z\bmod 2\in\{0,1\}.
\]
A word of length m has period p if its entries at distance p agree wherever both are present.

Fix a finite set of primes S containing 2 and 3, an integer \(k\ge1\), and a real number \(0<\theta<1\). Then some \(\delta>0\) has the following property for every sufficiently large N.

Choose **any** set \(\mathcal A\) of at most \(N^\delta\) nonzero signed integers of absolute value at most \(2^{N^\delta}\). Call a state sparse if it can be written as a sum of at most k terms
\[
                  a\prod_{p\in S}p^{j_p},
            \qquad a\in\mathcal A,\quad j_p\in\mathbb Z_{\ge0}.       \tag{1}
\]
The empty sum is allowed, and terms and representations need not be unique. The set of coefficients can be chosen after viewing the entire trajectory. It must be common to the dates being counted.

**Cover theorem.** On any segment of N successive states, all but \(O(N^{1-\delta})\) of the sparse dates are covered by disjoint intervals of the parity word, each with
\[
              \text{length } m\ge N^\delta,\qquad
              \text{some period }p\le m^\theta.                      \tag{2}
\]
The exponent in the length lower bound can be taken substantially larger than \(\delta\). There is no assertion that all dates in these intervals are sparse. They can be numerous intervals, and the theorem by itself does not prohibit a positive proportion of periodic coverage.

**Near-critical case.** Given just S and k, one can take \(\delta>0\) such that there are at most \(O(N^{1-\delta})\) sparse dates whenever
\[
         \max_{I}\left|(\log 3)\#\{\text{odd dates in }I\}-|I|\right|
                       \le 3N^\delta ,                              \tag{3}
\]
the maximum being over all subintervals of the observation segment. In particular this holds for positive states \(x_0,\ldots,x_N\) with
\[
   \max_i \log x_i-\min_i\log x_i\le N^\delta
\]
if the N departing states are distinct. Indeed the total binary log correction from the added ones is at most \(\sum_{i<N}1/x_i=O(\log N)\) by distinctness. This also works without distinctness when \(\min x_i\ge N\), by the bound one on the sum. Thus even a band of unbounded ratio can be handled. Its location may be arbitrarily high.

Some consequences of the near-critical case follow, with \(\delta\) decreased if needed.

* The number of dates at which the part of the state coprime to S is at most \(N^\delta\) is \(O(N^{1-\delta})\), by taking \(k=1\).
* The same bound holds for the number of dates covered by **any chosen list** of \(N^\delta\) such coprime parts, each with up to \(\lfloor N^\delta\rfloor\) bits. Each entry can account for arbitrarily many multiples supported on S.
* For positive states, the bound applies to representations by k signed binary blocks, each of width at most \(\delta\log N\), at unrestricted positions. The blocks may overlap. A further independent nonnegative power of three per block is permitted. Include both signs of each block in the coefficient list, reducing the exponent to absorb the factor two.

A size restriction in terms of N would materially weaken these statements. If the states were bounded by a fixed power of N and distinct, a direct count of the expressions would already suffice. The problem here includes initial states with far more than N digits.

## 1. Two consequences of the Subspace Theorem

We use [Evertse, *On sums of S-units and linear recurrences*, Compositio Math. 53 (1984), Theorems 1 and 2, pp. 227–228](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=3). Include the real place when taking a product over places. Put
\[
          s(v)=|v|\prod_{p\in S}|v|_p\quad(v\in\mathbb Z\setminus\{0\}).
\]
For a list of at most \(2k\) nonzero signed integers \(v_j\), put \(B=\sum_j\log s(v_j)\) and \(M=\max_j|v_j|\). The constants below depend only on k and S.

* If there is **no nonempty zero subsum**, then
\[
               \log M\le 2\log|\textstyle\sum v_j|+2B+O(1).          \tag{4}
\]
  Use Theorem 2 with the distinguished place set consisting only of infinity and exponent \(1/2\). The product of the individual local absolute values is \(2^B\). The one-term case is immediate.
* If the entire sum is zero and has no proper nonempty zero subsum, then
\[
        \max_{i,j}|\log|v_i|-\log|v_j||\le 2B+O(1).                  \tag{5}
\]
  Divide by the common gcd. The new product of S-free parts is no larger. When the primitive maximum is at most \(2^{2B}\) we are done. Otherwise the primitive tuple is among the finite projective exceptions of Theorem 1, with \(c=1,d=1/2\) in its rational formulation. Two opposite terms have equal magnitude, so no finiteness theorem is needed for a pair.

Signs, repetitions of terms, and primitivity **before** applying (4) or (5) are immaterial. In the rest of the proof an entry of the list can include another power of two or three beyond (1), with either sign. This never increases its S-free part.

## 2. Removing one large summand from every observation at once

Here is the main step. Let \(D\to\infty\) be an integer with \(N^\delta=o(D)\). Consider at most D successive dates with at least one sparse state. Suppose the first sparse state x has \(|x|>2^{10D}\). Keep just the interval from the first through the last sparse date. There is **one integer trajectory** on this entire interval with the same parities on all transitions between its dates, and at every sparse date its new value is a sum of at most \(k-1\) terms from (1). In using the result for a parity word we discard the last date, since we need its outgoing parity as well.

Choose for each sparse state a representation having no nonempty zero subsum, by deleting such subsums. In x a summand has absolute value at least \(|x|/k\). In the descending list of log magnitudes choose the initial cluster A beginning with the largest summand. Continue until the first successive gap larger than
\[
                            4k N^\delta+C_0 ,
\]
where \(C_0\) exceeds the constant in (5), or use the full list if there is no such gap. Then every member of A has log magnitude \(>9D\) for large N. Write U for the sum of A, which is nonzero.

For a later sparse state y at distance \(h<D\), let q be the odd count. We have the signed integer identity
\[
                         2^h y-3^q x=C,\qquad 0\le C<3^h .          \tag{6}
\]
Expand the left side into the chosen summands, retaining their individual indices. Extract minimal nonempty zero subsums until none remain. If the remainder is nonempty, (4) bounds the log of its largest absolute term by
\[
                 2D\log 3+4kN^\delta+O(1)<4D.
\]
If \(C=0\), the remainder must be empty. Thus **every** member of A, scaled by \(-3^q\), was extracted. By (5) any extracted group meeting A contains no x term from outside A. Every such group must also contain a y term since the original representation of x has no zero subsum. The union of the groups meeting A therefore supplies a nonempty sublist of the representation of y, with sum \(V_h\) satisfying
\[
                              2^h V_h=3^q U.                        \tag{7}
\]
This works with exactly the same U for all the observations. The matching sublists of their representations need not be unique.

Take the last observed distance H, allowing \(H=0\). Then \(2^H\mid U\) by (7) and coprimality. On **every** date \(0\le t\le H\) subtract
\[
                           3^{Q_t}2^{-t} U
\]
from the old state, where \(Q_t\) counts the odd steps before date t. This is integral throughout and even before H, so the new states follow the same parity steps. Equation (7) removes at least one summand at each sparse date. This proves the assertion. There is no requirement on the sign, magnitude or simplicity of the new trajectory.

## 3. From a single interval to the cover

Write \(d=|S|\) and choose
\[
  \tau=\theta/4,\qquad \lambda=\frac{\tau}{16dk},\qquad
  a_i=\lambda^i\quad(0\le i\le k).
\]
It suffices to take \(0<\delta<\tau a_k/100\). At generation i, a node is a segment of length at most \(B_i=\lfloor N^{a_i}\rfloor\) on a signed integer trajectory with the given parity word there. Its marked dates are any subset on which at most \(k-i\) terms suffice. Begin with all sparse dates. Nodes in one generation have disjoint date sets. All lengths and coefficient bounds use the **original** N.

Consider first the repeated states in a node, including those at unmarked dates. If some equal pair is at distance \(p\le B_i^\tau\), take such a pair with earliest first date. The suffix from that first date is periodic with period p by determinism. If its length m is at least \(B_i^{1/2}\), put the suffix in the cover. Then \(p\le m^{2\tau}\le m^\theta\). Otherwise discard its at most \(B_i^{1/2}\) marked dates. In either case restrict to the remaining prefix. It has no such equal pair, so each value occurs at most \(1+B_i^{1-\tau}\) times.

For \(i=k\) the only possible mark is now zero. Thus at most \(1+B_i^{1-\tau}\) further marks are discarded per node and we are done there. For \(i<k\), cut the remaining prefix into consecutive pieces of length \(D=B_{i+1}\), allowing one shorter final piece. Ignore pieces with no marks.

* If the first marked state in the piece has magnitude at most \(2^{10D}\), every subsequent marked state has magnitude at most \(2^{12D}\), since \(|T(z)|+1\le 2(|z|+1)\). Discard these marks. Over the **entire node**, the number of different values discarded this way is at most
  \[
                       O\big((N^\delta D^d)^k\big)
                                        =O(B_i^{\tau/4}).           \tag{8}
  \]
  In fact, remove vanishing subsums and apply (4) to each representation. Its terms have log size \(O(D)\), so every exponent in (1) is \(O(D)\). The zero value needs only the empty list. The stated exponent follows from \(k\delta+dk a_{i+1}<a_i\tau/4\). Including multiplicities discards at most \(O(B_i^{1-3\tau/4})\) marks.
* Otherwise use §2 on the marked dates, which may be just a subset of the allowable dates. Discard the last mark and pass the segment from the first mark up to **but excluding** the last to the next generation with the reduced representations. Its parity word agrees everywhere with the original on this segment.

The number of nodes in generation i is \(O_k(N/B_i)\). This follows by induction since each node has at most \(1+B_i/B_{i+1}\) children. Thus the last-mark losses over the transition from i to \(i+1\) are \(O_k(N/B_{i+1})\). All other losses per generation are \(O_k(N B_i^{-\tau/2})\), including the terminal generation. The total is \(O(N^{1-\delta})\). The cover intervals are disjoint by removal before subdivision, and each has length at least \(B_k^{1/2}\ge N^{a_k/3}\) eventually. This proves (2).

## 4. When the clock is nearly balanced

Put \(\gamma=\log_2 3\). By [Baker and Wüstholz on linear forms in logarithms](https://doi.org/10.1515/crll.1993.442.19), there is a fixed finite \(B\ge 1\) such that
\[
                     |r\gamma-p|\gg p^{-B}\qquad (0\le r\le p,\ p\ge1).
\]
Indeed the linear form is nonzero by unique factorization. Choose \(0<\theta<1/(2(B+1))\) and apply §3 with this parameter. In a cover interval of length m and period p, take the initial \(\lfloor m/p\rfloor\) full copies and let r count the ones in a copy. This subinterval has discrepancy
\[
       \lfloor m/p\rfloor |r\gamma-p|\gg m p^{-1-B}
                                    \ge m^{1/2}\ge N^{a_k/6}.
\]
This contradicts (3) for large N. Hence the cover has no intervals, proving the power saving.

## Scope

These results constrain the arithmetic size of a description of the **states**, even on short segments of very large states. The general theorem permits high concentrations when small periodic patterns persist. For instance the values \(3^i2^{m-i}-1\) for \(0\le i<m\) are a simple all-odd segment with two terms per date. Conversely a trajectory with many complicated states need not decrease by this argument. The constants in the use of the Subspace Theorem are ineffective.

## Lean scope

[SparseStates.lean](SparseStates.lean) proves the simultaneous removal step. The theorem `SparseStates.remove_one` takes the selected initial summands, their nonzero total, the original signed path, and the matching zero groups for each observation. The observations can include time zero by matching the selected terms to themselves there with odd count zero. The conclusion supplies one signed integer trajectory, preserves the parities through the last transition, and gives a strictly shorter sublist of summands at each mark. In particular, it uses the last match to prove divisibility **before** defining the shortened observations. The existence of suitable groups from Evertse's theorems and the multiscale count remain written arguments.
