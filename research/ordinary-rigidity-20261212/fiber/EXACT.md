# An exact Hausdorff gauge for each ordinary correction set

**Proposed written theorem.** Use the shortcut map \(T(2v)=v,\ T(2v+1)=3v+2\). Take any nonperiodic positive odd integer a prime to three. For every positive x visiting a, let s and n be its time and odd count up to the first visit. Put
\[
       b_x=3^n 2^{-s}/a,\quad R_x=1-b_xx,\quad
       K_a=\overline{\{R_x:x\text{ visits }a\}}.
\]
Write \(d(a)>0\) for the natural density of those sources and \(\mu_a\) for their limiting conditional law of the normalized correction, as in [DENSITY](DENSITY.md). For every Borel \(F\subset K_a\), with absolute comparison constants,
\[
 \boxed{\qquad
       \mathcal H^h(F)\asymp d(a)\mu_a(F),\qquad
       h(r)=r\sqrt{\log(1/r)\,\log\log\log(1/r)} .
       \qquad}                                                     \tag{1}
\]
Only small positive r matter. In particular the whole compact set has **positive finite measure** for this gauge. For any smaller gauge in little-oh order its Hausdorff measure is zero. For any larger gauge in the opposite little-oh order its Hausdorff measure is infinite. Neither finiteness nor vanishing of the set of escaping components follows.

The lower comparison is [LANDING](LANDING.md). For the upper one we prove a quantitative estimate for missing the large-density events of [DENSITY](DENSITY.md). It applies to *finite* trajectories as well as to the inverse law. This is needed to control the exceptional set in the closure, since an almost-sure assertion alone would give a carrier. We use [MEETING](MEETING.md), [COVER](COVER.md), the uniform small-tail floor and product estimates of DENSITY, and the analytic passage and progression comparisons below. The result is conditional on the validity of those mathematical inputs, including the indicated research preprints.

## 1. Transporting a condition on a lower landing

Use the odd inverse law \(Q_a\) on the odd states \(X_0=a,X_1,\ldots\) and \(t(B)=\max\{k:X_k\le B\}\). The first odd landing at or below B on the forward path corresponds to \(X_{t(B)}\). Let \(B\in[a,2^{j/3}]\), and let E be **any** subset of odd integers through B that visit a. Write \(P=Q_a(X_{t(B)}\in E)\). Use \(Y=2^j\). Conditional on a specified low binary residue modulo \(2^m\), \(m=\lfloor\lambda j\rfloor\) with \(\lambda>0\) sufficiently small and absolute, a uniform integer x in \([Y,2Y)\) satisfies
\[
  c\, d(a)P-O(j^{-3})
      \ \le\ \Pr(\text{first odd landing through B belongs to E})
      \ \le\ C\,d(a)P+O(j^{-3}).                                   \tag{2}
\]
The same holds with a simultaneous residue modulo three, and for the source interval \([Y/2,4Y)\). Constants are uniform in the sets, thresholds and roots in range. A failure to land is counted as false.

In fact the first m shortcuts give, on that class, an arithmetic progression of spacing \(3^q\) or \(3^{q+1}\), where q is the common odd count. Its ambient interval is \([U,2U)\), or \([U/2,4U)\), translated by an additive offset at most \((3/2)^m\), with \(U=3^q2^{-m}Y\). Rounding makes at most a bounded number of terms' difference. As in [DENSITY (5)](DENSITY.md), use [PR225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) now with precision three. Take \(\lambda<1/20\) small enough for the modulus condition there. At a further \(\lfloor\log_2(\text{ambient length})/4\rfloor\) steps the joint variation error from unrestricted integers in that interval is \(O(j^{-3})\). These segments on both populations stay above B, even using the bound that each step retains at least half. The landing test is a function of the endpoint alone. The translation can be dropped for the unrestricted interval at exponentially small cost.

For completeness the smooth passage comparison gives (2) for this unrestricted interval as follows. At a smooth odd start with scale Z comparable to U, or down to \(2^{-j/5}U\), the probability of this test is
\[
                           d(a)P+O(j^{-3}).                          \tag{3}
\]
Use [Wren 7/v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7/v3) and the telescope in [PR222, inverse shells](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md). From \(Z_i\) compare \(Z_i\) and \(Z_i^{1.001}=Z_{i+1}\) at the threshold \(Z_i^{1/1.001}>B\). Deleting the segment before that first landing preserves the test, including when it overshoots B. The errors \(O((\log Z_i)^{-3})\) sum to \(O(j^{-3})\). For the natural-source limit, E already requires visiting a and the test on that event is determined by a fixed finite inverse prefix, for each given B and a. The depths of the finitely many ancestors through B have finite maximum. The limiting probability is therefore \(d(a)P\) by the cylinder formula, also for smooth odd sources by partial summation.

