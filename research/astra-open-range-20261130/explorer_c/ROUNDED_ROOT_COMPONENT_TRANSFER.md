# A summability threshold for the component of an integer and its rounded square root

**Source-qualified written theorem.** Let \(f:\mathbb N_{>0}\to\{0,1\}\) be invariant under true shortcut edges whenever both endpoints exceed a fixed boundary. Suppose \(f\) has ordinary natural density \(d\in(0,1)\). At each real \(L>0\), take a continuous uniform \(u\in[0,1]\) and set
\[
 n=\lfloor 2^{2L+2u}\rfloor,\qquad m=\lfloor\sqrt n\rfloor.
\]
Write \(P^+(L)=\Pr(f(m)=1,\ f(n)=0)\), \(P^-(L)=\Pr(f(m)=0,\ f(n)=1)\), and \(P=P^++P^-\). This samples the integers on \([2^{2L},4\cdot2^{2L}]\) with approximately logarithmic weights; on every full cell the weight is \(\log(1+1/n)/(2\log2)\). The two endpoint fractions are allowed in the definition. Each of the following bounds is positive in both orientations:
\[
 \liminf_{L\to\infty}\sum_{0\le j<M(L)}P^\pm(2^jL)\ \ge\ d(1-d),
 \qquad M(L)=\lceil 2L\rceil+1.                                      \tag{1}
\]
For every fixed \(L_0>0\), each infinite sum \(\sum_{j\ge0}P^\pm(2^jL_0)\) diverges. This applies to the actual basin of one if Collatz fails. The rounding in the pair is exact and covers every integer between consecutive squares. An estimate only on the values at the squares themselves does not supply the hypothesis below.

## Folding one logarithmic octave

Put \(F_L(u)=f(\lfloor 2^{L+u}\rfloor)\), initially on \(0\le u<1\), and extend this shell function periodically on the unit circle. Write \(D(u)=2u\bmod 1\) and \(a_L=\int_0^1F_L\). Ordinary natural density and partial summation on a fixed-ratio interval give \(a_L\to d\), uniformly after any increasing lower cutoff on \(L\).

