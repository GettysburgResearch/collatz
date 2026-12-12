# A lower Hausdorff bound with three logarithms

**Proposed written theorem.** Take the shortcut map, nonperiodic positive odd unit a, compact set \(K_a\), precursor density \(d(a)\) and probability \(\mu_a\) of [DENSITY](DENSITY.md) and [COVER](COVER.md). Write
\[
             h(r)=r\sqrt{\log(1/r)\,\log\log\log(1/r)}
\]
for sufficiently small positive r. Then for every Borel F,
\[
           d(a)\mu_a(F)\ \ll\ \mathcal H^h(F).                     \tag{1}
\]
In particular \(\mathcal H^h(K_a)>0\). Constants are absolute, though a starting scale in the proof may depend on a. The [upper estimate](EXACT.md) gives the reverse inequality on \(K_a\).

This refines the logarithmic gauge comparison in [PR222, ordinary real fibre](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md). The additional idea is to average the threshold **before** making the cover comparison. A typical ray has a fixed proportion of acceptable thresholds with a bounded overshoot, even if there is no such bound at every threshold. This saves the losses in both the number of possible clocks and the expected number of visits.

## A bounded overshoot

Use natural logarithms. Write X for the successive inverse odd states over a under the natural law \(Q_a\), \(e_i\) for the gaps and \(S_k=\sum_{i\le k}e_i\). Write \(t(H)=\max\{k:X_k\le H\}\). The last exit is finite, and the next state satisfies
\(3X_{t+1}+1=2^{e_{t+1}} X_t\). We use [PR222, ordinary inverse shells (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md), including the passage comparison described there. Almost surely
\[
 \log X_k=Dk+O(\sqrt{k\log\log k}),\qquad D=\log(4/3)
\]
eventually, with an absolute constant. Indeed in the cited shell bound take \(u_i=K\log(i+2)\) with a sufficiently large absolute K and use Borel–Cantelli. The factor \(1/d(a)\) in the error is fixed for summability. Summing the bounds for the shells at logarithmic heights \(1.001^i\) gives an absolute constant times the last error, plus a finite random initial contribution absorbed eventually. The same argument gives mean gap two and frequencies \(2^{-e}\) for every gap e.

Take \(L\to\infty\). For every \(w\in[L,2L]\), \(k=t(e^w)\) is between \(c_0L\) and \(C_0L-1\) eventually, with absolute positive constants. For a large fixed integer M, the w for which the next gap exceeds M have length bounded by
\[
     (\log2)\sum_{i\le C_0 L} e_i {\bf1}_{e_i>M}.
\]
Indeed each such crossing uses a w between two successive log heights, in the increasing direction. By the mean and the finitely many frequencies up to M, this bound divided by L tends to
\(C_0(\log 2)\sum_{e>M} e2^{-e}\). Fix M to make it less than \(1/4\). Thus for at least half the length of this band, eventually almost surely,
\[
    H 2^{-M}\le X_k\le H,\qquad
    |k-w/D|\le C\sqrt{L\log\log L},\qquad H=e^w .                  \tag{2}
\]
Here and below C may be enlarged by an absolute factor.

## Uniform concentration at these thresholds

For any union E of N positive intervals of relative length at most \(\eta\le1\), with endpoints allowed to depend on H, the landing estimate we need is
\[
 d(a)Q_a(X_{t(H)}\in E\cap[H2^{-M},H])
   \ll_{M,B} N\eta + N H^{-1/2}+(\log H)^{-B}.                      \tag{3}
\]
This is the bounded-band case of the concentration proof in the cited ordinary real fibre note. We recall the details. Start from smooth odd sources tending to infinity. Test landing in the indicated set together with visiting a. This has limiting probability equal to the left side by the fixed finite inverse prefix law and partial summation. Drop the visit test to upper-bound this limit and compare the landing event to one at a smooth odd source near \(Y=H^{1.01}\) at error \(O_B((\log H)^{-B})\). This uses the telescope of [Wren 7/v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7/v3) given in the shell proof. On the visit event the landing is exactly the last-exit state of the inverse law. This identification holds for fixed H by taking the initial source to infinity, since the depths of all ancestors of a through H have a finite maximum.

At the moderate source, outside an error \(O(H^{-c})\), the first landing takes at most \(J=\lfloor(\log H)/10\rfloor\) odd steps with total exponent at most \(3J\), by the smooth-source geometric comparison and the linear-deviation crossing estimate of the shell proof. For a word of length j and total s, the map is \(v\mapsto Av+b\), \(A=3^j2^{-s}\). Along a first landing, \(Av/(Av+b)=1-O(J/H)\) by the product over states above H. A contributing word therefore has \(-\log A\) in an interval of length \(O_M(1)\) about \(\log(Y/H)\), and each tested interval pulls back to length \(O(Y\eta)\) within the source support. The word fixes a class modulo \(2^{s+1}\), so its probability there per interval is \(O(\eta 2^{-s}+Y^{-1})\). There are at most \(2^{3J}\) words in total, with \(2^{3J}/Y\le H^{-1/2}\).

The sum of \(2^{-s}\) over the eligible words is at most the expected number of visits to that fixed-width band by the walk of increments \(e\log2-\log3\), with independent geometric gaps. A unit interval has bounded expected visits uniformly in location. From any visit, a fixed large next gap puts the walk b units above the interval with fixed positive probability, and the probability of ever falling back by b is at most \(e^{-c b}\) by the exponential supermartingale for sufficiently small \(c>0\). At successive visits use the strong Markov property. Summing over a bounded number of unit intervals proves (3).

## Averaging the threshold in each group of diameters

Let \(\sigma>0\) be the reciprocal tail exponent of [DENSITY (2)](DENSITY.md). Fix a large absolute C with \(C\sigma>2\) and \(C>4\). At diameter \(r_i=2^{-i}\) use \(L=C i\), \(w\in[L,2L]\). Write \(R_k=1-3^k 2^{-S_k}X_k/a\), and \(z=\lim R_k\). The tail after \(k=t(e^w)\) has all states above H. Hence
\[
         0\le z-R_k\ll H^{-\sigma}\le r_i,\qquad c_*\le 1-R_k\le 1
\]
for large i, with the absolute product lower bound from DENSITY. For each fixed w, under (2) a single interval of length \(r_i\) for z forces \(X_k\) into at most \(O(\sqrt{i\log\log i})\) intervals of relative length \(O(r_i)\). Indeed \(X_k=a(1-R_k)2^{S_k}3^{-k}\). For each k allowed by (2) there are at most \(M+O(1)\) choices of the integer \(S_k\) by the bounded overshoot and the product bounds. Intersect the interval for \(1-R_k\) with \([c_*,1]\) before multiplying.

Cover F by intervals with mesh at most \(2^{-l}\), with \(n_i\) intervals of lengths in \((r_i/2,r_i]\) in group i. Singleton pieces can always be enlarged at arbitrarily small total extra cost. Let \(G_l\) require at least half the w in the indicated band to satisfy (2) for each \(i\ge l\). Its probability tends to one. On \(G_l\), if z belongs to a given group then the good-w tests for that group succeed for at least half the band. Integrate (3) in normalized w measure for each group, then sum. With \(B=3\),
\[
 d(a) Q_a(z\in F,G_l)
    \ll \sum_{i\ge l}\left[
        n_i\sqrt{i\log\log i}\,(r_i+e^{-Ci/2})+i^{-3}\right].
\]
An empty group costs nothing. The first sum is bounded by a constant times the cover cost for h. Taking the infimum and letting l tend to infinity proves (1). No uniformity in the initial random scale of a ray is required.

