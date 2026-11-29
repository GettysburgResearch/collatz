# Ordinary upper bounds for the canonical trace near affine powers of three

**Written result using external counted-fusion and ordinary first-hit bounds.** Let \(T\) be the ordinary positive shortcut map. Fix integers \(A>0,b\). At exponents \(j\ge0\) put \(z_j=A3^j+b\). Given integers \(K\ge3,R\ge0\), let \(W_j=[z_j-R,z_j+R]\cap\mathbb N_{>0}\), and set
\[
 E(K,R)=\min\!\left(1,\frac{(1+\log(2+R))^4}{\sqrt{1+\log K}}\right).
\]
All implied constants below may depend on \(A,b\). The exponent interval \(I\) consists of any \(K\) consecutive nonnegative integers. One may take \(R=R(K)\) and use all the original integer sites in each window.

1. Every one positive forward trajectory, including its entire future, visits at most \(O_{A,b}(K E(K,R))\) of the windows indexed by \(I\), uniformly in its initial value. The same bound holds for the number of windows meeting the **union of all positive cycles**, independently of how many cycles exist.
2. Write \(d(y)\) for the natural relative-odd density of sources visiting the odd target \(y\), and \(\rho_k(y)\) for the all-ternary-Haar-normalized Syracuse cylinder density. With an empty maximum zero,
\[
 \frac1K\sum_{j\in I}\max_{y\in W_j,\ y\ {\rm odd}} d(y)\ll_{A,b} E(K,R),
 \qquad
 \frac1K\sum_{j\in I}\max_{y\in W_j,\ y\ {\rm odd}}
      \min\!\left(1,\frac{\sup_{k\ge1}\rho_k(y)}y\right)
        \ll_{A,b} E(K,R).                                      \tag{1}
\]
The second bound also holds with the canonical trace \(h(y)\) in place of the supremum. Both maximizing the location and choosing the conductor can depend on the full integer data in each window. For \(\log(2+R)=o((\log K)^{1/8})\) the displayed bounds vanish along every sequence of exponent intervals. At fixed \(R\) the rate is \(O(1/\sqrt{\log K})\).

