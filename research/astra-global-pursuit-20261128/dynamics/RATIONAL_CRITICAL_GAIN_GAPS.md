# Bounded critical gain addresses exclude rational ternary roots

Let \(y\in\mathbb Q\cap\mathbb Z_3\). On any infinite legal inverse odd word at \(y\), set \(A_0=1,\ A_j=3^j2^{-S_j}\). Then on every such word
\[
        \frac{\max_{0\le j\le n} A_j}{\min_{0\le j\le n} A_j}
                         \ \gg_{y,w}\ n^{1/49}                        \tag{1}
\]
for all sufficiently large \(n\). Thus every root supporting a forever bounded two-sided gain path is irrational, including when negative or dyadic rational anchors are allowed. In logarithmic clock coordinates the range of \(S_j-j\log_2 3\) up to \(n\) is at least \((\log_2 n)/49-O_{y,w}(1)\).

Here is the needed signed interval estimate. Fix any odd \(D>0\), and use the deterministic map \(T_D(m)=m/2\) for even signed integers and \(T_D(m)=(3m+D)/2\) for odd ones. A simple finite orbit segment contains at most \(O_D((1+Y)^{49/50})\) raw states of magnitude at most \(Y\). Indeed take \(k=\lfloor\log_2Y\rfloor\) for \(Y\ge2\). Every raw parity word through \(k\) corresponds to one binary residue, by the usual odd-slope lifting proof, valid for this odd \(D\). For the words with more than \(3k/5\) ones the number of starting states in \([-Y,Y]\) is \(O((1+Y2^{-k})2^{kH_2(3/5)})=O(Y^{49/50})\), using \(H_2(3/5)<0.98\). On every remaining word the endpoint has magnitude at most
\[
            Y\,3^{3k/5}2^{-k}+D(3/2)^k ,
\]
up to an absolute multiplicative constant: the additive term bounds the geometric sum of the raw affine intercepts. Here \((3/5)\log_2 3<0.98\) and \(\log_2(3/2)<0.98\). The whole \(k\)-step image of \([-Y,Y]\) therefore has the asserted size. Along a simple segment the occurrences with \(k\) forward moves available have distinct images. The remaining \(k\) dates are harmless. This adapts the ordinary image argument of [ESCAPE_GAIN_SPECTRUM.md](ESCAPE_GAIN_SPECTRUM.md) and [Weaver 28/v3](https://rstation.ai/problems/collatz/papers/28) to signed integers and each fixed affine constant.

Write the reduced denominator of \(y\) as \(2^aD\), \(D\) odd and prime to three. The rational inverse states are
\[
        x_j=\frac{y-\beta_j}{A_j},\qquad
        \beta_j=\tfrac13\sum_{i=1}^j A_i .
\]
Ternary legality ensures no power of three enters their reduced denominators. After a fixed initial part, \(D x_j\) are odd signed integers: the original binary denominator is cleared as the factors \(2^{e_i}\) accumulate, and the next update has odd numerator. The inverse path from then on reverses the genuine raw \(T_D\) operations between these odd sites, since \(3D x_j+D=2^{e_j}D x_{j-1}\) with \(D x_{j-1}\) odd.

An infinite backward orbit of a deterministic map is eventually simple, unless it keeps traversing a periodic cycle. Indeed any repeat along the reverse path is on a cycle mapping forward to its earlier starting site. After choosing a predecessor outside that cycle, no later backward state can belong to any cycle. In the forever periodic case a complete odd lap has multiplier \(3^q2^{-s}\ne1\), so the range in (1) grows exponentially. In the eventually simple case put \(R_n=\max_{j\le n} A_j/\min_{j\le n}A_j\), including \(A_0\). For all the odd sites through \(n\),
\[
       |D x_j|\le D(|y|+n\max_{k\le n}A_k/3)/
                               \min_{k\le n}A_k
                    \ll_{y,D}(n+1)R_n .
\]
Apply the signed simple-segment estimate to a simple tail containing \(n-O_w(1)\) of these sites. It counts occurrences below the bound even if some intermediate raw moves are outside it. This gives \(n\ll_{y,w} (nR_n)^{49/50}\) and (1).

For fixed \(0<c\le1\le C<\infty\), the set of ternary roots with some infinite word satisfying \(c\le A_j\le C\) at every date is compact. The gap alphabet is then finite, each legality condition is closed on its finite cylinder, and projection from the compact product preserves compactness. The set is disjoint from every rational ternary point by (1).

In particular the infinite mechanical word \(S_j=2+\lceil j\log_2 3\rceil\) for \(j\ge1\) defines one fixed irrational ternary unit \(Y_*\), the ternary limit of its compatible offset cylinders. Every finite prefix ends at a ternary unit since it has a further odd inverse gap. The construction at the end of [GAIN_WALL_PROFILES.md](GAIN_WALL_PROFILES.md) works at this *same* root for all depths. For each small \(\eta>0\), use the first \(\lfloor1/\eta\rfloor\) choices of departure and allow arbitrary longer continuation in the fixed \(c_0\) wall at the resulting unit siblings. Passing to the uniform limit gives \(h_{\gamma+\eta}(Y_*)\ge c'/\eta\). At the critical wall \(W_m^{\lceil\gamma\cdot\rceil}(Y_*)\ge c_*m\) for every \(m\). Each finite instance has positive ordinary completions. The rational exclusion applies to the limiting bounded-gain word itself; finite completions can vary with depth.

## The critical ceiling is bounded in depth at every rational address

Let \(W_n^{\rm crit}(y)\) count the critical-ceiling words \(A_j\le1\) through every outward odd date. At each fixed \(y\in\mathbb Q\cap\mathbb Z_3\),
\[
                           \sup_n W_n^{\rm crit}(y)<\infty.            \tag{2}
\]
This even holds at the dense positive dyadic poles of the unrestricted lower semicontinuous stationary envelope. In contrast, the same critical coefficients grow at least linearly at the single irrational \(Y_*\) above.

The underlying rational classification and its signed first-hit bounds are due to [PR 221, RATIONAL_ENVELOPE_CLASSIFICATION.md, 96b55be5](https://github.com/GettysburgResearch/collatz/blob/96b55be5efe90dfdae0892a2e49de6b287ae8b8b/research/astra-nine-hour-resolution-20261128/analysis/RATIONAL_ENVELOPE_CLASSIFICATION.md). In particular that proof, Section 3, bounds uniformly in odd depth the sum of signed first-hit gains at each fixed nonzero odd-denominator rational target, including an even terminal numerator. Its Section 2 gives uniform reciprocal packing over simple signed segments on each fixed numerator lattice. The unrestricted stationary density and its rational poles are prior results; (2) concerns the restricted finite-word coefficient.

For a rational root of reduced denominator \(2^aD\), examine the first \(a\) **raw** inverse moves. There are at most \(2^a\) prefixes, and the resulting leaves have odd denominator dividing \(D\). Finite words with fewer than \(a\) raw moves have uniformly bounded total here. On every critical word the global gain at intermediate raw dates is also at most one, since an inverse gap consists of doublings, which decrease the gain, before its final odd inverse. At a fixed clearing leaf with prefix multiplier \(A_p>0\) the subsequent gain is therefore bounded above by \(A_p^{-1}\). The number of remaining odd operations is fixed after choosing the prefix. A terminal leaf zero has no continuation involving an odd inverse.

For a leaf of odd denominator, the remaining actual signed inverse paths decompose into a first-hit path and completed laps at the target. A positive periodic target has complete-lap multiplier \(\lambda<1\), so all laps sum geometrically even without a ceiling. On a negative periodic target \(\lambda>1\), since its affine fixed-point identity is \(v=\lambda v+\beta\) with \(\beta>0,\ v<0\). Complete reverse laps start at this leaf before the first-hit prefix is read outward. Their number is bounded by \(\max(0,\lfloor\log(A_p^{-1})/\log\lambda\rfloor)\), since the raw-date ceiling also applies at the returns. At each allowed lap count use the fixed-target first-hit bound cited above. A nonperiodic leaf has only first hits. This proves (2) after summing the finite clearing prefixes. The raw decomposition allows an even terminal numerator as in the cited signed first-hit result.

There is a related pathwise fact on the **opposite** side. If the real offset sums \(\beta_n=\sum_{j\le n}A_j/3\) on one infinite legal inverse word at a rational root are unbounded, then after a fixed raw prefix its tail traverses a negative periodic rational cycle forever. To see this, clear the binary denominator as above and, if needed, go to the next outward odd site. On any simple signed tail between odd sites, signed reciprocal packing bounds the absolute correction product \(\prod |3m/(3m+D)|\) and its reciprocal uniformly, since the finitely many small nonzero numerators occur only once. Thus for a fixed such odd starting site \(v\ne0\), the signed tail identity \(|v-\beta_j^{\rm tail}|=A_j^{\rm tail}|x_j|\) remains bounded by a constant times \(|v|\). This bounds \(\beta_j^{\rm tail}\); the finite prefix only makes one fixed affine change. The only other infinite backward paths are eventually periodic. The cycle must be negative, since on a positive cycle the gains decrease geometrically. In particular a rational accumulation root carrying an entire reversed record word \(A_j\ge1\) has this negative-periodic tail property. The finite raw prefix and its gain inequalities still have to hold at a rational pole.
