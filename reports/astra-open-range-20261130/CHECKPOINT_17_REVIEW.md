# Final-checkpoint review: subquadratic synchronization and the remaining mass comparison

**VERIFIED at the stated source-qualified written scopes. Collatz remains open.** The coordinator reconstructed the new arguments independently. Explorers B and C also independently reconstructed and then read the complete subquadratic synchronization manuscript. No new Lean or finite-computation claim is made in this checkpoint.

Parent: PR225 at 51119aaf5548374f63b8a8f8e87c42da9edb4977, tree 014e9ded35904dff632547c45ceaaa500df983d3.

| Reviewed file under research/astra-open-range-20261130 | SHA-256 |
|---|---|
| explorer_a/SUBQUADRATIC_RECTANGLE_SYNCHRONIZATION.md | d8566c0006facaeb78ce0bf8dcdb9f601fd48c03485e64d6ac5e50b8313f54b1 |
| explorer_b/SQUARE_GAP_PURITY_PULLBACK.md | 979ffe0b7961585c7c44f05ff2bfa602bb326569feb9a7c73d1e95c4ceae0704 |
| explorer_c/POWER_LOSS_FOR_OWN_HEIGHT_FIRST_LANDING.md | 7e3d04fc387566e9d7b642c191498347eb3fe612d7fe5b982605ce4deb358cba |
| explorer_a/FORCED_SUPERDIFFUSIVE_FUSION.md, priority addition | 92e79b8aa05800d851fac808a0675ebf9c896096f8bf812bbd6f78af732f2fde |

## 1. A synchronization cylinder of length below a quadratic power

**Claim verified.** There are absolute \(\delta>0,C\) such that every affine rectangle \(3^ev+c\), \(0\le e\le H\), \(0\le c\le e^H\), has one binary prefix of length at most \(CH^{2-\delta}\) on which all physical states and effective grades agree at the terminal date, on every positive completion.

