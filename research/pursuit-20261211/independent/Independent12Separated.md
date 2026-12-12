# Large families with uniformly separated inverse paths

**PROPOSED written theorem.** This uses [the exponential competition estimate](Independent12Exponential.md), with its late-merger input, and keeps its notation for ordinary shortcut steps and gap words in forward order. Compare the almost-sure and finite-precision decoding results of
[PR 231, kepler/PREDICTION](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/PREDICTION.md).
Here a fixed window works everywhere on a restricted family of words. That family has large entropy, and the conclusion holds on **every contiguous piece**, with an exponential bound against arbitrary alternative branches.

Use natural logarithms and fix \(a=\log2,\ b=\log3,\ a/b<p<1\). Put
\[
 \delta=b-a/p,\qquad
 h=-\log p-\frac{1-p}{p}\log(1-p).
\]
Write \(\pi\) for the independent geometric-p law in gap coordinates.
Given \(0<\epsilon<\delta/2\) there is an integer \(N\ge2\) and a family \(\mathcal G\) of finite words closed under taking contiguous subwords, with the following properties. We write \(\mathcal G_n\) for its part of length n.

1. With \(q_n=\pi(\mathcal G_n)\) and \(q_0=1\), we have
   \[
                      q_n\ge e^{-\epsilon} q_{n-1}.               \tag{1}
   \]
   For each \(u\in\mathcal G_n,\ n\ge N\),
   \[
       |\log A_u-\delta n|\le\epsilon n,\qquad
       |\log\pi(u)+h n|\le\epsilon n,\qquad
       M(u)\le A_u e^{-cn}.                                     \tag{2}
   \]
   The constant \(c>0\) can be chosen independently of \(\epsilon\).
2. Every word of length at least N in the family uses just a fixed finite alphabet. On every piece v of any such word,
   \[
          V_v\le C,\qquad \rho_{|v|}(F_v(0))/A_v\le C.             \tag{3}
   \]
   Constants here may depend on p and \(\epsilon\).
3. A trit cylinder of depth n corresponds to at most a fixed number D of words \(u\in\mathcal G_n\), for all \(n\ge N\). Indeed any two such words with the same cylinder agree in their last \(n-N+1\) gaps.
4. For each \(L\ge n\ge N\) the independent law on L gaps conditioned on \(\mathcal G_L\) gives every individual n-letter prefix and every individual n-letter suffix probability at most
   \[
                             e^{-(h-2\epsilon)n}.                \tag{4}
   \]
   We will also use the **unaveraged sum** over suffixes. For any nonnegative function H of a suffix v of length \(L-n\),
   \[
        \frac1{q_L}\sum_{v\in\mathcal G_{L-n}}\pi(v)H(v)
                    \le e^{\epsilon n}\sup_{v\in\mathcal G_{L-n}} H(v).
                                                                    \tag{5}
   \]
   No independence under the conditioning is claimed.

## 1. Removing rare blocks

For each \(j\ge N\) forbid all words failing any of (2) with \(n=j\).
By [Theorem 1](Independent12Exponential.md) and exponential concentration of the total clock, their probability \(b_j\) satisfies \(b_j\le C_0 e^{-c_0j}\) for some \(C_0,c_0>0\).
Indeed \(\log A\) and \(\log\pi\) are affine functions of the total clock, a sum of independent geometric variables.
Choose \(0<\tau\le\epsilon\) with \(\tau<c_0\), and then N sufficiently large that
\[
                 \sum_{j\ge N} b_j e^{\tau(j-1)}\le1-e^{-\tau}.
\]
The family \(\mathcal G\) consists of words containing no forbidden block. If the first \(n-1\) gaps are allowed but the full word fails, a forbidden block must end at the final position. Its preceding prefix is allowed, and independent of this terminal block before the restriction. Thus
\[
                q_n\ge q_{n-1}-\sum_{N\le j\le n} b_j q_{n-j}.
\]
Inductively \(q_{n-j}\le q_{n-1}e^{\tau(j-1)}\), yielding \(q_n\ge e^{-\tau}q_{n-1}\).
This proves (1). It also gives \(q_{L-n}/q_L\le e^{\epsilon n}\), proving (5). A prescribed prefix u of length \(n\ge N\) costs at most \(\pi(u)q_{L-n}/q_L\), proving (4), and similarly for a suffix.

