# Critical Hausdorff measure of the closed correction set

**Proposed written theorem.** For every stopping set S of positive integers take the ordinary shortcut trajectory from each positive source to its first visit to S, including a possible empty path. On paths missing S use the entire trajectory if simple and otherwise exclude the source. Take the closure \(K(S)\) of the values
\[
                R=1-\prod_{x\ {\rm odd\ departure}}\frac{3x}{3x+1}.
\]
Then, with \(g(r)=r\sqrt{\log(1/r)}\) at small distances,
\[
                        \boxed{\quad\mathcal H^g(K(S))=0 .\quad}     \tag{1}
\]
In fact (1) holds for the **closure of the union** over all S, equivalently for the closure of corrections on all finite simple shortcut segments. This includes all infinite corrections on escaping paths. It does not imply that such paths do not exist.

This addresses the **endpoint gauge** left open in [PR222, ordinary real fibre](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md). [PR229, sharp neighborhoods](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md) gives an upper bound of order \(1/\sqrt{\log(1/r)}\) for the length of the r-neighborhood of each set, and a matching lower order for any fixed singleton target prime to three. Together these statements would give a strict difference at the endpoint between covers at one uniform scale and unrestricted fine covers.

The new ingredient here is a **localized** version of that upper estimate. We replace the even-partner estimate by counting distinct surviving labels in sliding blocks. The finite label test can be separated from a closed-set condition on the complete correction. The proof imports the large-drop argument from SHARP, the synchronization inputs below, and [the unbounded-density theorem](DENSITY.md) with all its hypotheses.

## 1. The local estimate

Fix a nonperiodic odd positive integer a prime to three. Use only finite arrivals to a, and write \(K_a\) for the closure of their corrections. Use \(b_x,R_x,\mu_a,d(a)\) as in [DENSITY](DENSITY.md). For compact \(F\subset K_a\), denote by \(F_r\) the open r-neighborhood. We prove
\[
          \limsup_{r\downarrow0}\sqrt{\log(1/r)}\,|F_r|
                                    \ll d(a)\mu_a(F).               \tag{2}
\]
The implicit constant can be taken absolute. The onset of the estimates underneath this limit may depend on a and F.

First note why this suffices. A maximal r-separated subset of F has at most \(|F_r|/r\) points, by disjoint intervals of radius \(r/2\), and the balls of radius \(2r\) cover it and F. Consequently (2) bounds \(\mathcal H^g(F)\) by \(C d(a)\mu_a(F)\). Taking \(F=K_a\) gives finite measure, so its restriction to \(K_a\) is a finite regular Borel measure. By compact approximation it is absolutely continuous with respect to \(\mu_a\). But [DENSITY](DENSITY.md) gives a Borel carrier of \(\mu_a\) of zero Hausdorff g-measure. Hence \(\mathcal H^g(K_a)=0\).

## 2. One label count

