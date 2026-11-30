# A prescribed first odd ordinary landing after a diffusive suffix on a uniform binary prefix

Draw a uniform signed length-\(t\) parity word. Its compatible product word is the word of \(-w/3\), determined at every finite depth. Let \(k,g\) be the two odd counts and \(r=|g-k-1|\). For the [literal signed-prefix extension](ARBITRARY_SIGNED_PREFIX_AND_ORDINARY_LANDING.md), write \(s_*(t)\) for the common raw date at which its construction first prepares the state \((1,-1)\), including the final normalizing three-tick loop. This is the date one would see by following the positive product built at this stage. Subsequent extension changes that product. Then
\[
      s_*(t)=t+2r+O_{\Pr}\big(1+\sqrt{r\log(2+r)}\big)
            =t+2r+O_{\Pr}\big(1+t^{1/4}\sqrt{\log(2+t)}\big).       \tag{1}
\]
In the first estimate the ratio by the displayed random scale is tight. Both marginal grades have binomial fluctuations, hence \(r=O_{\Pr}(\sqrt t)\). After preparing this same state, one can prescribe any odd positive integer \(n\) as the **first odd ordinary landing** at additional raw cost \(O((1+\log n)^2)\); the cost depends only on \(n\). For fixed \(n\) the total extension cost over the original prefix is \(O_{\Pr}(\sqrt t)\). No independence of the two grades or of the selected terminal state from those grades is used.

For any finite bound \(N_t\) with \(\log(2+N_t)=o(\sqrt t)\) there is a deterministic \(b_t=o(t)\) such that a \(1-o(1)\) fraction of full length-\(t\) words admits, for **every** odd \(n\le N_t\), a completion landing first at \(n\) at the **same raw date** \(t+b_t\). Indeed, allow any \(\sqrt t\,a_t\) with \(a_t\to\infty\), \(a_t=o(\sqrt t)\), for the first stage, plus the maximal target cost plus twelve; use the exact three- and seven-tick loops. The last signed odd date can extend this common horizon by at most \(\log_2 N_t\) ticks. In particular when \(N_t\) is fixed, all but a chosen small proportion of the prefixes admit one common-date extension costing \(C\sqrt t\), for a constant depending on that proportion. Conditional on an initially odd source the same probability conclusions follow by restriction to half the patterns. Positive ordinary sources enumerated in complete binary periods also satisfy these finite-prefix counts, without identifying their futures with the rational completions.

## The selected rational at the frontier

Use the affine intercepts \(B_v,B_w\) of the two raw words and \(\delta=g-k-1\). In both signs the rational followed through denominator clearance in the prefix proof is
\[
             Z=3^{-\max(\delta,0)} B_v+3^{-\max(-\delta,0)}B_w,
\]
Equivalently, without abbreviating the two signs, \(Z=B_v+3^{-r}B_w\) for \(\delta<0\), and \(Z=3^{-r}B_v+B_w\) for \(\delta\ge0\). The positive reduced numerator \(M=3^r Z\), when \(r\ge1\), satisfies
\[
 M\equiv
 \begin{cases}
 B_w\pmod {3^r},&\delta<0,\\
 B_v\pmod {3^r},&\delta>0 .
 \end{cases}                                                       \tag{2}
\]
Each intercept is a dyadic rational, with the evident ternary residue. If both grades lie in \([2t/5,3t/5]\), each arm has at least \(r\) pulses for large \(t\). The complement has exponentially small probability by the two marginal binomial tails.

