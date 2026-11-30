# Closing checkpoint: exact ordinary constructions and the remaining physical constraint

**Collatz remains open.** This review records additions made after published checkpoint 15 at `44df72ec3b481a6ede2afe34a0eff4211a889535`. Each section states its scope; no new infinite conclusion is inferred from a finite replay.

## 1. A constant limiting power process despite strong Fourier and product statistics

Source: explorer A, `0970b8e9`, [complete comparison construction](../../research/astra-unbounded-20261130/explorer_a/FLAT_CIRCLE_MARKS_WITH_CONSTANT_POWER_PROCESS.md).

For any nontrivial Bernoulli parameter and any countable set of rotations, there are circle indicators asymptotically invariant in \(L^1\) under every integer dilation and every listed rotation. All their finite degree patterns converge to one repeated random label. Nevertheless their centered Fourier mass tends to zero uniformly on every moving dyadic annulus, their oscillatory integrals vanish uniformly in frequency on any fixed smooth monotone chart, and every fixed simple graph of pairwise factor products has the independent Bernoulli pattern law, uniformly with arbitrary bounded vertex weights.

The coordinator reconstructed the construction rather than assuming existence of approximately invariant sets. For a finite degree list, take a large box in the exponent lattice of its finitely many primes. Its multiplicative boundary under each chosen degree is arbitrarily small. The normalized cosine sum over this set has mean zero and variance one. A normalized sum of many independent copies approaches a standard Gaussian by the elementary characteristic-function expansion. Replace those independent circle variables by integer multiples of one circle variable, choosing the multipliers successively so far apart that no bounded Fourier relation can occur. Continuous upper/lower approximations to the finitely many thresholds can then be integrated exactly as under product Haar. Their boundary measures are zero because a nonconstant trigonometric polynomial has no atoms. This establishes the required finite threshold estimates on a single circle.

At the same time choose every multiplier to return near zero under all currently specified rotations. Simultaneous pigeonhole approximation supplies unbounded such choices, including for rational rotations. Separate the multiplicative frequency sets of the copies and their listed dilations. Exact orthogonality makes the squared dilation error equal the relative symmetric difference of the exponent box. Uniform continuity makes the rotation errors small in the supremum norm. Thresholding at the selected Gaussian quantile now gives the indicator invariances; the crossing error is the small threshold-band mass plus the squared-move estimate. Exhaust the countable tests diagonally.

Uniform moving-annulus decay follows from approximate doubling invariance. If one moving annulus had a fixed positive Fourier mass, each of any fixed number of its disjoint successive doublings would have essentially the same mass. The \(L^2\) error is small for each fixed doubling, since the functions are indicators and their \(L^1\) errors vanish. Parseval prohibits arbitrarily many such annuli. This also implies uniform decay of all nonconstant individual coefficients, including moving indices.

For a fixed smooth compactly supported test on a strictly monotone chart, bounded frequencies are handled by uniform smooth approximation. At large frequency the test's Fourier mass is concentrated between two fixed multiples of that frequency: outside this band, two integrations by parts use the derivative gap. The band occupies only a fixed number of dyadic annuli, so Cauchy--Schwarz and the moving-annulus estimate give the uniform nonlinear Fourier conclusion. Smoothness and the nonvanishing derivative are retained hypotheses.

For a simple graph edge, conditioning on all other vertices separates every remaining factor involving its endpoints into one bounded function of each endpoint. Fourier expansion bounds the centered edge integral by the largest Fourier coefficient. Replace each edge in turn by its mean. The restriction to a simple graph is material: another edge on the same two vertices would defeat that separation. Loops and repeated edges are not covered by this assertion.

This construction supplies no Collatz orbit and no exact ordinary component invariance. It shows that the stationary power process from checkpoint 15 may have disconnected positive-weight support under these analytic statistics alone. A physical comparison strong enough to rule out this model remains additional information. In particular independent product-table laws do not force connectivity of the same-prime power law.

## 2. Read-only comparison with the parallel square-gap programme

