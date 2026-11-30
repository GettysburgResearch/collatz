# Adversarial perturbations at a tower of genuine ordinary first landings

**Prior inputs.** PR222 proves the underlying sharp family estimate, including signed intercepts and arbitrary grade ranges. It also transports additive blocks of radius $\exp((\log B)^\beta)$ to all late true last exits on a fixed ordinary inverse ray. The present formulation uses all signed-grade rational arms at successive cuts, permits adaptive repeated interventions, and tracks their exact grade changes before the next physical cut. [Mixed families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) · [Prior ordinary last-exit theorem, last section](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md).

**Source-qualified written theorem.** Choose \(0<\beta<1/2\), \(\alpha=1.001\), and a sufficiently large bottom scale \(Y\). For a uniform ordinary positive integer \(n\in(X,2X]\), take all cuts \(B=Y^{\alpha^j}\), \(j=0,1,\ldots\), satisfying \(B\le X^{.97}\). At each cut let \(x_B\) be the first actual **odd** orbit state at most \(B\), after removing any initial halvings. With probability at least
\[
                   1-O_\beta((\log Y)^{\beta-1/2})                    \tag{1}
\]
all these landings exist, with the following property simultaneously. Put \(\ell=\log B,\ G=\lfloor\ell^\beta\rfloor,\ H=\lfloor e^{\ell^\beta}\rfloor,\ h=\lfloor10^{-4}\ell\rfloor\). At \(x=x_B\) allow **every** positive ordinary replacement in the set
\[
 \left\{z=\frac{3^{\max(g,0)}x+d}{3^{\max(-g,0)}}:
          g\in\mathbb Z,\ |g|\le G,\ d\in\mathbb Z,\ |d|\le H,\
          z\in\mathbb Z\right\}.                                      \tag{2}
\]
All replacements satisfy
\[
           T^h z=T^h x,\qquad  g+Q_h(z)=Q_h(x),                        \tag{3}
\]
and all their states through this date exceed \(B^{1/\alpha}\). In particular one may choose interventions as in (2), or omit them, at **every successive cut in chronological order**, with complete knowledge of the original trajectory and all possible choices. Each modified path regains the original state before the next cut and preserves its original raw arrival date there. Its odd count on each modified segment changes by exactly the negative of the chosen \(g\). This controls all combinations of perturbations. No multiplication by the number of possible interventions occurs in (1).

The constants are uniform in the upper source scale. The assertion is empty if there is no retained cut. It also holds when sampling only odd integers on the original octave. It can be conditioned on any subpopulation whose original sampling probability is bounded below, with the corresponding division of the error. The degree, perturbations and bottom scale here are independent choices from the displayed ranges. All clocks are for the one-halving shortcut map.

## The two inputs

Use the [sharp affine-family counted-fusion bound](SHARP_SIMULTANEOUS_COUNTED_FUSION.md). With fresh binary base, the whole family \(3^k u+c\), \(0\le k\le2G\), \(|c|\le3^{2G}+H\), has its effective counts and states merged by \(h\) except with probability
\[
                 O((1+G+\log(2+H))/\sqrt{h+1}).                      \tag{4}
\]
Conditioning a Haar base on one parity costs at most a factor two.

The external ordinary input is Wren's smooth-scale comparison for the first **odd** passage. Its main term is the same at all source scales between \(b^\alpha\) and \(b^{\alpha^2}\), with \(O_A((\log b)^{-A})\) total-variation error at cutoff \(b\). Include a cemetery state for failed passage by complementing the total successful mass. For a bounded test of the first landing at \(B<b\), composed with continuation of the first landing at \(b\), the comparison applies with the same order. A previously failed passage cannot have visited \(B\); a successful overshoot below \(B\) already is the required landing. Telescoping at \(b=V^{1/\alpha}\), \(V=B^{1.01},V^\alpha,V^{\alpha^2},\ldots\), costs \(O_A((\log B)^{-A})\) uniformly up to any chosen smooth source scale at least \(B^{1.01}\). All such cutoffs \(b\) exceed \(B\). An intermediate final scale uses the same comparison interval. This is a bounded test of the *actual ordinary landing*. The comparison can be applied after defining the entire bad family at that landing.