The centered residual must be measured against the original source, not against the state chosen for a later pair. At a prefix \(v=r+2^jz\), the label \(3^{q_i}z+c_i\) has
\[
R_i=c_i-3^{q_i}r/2^j.
\]
Substitution of the next source bit gives exactly \(R_i'=(3^bR_i+b)/2\). Since each coefficient on the unread tail is odd, each individual departure bit is fair conditional on any preceding common prefix. Dependence between different arms is harmless for the marginal moment argument.

The pinned packing recurrence and scalar nonfusion tail at \(j=\lceil H^{2-\delta}\rceil\), after an \(O(H)\) burn, give a prefix with at most \(M_0=O(1+H^{\delta/2})\) labels, diameter \(O(H)\), and all \(|R_i|\le H^{10}\). The diameter estimate is the earlier neighbor/simple-walk/Fatou argument. The residual cap follows from the expected sum of square roots, bounded by \(O(H+j)\).

For \(J\) remaining labels, an adjacent grade pair has gap \(d\le D/(J-1)\). Its integer relative offset is \(R_{\rm hi}-3^dR_{\rm lo}\), with logarithmic magnitude \(O(d+\log H)\). The exact valuation forcing from checkpoint 16 reaches equal grades in \(O(d)\) dates. At the tie the original variable cancels. The deterministic equal-slope words in [Paper 212](https://rstation.ai/problems/collatz/papers/212), inspected directly by the coordinator, merge the pair in \(O(\log(2+|b|))\) more dates. Their even-offset update halves; their two-step odd-offset update contracts by at most \(5/6\) once the magnitude is at least three; magnitude one has a three-step merger.

During the forced word every residual is at most \(H^{10}\exp(O(d+\log H))\). A fresh suffix of \(O(d+\log H)\) fair bits restores the same cap simultaneously with positive probability, since
\[
\mathbb E\sqrt{|R_i'|}\le\chi\sqrt{|R_i|}+C,\qquad
\chi=(2^{-1/2}+(3/2)^{1/2})/2<1.
\]
After the contraction, the union bound is \(O(M_0H^{-5})<1\). Selecting one successful reset word preserves a finite cylinder. Previously fused labels stay fused.

The total cost, and hence the diameter increase, of one round is \(O(D/(J-1)+\log H)\). The strictly decreasing survivor count produces the product
\[
\prod_{k=1}^{M_0-1}(1+C_4/k)\ll(1+M_0)^{C_4},
\]
instead of the exponential product in the earlier sequential construction. All constants were fixed independently of \(\delta\). Choosing \(\delta\le1/2\) with \(1+C_4\delta/2<2-\delta\) makes the cleanup no larger than the initial \(H^{2-\delta}\) horizon. Small \(H\) is absorbed by the existing finite-pair fusion construction.

This is a genuine finite ordinary prefix, not a statement that a Haar-generic infinite trajectory converges. An elementary linear calibration, also reconstructed, gives the lower bound \(\lfloor H\rfloor+2\lfloor H/\log2\rfloor\) for every synchronizing word: the offsets cover a full binary period, so one arm has zero and another all-one departures for the initial \(j=\lfloor H/\log2\rfloor\) dates, leaving a gap \(\lfloor H\rfloor+j\) to remove at speed at most one.

## 2. Stretched-exponential purity at every fixed power length

**Claim verified.** For some absolute \(\sigma>0\), every positive-lower-octave-density mark invariant above a fixed boundary has \(X^{1-o(1)}\) centers in each sufficiently large octave with unmarked fraction at most \(\exp[-(\log X)^\sigma]\) on every interval containing the center of length at most \(X^\gamma\), for each fixed \(\gamma<1\).

Set \(L=\log X\), \(S=L^\sigma\), \(H_1=\sqrt{LS}\), with \(\sigma<\delta/(2-\delta)\). Then \(H_1^{2-\delta}=o(L)\). A synchronized rectangle at a terminal scale \(Y=X^{1-\gamma+o(1)}\) occupies one prefix cylinder of length \(o(\log Y)\). Its unread cofactor still spans \(Y^{1-o(1)}\) values, and the local progression law applies to its modulus \(3^k=Y^{o(1)}\). This reads the prescribed mark on a fixed positive fraction of that cylinder.

The per-cell trajectory estimate correctly replaces the old polynomial carry budget by \(K=\lceil\exp(DS)\rceil\). The compression leaves at most \(K^\theta\) candidate states, with fixed \(\theta<1\). The two exceptional terms are
\[
O(L^2K^{\theta-1}),\qquad
O(K^\theta L\exp(-2B_0^2S)).
\]
Choose \(D\), then \(B_0\), to make both smaller than any prescribed \(\exp(-AS)\). The burn costs \(O(S)\), and complete blocks remain much longer than \(S\); their negative-drift suffix resets the same budget. The accumulated grade error is \(O(S\log L+\sqrt S\sum\sqrt h)=O(H_1)\). A fixed larger central margin closes the induction.

The real monotone grid gives a bounded likelihood for every residue test inside each full source cell, with no additive discrepancy that could overwhelm the rare event. Taking the polynomial candidate union before following the actual path is valid. The final unexamined \(H_1\) dates cost only \(\exp(O(H_1))\) in carry, as allowed by the rectangle.

Each selected cell has impurity at most \(\exp(-3S)\). The weak maximal inequality removes only \(O(\exp(-2S))\) of its centers at threshold \(\exp(-S)\); boundary strips are smaller still. The selected cells have total length \(X^{1-o(1)}\).

This does not prescribe the labels of their square roots. A vanishing fraction of selected locations is permitted by the statement.

## 3. Conditional purity pullback and its exact scale boundary

**Claim verified.** Under \(f(u)\le f(u^2)\), the marked odd-unit density in either folded square-root preimage of \(J\subset[Y,2Y]\) is at most \(C(\log Y)^D p(J)+C/|I|\).

For the fold \(\sigma=0,1\), the second actual inverse row from checkpoint 15 is used at the literal total \(\ell-\sigma\), with its same odd depth \(g\). Its moderate deviation remains admissible. Multiplying the resulting odd source by \(2^\sigma\) places it in the same preceding square gap by the identical real formula. Different observed endpoints have disjoint source rows at that one common total; different roots have disjoint scaled gaps. Each marked root therefore charges \(cm2^{-\sigma}/(\log m)^D\) distinct marked odd units in \(J\). At most two boundary root sites are lost.

After \(t\) fixed pullbacks the width is comparable to \(2^{-t}H Y^{2^{-t}-1}\). For \(H=Y^\kappa\) this supports the stated purity deduction only while \(\kappa>1-2^{-t}\). Beyond that range the boundary term alone controls the estimate. No long circle-mixing argument follows. The comparison premise remains unproved. The final pointwise refinement also checks: at a stretched-pure center, an interval of length \(O(\sqrt X\exp(c(\log X)^\eta))\) contains the normalized preceding gaps of all unit roots within \(\exp(c(\log X)^\eta)\) of either folded square root. Its total marked mass is smaller than a single marked root's \(\sqrt X/(\log X)^D\) quota. Those odd-unit root neighborhoods are therefore entirely unmarked under the same one-way premise. Finding an opposite marked root there remains open.

## 4. A fixed-power loss in the all-clock first-arrival ratio

**Claim verified.** There are absolute \(\tau,\delta>0\) and \(\gg Y^{1-\delta}\) known convergent odd-unit roots in each large octave with own-height first-arrival atom at most \(Cy^{-\tau}\) times full predecessor density.

The coordinator re-read the exact pinned FS-016 statement and proof, the ordinary one-arm clock, and the primary relative landing law [Paper 12, §6, (15)](https://rstation.ai/problems/collatz/papers/12). That law is uniform over every bounded test and every source octave beyond the cutoff's power \(1001/1000\).

For \(W=\exp(Y^\eta)\), the one-arm clock reaches \(2Y\) in \(O(Y^\eta)\) dates outside mass \(O(Y^{-30\eta})\), after choosing \(\eta G(30)<1/2\). The ramp family has size \(\asymp Y^{1-10\eta}\) and density floor \(d(y)\gg Y^{-1+10\eta\log_3(3/2)}\). FS-016 removes fewer targets and bounds every subsequent selected first hit from a state at most \(2Y\) by \(O(\log Y)\) dates.

The single test \(G_S\) counts the selected own-height landings after first passage through \(2Y\), and is bounded by \(O(\log Y)\). The short-clock strip bound gives expectation \(O(|S|Y^{-1+2\eta})=O(Y^{-8\eta})\). Charging the clock failure once to this test is essential.

At the much higher cutoff \(r=\lfloor W^{1/\alpha}\rfloor\), use the bounded nested test \(G_S(\operatorname{Pass}_{2Y})/(J_0+1)\). Nested passage is an exact identity, including zero on failures. The primary relative law compares its expectation at \(W\) and every \(W'\ge W\), with absolute remainder \(O((\log Y)Y^{-30\eta})\). Letting \(W'\) tend to infinity and applying a finite-sum pigeonhole gives
\[
\tau=(10\log_3(3/2)-2)\eta>0.
\]

The extension imposing \(h=\lfloor\eta\log_2Y\rfloor\) consecutive initial odd climbs also checks. The transformed unit class has modulus \(3^{h+k+1}\); the explicitly reduced \(\eta\) keeps it within the row-floor range and keeps \(11\eta<1/20000\). The resulting family has size \(\asymp Y^{1-11\eta}\), main expectation \(Y^{-9\eta}\), and the same ratio exponent. These roots climb to height comparable to \(y^{1+\eta\log_2(3/2)}\) before eventually descending to one.

Thus an initial long climb cannot replace the requirement that a target be a minimum of its entire future. At an actual future minimum, the first-arrival atom equals the global-minimum atom. A subpower lower ratio along an unbounded sequence of future minima on an escape ray would contradict the cited fixed-barrier power tail, whose external Lean verification was not rebuilt here. That lower ratio remains open; this observation does not treat additional cycles.

## 5. Priority, evidence, and the handoff

The addition to the earlier forced-fusion note properly credits Papers 212 and 225 for finite pair words and mixed-move steering. The new uniform valuation cost, nearest-gap reset, family exponent and ordinary impurity rates are separately scoped. The all-branch priority audit is a discovery aid, not an exhaustive novelty certificate.

The final scientific handoff distinguishes the complete locally compiled conditional square criterion, the 46 selected local Lean roots plus two PR224 replays, source-qualified written analysis, and external-only formal verification. No mathematical claim is certified merely by the repository gate. The final frozen checkout is subjected to all eleven integrity and bounded-regression commands before publication; its exact published head and tree are recorded in the PR.

Explorers B and C also checked the final handoff against their result scopes. Their shared correction makes the bounded-gap target range explicit: targets are prime to three and restricted to the theorem's polynomial range of the prime parameter. The current handoff includes that correction.

Explorer A also checked final handoff sections 2 and 4–6 against the primary notes and reported no remaining scope correction. The requested nine-hour research interval ended at 2026-11-30 07:43:10 UTC; final packaging and publication checks followed.