The coordinator fetched parallel PR225 at `95836ea73ef61280f52a2978dfa407dec1fd9426` and read its checkpoint 15 reconstruction. Its new written result gives at least \(cm/(\log m)^C\) actual odd ternary-unit sites in the preceding square gap of every sufficiently large eligible root, each sharing a physical forward state with the square of a genuine ancestor of that root. A second actual inverse row removes the earlier sparse divisibility loss. Signed pilot rows give opposite square-grade displacements with controlled carries.

The accompanying endpoint calibration preserves doubling and squaring identities, density-one forward-edge agreement, and large selected sublists in each square gap, while intentionally violating some actual interior edges. That calibration reinforces the limitation of the circle model above: exact invariance on every relevant physical path is stronger than the listed endpoint and density statistics.

These are attributed parallel written results. This checkpoint does not claim to have rerun their new Lean modules or to have re-proved their complete square-gap theorem. The three universal square roots independently rebuilt earlier remain covered by their separate local receipt. No new roots are counted here from the parallel packet.

## 3. Genuine integer Schur triples, arbitrary binary cylinders, and every large scale

Source: explorer C, `7f10145e17c08ae69cc1eb70ae3db9ffa8c7e23b`; [two-odd construction](../../research/astra-unbounded-20261130/explorer_c/ORDINARY_SCHUR_TRIPLES_WITH_SYNCHRONIZED_FIRST_LANDINGS.md), [arbitrary binary cylinders and real windows](../../research/astra-unbounded-20261130/explorer_c/BINARY_CYLINDERS_ON_ORDINARY_SCHUR_TRIPLES.md).

This addition gives ordinary positive integers throughout. Fix positive terminal integers \(n,m,n+m\), all units modulo three. For arbitrary prescribed binary and ternary classes on the first two starting coordinates, there are positive integer triples \((u,v,u+v)\) whose three actual paths first enter their respective terminal intervals at \((n,m,n+m)\), at one common raw date and common odd count. For a fixed input cylinder and ternary precision all sufficiently late common dates are possible, at one fixed common grade. The intermediate states need not add.

### Two odd departures and independent ternary residues

The starting carry identity is exact:
\[
C_1=3\cdot2^a+2^b,\quad C_2=7\cdot2^b,\quad
C_3=3\cdot2^a+2^{b+3}=C_1+C_2,
\qquad 0\le a<b.
\]
The corresponding native odd dates are \((a,b),(b,b+2),(a,b+3)\). Given unit residues \(A,B\) equal modulo three, at least one of \(7A-B,7B-A\) has ternary valuation exactly one. If both vanished modulo nine, their combination would give \(48A=0\bmod9\), impossible for a unit. Orient the first two arms accordingly. Choose \(2^b=B/7\bmod3^l\), then \(2^a=(A-2^b)/3\bmod3^{l-1}\). Both are unit discrete logarithms. The odd dates may be chosen bounded by a fixed multiple of \(3^l\), with \(a<b\).

For desired start residues \(u_0,v_0\bmod3^L\), use \(l=L+2\), \(A=2^sn-9u_0\), \(B=2^sm-9v_0\). The three starts are precisely \((2^sn-C_1)/9,(2^sm-C_2)/9\) and their sum, all integers in the required classes. At \(s\ge2\varphi(3^{L+2})+12\), the initial state on every arm exceeds \(2^D\) times its target, where \(D=b+3\) is the last possible odd date. Every positive step is at least a halving, so all states through that date exceed the target; afterwards they are proper halving ancestors. This proves strict first entry, uniformly in the terminal sizes.

One may additionally force an odd first summand by taking \(a=0\) and selecting the raw date in the residue class
\(2^s(7n-m)=21+9(7u_0-v_0)\bmod3^{L+2}\).
This yields no common factor two, not a general greatest-common-divisor-one claim. The unrestricted construction works at every sufficiently late raw date; the no-common-even-dilation construction uses a selected raw class. Grade one cannot give arbitrary marks: its additive carry equality forces the two summand carries equal, so at equal targets the two starts are equal. A ternary-divisible final target cannot have a last ordinary odd departure at all. These necessary restrictions are explicit.

