# Two terminating populations at each diffusive edit clock

**SOURCE-QUALIFIED written theorem.** Put \(L=\log X\), \(\nu=\log2-\frac12\log3\). For each fixed real \(a\), take the integer date \(N=\lfloor L/\nu+a\sqrt L\rfloor\). There are positive constants and a threshold depending on \(a\) such that every larger ordinary octave \([X,2X)\) contains both of the following, each with at least a fixed positive fraction of its integers.

* Starts already on the standard cycle at \(N\), with \(D_1(w_N)\le1\).
* Starts which genuinely reach 1 and for which, at the prescribed date,
  \[
  c_a\sqrt L\le D_1(w_N)\le \tau_1-N\le C_a\sqrt L .
  \tag{1}
  \]
  Here \(\tau_1\) is their ordinary first arrival at 1.

Thus the square-root edit scale occurs on real terminating positive sources at the same date and in the same octave as already finished sources. This holds without assuming universal convergence. All comparisons in \(D_1\) are over the full ordinary inverse tree, including unrelated starting integers and arbitrary depths. The result concerns changing positive sources on the central window.

## 1. A first-entry count usable for an arbitrary prescribed intermediate set

There is an absolute \(d_0>0\) with this property. Let \(Y\ge1\), \(Y<y\le2Y\), \(3\nmid y\), and \(R=\log(X/Y)\). Fix a signed \(d\) with \(|d|\le d_0\) and \(\epsilon>0\). For all sufficiently large \(R\), uniformly in the scales and in \(y\), at least \(c_\epsilon X/Y\) positive odd integers \(n\equiv1\bmod3\) in \([X,2X)\) first enter the **common** set \([1,2Y]\) at \(y\), at a date \(j\) satisfying
\[
 \big|j-R/\nu-d\sqrt R\big|\le\epsilon\sqrt R .
 \tag{2}
\]
The dependence of \(c_\epsilon>0\) and the onset on the window width is permitted.

We use the pointwise fixed-total ordinary precursor count in PR225's short multiplicative window, including the underlying PR215 fixed-total floor with modulus 3 and requested source residue 1. Its ordinary layer is sufficient; no prime sieve or progression transfer from random paths is involved. Here are the choices needed for a common barrier, signed offset, and composable source class. Let \(F\) be the fixed bound on the positive offset of every retained inverse word. Pick a nonperiodic positive odd ternary unit \(z=(2^e y-1)/3\) with \(z\ge4F\), \(z-F>6FY\), and \(z\asymp y\), using a fixed range of large exponents as in PR225. Such a range works since \(y>Y\). Increasing a legal exponent by two maps this candidate to \(4z+1\). In three choices of one parity at least two are units, and at most one candidate can be cyclic since they have the same odd successor. Each \(z\) reaches \(y\) by the raw path \(z,2^{e-1}y,\ldots,2y,y\).

Put \(\alpha=\log_23\), \(L_0=\log_2(2X/z)\), \(k_*=L_0/(2-\alpha)\). For each integer \(k\), use \(s_k=\lfloor L_0+\alpha k\rfloor\). Select an interval of \(k\)'s of length \(\gg_\epsilon\sqrt R\) about \(k_*+d\sqrt R/\alpha\), narrow enough that \(|s_k+e-R/\nu-d\sqrt R|\le\epsilon\sqrt R\). This holds since \(2k_*=R/\nu+O(1)\), with uniform \(O(1)\). Choose \(d_0\) sufficiently small, and narrow the interval further if necessary, to ensure \(|s_k-2k|\le\sqrt k\) throughout; indeed \(k_*\asymp R\). Keep the \(k\)'s with \(\{L_0+\alpha k\}\in[1/8,3/8]\). Irrational rotation supplies a fixed positive proportion uniformly in the initial phase once \(\sqrt R\to\infty\).

For every retained \(k\) the fixed-total count with source class \(1\bmod3\) gives \(\gg X/(y\sqrt R)\) distinct odd ordinary ancestors of \(z\), with \(k\) odd-to-odd steps and \(s_k\) raw steps. They lie between \(1.05X\) and \(1.95X\) by the fractional-part restriction and \(z\ge4F\). For a prefix of the inverse construction of positive length \(i\), with total \(S_i\) and offset \(\beta_i\), the physical odd state is at least
\[
 (2^{S_i}/3^i)(z-\beta_i)\ge (z-F)/(3F)>2Y ,
\]
since \(0\le3^{i-1}2^{-S_i}\le\beta_i\le F\). The intermediate even raw states on an odd-to-odd step are positive multiples of its forward odd endpoint, hence above the same threshold. The concluding raw arm before \(y\) stays at least \(2y>2Y\). Thus \(y\) is genuinely the first entrance into the common set. Different \(k\)'s give disjoint starts for fixed \(y\) by nonperiodicity of \(z\). Summing proves (2). [PR225 at bdcaaa01525a00fa1b07e5758eb42dbe7867e597, short multiplicative window and first-entry proof](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) · [PR215, pointwise ordinary fixed-total floor (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)

