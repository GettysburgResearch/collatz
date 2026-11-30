# Checkpoint 8: first-arrival obstruction and arithmetic inverse trees

This is an intermediate checkpoint of the nine-hour pass ending at 2026-11-30 07:43:10 UTC. The pass continues. Collatz remains open. The coordinator independently reconstructed the written arguments below, including the particular primary-source interfaces they use. No new infinite theorem is claimed as locally formalized.

## 1. An attractive normalized first-arrival claim is false

[First landing versus the full cone](../../research/astra-open-range-20261130/explorer_c/FIRST_LANDING_VERSUS_FULL_CONE.md) separates two quantities that cannot be interchanged. Write \(d(y)\) for the natural density of all ancestors of an odd target \(y\), and \(\ell(y)\) for the limiting relative-odd probability of first entering \([1,y]\) exactly at \(y\). For every fixed \(D>0\), the manuscript constructs arbitrarily large targets already known by actual paths to reach one, with
\[
                         \ell(y)\ll_D (\log y)^{-D}d(y).
\]
There are at least \(c_DY/(\log Y)^{C_D}\) such targets in every sufficiently large octave. Thus a root-uniform positive fraction of the full ancestor mass cannot be retained by imposing first arrival without a preceding dip below the target.

The proof starts with an elementary physical census. For a first arrival at time \(t\le J\le y/10\), all departing states exceed \(y\), so the product of affine corrections is at most \(\exp(t/(3y))\). At fixed time and odd count, the starting integers in an octave lie in a real interval of length \(O(Xt/y)\). There are only a bounded number of feasible odd counts at each time. The number of these sources is consequently
\[
                         O(1+J+X(J+1)^2/y).
\]
The same statement holds in a linear parameter and in a square parameter after changing the real interval accordingly.

The target construction retains standard-basin integers \(y\) in the class \(2y+1=0\bmod 3^{k+1}\), supplied by PR215's ordinary predecessor floor at target one. Put \(u=(2y+1)/3^k\) and \(m=2^ku-1\). The exact first \(k\) shortcut steps from \(m\) are \(3^i2^{k-i}u-1\), followed by a halving from \(2y\) to \(y\). Therefore \(d(y)\ge d(m)\gg (3/2)^k/Y\). This large full cone can include visitors that have first passed through the smaller \(m\).

To control unlimited clocks, the argument uses the earlier FS-016 exceptional-target estimate and Leen's relative landing law. The coordinator reconstructed FS-016's last-low-exit and last-reentry count at its pinned source. For all retained targets \(y\) in one octave, the single bounded test \(G(v)\) counts which of them are first landings from \(v\le 2Y\). One applies the relative comparison to \(G/(1+O(\log Y))\) once, instead of paying a comparison error for every target. The fresh source at \((2Y)^{1.001}\) has polynomially small probability of exceeding an \(O(\log Y)\) passage budget. The elementary census then bounds the sum of the limiting atoms. Taking \(k\) proportional to \(\log\log Y\) proves the stated ratio.

