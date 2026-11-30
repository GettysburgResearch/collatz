# Comparing the whole future of a polynomial-index odd progression to an ordinary octave

**SOURCE-QUALIFIED WRITTEN THEOREM.** Write \(\nu=\log2-\tfrac12\log3\). Fix
\[
       0<\epsilon<\nu/\log2=1-\tfrac12\log_2 3 .
\]
There is \(\gamma\in(0,1)\) depending only on \(\epsilon\) with the following property. Let \(U\to\infty\) through integers, \(q\le U^\epsilon\) be any positive odd integer, \(0\le r<q\), and \(t=\lfloor\gamma\log_2 U\rfloor\). Sample \(x=qV+r\) with \(V\) uniform on the integer octave \([U,2U)\), and independently use the comparison law of \(y\) uniform on \([qU,2qU)\). The counted future at \(t\) is the pair \(F_t(n)=(T^t(n),Q_t(n))\), comprising the actual shortcut state and accumulated odd count. For arbitrary sets \(H_U\) of such pairs, possibly depending on \(q,r,U,t\), put \(d_U=\Pr(F_t(y)\in H_U)\). For each fixed integer \(k\ge2\),
\[
 \Pr(F_t(x)\in H_U)\le k\,d_U+
                C_\epsilon\frac{1+\sqrt{\log k}}{k}+o_{\epsilon,k}(1).       \tag{1}
\]
The remainder is uniform over all the stated choices. In particular every event of vanishing full-octave probability for this pair has vanishing progression probability at a **fixed positive modulus exponent**. Every later physical state, every later total grade and the complete terminal trajectory are functions of this pair. The same inequality holds for marks that are invariant above a fixed barrier. The statement is a one-sided comparison of small probabilities. It does not equate the two probability laws.

