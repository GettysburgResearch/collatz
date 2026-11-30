# First landing can lose an arbitrarily large logarithmic factor of the full cone, inside the basin of one

**Source-qualified written theorem.** For an odd positive ternary unit \(y\), let \(d(y)\) be the ordinary natural density of its full predecessor cone. Let \(\ell(y)\) be the limiting probability for a uniform **odd** high-octave start to land first in \([1,y]\) at \(y\), with the odd-to-odd map. At odd starts and odd targets the intervening even portions of shortcut trajectories cannot produce an earlier lower minimum: each consists of decreasing halvings to its final odd state. Thus the first-entry predicate is also the shortcut predicate at odd starts. Its limiting probability exists by the cited countable first-landing law.

For every \(D>0\) there are arbitrarily large odd \(y\) already connected by ordinary positive paths to one for which
\[
            \ell(y)\ \ll_D\ (\log y)^{-D}d(y).                         \tag{1}
\]
In every sufficiently large octave \([Y,2Y]\) there are \(\gg_D Y/(\log Y)^{C_D}\) such \(y\), for some finite \(C_D\). In particular, retaining a fixed share of the full cone in the all-time first-landing atom at its own target is false for an unrestricted target-uniform theorem. Allowing independently varying clocks for every visitor does not restore that comparison. Under full Collatz convergence all future-tail-minimal roots consist of one. Our examples have a later strict descent, so the argument leaves open the distinct conjecture restricted to a target which is a minimum of its entire future.

## A short-clock counting upper bound

A shortcut trajectory of \(x\in[X,2X]\) that first enters \([1,y]\) at \(y\) at date \(t\) with odd count \(g\) satisfies
\[
           2^t y=3^g x\prod_{i<t,\ T^i x\ {\rm odd}}
                                      (1+1/(3T^i x)).
\]
The product lies between one and \(\exp(t/(3y))\). For \(0\le t\le J\le y/10\) there are at most two possible \(g\)'s at each \(t\), since \(2^ty3^{-g}\in[X,2X\exp(1/30)]\) has octave ratio less than three. For fixed \(t,g\) every such \(x\) lies in an interval of length \(O(Xt/y)\) and contributes at most one integer per unit spacing. Hence
\[
 \#\{x\in[X,2X]:\text{first entry at }y\text{ by date }J\}
                        \ \ll\  1+J+X(J+1)^2/y.                       \tag{2}
\]
The same count on \(x=an,\ N<n\le2N\) is \(O(1+J+N(J+1)^2/y)\), uniformly in the positive multiplier. On \(x=n^2\) the possible physical heights instead span one factor four, still only \(O(1)\) choices of \(g\) per \(t\); taking square roots of each interval gives the same bound in \(n\). The proof uses no assumption on the source location beyond its indicated octave.

## A family of high-density standard roots