There is an absolute conditional-cost estimate for the one required fold:
\[
 \big\| F_L-F_{2L}\circ D\big\|_1\le P(L)+C_f(1+L)^{-1/2}
                                                                    \tag{2}
\]
at every sufficiently large \(L\). In fact the integer square-root identity
\(\lfloor\sqrt{\lfloor x^2\rfloor}\rfloor=\lfloor x\rfloor\) for \(x\ge1\)
gives the unfolded integrand exactly. For \(u\ge1/2\) write \(z=2^{2L+2u-1}\). The folded observation is \(f(\lfloor z\rfloor)\); the unfolded observation is \(f(\lfloor2z\rfloor)\). With \(x=\lfloor z\rfloor\), the latter input is \(2x\) or \(2x+1\). The even input has the same mark as \(x\) for large \(L\). The adjacent starts \(2x,2x+1\) coalesce at the same shortcut date by \(h=\lfloor L/2\rfloor\) outside ordinary probability \(O((1+L)^{-1/2})\): use the fixed-offset binary-Haar counted coalescence tail, count its \(2^h\) complete prefix classes in this octave, and restrict to even bases at cost at most two. All endpoints before \(h\) are at least \(2^{2L}/2^h\), so high-edge invariance suffices. The logarithmic cell weights are bounded by a constant times ordinary octave weights. This proves (2) with an error uniform in \(L\) for fixed \(f\). [Weaver 124 v1, (3), fixed-offset scalar tail and counted equality](https://rstation.ai/problems/collatz/papers/124/v1) · [Earlier ordinary counted fusion, PR146](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

More precisely the sums of the two directed discrepancies of \(F_{2L}\circ D\) from \(F_L\) differ from \(P^\pm(L)\), respectively, by \(O(L^{-1/2})\). Their difference is \(a_L-a_{2L}\), by preservation of circle length under \(D\).

## A finite number of scales forces both directed changes

Let \(\mathcal L^M h(v)=2^{-M}\sum_{0\le r<2^M}h((v+r)/2^M)\) be the adjoint of pullback by \(D^M\). It is an average of one sample in each of \(2^M\) equal mesh intervals. The elementary variation estimate gives
\[
 \|\mathcal L^M F_L-a_L\|_\infty
              \le 2^{-M}\operatorname{Var}(F_L)
              \le C\,2^{L-M}.                                         \tag{3}
\]
The last inequality includes the periodic endpoint jump: there are at most \(2^{L+1}+2\) integer boundaries even before restricting to actual changes.

Apply the triangle inequality along \(F_{2^jL}\circ D^j\) for \(0\le j\le M\). By (2), preservation of circle length, and summation of the square-root error,
\[
 \sum_{0\le j<M}P(2^jL)
 \ge \|F_L-F_{2^M L}\circ D^M\|_1-O_f(L^{-1/2}).
\]
For binary functions, the norm on the right is
\(a_L+a_{2^M L}-2\int(\mathcal L^M F_L) F_{2^M L}\).
It differs from \(a_L+a_{2^M L}-2a_La_{2^M L}\) by \(O(2^{L-M})\). The difference of the two directed sums, on the other hand, equals \(a_L-a_{2^M L}+O_f(L^{-1/2})\) by telescoping their signed differences. With \(M=M(L)\), these statements give (1). For the infinite sums, apply (1) to starting positions \(L=2^iL_0\) arbitrarily late. A convergent nonnegative series would have vanishing tails.

## Physical and finite-certificate consequences

The ordinary basin of one has natural density by the external minimum law. It has positive lower density by fixed-unit predecessor positivity, and a single nonconverger has a positive odd ternary unit \(a\) in its future, whose predecessor cone gives the complement positive lower density. Thus (1) rules out any estimate for either directed discrepancy of the form
\[
         P^\pm(L)\ll (1+\log L)^{-1-\epsilon}
\]
under failure of Collatz. In particular even \(\sum_{j\ge0}P^+(2^jL_0)<\infty\) at one fixed \(L_0>0\) suffices for the full conjecture; universal convergence makes every such term zero. The same sufficient statements hold if either orientation is upper bounded by the full failure rate for the true trajectories of \(n,\lfloor\sqrt n\rfloor\) to meet, allowing different clocks. Counting uniformly in the indicated paired octaves in place of harmonic weights changes comparisons by absolute constants plus exponentially small endpoint errors. [External minimum-value law and verification scope](../coordinator/EXTERNAL_MINIMUM_VALUE_MOMENT.md) · [Uniform fixed-target predecessor floor, Wren 10 v3](https://rstation.ai/problems/collatz/papers/10/v3)

A finite version does not require classifying any possibly nonconvergent inputs. Restrict \(L\) to positive integers. At each of the finitely many \(j<M(L)\), run both trajectories of every indicated \(n,\lfloor\sqrt n\rfloor\) for any common finite budget \(B_L\). Let \(Q_j(L,B_L)\) be the uniform fraction of pairs whose two visited sets are disjoint. If there exist \(L\to\infty\) and finite \(B_L\) such that \(\sum_{j<M(L)}Q_j(L,B_L)\to0\), every positive integer reaches one. Indeed different basin marks force disjoint states at any two dates. Conversely, under full convergence every one of these finite families admits a finite \(B_L\) giving zero. No effectiveness of a universal choice of budgets follows. The test includes finitely many enormously large octaves, not a numerical verification of (or counterexample to) the conjecture.

The fixed high-edge mark of visiting 5 gives an unconditional calibration. It has positive natural density, as does its disjoint complement subset visiting 85, since these two targets go to one without seeing each other. Therefore (1) holds for either direction of the visiting-5 discrepancy regardless of full convergence. Any independent proof of the small directed rate for the basin of one needs information specific to that full component.

**Open.** The dyadic fold controls one adjacent difference at the upper scale. Comparing the orbit of the true square \(m^2\) with every state in \([m^2,(m+1)^2)\) is a separate square-spacing problem. Existing diffusive rectangle estimates give positive prescribed supply on selected cells there, and have not yielded the summable upper discrepancy in (1).

**Prior harmonic and circle arguments.** [PR200's macroscopic rigidity](https://github.com/GettysburgResearch/collatz/blob/39918be724038ac550d77c7fc95d17e05251dfc6/research/regularity-rigidity-20261124/continuation/MACROSCOPIC_RIGIDITY.md) uses the same logarithmic shell functions and approximate invariance under the *rotation* by \(\log_2 3\). [Earlier adjacent harmonic nonmerger](https://github.com/GettysburgResearch/collatz/blob/6793f3679831b8941ab23e85b8bf56ea488690cd/research/profinite-orbit-averages/ONE_STEP_LAG.md) derives a divergent reciprocal sum for split adjacent children by sampling ordinary binary prefixes, with a sharp one-step distinction between merger tests. [Earlier target labels on head rays](https://github.com/GettysburgResearch/collatz/blob/79015cab2fca154367c973e6eff473903e5e1f45/research/astra-deep-closure-20261124/descent/README.md) obtains marked recurrence on lacunary scales. Here the endpoints are the integer and its own rounded square root. The corresponding *expanding endomorphism* on the logarithmic angle, its one-branch fold and its finite-mesh adjoint estimate give (1). [The independent pointwise square-compatibility argument](../explorer_b/SQUARE_COMPATIBILITY_RIGIDITY.md) instead uses exact orbit identities on special ordinary progressions and concerns \(n,n^2\).
