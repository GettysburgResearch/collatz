# A single eventual-basin query for a logspace computation

**Proposed, conditional on the cited repository arguments.** This is a finite-input consequence of the invariant-label question. It does not use the long conditional estimate in LateParityWitnesses or the direct first-order definition of multiplication. The key distinction is that the output is the answer to **one** ordinary basin-membership query.

Let \(T(2x)=x, T(2x+1)=3x+2\). Let \(f\) be a binary labeling invariant under \(T\) outside a fixed finite set, with ordinary density \(p\in(0,1)\). Assuming the switch lemma, simultaneous merger estimate and spectral input specified below, the language of positive binary integers with \(f(x)=1\) is **L-hard under nonuniform TC⁰ many-one reductions**. The same proof includes logspace with polynomial advice. For the basin of 1, the proposed density results in [PR 215 (4)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase5/NATIVE_MELLIN_RIGIDITY.md) and [rStation 212](https://rstation.ai/problems/collatz/papers/212) supply the density hypothesis under a counterexample.

In that case the basin would be hard even in the single-query sense. Under universal convergence the basin is constant on positive launches. These statements are compatible with the logical dichotomy. They say nothing about membership in L or P, do not use a separation of complexity classes and do not identify the degree of the membership problem itself.

## 1. Two possible terminal slots

Use [PR 248, reversible program construction §1](https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/programs/REDUCTION.md) and [its switch lemma (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/programs/PHYSICAL.md) as inputs. These are written proposals. A fixed-length logspace computation gives a polynomial list of \(g\) adjacent switches, each set by a literal or constant. Starting label zero ends in slot \(l=0\) for acceptance and slot \(l=1\) otherwise.

With the parameters of that lemma, \(U\) is polynomial in the program size and may be taken to grow with the input length, \(g\le U\), \(D=U^{11}\), \(K=g(U^{14}+O(U^{12}))\). In particular \(K=O(U^{15})\). The slot exponents
\[
               A_l=K/2+lD+O(U)
\]
are independent of the switch settings. Take the low positive-map prefix \(x_e\) in \([0,2^K)\) prescribed by formula (1) for the literal settings \(e\), interpreting every odd denominator modulo \(2^K\). For **every** positive integer \(z\) the actual launch \(2^K z+x_e\) then has
\[
 T^K(2^K z+x_e)=3^{A_l} z+u_e,
 \qquad 0\le u_e<2\cdot3^{A_l}.
\]
Indeed the first \(K\) parities and corresponding odd count \(A_l\) are fixed by the prefix. The intercept bound follows by normalizing the affine word as in UniformBranchWitnesses. The fractional part of the continuation in the switch construction may depend on the settings. It is essential to allow the integer intercept \(u_e\) to depend on them as well.

## 2. A simultaneous comparison to two reference trajectories

Set \(L=D^2\) and take \(z\) uniform in \([2^L,2^{L+1})\). For each \(l\in\{0,1\}\), consider all the possible intercepts belonging to that slot, together with 0. There are at most \(2^g+1\). Apply the [mixed-family estimate (1)](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) with base \(3^{A_l}z\), common initial grade zero and these intercepts. The base is uniform modulo \(2^{\lfloor L/2\rfloor}\) by oddness. The log of the initial weight is \(O(K+g)\), and the log of the number of arms is \(O(g+1)\). The failure probability for simultaneous merger within \(\lfloor L/2\rfloor\) steps is at most
\[
 O\left(\sqrt{(K+g)(g+1)/L}\right)=o(1).
\]
Both groups therefore agree internally with probability tending to one, **for all input strings at that length at once**. Every transition tested remains above the fixed exceptional inputs, by the halving bound and \(z\ge2^L\). Hence on that event the label of the launch is \(f(3^{A_l}z)\).

## 3. Why the reference labels differ with positive probability

Use [PR 234, WALSH (3)](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/WALSH.md), including its own written analytic inputs. Write \(z=\lfloor2^L y\rfloor\), with \(y\) uniform on \([1,2)\). The reference label differs from
\[
         f(\lfloor 2^{H_l} y\rfloor),\qquad
         H_l=L+(\log_2 3) A_l,
\]
with probability \(o(1)\). Indeed, condition on the fractional part of \(2^L y\). This introduces one fixed additive shift below \(3^{A_l}\) from the reference integer. The same mixed-family estimate for two arms now costs \(O(\sqrt{K/L})\). Both reference means consequently tend to \(p\).

Put \(\mu=1-(\log_2 3)/2\). We have \(H_l/L\to1\) and \((A_1-A_0)/\sqrt L\to1\). For the projection onto \(2^{\lfloor L/2\rfloor}\) equal ordinary bins of \(y\), WALSH (3) gives the limiting squared distance of the two projected labels as
\[
       2p(1-p)\int_{1/2}^1
                  \frac{1-\exp(-\mu/t)}{\pi\sqrt{t(1-t)}}\,dt>0 .
\]
Projection cannot increase the squared distance, which for the original binary reference labels is their probability of disagreement. Since the means tend to the same value, each direction has probability bounded away from zero. Thus some \(z\) has slot labels \((1,0)\) and both simultaneous mergers. In fact a positive fraction of the padded upper strings have these properties.

## 4. Complexity and scope

Choose a successful \(z\) as advice for each input length. No algorithm to find that string from a hypothetical counterexample is claimed. The launch has only \(K+L+1\) bits, polynomial in the original input length. Its high string is fixed advice. Its low \(K\) bits are a modular sum of polynomially many fixed coefficients gated by literals, computable by nonuniform TC⁰. Finitely many initial lengths can be hardwired with any two opposite labels. The reduction follows.

The result needs the large gap between the two output exponents. Merely matching a finite parity computation on low bits would not suffice. A typical long continuation can erase the output, as discussed in [RESET](https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/programs/RESET.md). Here \((K+g)(g+1)\ll D^2\) lets a common continuation erase the setting-dependent intercepts while retaining a positive chance of separating the two output slots.
