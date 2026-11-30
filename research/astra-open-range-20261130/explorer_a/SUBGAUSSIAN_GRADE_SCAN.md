# A sub-Gaussian maximal grade fluctuation for a diffusive rectangular family

**SOURCE-QUALIFIED WRITTEN THEOREM.** Fix \(a>0\), integer \(h\ge1\), and one Haar binary source \(v\). For all integer arms \(x=3^ev+c\) with \(0\le e\le a\sqrt h\), \(0\le c\le\exp(a\sqrt h)\), let \(g_t(x)\) count its odd shortcut departures in the first \(t\) steps. There are constants \(C_a,c_a>0\) such that, for \(B\ge1\),
\[
 \Pr\!\left(\max_{x,\ 0\le t\le h}|g_t(x)-t/2|>C_a B\sqrt h\right)
                    \le C_a\exp(-c_a B^2).                         \tag{1}
\]
All arms read the same binary source. In particular the result permits any choice of grade, offset and observation date. Equation (1) controls the fluctuation of each arm about its *own* initial grade. The proof uses [PR222's mixed affine-family packing, commit 2299d6c](https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) and the [rectangular specialization of the scalar remaining-fusion estimate](../explorer_c/DIFFUSIVE_TOWERS_AND_ALL_INTERCEPTS.md).

Choose \(m=\lceil C'_a\sqrt h\rceil\) as in the packed-cloud estimate. For \(h\le 2m\) the trivial deterministic bound \(h/2=O_a(\sqrt h)\) suffices. Otherwise at \(m\) the expected total cost \(\sum_i\Lambda_i\) of the neighboring pairs in the grade-sorted list of distinct labels is \(O_a(\sqrt h)\), where \(\Lambda_i=1+(K_{i+1}-K_i)+R_i^\alpha+R_{i+1}^\alpha\) for a fixed \(0<\alpha<1\). Its individual remaining nonfusion tail is \(\le C_\alpha\Lambda_i/\sqrt{1+u}\). After \(u\) more dates there are at most one plus the number of those original adjacent pairs which have yet to fuse. Therefore the number \(N_{m+u}\) of distinct physical labels (state and effective grade) has
\[
                  \mathbb E N_{m+u}\le 1+C_a\sqrt{h/(1+u)}.       \tag{2}
\]
This is the same compression used for [positive all-arm component supply](ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md). [PR222, Growing blocks, formulas (2), (6), (7)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md)

For \(u=1,2,4,\ldots\) with \(m+u<h\), consider dates \(m+u\) through \(\min(m+2u,h)\). Conditional on the entire binary prefix at \(m+u\), every label there is an odd affine of the unread Haar variable. Its next marginal parities are iid fair. The standard maximal Hoeffding inequality bounds the probability of a centered fluctuation exceeding \(r\) in this interval on either side by \(2\exp(-c r^2/u)\) for each current label. Previously fused arms have the same future increments from this left endpoint, whether or not their original grades agreed. A conditional union and (2), with \(r_u=B\sqrt h\,(u/h)^{1/4}\), bound the failure on that interval by
\[
        C_a(1+\sqrt{h/u})\exp(-cB^2\sqrt{h/u}).
\]
The largest dyadic \(u\) in the list is between fixed absolute multiples of \(h\) when \(h>2m\), up to harmless small \(h\). Sorting backwards makes \(\sqrt{h/u}\) increase by factors \(\sqrt2\). Summing the last display costs at most \(C_a\exp(-c'B^2)\). On the complementary event all arms have at every date the deterministic initial contribution \((m+1)/2\) plus at most \(\sum_u r_u\le C B\sqrt h\). This proves (1). The early contribution covers the one date between \(m\) and \(m+1\).

## Summing geometric block widths in a square-parameter fibre

Here is the quantitative consequence used in the local square clock. Suppose a deterministic block of \(h_i\) dates starts with its earlier grade confined to a fixed band of width \(S\sqrt L\), and genuine additive offset at most a power of \(L\), where \(L=\log N\). Partition the band into \(O(1+S\sqrt{L/h_i})\) consecutive groups of \(\lceil\sqrt{h_i}\rceil\) grades. Use the projected physical baseline corresponding to the lowest grade of each group. At its baseline the true state is \(3^e v+c\) with \(e\le\lceil\sqrt{h_i}\rceil\), \(c\le3^e+\operatorname{poly}(L)\). As long as \(h_i\gg(\log L)^2\), this is within (1) for one fixed \(a\). No empirical independence of groups is used.

If the distribution of each such baseline modulo \(2^{h_i}\) has a bounded-density comparison to uniform, possibly with an additional negligible total variation error, (1) and a union give the simultaneous block cost \(\ll (1+S\sqrt{L/h_i})e^{-c_aB_i^2}\) plus the summed comparison errors. Take \(B_i=C_a'\sqrt{\log(2+S)+\log(L/h_i)+\log(2+i)+\log(2/\delta)}\) for a fixed probability budget \(\delta>0\). This makes the total pure cloud failure over all blocks at most \(\delta\), by increasing the absolute constant. For geometric \(h_i\asymp L\theta^i\) with fixed \(0<\theta<1\), the sum of their permitted grade increments is
\[
     \sum_i C_aB_i\sqrt{h_i}
          \ll_{a,\theta}\sqrt L\,
                [1+\sqrt{\log(2+S)}+\sqrt{\log(2/\delta)}].
\]
A sufficiently large fixed \(S\) absorbs this bound into the original band. One can stop regenerating at \(h_i=O(\sqrt L)\) and charge an \(O(\sqrt L)\)-length remaining clock deterministically, when the particular height schedule permits that stop. The conditional comparison on the individual parameter fibres, the possible exhaustion of the local phase range, the intercept exception and any prime restriction must be justified separately. These are established in the [prime-square fixed-target proof](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md).