Take \(k\ge1\), \(q=3^{k+1}\) with \(q\le Y^\theta\), for the absolute small \(\theta\) of [the cropped integer row floor, (2)](TARGET_UNIFORM_PRIME_PREDECESSORS.md). At target one, in class \(-2^{-1}\bmod q\), that result supplies \(\gg Y/q\) **odd** \(y\in[1.05Y,1.95Y]\) which reach one. There are trivially \(O(Y/q+1)\) possible such \(y\). For each put
\[
           u=(2y+1)/3^k,\qquad m=2^k u-1.
\]
Then \(u\) is positive odd and divisible by three, so \(m\) is an odd ternary unit. Its first \(k\) shortcut steps give exactly \(T^i m=3^i2^{k-i}u-1\) for \(0\le i\le k\), ending at \(2y\); the following halving lands at \(y\). Thus \(m\) itself belongs to the standard basin and every ancestor of \(m\) is an ancestor of \(y\). The [uniform reciprocal cone floor, Wren 10 v3](https://rstation.ai/problems/collatz/papers/10/v3) implies
\[
       d(y)\ge d(m)\gg \frac1m\gg \frac{(3/2)^k}{Y}.                 \tag{3}
\]
This is an explicit source of the disparity: many unrestricted visitors may pass through the smaller \(m\) before climbing to \(y\).

Fix any \(0<\delta<\min(\theta,1/20000)\) with a strict margin. One may first take \(k=\lfloor\delta\log_3 Y\rfloor-1\). Then \(d(y)\gg Y^{-1+\delta\log_3(3/2)}\). By (2), at any polynomial source octave \(X=y^K\) for fixed \(K>1\), the fraction of all starts that first land at \(y\) within **any fixed power of \(\log X\)** is \(o(d(y))\). The same conclusion holds on prime parameters, for linear starts or prime squares, when the source and parameter heights are polynomial in \(y\) with fixed exponents and \(N\ge y^{1+\epsilon}\): restricting (2) to primes costs at most \(O(\log N)\) in relative normalization. These examples disprove a normalized version of the bounded-clock uniform prime first-landing result at its own polynomial-scale interface.

[Earlier FS-016, all-clock incoming regularity](https://github.com/GettysburgResearch/collatz/blob/b1515a40078e41c3be2862eaf53b62f1b42dff2e/research/fixed-floor-shells/QUANTITATIVE_PRESSURE.md) removes \(O(Y^{1-1/20000})\) targets in \([Y,2Y]\); every remaining \(y\) is reached, if at all, by any source \(v\le Y^{1+1/10000}\) by first-hit date \(\lfloor(\log_2Y)/2\rfloor\). This includes all clocks and all intermediate heights. Our polynomial family has size much larger than the discarded count. For the retained \(y\), (2) therefore also applies without a deadline to every \(x\le Y^{1+1/10000}\). This gives the same polynomial discrepancy at near-linear source octaves where \(2X\le Y^{1+1/10000}\) and \(X\ge 2Y\).

## The all-time limiting law at each target's own threshold

For (1), choose \(k=\lfloor A\log\log Y\rfloor\), with \(A>0\) fixed below. From the standard family discard the same FS-016 exceptions, leaving a set \(S\) of size \(\asymp Y/3^k\). Write \(M=2Y\), rounding \(Y\) to an integer, and \(J_0=\lfloor(\log_2Y)/2\rfloor\). For each odd positive \(v\le M\) define \(G(v)\) to be the number of \(y\in S\) for which the first entry of the orbit of \(v\) into \([1,y]\) is at \(y\). This includes \(v=y\). An entrance counted by \(G\) must be a first visit to \(y\), so FS-016, applied at the common target octave, gives \(0\le G(v)\le J_0+1\). Set \(G(\infty)=0\) at the failure symbol. For an odd start \(x>M\) there is an exact equality
\[
 \sum_{y\in S}1_{\{\operatorname{Pass}_y(x)=y\}}
                         =G(\operatorname{Pass}_M(x)).                 \tag{4}
\]
Every odd state prior to this first \(M\)-entry exceeds every selected \(y\), and failure through \(M\) gives failure through them all.

We use [Weaver 12, §12, the relative landing law immediately below (35)](https://rstation.ai/problems/collatz/papers/12), which cites Leen's law and its extension to all larger scales. At \(\Gamma=1001/1000\), for every \(0\le g\le1\) and each source octave \(W\ge M^\Gamma\), its first-\(M\)-passage expectation equals one common positive functional \(H_M(g)\) times \(1+O_A((\log M)^{-c})\), with an additional \(O_A((\log M)^{-A})\), for every fixed log-saving order \(A\). Failure is omitted. In particular an upper estimate for the fresh source \(W_0=M^\Gamma\) transfers to all \(W\ge W_0\), up to a factor two for large \(M\) and an arbitrary log-saving additive error. We apply this once to the single nonnegative test \(g=G/(J_0+1)\). No comparison error is charged separately at every target.

At the fresh source \(W_0\), with probability \(1-O(M^{-c_0})\) for an absolute \(c_0>0\), the first \([1,M]\)-entry occurs within \(C_0\log M\) **shortcut** dates. For precision the very proof of [Weaver 12, Theorem 11](https://rstation.ai/problems/collatz/papers/12) takes \(R=\lfloor0.1\log M\rfloor\) odd steps and \(B=\lfloor0.5\log_2M\rfloor\) total shortcut budget. The source's first \(B+1\) dyadic bits obey the fair odd law up to \(O(2^B/W_0)\). Failing to enter by \(R\) requires the valuation total to be \(<1.8R\), by the multiplicative identity, and exceeding \(B\) is another geometric Chernoff tail. Censoring at \(B\) makes the comparisons finite-bit tests. Consequently the exceptional probability is polynomially small.

Each \(y\) counted in (4) on the resulting typical fresh sources is reached by time \(B+J_0\ll\log Y\), since the subsequent part from \(v\le M\) uses at most \(J_0\) additional shortcut dates. Formula (2) therefore bounds each fresh probability for such a hit by \(O((\log Y)^2/Y)\). The exceptional sources carry at most \(J_0+1\) targets in total. Thus
\[
  \mathbf E_{W_0}G(\operatorname{Pass}_M)
       \ll \frac{|S|(\log Y)^2}{Y}+(\log Y)Y^{-c_0}.
\]
Choose the log-saving order in the relative law larger than \(A\log3+5\), paying also the normalization \(J_0+1\). From (4), uniformly on all sufficiently high source octaves,
\[
       \sum_{y\in S}\Pr_W\{\operatorname{Pass}_y=y\}
                      \ll_A \frac{|S|(\log Y)^2}{Y}.                  \tag{5}
\]
For each fixed \(Y\) the sum is finite. Let \(W\to\infty\) using the individual limiting first-landing laws to obtain the same inequality with \(\ell(y)\). At least half the \(y\in S\) then have \(\ell(y)\ll_A(\log Y)^2/Y\). Combining with (3) gives the ratio bound \(O_A((\log Y)^{2-A\log(3/2)})\). Choose \(A>(D+2)/\log(3/2)\) to prove (1) at the claimed abundance. The averaged finite-source estimate (5) holds at every high source octave, though the particular roots attaining its pigeonhole bound can vary with that octave.

**Prior interfaces.** [Weaver 12, Theorem 14](https://rstation.ai/problems/collatz/papers/12) already gives a reciprocal first-landing floor and its square-root clock window, and Theorem 15 gives examples with a logarithmically larger **absolute** first-landing atom than the reciprocal floor. Our comparison divides the arriving atom by the target's own full ordinary cone density and bounds that ratio from above on true, explicitly standard high roots. [PR215](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) supplies the growing-row integer predecessor construction. [PR193's Haar entrance analysis](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-diagonal-20261127/escape/FIRST_POWER_HAAR.md) distinguishes unnormalized row floors from normalized moving-root rows. The argument here is a written consequence of those sources. No full convergence conclusion or local formalization is claimed.

The [earlier ordinary fixed-root no-return exponent](https://github.com/GettysburgResearch/collatz/blob/de6384b4a232b996add4f5c620929d06a1982e90/research/astra-diagonal-frontier-20261127/mass/ORDINARY_NO_RETURN_EXPONENT.md) already proves that the unnormalized mass of a *strict reverse* division-budget gate lies between \(c/y\) and \(C_\varepsilon y^{-1+\varepsilon}\) at each nonperiodic positive odd unit. It gives a complementary normalized decay on a hypothetical escaping ray. Its strict requirement is \(S_i>7i/4\) at each reverse odd prefix. A first arrival at its own height, as used here, does not impose that division budget. We use the actual height first-landing event and the explicit discrepancy family in the known basin of one.

The [earlier ordinary first-landing source-cell proof and its Lean kernel](https://github.com/GettysburgResearch/collatz/blob/d91a6b9f14daea79d35edf8cffc8548d98796197/research/astra-global-20261128/escape/FIRST_LANDING_ENTROPY.md) already bound the real source width at a specified target, grade and native date by using the lower departure floor. They also transfer one arbitrary test of a common first-landing label from a fresh octave. In (2) we count only the boundedly many grades compatible with each native date in one octave and transport the strip to linear and square parameters. In (4) the one test counts visits to many distinct targets at their respective thresholds after a common landing, using FS-016 to bound its size. [Weaver 202, Theorem 1](https://rstation.ai/problems/collatz/papers/202) previously constructs standard roots on valuation-one ramps for which the relative increase in full cone density across several odd steps loses an arbitrarily large logarithmic factor. That comparison concerns the additional side branches, whereas (1) compares an own-height first-arrival atom to the full cone of its very same target.
