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

## 5. Free high bits and error tolerance

Let $L$ now be an arbitrarily large fixed polynomial power of $U$, with $L/D^2\to\infty$. Use [UniformBranchWitnesses](UniformBranchWitnesses.md) with depth parameter $L$ and the two reference forms $3^{A_l}z$. Those forms need not be actual depth-$L$ images. The proof uses only nonnegative grades $O(L)$ and intercepts bounded by twice the slope. These size bounds persist after further exposure, or the same argument works with any fixed multiple of the slope. Thus the favorable order of the reference labels has probability
$$
                       \gg D/\sqrt L .
$$
The simultaneous-merger failure of §2 is still $O(U^8/\sqrt L)=o(D/\sqrt L)$. This gives at least $c2^L D/\sqrt L$ choices of the *same* upper string for all switch settings together.

In particular suppose a nonuniform TC⁰ predictor for $f$ errs on at most a $2^{-N^\epsilon}$ fraction of all $N$-bit positive launches for every sufficiently large $N$, for some fixed $\epsilon>0$. Then $\mathrm L\subseteq\text{nonuniform TC}^0$. In fact we may charge errors only on the promised instances in §6 below when $f$ is the corresponding language. For an $s$-bit source problem choose $U\ge s$ and $L=U^d$ with $d>\max(22,15/\epsilon)$. Here $N=K+L+1$. For a fixed source input, distinct high strings give distinct launches. Hence over all source inputs the number of spoiled choices is at most
$$
               2^{s+N-1-N^\epsilon}=o(2^L D/\sqrt L).
$$
Use an unspoiled choice as advice. This argument is adapted from the error transfer in [READOUTS §2](https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/programs/READOUTS.md). The assumption on the predictor is very strong. The conclusion gives no obstacle to prediction with inverse-polynomial error.

## 6. A central deadline with both answers ultimately successful

The preceding result has a stronger version for actual visits, using the following additional inputs.

