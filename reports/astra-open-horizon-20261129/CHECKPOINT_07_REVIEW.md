# Checkpoint 7: protected arms, matched landings and native product clocks

**Coordinator review, 29 November 2026. The nine-hour pass remains active. Collatz is unresolved.**

The [targeted-arm theorem](../../research/astra-open-horizon-20261129/explorer_b/TARGETED_LEAST_ANCESTOR_ARMS.md) combines properties that a finite obstruction argument must now accommodate simultaneously. The source is a positive ordinary integer; its chosen odd trajectory rises for a logarithmically growing number of prescribed steps; it is the actual least positive ancestor of every displayed waypoint, with no bound on competing clocks; and the trajectory subsequently reaches any specified fixed odd ternary unit. In particular, all these properties occur inside one fixed, known terminating predecessor cone whose entire precursor set is above an arbitrarily prescribed floor.

This is a source-qualified written theorem. Its main input is the earlier common ternary screen for the expanding word family, together with the exact-total arithmetic-progression floor. The new work targets the endpoint without losing the true least-ancestor property. No fixed integer is shown to sustain the arm forever.

Two complementary packets count matched first landings across ordinary cuts and transport exact product clocks on actual inverse rays. The latter overcomes the fixed-root conditioning issue in unbalanced ranges, and also proves a necessary deadline explaining the remaining balanced obstruction. All three packets retain their explicit ordinary-integer and infinite-tail boundaries.

## Exact claim and quantifiers

Let the valuation language consist of 80 initial ones, followed by arbitrary concatenations of the blocks \(1\) and \(2,1,1\). There is an absolute \(\kappa>0\). For each fixed positive odd ternary unit \(b\), every sufficiently large \(X\), every \(k\le\kappa\log_2X\), and every permitted prefix of odd length \(k\) and total valuation \(S\), at least
\[
c_b X/2^{S+1}
\]
odd sources \(r\in[X,2X]\) follow that prefix, have \(r\) as the least ordinary ancestor of each \(U^jr\), \(0\le j\le k\), and subsequently visit \(b\). From the last waypoint \(y=U^kr\), the first odd hitting clock of \(b\) is
\[
\frac{\log(y/b)}{\log(4/3)}+O_b(\sqrt{\log X}),
\]
and the additional shortcut clock is twice that principal term with the same error scale.

Both the proportion and the onset may depend on the fixed target. The word language and \(\kappa\) are absolute. The source \(r\) can change with the scale, word and length. No passage to one positive integer with an infinite prescribed valuation word is asserted.

## Reconstructing the targeting argument

I checked the complete pinned versions of the common-screen and all-clock deletion arguments at b1515a40078e41c3be2862eaf53b62f1b42dff2e, respectively in research/fixed-floor-shells/CANTOR_COMPLETIONS.md and QUANTITATIVE_PRESSURE.md, and the exact-total floor at 4f33ecc2de6f0ccf605a68c28da5abea0348e47b, research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md, equations (4)–(5).

The analytical floor retains a bounded real intercept, an exact total valuation, the full requested ternary conductor and the specified ordinary target. Its written proof and named external dependencies remain inputs.

### An interior interval and a first hitting clock

Choose a fixed nonperiodic odd unit \(a>100(F+1)\) with one odd transition to \(b\), where \(F\) is the real-intercept bound from the floor. Such parents are unbounded, and at most one can lie on the cycle through \(b\). Nonperiodicity makes sources reaching \(a\) at different odd depths distinct. A path through \(a\) followed by \(b\) also cannot have visited \(b\) earlier.

For large \(Y\), take odd depths in a window of width \(c_0\sqrt{\log Y}\) about
\[
n_*=\frac{\log_2(Y/a)}{2-\log_2 3}.
\]
At a positive proportion of these depths, an integer total \(s\) makes \(2^sa/(3^nY)\) lie in \([1.30,1.40]\). Irrational rotation supplies uniformly bounded gaps in the depth variable. A small \(c_0\) puts these totals inside \(|s-2n|\le\sqrt n\). The choice of \(a\) places the actual source, including its intercept, in \([5Y/4,3Y/2]\).