The real size of \(Z\) is tight, uniformly in \(t\). For either fair marginal, its intercept obeys \(B'=(3^eB+e)/2\) at a fresh fair bit \(e\). For fixed \(0<p<1\), subadditivity yields
\[
 \mathbb E (B')^p\le 2^{-p-1}(1+3^p)\,\mathbb E B^p+2^{-p-1}.
\]
The coefficient is strictly below one by strict concavity of \(x^p\). Hence \(\sup_t\mathbb E B^p<\infty\), and \(0<Z\le B_w+B_v\). The all-even signed prefix, of probability \(2^{-t}\), can be treated by the deterministic extension.

## A single ternary sequence for every possible selected level

For either binary-Haar marginal, extend its raw parity bits backwards from the initial date with independent fair bits. Reading from raw date \(t\) into that marginal's past, the successive distances to the odd dates form partial sums \(A_j\) of iid geometric variables with probabilities \(2^{-a}\) for \(a\ge1\). Consequently
\[
                  \xi=\sum_{j\ge1}3^{j-1}2^{-A_j}\ \in\mathbb Z_3
\]
has the stationary Syracuse law \(\mu\). As long as the observed prefix contains the last \(r\) departures, its normalized affine intercept is exactly \(\xi\bmod3^r\). One backward extension per arm handles **all** levels at once. Although the two \(\xi\)'s can be dependent, each has this same marginal for every \(t\).

Tao's Proposition 1.14, equations (1.26)–(1.27), implies \(\mu\) is absolutely continuous with respect to ternary Haar measure. Indeed the \(L^1\) distance of the depth-\(j\) Haar density of its residue law from the uniform lift of its depth-\(m\) density is \(O_A(m^{-A})\) uniformly for \(j\ge m\). These lifted densities are Cauchy in \(L^1\), and their limit gives all the prescribed cylinder masses. The expression for \(\xi\) is exactly his reversed-offset formula (1.29). [Tao, *Almost all orbits of the Collatz map attain almost bounded values*, Proposition 1.14](https://doi.org/10.1017/fmp.2022.8)

We use the earlier full ternary grid estimate: for each \(A\), outside \(O_A(3^r r^{-A})\) exceptional unit numerators \(1\le m\le3^r\), the first ordinary entrance of \(m/3^r\) takes \(2r+O_A(\sqrt{r\log(2+r)})\) ticks. Its entrance integer is at most \((2+r)^{C_A}\) outside the same size exceptional set. For the latter assertion, in the source proof take \(B=C_A'\log(2+r)\). At the first retained level \(h_*\) between \(H_0/4\) and \(H_0=O(B)\), its (4) bounds the real value by \(2^{B+2}\), so the positive numerator is at most \(3^{H_0}2^{B+2}\). Subsequent numerator updates either halve it or average it with \(3^{h-1}\), both bounded by the same quantity. [Previous typical integer landing theorem, (1), (4)–(6)](https://github.com/GettysburgResearch/collatz/blob/de836de9db965697e94fb203320f6f80012b8898/research/astra-critical-rigidity-20261128/ordinary/TYPICAL_INTEGER_LANDING.md)

For each fixed integer \(a\ge0\), the same estimates hold on \(Z=a+m/3^r\), with constants allowed to depend on \(a\). If \(Z>1\), take the least \(j\) such that \((2/3)^j(Z+1)\le2\). Then \(0<(2/3)^j(Z+1)-1\le1\). All \(j=O_a(1)\) inverse odd steps \(x\mapsto(2x-1)/3\) are actual and positive. They embed \(Z\) after \(j\) raw dates into a source of denominator \(3^{r+j}\) whose positive numerator is prime to three and at most \(3^{r+j}\). For each fixed \(j\), the map from \(m\) to this higher-level numerator is injective. The higher-level exceptional count therefore costs at most a bounded factor \(3^j\) when divided by \(3^r\); sum over the bounded choices of \(j\). If \(Z\le1\) take \(j=0\).

For Haar-almost every single ternary unit \(\xi\), Borel–Cantelli, with \(A>2\), now gives these conclusions at **all** sufficiently large levels \(r\) for \(a+(\xi\bmod3^r)/3^r\), simultaneously for every fixed \(a\ge0\). The same holds for \(\mu\)-almost every \(\xi\) by absolute continuity. To apply it at the random level and integer part selected in (2), first truncate \(\lfloor Z\rfloor\) to finitely many values, with arbitrarily small discarded probability by tightness. Next choose a bound on the exceptional onset for those lifts, simultaneously for both marginal \(\xi\)'s, losing arbitrarily little more probability. All levels beyond that bound obey the estimates without conditioning on \(r\). Below the bound the rational states and their clearance times form a finite set. Thus the true clearing time of the chosen \(Z\) is \(2r+O_{\Pr}(1+\sqrt{r\log(2+r)})\), and the logarithm of its entrance integer is \(O_{\Pr}(1+\log(2+r))\). The case \(r=0\) uses the tight integer directly.

After this clearance, stripping the entrance integer's power of two and applying the deterministic carry to one costs \(O(1+\log(\text{entrance integer}))\) more raw dates. This proves (1).

## Worst words and the count lower bound

Every length-\(t\) prefix, even an entirely atypical one, admits the same prepared state at cost \(o(t^2)\) uniformly as \(t\to\infty\). Here \(r\le t+1\), and \(B_w,B_v\le(3/2)^t\) from the all-odd affine upper bound. The preceding inverse-odd embedding therefore uses \(O(t)\) steps and puts the rational at exponent \(R=O(t)\) with numerator at most \(3^R\). The [effective worst-case landing theorem](https://github.com/GettysburgResearch/collatz/blob/de836de9db965697e94fb203320f6f80012b8898/research/astra-critical-rigidity-20261128/literature/EFFECTIVE_WORST_LANDING.md) gives uniformly \(J(R)=o(R^2)\). Every numerator on this part of the path is at most \(3^R\), so stripping its final power of two and resetting costs \(O(t)\).

Conversely any completion first landing at an odd ordinary integer at or after \(t\) must provide at least \((k+1-g)_+\) further positive odd departures and at least \((g-k-1)_+\) further signed odd departures. Thus the time until *both* required events have ended is at least \(t+r\). This is only a count bound. Equation (1) describes a specific construction, without asserting optimality of the leading factor two. The [fixed ordinary source example](ARBITRARY_SIGNED_PREFIX_AND_ORDINARY_LANDING.md) has a linear deficit and precludes a uniform \(O(\sqrt t)\) claim on every actual prefix.