The earlier exact common-clock endpoint count already establishes the \(O(K/\sqrt{\log K})\) upper on the number of distinct date-\(\lfloor\log_2 K\rfloor\) images of the **centers**. We import the mechanism and add the true all-time trajectory incidence, cyclic union, growing windows and canonical positive-integer trace upper. Some of the positive odd centers are multiples of three for particular choices of \(b\), where their positive-depth cylinder trace vanishes anyway. For instance \(2\cdot3^j-1\) comprises odd units and admits genuine signed-shadow conductor spikes. [Prior tower endpoint count and its sources](https://github.com/GettysburgResearch/collatz/blob/d020c998fa1eb361182ae520bf1af3148afffb8b/research/astra-critical-rigidity-20261128/literature/DISTINCT_TOWER_ENDPOINTS.md) · [Earlier finite adjusted classes](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/TRIPLING_TOWER_MERGERS.md)

## Numerical images at one raw date

Set \(t=\lfloor\log_2 K\rfloor\). The input is Weaver 124/v1, Theorem 1 for a full interval of \(D\) consecutive binary-Haar starts, and Lemma 2 for \((x,3x-2b)\) with initial grade difference one. The first misses common counted fusion by date \(t\) on a set of Haar measure at most \(C(1+\log D)^4/\sqrt{t+1}\), while the second misses adjusted counted fusion on a set of measure \(O_b(1/\sqrt{t+1})\). Counted and adjusted fusion supply numerical equality at the same date. Both events depend only on the binary residue modulo \(2^t\). On a successful residue the two physical affine slopes agree, so equality holds for every actual lift. [Weaver 124/v1, Theorem 1, Lemma 2, and finite parity coding](https://rstation.ai/problems/collatz/papers/124/v1)

Call an index defective if the entire window fails the first test on its full signed interval of length \(2R+1\), or its center fails the second test against the next center. For \(R=0\) the first test succeeds identically. The number of defective indices in \(I\) is \(O_{A,b}(K E(K,R))\). Indeed \(3^j\) runs periodically through a subgroup of index two among the odd residues modulo \(2^m\), \(m\ge3\). The order is \(2^{m-2}\), by \(v_2(3^{2^s}-1)=s+2\) for \(s\ge1\). Multiplication by \(A\), followed by any integral translation (in particular \(b-R\) or \(b\)), gives a single residue cycle modulo \(2^t\) of length \(2^{t-v_2(A)-2}\) when \(t\ge v_2(A)+3\). In a \(K\)-term interval each residue occurs at most \(K/2^{t-v_2(A)-2}+1\) times. A Haar exception of mass \(p\) there consequently occupies \(O(2^{v_2(A)}Kp)\) indices, uniformly in the exponent origin and both translations. Smaller \(t\) cost a change in the constant.

Discard also the \(O_{A,b}(1+\log(2+R))\) earliest indices at which positivity or disjointness of successive full windows can fail. For example \(A3^j>2(R+|b|+1)\) suffices. The asserted bounds are trivial when \(E=1\); in the remaining regime this initial cost is \(O(K E)\). The remaining indices in \(I\) form at most one plus the number of removed indices many consecutive runs. In each run, every site of every window has one common numerical value after exactly \(t\) raw steps. This includes unmarked offsets anywhere in the width.

## Entire positive trajectories and all periodic sites at once

On an injective forward path, different orbit sites have different values after \(t\) steps. On an eventually cyclic path discard its last at most \(t\) transient sites just before first cycle entry. On the remaining sites of that one orbit, \(T^t\) is injective: the still-transient images are distinct, the cycle images are distinct, and the two sets are disjoint. Thus any such orbit can visit at most one of the remaining disjoint windows in a good run, in addition to at most \(t\) windows for the discarded transient sites across **all** runs together. Every removed index contributes at most one to the count of occupied indices. Since \(t=O(KE)\), this proves the first incidence bound. The same argument on the entire set of periodic integers is simpler. \(T^t\) is injective on the union of all cycles, including an infinite union, so the union hits at most one window in each good run. No cycle count or bound on the periods is required.

If one replaces each window by all dyadic multiples \(2^a y\), \(a\ge0\), of its individual sites, the all-time orbit bound persists. A trajectory visiting such a multiple will physically visit \(y\) after the indicated halvings.

## Retaining the literal canonical trace

For each nonempty odd part of a window, select a maximizing site for \(d\). For every positive odd source, the sum over \(I\) of its selected-target hit indicators is at most the number of physically occupied windows. Take its ordinary relative-odd spatial mean. The sum is finite, so the known individual natural first-hit means give the first bound in (1), without a joint mean assumption about the whole union.

At a nonperiodic positive odd unit, Paper 12, equation (18), gives \(\sup_{k\ge1}\rho_k(y)/y\le K_* d(y)\) with a uniform constant. Its equation (24) gives the canonical Cesàro trace, and positive-depth traces vanish at odd multiples of three. At the remaining periodic sites, pay one per window meeting the union of periodic states. The two incidence bounds prove the second estimate in (1). The truncation at one permits unrestricted cycle return multipliers. [Weaver 12/v1, Corollary 5 and Theorem 6, including Valbuena's canonical trace](https://rstation.ai/problems/collatz/papers/12/v1)

For the unclipped **actual first-hit layer** the additional cycle count is unnecessary. At a periodic root the total weight of inverse sources first hitting it at a specified depth is \(O(y d(y))\), uniformly in the depth, by the first-hit proof of the same Corollary 5. Thus (1) holds without truncation for the supremum of the first-hit layers divided by height. A repeated traversal of a cycle is the explicit difference between this observable and the unrestricted cylinder row.

A genuine escaping ray would have its normalized canonical trace bounded below on all sufficiently late odd sites. Estimate (1) shows that such a ray and every other possible ray collectively represented by a fixed positive trace threshold have negligible exponent density, uniformly over intervals, in each of these specified thickened affine towers. Their existence elsewhere on the positive integer line remains possible. In particular this theorem gives no bound along an unknown exponentially dilated target with an unbounded, changing two-power denominator.

## Uniformity across an unbounded set of dyadic scales

For an arbitrary positive integer \(y\), let \(u(y)=y/2^{v_2(y)}\) be its odd part. Define the **projective window**
\[
 \mathcal D(W_j)=\{2^n y:y\in W_j,\ n\in\mathbb Z,\ 2^n y\in\mathbb N_{>0}\}.
\]
There is a uniform bound on the fully rescaled ordinary trace,
\[
 \frac1K\sum_{j\in I}\ \sup_{q\in\mathcal D(W_j)}
  \min\!\left(1,\frac{\sup_{k\ge1}\rho_k(q)}q\right)
 \ll_{A,b}\min\left(1,
 \frac{(1+\log(2+R))^4(1+\log(2+R)+\log\log(3+K))}
                         {\sqrt{1+\log K}}\right).                    \tag{2}
\]
The same bound holds for the fraction of projective windows met by any one true orbit, and for the fraction meeting any periodic point at all. In particular (2) vanishes for \(\log(2+R)=o((\log K)^{1/10})\). Every supremum is over actual ordinary integers. The affine centers can be positive ternary units, for example choose \(A=2,b=-1\).

Indeed choose \(L=\lceil\log_2(2+R)+\log_2(2+\log K)\rceil\). In the nontrivial range in (2) one has \(L<t\) at large \(K\), and finitely many small \(K\) are absorbed into the constant. Additionally discard every index with a site in the full window divisible by \(2^{L+1}\). The same period count at depth \(L+1\) costs
\[
 O_{A,b}\bigl(K(2R+1)/2^L\bigr)
\]
indices. Do **not** split existing good runs at these additional discarded indices; their remaining sites still have the same date-\(t\) image. Discarding them therefore costs their own count once.

If a positive orbit hits a projective window, it eventually hits the odd part \(u\) of some site \(y\in W_j\). At a remaining index write \(y=2^s u\), \(0\le s\le L\). In any original good run,
\[
                         T^{t-s}(u)=T^t(y)
\]
is the run's one common endpoint. Discard from a given eventually cyclic orbit its final \(t\) transient sites, as before. Its remaining sites have distinct images under each fixed \(T^{t-s}\). Hence for each \(s\) a run can supply only one possible odd part \(u\), and the original site \(2^s u\) then determines at most one of the disjoint windows in the run. There are at most \(L+1\) such indices per good run. Across every window the discarded transient sites can add at most \(t(L+1)\) indices, since each pair \((u,s)\) specifies one positive site. The union of periodic points needs no transient correction and has the same per-run count. Multiplying the original run count by \(L+1\), while paying the additional large-valuation indices only once, proves the incidence claim.

Finally Valbuena's shortcut harmonic equation (25) gives \(h(2q)/(2q)\le h(q)/q\) for all positive ordinary integers, including even targets. The positive-depth comparison \(\rho_k(q)\le(2/\alpha)h(q)\) also extends to every positive integer. For clarity, iterate (25) up the fixed dyadic tower and use its fixed-root boundary limit, obtaining
\[
 h(q)=\sum_{e\ge1,\ z=(2^eq-1)/3\in\mathbb N}
             3\,2^{-e}h(z).
\]
The quotient here is odd. The same inverse-word recursion applies to \(\rho_k\) at every integral ternary endpoint. Since \(\rho_1\le2h/\alpha\) at units by the all-residue atom floor, and both vanish at ternary nonunits, positivity and iteration prove the comparison. Every site in a projective window thus has normalized positive-depth trace at most \((2/\alpha)h(u)/u\) at one of the window's odd parts \(u\). Repeat the finite choice of maximizing odd targets and spatial averaging used for (1), now with the projective incidence bound. This proves (2). The argument applies to all scaled targets without assuming natural first-hit formulas at even roots.

For an actual escaping component with corrected height \(H\), its odd spine satisfies \(2^{S_j}y_j=3^jH(y_0)-2^{S_j}(H(y_j)-y_j)\). The additive error in this identity is measured *before* dyadic reduction. Estimate (2) does not bound that error or permit an arbitrary irrational leading coefficient. In particular the high-profile spine is forced to have sparse contacts with every tower tested here, but a supply of such contacts on its true positive-integer orbit has not been proved.

The [finite physical replay](check_projective_tower.py) checks common-date run images, entire transient/cycle decompositions, and the actual projective incidence accounting on 1,471 selected source orbits across three towers. One orbit visits six windows in the radius-two case; a retained orbit visits two distinct odd cores inside one good run, illustrating why the projective proof keeps the dyadic valuation. The [recorded output](../../../reports/astra-open-horizon-20261129/explorer_c/projective-towers.json) agrees byte for byte in Python's normal and optimized modes. The asymptotic results above are written proofs conditional on the named outside inputs.