To dominate the unrestricted interval from above, split by initial powers of two, discarding exponents beyond \(j/5\) at exponentially small cost. Use a bounded number of smooth majorants on each remaining odd range in (3), with geometric weights. For a lower bound retain odd integers alone and use a smooth probability supported in an interior subinterval with weights \(O(1/U)\). If the smooth sources are defined with log profiles equal to one on \([0,1]\), this last use follows by subtracting *unnormalized* profiles: take a fixed nonzero nonnegative smooth bump in \((-1,0)\), and use an admissible profile and that profile plus the bump, at a common scale chosen to put the bump inside \([U,2U)\). The difference has mass comparable to U. This proves (2), using no growing family of smoothness constants.

## 2. Successful landings that depend on finitely many inverse states

Let \(\eta=1/32\) as in DENSITY. Fix an integer \(L>2/\sigma\), where \(\sigma>0\) is the power in the bound \(O(H^{-\sigma})\) for the sum of reciprocals of states above H on any simple path. Choose an integer \(R>4L\). For indices i sufficiently large put
\[
    j_i=R^i,\quad Y_i=2^{j_i},\quad B_i=Y_i^L,\quad
    m_i=\lfloor\lambda j_i\rfloor,\qquad
    D_i=\left\lfloor\kappa\sqrt{j_i\log\log j_i}\right\rfloor
\]
for a sufficiently small fixed \(\kappa>0\). Call an odd x good at i if its score for \((D_i,m_i)\) in MEETING is at least \((D_i-1)/2\). This only depends on its residue modulo \(2^{m_i}\). By (1) of that note the fraction of good odd residues is at least \(c i^{-1/2}\). Indeed choose \(\kappa\) with the exponent of \(\log j_i\) in that lower bound less than \(1/2\).

Read the following event \(A_i\) on a forward odd path ending at a (or on the corresponding inverse ray). Take i large enough for \(a<Y_i\).

* The first odd landing at or below \(2Y_i\) is an odd unit x in \([Y_i,2Y_i)\) good at i.
* From the first odd landing at or below \(B_i\) to x, the **unnormalized** correction at target x is at most \(\eta\). That is, for this piece starting at v with n odd departures and s shortcut steps, require \(x-3^n2^{-s}v\le\eta\).

Both tests depend only on the first odd landing at or below \(B_i\) and its subsequent path. In particular all tests at indices through i can be read there. The omitted part above \(B_i\) adds only \(O(x B_i^{-\sigma})=o(1)\) to the unnormalized correction at x. This follows by the product formula for concatenation and the uniform reciprocal tail. It holds also on inverse rays by a limit of finite segments. For a finite source that may start even, initial halvings have no effect.

Let z denote the full normalized correction to a on such a path, finite or infinite. On \(A_i\) it satisfies \(0\le z-R_x\le2\eta b_x\) for large i. For each joined arm \(w=3^u x+6b+2\) in the score, the first-hit time is the same as for x, since all states through \(m_i\) exceed a for sufficiently large i at fixed a. The arm has \(b_w=3^{-u} b_x\) and \(|R_w-R_x|\le b_x\). The joined arms are pairwise distinct odd units with disjoint cylinders by equal first-hit time. From each, the continuation of unnormalized correction at most \(\eta\) has probability \(\gg 1/(w d(a))\) under \(Q_a\), by [DENSITY (4)](DENSITY.md). Each level with fraction f joined thus contributes \(\gg f/(Y_i d(a))\) inside distance \(2/Y_i\) of z. Summing the score yields
\[
       \mu_a(B(z,2/Y_i))\ \ge\ c D_i/(Y_i d(a)).                    \tag{4}
\]
The argument uses only a fixed fraction of offsets averaged across levels.

## 3. A bound for missing many scales

For any prescribed event H of the lower path determined by the first odd landing at or below \(B_{i-1}\) and continuation to a, one has
\[
 Q_a(A_i\cap H)
       \ \ge\ c i^{-1/2} Q_a(H)-O(j_i^{-3}/d(a)).                    \tag{5}
\]
Choose E at threshold \(B_{i-1}\) to encode H, restricting to landings visiting a. Since \(B_{i-1}\le2^{j_i/3}\), (2) counts the eligible x in \([Y_i,2Y_i)\) on each good odd residue, imposing also one unit class modulo three. There are at least
\[
           Y_i\big(c i^{-1/2}d(a)Q_a(H)-O(j_i^{-3})\big)
\]
such x. Each visits a. On its cylinder in \(Q_a\), retain continuations whose *entire* further unnormalized correction at x is at most \(\eta\). This supplies probability at least \(c/(Y_i d(a))\) per x by the floor in DENSITY. All strictly later inverse states exceed \(2Y_i\) on these retained events, by the small-tail inequality of that note. Hence x is indeed the required first landing, and these events are disjoint across x. They imply \(A_i\), since the truncated tail only decreases, and H, since its threshold is below \(Y_i\). This proves (5) without assuming independence across the scales.