For a uniform binary m-bit residue z, let \(N(z)\) be the number of distinct pairs
\[
                  (Q_m(z+d),T^m(z+d)),\qquad 0\le d\le L .
\]
Equality of labels is independent of the higher bits since on shifting z by \(2^m t\) the endpoint increases by \(3^{Q_m}t\). For \(1\le L\le\exp(C\sqrt m)\) one has, for large m,
\[
                  \mathbb E (N-1)\ll (1+\log L)/\sqrt m.            \tag{3}
\]
Here is the argument to distinguish the expectation from just a probability of nonagreement. Use [PR222, Growing blocks, (2)–(7)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md), with the scalar estimate of [Leen as in Weaver, Paper 124](https://rstation.ai/problems/collatz/papers/124/v1). At depth \(j_0=\lceil C_1(1+\log(L+1))\rceil\) the expected sum of \(1+\sqrt R\) over distinct labels with residual R is \(O(1+\log(L+1))\). This follows from that packing recurrence: at zero the sum is \(O((L+1)^{3/2})\), each step contracts by a fixed factor with an added \(O(j_0+1)\). Sort by odd count. The adjacent grade differences sum to at most \(j_0\). Each neighboring pair with gap k has normalized offset bounded by the sum of its residuals, since the common translated baseline cancels after scaling. Its conditional probability of remaining unmerged at m is at most a constant times \(1+k+\sqrt{R_1}+\sqrt{R_2}\) divided by \(\sqrt m\), since \(j_0<m/2\). There are at least \(N-1\) nonmerged adjacent pairs in the original ordering. Take expectations and sum. Constants in (3) are independent of C once m is large enough.

## 3. Wide intervals in the layer integral

Write \(J=\log_2(1/r)\) and take \(Q=\lceil r^{-1/\sigma}\rceil\) with \(\sigma>0\) as in [DENSITY (2)](DENSITY.md). For each positive odd count n let
\[
  V_n(u)=\bigcup_{\substack{x\le Q,\ x\ {\rm first\ hits}\ a\\
                                   {\rm at\ odd\ count}\ n}}
                 [R_x-u b_x,R_x+u b_x],\qquad u\ge1.
\]
At each covered point and n choose a representative x of least first-hit time h, taking the least x in a tie. Analyze these representatives on octaves \([X,2X)\), \(X=2^j\), \(0\le j\ll J\). For large j set \(m=\lfloor\lambda j\rfloor\) with the small fixed \(\lambda\) from [DENSITY (5)](DENSITY.md), and
\[
         L=\min(\lfloor u\rfloor,\lfloor 2^{\sqrt j}\rfloor).
\]
On these octaves no member of a block of \(L+1\) integers meeting the octave can hit a through date m. In fact all the states through m exceed a when j is large enough. A representative cannot have the same label at m as its right neighbor. Otherwise take the even number v of the two and use \(v/2\). It first hits a with the same n one tick earlier, its coefficient is \(2b_x\) and its center differs by at most \(b_x\). Its interval covers the old one because \(u\ge1\), and \(v/2\le x\le Q\). This argument also excludes even representatives directly.

Consider all sliding blocks \(z,\ldots,z+L\) with \(X-L\le z<2X\). In each block count representatives from the first L positions in our octave. If all labels agree there are none. Otherwise, within each distinct label, n and h are fixed if a is hit at all. The centers differ by at most \(L b_x\), so the union of intervals for this label has length \(O(u/X)\). We may bound the number of labels by \(2(N(z)-1)\) on \(N(z)>1\).

Fix \(\tau>0\). For \(1\le u\le\sqrt X\), count only points of \(F_{3r}\) in the unions. Each contributing label has a member reaching a with \(R_x\) within \(3r+u/X\) of F. The **first** position of this label in the full sliding block therefore reaches a with correction in the closed \(\tau\)-neighborhood \(F^{[\tau]}\), for large j and small enough r. The extra error is \(O(L/X)\) even if this first position is just outside the octave.

Fix \(z\bmod 2^m\). The partition and the first position of each label are fixed. For any of these positions, [DENSITY (5)](DENSITY.md) bounds the number of full z values producing the required membership by
\[
                O(X/2^m)\left(d(a)\mu_a(F^{[\tau]})+o(1)\right).
\]
One can use the larger interval \([X/2,4X)\) for the integer at the chosen position. The error is uniform over all low residues, positions, u and large j. There is no division by a small failure probability when using the conditional estimate. Summing first positions at each low residue and then summing the residues uses (3). Each representative occurs at exactly L positions among the sliding blocks, always with its right neighbor available. Pointwise at each n, any point with one chosen representative in this octave is therefore covered at least L times in this sum. We obtain the following bound on the sum over n of lengths supplied by this octave:
\[
       \ll \frac{u(1+\log L)}{L\sqrt j}
                   \left(d(a)\mu_a(F^{[\tau]})+o(1)\right).          \tag{4}
\]
For \(u>\sqrt X\) the same proof without the closed-set test gives (4) with the parenthesis replaced by one. At any u one may also use the trivial bound \(O(X)\) on the sum of lengths inside \((0,2)\), since each x has only one n.

For \(y>R_x\) put
\[
           p_x(y)=\log_2(1+b_x/(3(y-R_x))),
\]
and put \(p_x(y)=0\) otherwise. For any fixed \(M\ge1\), define \(P_M(y)\) to be the sum over n of the maxima of \(\min(M,p_x(y))\) in the corresponding finite lists for \(V_n\), with empty maximum zero. Then
\[
 \limsup_{r\downarrow0}\frac1{\sqrt J}
                \int_{F_{3r}\cap(0,2)}P_M(y)\,dy
                      \ll_M d(a)\mu_a(F^{[\tau]}).                  \tag{5}
\]
Indeed at level \(v\in(0,\log_2(4/3))\) the interval multiplier is \(u=1/(3(2^v-1))\). The measure of a dyadic bin \(2^k\le u<2^{k+1}\) in the v variable is \(O(2^{-k})\). For \(u\le\sqrt X\) the sum of \((1+\log L)/L\) over those bins is bounded absolutely: until the cap it costs \(O(\sum_{k\ge0}(1+k)2^{-k})\), then \(O(j^{3/2}2^{-\sqrt j})\). For \(\sqrt X<u\le X^2\) the same capped sum is \(O(j^{3/2}2^{-\sqrt j})\) and is summable even with no restriction to F. At \(u>X^2\) use \(O(X)\) on a range of v of size \(O(X^{-2})\). For \(v\ge\log_2(4/3)\) up to M use (4) at u equal to one. Each fixed small octave costs a bounded amount and \(\sum_{1\le j\ll J}o(1)/\sqrt j=o(\sqrt J)\). This proves (5).

## 4. The telescope near F

We give the details adapting [PR229, SHARP §§1 and 4](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md) to (5). Translate \(z\in F_r\) to \(y=z+2r\in F_{3r}\cap(0,2)\). Choose a finite hit x with \(r<y-R_x<3r\), possible since \(F\subset K_a\). Put \(H=\lfloor r^{-1/2}\rfloor\). Discard y within \(r^{3/4}\) of any \(R_w\) with \(w\le H\) visiting a, at total cost \(O(r^{1/4})\). Stop the path from x at its first state \(w\le H\), possible since \(a\le H\). The identities \(R_v-R_{Tv}=b_v/3\) at odd departures and zero at even departures show that
\[
             \sum_{v\ {\rm odd\ before\ stop}}p_v(y)
                    =\log_2\frac{y-R_w}{y-R_x}
                         \ge J/4-\log_2 3 .                        \tag{6}
\]
All denominators \(y-R_v\) exceed r, so the terms for \(v>Q\) cost \(O(1)\) by (2) of DENSITY. The remaining odd departures have distinct positive remaining odd counts to a.

For clarity, take \(\alpha=10^{-4}\), \(m_0=\lfloor J/8\rfloor\). Discard any y with \(p_v(y)>\alpha J\) for some \(H<v\le Q\), at cost \(O(J2^{-\alpha J})\) since \(b_v\le 1/v\). Also discard y with \(p_v(y)\ge M\) there for a v whose first \(m_0\) shortcut parity bits have more than \(0.55m_0\) ones, lack a one at offsets at least \(0.99m_0\), or have total internal gaps of size at least M exceeding \(\alpha J\). Here gaps are the distances between consecutive ones, and the sum is over gaps of length at least M. For sufficiently large fixed M these exceptions cost \(O(J e^{-cJ})\). In full binary octaves meeting the indicated range the bits are fair, the first two tests have exponential tails and the third follows by Chernoff on \(m_0\) independent positive geometric gaps truncated to zero below M. Their truncated mean tends to zero. Multiply the exceptional counts by the interval length \(O(1/v)\) at the octave scale.

Group the sites with \(H<v\le Q,\ p_v(y)\ge M\) on this path. Begin at the first such site and include all of them in the following \(m_0\) dates counting that start. Repeat at the first uncovered site. Each group costs at most \(2\alpha J\). The first term costs at most \(\alpha J\). For each later term at w with preceding odd departure v at distance e in this block we have \(y-R_w\ge b_v/3\) and \(b_w=2^e b_v/3\), so \(p_w(y)\le\log_2(1+2^e/3)\le e\). These gaps are covered by the third test. A subsequent group requires a complete preceding block. At the last odd departure v in that block the slope \(b_v\) has increased by a factor at least \(2^{0.1m_0}\) from the block start, using the first two tests and \(0.99-0.55\log_2 3>0.1\). Any next group start u satisfies \(b_u\ge b_v\) because \(y-R_u\ge b_v/3\) and \(p_u(y)\ge1\). All group starts have \(r<b_u\le1\). Hence at most 100 groups are possible for large J. Their total cost is at most \(J/50\).

Equation (6) now forces \(P_M(y)\ge J/5\) outside the discarded sets for large J. Their total length is \(o(J^{-1/2})\). Apply (5) and let \(\tau\downarrow0\). This proves (2).

## 5. All stopping sets

Consider a convergent sequence of stopped corrections, allowing S to vary at every term. This covers the closure of the union by approximating each term of a sequence in that union within a vanishing error. Every finite simple segment is attained by taking S to be its singleton endpoint. Infinite simple paths are limits of finite prefixes. All these stopped paths are simple, including their final state when present. Pass to a subsequence on which either a fixed nonperiodic odd departure v occurs on every path or the minimum of the nonperiodic odd departures tends to infinity, with empty minimum allowed.

In the first case take a subsequence with a fixed tail from v or one with tail lengths tending to infinity. In the latter case the forward trajectory of v is simple at every finite time, hence its entire product gives the limiting tail. The part before v is a finite first visit to v. For \(3\nmid v\) the closure of such prefix corrections is \(K_v\), and for \(3\mid v\) all arriving starts are dyadic multiples, giving correction zero. Appending the limiting tail sends a prefix correction R to \(1-(1-R)(1-R_{\rm tail})\), an affine map.

In the second case the nonperiodic departures have negligible correction by the uniform reciprocal tail. If the minimum of the periodic odd departures also tends to infinity the whole correction tends to zero. Otherwise pass to a fixed periodic odd departure on a further subsequence. There are only finitely many possible periodic suffixes on its cycle, by simplicity. The limit must be the correction of one such suffix.

Thus the limits belong to a countable collection of singletons and affine images of \(K_v\) at nonperiodic odd units. The collection can be taken countable even over S because the possible tails at any one state are merely its finite prefixes or its whole simple infinite trajectory. Lipschitz images preserve zero Hausdorff g-measure. This proves (1).

## 6. What changes if repetitions are allowed?

Let \(K^*\) be the closure of corrections over **all finite** positive shortcut segments, including repetitions. There is a dichotomy.

* If there are finitely many positive cycles then \(\mathcal H^g(K^*)=0\).
* If there are infinitely many positive cycles then \(K^*=[0,1]\).

Indeed a repeated vertex puts the remainder on its cycle. For finitely many cycles pass to one with fixed entrance vertex, and count full laps after entrance. If the number stays bounded, pass to a fixed suffix and use the affine image of the simple-segment result. Otherwise the limiting correction is one, since a complete cycle has an odd departure and its product is strictly below one. These possibilities give countably many images and one additional point. Conversely, distinct cycles have minima tending to infinity. Over one lap the product tends to one by (2) of DENSITY, using the distinct departures of that lap. If these products are \(p_j<1\) with \(p_j\to1\), then \(1-p_j^{k_j}\) approximates any prescribed point of \([0,1]\) by appropriate nonnegative integer choices of \(k_j\). This implication uses only the elementary reciprocal tail. The dichotomy does not establish which alternative holds.
