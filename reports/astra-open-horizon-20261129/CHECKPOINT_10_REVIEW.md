# Checkpoint 10: finite ternary separation and deterministic product certificates

**Coordinator reconstruction, 29 November 2026. VERIFIED at the stated source-qualified written level. The five new Lean roots verify finite arithmetic only. The nine-hour pass remains active and Collatz remains unresolved.**

Frozen local agent inputs:

| Agent | Local commit | Principal file |
|---|---|---|
| C | f863fdb591912c9ba5af622f99b4a5526037e347 | [Catalan frontier ternary tests](../../research/astra-open-horizon-20261129/explorer_c/CATALAN_FRONTIER_TERNARY_TESTS.md) |
| B | 974fce465931df4fcf7d07a9fb95d941f073d134 | [Refinement column control](../../research/astra-open-horizon-20261129/explorer_b/REFINEMENT_COLUMN_CONTROL.md) |
| B | a5076c5f9f57e8474eca922020cd3149b64b4623 | [Product certificate extension](../../research/astra-open-horizon-20261129/explorer_b/PRODUCT_CLOCK_SYNCHRONIZATION.md) and [real/binary source gate](../../research/astra-open-horizon-20261129/explorer_b/REAL_BINARY_SOURCE_GATE.md) |
| B | 52a717ce29e3ff5bdd864f0e94e3ed627bc520c7 | Explicit earlier-source attribution for the real/binary note |

Local review identifiers and API publication ancestry differ. The exact principal blobs are recorded in [the source fingerprints](CHECKPOINT_10_SOURCE_FINGERPRINTS.json); relative links open the published files.

## Finite tests distinguish the two actual ends of a hypothetical escaping component

The prior last-exit decomposition writes each step between consecutive imbalance frontiers as a word \(1w\), with \(w\) Dyck of length \(2h\). Its homogeneous gain is \(A_h=(3/2)(3/4)^h\). On the genuine positive escaping trunk the cumulative cost satisfies
\[
 \sum_{j<N}h_j\le\gamma N\quad\hbox{eventually},\qquad
 \gamma=\frac{\log(3/2)}{\log(4/3)}.
\]
For \(m\) such pieces and total cost \(H\le am\), their endpoint belongs to one ternary cylinder of depth \(m+H\). Let \(A_m(a)\) be the union of all these cylinders. This is a finite clopen test, allowing all compatible histories, not just the particular history selected on one inverse path.

The sum of cylinder measures is bounded by
\[
 \left(G(s)s^{-a}\right)^m,\qquad
 G(s)=\frac{1-\sqrt{1-4s/3}}{2s},\quad 0<s<3/4.
\]
The multiplier \(s^{H-am}\) is at least one on the retained range. Alternatively the number of concatenations at cost \(H\) is at most \(\binom{m+2H}{H}\): their reverse first-descents determine the cuts, so counting raw bit strings is a valid upper bound. The resulting dimension expression is
\[
 D(u)=\frac{(1+2u)\log(1+2u)-u\log u-(1+u)\log(1+u)}
 {(1+u)\log3}.
\]
It increases from zero and crosses one at \(a_*\simeq1.79169063935\). Thus \(A_m(a)\) has exponentially small Haar measure for \(a<a_*\), and its limsup has Hausdorff dimension at most \(D(a)\).

Summing sliding \(m\)-block costs on the positive trunk counts each \(h_j\) at most \(m\) times. For every \(m=m_N=o(N)\), the fraction of passing endpoints has lower limit at least \(1-\gamma/a\). At fixed \(m\), clopenness passes this inequality to every subsequential empirical trit law. Tail unions and continuity from above then put at least \(1-\gamma/a\) mass on the limsup. Taking a countable sequence \(a\uparrow a_*\) yields a single universal Haar-null set carrying at least
\[
 1-\gamma/a_*\simeq0.21335703346
\]
of every positive empirical limit. No existence or ergodicity of an empirical word process is assumed.

I checked the entirely rational instance \(a=7/4\), \(s=77/108\), \(G(s)=6/11\). Its decay and budget inequalities reduce to \(6^4 108^7<11^4 77^7\) and \(3^{241}<2^{382}\). The guaranteed mass is then greater than \(34/175\).

### Why the inverse-ray transfer tests all competing words

