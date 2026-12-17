# Integer restrictions when many triples are missing

**PROPOSED written theorem.** Let \(x_t\) be a primitive positive cycle for the shortcut \(T_c\) of [Triple](TRIPLE.md), with period M, H odd departures, minimum s and
\[
        W=\sum_{u_t=1}\frac{s}{x_t},\qquad
        u_t=x_t\bmod2,\qquad
        \Delta=\log_3(2^M/3^H).
\]
Thus W measures the number of visits near the minimum, with reciprocal weights, and \(W\le H\). Let \(p_1<\cdots<p_d\) be any distinct primes dividing M with \(d\ge3\). Assume **no mode of the heights has order containing the full powers in M of three of these primes**. Set \(P=\prod_{i=1}^d p_i\), \(L=M/P\).

Then \(P\mid H\). Put \(h=H/P\). For fixed positive odd c and large M there is the additional restriction
\[
 \boxed{\qquad H\ \ge\ W\ \gg_c\
          \frac{P}{p_{d-1}}\left(\frac{P}{p_d}\right)^{1/\theta},
        \qquad \theta=H_2(\log_3 2)<0.951 .\qquad}                \tag{1}
\]
Here \(H_2\) is binary entropy in bits. Constants are uniform in the number and sizes of the primes. For example, when \(p_d=M^{o(1)}\), the prime product of such a family is at most \(M^{\theta/(1+\theta)+o(1)}\). For three comparable primes of size Z, a missing triple needs \(M\gg_c Z^{2+2/\theta}\).

We also give exact tests including a bound on every inactive interval and a necessary reversal of order for each ordinary coordinate. For \(c=1\) a complete inactive interval has length **at most \(L-h-2\)**, and its number of odd departures is strictly less than \((L-h-1)\log_3 2\). These bounds include the case \(d=3\), with no size cutoff. We do not rule out all such patterns. The nonunit c examples of Triple show that simply excluding them on structural grounds would fail.

## 1. More coordinates and binary partitions

Use coordinates \(z_i\in\mathbb Z/p_i\) on the dates \(t+jL\), chosen so \(j\equiv z_i\bmod p_i\). In particular \(t\mapsto t+L\) translates every coordinate by one. The p-th order shifts in Triple act by nonzero steps on their own coordinates and fix the others.

The following two descriptions apply after partitioning the phases into consecutive blocks, with cuts repeated at spacing L. Each block has fixed length and odd count on the whole grid. Constants among the phases may be assigned to the preceding block.

* **Single coordinates.** In a block, the parity functions are constant or depend on a single fixed coordinate.
* **Reflection.** Here \(p_1=2\). Write \(\sigma=(-1)^{z_1}\). In each block all the nonconstant parity signs are, up to sign, the same function \(\sigma f(z_i)\), for one \(i>1\) and one sign function f. We allow \(f=1\).

Call the coordinates \(1,\dots,d\) in the first case, or \(2,\dots,d\) in the second, the ordinary coordinates. At most one ordinary coordinate is used per block. Say a block uses it if its value affects the parities there. Every ordinary coordinate must be used by primitivity. Every block contains at least one odd departure and one even departure at every grid point.

Here are details of the extension from three coordinates. Apply Triple to every triple, freezing all other coordinates, which gives the same vanishing mixed difference as on the three-axis grid. At every phase all two-dimensional faces have even parity sum by Triple §1. Therefore the full parity function is an exclusive-or of unary functions. At most two can be nonconstant, by the restriction to triples. Whenever two are nonconstant, one must be on the coordinate of size two, by Triple §5. Suppose this happens with coordinates 1 and j. For each \(k\ne1,j\), the triple \(1,j,k\) has the second pattern of Triple. This excludes every single-coordinate phase on an ordinary coordinate, leaving just the reflection description of the individual masks.

In the first case take maximal runs on a single coordinate after ignoring constants. The two neighboring runs and the run itself use at most three coordinates. Include them in a triple. The run remains maximal on this triple, so its full-grid count is balanced by Triple §5.

In the reflection case call a phase central if its sign is \(\pm\sigma\). The other nonconstant phases have a type i, the ordinary coordinate they use. Again ignore constant phases. A maximal central run is balanced by restricting to a cube exposing both neighboring types as double labels, using Triple §§4–5. If the two types coincide, a pair exposing both exists for any two nonconstant binary functions on that coordinate, as observed there.

Now take a maximal sequence of consecutive phases of type i, without central phases. Partition it into successive intervals with fixed f up to sign. Each interval is balanced. To prove this successively, choose a pair on i exposing its current f but not the next one if the next phase is still of type i. This is possible because two different nontrivial bipartitions have a pair separated by the first and joined by the second. At the last interval simply expose f. Restrict to any cube using 1, i and one other axis with the chosen pair on i. The current interval has double label \(1+i\), meaning the binary sum of those two coordinate functions, and this label changes just after the interval. Its cube run can extend on the left only through whole earlier intervals, balanced by induction. Subtract their counts from the complete balanced cube run given by Triple §§2–4. The current interval thus has as many plus as minus signs multiplying its mask, which proves full-grid balance. This gives the claimed refinement even for \(d=3\).

