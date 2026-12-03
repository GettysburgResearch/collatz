# Every nontrivial positive ordinary cycle has odd spread strictly greater than three

Let \(s>1\) be the least odd site and \(M\) the greatest odd site of a nontrivial cycle of the positive integer Collatz map. Then
\[
                                      M>3s .
\]
The odd period and the individual valuations are unrestricted. The direct proof uses the published ordinary verification below \(2^{71}\), a [finite-height calculation](LONG_EXACT_FOUR.md), the [continued-fraction verification](../cycles/LONG_CLOCK_EXCLUSIONS.md), and a [single-profile cycle clock](../coordinator/SINGLE_PROFILE_CYCLE_CLOCK.md). The clock proof gives \(s<2^{400}p^{5.0564}\) at the required odd periods \(p\). It uses the weighted integral and prime-deletion profile of Woods and collaborators, with published explicit prime estimates of Broadbent, Kadiri, Lumley, Ng and Wilk. Woods' stronger [all-height two-logarithm theorem](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) supplies \(s<2p^{5.055}\) as an alternative. Convergence for every starting integer remains open.

The [earlier asymptotic theorem](ANCHORED_SIXTH_DIFFERENCE.md) allows exceptions below three. Here an effective signed-digit code and a finite contradiction on the common native labels of five successive steps exclude the entire residual set. Both the Boolean formula and its 1,266,428-byte compressed proof are reproduced below.

## The shared physical hypothesis

Suppose \(M<3s\). The [effective rank analysis](../coordinator/EXTREME_RANK_MASKS.md) provides \(M>2.94s\), \(p>2^{33,554,432}\), \(p^2<s\), and a [common rank chart](RAW_TERNARY_CHART.md). The relative placement of the maximum \(k\) ranks below \(3s+1\) has \(k\ge1\). Only this lower bound on \(k\) is used in the Boolean calculation. The case \(M=3s\) is impossible separately: every odd cycle site is a ternary unit, as every odd transition outputs a unit modulo three.

Take the following ten products \(Q(T)=\prod_{a\in J}(T^a-1)\):

| Degree | Strides \(J\) |
|---:|---|
| 10 | 1, 1, 2, 3, 3 |
| 11 | 1, 1, 2, 3, 4 |
| 12 | 1, 1, 2, 3, 5 |
| 15 | 1, 2, 3, 4, 5 |
| 17 | 1, 2, 3, 4, 7 |
| 18 | 1, 2, 3, 5, 7 |
| 19 | 1, 2, 3, 5, 8 |
| 19 | 1, 3, 4, 5, 6 |
| 20 | 1, 3, 4, 5, 7 |
| 20 | 2, 2, 4, 6, 6 |

