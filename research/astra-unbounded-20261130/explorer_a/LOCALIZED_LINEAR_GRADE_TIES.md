# A linear range of parity grades at an ordinary first landing

**Prior inputs.** The simultaneous signed and centered family contraction and sparse-degree estimate are established in [PR222, mixed families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md). The finite-family diffusive first-resonance and ensuing physical fusion are treated in [coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md). The estimate below concerns all tie-capable grades in the full linear band at an actual first landing.

At the first odd state \(x=x_B\le B\) of an ordinary trajectory, give the positive integral replacements
\[
       z=(3^{g_+}x+d)/3^{g_-},\qquad g_+=\max(g,0),\quad g_-=\max(-g,0)
\]
initial effective odd count \(g\), relative to the native count zero. Put \(\ell=\log B\) and \(h=\lfloor 10^{-4}\ell\rfloor\). There is an absolute \(\kappa_0>0\) with the following property. Allow **every** integer \(|g|\le h,\ |d|\le \exp(\kappa_0h)\) in the family, and fix \(\epsilon>0\). Except on an event of probability \(O_\epsilon(h^{-1/2+\epsilon})\), each arm whose effective odd count ever equals the native count in \([h/3,2h/3]\) has exactly the native state and count by date \(h\). Integer dates in a real interval are understood throughout. An initial count with \(|g|>h\) cannot tie in this window even if its physical offset is unlimited.

The ordinary source may be uniform in an octave \((X,2X]\) with \(B\le X^{.97}\), or a fixed nonperiodic odd ternary unit's natural precursor ray sampled at its last odd exit from the cut. In the second case the constant can also depend on the root. The same conclusion holds throughout any geometrically increasing logarithmic tower of cuts, with total bad probability \(O_\epsilon((\log B_{\min})^{-1/2+\epsilon})\) for \(0<\epsilon<1/2\). Concerning the first source, only cuts below the specified limit are included. For a full-measure collection of natural rays, the result holds at every sufficiently high cut in a fixed such tower.

The [real boundary proof](REAL_BOUNDARY_DETERMINES_THE_RAY.md) established the tie conclusion for initial grade \(O(\ell^{.56})\) and subexponential offsets in \(\ell\). The wider range and improved probability here follow by discarding at an early date the grades that would need an exceptional binomial excursion to reach a tie. The operation does not use whether they actually tie later.

## Finite binary experiment

Condition on the residue \(\rho=x\bmod 3^h\). In the common Haar variable \(u=(x-\rho)/3^h\), an integral arm is \(3^{h+g}u+c\), with \(c\) integral. The native grade before a common shift is \(h\). In the real affine representation on each binary prefix, use the common rational translate
\[
           U=u+\rho/3^h,\qquad z=3^{h+g}U+R_z(0),
             \qquad R_z(0)=d/3^{g_-}.
\]
Here the displayed real translation concerns the offsets. For conditional binary Haar probabilities one still uses the integer-affine formula in \(u\). In particular each arm has odd slope in the fresh bits, on every realized common prefix. At a fixed grade the offsets belong to one translate of \(\mathbb Z\), by evaluating at an ordinary lift on the prefix. The offset recursion remains \(R'=(3^bR+b)/2\) on branch \(b\).

Let \(M_t\) count distinct grade-offset pairs, \(V_t\) be the sum of \(|R|^{1/2}\) over them. The contraction in [sharp simultaneous fusion, (5)–(6)](SHARP_SIMULTANEOUS_COUNTED_FUSION.md) gives, from any fixed or prefix-measurable family of initial grade width \(G\),
\[
          \mathbb E(V_{t+j}+M_{t+j}\mid {\cal F}_t)
       \le C[\lambda^j V_t+G+j+1],\qquad 0<\lambda<1.                \tag{1}
\]
After any pruning, \(G\) means the width of the retained grades at the restart date, not that of the whole original family. The proof of (1) uses solely the odd slopes, equal-grade spacing and the displayed branch recursion, each preserved by the common shift. For \(H=\exp(\kappa_0h)\), \(V_0\le C(h+1)(H+1)^{3/2}\). Take \(\kappa_0>0\) so small that \(\lambda^{\lfloor h/16\rfloor}(h+1)(H+1)^{3/2}=O(1)\). Since \(G=2h\), at \(t_0=\lfloor h/16\rfloor\) one has \(\mathbb E(V_{t_0}+M_{t_0})=O(h)\).

Conditional on the joint prefix at \(t_0\), any single surviving arm's future raw parities are iid fair for the remaining horizon. They form a full parity-word permutation of fresh binary digits under an odd-affine map. For any fixed \(A>0\), by the maximal binomial bound or a union over \(0\le j\le h-t_0\),
\[
 \Pr\!\left(\exists j\le h-t_0:\big|Q_j-j/2\big|>C_A\sqrt{h\log(2+h)}
                     \,\middle|\,{\cal F}_{t_0}\right)\le C_Ah^{-A-2}.
\]
Use this separately for the native arm and each of the prefix-selected representatives, whose expected number is \(O(h)\). Pay \(O_A(h^{-A})\) for the joint bad event. If a representative can ever tie the native arm after \(t_0\) off this event, its grade at \(t_0\) is within \(2C_A\sqrt{h\log(2+h)}\) of the native grade there. Retain only this initial band and the native arm. This is a measurable selection at \(t_0\); all its subsequent bounds are unconditional on the preceding good event.

Write \(W=4C_A\sqrt{h\log(2+h)}+2\). At \(t'_0=t_0+\lceil C'\log(2+h)\rceil\) the trimmed family's expected combined energy and count is \(O(W)\), by restarting (1), taking expectations and using the untrimmed \(O(h)\) energy at \(t_0\). Its grade span is at most \(W+t'_0-t_0=O(W)\). Now order the remaining representatives by grade. Conditional on this second prefix, the sum of the adjacent scalar upper-bound numerators with exponent \(1/2\) is \(O(M+V+W)\) as in [(7) of the sharp family proof](SHARP_SIMULTANEOUS_COUNTED_FUSION.md). At \(t_1=\lfloor h/4\rfloor\), the expected number of distinct trimmed representatives is at most
\[
             1+O(W/\sqrt h)=O(\sqrt{\log(2+h)}).                       \tag{2}
\]
Indeed fewer connected components can survive than one plus the number of adjacent pairs failing to merge. For bounded \(h\) every probability estimate follows after changing the constant.

