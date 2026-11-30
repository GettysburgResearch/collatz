# Checkpoint 13: fixed-total prime prescriptions, actual divisor scales, and simultaneous controls

**Collatz remains open.** The coordinator reconstructed the written arguments below, checked their named earlier inputs where the new use required it, and separately executed the finite and Lean checks. No binary construction is asserted to contain a positive ordinary integer.

## Pinned additions

| Explorer commit | Content |
|---|---|
| 536a637b577da899716e2131c4b43de8f0d6bbd2 | Divisor thresholds and modular coverage on fixed ordinary inverse rays |
| a5e220be536b7c9a43ff55dc5869a20765753b68 | Calibrated nested factors on a preselected natural product ray |
| 7e50343104122871ff746643c4cfdb4b4620c673 | Prime summands of each fixed large total |
| 4f1275c1f8df7957fd6e7beb48ba722778aa2829 | Corrected lower polynomial anchor |
| 9cfe3bcf6e3e18d76a13396f29148a1eff4846c9 | Direct priority attribution to rStation Paper 221 |
| ba2b3148d0b1647fa8c085f80246c615f3c969f2 | Simultaneous real/raw optimal control, exact late clocks, and independent opposite grades |
| 4010adf87986a66dfedff1443ebbe79536efc227 | Directed source/square binary calendars |

## 1. Every fixed large total admits independently marked prime summands

The [prime-sum theorem](../../research/astra-unbounded-20261130/explorer_a/PRIME_SUMMANDS_WITH_PRESCRIBED_TRAJECTORIES_AT_EVERY_TOTAL.md) fixes any compatible open positive proportion patch on either plane
\[
                         p_1+p_2+p_3=N,\qquad p_1+p_2-p_3=N.
\]
For every sufficiently large odd integer \(N\), there are \(\gg N^2/(\log N)^3\) distinct-prime representations in that patch, with each coordinate assigned its own fixed positive ternary-unit target. The requirements can be actual first entrance into \([1,a_i]\) at \(a_i\). In each coordinate one may instead prescribe a fixed equal-degree, equal-leading polynomial family, all sharing that coordinate's target and exact raw/odd clocks. Degrees can differ between coordinates. Thus the total is held exactly fixed while, for example, the destinations of \(p_1,p_2^2,p_3^3\) are separately prescribed.

This retains an actual supplied integer, including a sufficiently large escaping vertex if one exists. It still provides no implication from the summands' fates to the sum's fate.

### Direct predecessor and exact new scope