All the cuts used here are invariant under translation by L since the definitions of the types and the coincidence of masks up to sign are invariant under grid translation. Any L steps starting at a cut have equal odd counts for all grid entries. Summing over the P copies gives \(P\mid H\) and count h per copy.

## 2. Exact differences and reversal

For a block of length l with k odd departures at positions \(0\le a_0<\cdots<a_{k-1}<l\), its action is
\[
 X'\ =\ \frac{3^k}{2^l}(X+cF),\qquad
 F=\sum_{j<k}\frac{2^{a_j}}{3^{j+1}},
 \qquad 1-(2/3)^k\le F\le 2^{l-k}(1-(2/3)^k).                   \tag{2}
\]
Use the earliest and latest choices of positions for the bounds. Write \(R=3^h/2^L<1\).

At any cut, the height as a function of the grid has one of the forms
\[
 X=m+\sum_i U_i(z_i),\quad \min U_i=0,\qquad\text{or}\qquad
 X=A+\sigma\Big(B+\sum_{i>1} U_i(z_i)\Big),                     \tag{3}
\]
respectively. Indeed (2) has constant slope and additive term in the displayed function space on every complete block, by §1. Iterate for M steps and solve for X using \(3^H/2^M<1\). In the first formula m is the minimum and in the second A is the average. Each \(U_i\) takes distinct values with integral pairwise differences, by comparing grid entries with all other coordinates fixed.

For each ordinary i, at a cut t let \(N_i\) count the steps in the complete blocks from t up to the next block using i, and let \(K_i\) count the odd departures in complete blocks back to the end of the last block using i. Either count can be zero. Every difference of two \(U_i\) values is divisible by
\[
                             G_i=2^{N_i}3^{K_i}.                 \tag{4}
\]
Both points have identical parities over the future and past intervals in question, so the ordinary forward and backward difference formulas give the two divisibilities separately.

Moreover at least one pair on i reverses order between t and \(t+L\), keeping the same two actual paths. In the first formula of (3) the shift \(z_i\mapsto z_i+1\) cannot preserve a strict linear order. In the second the shift would have to reverse the order, an involution, impossible on an odd prime cycle. At both ends the pair's absolute difference is at least \(G_i\), since the cuts and the uses of i translate after L. By (2) on those L steps,
\[
      \boxed{\quad (1+R^{-1})G_i
            \le c(2^{L-h}-1)(1-(2/3)^h).\quad}                  \tag{5}
\]
If \(c=1\), this gives \(N_i+K_i\log_2 3<L-h-1\). Apply it at both ends of any string of blocks avoiding i for the two interval claims.

A more local necessary test also follows. At some **individual block using i**, the chosen pair reverses, since all other blocks preserve its order. Let \(K^-\) count the odd departures in the preceding gap of complete blocks avoiding i, and \(N^+\) the steps in the following such gap. Applying (2) only at the reversal gives
\[
               3^{K^-}+\frac{2^{l+N^+}}{3^k}
                    \le c(2^{l-k}-1)(1-(2/3)^k).                \tag{6}
\]
In particular for \(c=1\), necessarily \(l-k>K^-\log_2 3\) and \(k\log_2(3/2)>N^+\). One cannot assign all the required reversals to blocks too small relative to the gaps.

## 3. A bound at the actual minimum

The individual terms in (4) can also be charged together at a single cut. Use \(Z=m\) in the first formula of (3) and \(Z=A\) in the second. Write \(U_i^+(z)=U_i(z+1)\) and set
\[
 b_i=
 \begin{cases}
   -\min(U_i^+-R U_i)&\text{single coordinates},\\[2mm]
   \tfrac12\operatorname{range}(U_i^++R U_i)&\text{reflection},
 \end{cases}
\]
where range means maximum minus minimum. Then
\[
 \begin{gathered}
  b_i\ge R G_i,\qquad
  \sum_i b_i\le (1-R)Z-cR(1-(2/3)^h),                            \tag{7}\\
  \operatorname{range}(U_i)\le 2p_i\,3^\Delta b_i.               \tag{8}
 \end{gathered}
\]
In the first case evaluate at the predecessor of the minimum of \(U_i\) to see the lower bound. In the second case the order argument in §2 gives a pair for which the differences of \(U_i^+\) and \(U_i\) have the same sign, so \(b_i\ge (1+R)G_i/2\). For the sum use the lower bound in (2) on \(X(z+\mathbf1)-R X(z)\). In the first case take the minimum separately in each coordinate. In the second, choosing both signs of \(\sigma\) bounds the absolute value of
\[
            (1+R)B+\sum_i(U_i^++R U_i)
\]
by the right side of (7). The range of this function is \(2\sum_i b_i\) by independence of the coordinates.

