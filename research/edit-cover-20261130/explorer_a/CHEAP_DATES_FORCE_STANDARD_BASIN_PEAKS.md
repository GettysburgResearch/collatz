# A cheap date on an escaping orbit forces a large excursion by the convergent witness

**PROPOSED written theorem, 2026-11-30.** All paths in this note are paths of the positive integer shortcut map. A path label lists the parities at departure. An alignment may use unit-cost insertions, deletions and substitutions. Its comparison path has arbitrary length and ends at 1. The empty path is allowed. Write \(D_x(N)\) for the least such cost for the length-\(N\) prefix from \(x\). The criterion in §3 concerns a liminf, so its hypothetical witnesses may occur at very sparse dates.

For a positive integer \(y\) that reaches 1, put \(\tau(y)=\min\{j:T^j y=1\}\) and \(H(y)=\max_{0\le j\le\tau(y)}T^j y\). The peak over the full infinite orbit is \(\overline H(y)=\max(2,H(y))\).

## 1. Two aligned prefixes

Suppose \(x=x_0,\ldots,x_N\) is simple and the forward orbit of \(x\) never visits 1. Take **any** comparison word from \(y=y_0\) to \(y_m=1\), and any alignment of cost \(s<N\). Put \(\rho=\log_3 2\). There is an absolute constant \(K\ge1\) such that

\[
 y x_N\le Kx3^s,\qquad
 \overline H(y)\,\max(1,Kx3^s/y)\ \ge\ 2^{(N-s)/(s+1)},
 \tag{1}
\]
\[
 \tau(y)\ge N-s-2\frac{\ln[Kx3^s/(x_Ny)]}{\ln(4/3)}.
 \tag{2}
\]

The peak in (1) may be restricted to states of the particular comparison path. It can also be witnessed at the start of a longest matching run, at aligned position \((i,j)\), with \(\overline H(y)\) replaced by \(y_j\) and \(s\) inside the maximum replaced by the number of preceding edits. More generally, if the edit columns form \(r\) nonempty consecutive blocks, replace the exponent in (1) by \((N-s)/(r+1)\).

**Proof.** For each native prefix ending at \(i\), write \(x_i=xG_i P_i\), where \(G_i=3^{a_i}/2^i\) for its grade \(a_i\), and \(P_i\) is the product of \(1+1/(3u)\) at its odd departures \(u\). Simplicity gives \(P_i\le K\), as recalled and proved elementarily below. The comparator has the same decomposition \(y_j=yG'_j P'_j\) with \(P'_j\ge1\). The possible pure gains in one column are \(1/2,1,3/2\). Matched columns cancel in the ratio, giving \(G_i/G'_j\le3^{s_{ij}}\) if \(s_{ij}\) edits have occurred. Hence at every aligned vertex
\[
 x_i/y_j\le (Kx/y)3^{s_{ij}}.
 \tag{3}
\]
The endpoint gives the first inequality of (1).

At least \(N-s\) native bits are matched, across at most \(r+1\le s+1\) matching runs. For a longest run of length \(L\) and grade \(a\) starting at \((i,j)\), the affine identities give \(2^L(x_{i+L}-y_{j+L})=3^a(x_i-y_j)\). Since an equal aligned state would place \(x\) in the standard basin, \(x_i-y_j\) is a nonzero multiple of \(2^L\). The two states are positive, so \(2^L\le |x_i-y_j|\le y_j\max(1,Kx3^{s_{ij}}/y)\) by (3). This proves the peak claims.