The stationary Syracuse density belongs to \(L^p\) for every \(1<p<2\). I checked this precise input in [Weaver 9, Theorem 8 and its attribution](https://rstation.ai/problems/collatz/papers/9). Hölder turns the preceding Haar bound into an exponential probability bound under the iid gap tape.

I reread the complete [ordinary inverse-shell proof](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md). Its first-passage telescope controls arbitrary bounded bad-event tests before division by the fixed root density. Two neighboring shells still fit inside the moderate source's fixed iid comparison tape: \(1.01(1.001)^2-1<\log(4/3)/10\). Reversing a whole fixed iid array preserves its law; taking a union over every subblock avoids assuming independence at a selected crossing time.

A trit test of depth \(d=m+\lfloor am\rfloor\) is determined by the next \(d\) outward odd gaps. Union over all tape sites and all \(m\ge K\log L\) gives an arbitrarily high inverse power of \(L\). The shell errors are summable on the geometric log-height sequence. The second shell supplies enough subsequent gaps. Hence, for each fixed ordinary root, almost every actual inverse ray eventually satisfies
\[
 X_j\notin A_m(a)\quad
 \text{for every }K_a\log(j+2)\le m\le\epsilon_a j.
\]
This is stronger than a typical mean cost for the selected word: no other permitted short history can pass the trit test at those sites.

### Negative levels and clocks

The fixed-root functional limit in [PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/INVERSE_CLOCK_INVARIANCE_PRINCIPLE.md) is an explicit imported written input. At the first descending imbalance passage by \(b\), the odd index and raw clock satisfy \(\tau_b=2J_b-b\). Brownian scaling therefore gives \(\tau_{\lfloor sM\rfloor}/M^2\Rightarrow\mathcal T_s\), with the standard Brownian first-passage normalization. Tightness gives \(J_M\le M^3\) with probability tending to one.

For \(\sqrt M\le b\le M\), all the sites \(X_{J_b}\) consequently fail the identical test \(A_{\lceil C_a\log M\rceil}(a)\), with probability tending to one. Countable mixtures over a fixed frontier law are justified by bounded convergence.

The fuller negative-level word law also checks out. Complete successive descending pieces of a fair raw tape are independent by the strong Markov property. Split overlapping fixed-block tests by their block length, apply bounded concentration, and union over all possible starting sites and run lengths. Truncation by the observed tape only selects some of these already tested runs. Across ordinary shells, at most one piece and finitely many adjacent tests are lost per boundary. The total short-run loss is \(O_\omega((\log J)^4)\); windows of at least \((\log M)^6\) pieces absorb it on \(J\le M^3\). This proves the stated uniform mesoscopic law in probability, including the clipped mean \(187/128\) and the stationary trit marginal.

The moving-root first-passage plateau is a consequence of the prior reversed-trunk theorem: with probability tending to one in the specified iterated limit, the path first copies the actual trunk to a fixed earlier root in \(O(i)\) steps. Brownian scaling begins beyond it. This explains why the two end laws are not identified by mass conservation.

The compact Catalan record set strictly contains the earlier all-odd-prefix record set: the signed cycle at \(-5\) gives a repeated \(110\) witness, while its trit excludes the first one-gap inverse needed by the smaller set. The dimension, pole extension and positive-integer exclusion arguments are explicitly credited to the earlier record work. They are not presented as a new general repulsion theorem.

## A deterministic consequence of finite product clock matching

For positive factors \(a_i\) with prescribed dates \(s_i\) satisfying \(T^{s_i}a_i=1\), put \(n=\prod a_i\), \(s=\sum s_i\), and \(J=Q_s(n)-\sum Q_{s_i}(a_i)\). If \(J\le0\), then \(T^s n\) is already on a positive cycle.

I reconstructed the pointwise proof and read [Nikzad–Frinkle–Bagherzadeh, Theorem 2.22, printed pages 35–36](https://hexagonmath.org/pdf/2611.00033v1). A nonperiodic endpoint would make all departed product states distinct and greater than one, exactly its finite-path hypotheses. The source gives a residue below \(4/3\). Subtracting the factor identities gives
\[
 T^s n=3^J\exp\!\left(C_s(n)-\sum_iC_{s_i}(a_i)\right)
             <(4/3)3^J.
\]
The positive integer endpoint would have to be one, or below one, contradicting nonperiodicity. The cited finite-record computations were not replayed here. This strengthens the interpretation of the previous finite tests, without proving that every integer admits such a factorization and clock choice.

## Two controls against unsupported closing steps

The entire family of native cross-date boundary-column comparisons admits one infinite signed control, obtained by refining the unlike edge \([-5,-4]\). The column formula is exact at every date. Its output intervals are disjoint for different grades at both positive bases \(m\ge1\) and negative bases \(m\le-2\). Equal signatures are therefore the exact collision test on these native clocks in either range. Every factor of the one signed address avoids the forbidden comparisons. This does not assert that every surviving address is realizable.

The real/binary note excludes a generic transfer of irrationality between the two limits of rational parity partial sums. I read López–Stoll equations (15)–(16) and the final proof step directly. The issue was already identified in [Weaver 69, Section B.8](https://rstation.ai/problems/collatz/papers/69), and [tame_orbits 168, Section 2](https://rstation.ai/problems/collatz/papers/168) already states the positive ordinary mirror identity. The bounded-digit decreasing example illustrates the general failure of that inference; it is not a counterexample to their Collatz theorem.

The separate [outside-input intake](OUTSIDE_FIXED_BARRIER_AND_LEAKAGE.md) pins the externally reported Lean fixed-barrier package and distinguishes later written rate improvements. It also records the prior refutation of universal inverse-logarithmic sibling leakage, which prevented duplicate work in this pass.

## Verification and remaining question

[Fresh coordinator compilation and import](CHECKPOINT_10_COORDINATOR_REPLAY.json) checked five finite Std roots with warnings as errors, bringing the cumulative selected finite/algebraic root count to **64**. The entropy, concentration, dimension and Brownian arguments are written deductions from named inputs, not formalized by those roots.

The new tests expose an actual difference between two sampling procedures. No argument presently transports the inverse typicality estimate onto the initial trunk of a moving high-density ordinary endpoint. No additional positive cycle or divergent orbit is excluded in this checkpoint.
