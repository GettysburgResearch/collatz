# Positive supply of a prescribed component throughout a diffusive rectangle

**SOURCE-QUALIFIED WRITTEN THEOREM.** Let \(T\) be the shortcut map and let \(f\) be a fixed binary mark on positive integers, invariant along shortcut edges whose endpoints exceed a fixed \(R\). Assume its lower octave density is positive,
\[
 d_-=\liminf_{X\to\infty}X^{-1}\sum_{X\le n<2X} f(n)>0.
\]
Fix \(A>0\), write \(L=\log Y\), and sample \(v\) uniformly on the integers in \([Y,2Y)\). Then
\[
 \liminf_{Y\to\infty}\Pr\bigl(f(3^e v+c)=1
     \ \text{for every integer }0\le e\le A\sqrt L,\
                0\le c\le \exp(A\sqrt L)\bigr)>0.                  \tag{1}
\]
Indeed one can require actual common state and effective-grade fusion of the whole family by \(b=\lfloor\eta\log_2Y\rfloor\), for any fixed sufficiently small \(\eta>0\) depending on \(d_-\). The lower bound can depend strongly on \(A,d_-\).

## Compression to boundedly many arms

Use [PR222's arbitrary centered mixed affine family packing, commit 2299d6c](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md), specialized to the [rectangular family](../explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md). At the initial burn \(m=\lceil C_A\sqrt L\rceil\) for binary Haar \(v\), its retained labels \((K_i,c_i)\), sorted by effective grade, have
\[
 \mathbb E W_m\ll_A\sqrt L,\quad \sum_i(K_{i+1}-K_i)\le m+A\sqrt L,\quad
 W_m=\sum_i(1+R_i^a),\quad a=1/2,
\]
with residual \(R_i=c_i-3^{K_i}r/2^m\) at \(v=r+2^m z\). For each neighboring pair Leen's counted nonfusion bound by \(t\) more dates is \(C\Lambda_i/\sqrt{1+t}\), where
\[
 \Lambda_i=1+(K_{i+1}-K_i)+R_i^a+R_{i+1}^a.
\]
The same unread bits serve all the pairs. [Growing blocks, commit df768cc, formulas (2), (6), (7)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md) · [Leen, scalar remaining-tail formulation in Weaver 21/v2, (23)](https://rstation.ai/problems/collatz/papers/21/v2)

Set \(j=\lfloor b/2\rfloor\). The number \(M_j\) of distinct physical affine labels \((K,c)\) at \(j\) is at most one plus the number of neighboring pairs in the earlier sorted list still distinct at \(j\). Traverse the list and retain each new label at its first occurrence. Since \(j-m\asymp_\eta L\), averaging the scalar bound gives \(\mathbb E M_j\ll_{A,\eta}1\).

The grade diameter \(\Delta_j\) has expectation \(O_A(\sqrt L)\) uniformly in \(j\ge m\). For each neighboring pair at \(m\) let \(D_s\) be its signed effective-grade difference after \(s\) further steps and let \(\tau\) be its counted fusion time from \(m\). Before first reaching zero the gap moves by fair signs at its mixed-parity steps and holds at all other dates. At most \(u\) moves occur in \(u\) physical dates. Complete the sequence of signs with independent fair increments when necessary. Thus the chance of avoiding zero for the next \(u\) dates from \(|D_s|=h>0\) is at least \(p_u(h)\), the simple-walk positive survival through \(u\) mixed steps from \(h\). Set \(p_u(0)=0\). Consequently
\[
 \mathbb E[p_u(|D_s|)\mid v\bmod 2^m]\le
 \Pr(\tau>s+u\mid v\bmod 2^m)\le C\Lambda_i/\sqrt{1+s+u}.
\]
For each fixed integer \(h\), \(\sqrt u\,p_u(h)\to\sqrt{2/\pi}\,h\) by reflection and the central binomial estimate. Fatou gives \(\mathbb E(|D_s|\mid v\bmod 2^m)\le C'\Lambda_i\). The diameter of a list is at most its total adjacent absolute variation. Sum over the list at \(m\) and average.

At \(j\) the rectangular packing recurrence also gives
\(\mathbb E W_j\le \rho^jW_0+C(A\sqrt L+j+1)\ll_{A,\eta} L\). The first term decays since \(j\gg_\eta L\) and \(\log W_0=O_A(\sqrt L)\). Markov bounds the largest residual by \(L^{4/a}\) with probability tending to one. Fix finite \(M,B\), depending on \(A,\eta\), for which, with probability at least \(1/2\) for all sufficiently large \(Y\),
\[
 M_j\le M,\qquad \Delta_j\le B\sqrt L,\qquad
                         \max_i R_i\le L^{4/a}.                     \tag{2}
\]

## Positive probability of physical fusion by a short deadline

On each \(j\)-prefix satisfying (2), use the state \(X\) of a lowest-grade representative as fresh Haar variable. Its coefficient in the unread tail is odd. The other representatives are exactly \(3^{g_i}X+a_i\), where \(0\le g_i\le B\sqrt L\) and
\[
 a_i=R_i-3^{g_i}R_{\rm low}\in\mathbb Z,\qquad
                  \max_i\log(2+|a_i|)=O_{A,\eta}(\sqrt L+\log L).
\]
The common coefficient on the original prefix cancels before estimating the integer. Set \(h=b-j\asymp_\eta L\). The finite-family path-and-collision theorem of [Coalescing grade paths, commit 36c64bd](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md) applies in grade units \(2/\sqrt h\). It includes joint limiting resonance dates and an \(o_{\Pr}(h)\) delay to physical equal-state/effective-grade fusion for each resonant pair.

There is a strictly positive uniform liminf chance that all these labels physically fuse within \(h\) dates on (2). If uniformity failed, choose violating prefixes, fix their number of labels on a subsequence and extract convergent ordered scaled grades in a fixed bounded interval. The limiting coalescing Brownian paths remain ordered. Whenever the two extreme paths meet by time \(1/2\), all interior paths have met both extrema by then. The extreme pair marginal has the usual two-particle law up to its meeting, including in the presence of the interior particles. By reflection its chance of meeting by \(1/2\) has a positive lower bound depending only on the allowed scaled diameter. Joint convergence of the pairwise resonance times and negligible delay give at least this probability of all actual agreements by time one. Equal limiting levels meet immediately in the Brownian system. The one-label case needs no comparison.

On the original Haar source this proves
\[
      \liminf_{Y\to\infty}\Pr(\hbox{all labels fuse by }b)
                   \ge p(A,\eta)>0.                                \tag{3}
\]
Counted fusion is certified on complete \(b\)-bit cylinders, so (3) transfers to ordinary \(v\) with error \(O(2^b/Y)\). All physical paths before \(b\) exceed \(Y/2^b\to\infty\).

## Reading a prescribed mark after fusion

Fix one successful \(b\)-cylinder, with \(v=r+2^b w\). Since the family includes \(v\) itself, its common endpoint is
\[
             3^g w+T^b(r),\qquad 0\le g\le b .
\]
For \(r=0\) use \(T(0)=0\) in the affine formula. We have \(0\le T^b(r)/3^g<2\): beyond \(r/2^b<1\), each odd at date \(t_i<b\) contributes \(2^{t_i-b}3^{-i}\le 3^{-i}/2\), indexing odds from one. Thus the unread variable is uniform on the octave beginning at \(W=Y/2^b\), up to \(O(1)\) endpoint shifts even after reducing the constant modulo \(q=3^g\). The ambient physical octave begins at \(X=qW\). Apply P13 Proposition 1 with the weight \(q{\bf1}_{n\equiv T^b(r)\bmod q}\) and \(t=\lfloor(\log_2W)/2\rfloor\). Uniformly on all chosen successful cylinders,
\[
 \Pr(f(T^b(v))=1\mid r)\ \ge\
 d_--C\sqrt{\log(2q)/(1+\log W)}-o(1)
                 \ \ge\ d_--C'\sqrt{\eta}-o(1)
\]
for \(0<\eta<1/2\). Indeed \(2^t q/X\ll W^{-1/2}\); rounding or translating cofactor endpoints by \(O(1)\) costs \(O(1/W)\). Lower octave density applies uniformly since \(X\ge W\to\infty\). [Weaver, *Conditional clocks and source couplings for Collatz synchronization*, v1, Proposition 1](https://rstation.ai/problems/collatz/papers/13/v1)

Choose fixed \(\eta>0\) with \(C'\sqrt\eta<d_-/2\) and multiply this lower bound by (3). All physical paths keep their mark through the fusion date. This proves (1). Formula (3) itself holds for every fixed \(\eta\in(0,1)\).

## Scope for square inputs

An unconditionally tight square-trajectory grade window can have an exceptional mass larger than the positive supply in (1). The [prime-square fixed-target proof](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) supplies the additional uniformly positive good fraction on every square-parameter interval mapping to one base \(v=\lfloor\alpha_0 n^2\rfloor\), using a separate local conditional clock and prime sieve. Combining these independent lower estimates gives a positive lower parameter proportion of prime squares in every fixed mark of positive lower octave density.

The rectangular estimate and bounded-particle proof are written mathematical deductions from the named inputs. The coalescing path theorem, upper scalar bound and odd-progression estimate are source-qualified. No local Lean formalization of (1) or (3) is claimed.
