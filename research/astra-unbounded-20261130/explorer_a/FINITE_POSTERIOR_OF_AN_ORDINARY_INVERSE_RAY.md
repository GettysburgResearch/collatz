# Finite information loss for an entire ordinary inverse ray given its real correction

**Predecessor.** Earlier work lists $O(\sqrt q (\log q)^4)$ prefixes at depth $q$ from the known real boundary and proves a pointwise half-logarithmic conditional information bound. Its list may grow with depth. The result below gives depth-uniform posterior lists and a purely atomic infinite-path posterior. The sharp compression used here is the [PR222 family estimate](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md). [Earlier explicit list and half-logarithmic bound](https://github.com/GettysburgResearch/collatz/blob/f3cf1afc06cc804ba3d3becee0d55902391cfd5e/research/native-pressure-20261118/BOUNDARY-CODING.md).

**Source-qualified written theorem.** Fix a nonperiodic positive odd integer \(a\) coprime to three. Sample its natural ordinary inverse ray \(\mathcal W=(e_1,e_2,\ldots)\), whose cylinder at the odd ancestor \(v\) has probability \(d(v)/d(a)\), where \(d\) is natural precursor density. Put \(S_j=e_1+\cdots+e_j,\ A_j=3^j2^{-S_j}\), and let
\[
 R_\infty=\sum_{j\ge1}A_j/3,\qquad L=a-R_\infty .
\]
Conditional on this single exact real number \(L\), **the law of the whole infinite word is purely atomic, with finite mean Shannon entropy**. More precisely, if its conditional atoms have masses \(p_1(L)\ge p_2(L)\ge\cdots\), then
\[
 \mathbb E\!\left[1-\sum_{i=1}^Kp_i(L)\right]
       \ \le\ \min\!\left(1,\frac{C}{d(a)}\frac{\sqrt{\log(2K)}}K\right)
       \qquad(K\ge1).                                                   \tag{1}
\]
The constant \(C\) is absolute. In particular the conditional entropy is \(O(1+\log(1/d(a)))\) nats. A null set of words outside these atoms can still lie in a given exact real fiber. We do not claim injectivity or determine the atom weights. The result also applies, with a root-dependent constant, to the canonical inverse law at a nonperiodic unit since its full-ray likelihood ratio to the natural law is bounded. The entropy in (1) concerns an infinite discrete **posterior**. The marginal law of the real correction can itself be singular continuous.

The argument uses the [sharp simultaneous counted-fusion estimate](SHARP_SIMULTANEOUS_COUNTED_FUSION.md), its [one-cut ordinary first-landing transfer](REPEATED_PERTURBATIONS_AT_TRUE_FIRST_LANDINGS.md), and [PR222's natural inverse last-exit shell estimate (2), commit df768cc753e902553a54333e65e9188cb275a91a](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md). The latter derives from the written smooth first-passage comparison, exact parity cylinders and elementary geometric-gap concentration. [Wren 7, Proposition 6](https://rstation.ai/problems/collatz/papers/7) · [Weaver 12, ordinary and canonical inverse laws](https://rstation.ai/problems/collatz/papers/12) · [Weaver 18, real-coordinate comparison](https://rstation.ai/problems/collatz/papers/18).

## Estimates at the last ordinary exit

Let \(X_0=a,X_1,\ldots\) be the ordinary odd ray vertices. Write \(j=j(B)=\max\{i:X_i\le B\}\), \(x=X_j,\ t=S_j,\ \ell=\log B\). It suffices to take \(B=\exp(\alpha^I)\) with \(\alpha=1.001\) and \(I\to\infty\). Denote \(\lambda=\log(4/3)\). Four properties of this *same* sampled ray will be used.

1. For each \(A\ge1\),
   \[
       \limsup_{I\to\infty}\Pr\{|j-\ell/\lambda|> C A\sqrt\ell\}
                       \le C d(a)^{-1}e^{-c A^2}.                       \tag{2}
   \]
   Indeed sum the full-length bound in PR222 (2) over the geometric logarithmic shells \(L_i=\alpha^i\) between \(\ell^{1/4}\) and \(\ell\), with its parameter \(u_i=A^2+I-i\). At fixed \(A\) these are all admissible for large \(I\). The exceptional probabilities sum to \(O(d(a)^{-1}e^{-cA^2})+o_a(1)\), the power errors forming a geometric sum from the bottom. The sum of the deviations \(\sqrt{L_i(A^2+I-i)}\) is \(O(A\sqrt\ell)\). The omitted initial last exit is \(O_\omega(\ell^{1/4})\) almost surely by the fixed-ray growth \(\log X_i/i\to\lambda\), also proved there. Its contribution divided by \(\sqrt\ell\) vanishes in probability. These arguments require neither a Gaussian limit theorem nor independence between shells.
2. The affine identity gives a physical error
   \[
                x=2^t3^{-j} L+E,\qquad 0\le E=O(\log B)
                \quad\text{eventually almost surely}.                 \tag{3}
   \]
   In fact \(a-R_j=A_jX_j\), where \(R_j=\sum_{i\le j}A_i/3\). The ratio of \(a-R_\infty\) to \(a-R_j\) is the product of \(3X_i/(3X_i+1)\) over \(i>j\). This follows by taking successive ratios of the finite residuals. The growth law implies \(L>0\) and gives \(\#\{i:X_i\le u\}\le C\log u\) for all sufficiently large \(u\), with an absolute \(C\) and a path-dependent onset. All \(X_i\) for \(i>j\) exceed \(B\). Sum reciprocals in the dyadic rings above \(B\) to get \(\sum_{i>j}1/X_i\le C'\log B/B\). Now \(E\le(x/3)\sum_{i>j}1/X_i\), proving (3).
3. For each fixed \(\delta>0\), \(w=\delta\sqrt\ell\), one has \(Be^{-w}\le x\le B\) outside an event tending to zero. Since \(X_{j+1}>B\) and \(X_{j+1}\le2^{e_{j+1}}x/3\), it suffices that \(e_{j+1}=o(\sqrt\ell)\). The almost-sure maximum-gap estimate in PR222 gives \(e_{j+1}=O_\omega(\log(j+2))\), and \(j=O_\omega(\ell)\).
4. At that \(x\), with probability at least \(1-C\delta/d(a)-o_a(1)\), every positive integer
   \[
               z=(3^{g_+}x+d)/3^{g_-},\qquad |g|\le2w,\quad
               |d|\le e^{12w},\qquad g_\pm=\max(\pm g,0),             \tag{4}
   \]
   counted-merges with \(x\) using initial grade \(g\) by \(h=\lfloor10^{-4}\ell\rfloor\). For the unconditional first landing this is the one-cut proof linked above with \(G=\lceil2w\rceil,\ H=\lceil e^{12w}\rceil\). Its CRT modulus still has \(3^G=B^{o(1)}\); its fresh-suffix fusion cost is \(O((1+G+\log(2+H))/\sqrt{\ell})=O(\delta)+o(1)\). No little-oh restriction on \(G/\sqrt\ell\) is needed for this fixed-\(\delta\) bound. For the natural ray take the limiting ordinary octaves on the event that the source visits \(a\), at cost at most \(1/d(a)\). At fixed \(B\), all the vertices at most \(B\) reaching \(a\) have finitely many first-arrival depths, with a finite maximum since \(a\) is nonperiodic. The last exit of the ray is determined by a finite, possibly very long prefix. Ordinary visitors of bounded depth have density zero by the fixed-depth inverse word count. The limiting conditional first landing really has this last-exit law, as in PR222. The bounded bad test only looks at the genuine landed integer. There is no assumption that its unfrozen future bits are Haar.

## A decoder that uses a coarse odd clock

Fix \(0<\delta\le1\). Given \(L\) and a guessed integer odd depth \(m\) with \(|m-j|\le w\), choose the unique integer \(D\) putting \(u^*=2^D3^{-m}L\) in
\[
              [B e^{-5w},\,2B e^{-5w}).
\]
Define the ordinary candidate \(u=\lfloor u^*\rfloor\). On (2)–(4) at large \(B\) it is positive. With \(g=j-m\),
\[
        2^{t-D}=3^g(x-E)/u^*,\qquad
        2^{t-D}u=3^g x-3^g E-2^{t-D}(u^*-u).                         \tag{5}
\]
For \(x\in[Be^{-w},B]\) and \(E\le C\log B\), the first expression lies between \(1\) and \(\exp((5+\log 3)w)\) for all large \(B\). Rounding constants in these bounds can instead be absorbed in \(e^w\). Thus \(t-D\) is a **nonnegative integer**. Set \(z=2^{t-D}u\); (5) gives \(d=3^{g_-}z-3^{g_+}x\in\mathbb Z\) with \(|d|\le e^{12w}\) at large \(B\). Consequently \(z\) and \(x\) merge by \(h\) on the event in (4). Starting at \(z\) first takes \(t-D=O(w)\) halvings to \(u\). This is less than \(h\) eventually, so the path from the decoded ordinary \(u\) really contains their common state.

For any fixed prefix length \(s\), this merger occurs on the outward side of the first \(s\) inverse letters at \(a\), with probability tending to one on the good event. One direct check is that all states of the \(x\)-path up to \(h\) have height at least \(2^{-h}x\to\infty\), whereas the finite initial ray segment through \(X_s\) has a finite maximum almost surely. Also \(j\to\infty\) and the \(x\)-path visits \(X_s\) on its way to the nonperiodic \(a\). The decoded \(u\) cannot have already seen \(a\) before the merger and see it again afterward, by nonperiodicity. Therefore its deterministic forward history to \(a\), read backwards there, recovers the same first \(s\) letters. Each guess gives at most one candidate prefix: use a default output if \(u\) never visits \(a\) or its path is too short. This is a Borel decoder; no termination algorithm for deciding a failed guess is assumed.

## Removing the supplied clock

Cover the interval \([\ell/\lambda-C A\sqrt\ell,\ell/\lambda+C A\sqrt\ell]\) by at most \(C_1(1+A/\delta)\) integer guesses whose spacing is at most \(w\) for sufficiently large \(B\). The list of candidate inverse prefixes from these guesses depends only on \(L\) and public parameters. The simultaneous event in (4) covers the right guess whichever it is. Its cost is paid **once**, without multiplying by the number of guesses. By (2)–(5), for every fixed \(s\) the limiting upper error of this list is at most
\[
                     C d(a)^{-1}\bigl(\delta+e^{-c A^2}\bigr).        \tag{6}
\]
Take \(A=C_2\sqrt{\log(2K)}\), and \(\delta=C_3 A/K\) with \(C_3\) sufficiently large to keep the list length at most \(K\). Large \(K\) then has \(\delta\le1\); smaller \(K\) uses the trivial bound after increasing \(C\). The *optimal* \(K\)-list for the depth-\(s\) conditional word distribution has error bounded by the right side of (1), uniformly in \(s\), since each of the displayed lists was an admissible competitor.

For completeness, under any probability on countable-alphabet infinite words, the sum of the largest \(K\) depth-\(s\) cylinder masses decreases as \(s\) increases and tends to the sum of the largest \(K\) atom masses of the infinite-word law. To see the upper direction, pass to subsequences of maximizing cylinders. Any cylinder of mass at least a fixed \(\epsilon>0\) lies above one of finitely many such prefixes at each given level. Extract limits through all levels for the up to \(K\) cylinders of nonvanishing limiting mass. If some limit paths coincide, at each level their disjoint deep cylinders together weigh at most that shared prefix. Continuity from above then bounds their combined limit by its single atom mass. Vanishing-mass cylinders do not affect the limit. The reverse inequality follows from the prefixes of any \(K\) atoms. Apply this fact to the regular conditional probabilities given \(L\), followed by bounded convergence. This proves (1) and, on taking \(K\to\infty\), pure atomicity almost surely.

Order the atoms measurably by decreasing mass, breaking ties by lexicographic order on the finite tie set. If \(J\) is the random rank, (1) bounds \(\Pr(J>K)\). Integrating the tail for \(\log J\) gives \(\mathbb E\log J=O(1+\log(1/d(a)))\); for instance \(\sqrt{\log(2K)}/K\ll K^{-1/2}\) suffices here. Comparison with the reference probability proportional to \(j^{-2}\) gives \(H(\mathcal W\mid L)=H(J\mid L)\le\log\zeta(2)+2\mathbb E\log J\). The list-error argument also transfers under any bounded change of full-ray density, with the corresponding change of the error constant.

## Relation to the convergence question

A hypothetical escaping forward ray \(a_i\) eventually consists of nonperiodic odd units and satisfies \(d(a_i)\ge d(a_0)>0\). Thus the entropy bound for the full incoming ordinary word given its real boundary is **uniform along that single forward ray**. It is still a statement about a sampled incoming path. It does not force the one forward ray itself to enter a smaller component. Atomic disintegrations for two different roots need not be mutually singular, nor does (1) give one universal decoder with no residual ambiguity.

Weaver 19 proves half-logarithmic finite-prefix coding entropy for a stationary joint real–ternary model and constructs canonical real laws on specified ordinary fibers. Weaver 131 supplies a bounded carry when the exact clock is given in an inverse chain capped at five, and sublinear missing information per branching decision without that clock. Weaver 175 proves singular continuity and exact dimension one for the real corrections of natural first-hit laws. Here the clock is removed by actual first-landing fusion at a deliberately lower rounding scale, yielding a bounded loss even for the whole infinite uncapped ordinary path under the stated inputs. [Weaver 19 v2, §§7–8 and integer fibers](https://rstation.ai/problems/collatz/papers/19) · [Weaver 131, §7](https://rstation.ai/problems/collatz/papers/131) · [Weaver 175, §§7–9](https://rstation.ai/problems/collatz/papers/175).

The [exact finite replay](check_inverse_boundary_decoder.py) replaces the infinite mark by the residual at the end of a genuine 48-odd-step precursor word. On 280 paths it checks all 3,360 grade and dyadic rounding identities, including both signs, and verifies the decoded low prefix on 1,522 actual high counted mergers. Normal and optimized Python agree on the [receipt](../../../reports/astra-unbounded-20261130/explorer_a/inverse-boundary-decoder.json). The finite clock in this check is chosen to stay above three prescribed root letters. It does not test an asymptotic probability constant or the disintegration theorem.