The coordinator opened [Lean Assurance Lab's Paper 221](https://rstation.ai/problems/collatz/papers/221) in full. Its ordinary three-summand theorem is unconditional and its prime version imports its cited external Dirichlet-GRH verification. In its balanced range it gives an asymptotic proportion for three fixed linear visit marks, and a finite reach-one deadline at convergent targets. The prime-sum idea is therefore not new here.

The current result removes that Dirichlet-GRH input for a **lower count**, and treats signed planes, first-entry marks, separately chosen polynomial families, and moving targets on extra summands. It does not replace Paper 221's asymptotic by a new asymptotic, nor automatically inherit its precise finite deadline. The history search initially found only the older PRIME_MIDPOINTS note; reading the actual external paper exposed the closer result and led to the explicit attribution commit.

### Selected physical masks

The three native terminal scales are separated: \(Y_i=N^{\beta_i+o(1)}\), with \(\beta_3=10\beta_2=100\beta_1\) and all sufficiently small. The per-cell prime-polynomial scan gives a small failure fraction in every whole cell of length \(N/Y_i\), before imposing rare binary masks.

The coordinator identified an anchor defect in the first draft: arbitrary negative lower polynomial terms do not justify a nonnegative terminal intercept above \(\lfloor Y_i x^{d_i}\rfloor\). The corrected anchor is
\[
                            v_i=\lfloor Y_i x^{d_i}\rfloor-1.
\]
The physical cells shift to \([(v_i+1)/Y_i,(v_i+2)/Y_i)\); their displacement is absorbed explicitly in the later grid error. This matches the polynomial input as proved.

For a selected binary residue fraction \(p_i^*\), the physical mask has normalized low-frequency error \(O(\sqrt{\eta_i})+o(1)\) up to \(Y_i^\rho\), \(\rho<1-\eta_i\). The coordinator reopened PR219's MOVING_BAND_ENERGY theorem: it bounds the total Fourier energy in every fixed-ratio moving annulus uniformly over the actual source scale, and explicitly permits a fixed finite exceptional-height set. A smooth inverse-power change of coordinate has derivative bounded away from zero on the compact patch. Outside the corresponding frequency annulus, two integrations by parts are summable; inside it, Cauchy--Schwarz and the annular energy bound give \(o(1)\). The selected-residue grid-fill argument costs \(O((1+|\xi|)/(Y_i/M_i))\), and the one-unit anchor shift fits this error.

Convolve the first two physical masks and test the third on the exact additive plane. Up to frequency \(Y_2^4\), the third mask's estimate applies because of the separated scales. Above it the first two masks have variation \(O(Y_2)\), making the Fourier tail \(O(Y_2^{-2})\). Choose the first two mask precisions, then the third, retaining a positive plane area proportional to \(p_1^*p_2^*p_3^*\). The leading lower constant depends on the fixed mark means and geometry, not on the subsequently tiny mask masses.

### Primary prime input and relative error pricing

The coordinator opened the [published Halupczok PDF](https://www.numdam.org/item/10.5802/jtnb.839.pdf), especially Theorem 3.1. With both modulus bounds one, it gives an absolute-error average for the binary prime sum over a short interval of totals. Squares of side \(H=N^{.76}\) on the two free coordinates satisfy its \(H\gg N^{2/3+\epsilon}\) condition and its positive placement conditions. Restricting the absolute error to totals coming from the third prime, then weighting by its logarithm, gives a uniform lower count in every retained square. This uses no Dirichlet GRH. The independent prime count in the third side interval is in a much longer range than the cited short-interval PNT requires.

The selected region has only \(O(Y_3)\) boundary lines. Discarding squares crossing them loses \(O(Y_3H/N)=o(1)\) relative area. The important remaining step is charging a failed prime against **both** other binary selections. Their separated scales supply at most
\[
                  C p_j^*p_k^*\,\frac{N}{(\log N)^2}\sigma(|N\pm p|)
\]
completions, where \(\sigma(S)=\prod_{\ell\mid S,\ell>2}(\ell-1)/(\ell-2)\). The compact patch is chosen away from a zero residual \(N\pm p\).

The coordinator checked the elementary two-prime sieve denominator, including its uniform dependence on \(S\), and the second-moment estimate on each whole parameter cell:
\[
                  \sum_{p\text{ prime in cell}}\sigma(|N\pm p|)^2
                                   \ll H_i/\log N.
\]
For small divisors in the positive squarefree expansion, interval Brun--Titchmarsh yields a convergent coefficient sum. Large divisors have total weight \(H_i^{-1/3}\) per parameter after the elementary divisor bound. The exceptional primes dividing \(N\) contribute only a negligible \(N^{o(1)}\). Cauchy--Schwarz therefore prices a per-cell failure fraction \(\epsilon\) at \(O(\sqrt\epsilon)\), retaining **all three** mask factors. This avoids subtracting a global error from an arbitrarily small selected population.

For \(m\ge4\) summands, any \(m-3\) targets may grow independently up to a small power of \(N\), with the corresponding product of \(1/a_i\) lower factors. Choose these parameters first, leaving a uniformly compatible fixed three-prime patch. Only one chosen arm per prime coordinate is constrained when polynomial degrees differ.

## 2. The sharp logarithmic divisor scale on two independent actual rays

The [divisor theorem](../../research/astra-unbounded-20261130/explorer_b/DIVISOR_SCALE_ON_TWO_INDEPENDENT_INVERSE_RAYS.md) independently samples ordinary inverse rays \(A,C\). For each \(\epsilon>0\), almost surely every sufficiently large \(N\in C\) has every divisor \(x\in A\) bounded by
\[
          x\ll_{\omega,\epsilon}
             (\log N)(\log\log N)(\log\log\log N)^{1+\epsilon}.
\]
Conversely, every sufficiently large odd-unit vertex \(x\in A\) divides a vertex \(N\in C\) with \(\log N\ll x\log(2x)\). Hence the least possible log height has exponent \(x^{1+o(1)}\). Comparable vertices on the two independent rays also have
\[
             \gcd(x,N)\ll_{\omega,K,\epsilon}
                         (\log H)^2(\log\log H)^{1+\epsilon}
\]
when both heights lie in \([H,H^K]\). These statements make no restriction on the cofactor's trajectory or on product clocks.

### Finite modular mechanism

For \((m,6)=1\), the fair modular maps \(z/2,(3z+1)/2\) are permutations. The variance deficit after two steps controls the \(L^2\) difference under \(3z+1/4\), \(3z+1/2\), and hence translation by \(1/4\). Conjugation triples a translation. Ternary Horner expansion expresses every residue translation in \(O(\log m)\) such generators. Averaging translation differences for a mean-zero function gives a two-step gap \(\gg(\log m)^{-2}\), and mixing from every state in \(O((\log m)^3)\) ticks.

For the short return bound, a length-\(t\) word has numerator \(B_w<3^t\); at fixed grade its numerator determines the word. When \(3^t\le m\), a fixed modular start and end admit at most \(t+1\) words, giving probability at most \((t+1)2^{-t}\). Double stochasticity preserves the ensuing power bound until the mixing date. Thereafter each point has probability \(O(1/m)\). Thus the total return mass through \(H_0\) is \(O(1+H_0/m)\).

After mixing, count visits with an independent next odd bit during \(m\) dates. The first moment is bounded below and the second moment above absolutely. Repeated fresh blocks give a missing-residue probability \(O(e^{-cT/m})\). The polynomial logarithmic burn-in is \(O(m)\) with one absolute constant, including bounded small moduli.

### Actual source normalization

The coordinator reopened PR222's ORDINARY_INVERSE_SHELLS proof. It transfers **any bounded test of the actual first-passage segment**, before restricting to the target cone, from a fixed moderate smooth source to the natural inverse-cylinder law. Its factor is \(1/d(c)\), not an unjustified conditioned fair-tape identity. Two independent roots permit two independent moderate sources before both restrictions.

For the new moderate source \(X=H^{1.003002}\) and \(T=.03\log H+O(1)\), the CRT modulus \(2^{T+1}m\) is exponentially smaller than \(X\) for \(m=O(\log H)\). Native bits and the initial modular coordinate are therefore jointly fair/independent up to the stated small error. The numerical time windows in the note leave the deterministic subblock \([.016\log H,.019\log H]\) strictly between the two actual odd first passages, on an exponentially likely grade event.

Take the union over all \(O((\log H)^2)\) modulus/residue pairs **under this moderate law**, before applying the bounded-test transfer. Every residue of every \(m\le c\log H/\log\log H\), \((m,6)=1\), then occurs as an actual odd vertex in every sufficiently late last-exit shell, almost surely. The geometric log-shell Borel--Cantelli sum and the known pathwise growth law give the upper witness height.

For the avoidance direction, condition on the entire other ray. At any native date and every binary input cylinder, the endpoint is an actual progression \(3^qv+b\). Exact residue counting gives
\[
                         \Pr(x\mid T^tn)\ll 1/x+2^t/X
\]
for every unit modulus \(x\), without a size restriction. The other typical ray has only \(O_\omega(\log H)\) vertices below the elementary endpoint cap. Summing over dates, then swapping the geometric shell sum with the divisor list, reduces to
\[
                  \sum_{x\in A}\frac1{\log x(\log\log x)^{1+\epsilon}}
                         <\infty.
\]
The two-source gcd estimate follows by summing the product of the two progression bounds over possible gcd divisors. These computations retain the actual independent source laws throughout.

### Fresh local finite and Lean evidence

Four selected roots of ResidueBlocks.lean were compiled in a fresh directory with warnings as errors and separately imported: oddPowThree, gradeNumeratorInject, numeratorRange, and ternaryTranslation. All have only their printed standard axioms. The coordinator also checked that the recursively defined numerator is the actual affine prefix numerator, not an unrelated symbolic statistic.

Normal and optimized Python both checked 16,383 native words, 8,007 two-step modular comparisons, 159 short transition rows, and 1,016 complete ordinary endpoint progressions. These finite checks support the modular identities. The spectral gap, probability transfer, and almost-sure theorem remain written proofs.

## 3. Reversing which actual ray is fixed

The [reverse factor construction](../../research/astra-unbounded-20261130/explorer_b/FACTORIZING_A_FIXED_NATURAL_PRODUCT_RAY.md) samples the natural product ray first. Almost surely it admits successively nested balanced literal factors on two selected inverse rays from any prescribed roots. Their total raw and odd clock defects are \(o(\sqrt{\log N})\); complete factor grade paths follow the two actual product segments at that scale. Both defects can vanish in any sufficiently slow prescribed divisibility chain, and later factor paths can avoid any fixed power floor of the previous selected vertex.

This complements checkpoint 11, which fixed the independent factor rays and selected a product ray. The selected factor laws here are not asserted to be natural or independent.

The coordinator checked the extension of the same-integer empirical path law from first-minimum marks to complete first-hit cone marks. On a fixed target cone the first-minimum and first-target dates differ by a bounded target-dependent amount: the intermediate minimum belongs to the finite set below the target, and determinism fixes the connecting segment. The terminal mean is the cone mass. Thus fixed Brownian tubes and fixed two-clock residues retain positive fractions in the anchored switch list.

The occupation observable on the sampled product ray is deterministically bounded: a broad log window and an odd-index band permit only \(O(W)\) vertices, each weighted by at most \(C/W\) using the reciprocal density floor. Its expectation on each fixed cylinder is an ordinary harmonic sum with the density factors canceling exactly. The complement of anchor eligibility is a bounded multiplicative function, so PR224 uniformity gives a cone-linear lower bound. Bad empirical factor lists remove \(o(1)\) after each fixed test is chosen.

Approximating arbitrary events by finite unions of cylinders preserves that lower bound by boundedness. Reverse Fatou gives almost-sure recurring successes. A countable intersection then permits selecting new roots after previous stages. Choosing immediate ancestors that exclude finitely many low sources supplies the power floors. All finite clock shifts can be absorbed at a sufficiently high subsequent scale.

The \(o(\sqrt{\log N})\) conclusion does not automatically beat checkpoint 11's weaker almost-sure inverse-log threshold. More fundamentally, weak convergence of prefixes at a diverging matching depth need not preserve infinitely many literal matches in a limiting joining. The new independent-ray divisor theorem proves that a balanced product relation cannot make either selected factor independent of the given product ray. No contradiction between the two complementary constructions is claimed.

## 4. One sharp lift optimizes both real size and raw time

Let \(L=C_v+C_w/3\), \(h=\max(2^t/3^g,2^t/3^{k+1})\), \(r=|g-k-1|\), and \(Z=L/h\). The [joint control theorem](../../research/astra-unbounded-20261130/explorer_c/ONE_SHARP_LIFT_OPTIMIZES_REAL_SIZE_AND_TIME.md) supplies one actual signed-zero lift to any fixed odd first target \(n\) satisfying
\[
                  v\ll_n L+h,\qquad s-t\ll_n1+r+\log(1+Z).
\]
Both match their earlier lower bounds in order. In fact every specified \(S\ge t+C_n(1+r+\log(1+Z))\) is possible at the same bounded real cost, independently of how late \(S\) is, while retaining the sharp signed last-date offset.

The capped balancer takes at most four common odd ticks at each positive grade level. If needed, the older at-most-two-tick preparation makes the carry odd; one forced lagging-arm odd step reduces the grade gap. This uses at most seven ticks per level. The larger inverse scale drops by at least a fixed factor: at worst \(4(2/3)^5<2/3\). Corrections therefore sum geometrically, while the final common scale is at least \(h(2/3)^{7r}\). This bounds the final integer carry logarithmically in \(r,Z\), so the known reset is short and has bounded relative real cost.

For an arbitrarily long exact delay, use equal seven-odd blocks followed by equal six-odd blocks, each of eleven ticks. Choose the number of expanding blocks nearest \((11\log_3 2-6)j\). The total forward multiplier stays between \(3^{-1/2}\) and \(3^{1/2}\). Earlier block intercepts decay geometrically relative to the initial end, and later ones geometrically relative to the terminal end. Thus the final positive integer carry lies in a fixed finite set, uniformly in \(j\); the inverse scale stays bounded as well. Each possible carry has a fixed reset/target schedule. The old three- and seven-tick regeneration loops choose one common finishing duration for each residue modulo eleven. This gives every sufficiently late exact date with a uniformly bounded real factor.

The joint controller passed 10,235 exhaustive prefix/target tests, 2,047 additional common-date tests, and 1,000 seeded long-prefix tests in both Python modes. Its new explicit guards check each level's duration and inverse-scale contraction. These replays test the implemented capped controller and earlier finite padding. The unbounded eleven-block padding argument is written and uses the separately checked grade table.

## 5. Independent opposite-arm calendars, including critical growth

The [independent-grade theorem](../../research/astra-unbounded-20261130/explorer_c/INDEPENDENT_OPPOSITE_GRADE_CALENDARS.md) permits any two preassigned sequences of grades from \(\{4,5,6,7\}\), in successive eleven-step blocks of the two genuine binary arms \(x,-3x\). Every input cylinder contains a compact realizing set of dimension at least \(3/11\). The grade gap may diverge.

For every \(3\)-power residue \(c\bmod2048\), every intercept \(M\), and every pair of those grades, the exact sumset equation \(u+cv=M\) has at least eight solutions in the two native grade sets. The coefficient is always a power of three after orienting the frontier relation. Either arm has an odd-unit slope in the unread bits, so every permitted residue split is a true continuation.

The coordinator replayed all **16,777,216** residue cells, normal and optimized, using exact integer polynomial multiplication. The encoding base is 65,536, while every coefficient is at most 462, so neither the product nor its cyclic wrap can carry between encoded coefficients. The explicit total-mass check also runs under optimization.

Each block's inverse correction is comparable to its starting inverse scale. Prescribing cumulative grades within bounded distance of \(11j\log_3 2+b\log_3(j+1)\) makes the corresponding correction series comparable to \(\sum(j+1)^{-b}\). Thus both arms can have exactly critical limiting grade fraction while their finite/infinite inverse correction decisions are independently programmed. This is a binary construction, not an ordinary escape.

## 6. Genuine source/square calendars in both directions

The [square-calendar theorem](../../research/astra-unbounded-20261130/explorer_c/DIRECTED_GRADE_CALENDARS_FOR_A_SOURCE_AND_ITS_SQUARE.md) constructs, in every odd binary cylinder, a compact set of dimension at least \(\log5/(11\log2)\) with a prescribed expanding arm and a prescribed contracting arm among \(x,x^2\). If any member were a positive ordinary integer, the low arm would reach one and the high arm would escape exponentially. The construction covers the root-67 progression of the parallel universal square criterion.

The coordinator checked the nonlinear-to-finite transition. At depth \(t\ge11\), writing the source \(r+2^tu\), the actual next frontiers satisfy
\[
 X=X_0+3^gu,\qquad Y=Y_0+3^h(2ru+2^tu^2).
\]
Modulo 2048 the quadratic term vanishes, so \(Y=cX+d\), \(c=2r3^{h-g}\). The unit \(r\bmod1024\) stays fixed. Its coset is either \(3^b\) or \(5\cdot3^b\); the moving exponent changes by the two grades' difference.

Static independent grade choices fail, as the note explicitly records: on \(Y=2X\), grades differing by two in eleven ticks are impossible. The construction instead uses four finite periodic schedules covering both unit cosets and both directions, with a net grade difference \(\pm256\). This returns the slope modulo 2048 after 172 blocks. The alternating low grades 5 and 6 also return to their starting phase.

Every original odd cylinder can reach the necessary starting slope. Its finite signed-zero rational representative has eventually constant linear grade, while its positive rational square clears its ternary denominator and has infinitely many odd steps. Thus the grade difference visits every sufficiently large integer before a finite refinement is selected. This proves feasibility of a prefix; it does not substitute that negative rational for a positive ordinary source.

The coordinator replayed **1,409,024** exact intercept tests in both modes. The four all-intercept minima were 10, 39, 5, and 31. The high calendar has 1,202 odd steps in 1,892 raw ticks, with exact multiplier greater than one. For the low arm every block has multiplier at most \(729/2048\) and intercept at most \((3/2)^6-1\), whose affine fixed point is below 17. A positive ordinary low arm would therefore enter the range through 18; all those literal sites were checked to reach one.

Every fixed finite cylinder of this construction nevertheless has arbitrarily large ordinary representatives for which either **one selected** arm reaches any fixed unit target, by applying the polynomial prime theorem to \(r+2^bp\) or its square. The positive lower proportion is among prime parameters. No simultaneous two-arm fate is asserted. Finite expanding shadows thus coexist with actual convergence; infinite binary membership remains the missing arithmetic step.

## Verification boundary

The new four finite Lean roots bring this packet to **55 finite standard-axiom roots**, plus its **three universal signed-landing/conditional roots**. The **three parallel square-criterion roots independently rebuilt here** remain separately attributed, as does the earlier native-decision cover. The local [receipt](COORDINATOR_CHECKPOINT_13_REPLAY.json) records exact source hashes, compiler output, independent import, and all finite runs.

The arithmetic and probability theorems are written deductions with their named prior inputs. The external Dirichlet-GRH and other external-only Lean claims retain their original verification labels; the new prime-sum proof avoids the former rather than asserting a new verification of it. The nine-hour pass continues on actual one-cofactor selection and real-diagonal selection.