For a fixed mark of upper octave density \(d\in(0,1/4)\), integer optimization in (1) bounds its upper progression mass by \(O_\epsilon(\sqrt d\,(\log(e/d))^{1/4})\). The bound is zero in the limit for \(d=0\) and gives a uniform modulus tending to zero along increasingly rare mark families in the iterated order of limits. Compare the [three-arm bound for rare marks](../explorer_c/THREE_ARM_PROGRESSION_TRANSFER.md), which has a smaller dependence on \(d\) when the modulus exponent tends to zero. [Weaver 13/v1, Proposition 1](https://rstation.ai/problems/collatz/papers/13/v1) gives individual-residue discrepancy \(O(\sqrt{\log(2q)/\log U})\), including two-sided convergence for subpolynomial \(q\).

## A uniform member of one long interval

Independently of \(V\), choose \(D,J_1,\ldots,J_k\) iid uniform on \(\{0,\ldots,q-1\}\). Use the full interval of actual starts
\[
                 x-D+j,\qquad 0\le j<q .
\]
The distinguished original point is the member \(j=D\). For fixed \(D\) each comparison \(x-D+J_i\) is uniform on a consecutive octave-sized interval differing from \([qU,2qU)\) by at most \(2q\) boundary points. Thus its event probability for any test on its counted future is at most \(d_U+O(1/U)\), before any conditioning on fusion. We shall bound the probability that the distinguished point has counted-fused with none of these \(k\) comparisons by time \(t\).

For this finite binary event, temporarily use Haar \(V\). The common left end \(w=qV+r-D\) is Haar *independent of* \(D,J_1,\ldots,J_k\), since multiplication by odd \(q\) is measure preserving and a fixed translation preserves Haar. Thus, conditional on the actual \(t\)-cylinder of \(w\), the distinguished member and all the comparison members are genuinely independent uniform indices in the same block. This independence holds for the native fusion test. It is not being asserted for the full-orbit mark or the ordinary parameter magnitude.

Choose constants \(\epsilon\log2/\nu<\kappa<\gamma<1\) and \(b=\lfloor\kappa\log_2 U\rfloor\). For sufficiently small fixed \(a\in(0,1)\),
\[
 \rho_a=\frac{1+3^a}{2^{1+a}}<1,\qquad
       -\frac{\log\rho_a}{a}>\epsilon\log2/\kappa .
\]
This follows by differentiating at zero. Hence \(q^a\rho_a^b=o(1)\) uniformly. For each original arm \(w+j\) let \(g_j\) be its grade at \(b\), and let \(R_j\) be its residual on that original prefix. Explicitly if \(w=w_0+2^b z\), its state is \(3^{g_j}z+c_j\) and \(R_j=c_j-3^{g_j}w_0/2^b\). It starts at \(j\) and evolves as \(R'=(3^\xi R+\xi)/2\), where each individual arm's successive bits \(\xi\) are iid fair under Haar. Concavity gives
\(\mathbb E R_j^a\le q^a\rho_a^b+C_a\) uniformly in \(j\). Each \(g_j\) is marginally binomial \((b,1/2)\).

Given fixed \(B\ge1\), keep the *original indices* with
\[
          |g_j-b/2|\le B\sqrt t,\qquad R_j\le t^{2/a}.
\]
The expected discarded fraction is \(\le 2\exp(-cB^2)+O_\epsilon(t^{-2})\). This is an average over distinguished indices as well as over the common prefix. No uniform bound on the worst index is needed.

## Few terminal classes for the retained majority

On any \(b\)-prefix with a retained arm, use one of the lowest-grade retained states \(Z\) as fresh Haar coordinate. Every retained state is then
\[
       3^e Z+c,\qquad 0\le e\le 2B\sqrt t,\qquad
       c=R_j-3^eR_{\rm low}\in\mathbb Z,\quad
       |c|\le (1+3^e)t^{2/a}.
\]
Give the new lower state initial grade zero and the others their displayed differences \(e\). Counted fusion in these grades is exactly counted fusion of the original arms. The collection of distinct labels fits in the full **signed** integer rectangle of grade width \(2B\sqrt t\) and offset magnitude \(\exp(O((1+B)\sqrt t))\), for large \(t\) at fixed \(B\). The real-to-integer cancellation in \(c\) uses the same original prefix on both arms.

For precision about constants, [PR222's mixed affine-family packing, commit 2299d6c](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) applies with arbitrary signed offsets and center zero. The logarithm of its initial total weight is \(O((1+B)\sqrt t)\), by the bound on the number of distinct integer pairs as well as on their offsets. After \(m=\lceil C_\epsilon(1+B)\sqrt t\rceil\) additional binary digits, the expected summed capacities of adjacent retained labels in their grade-sorted list are \(O_\epsilon((1+B)\sqrt t)\). This is also immediate by the geometric residual recurrence with grade range at most \(2B\sqrt t+m\). Since \(t-b-m\gg_\epsilon t\) for fixed \(B\) and large \(U\), the expected number of distinct final counted labels of this retained family is at most \(C_\epsilon(1+B)\). In fact it is at most one plus the number of those adjacent pairs still unfused by \(t\), and each has conditional failure bound its capacity times \(C_\epsilon/\sqrt t\). The assertion is trivial if no arm was retained. [Leen's scalar remaining-time estimate, Weaver 21/v2, equation (23)](https://rstation.ai/problems/collatz/papers/21/v2)

Conditional on the entire \(t\)-prefix, partition the original \(q\) indices by their final counted affine labels. Write \(p_i\) for the fraction of *all* indices in class \(i\), and \(p_i^{\rm ret}\) for the retained fraction in that class, with the same denominator \(q\). The chance a retained distinguished member sees no matched comparator is exactly
\[
       \sum_i p_i^{\rm ret}(1-p_i)^k
       \le \frac{\#\{ i:p_i^{\rm ret}>0\}}{k+1},
\]
because \(p_i^{\rm ret}\le p_i\) and \(p(1-p)^k\le1/(k+1)\). Averaging and adding back discarded members gives
\[
   \Pr(\text{no comparator counted-fuses with }x\text{ by }t)
       \le 2e^{-cB^2}
             +\frac{C_\epsilon(1+B)}{k+1}+o_{\epsilon,B}(1).
\]
Take \(B=C\sqrt{\log k}\) with \(C\) large. This step weights each cluster by the fraction of ordinary positions it contains.

For ordinary \(V\), fix \(D,J_1,\ldots,J_k\) and test the joint success using the full \(t\)-bit prefix of \(w\). Its law is within \(O(2^t/U)=o(1)\) of Haar, uniformly in the fixed indices, because \(q\) is odd and the original \(V\)-interval is consecutive. Every counted agreement is a certificate prescribing equal grades and equal affine states on each entire cylinder, hence equality on every ordinary lift. On success the event \(F_t(x)\in H_U\) implies at least one comparator event. Use the unconditioned ordinary marginal bounds for those \(k\) events and sum to obtain (1). For a mark invariant above \(R\), all starting points in the construction exceed \(q(U-1)\), and all paths through \(t\) exceed \(q(U-1)2^{-t}\to\infty\). Thus its status is read exactly from the endpoint at \(t\) for large \(U\).

## Verification scope

This is a written deduction from the stated native fusion estimates. The random block position is essential: the corresponding claim for the worst original index does not follow from bounded expected class counts. Taking a union bound over \(q\) original offsets would lose the fixed-power modulus range. The admissible exponent comes from the real negative drift needed to dissipate the initial interval length before the available ordinary bit horizon.