For (8) in the first case iterate \(U_i^+\ge R U_i-b_i\) from a maximum to a minimum in fewer than \(p_i\) steps, using \(R^{-p_i}\le R^{-P}=3^\Delta\). In the second case follow any pair difference D for \(p_i\) shifts of its two arguments. At each shift \(D'=-R D+e\) with \(|e|\le2b_i\). Since \(p_i\) is odd and the difference returns to itself, \((1+R^{p_i})|D|\le 2p_i b_i\). This proves (8).

At a cut all heights are within a factor \(3^\Delta\) of each other. In fact one reaches any grid entry from any other by whole copies of L with multiplier \(R^j\), \(0\le j<P\), and positive additive corrections. This gives the assertion by starting at a maximum.

Locate the actual minimum s in a block, taking that block's initial cut t. Keep fixed the label of its ordinary coordinate if it has one, and in the reflection case also keep \(z_1\) fixed. All remaining labels vary freely. Denote their index set by J, \(P_J=\prod_{i\in J}p_i\) and \(p_*=\max_{i\in J}p_i\). There is at least one such label in either case. From t to the minimum the selected entries follow the same parities with common slope \(R_0=3^k/2^l\), where l counts these steps and k their odd departures. We have \(R_0 Z\le3^\Delta s\). For \(i\in J\), \(R_0G_i\) is an integer since \(l\le N_i\). By (7) and (8), the \(P_J\) corresponding states at the phase of the minimum lie in an interval \([s,s+D]\) with
\[
 \begin{split}
  R\sum_{i\in J}R_0G_i
       &\le R_0\sum_i b_i\le3^\Delta(1-R)s,\\
 D= R_0\sum_{i\in J}\operatorname{range}(U_i)
       &\le2p_*3^{2\Delta}(1-R)s
        \le\frac{2c}{3}\,p_*3^{2\Delta}\frac{W}{P}.                \tag{9}
 \end{split}
\]
The last bound uses \(P(1-R)\le-P\ln R=\sum_{u_a=1}\ln(1+c/(3x_a))\le cW/(3s)\). In particular the first line is the exact simultaneous restriction
\[
                    W\ \ge\ \frac{3P}{c}3^{-\Delta}R
                                 \sum_{i\in J} R_0G_i.           \tag{10}
\]
The minimum need not itself be a cut.

For fixed c, [Joint §3](JOINT.md) gives \(\Delta=o(1)\). Thus \(D/s=o(1)\) by (9) and \(1-R\le\Delta\ln3/P\). Also \(1\le D\ll_c M\). Take \(n=\lceil\log_2(D+1)\rceil\le M\) for large M. Our \(P_J\) states have distinct next parity words of length n, since identical words imply that their difference is divisible by \(2^n\). Each such word with k ones gives a final height between s and \(3^k 2^{-n}(s+D)3^\Delta\), by bounding the multiplicative corrections by a whole lap's. Consequently \(k\ge n\log_3 2-O(1)\). There are \(O(2^{\theta n})\) such words, for example by assigning independent probability \(\log_3 2\) to a one and bounding each word's probability below by a constant times \(2^{-\theta n}\).

We conclude \(P_J\ll D^\theta\) and hence \(W\gg_c P\,P_J^{1/\theta}/p_*\). In the reflection case \(|J|\ge d-2\) and 2 has been removed, in the first case \(|J|\ge d-1\). The expression \(P_J^{1/\theta}/p_*\) increases with any one of its primes, since \(\theta<1\). Its minimum for the allowed sets J is at least \((P/(2p_d))^{1/\theta}/p_{d-1}\). This proves (1).

## 4. Why freezing some labels cannot directly descend

For \(c=1\), choose any aligned cut and retain the P length-L parity words starting at its translates. Every **positive integer cycle** made by concatenating whole words from this list is the original cycle up to starting point and repetition. In particular independently freezing some coordinates across successive copies, thereby shortening the parity period, cannot produce a smaller integer cycle. The statement allows arbitrary word choices from that list. It says nothing about new words made by changing labels *inside* an L-step copy.

Indeed, for any positive integer cycle admitting a partition into length-L words with h ones, (2) at a maximum among the cut values gives
\[
       X_{\max}\le\frac{2^{L-h}(3^h-2^h)}{2^L-3^h}<2^L .           \tag{11}
\]
For the strict inequality it suffices that \(2^L-3^h>3^h/2^h-1\). For \(h\ge1024\) and \(h\le L\le2h\), the [elementary separation](https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md) gives \(2^L3^{-h}-1>2^{-378}h^{-52}>2^{-h}\), since \(h-52\log_2 h>378\) is increasing there. For \(L>2h\) use \(4^h-3^h\ge3^{h-1}>(3/2)^h-1\). The remaining finite inequality is checked at the least L with \(2^L>3^h\) for each \(1\le h<1024\) by [check_packing.py](check_packing.py). The case \(L<h\) is impossible.

Any two cut values producing the same L-step word are congruent modulo \(2^L\). By (11) they are equal. Sharing a single such word on two cycles therefore forces equality of the cycles by deterministic iteration. This proves the claim.