### Completing every prescribed binary product cylinder

After an arbitrary depth-\(t\) binary prefix on the two sources, their three endpoints have affine forms \(A_1+3^{g_1}p,A_2+3^{g_2}q,A_3+3^{g_3}(p+q)\). The two unread integer parameters remain free. Fix a residue for the third arm with any chosen next eleven-tick grade in \(\{4,5,6,7\}\). The remaining two-residue relation is \(x+3^ay=M\bmod2048\), with possibly negative \(a\); the previously exhaustively replayed table covers all powers of three and their inverses. It therefore permits independent choices of all three grades from that set.

Raise lower total grades toward the largest, giving the largest four new odds per block and each lower arm up to three additional odds. After \(O(t+1)\) ticks the grades agree and the exact endpoint plane is \(z_3=z_1+z_2+D\), with integral \(D\). Representatives bounded by the prefix depth give \(\log(2+|D|)=O(t+1)\).

Equal eleven-tick grade-four blocks contract the displacement:
\[
D'=\frac{81D+C_3-C_1-C_2}{2048},\qquad
|D'|\le\frac{81}{2048}|D|+8.125.
\]
The maximal individual carry is exactly 8,320. After another \(O(t+1)\) ticks, \(|D|\le9\). The new finite replay enumerates all 330 grade-four carries and finds, for each of these nineteen integers, a triple with \(C_1+C_2-C_3=81D\). Those words reset the displacement exactly to zero. They are jointly legal on the plane: inverse substitution from arbitrary terminal \(X,Y,X+Y\) gives the required starting displacement and ordinary branch parities. This is more than a congruence-only reset.

The complete selected prefix now has common length \(H\), common grade \(k\), and carries \(B_1+B_2=B_3\). To obtain ordinary initial sources with desired ternary residues \(r_i\), prescribe the current endpoints
\[
U_i=2^{-H}(B_i+3^k r_i)\pmod{3^{k+L}}.
\]
The two-odd theorem accepts these arbitrary classes, including divisible ones. It makes the inverse prefix values integral; its carry sum supplies the third integrality condition automatically. The fixed binary prefix is retained. As the final raw date grows, all earlier states exceed their own targets, so the three full paths have the asserted first entries.

### Uniform physical windows

On the restored additive plane, two-tick grade-one blocks with carries \(1,1,2\) preserve the exact identity. A bounded number of such blocks, chosen from a finite rotation net depending on \(\epsilon\), sets the phase of \(\lambda=2^s/3^{k+2}\) within relative \(\epsilon\) of any requested large magnification \(X\). If the original binary and ternary depths obey \(t,L\le c\log\log X\), choose the absolute \(c\) small enough that the final connector's last odd date is \(O_\epsilon(\sqrt{\log X})\). The available duration is still of order \(\log X\), so its uniform onset is met.

The exact inverse formula yields
\[
u=\lambda n+O_\epsilon(e^{C_\epsilon\sqrt{\log X}}),\qquad
v=\lambda m+O_\epsilon(e^{C_\epsilon\sqrt{\log X}}),\qquad
|\lambda/X-1|<\epsilon.
\]
The error is independent of the target sizes. The common grade is \(O_\epsilon(1+\log\log X)\) and raw date \(\log_2X+O_\epsilon(1+\log\log X)\). For fixed precisions and \(\epsilon\), the absolute error from the ratio line is bounded independently of \(X,n,m\). A subpower error from the line is not a subpower error from the particular point \(X(n,m)\); the latter location is specified only to the stated relative window.

A hypothetical least positive bad integer yields a fixed bad ternary-unit terminal below twice that integer, split into two smaller convergent same-residue targets. Thus the construction would provide actual convergent summands with a nonconvergent sum in every prescribed product cylinder and at every large magnification along that fixed terminal ratio. This is a consequence under a hypothetical counterexample, not a constructed counterexample. The upper integer sum is chosen in a genuine inverse tree; it is not prescribed to equal an arbitrary fixed forward state.