[Fourier Wren, *Collatz orbits from a dyadic block*, v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7) · [Weaver, *Microscopic occupation from smooth Syracuse passage laws*, §§A.2–A.3, telescope and real-coordinate coupling](https://rstation.ai/problems/collatz/papers/18) · [PR225, first-passage transfer of a selected affine-state list, pinned at c23f820a1c2a1b9a6ab109e8bd47c6d3d6f49a0d](https://github.com/GettysburgResearch/collatz/blob/c23f820a1c2a1b9a6ab109e8bd47c6d3d6f49a0d/research/astra-open-range-20261130/explorer_b/TRUE_PREMINIMUM_PAIR_WORDS.md)

## One actual landing with a fresh finite suffix at an approximating stop

We prove a single-cut error \(O_\beta(\ell^{\beta-1/2})\) at the moderate source \(V=B^{1.01}\). Fix a nonnegative smooth compactly supported density on the archimedean log scale. The corresponding continuous real coordinate \(Z\asymp V\) has density \(O(1/V)\). Use the coupling of Weaver 18, §A.3, now with
\[
       L_2=\lceil .21\ell\rceil+5,\qquad M=3^G\,2^{L_2}.
\]
Independently choose an odd residue \(R\bmod M\) uniformly and let \(n=M\lfloor Z/M\rfloor+R\), using \(0\le R<M\). This differs in total variation from the smooth odd source by \(O(M/V)\), as follows by averaging its smooth density in the successive \(M\)-cells. In particular \(|n-Z|\le M\). Its binary input tape through \(L_2\) bits, conditional on the initial odd bit, is uniform, independent of both \(Z\) and \(n\bmod3^G\).

Let \(j_1=\lfloor .20\ell\rfloor\). For all raw \(t\le j_1\) the exact forward identity is
\[
 T^tn=3^{Q_t}2^{-t}n+E_t,\qquad 0\le E_t\le (3/2)^t-1 .
\]
The last bound is attained by the all-odd formal word and follows from the branch recursion. Since \(M\le B^{.16}\) for large \(B\), uniformly over every admissible prefix,
\[
             |T^t n-3^{Q_t}2^{-t}Z|\le B^{.3}.                       \tag{5}
\]
With probability \(1-O(\ell^2 B^{-.7})\) the continuous \(Z\) satisfies \(|3^a2^{-t}Z-B|>2B^{.3}\) for all \(0\le a\le t\le j_1\). Indeed only \(3^a2^{-t}\asymp B/V\) can be ambiguous on its support; each ambiguity interval has probability \(O(B^{-.7})\). Crucially this screening depends on \(Z\) alone. On its complement to the ambiguity event, (5) makes the true crossing comparisons exact in the following model. Stop at the first odd parity date \(\sigma\le j_1\) with \(3^{Q_\sigma}2^{-\sigma}Z\le B\). Conditional on \(Z\), the event \(\{\sigma=t\}\) uses only the first \(t+1\) binary bits, including the parity of the current state. It does not inspect the later bits used in (4).

The model stops by \(j_1\) except with probability \(O(B^{-c})\). For every \(t\) between \(.15\ell\) and \(.20\ell\), a Chernoff bound gives \(Q_t\le(.5+.02)t\) outside a single exception \(O(B^{-c})\). The raw parity word under an odd Haar input has its first bit one and all later bits iid fair, by the binary word bijection. Since \(\log2-(.5+.02)\log3>.12\), throughout this window \(3^{Q_t}2^{-t}Z<B\) for large \(B\). The chance of no odd bit in the window is exponentially small in \(\ell\). Also, except with probability \(O(B^{-c'})\), no run of zeros of length \(10^{-4}\ell/\log2-O(1)\) occurs through \(j_1+1\), by the union bound on consecutive fair bits. The first odd crossing starts above \(B\) and its previous odd state exceeds \(B\). The short terminal run, and the fact that one step can shrink a state by at most two, imply \(x_B\ge B^{1-10^{-4}}\), after adjusting the absolute \(O(1)\) in the run cutoff. These small failure events are charged marginally. The post-stop fusion estimate below conditions on stopped prefixes, without conditioning the future on any run restriction.

On a stopped cylinder write \(\rho\in[0,3^G)\) for \(x_B\bmod3^G\). This residue is already known after conditioning on \(n\bmod3^G\) and on the exposed binary prefix: clear \(2^\sigma\) in the exact affine identity, a unit modulo \(3^G\). Put \(u=(x_B-\rho)/3^G\). Conditional on these data, the finite binary residue of \(u\) through the required \(h\) future bits is uniform on one parity class. Indeed with \(n=r+2^\sigma m\), the coefficient of \(m\) in \(x_B\) is \(3^{Q_\sigma}\), an odd integer; the observed oddness of \(x_B\) fixes just one bit of \(m\). CRT with the independently sampled ternary residue preserves uniform remaining binary digits, and division by the fixed odd \(3^G\) is a binary unit. The budget \(\sigma+1+h+1\le L_2\) suffices. This conclusion concerns the model stop on screened \(Z\), where it agrees with the actual positive landing.

Every integral value in (2) now has the form \(3^{G+g}u+c\), with integral \(|c|\le 3^{2G}+H\). The native value \(x_B\) is the \(g=0,d=0\) member. The compatibility conditions for negative \(g\) depend only on \(\rho\) and \(d\). Invoking (4) **once** for this whole enlarged integer family proves (3) with the claimed single-cut cost. There is no union over the \(O(\ell)\) possible stopping dates or over the potentially much larger number of offsets.

Finally \(z\ge (x_B-H)/3^G\) throughout (2). For all large \(B\),
\[
        2^{-h}(x_B-H)/3^G>B^{1/\alpha}.
\]
Indeed \(1-10^{-4}-10^{-4}\log2>1/1.001\), and \(G=o(\ell)\), \(H=o(x_B)\). This proves the required separation from the next cut by a deterministic height bound for every arm.

## Returning to the original natural sampling

Define the bad test at \(B\) to include a failed landing, a landing below \(B^{1-10^{-4}}\), or failure of any comparison in (3). On actual ordinary integers it is a bounded function of the landing alone, with value one at the cemetery state. The telescope above takes the moderate-source estimate to each fixed smooth source scale at least \(B^{1.01}\), uniformly in that scale. A single fixed smooth density bounded below on the original octave, or a finite collection of interior dilates of one such fixed bump, dominates uniform odd octave sampling up to an absolute constant. The dilation factors are bounded, so \(B\le X^{.97}\) provides sufficient upper-scale margin. For unrestricted ordinary \(n\) condition on \(v_2(n)\) and remove the initial halvings. For \(2^{v_2(n)}\le X^{.005}\) the same margin holds on its odd octave with the same constants; the complementary proportion is \(O(X^{-.005})\). Integer endpoint rounding may be absorbed in this bound at large scales.

Now sum the marginal error over the specified tower, without any independence assumption. Since \(\log B=(\log Y)\alpha^j\), the sum of \((\log B)^{\beta-1/2}\) is \(O_\beta((\log Y)^{\beta-1/2})\). This yields (1). On the simultaneous good event all replacement paths meet the native path by \(h\) at each cut, before the next cut is reached. Ordinary determinism gives the chronological assertion by induction, including arbitrary choices depending on the full source.

The starting integer is still sampled in an octave and the bottom height must tend to infinity for a vanishing error. This proof preserves first-landing outcomes under many interventions. It does not say that the final ordinary landing reaches one, or that two specified fixed components meet. The proof is written mathematics with the cited first-passage and affine-family inputs.

The [finite checker](check_landing_perturbations.py) tested 10,127 integral replacements, including both signs of the effective grade, 1,768 physical counted recouplings and 275 full suffix parity cosets on CRT-compatible ordinary lifts. The [recorded counts](../../../reports/astra-unbounded-20261130/explorer_a/landing-perturbations.json) agree in ordinary and optimized Python. The lift test freezes a real prefix and its landed parity; it does not assert that a source lift necessarily has the same first-passage date at a fixed numerical cutoff.