* [RENEWAL (2), (7a)](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md) supplies the natural mean of each fixed-target visit indicator, and tightness of the first visit time on visits about $N/\mu$ at scale $\sqrt N$ in ordinary integer octaves. Here and below this is an unconditional bound on the probability of a bad **finite** visit time.
* [The fixed-target density input of Lu](https://rstation.ai/problems/collatz/papers/212) gives positive lower densities for fixed targets prime to three. Use the two different targets $y_0=5,y_1=85$. Their visit sets are disjoint since each next step reaches a power of two and neither is a power of two. Write $p_i>0$ for the two means.
* For bin projections and comparisons on a progression we use [UniformBranchWitnesses](UniformBranchWitnesses.md) and its cited PAIR, FLOW and WALSH inputs, as in [FinitePatterns §3](FinitePatterns.md).

**Claim.** Fix any $R_0>0$. With the choice of $L$ in §5 there are still at least $c2^L D/\sqrt L$ high strings, each implementing the following simultaneously for every setting of the program. Every launch reaches 1. All accepted inputs have one common first arrival at 1, all rejected inputs another, and their dates satisfy
$$
    \tau_{\rm accept}<N/\mu-R_0\sqrt N,
    \qquad
    \tau_{\rm reject}>N/\mu+R_0\sqrt N .
$$
Moreover the two final odd inputs before 1 are respectively 5 and 85. Thus either of the following **single bits** is L-hard under the same nonuniform reductions, including the error transfer of §5 charged only to this promise.

1. Does a positive $N$-bit launch reach 1 by $\lfloor N/\mu\rfloor$ shortcuts?
2. Does it ever visit 5?

No failure of Collatz is assumed here. If one exists, we can also use $y_1$ equal to any fixed nonvisitor to 1 prime to three, keeping $y_0=5$. Such a target occurs on a failing orbit after the first odd departure. The same proof gives the early acceptance time and the late first visit to $y_1$ on rejection. The rejection trajectories then miss 1 forever, so **both** the central deadline and the eventual basin carry the same logspace answer.

### 6.1. Reaching a large directed gap with centered sum

Expose $h=\lfloor\eta L\rfloor$ low bits of $z$ in the two references of §2, where $\eta>0$ is small and fixed. Let $A_i'$ denote the resulting grades, the initial grades plus the new odd counts. We claim that some fixed $C_0$ depending on $\eta$ suffices for the following. For any sufficiently large *fixed* $J$, with probability at least $c_{\eta,J}D/\sqrt L$,
$$
 \left|A_0'+A_1'-(K+h)\right|\le C_0\sqrt L,
 \qquad
 J\sqrt L\le A_1'-A_0'\le 3J\sqrt L.                 \tag{4}
$$
In particular $C_0$ need not grow with $J$.

Use the positive-level jump walk in UniformBranchWitnesses. Before level zero, feed it two independent fair sign streams, for jumps and holds. Which stream is read is determined before the next bit. Jumps change the gap by a fair sign and increase the grade sum by one. Holds leave the gap fixed and add a fair sign to the centered sum. The initial gap $s=D+O(U)$ satisfies $1\ll s\ll\sqrt L$. Stop at zero or $Q=\lceil\alpha\sqrt L\rceil$, taking $\alpha>0$ small enough. The stopped-clock estimate gives probability at least $s/(2Q)$ of reaching $Q$ before zero by $h/4$. The unrestricted event of reaching $Q$ first depends only on the jump signs and has probability $s/Q$. By independence the cost of also excluding a centered hold displacement beyond $C\sqrt L$ at any time up to this stop is bounded by
$$
         \frac{s}{Q}\Pr\big(\max_{i\le h}|S_i|>C\sqrt L\big)
$$
for a fair sign walk $S$. Choose $C$ large so at least $s/(4Q)$ remains.

From any such successful stopped prefix, temporarily bias the next $M=\lfloor cL\rfloor$ jump signs to have mean $B/\sqrt L$ each, with $c>0$ small depending only on $\eta$, and $B=2J/c$. All subsequent signs and all holds stay fair. Stop the first $M$ jumps at zero if necessary. Their expected physical time is
$$
               O(M+\sqrt M\log L)
$$
with an absolute constant independent of $J$ for sufficiently large $L$ at each fixed $J$. Indeed the holding estimate $2+v_2(3^q-1)$ at level $q>0$ is unchanged. The biased binomial masses are still unimodal and their maximum at jump index $i$ is $O(1/\sqrt{i+1})$ with a uniform constant since the sign probabilities are eventually in $[1/4,3/4]$. The congruence sum of UniformBranchWitnesses applies up to levels $Q+M$. Thus $c$ can be taken so small that exceeding $h/2$ has probability below $1/10$.

The chance of hitting zero in these jumps is at most
$$
                ((1-B/\sqrt L)/(1+B/\sqrt L))^Q ,
$$
small for large $J$. At jump $M$ the unrestricted expected gap is $Q+(2J+o(1))\sqrt L$. By the variance bound and the maximal inequality on the next at most $h$ fair jump signs, with high probability the gap from jump $M$ through physical time $h$ stays in the interval in (4). The sign streams can be supplied beyond the time required for the construction. The fresh hold signs have maximum partial sum at most $C'\sqrt L$ through $h$ signs except with probability below $1/10$, for a fixed $C'$ independent of $J$. A union bound gives a positive lower bound for the simultaneous event under the bias. Returning to the fair law preserves a positive constant depending on $J,c$. Indeed the likelihood ratio for the first $M$ signs has second moment $(1+B^2/L)^M\le e^{cB^2}$ in the fair law, so Cauchy–Schwarz gives the assertion. Since $D=o(\sqrt L)$, this proves (4).

### 6.2. Transferring the two visit times

Fix a successful prefix from (4). The remaining $w$ is uniform on an octave of length $2^m$, $m=L-h$, and the reference endpoints are
$$
            Y_i=3^{A_i'}w+b_i,\qquad |b_i|\le 2\cdot3^{A_i'}.
$$
The intercept bound follows by the normalized affine word since the references began with zero intercept. Put $H_i=m+\gamma A_i'$ with $\gamma=\log_2 3$. For fixed $J$ we have $H_i/L\to H=1-\mu\eta$, independently of the particular successful prefixes.

Each visit indicator on this progression has mean $p_i+o(1)$. Moreover for every $\varepsilon>0$ a constant $C_1$ can be chosen independently of $J$ such that
$$
   \limsup_{L\to\infty}\Pr\big(\tau_{y_i}(Y_i)<\infty,         |\tau_{y_i}(Y_i)-H_i/\mu|>C_1\sqrt L\big)<\varepsilon.       \tag{5}
$$
For clarity, apply PAIR to this progression and the matching full interval at a deterministic time strictly between $\gamma A_i'/\mu$ and $H_i/\mu$, separated from both endpoints by a fixed multiple of $L$. Both inputs avoid any fixed target up to that time with probability tending to one by FLOW and a fixed fine time mesh, as in the bin projection proof of UniformBranchWitnesses. The terminal laws then agree in total variation up to $o(1)$. Test the remaining first visit time from that date, including a possible infinity. On the matching full interval use (7a) of RENEWAL and its two-sided clock consequence. This interval is covered by a bounded number of ordinary octaves of comparable length with bit lengths $H_i+O(1)$. This proves (5), with the same limiting bound for each fixed $J$ as claimed.

To see that **both** targets are visited with positive probability, project the centered visit indicators onto $2^j$ equal high bins of $w$, with $j=\lfloor(1-\lambda)m\rfloor$ for small fixed $\lambda>0$. Write $r=(1-\lambda)(1-\eta)$. By UniformBranchWitnesses their limiting squared projected norms are
$$
             p_i(1-p_i)\,\frac2\pi\arcsin\sqrt{r/H}.
$$
Choose $\eta,\lambda$ sufficiently small that the product of the two complementary norms is less than $p_0p_1/8$ in the limit. For a subsequential limit $g=(A_1'-A_0')/\sqrt L\in[J,3J]$, the limiting inner product of the projections is
$$
      -p_0p_1\int_{H-r}^{H}
                \frac{\exp(-\mu g^2/t)}{\pi\sqrt{t(H-t)}}\,dt.
$$
Indeed WALSH (3) holds for a complex eventually invariant label. Apply it to complex linear combinations of the two indicators, rescaling to norm at most one, and polarize the sesquilinear form between the two heights. Zero limiting variance is covered directly by contraction. The ordinary covariance of the two indicators is $-p_0p_1$ by disjointness. Taking $J$ sufficiently large makes the absolute value less than $p_0p_1/8$. This gives a lower bound $p_0p_1/2$ for simultaneous visits for all large $L$, uniformly by the subsequence argument.

Choose (5) with $\varepsilon<p_0p_1/10$. With positive conditional probability both targets are visited within their indicated errors. On these visits the predicted dates from the original launch are
$$
       K+h+H_i/\mu
          =\frac{K+L}{\mu}+\frac\gamma\mu
                    \left(A_i'-\frac{K+h}{2}\right).
$$
The first is early and the second late by at least $\gamma(J-C_0)\sqrt L/(2\mu)$ relative to $(K+L)/\mu$. Take $J$ large enough to dominate the errors, $R_0\sqrt N$ and the fixed time from each successful target to 1. Neither target can have been visited before the exposed clock since the high part is still exponentially large. The visits to 5 and 85 give first visits to 1 exactly four and eight shortcuts later.

Finally intersect with the simultaneous mergers of §2. Their total failure probability is $o(D/\sqrt L)$ **before conditioning**, which is enough by (4) and the positive conditional bound. No target occurs before those mergers, by the halving bound. Hence the dates and the final odd inputs of each reference apply to every setting ending in that slot. This proves the claim. All lower bounds are asymptotic. The argument does not supply a practical search for the common high strings.