The primary relative interface was checked in [Weaver 12, §12, following (35)](https://rstation.ai/problems/collatz/papers/12), including its uniformity over all bounded nonnegative tests and all larger source scales. The local first-passage proof there supplies the required polynomial fresh-source error. The distinction from the earlier strict reverse \(7/4\)-gate mass in [the no-return exponent note](https://github.com/GettysburgResearch/collatz/blob/de6384b4a232b996add4f5c620929d06a1982e90/research/astra-diagonal-frontier-20261127/mass/ORDINARY_NO_RETURN_EXPONENT.md) is explicit.

These examples have a later strict descent. They do not refute a comparison restricted to a target that is a minimum of its entire future. A suitable relative first-arrival lower bound on such targets could still contradict minimum tightness along an escaping tail. The current unconditional first-arrival floor is only reciprocal in the target and is compatible with that tightness.

## 2. Uniform target supply, clocks, and a decidable sufficient test

The [target-uniform predecessor manuscript](../../research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) now makes the first-entry property explicit. Choosing its adapter \(z\) as a sufficiently large fixed multiple of \(y\) and retaining bounded reverse intercepts forces every intermediate state before the final adapter to exceed \(y\). The early physical fibres and their fusion segments also remain above \(y\) when the target exponent is sufficiently small. Thus the previously proved \(cN/(y\log N)\) supplies of prime and prime-square parameters can be required to arrive first in \([1,y]\) at \(y\).

The same manuscript completes both directions of a finite, computable semiprime-mismatch criterion. Let \(F(x)\) say that \(x\) reaches one within \(5(\lfloor\log_2x\rfloor+1)\) shortcut steps. Universal convergence is equivalent to lower relative density zero of the mismatches \(F(p)=0,\ F(pq)=1\), counted among squarefree semiprimes \(p<q\) in large octaves. Under convergence the whole relative sequence tends to zero. This direction uses the ordinary minimum-clock law, the complete-future local progression comparison, and a complementary prime sieve. Small prime factors are handled by their reciprocal sum; factors above the cubic split contribute only \(O(X/\log X)\), negligible compared with the full semiprime count. The reverse direction uses the unconditional positive-component supply already proved in checkpoint 7. The zero-mismatch assertion itself remains open.

For exact publication history, checkpoint 7's frozen target note already contained the near-typical clock section and the one-way finite-test implication. The coordinator subsequently reconstructed that exact clock section: one retains a positive fraction of fusion words with central grade, then adds the fibre, fusion, inverse-row, and fixed-adapter clocks. The errors are \(O(\sqrt{\log x})\). That reconstruction found no gap. Checkpoint 8 adds the explicit first-entry extension and completes the converse of the finite-test criterion.

## 3. Consecutive prime clusters at a prescribed growing destination

[Bounded prime grandparents without GRH](../../research/astra-open-range-20261130/explorer_c/BOUNDED_PRIME_GRANDPARENTS_WITHOUT_GRH.md) proves the following written consequence of the cited inputs. For each fixed \(m\), constants \(S,D,k,\xi_m,C_m>0\) exist such that, for every large \(X\) and each positive \(b\le X^{\xi_m}\) coprime to three, at least
\[
                    C_m X/[b(\log X)^k]
\]
distinct \(y\in[X,2X]\) reach \(b\) and have \(m\) consecutive ordinary prime grandparents in a fixed interval of diameter \(D\). Every one has exactly two odd transitions and exactly \(S\) shortcut steps to the common grandchild \(y\). Their subsequent first visits to \(b\) consequently have equal clocks and odd counts. The diameter and common grandparent clock depend only on \(m\).

The exact two-step affine tuple and the CRT removal of intervening primes are credited to their predecessors: Freelan 209 and PR224. The present advance is unconditional prime distribution, a growing prescribed destination, and a mark-linear count. The proof does not invoke RH or GRH.

The coordinator checked the two inverse valuations, admissibility at small primes, primitivity after the CRT restriction, and the exclusion of every integer between the extreme forms that is not a selected form. The analytic input is Maynard's dense-clusters theorem applied to each short physical cell. [Maynard's primary paper, §6, (6.2)–(6.11)](https://arxiv.org/pdf/1405.2593) explicitly restricts the positive weighted summands to tuples whose every form has no small prime factor outside the excluded parameter. The present application takes that parameter to be one. Its actual progression hypotheses follow from the [Perelli–Pintz–Salerno short-interval theorem, equation (2) and page 530](https://www.numdam.org/article/ASNSP_1984_4_11_4_529_0.pdf); the lengths and modulus exponents have fixed power margins.

The bad-mark subtraction uses a fixed-dimensional upper sieve. Before using signed divisor weights, the argument relaxes the fixed parity and converts every odd divisor condition into one class of an odd physical modulus. The local progression theorem then supplies a two-sided approximation, including when the two moduli share factors. This avoids subtracting signed weights against a mere one-sided class bound. Selecting the locally near-pure cells leaves the stated positive number of marked prime clusters.

## 4. Actual prime-square recurrent rays have a half-dimensional exceptional family

[Inverse rays through prime squares](../../research/astra-open-range-20261130/explorer_b/INVERSE_RAYS_THROUGH_PRIME_SQUARES.md) constructs uncountably many simple inverse rays at every fixed positive odd ternary-unit root \(a\), each visiting infinitely many prime squares. In the real coordinate
\[
                            r(x)=3^Gx/(2^Ta),
\]
the controlled recurrent limit set has Hausdorff dimension exactly \(1/2\). The class specifies an \(O(\log x)\) total shortcut clock at the selected square visits and remaining residual error \(x^{-1+o(1)}\); the construction has the stronger \(O_a(1/x)\) error.

The new ingredient used in the iteration is a bounded physical endpoint toll in the uniform prime-square supply. The coordinator checked that the initial fibre intercept is \(\exp(O(\sqrt{\log N}))\), the fusion loss is \(O(b2^b/Y)\) in relative terms, and the last inverse-word intercept is bounded. For a sufficiently small growing-target exponent their total physical endpoint error is \(O(1)\).

At each parent retain one common clock and grade among the supplied primes. With \(N_j=H_{j-1}^K\), \(H_j=N_j^2\), there are at least \(cN_j/(H_{j-1}(\log N_j)^3)\) children, separated in real coordinate by \(c/N_j\), while all their descendant residuals lie within \(C/H_j\). Equal conditional masses yield dimension at least
\[
                                (K-1)/(2K-1).
\]
The proof includes the intermediate radius estimates between successive levels; it does not infer Hausdorff dimension merely from an endpoint branching count. Taking the union over large fixed \(K\) reaches \(1/2\). The upper bound counts \(O(\sqrt H(\log H)^2)\) possible prime, time, and grade triples at height \(H\), then uses their \(H^{-1+o(1)}\) covers.

The coordinator also checked the scope of PR222's real-fibre dimension and stationary-tail results. They imply that canonical-almost every inverse ray at the same root visits only finitely many squares. The new recurrent family is exceptional for that law. Neither statement distinguishes the basin of one from a hypothetical other component.

## Verification and next search

The locally recompiled finite/algebraic Lean root count remains **37**, plus the two separately listed PR224 roots. This checkpoint adds written analytic deductions and independent source audits, not extra formal root counts. The outside-only Mazur build and other external formal developments retain their earlier explicit status. The complete-tree repository validation is a structural and bounded-regression gate; it does not verify these infinite theorems.

The [coordinator's global-closure worklog](../../research/astra-open-range-20261130/coordinator/GLOBAL_CLOSURE_WORKLOG.md) records the additional rigidity, dimension, and mass-growth routes that were investigated and why the available inputs do not yet close them. The agents continue pursuing individual forward orbits, simultaneous critical cuts, and arithmetic features specific to an exceptional component.