For every class modulo \(3^h\), with \(h\le\delta'\log_2Y\), each working depth supplies \(\gg_bY/(3^h\sqrt{\log Y})\) sources. Summing disjoint depths gives \(\gg_bY/3^h\). The one-step passage to \(b\) changes both clocks only by target-dependent constants. Thus the clock claim concerns the first physical hit of \(b\).

### The complete conductor cost

For the initial word,
\[
y=P(r+D_w),\qquad P=3^k2^{-S},\qquad 0\le D_w<2.
\]
The binary prefix is one odd class modulo \(2^{S+1}\). Restricting further to \(r\equiv z\pmod{3^L}\) maps bijectively to one odd endpoint class modulo \(2\cdot3^{k+L}\): increasing the original high parameter by \(3^L\) increases the endpoint by \(2\cdot3^{k+L}\). The endpoint floor must therefore pay \(k+L\), not just \(L\).

Set \(Y=PX\). The interior endpoint interval pulls back into \([X,2X]\) for large \(X\). A sufficiently small \(\kappa\) ensures \(k+L\le\delta'\log_2Y\), uniformly in the word, after \(L\) has been fixed. The count per ternary class is
\[
\gg_b\frac{Y}{3^{k+L}}=\gg_b\frac{X}{2^S3^L}.
\]
No independence between the growing binary prefix and the target cone is assumed.

### Retaining the unrestricted minimum

The common infinite ternary passing set has additive Haar mass greater than \(0.012\). Take a compact subset \(K\) with mass still above this number, then a fixed finite union \(V\) of depth-\(L\) trit classes containing \(K\), with excess mass below \(\eta\). Choose \(\eta\) in terms of the fixed target proportion, then \(L\), then let \(X\) grow.

Targeting all classes in \(V\) supplies at least \(\gamma_b|V|X/2^{S+1}\) candidates. The short-competitor passing set at
\[
M_X=\lceil0.51\log_2X\rceil
\]
contains \(K\). Its complement within \(V\), counted on the original binary progression, removes at most
\[
\eta X/2^{S+1}+O(3^{M_X}).
\]
This is an absolute upper deletion, so it remains valid after targeting. Choose \(\eta<0.003\gamma_b\). The discrepancy is negligible because \(3^{M_X}=X^{0.51\log_2 3+o(1)}\) and \(S\le2k\).

I also checked the earlier integer-gap comparison. Every nonidentity allowed competitor has relative slope \(\rho>1\), with \(1-\rho^{-1}\ge(3^k2^{M_X})^{-1}\). Its source is at least \(\rho(r-(3/2)^{M_X})\). Since \(3^{k+M_X}<X\), it is strictly larger than \(r\). Exact cancellations return \(r\).

FS-016 controls every arriving clock from smaller ordinary sources outside a power-sparse set of targets. The affine source-to-waypoint map is injective at each fixed prefix. Summing over waypoints and target shells removes at most
\[
O\!\left((1+\log X)^2[4X(3/2)^k]^{1-1/20000}\right).
\]
For \(\kappa\le10^{-6}\), this is \(o(X/2^{S+1})\). This deletion too is unconditional on the target selection. Thus every competing positive source and every arrival date are included.

## A high-floor terminating cone and arbitrary finite templates

For an arbitrary fixed \(M\), the direct parents \(b_j=(4^j-1)/3\) of 1 supply a fixed nonperiodic unit \(b\) whose entire precursor set avoids \([1,M]\). Each integer at most \(M\) either never reaches 1, and hence cannot visit a \(b_j\), or has a finite transient path to 1 and visits only finitely many such parents. This selection does not assume convergence of all starts below \(M\).

The precursor indicator of \(b\) fails invariance at exactly one shortcut departure, that of \(b\), and has positive natural density under the fixed-target input. All the quantitative arms lie in this one terminating cone. The simple-path occupation bound makes their first-hit corrections uniformly close to one as the floor grows; their homogeneous heights have exact rank in \(b\,2^{\mathbb Z}3^{\mathbb Z}\).

A separate elementary statement transplants any finite acyclic family of actual shortcut paths with a common terminal vertex \(y_0\) into this same cone. If \(K\) is the largest remaining odd depth, the direct parents
\[
a_j=(2^{e_0}4^jb-1)/3
\]
run through every class modulo \(3^K\), by \(v_3(4^d-1)=1+v_3(d)\). Choose arbitrarily large \(a_j\equiv y_0\pmod{3^K}\). A vertex \(v\) at remaining shortcut length \(t\) and odd grade \(q\) becomes
\[
v'=v+2^t(a_j-y_0)/3^q.
\]
Every edge and clock is preserved. Acyclicity gives a consistent remaining word at each shared vertex. Distinct affine vertex lines collide at only finitely many target values, which can be excluded. All transplanted vertices lie above the floor because they belong to the selected cone.

This finite-template statement does not itself preserve least-ancestor status. The quantitative theorem supplies that stronger property only for its stated expanding language.

## Matched first landings on both sides of an interval

The [paired-landing theorem](../../research/astra-open-horizon-20261129/explorer_a/PAIRED_FIRST_LANDINGS_AT_CUTS.md) supplies a positive fraction of actual sites in two separated shoulders around almost every center. Each left site is paired with a distinct right site, and both first enter a common low odd range at the same target and the same two clocks. This is an unconditional construction of pairs under its named analytic input; it does not assume the shoulders are monochromatic.

For \(H,N/H\to\infty\), the exceptional number of integer centers in \([N,2N]\) is
\[
O\!\left(N\{\exp(-c\sqrt{\log H})+(H/N)^c\}\right).
\]
At every other center there are \(\gg H\) site-disjoint pairs, using \(\gg\sqrt{\log H}\) different central odd depths. Each of those depths has \(\gg H/\sqrt{\log H}\) sites on each side reaching one common target at most \(\lceil4N/H\rceil\). Allowing repeated sites, the ordered-pair count is \(\gg H^2/\sqrt{\log H}\). For \(N/H\) in any fixed compact interval above a sufficiently large absolute constant, every center eventually works.

### Exact path construction

I opened the primary statement of [Weaver 12, Lemma 13, equation (39)](https://rstation.ai/problems/collatz/papers/12). It retains a fixed ternary target cylinder, a bound on every internal real multiplier, a bound on the total real intercept and a central exact total valuation. The normalization is an unrenormalized geometric probability. These are exactly the properties required by the new construction; the primary analytic proof is a written external input.

Two fixed large first inverse exponents, congruent modulo the order of two at the required ternary precision, send the same odd target into that cylinder. The exponents are separated sufficiently that their complete normalized offsets fall in two disjoint small intervals. A target lying slightly to one side of the normalized cut then puts one entire bank to its left and the other to its right.

At depth \(d\), set
\[
s_d=\lceil d\log_2 3+\log_2 H\rceil,\qquad
h_d=2^{s_d}/3^d\in[H,2H).
\]
There are \(\asymp\sqrt{\log H}\) central depths. The retained floor contributes \(\gg H/\sqrt{\log H}\) sources in each bank at a favorable depth. The large first inverse move, together with the retained internal multiplier bound, keeps every previous odd state above the common threshold. Thus different depths use different sites, including when a landing target is periodic.

The first version needed a wording clarification: this argument first identifies the first **odd** landing. In the last halving run an even value can cross the threshold earlier. The corrected packet also identifies that common first shortcut landing: if the odd target is \(y\) and \(j=\lfloor\log_2(Y/y)\rfloor\), both paths first enter at \(2^j y\), at shortcut time \(s_d-j\) and unshortened time \(s_d+d-j\). Every earlier complete run stays above the threshold. The same-clock conclusion is therefore preserved for either first-passage convention.

### Frequency of favorable centers

I independently checked the conditional-digit argument. A block of consecutive depths has a common real period
\[
P=Mh_u2^{s_v-s_u}\ll H\exp(C(v-u)).
\]
On a complete period, decompose a uniform center into a uniform finite binary word and an independent residual fraction. On depths separated by a fixed constant, each success test exposes a new block of independent lower binary digits. Its odd multiplier permutes the resulting mesh, so the conditional success probability is bounded below uniformly, even after all previous tests. The martingale bound gives an exponentially small fraction of failed periods.

An inner interval in the success arc provides a margin when replacing real centers by integer centers. The incomplete-period error is \(O(P/N)\). Split the central-depth window into blocks of length
\[
K\asymp\min\{\sqrt{\log H},c_4\log(N/H)\}.
\]
The period error is then \(O((H/N)^{1/2})\). Averaging the fraction of failed blocks, then applying Markov's inequality at a fixed threshold, yields the stated exceptional rate without an additional square-root loss.

At fixed macroscopic ratios, the same tests become interval tests for one irrational rotation. Uniform interval discrepancy over a compact parameter range gives success at every center, including at a specified eligible low target.

Each matching edge forces at least one error in any assignment of opposite pure colors to the two shoulders. This controls a specified pair of nearly pure shoulders. A persistent adjacent boundary can have arbitrarily many subsidiary crossings, and the theorem does not contract that full family. In the mesoscopic range, every selected path avoids any fixed low defect, so the nonconstant visit-to-five mark remains a genuine control.

## Product clocks on actual incoming rays

The [native product-clock packet](../../research/astra-open-horizon-20261129/explorer_c/NATIVE_PRODUCT_CLOCK_STRIPS.md) begins with independent canonical positive inverse rays \(X_k,Y_l\) at specified ordinary roots. Its first conclusion is almost sure and holds for every sufficiently late pair of indices, not only for a selected subsequence or in distribution.

### A forbidden strip on the whole joint tail

For every fixed finite odd target set and every bounded odd-grade discrepancy, no sufficiently late product \(X_kY_l\) has a simple segment to those targets using an odd count within that discrepancy of \(k+l\). An analogous properness assertion holds for the absolute signed odd grade on any fixed escaping component.

The exact normalized product tends, on every joint tail, to \(B_aB_b>0\). Checkpoint 6 gives this limit an absolutely continuous law. A simple segment with bounded target and bounded odd discrepancy expresses the normalized product as a member of a fixed compact null correction carrier times a power of two and one of finitely many other scale factors. Positivity bounds the remaining power of two on any contrary subsequence. Taking a further subsequence fixes all discrete data, contradicting absolute continuity of the limit. The escaping-component assertion uses the same carrier for the limiting survival correction and the exact homogeneous rank identity.

Compactness is essential here. Merely knowing that each finite product lies in some countable dense set would not justify the conclusion. The all-joint-tail limit and a bounded discrepancy together provide the finite set of possible remaining shifts.

### Long-block transport under the fixed-root law

For \(0<\beta<\gamma<1\), let \(L\) denote the logarithmic height in a last-exit shell and \(t=\lfloor L^\gamma\rfloor\). Uniformly over \(l,r\le L^\beta\), all but an \(o(1)\) fraction of native indices in every sufficiently late shell have
\[
T^{s+t}(Y_lX_{k+r})=T^t(Y_lX_k),
\qquad s=S_{k+r}-S_k,
\]
with exactly \(r\) more odd departures on the first arm. Both paths remain at height \(\exp((1-o(1))L)\) until meeting. The exceptions may differ for different \((l,r)\); the assertion controls the worst per-pair fraction, not a single common exceptional set.

I checked the stopped parity calculation rather than treating the native word as an independent fixed-length sample. For odd binary-Haar \(u\), let \(s\) be its \(r\)-th odd-to-odd clock and let \(q\) be the product arm's odd count through that date. The exposed prefix through \(s+1\) bits is a stopping time. Beyond the initial odd bit, the parity bits of \(pu\) are centered martingale differences in the same binary-prefix filtration, because odd multiplication and the parity-coding map each permute the two fresh lifts. Optional second-moment summation gives
\[
\mathbb E|q-r|\ll\sqrt r.
\]
Removing the final product bit costs only a bounded term, and \(\mathbb E|s-2r|\le\sqrt{2r}\).

Conditional on the stopped prefix, the two ensuing arms have slopes \(p3^q,p3^r\) in the remaining binary variable. Ordering the slopes gives the existing canonical affine coupling with grade difference \(|q-r|\). The crude normalized intercept bound costs \(O(s+\log(2+p))\) inside the logarithm. The growing-gap fusion estimate therefore yields failure probability
\[
O\!\left(\sqrt{\frac{1+r+\log(2+p)}{t+1}}\right).
\]
One fixed parity of the remaining variable costs at most a factor of two. The resulting successful event is a finite native cylinder and certifies equality of both values and effective grades on every positive lift.

The transfer to actual rooted rays uses the complete bounded-test telescope in PR222, which I reread in its pinned version. Under a moderate smooth source, the shell is a subinterval of an iid tape of \(O(L)\) geometric gaps, up to a summably small error. Each word test uses at most \(r+t+1\) gaps. Splitting starts into classes modulo this length gives independent disjoint windows. Hoeffding's bound, followed by a polynomial union over all intervals, rows and block lengths, controls the selected random crossing interval. The bounded-test telescope then transfers that union event to the fixed-root inverse law, paying its positive precursor density. Borel--Cantelli, equivalence of the two nonperiodic inverse laws and finite exit from a periodic root complete the almost-sure statement.

### A necessary balanced deadline

The one-edge product comparison has a literal gap \((p-1)/2\). For two equal-clock, equal-grade traces to merge, their normalized cleared intercepts must differ by that gap. At raw length \(t\) and positive odd grade \(q\),
\[
\frac{N(w)}{3^q}
\le 2^{t-q}(1-(2/3)^q)\le 2^t/6.
\]
I independently obtained the first extremum by placing all odd departures as late as possible. The last expression is maximal at \(q=1\); grade zero cannot merge a positive gap. Thus every such product-edge fusion requires
\[
2^t\ge3(p-1).
\]
On words whose prefix counts stay within \(E\) of half their lengths, geometric summation improves the intercept bound to \(O(3^E(2/\sqrt3)^t)\). The necessary date is then at least
\[
\frac{\log p-O(E+1)}{\log(2/\sqrt3)}.
\]
For balanced factors and fair-prefix errors \(E=o(t)\), this exceeds even the combined initial binary digit lengths. The obstacle is consequently not just the constant in a probabilistic upper bound.

The horizontal and vertical native estimates live in opposite unbalanced regions of the index grid. They do not yield a crossing through its balanced region, transport along every edge, or a path from a growing product to a fixed low target. The forbidden-strip statement also applies in the standard basin.

## Verification and remaining boundary

The coordinator extracted the committed sources into a fresh temporary directory, compiled ProtectedArms.lean with Lean 4.36.0 and warnings as errors, then imported the new .olean from a separate file and checked all three root declarations and their axioms. The union of reported axioms is propext, Classical.choice, and Quot.sound.

The independent finite Python replay reproduced:

* 2,942 binary-prefix/ternary-endpoint progression checks;
* 231 transplanted graphs and 4,425 physical path replays;
* 5,153 protected waypoint/target incidences, using complete trajectories of all smaller starts through 8,192 to certify the stated finite odd-waypoint minima.

The coordinator also freshly compiled and separately imported the five selected roots in BalancedProductDeadline.lean. These cover realization of actual raw trajectories, the affine identity, the universal intercept bound and the two necessary deadlines. Their axiom union is again propext, Classical.choice, and Quot.sound. The analytic native transfer and infinite-tail assertions are not formalized by this kernel.

These tests do not certify the asymptotic density, growing-word theorem or analytical floor. [Exact coordinator receipt](CHECKPOINT_07_COORDINATOR_REPLAY.json). The cumulative number of finite/algebraic Lean roots compiled locally is now **49**.

An escaping component would demand persistence at every date along one fixed positive integer, with positive precursor mass following that same unbounded ray. No theorem here establishes or excludes that condition. The agents are continuing the closing search.
