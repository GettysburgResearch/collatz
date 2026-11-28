# Geometric deconvolution beyond the native ternary depth

For the positive odd Syracuse map \(U(x)=(3x+1)/2^{v_2(3x+1)}\), sample an odd integer \(V\) uniformly in \([X,2X)\). Let
\[
 j=\lfloor (\log_2 X)/100\rfloor,\qquad
 D_j(V)=\sum_{i<j}v_2(3U^i(V)+1).
\]
For any fixed \(K,A>0\), uniformly in every residue \(a\bmod 3^h\) with \(3^h\le(\log X)^K\), we obtain
\[
 \left\|\mathcal L((D_j,U^j(V))\mid V\equiv a\bmod3^h)
           -\mathcal L(D_j,U^j(V))\right\|_1
       \ll_{A,K}(\log X)^{-A}.                                      \tag{1}
\]
The terminal state here is the complete ordinary integer. The conclusion remains true on adding the global minimum \(m(V)\) as a third coordinate. In particular the full minimum-label law and every bounded component test have rapid ternary-source decorrelation, with arbitrary logarithmic order, uniformly in the stated progressions. This compares ensembles and allows a coupling chosen after seeing their laws. It gives no prescribed pairing of two specified sources.

**Status.** Source-qualified written deduction. The one imported analytic estimate is equation (1) of [Weaver, paper 5 v3](https://rstation.ai/problems/collatz/papers/5/v3), which credits Allikvere's sum-conditioned theorem and Leen's related work and gives a direct proof. It controls a random length-\(N\) word only at native precision \(3^N\), on average over the retained exact total. We use that statement as written. We have not recompiled an outside formalization.

## Recovering the unread source digits

Let \(e_i\) be independent with \(P(e_i=e)=2^{-e}\) for \(e\ge1\), write \(s_i=\sum_{t\le i}e_t\), and set \(B_i=\sum_{t\le i}3^{t-1}2^{-s_t}\). At an arbitrary fixed precision \(3^N\), let \(L_i(s,z)=P(s_i=s,B_i=z\bmod3^N)\). Take zero outside admissible totals. For each \(s\) form
\[
 H_{i+1}(s,z)=L_{i+1}(s,z+3^i2^{-s}).
\]
The last geometric gap gives \(H_{i+1}(s,z)=\sum_{d<s}2^{d-s}L_i(d,z)\), and consequently
\[
                 L_i(s,z)=2H_{i+1}(s+1,z)-H_{i+1}(s,z).               \tag{2}
\]
The difference operator has joint \(\ell^1(s,z)\) norm at most three. Every translation here depends on the displayed total only. In particular (2) commutes with the averaging operator \(P_m\) which uniformly randomizes the digits above depth \(m\). Iterating at \(N=j+h\) and using the imported native mixing at length \(N\) proves
\[
          \|(I-P_m)L_j\|_1\le 3^h C_b m^{-b},\qquad 1\le m\le j.      \tag{3}
\]
This is the rational offset of the shorter word at the longer precision, rather than a uniform lift assigned to that offset. No division by a rare total probability enters (3).

## Exact odd integer lift

For a forward word \(w\) of \(j\) positive gaps and total \(s\), write its forward composition as \(y=\omega x+B_w\), where \(\omega=3^j2^{-s}\) and \(B_w\) is \(B_j\) for the reversed word. One has \(0<B_w\le(3/2)^j-1\), from the all-one word. Its possible odd endpoints with \(x\in[X,2X)\), \(x\equiv a\bmod3^h\), are **exactly**
\[
 y\in[\omega X+B_w,\,2\omega X+B_w),\qquad y\ {\rm odd},\qquad
 y\equiv B_w+\omega a \pmod {3^{j+h}}.                               \tag{4}
\]
To see sufficiency, calculate \(x=(2^s y-2^sB_w)/3^j\). Divisibility by \(3^j\) propagates through every inverse prefix by successive reduction modulo three. Each intermediate inverse is an odd integer and the recovered positive starting value under the forward positive affine steps ensures exact valuations and positivity throughout. The extra \(h\) digits give \(x\equiv a\). Necessity follows by composing the actual steps.

Use only \(s\le 4j\) at first. Under the geometric law, the excluded probability is exponentially small in \(j\) by Chernoff. For the physical source ensemble it has an additional error \(O(3^h2^{4j+1}/X)\): the exact gap word up to this total, or its failure, is decided by the odd source modulo \(2^{4j+1}\), and the progression runs uniformly through those classes on complete periods. This applies also without the initial congruence.

Replace both interval endpoints in (4) by those for \(B_w=0\), leaving the congruence unchanged. The number of changed odd sites is \(O(1)\) per word, since their spacing is \(2\cdot3^{j+h}\). There are at most \(2^{4j}\) retained words and the source population is \(X/(2\cdot3^h)+O(1)\). Thus this replacement and the population normalization cost \(O(3^h2^{4j}/X)\) in joint \(\ell^1\).

For the resulting law on an odd \(y\in[\omega X,2\omega X)\), the mass at the exact coordinate \((s,y)\) is
\[
       (2\cdot3^h/X)\,2^s L_j(s,y-\omega a).
\]
For the unconditioned source law the same display holds with \(P_jL_j(s,y)\) in place of \(L_j(s,y-\omega a)\). Indeed the coarse projection counts precisely the eligible words modulo \(3^j\), divided by \(3^h\). Translation by \(\omega a\) preserves that projection. Each fine residue has at most \(\omega X/(2\cdot3^{j+h})+1\) odd representatives in the real interval. The above normalization multiplied by this count is at most \(1+2^{s+1}3^h/X\). Summing over the retained totals bounds the joint difference by twice (3) with \(m=j\) for large \(X\). The discarded terms are \(O_{K}(X^{-c})\) for an absolute \(c>0\) after reducing \(c\) if needed. Choosing \(b\) large in terms of \(A,K\) proves (1).

## Retaining the true global minimum

At total \(D_j\le4j\), every state up to the first \(j\) odd steps is at least \(M_X=X2^{-4j}\). Separately, set \(\ell=12j\). Except with probability \(O_K(X^{-c'})\) in each initial ensemble, one has \(1.95\ell\le D_\ell\le4\ell\). This uses geometric Chernoff and the same CRT estimate at \(2^{4\ell+1}\), which remains below \(X^{1/2}\) for large \(X\). On that event,
\[
 U^\ell(V)\le 2X\,2^{-(1.95-\log_23)\ell}+(3/2)^\ell<M_X
\]
for all sufficiently large \(X\), since \(12(1.95-\log_2 3)>4\). Consequently \(m(V)=m(U^j(V))\) outside these polynomially rare events. Intermediate even shortcut states are at least their next odd state. Adding the deterministic mark \(m(U^j(V))\) to (1) costs nothing, and replacing it by \(m(V)\) gives the stated extension. No distributional hypothesis on the minimum is needed for this step.

**Unresolved scale.** For a growing unbounded test \(f_R=\min(m,R)-1\), (1) gives an absolute comparison costing up to \(R\) times its displayed error. This does not establish the first-moment bound at true minimum sources. Exponential-in-\(j\) control does not follow from the native mixing input at arbitrary fixed polynomial orders.

**Finite evidence.** The adjacent JavaScript control enumerates 25,200 geometric differences and compares 117 actual source windows with their CRT descriptions (891 retained source/endpoint triples). It ran in the code-mode V8 engine. The checker tests identities (2) and (4), independently of the analytic input.