## 4. Uniform separation of the high root/square relation

Source: explorer B, `23733baef11cbe34f17a101663b6d9dcce2c4b9d`, [complete proof](../../research/astra-unbounded-20261130/explorer_b/SQUARE_RELATION_BEFORE_SMALL_LANDINGS.md).

For every requested logarithmic exceptional rate, almost all ordinary odd parameters and primes \(n\in(P,2P]\) have the following simultaneous property. Until their separate first passages below a sufficiently large fixed power of \(L=\log P\), every positive root date \(t>0\) and square date \(u\ge0\), with \(x=T^tn,w=T^u(n^2)\), satisfy
\( |w-x^2|\ge xL^{-B}\).
At equal squared leading slopes the orientation is \(w<x^2\). The exact square relation at time zero is explicitly excluded.

The coordinator reopened the pinned parallel physical estimates (2)--(4). They supply bounded positive intercepts \(E_t,F_u\le L^D\), raw dates \(O(L)\), and exponential contraction of the leading root slope after a sufficiently large multiple of \(\log L\). Raising the stopping barrier after fixing those budgets only shortens the relevant path segments.

The new lower intercept estimate excludes a run of \(r=C\log_2L\) even steps starting anywhere before passage. For early dates, native uniform binary residues give probability at most \(2^{1-r}\), with negligible octave rounding. For late dates, take the union on the original parameter space over all dates, grades and integer shifts before selecting the actual path. If \(a=3^k2^{-s}\) is its leading slope, the relevant residue event has probability at most
\(C(2^{-r}+a+2^r/(aP))\).
The physical high state gives \(aP\gg L^G\); late contraction makes \(a\) small. Increase \(G\) and \(r\) to pay for all \(O(L^{D+2})\) candidate choices. Since the root starts odd, every positive observation date then has a preceding odd departure within \(r\) ticks, and its positive intercept obeys \(E_t\ge2^{-r}\).

For unequal squared slopes, their ratio is a nontrivial product of powers of two and three with exponents \(O(L)\). The cited fixed-base two-logarithm bound separates it from one by \(L^{-C}\). Near the square relation the leading discrepancy is therefore \(\gg x^2L^{-C}\), exceeding all intercept errors after raising \(G\). At equal slopes the exact identity is
\(x^2-w=2xE_t-E_t^2-F_u\ge x2^{-r}-L^D\),
which has the asserted sign and size. Transfer from ordinary odd parameters to primes costs one logarithm, already allowed in the selected exception rate. The Diophantine input and the imported physical estimates retain their written-source qualifications.

This is a high-trajectory result. Being below \(x^2\) does not imply being below \(x\), and it does not compare the two actual global minima. It is compatible with the parallel preceding-square-gap population. The prime weak-descent criterion still needs a terminal comparison after these estimates cease supplying fresh physical variation.

## 5. Independent finite replay at the closing checkpoint

The coordinator read the new Schur program in full and ran it normally and with Python optimization. Both completed with identical output: 900 fully evaluated ordinary strict Schur triples, 450 additional triples with no common even dilation, and all nineteen exact displacement resets. The program checks every native raw step of those examples, the exact odd dates, strict first-entry inequalities, positive integrality, additive identity and prescribed ternary residues. It uses explicit runtime guards, which remain active under `-O`.

The three-arm grade selection also uses the eleven-tick all-power-of-three table independently replayed at checkpoint 13; that earlier exact coverage is an explicit dependency rather than a new untested search. The infinite cylinder, uniform-window and square-gap deductions are written mathematics. The circle model needs no finite numerical evidence.

### Fresh local Lean verification of the Schur arithmetic

At `ec7a538398e071f38df914e2bc76b9a6cbf5f8ba`, explorer C added `SchurCarryKernel.lean`. The coordinator read the entire source, copied it into a fresh directory, compiled it with Lean 4.36.0 and warnings as errors, and independently imported its compiled module into a second audit file. Five selected roots passed: `traceOfEquation`, `twoOddSum`, `swapResidue`, `resetValues`, and `resetEquations`. The first proves that the exact ordinary affine equality forces the full native finite parity word. The reset predicates check all 57 literal eleven-bit tapes, strict odd-date ordering, grade four, the equality of the word intercept with its carry, all nineteen displacement equations, and the exact list of covered displacements.

