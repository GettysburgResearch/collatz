# An ordinary octave rotation for complete first-hit clocks

**PROPOSED quantitative result.** Let \(\mathcal A\) satisfy the uniform sparse-family bound (8) in the [stopped row comparison](STOPPED_ORDINARY_CLOCK_ROWS.md). At \(n\) that first reaches \(\mathcal A\) let \(c(n)\) be its actual first target and \(g(n)=(s(n),-r(n))\) its shortcut clock and negative odd count. All remaining sources have a cemetery mark, which every grade translation fixes. This sign convention makes a normalized tripling add \(+1\) to the second coordinate.

For ordinary sources \(n\in[X,2X)\), every nonzero integral clock form has maximal atom
\[
 \sup_{d\in\mathbb Z}
    \#\{n\in[X,2X):n\text{ reaches }\mathcal A,\ h s(n)+k r(n)=d\}
       \ll_{h,k,\eta,C_0}\frac{X}{\sqrt{1+\log X}}.                 \tag{1}
\]
The constant is uniform over the terminal family, including arbitrary moving singleton targets at all heights. This upper bound sums across first-target identities. The exponent is attained in examples with a fixed positive target. For instance Weaver 202, Theorem 1 with fixed \(k,s\) and \(t=1\), constructs \(\gg X/\sqrt{\log X}\) starts in one octave with common first arrival on all three clocks. [Weaver 202](https://rstation.ai/problems/collatz/papers/202)

At every fixed modulus \(q\), the pair \((s\bmod q,r\bmod q)\) has uniform product frequencies in each physical octave relative to the total mass that reaches \(\mathcal A\), up to \(o(1)\) after division by \(X\). This approximation holds in total variation jointly with the *identity* of the first target, uniformly in \(\mathcal A\) satisfying the same bounds. One may also restrict to a fixed input residue or to any fixed subinterval of octave mantissae. The statement concerns unconditional mass up to \(o(1)\), becoming conditional equidistribution when the selected hit probability is bounded below. The complete basin need not have a prescribed density for this statement.

## The single-octave coupling

Put \(\beta=\log_2 3\), sample \(t\) uniformly on \([0,1)\), and write \(n(t)=\lfloor X2^t\rfloor\). The rotation \(t'=t+\beta-j\), \(j=\lfloor t+\beta\rfloor\in\{1,2\}\), preserves this sampling exactly. With \(m=n(t')\), the integers \(2^jm\) and \(3n(t)+2\) differ by a bounded constant. Outside an event of probability \(O_{\eta,C_0}((1+\log X)^{-1/2})\),
\[
  \begin{aligned}
      c(m)&=c(n),\\
      (s(m),-r(m))&=(s(n)-j,-r(n)+1)
  \end{aligned}                                                     \tag{2}
\]
on the hit event, and the hit events themselves agree.

Indeed, apply fixed-gap counted fusion to \(2n,2n+1\) and to \(2^jm,3n+2\). For each of the finitely many bounded differences the test for fusion by \(u=\lfloor\epsilon\log_2 X\rfloor\) is periodic modulo \(2^u\), and its Haar failure probability is \(O(1/\sqrt{u+1})\). In the physical range \(O(X)\), a period remainder costs \(O(2^u/X)\). The variables \(n\) have single-site probability \(O(1/X)\); using all integers in the enclosing range costs only an absolute factor for the bounded strides and offsets here. Among the enlarged parent range, the number of possible sources that enter \(\mathcal A\) by \(u+2\) is \(O_{\eta,C_0}(X^{1-\delta})\), by the early-arrival word count used for (9) in the stopped note. Choose \(\epsilon\) small depending on \(\eta\). The remaining fused pairs have identical first target and equal complete first-hit grades, since they have equal intermediate states and equal counted prefixes. The exact dyadic relations at \(n,m\) and the odd edge \(2n+1\to3n+2\) then give (2), including on the paths that never hit. [Weaver 124, fixed-gap counted fusion](https://rstation.ai/problems/collatz/papers/124)

For the odd count alone, (2) shifts the living distribution by one under a measure-preserving map, with discrepancy at most the exceptional probability. Testing the cut \(r\ge d\) bounds each individual atom at \(r=d\). For \(h s+k r\), iterate (2) a fixed \(M\) times. On the surviving events its increment is
\[
       -h\lfloor t+M\beta\rfloor-kM .
\]
Choose \(M\) large enough that \(M|h\beta+k|>|h|+1\). This is possible for every nonzero \((h,k)\), by irrationality of \(\beta\). All good increments have the same strict sign. A threshold cut therefore bounds every atom by \(O(M/\sqrt{\log X})\), since any mass crossing that threshold in the opposite direction or acquiring/losing a live label must come from the exceptional event. Ordinary uniform octave sampling has bounded density relative to this logarithmic sampling, up to \(O(1/X)\) at the two endpoints. This proves (1).

## The finite clock factors

Use the compact state
\[
   (w,b)=\big(t-s \bmod q,\ -r\bmod q\big)
      \ \in(\mathbb R/q\mathbb Z)\times(\mathbb Z/q\mathbb Z).
\]
Under (2) it advances by \((\beta,1)\). This translation is uniquely ergodic with Haar probability. For an elementary verification, at a given second coordinate every \(q\)-th iterate of \(w/q\) rotates by \(\beta\bmod1\); its interval frequencies converge uniformly in the starting point. Also \(t=\{w\}\). Thus fixing \(t\) in an interval \(J\subset[0,1)\), fixing \(s\bmod q\) and fixing \(r\bmod q\) specifies an interval of length \(|J|\) on the \(w\)-circle and one second coordinate. Its Haar mass is \(|J|/q^2\).

Average along the rotation for \(0\le i<M\). Failure of the coupling to preserve the first-target identity or the grade rule has probability \(O(M/\sqrt{\log X})\). The deterministic discrepancy for the interval just described tends to zero uniformly in the initial state as \(M\to\infty\). A test of the first target with arbitrary absolute bound one may multiply this estimate because that identity persists along a good orbit segment. First let \(X\to\infty\) and then \(M\to\infty\). Duality gives the asserted total variation in the entire discrete first-target identity. Approximation of the physical weight \((\log 2)2^t\) by step functions changes logarithmic to uniform physical sampling. On a fixed residue modulo \(b_0\), grouping consecutive \(b_0\) integers and using fixed-gap fusion with the same early-hit exclusions gives its share \(1/b_0+o(1)\) in the unnormalized joint law. Endpoints cost \(O(b_0/X)\).

The irrational octave rotation and comparison of ordinary dilations are also used in the [companion translated-window note](../analysis/TRANSLATED_WINDOWS.md). PR219 already used the branch-count grade on escaping components and a stopped fair dilation for twisted spatial energy, extending PR215's scalar Mellin and signed-trit estimates. Those precedents apply to the stopped comparison as well. The argument here retains first-target identity and individual noncompact positive-integer clocks. The sparse-family and exact-clock conclusions leave the low-height fate of each component to its actual ordinary trajectories. [PR219 moving-band energy and branch twists](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md) · [PR215 local trit and Mellin comparison](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md)