For any set \(E\) of ternary units in \((Y,2Y]\), the first-entry events belonging to its different members are disjoint. Consequently \(\gg_\epsilon X|E|/Y\) sources first enter there at members of \(E\) under (2). These sources are odd units of a specified ordinary congruence class, so they can be used as the prescribed set of targets at another scale. Endpoint conventions \([X,2X)\) versus \((X,2X]\) cause no loss because the actual sources are in \((1.05X,1.95X)\).

## 2. Any fixed central shift

The aggregate set bound holds with any fixed \(d\in\mathbb R\) in (2), allowing the positive constant and onset to depend also on \(d\). To see this choose a fixed integer \(r\) with \(|d|/\sqrt r\le d_0\). Set \(X_j=X\exp(-jR/r)\), \(0\le j\le r\), so \(X_r=Y\). On every stage use normalized shift \(d/\sqrt r\) and tolerance \(\epsilon/\sqrt r\), with stage logarithmic ratio \(R/r\). Starting from \(E\), apply the set bound backwards over the \(r\) stages. At the top its source count is at least \(c_{\epsilon,d} X|E|/Y\), with the product of \(r\) fixed positive stage constants. The stage centers sum to \(R/\nu+d\sqrt R\), and the tolerances sum to \(\epsilon\sqrt R\). Each stage is a real segment in the same trajectory. Its first-entry condition implies that the final hit is also a first entrance into \([1,2Y]\) because every earlier stage ends at a still higher intermediate octave. All stage ratios tend to infinity before the fixed count of stages is used.

## 3. Both populations are on the standard basin

For the already finished group, apply Section 2 with \(Y=1,\ E=\{2\}\), shift \(d=a-1\) and tolerance \(1/4\). A positive fraction reach 2 before \(N-1\) for all sufficiently large \(X\), and the next native step is 1.

For the separated group take \(Y=\exp(\sqrt L)\) and fix \(0<\theta<1/\nu\), for example \(\theta=1/(2\nu)\). A positive fraction of this intermediate octave consists of odd units \(y\equiv1\bmod3\) whose first entrance into \([1,2]\) is at 2 at clock \((\log Y)/\nu+O(\sqrt{\log Y})\). This follows from Section 1 at outer scale \(Y\), lower scale 1 and \(d=0\). Hence the true first visit of each such \(y\) to 1 is one step later. By the precritical density-one theorem there is \(c>0\) such that, at \(u=\lfloor\theta\log Y\rfloor\), the fraction of the full intermediate octave with \(D_1(w_u(y))<c\log Y\) tends to zero. Requiring both properties therefore leaves a set \(E\subset(Y,2Y]\) of cardinality \(\gg Y\). [Ordinary subcritical edit separation, part 1](ORDINARY_EDIT_CLOCK_TRANSITION.md)

Apply Section 2 from \(X\) to this prescribed \(E\), now with \(d=a+1/\nu-\theta\). Since \(R=L-\sqrt L\),
\[
 R/\nu+d\sqrt R=L/\nu+(a-\theta)\sqrt L+O_a(1).
\]
Choose \(0<\epsilon<\min(c,\,1/\nu-\theta,\,\theta)/4\). On a positive fraction, the first entrance time \(j\) to \(y\in E\) has \(|N-j-u|\le\epsilon\sqrt L+O_a(1)\). The suffix closure and one-date Lipschitz bounds give
\[
 D_1(w_N(n))\ge D_1(w_{N-j}(y))
 \ge c\sqrt L-\epsilon\sqrt L-O_a(1).
\]
The physical path from \(n\) has yet to reach 1 at that time, since \(j+\tau_1(y)-N=(1/\nu-\theta)\sqrt L+O(\epsilon\sqrt L+L^{1/4}+1)>0\). First entry at \(y>Y\) guarantees that \(n\) has not already reached 1 earlier. Completing the **very same native word** from \(N\) to its first hit costs at most this quantity, giving (1). This also compares the unrestricted optimal edit with the real remaining stopping time to within a finite multiplicative constant on this positive population.

**Scope.** This is a two-sided positive-mass statement. It does not identify the full limiting distribution on the diffusive window, nor force an arbitrary supplied positive integer into the standard basin. The ordinary precursor calculation supplies a lower bound for every prescribed set from a uniform source octave; applying it to an arbitrary distribution transported by failed trials would require another argument.