Over all dates \(t_1\le s\le h\), (1) gives expected untrimmed energy \(O(h)\) at each date. With probability \(1-O(h^{-4})\), every retained offset at all such dates is at most \(h^{12}\) in magnitude, by Markov and a union over dates. For each of the representatives at \(t_1\), stop at its first effective tie with the native grade in the central window. At this prefix a difference of offsets is an integer \(d'\). If both offsets are small, \(|d'|\le 2h^{12}\). Its own chance of failing to join from this exact stopped prefix to \(h\) is at most
\[
        C_\eta(1+|d'|^\eta)/\sqrt h,
\]
by [the scalar Leen estimate as quoted by Weaver 124, equation (3)](https://rstation.ai/problems/collatz/papers/124/v1). A large offset was paid as an unconditional exceptional event. Summing the stopped-prefix estimate using (2), then choosing \(\eta>0\) sufficiently small for the prescribed \(\epsilon\), proves the claimed \(O_\epsilon(h^{-1/2+\epsilon})\) tail. A Haar base conditioned on one low bit costs at most a factor two. No independence between arms or between their stopping dates is used.

## Returning to actual positive landings

Use the smooth-source stop, continuous comparison and passage telescope of the [ordinary landing theorem](REPEATED_PERTURBATIONS_AT_TRUE_FIRST_LANDINGS.md). Its binary budget \(L_2=\lceil .21\ell\rceil+5\) and ternary budget \(3^h\) have product at most \(B^{.16}\) for large \(B\). Thus the original coupling error and frozen true-passage test have the same bounds. Given the landed parity and the exposed ternary residue, \(u\) has all \(h\) remaining binary digits uniform up to its first-bit condition. Integrality of the displayed arms depends solely on \(\rho,g,d\). One may include negative-valued arms in the finite symbolic test and retain positive ones upon specializing to the actual integer. The same conditional binary result applies to the full family. In fact, at a successful moderate landing \(x\ge B^{1-10^{-4}}\), every displayed arm is positive and remains above \(B^{1/1.001}\) for \(h\) ticks, using \(2^{-h}(B^{1-10^{-4}}-H)/3^h>B^{1/1.001}\). Transport the joint test and sum over the tower as in the cited proof. For the natural precursor law, apply the same last-exit test and division by the positive ordinary target density as in [the finite posterior argument](FINITE_POSTERIOR_OF_AN_ORDINARY_INVERSE_RAY.md).

In particular, arms of different ordinary components cannot change relative grade sign through a zero in the central window on these good landings. Several such families can be tested at once on the logarithmic tower, without assuming their events independent. Native relative grades here may grow as a positive multiple of \(\log B\). The native *absolute* inverse odd depth is typically \(\log B/\log(4/3)\), far larger than \(h\), and the existence of a tie for a specified high-grade arm requires separate information. These estimates do not establish a return to a bounded absolute grade on an escaping component.

The [finite exact replay](check_localized_grade_ties.py) checked 193,126 rational-center offset updates and the prefix pruning implication for 35,278 delegates that later tied. Its [counts](../../../reports/astra-unbounded-20261130/explorer_a/localized-grade-ties.json) agree with optimized Python. The scalar probability bound and the ordinary passage theorem enter as written source inputs. The localization suggestion and its relevance to absolute grades came from the coordinating researcher.