For each product of degree \(d\), use the binary octave whose cutoff lies exactly \(d\) ranks before \(2s\). Write \(E\) for spatial shift, \(Z,c\) for the true integer labels and their tags, \(H=Q(E)Z\) and \(d_c=Q(E)c\). On edges with winding \(m\), \(2^mH'=3H+d_c\). The coefficient masses on each side are at most six, so \(|d_c|\le6\). All unwrapped tags needed by this stencil are one or two. Beyond the rank of \(M\) they are forced two, giving \(d_c=0\) and \(4\mid H\). Write \(q=A-p\) for the rotation. A winding-one arrival can fail the forced-two test only if its source has rank between zero and \(d-k\), inclusive. These bounds follow from the ranks \(d\) of \(2s\) and \(q+d-k\) of \(M\) in this octave.

The [general fifth-order code](../edits/JOINT_FIFTH_MASKS.md) and [its fourth-difference construction](FOURTH_DIFFERENCE_CODE.md) establish the following implication for each of the ten products. On the fixed high arc \(.80<r/p<.90\) put \(V_r=Z_r+4c_{r-q}\). If \(Q(E)V\) has one weak sign on the entire arc, no such narrow cycle exists. The nonpositive case contradicts the geometric fifth-difference main term; the nonnegative case gives enough distinct fourth differences in too few possible digit words. The last, doubled product also satisfies that argument by restricting to its stride classes, as explicitly verified by the general code.

For the direct clock, put \(l=\log_2p\). The fourth differences obey \(|X_a|\le120s(a/p)^4+16p\), so their true diameter is at most \(a^4D\) with \(D=256\cdot2^{400}p^{1.0564}\). The common code length satisfies \(n\le(1.0564l+409)/1.584+2\). The general fifth-order code would require
\[
            l-56<1+4\cdot14422+2.556(.585028n+2).
\]
At \(l=33,554,432\) its left side exceeds the upper bound for the right side by more than 33,621 bits. The difference grows linearly thereafter, as verified by the [rational clock replay](../coordinator/check_single_profile_clock.py). The direct estimate therefore gives the one-sign contradiction for every product above.

## Necessary exits on a five-edge block

Use checkpoints at arrivals from winding one, omitting all arrivals whose source rank is between zero and \(d-k\). At retained checkpoints write \(H=4g\). Away from the omitted arrivals successive checkpoints have either windings \((2,1)\) or \((2,2,1)\). In the first case, \(8h=9g+v\) at the next checkpoint, with \(|v|\le6\). In the second case \(32h=27g+3u+4v\), \(|u|,|v|\le6\). Both transitions preserve \(g\le1\). In the second case only \(g=1,h=2\) could have violated it, and \(3u+4v=37\) has no solution with those bounds. They also preserve \(g\ge-1\) by negation.

Skipping a possible exceptional arrival joins two regular-length blocks. Around its source \(S\), the five chronological windings from checkpoint \(F\) through \(E_0,S,U,B\) to checkpoint \(C\) are
\[
                         (2,2,1,2,1).
\]
Indeed the source fraction is between zero and \(20/p\); its two preceding fractions are near \(1-q/p\) on the winding-two side and \(2-2q/p\), and after the near-\(q/p\) exceptional arrival the next winding-one source has fraction near \(2q/p-1\). Here \(.58<q/p<.59\). The two retained endpoint ranks lie far above the maximum's rank and carry only tag two. In particular separate skipped arrivals never coalesce into a longer skipped block.

For a fixed product, some such five-edge block must carry \(g\le1\) to \(h\ge2\). Otherwise the entire circular checkpoint calendar preserves the set \(g\le1\). Either every checkpoint then belongs to that set, or all checkpoints have \(g\ge2\): once the set is entered it cannot be left. On the high arc used by the code, the two ordinary forced endpoints satisfy \(8h=9g+u\), \(|u|\le6\), and a direct substitution gives \(Q(E)V=36(h-g)\). If \(g\le1\), then \(h-g=(g+u)/8\le0\) by integrality. If \(g\ge2\), then \(h-g\ge0\). Either conclusion violates the preceding code implication. Applying the same argument to \(-H\) shows that a five-edge block must also carry \(g\ge-1\) to \(h\le-2\). Different products and different signs may choose different cuts. If no exceptional block exists the same argument already gives the contradiction.

## Common tags and the three possible transitions

Index positions \(y\) across the source row relative to \(2s\), with \(y=0\) at \(2s\). The true maximum on the following arrival row occurs at \(y=-k<0\). On the four rows \(E_0,S,U,B\), let \(e_y,z_y,a_y,b_y\) be the respective tags minus one. They are Boolean. Below \(2s\) every source label is odd, and above the true maximum every arrival label is even. We use only
\[
                         z_y=0\ (y<0),\qquad a_y=1\ (y\ge0).
\]
Even the actual endpoint bits \(z_0\) and \(a_{-k}\) are left free wherever these two conditions permit. The rows are the same physical integers for every product: relative to \(s\), their limiting folded locations are \(8/3,2,3,9/4\), with the forced endpoints near \(32/9,27/8\). Comparing the \(d\)-before-\(2s\) octaves shifts the base rank by a constant. Every source offset needed by a cut in that octave lies at or above its cutoff; all other four rows are strictly inside the common octave around these locations. Thus no new independent copy of any tag is introduced when the stencil changes.

For a cut \(D\) and \(Q=\sum_j w_j T^j\), write \(d_E=\sum_jw_j e_{j-D}\) and likewise \(d_S,d_U,d_B\). Allow every \(1\le D\le d\), a superset of the actual \(k\le D\le d\). The larger-than-three transition is governed by \(L=3d_S+2d_U\). Because \(\sum w_j=0\), one may express the second term using \(-2(1-a_y)\). It follows that for each sign \(\sigma\)
\[
 \sigma L\le \sum_{j\ge D}\max(0,3\sigma w_j)+\sum_{j<D}\max(0,-2\sigma w_j)\le20.
\]
The last inequality is verified directly for every displayed product and cut.

At a positive exit the intermediate values are exactly
\[
 H_{E_0}=3g,\quad H_S=(9g+d_E)/4,\quad H_B=(9H_S+L)/8,\quad 4h=(3H_B+d_B)/2.
\]
If \(g\le0\) then \(H_S\le1\), \(H_B\le3\), and \(4h\) cannot reach eight. Therefore \(g=1\). We now have \(H_S\le3\) and \(H_B\le5\); a positive exit needs \(H_B\ge4\) and has \(4h=8\). If \(H_B=4\), then \(d_B=4\) and \((H_S,L)\) is \((2,14)\) or \((3,5)\). If \(H_B=5\), then \(d_B=1\) and \((H_S,L)=(3,13)\). Consequently the possibilities for the three signed digit aggregates are precisely
\[
                (d_E,L,d_B)\in\{(-1,14,4),(3,5,4),(3,13,1)\} .
\]
A negative exit requires the negation of one of these triples.

## Finite refutation

The [generator and replay](check_five_edge_seam.py) constructs four globally shared Boolean rows over \(-20\le y<20\). For each product and each sign it requires at least one cut attaining one of the three triples above. A weighted sum equality is encoded by conditioning on its first free bit. A node with target \(u\) has children with targets \(u\) and \(u-w\) if the first bit has coefficient \(w\). The four elementary clauses make its variable equivalent to that conditional expression. Each candidate witness implies the three necessary equalities; each product and sign requires at least one witness. Any actual system of physical tags necessarily extends to a satisfying Boolean assignment.

The resulting 24,950-variable, 90,425-clause formula has SHA-256 `e08ce5c1e511d1b3eeb61dc8d63cff27cbd65b3ee29eca56464eb90309b5305c`. Its [supplied proof](five_edge_seam.rup.xz) derives the empty clause by 128,937 reverse unit propagation additions. At each addition the [standalone checker](check_seam_rup.cpp) temporarily negates every literal of the proposed new clause and obtains a contradiction by ordinary propositional unit propagation. The empty last clause therefore proves there is no assignment. The proof payload is 1,266,428 bytes and its SHA-256 is `e6924409d45f84e2ac2cdb9b0ce4295cf6de3cf98d033706bf47cfe34c2cc6b1`.

From the repository root run `python -O -B research/ordinary-20261202/creative/check_five_edge_seam.py` with a C++17 compiler. The included proof suffices without a SAT solver. For an independent checker, use `--write-cnf formula.cnf`, decompress the proof as plain text, and give both files to [DRAT-trim](https://github.com/marijnheule/drat-trim/tree/2e3b2dc0ecf938addbd779d42877b6ed69d9a985). The original CaDiCaL trace was independently checked by DRAT-trim and its generated LRAT trace by `lrat-check`; all 7,368,009 core resolution steps used reverse unit propagation, with no RAT lemma. A separate direct integer formulation feeding all four rows into the uncombined five-edge equation was also infeasible at each of the final five positions. This proves the claimed strict spread.