The independent axiom printout uses only `propext`, `Classical.choice`, and `Quot.sound`; `resetValues` uses no axioms. The source contains no `sorry`, declaration of an extra axiom, `unsafe`, or `native_decide`. This raises the pass's locally replayed supporting arithmetic count from 55 to **60**, separate from its three universal signed roots, the three attributed parallel universal square roots, and the separately disclosed native-decision cover. The infinite source-cylinder/window theorem is not thereby formalized.

## 6. Smaller rational pilots and explicit standard-basin route separation

Explorer A's `989332806722b76e38dabe5a9710270306e7e4d5` adds two concrete positive lifts in the earlier five-power cylinder. Both actual source pairs converge, but their last odd states above one are respectively \((341,5)\) and \((5,85)\). Their exact arrival dates are \((56103,77700)\) and \((58262,78348)\). Because a visit to five must end with that last odd state, these certify opposite visit-five outcomes entirely within the standard basin. The powered pairs still share their previously checked native endpoints. Thus disagreement for a finite-defect stopping observable must not be described as evidence of different eventual convergence components. The coordinator ran the enlarged script in normal and optimized modes; both exact outputs agreed.

At `6fe43e556d1b0b8c79979b182705c8b4898601b7`, the signed pivot for pure even-power dictionaries is changed to \(-1/3\), whose path reaches zero while its triple is the fixed point \(-1\). Their effective grade gap is exactly the raw prefix length. The two positive degree-\(d\) pilots become \(3^{-d}\) and one. Taylor normalization has coefficients in \(\mathbb Z[1/3]\subset\mathbb Z_2\), still with odd linear term and even higher terms. Its binary permutation property survives. Once the pilot has reached the standard cycle the resonant affine offset is an ordinary integer, and the same finite-intersection proof produces a cylinder containing positive ordinary lifts.

A positive rational with reduced denominator \(3^d\) becomes an integer at its \(d\)th odd departure; before each departure only finitely many halvings are needed. The code computes that exact first integer and then its true integer trajectory. The finite list contains all even degrees through 1,024 and dyadic degrees through 131,072. It has 519 distinct entries, with first integer at most 880; degree 131,072 clears to 22 after 261,565 raw ticks. This permits one common finite power dictionary and removes the auxiliary pilot coordinates from its recurrence criterion. Its **ordinary two-label recurrence premise** remains unproved. No general linear or uniform bound for the first-integer pilot sequence is asserted; the manuscript states the elementary exponential bound and distinguishes it from the finite observations. The coordinator read the new exact integer script before its independent normal/optimized replay.

At `44280ceb7c27a7588f2f07f320028b7858242e7b`, the [first-integer plateau theorem](../../research/astra-unbounded-20261130/explorer_a/PLATEAUX_OF_RECIPROCAL_POWER_LANDINGS.md) gives a structural statement on that sequence. On any interval of \(K\) consecutive denominator exponents, all but \(O((B+1)K/\sqrt{\log(2+K)}+B+\log(2+K))\) have \(c_d=c_{d-1}=\cdots=c_{d-B}\). The proof applies counted affine fusion to \(3^g3^{-d}\), uses the exact period of \(3^{-1}\bmod2^\ell\) with \(\ell=\lfloor\log_2K\rfloor\), and discards \(d\le B+\ell\). On the retained good residues all rational arms meet while still nonintegral, so their *first integer values* really agree. This is stronger than equality of a convergence label and uses no convergence premise.