For (2), retain the full comparison correction in the endpoint identity (Explorer B's independent improvement). One has \(x_N yP'_m\le Kx3^s\). After its first visit at time \(\tau(y)\), the path to the displayed later terminal 1 makes \((m-\tau(y))/2\) complete laps of \(1,2\). Each lap increases \(P'_m\) by a factor \(4/3\), hence
\[
 (4/3)^{(m-\tau(y))/2}\le P'_m\le Kx3^s/(x_Ny).
\]
Use \(m\ge N-s\) to obtain (2). In particular the actual witness takes \(N-O_x(s+1)\) steps to reach 1, with an upper bound \(\tau(y)\le N+s\).

A separate grade-only check uses \(E(w)=2\#1(w)-|w|\). Each edit changes it by at most two. Since \(x_N\ge1\), the native grade satisfies \(a_N\ge\rho N-\log_3(Kx)\). On the standard cycle the excess is at most one, so \(\tau(y)\ge(2\rho-1)N-2s-2\log_3(Kx)-1\). This weaker clock estimate does not use a lower bound on the comparison correction.

## 2. A self-contained reciprocal estimate

The absolute simple-path correction and its dyadic tail are established results, including the [prior elementary packing route](https://github.com/GettysburgResearch/collatz/blob/aa6868996f6f30b12d91c367f7c6edcfd93784b2/research/astra-unconventional-20261126/boundary/TILTED_TRACE.md). The frozen [PR224 edit proof](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) derives it from a sharper image estimate. The weaker form below suffices for (1) with constants independent of \(N\).

For \(j\ge1\), the \(j\)-step parity words based in \([2^j,2^{j+1})\) include every binary word once. Indeed, two seeds with the same word are congruent modulo \(2^j\) by the difference identity, and the number of seeds equals the number of words. At grade \(a\), the endpoint is \(2^{-j}3^a u+\beta\), with \(0\le\beta\le(3/2)^a-1\). The latter follows by starting the formal affine branch computation at zero, since the operation \(z\mapsto (3z+1)/2\) multiplies \(z+1\) by \(3/2\), and a halving never increases \(z+1\).

For \(a\le3j/5\), there are at most \(3\cdot 3^{3j/5}\) distinct positive endpoints. The number of seeds of higher grade is at most
\[
 (1+t)^j t^{-3j/5},\qquad t=3/2,
\]
by the binomial theorem. Set \(q=\max(3^{3/5},(5/2)(2/3)^{3/5})<2\) (both inequalities follow by fifth powers). Thus the entire octave has at most \(4q^j\) different \(j\)-step endpoints. In a simple segment, visits to this octave other than the last \(j\) dates have pairwise distinct \(j\)-step endpoints. There are at most \(j+4q^j\) such octave visits including the discarded dates. The octave reciprocal load is bounded by \((j+4q^j)2^{-j}\). Adding the singleton octave \([1,2)\) and summing proves an absolute finite bound \(S\) on the entire reciprocal load on any simple segment. One may take \(K=e^{S/3}\), since \(\log(1+1/(3u))\le1/(3u)\).

## 3. Sparse cheap dates and extreme convergent sources

Fix an escaping positive \(x\) and \(A>0\). If \(D_x(N)\le A\ln N\) at infinitely many dates, there are **infinitely many distinct** positive integers \(y\) reaching 1 such that
\[
 \ln H(y)\gg_{A,x}
 \frac{y^{\,1/(A\ln 3)}}{\ln(2+y)},\qquad
 \tau(y)\gg_{A,x}y^{\,1/(A\ln 3)}.
 \tag{4}
\]
In particular, a single fixed escaping source with a finite logarithmic liminf forces a positive value of
\[
 \limsup_{\substack{y\to\infty\\ y\text{ reaches }1}}
 \frac{\ln\ln\overline H(y)}{\ln y}.
 \tag{5}
\]
If the native liminf is zero, the limsup in (5) is infinite.

**Proof.** Choose an optimal witness at each respective date. From (1), \(y\le KxN^{A\ln3}\), so \(N\ge (y/(Kx))^{1/(A\ln3)}\). Its peak satisfies \(\ln\overline H(y)\gg_{A,x}N/\ln N\): the term subtracted from the logarithm of the second bound in (1) is only \(O_{A,x}(\ln N)\). In particular the witnesses cannot belong to a finite set of convergent seeds. Use monotonicity of \(t/\ln t\) for large \(t\) to obtain the first inequality of (4). Equation (2) gives the second one since \(s=O(\ln N)\). For a finite logarithmic liminf use any \(A\) strictly above that liminf and then let \(A\) decrease to it.

**Conditional consequence.** Suppose every positive fixed seed has finite \(\liminf_N D_x(N)/\ln N\) and suppose (5) equals zero. Then all positive integers converge. Indeed (4) excludes escape, and [PR225's written cycle separation theorem](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md) excludes an eventual nonstandard cycle, since after its fixed transient its edit distance is superlogarithmic at every sufficiently large date. The theorem there invokes the quantitative Subspace Theorem. Formula (4) is independent of it. The peak condition is solely on sources already known, individually, to visit 1.

If an independent polynomial estimate \(\overline H(y)\le C(1+y)^d\) holds on the standard basin, (1) also gives \(D_x(N)\gg_x\sqrt N\) at **every** large date of escape. Substitute \(y\le Kx3^s\) in that hypothesis and take logarithms in (1). Neither this global peak estimate nor (5) equal to zero has been established here. A proof of ordinary fixed-source coverage still requires an upper bound on actual ordinary alignments.