Each length N window has total clock at most \((1/p+\epsilon/a)N\), bounding every letter in a word of length at least N. The first bound in (3) now follows by summing the inverse prefix multipliers using (2) at lengths at least N and the alphabet bound for shorter lengths. For the second, use the deterministic increment estimate in
[§6](Independent12Exponential.md#6-from-a-maximum-to-all-competing-mass)
on each prefix of v of length at least N. In that argument one only needs the successful multiplier bound and \(\log A\ge\delta n/2\), both supplied by (2). Sum the exponential bounds and handle shorter prefixes by the alphabet bound.

Finally suppose \(u,w\in\mathcal G_n\) have the same cylinder and \(n\ge N\).
If the last gaps differed, then \(A_w\le A_u e^{-cn}\) and \(A_u\le A_w e^{-cn}\), an impossibility. Cancel the common last gap by its affine inverse and continue until \(N-1\) letters remain. Those letters belong to the bounded alphabet, giving D.

## 2. Two compact limit sets

Consider right-infinite admissible words, meaning all finite blocks belong to \(\mathcal G\), and encode them as odd elements of \(\mathbb Z_2\) by their shortcut parity sequences
\[
               1\,0^{g_1-1}\,1\,0^{g_2-1}\,1\cdots .
\]
A length-k parity word fixes a single residue modulo \(2^k\), since changing the input by \(2^k\) preserves the first k bits and flips the next bit by an odd multiplier. Consider also left-infinite admissible words, assigning them the trit
\[
             \lim_{n\to\infty}F_{(g_{-n+1},\ldots,g_0)}(0).
\]
The cylinders are nested, so the latter limit exists in \(\mathbb Z_3\).
Both sets of points are compact, by finite alphabet and continuity.

Their respective Hausdorff dimensions for the usual adic metrics are at least
\[
                \frac{h-2\epsilon}{a/p+\epsilon},
                  \qquad \frac{h-2\epsilon}{b}.                  \tag{6}
\]
To see this, take independent geometric laws conditioned on \(\mathcal G_L\) and extract a subsequential limit of the prefix marginals, and separately of the suffix marginals. Consistency and finite alphabet give probability measures on the infinite words. Bound (4) passes to each limit. A k-bit cylinder on the binary side specifies at least
\(\lfloor (k-1)/(1/p+\epsilon/a)\rfloor\) gaps for large k, since (2) bounds the clock up to that gap. A trit cylinder of depth n receives at most D admissible n-letter suffixes. These bounds on cylinder masses give (6) by summing over covers by adic balls. In particular the binary lower bound approaches the binary entropy of p as \(\epsilon\downarrow0\).

## 3. What this says about ordinary integers

The last gap on the restricted family can be read from just the last N **ternary** digits of the endpoint whenever N prior gaps are available. Namely assign to each allowed cylinder of depth N the common last gap proved above. Given the full endpoint, invert that gap and repeat. In the left-infinite coding this recovers the entire infinite word.

For any positive ordinary odd start whose **entire** gap sequence belonged to the right-infinite family, the odd states would grow at least as \(x\exp((\delta-\epsilon)n)\). Any incoming ordinary path of one through n odd steps with a different last gap would have to start at least at \(x e^{cn}-n/3\), by [the ordinary estimate (2)](Independent12Exponential.md).
The same statements hold after every change of starting position. The construction of (6) does not determine whether the right-infinite set contains a positive ordinary integer. In particular, the restricted decoder does not decide escape.