The lacunary exponent case \(d=2^j\) uses the rational base \(1/3\) in the earlier tower rotation. It has a different scope: for fixed \(B\) it assumes that the positive pilots \(1,3,\ldots,3^B\) converge. The case \(B=1\) is unconditional by direct finite trajectories. The coordinator checked the negative real normalized base, binary unit rotation, effective grades, and the inequality retaining a ternary denominator until merger. Growing \(B=o(\sqrt{\log K})\) is established for the consecutive-exponent theorem; it is not asserted unconditionally for the lacunary version. Sparse changes do not bound the height of the values or prove their convergence.

## 7. Exact addition returns on almost every binary Schur plane

Source: explorer C, `bb76396565a1add4406284b7dafa5f9d71aaa82d`; [complete recurrence proof](../../research/astra-unbounded-20261130/explorer_c/RECURRENT_EXACT_ADDITION_ON_TWO_HAAR_STARTS.md).

For independent Haar binary starts \(U,V\), all three actual trajectories from \(U,V,U+V\) have infinitely many positive dates with equal native grades and exact addition of their simultaneous states, almost surely. The count through any \(h(X)\to\infty\) with \(2^{h(X)}=o(X)\) diverges in probability for independent uniform ordinary sources up to \(X\). A fixed bad ordinary total, if one exists, has the opposite conditional property: almost every Haar split at that total has only finitely many such returns.

The coordinator reconstructed the planar recurrence argument. Conditional on the revealed two-input prefix, the three next bits are two independent fair bits and their exclusive-or plus a predictable carry. The grade-difference vector has centered bounded increments and constant covariance matrix with diagonal \(1/2\) and off-diagonal \(1/4\). Whiten it to identity covariance. For the three nonnegative real intercepts, the sum \(Y\) of their small positive powers has conditional contraction \(\mathbb EY'\le qY+C\), \(q<1\), using only the fair marginal bits.

If \(r\) is the whitened grade norm, take \(w(r)=(R+r)^{-3}\), with \(R\) large enough that its bounded-step change preserves the intercept contraction. The drift of \(wY\) is bounded by \(w(C_1-c_1Y)\), without assuming independence of the increment and intercept. For large \(r\), the test \(\log r-A/r\) has drift at most
\(-A/(2r^3)+C_2/r^3+C_3A/r^4\): its logarithmic Laplacian is zero in two dimensions and the Laplacian of \(1/r\) is \(1/r^3\). First choose \(A\) large, then the cutoff radius. Smooth bounded extension near zero gives a nonnegative proper superharmonic function outside a bounded region.

Optional stopping of this nonnegative supermartingale rules out escape from every bounded sublevel after a last visit to the exceptional region. It does **not** by itself exclude bounded survival outside that region. The manuscript correctly uses the weaker conclusion that some bounded grade/intercept region is visited infinitely often. From each such region the exact grade balancer and displacement resets give a uniformly positive, bounded-duration chance of exact return. Separate trial windows and conditional failure products then give infinitely many successes, including on bounded-survival paths. All choices use fresh two-input bits after the selected prefixes.

At equal grades the additive identity depends only on the intercepts and hence on the finite binary prefix. Product-residue total variation \(O(2^h/X)\) gives the stated ordinary-pair transfer. For a hypothetical bad fixed total \(w\), every odd state is at least three, so
\(1\le T^j w\le w2^{-j}(10/3)^{Q_j(w)}\).
Its odd frequency is at least \(\log2/\log(10/3)>1/2\), up to a fixed additive error. Conditional on that total, either split arm is still Haar and its individual count is exactly binomial with mean \(j/2\). Chernoff and summation give only finitely many equal-grade dates almost surely. Fubini transfers the two-input recurrence to Haar-almost-every binary total, not to every positive ordinary total. That exact pointwise conditional statement remains missing.


## Closing finite criteria and independent cross-audits

The [closing criteria review](FINAL_CRITERIA_REVIEW.md) completes this checkpoint with the finite prime-square certificate, its exact timing boundary, the prescribed-total return-rate criterion and integer carry formula, the single ordinary logarithmic clock sufficient condition, and the simultaneous reciprocal-pilot extension. It records both independent explorer cross-audits and the additional exact finite replays. All new infinite conclusions remain source-qualified written mathematics.