Fix a sufficiently large starting index l. Applying (5) with H equal to absence of all the preceding events starting at l gives
\[
       Q_a\left(\bigcap_{i=l}^b A_i^c\right)
                    \ll_{a,l} \exp(-c'\sqrt b).                     \tag{6}
\]
In fact on the last half of the indices the product of \(1-c i^{-1/2}\) has this decay and the sum of the additive errors is exponentially small in b. No lower bound on \(d(a)\) uniform in a is needed for this rate.

## 4. Exceptional points in the closure

Choose a sufficiently small absolute \(\delta>0\). For each large l define the compact set
\[
 F_l=\{z\in K_a:\ \mu_a(B(z,4/Y_i))\le
                \delta D_i/(Y_i d(a))\text{ for every }i\ge l\},
\]
using open balls so the ball mass is lower semicontinuous. By (4), **no finite arrival correction within distance \(1/Y_i\) of \(F_l\) can have \(A_i\)** at any such i. We show
\[
                          \mathcal H^h(F_l)=0.                      \tag{7}
\]
This step must improve on the qualitative compact-set comparison in COVER because \(h(r)/(r\sqrt{\log(1/r)})\to\infty\).

Use the sliding-block proof of [COVER, Sections 2–4](COVER.md), with \(F=F_l\), \(J=\log_2(1/r)\), the same m at octave \(X=2^j\) (decrease \(\lambda\) if needed), and the same cap on the sliding-block length. We give the quantitative changes. In that proof \(j\le C_*J\) for an absolute \(C_*\). Choose \(C_1>\max(3L,4 C_*,8)\). Let b be the greatest index with \(j_b\le j/C_1\). Then \(b\asymp\log j\) for sufficiently large j. For \(u\le\sqrt X\), any first position of a contributing label in the sliding block has a finite arrival to a with correction at distance at most
\[
                3r+O\big((u+2^{\sqrt j})/X\big)
                  < 1/Y_b
\]
from \(F_l\) for large j. Thus its path has **none** of \(A_l,\ldots,A_b\). The set of first odd landings through \(B_b\) that visit a and meet this absence condition encodes the whole test. Because \(B_b\le2^{j/3}\), (2) applies, uniformly on each low residue of this first position, in the enlarged interval \([X/2,4X)\). With (6), the factor in parentheses of (4) in COVER can now be replaced by
\[
                    O_{a,l}\big(\exp(-c''\sqrt{\log j})\big).       \tag{8}
\]
The first position of each label is fixed on the residue of the block origin. Its bounded displacement simply specifies the new residue. As in COVER the error is multiplied by the expected number of surviving labels on nonconstant blocks, rather than paid on every individual candidate in a block.

All contributions with \(u>\sqrt X\) in that layer integral were summable over octaves with no closed-set restriction. For the other terms, summing (8) times \(j^{-1/2}\) through \(C_*J\) gives \(O_{a,l}(\sqrt J\exp(-c_3\sqrt{\log J}))\), by splitting at \(\sqrt J\). The telescope lower bound \(J/5\) there fails only on sets of length \(O(J e^{-c_4J}+r^{1/4})\) up to changes of constants. Thus
\[
             |(F_l)_r|\ll_{a,l} J^{-1/2}\exp(-c_5\sqrt{\log J}).
\]
A maximal r-separated cover has h-cost \(O(|(F_l)_r|h(r)/r)=o(1)\), proving (7).

## 5. All remaining points

Outside the union of these null sets, every z in \(K_a\) has arbitrarily small balls of radius \(4/Y_i\) with
\[
                \mu_a(B(z,4/Y_i))\gg h(4/Y_i)/d(a).
\]
For a Borel subset F take such balls of arbitrarily small mesh contained in an open superset O of F. A disjoint subfamily has fivefold dilates covering the indicated points of F. The doubling property of h bounds the cost by \(C d(a)\mu_a(O)\). Let the mesh go to zero and use outer regularity. The omitted subsets of \(F_l\) have zero cost by (7). This proves the upper half of (1).

The countable decomposition in [COVER, Section 5](COVER.md) also gives **sigma-finite** Hausdorff h-measure of the closure of corrections from every finite simple segment taken together. This is not a claim of finite measure for that union. All results concern first arrivals or the stated simple paths, without an assertion of global convergence.

