# Native tests chosen from the true cell and a fine real location

Use the source notation and inputs of the [ordinary prefix bridge](CONDITIONED_ORDINARY_PREFIX_BRIDGES.md). In particular the positive component is fixed and escaping, the sources are odd, and the correction mark is `F(x)=x/P(x)`. Let `L=log X`, with `X≤Pλ≤2X`. For any fixed error power `B` there are positive constants `c,γ` with the following property. Use `k=⌊cL⌋` odd steps and divide the mark line into consecutive bins of width `r≥X^(-γ)`. For each true cell λ and each bin i choose any bad event on at most the first `⌊k/2⌋` odd gaps. Its probability under independent geometric gaps is at most δ, where `0<δ≤1/2`. Write `b(x)` for the index of the bin containing the *actual* mark of x. Then
\[
 \frac1{P_\lambda}\#\{x\text{ in }\lambda:\ w(x)\in
          \mathcal B_{\lambda,b(x)}\}
 \ \ll\frac{\delta\sqrt{1+\log(1/\delta)}}{\sqrt L}
             +e_\lambda,\qquad \sum_{\lambda}e_\lambda\ll_B L^{-B}.       \tag{1}
\]
The errors can be chosen independently of all the event choices and of δ. The real coordinate and the discrete cell may jointly select the test. In particular fixing a power of X for the number of bins costs no factor in its main term. Taking all `O(√L)` central candidate cells of the fixed component simultaneously costs `O(δ√(1+log(1/δ)))+O_B(L^(-B))`. The same bound applies if the bin of `(x+u)/Pλ` selects the event, uniformly for any `0≤u<1` or even with u selected from x, by enlarging the neighboring-bin union below.

## Source splitting without a cost per physical bin

In the proof of (2) of the prefix note split each physical octave `[V,2V)` into `N≤V^(1/8)` consecutive real bins, retaining their labels before projecting to the corrected cell. The sum of the joint-variation estimates over *all* bins, labels, and ternary residues has the same rapid logarithmic bound. In the physical cutoff replacement a source can switch bins only within `2^(4t)+1` of a boundary. Its total weight is `O(N 2^(4t)/V)`. The long-clock discard is taken over the whole octave before splitting. In the fine-ternary term the images of the original intervals after homogeneous scaling are disjoint for fixed total s. Each pair of true target u and total s then contributes to just one bin. The sum of `3^t/u` over representatives of any single coarse ternary residue throughout the *whole* enclosing image octave is still bounded. Thus the mixing error is paid just once. The full future state and total may be retained before the projection. The observation on physical bins is due to the arithmetic lane of this checkpoint.

Use a regular partition of order `V^(1/8)`. From the retained physical bin midpoint and the true cell one obtains an approximation to `F=x/Pλ` of absolute error `O(V^(-1/8))`, since `Pλ≥x`. Its bin index on a grid of width r can be computed from just those two retained labels. At each height octave relevant below, `V≫X^(1/2)`; taking, for example, `γ=1/32` makes this error less than `r/4` for large X. Rounding a common fine mesh in the physical coordinate works simultaneously for arbitrary true cells, even though their F-grids on the ordinary integer line have different origins and spacings.

## The unused part of the gap block

Retain the prefix-note word cutoffs `s≤4k`, `A_w,β_w≤L^D` and its physical floor `P'=A_w Pλ≥X^(1/2)`. The integer relation `U^k x=A_w x+β_w` gives exactly
\[
                  F(U^kx)-F(x)=\beta_w/P'.
\]
Thus replacing the source bin by the approximate F-bin of the future state, computed from its physical bin and future cell, changes its index by at most two, including the optional displacement `u/Pλ`. At each future approximate bin i enlarge the source bad test to the union of the five choices within two indices. Its Haar probability is at most `5δ`. Applying the joint physical-bin version of the prefix comparison to the true inverse source counts is valid in summed absolute error: at fixed total and ternary residue the same multiplicity bound `A_w #w≤2L^D` holds even after splitting the target mass into the disjoint physical bins. Aggregate over s and increase the original rapid mixing power as in the prefix proof.

For fixed λ, the resulting upper main term is
\[
 \sum_s\sum_i m'_{\lambda_s,i}
        \Pr(\mathcal E_{\lambda,i},S_k=s),\qquad
             \lambda_s=(v+k,l-s),                                     \tag{2}
\]
where the future masses are nonnegative and their sum over i is at most `mλs≪L^(-1/2)` on the retained totals. They can be defined using the same regular physical bins; only i is needed in (2). Enlarging the remaining word sum to the independent full law is harmless. Since `Eλi` sees at most half the gaps, convolution with the remaining independent negative-binomial law, whose maximum atom is `O(k^(-1/2))`, gives for every i
\[
       \Pr(\mathcal E_{\lambda,i},S_k=s)
                       \le \min\{g_k(s),C\delta/\sqrt{k}\}.           \tag{3}
\]
Only retained `k≤s≤4k` occur. Their number within `M√k` of `2k` is `O(1+M√k)`; the rest have total negative-binomial probability at most `2exp(-cM²)` for `1≤M≤2√k`, by its finite exponential moment. Choose `M=C√(1+log(1/δ))`, or take the whole retained interval when this exceeds `2√k`. Equation (2) is at most the asserted main term in (1). This proves the uniform adaptive statement.

## A terminating calibration

The same construction works on the ordinary first-hit precursor tree of 5. The root is nonperiodic and its forward path enters the standard cycle. Give a word reaching 5 at its first hit the cell `(-d,s)` and height `5·2^s/3^d`. PR 195 proves the requisite fixed-root upper and local limit. The elementary first-hit product has the same uniform comparison with physical height by reciprocal packing of the simple prefix. When transporting pre-hit starts one may use the truncated future label only until the first visit to 5. On the retained large octave and short windows used here, all earlier starts and intermediate targets stay larger than 5: the raw division total is at most `4k` in the prefix and at most `4t` in the subsequent mixing transport, with each fraction chosen small enough. Reciprocally extending a legal first-hit suffix from a high target cannot create a first visit to 5 earlier on the reconstructed prefix, since 5 is nonperiodic. The physical proof, including the upper-only discarded-word treatment, therefore applies on this genuine terminating tree. Arithmetic pointed out this explicit calibration. Its ordinary first-hit mark has closed null support under the inputs of PR 193. The selected native prefix laws, even with their fine real tests, coexist with that support. A contradiction for escape must use additional information about the continuing forward orbit. [PR 195, ROOT_CLOCKS.md](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md) · [PR 193, CLOSED_CORRECTION_SUPPORT.md](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/CLOSED_CORRECTION_SUPPORT.md).
