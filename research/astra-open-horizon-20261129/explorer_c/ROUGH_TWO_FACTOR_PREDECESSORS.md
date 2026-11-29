# Rough prime-pair clusters at specified first landings

**SOURCE-QUALIFIED written theorems.** In the shortcut map \(T(n)=n/2\) on evens and \(T(n)=(3n+1)/2\) on odds, most large ordinary centers have an entire short cluster of pairwise coprime rough \(P_2\) sources that merge with them at the same early clock and odd grade. Every odd unit up to a growing threshold is the first landing of many such clusters. The analytic input in §§1–3 is unconditional. Section 4 gives a separate RH-free exact-semiprime result with a density-dependent polynomial factor cutoff. [The companion proof](NEAR_EQUAL_PRIME_PREDECESSORS.md) gives actual primes and near-equal prime pairs using ordinary RH. Ordinary Collatz convergence is open.

Write \(L=\log(2X)\), \(I=(X,2X]\cap\mathbb N\), and \(J_t(x)=\#\{0\le i<t:T^i(x)\text{ odd}\}\). A counted merger at clock \(t\) means equality of both \(T^t\) and \(J_t\). All asymptotics here use \(X\to\infty\). Integer-part and unit-cell boundary choices cost a bounded number of points. We can take \(X\) integral.

## 1. A sparse transfer to actual common clocks

Let \(1\le t\le \tfrac14\log_2 X\), \(R=2^t\). For an arithmetic family \(S_X\subset I\) suppose there are \(H\ge2\), \(0<D\le1\) and \(\epsilon\ge0\) such that

* Outside at most \(\epsilon X\) centers \(m\in I\), the interval \([m-H,m]\) contains at least \(cHD\) members of \(S_X\).
* Every residue modulo \(R\) contains at most \(C XD/R\) members of \(S_X\).

Then, outside at most
\[
 C'X\left(\epsilon+\sqrt{(1+\log(1+H))/t}\right)                   \tag{1}
\]
centers, at least \(cHD/2\) **distinct** members \(n\in[m-H,m]\cap S_X\) have a counted merger with \(m\) at \(t\). The constants depend only on \(c,C\) and the counted-fusion input. For a fixed \(j\in[0,H]\) the upper bound on failing full binary cylinders for \(n,n+j\) is \(O(R\sqrt{(1+\log(1+j))/t})\). The oriented process absorbs at zero grade difference and zero offset. This gives equality of slopes and values on every lift, including at the subsequent common clock \(t\). Multiplication by the per-cylinder population bound and summation over \(j\) bounds the total failing incidences by \(O(XHD\sqrt{(1+\log(1+H))/t})\). Markov at \(cHD/2\) and the first hypothesis give (1). This is the sparse-cylinder incidence method of PR217. Its fixed test family had a polylogarithmically sized smaller prime. [PR146, full-block absorption, pin 0410811710af2f7da71522ec67233528048adb9a](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md) · [PR217, equations (2)–(6), pin 3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/SEMIPRIME_SUFFICIENCY.md)

If \(P^-(n)>H\) throughout \(S_X\), distinct members of each cluster are coprime: a common prime divides their nonzero distance at most \(H\). Any set with \(B\) successful centers supplies at least \(cB HD/[2(H+1)]\gg BD\) distinct sources. Greedily retaining centers separated by more than \(H\) gives \(\gg B/H\) clusters in disjoint intervals. There is no assertion that prime factors from different clusters are disjoint.

## 2. Matomäki's polynomially rough \(P_2\) supply

Take \(h=\lceil L^2\rceil\), \(H=\lceil hL\rceil+2\), \(D=1/L\) and
\[
 S_X=\{n\in I:P^-(n)>(2X)^{1/8},\quad \Omega(n)\le2\}.
\]
Matomäki's Theorem 1.1, at scale \(2X\), gives at least \(c h\) such numbers in \((x-hL,x]\) outside a real exceptional set of measure \(O(X/h)\). In each cell \([m,m+1)\) containing one good real center, all these integers lie in \([m-H,m]\). At most \(O(X/h+1)\) cells lack such a point (ignore the last endpoint); an additional \(O(H)\) centers at the lower end may look outside \(I\). Thus the first hypothesis holds with \(\epsilon\ll 1/h+H/X\). The original theorem counts prime factors with multiplicity. [K. Matomäki, *Almost primes in almost all very short intervals*, J. London Math. Soc. 106 (2022), Theorem 1.1](https://doi.org/10.1112/jlms.12592)

For an odd residue \(u\bmod R\), the primes \(n\in I\) contribute \(O(X/(RL))\) by Brun–Titchmarsh. For a semiprime \(n=pq\), \(p\le q\), we have \((2X)^{1/8}<p\le\sqrt{2X}\) and \(q\equiv u/p\pmod R\). Brun–Titchmarsh through \(2X/p\) bounds their number, for each \(p\), by \(O(X/(pRL))\), since \(2X/(pR)\gg X^{1/4}\). The sum of \(1/p\) over the indicated polynomial range is \(O(1)\) by Mertens. Even residues have no such elements. This proves the second hypothesis, including squares. [H. L. Montgomery and R. C. Vaughan, *The large sieve* (1973)](https://doi.org/10.1112/S0025579300004708)

Consequently all but \(O(X(1/h+H/X+\sqrt{\log L/t}))\) centers have \(\gg L^2\) pairwise coprime rough \(P_2\) within \(H\asymp L^3\) that share their clock \(t\) and odd grade. For \(t=\lfloor\tfrac14\log_2 X\rfloor\) the exceptional fraction is \(O(\sqrt{\log L/L})\). The count permits genuine primes. One may delete all prime squares at the cost of \(O(H\sqrt X)\) additional centers. The companion paper's prime and balanced-product conclusions use ordinary RH.

## 3. Uniform first landing and its two original clocks

Let \(\mathrm{Pass}_M(x)\) be the first odd state at most \(M\), or infinity in its absence. Weaver 12 Theorem 14, under its written clipped inverse-kernel inputs, gives at least \(cX/M\) odd sources \(u\in(X/2,2X]\) for each odd \(a\le M\) coprime to three and \(2X\ge C M\). Its first landing is \(a\) with odd-departure and shortcut counts
\[
 J={\log(X/M)\over\log(4/3)}+O(\sqrt{\log(X/M)}+1),\quad
 D_T={2\log(X/M)\over\log(4/3)}+\log_2(M/a)+O(\sqrt{\log(X/M)}+1). \tag{2}
\]
Using \(2X\) in place of \(X\) changes the display by \(O(1)\). Fold \(u\le X\) to \(m=2u\) and keep \(u>X\) at \(m=u\). The two types have opposite parity, hence no collision, and every output belongs to \(I\). The first halving adds one physical step and zero odd departures. This proves the same lower bound and clock windows for ordinary centers in \(I\). [Weaver 12, Theorem 14, equations (40)–(41) and its stated Lemma 13 gate](https://rstation.ai/problems/collatz/papers/12)

All source and center states in their first \(t\le\tfrac14\log_2X\) steps exceed \(X/2^t\ge X^{3/4}\), by \(Tz\ge z/2\). Thus for \(M<X^{3/4}\) a counted merger preserves exactly both subsequent first-landing clocks, including the odd-departure count in (2). Choose \(t=\lceil K M^2\log L\rceil\), with \(K\) a sufficiently large absolute constant. Whenever
\[
               1\le M\le c_1\sqrt{L/\log L},                         \tag{3}
\]
choose \(c_1>0\) sufficiently small that \(t\le\tfrac14\log_2X\). The exceptional centers in (1) cost at most half the \(cX/M\) supply of **each** atom: the same exceptional set and bound work simultaneously for every eligible \(a\le M\). Consequently every such atom has \(\gg X/(M L)\) distinct rough \(P_2\) first-landing sources in \(I\) with (2), arranged in \(\gg X/(M H)\) disjoint clusters each containing \(\gg L^2\) pairwise coprime sources. Their common physical states and grades agree already at \(t=O(M^2\log\log X)\). No uniform fixed deadline is asserted for reaching \(a\).

If any orbit misses one, its component contains an odd unit \(a\) (take an odd iterate, then its odd successor, which is prime to three). Set \(M=a\). Each of its supplied first-landing sources also misses one. Thus an upper relative density of one for convergence on the polynomially rough \(P_2\) test family suffices for universal convergence. To specify one scale-free family take all \(n>1\) with \(P^-(n)>n^{1/8},\ \Omega(n)\le2\). It contains every \(S_X\); its total population is \(O(Y/\log Y)\) through \(Y\), by the same reciprocal-prime bound in dyadic blocks. The uniform bad lower bounds in all large octaves contradict upper relative density one.

## 4. Exact semiprimes with a target-dependent polynomial factor cutoff, without RH

Let \(f\) be a genuine 1-bounded component mark and \(A_X=X^{-1}\sum_{X<n\le2X}f(n)\). Fix \(0<\eta<1/16\). For \(X^{\eta/2}\le P\le X^\eta\) and \(Q=X/P\), include arbitrary separate weights \(|v_p|,|w_q|\le1\). Then
\[
 \frac{(\log P)(\log Q)}X\left|\sum_{\substack{X<pq\le2X\\ P<p\le2P}}v_p w_q[f(pq)-A_X]\right|
            \le C\sqrt\eta+o_\eta(1).                                 \tag{4}
\]
Both factors in this sum are prime. \(C\) is absolute, while the onset can depend on fixed \(\eta\). This extends the parameter calculation in the two-factor rectangle theorem of the present pass; its full \(o(1)\) rectangle estimate used subpower \(P\). The adaptation needs only its \(D=1\) case and is source-qualified by the same native Mellin theorem. The reviewed local source pin is 95c5dd2a01faa8a8502c0c1e411d118a6cf28208. [B's weighted rectangle proof, §§1–4](../explorer_b/MULTIPLICATIVE_UNIFORMITY.md)

Indeed take the smoothing length \(H_0=X^{2\eta}\). In its equations (3)–(7) the ordinary centered Mellin profile still has Fourier supremum \(o(1)\) and bounded \(L^2\) norm. On the short prime block, the Gram-matrix prime-kernel estimate there applies with \(P\ge X^{\eta/2}\), uniformly in \(P\) for fixed \(\eta\): the exponential bound at \(|t|\le X^2\) dominates all fixed log powers and the bounded-frequency PNT range is unaffected. The long prime polynomial's smoothed second moment is \(O(1+P\log Q/H_0)=O(1)\). The resulting smoothed pairing is \(o_\eta(1)\), uniformly in the two weights. For the removal of smoothing, each odd \(p\sim P\) allows \(O(X/(pR\log Q))\) primes \(q\) in a fixed binary residue for \(pq\). Here \(R=2^{\lfloor(\log_2 X)/4\rfloor}\), and \(\log(X/(pR))\gg \log Q\) with an absolute comparison. Summing \(1/p\ll1/\log P\) and applying counted fusion for offsets \(O(H_0)\) therefore costs \(O(\sqrt{(1+\log H_0)/\log X})=O(\sqrt\eta)+o(1)\), with an absolute constant. Both endpoint strips together cost \(O((H_0+1)L^2/X)=o(1)\) in the normalized pairing. These are all places the prior \(P=X^{o(1)}\) restriction entered for two prime factors.

In particular, if an indicator of a genuine union of components has ordinary octave proportion at least \(d>0\) for all sufficiently large \(X\), choose fixed \(\eta=c_2 d^2\) with a sufficiently small absolute \(c_2>0\). By the PNT each full dyadic block has normalized population bounded below by an absolute constant once \(X\) is large for this \(\eta\). Taking both weights one in (4) gives \(\gg d X/[(\log P)L]\) marked products per block. Sum over the disjoint full dyadic blocks between \(X^{\eta/2}\) and \(X^\eta\): their reciprocal log-width sum is bounded below absolutely, and the smaller factor is unique. This gives \(\gg d X/L\) marked products of **exactly two distinct primes**, with both factors \(>X^{\eta/2}\). The cutoff depends on \(d\). Equation (4) is stated for component marks; the first-landing clock assertion in §3 uses its direct sparse-cylinder argument separately.

## Source and verification boundaries

PR217 had an RH-free *exact* semiprime test with logarithmically sized smaller factor, already using the sparse transfer in §1. B's large-sieve predecessor theorem at cc852bb55e78109ae3694599e98f12bc0326e348 supplies a different, near-square-root progression estimate and \(X^{1/5}\)-rough \(P_3\). Neither the \(1/8\)-rough \(P_2\) argument nor (4) upgrades that distribution level. The new consequences here use Matomäki's polynomial roughness, the fast simultaneous pools, the moving first-landing atoms, and the small fixed-power trade in (4). No analytic theorem in this file was compiled in Lean. The finite common-clock and distance arithmetic are recorded in `RoughPredecessor.lean`.
