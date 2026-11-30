# Smooth changes of the ordinary terminal residual retain Fourier decay

At a finite first hit of a fixed positive target \(a\), write
\[
 M(n)=3^{J_t(n)}2^{-t}n/a
      =\prod_{\substack{0\le j<t\\ T^j n\ {\rm odd}}}
           \frac{3T^j n}{3T^j n+1}.
\]
Here \(t\) is the first raw shortcut date at \(a\). Its ordinary natural source law \(\lambda_a\) is **unnormalized** and has mass \(d(a)\). The uniform simple-orbit reciprocal estimate puts its support in a fixed \([m_0,1]\) with \(m_0>0\). Use the same product before a specified first minimum, or over the complete future on an escaping component. The corresponding natural laws and their identification with incoming path residuals are prior results. [PR224, natural and canonical laws and primary inputs, 897d387a](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md) · [Weaver 175, simple-path packing and minimum laws](https://rstation.ai/problems/collatz/papers/175)

**Written theorem.** Let \(\phi\in C^2([m_0,1])\), with \(c\le|\phi'|\le C\) and \(|\phi''|\le C\), and let \(\|w\|_{C^1}\le C\). For each \(\epsilon>0\),
\[
 \left|\int e^{i\tau\phi(z)}w(z)\,d\lambda_a(z)\right|
       \ll_{\epsilon,c,C}(1+\log(2+|\tau|))^{-1/2+\epsilon}.            \tag{1}
\]
The constant is uniform over **all** first-hit target heights. For a first minimum \(a\le|\tau|^\theta\) one may allow dependence on fixed \(\theta<1\). For complete escaping laws the bound applies to the sum of absolute amplitudes over all components, allowing a separate phase and weight with the same norm bounds on each component. In particular each fixed positive-mass natural **linear residual**, with or without any further smooth change of coordinate with nonzero derivative, is Rajchman. Increasing the frequency in the original logarithmic-coordinate theorem alone would not justify this change of phase.

The earlier source theorem proves (1) in the logarithmic phase. We retain its signed-trit and stopped size renewal mechanisms. In the nonlinear case the exact branch eigenfunction is replaced by an ordinary approximate-invariance bound, and the terminal phase is evaluated on a literal affine block of physical source residuals. [PR215, equations (1)–(4), and the arbitrary one-edge defect, 121054cf](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md) · [PR222, sharp block fusion, df768cc7](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md)

## Transport above the frequency scale

Put \(z=2+|\tau|\). On the measured set define \(g(n)=w(M(n))\exp(i\tau\phi(M(n)))\), and give \(g\) value zero elsewhere. When summing escaping amplitudes one can use arbitrary component-wise unit scalar weights as well. Away from the allowed exceptional edges, membership in the set is invariant and on a retained edge
\[
              M(n)=\frac{3^{n\bmod2}n}{2Tn}\,M(Tn).
\]
In particular \(|g(n)-g(Tn)|\ll z/n\) there. The label and its chosen phase and weight stay the same on this edge. At a first target only the edge departing from \(a\) can be exceptional, and at a fixed minimum only the edges at or below that minimum are used as exceptions.

For any subinterval \(I\subset[V,2V]\), \(V\ge2z\), and a bounded mean-zero periodic trit \(\psi\), the cited signed native endpoint estimate gives
\[
 \left|V^{-1}\sum_{n\in I}\psi(n)g(n)\right|
      \ll_{A,\theta}(1+\log(V/z))^{-A}.                               \tag{2}
\]
In detail take \(t=\lfloor c_\theta\log_2(V/z)\rfloor\) with \(0<c_\theta<1/2\), using the trivial bound at small ratios. On ordinary nonexceptional segments through that date replace the test by \(g(T^t n)\) with error \(O(z2^t/V)\) because every earlier state exceeds \(V/2^j\) at date \(j\), up to equality at a pure halving. For the one arbitrary exceptional site, at most \(\sum_{j<t}2^j\) integers on the whole line can visit it before \(t\): each fixed parity word gives an affine map of nonzero slope. Their total normalized cost is \(O(2^t/V)\). For the minimum case \(V2^{-t}\gg z^\theta\), so none of those edges is used for large \(z\). Apply PR215's signed estimate to the bounded actual terminal test. For intervals of length less than \(V^{1/2}\) bound trivially by \(O(V^{-1/2})\); for longer intervals its length-normalized error is \(O_A((1+\log V)^{-A}+(1+t)^{-A})\). This proves (2).

Set \(U(Y)=Y^{-1}\sum_{n\le Y}g(n)\) for real \(Y>0\). Uniformly for \(Y\ge 2z\),
\[
 U(Y)=\tfrac12 U(Y/2)+\tfrac12 U(3Y/2)
                    +O_{A,\theta}((1+\log(Y/z))^{-A}).               \tag{3}
\]
Indeed replace \(g(n)\) by \(g(Tn)\) for \(n>\sqrt{Yz}\) at normalized cost \(O(\sqrt{z/Y})\), together with \(O(1/Y)\) for one arbitrary defect. The lower range costs \(O(\sqrt{z/Y})\) by boundedness, and contains the permitted minimum exceptions. On odd \(n\) the substitution \(y=(3n+1)/2\) ranges over \(y\equiv2\bmod3\) up to \(3Y/2+O(1)\). In its signed remainder discard \(y\le\sqrt{Yz}\) and use (2) on the upper dyadic intervals. Their normalized lengths have bounded sum and \(\log(y/z)\ge\frac12\log(Y/z)-O(1)\). The even part is exact up to the just-estimated edge replacement.

Write \(L=\log z,\ h=L+L^\gamma\), with arbitrarily small fixed \(0<\gamma<1/4\). Iterate (3) with fair multipliers \(1/2,3/2\) to first passage below \(e^h\). The overshoot in log scale is at most \(\log2\). The expected total number of visits to any unit log interval is bounded uniformly in its location and starting point: after the first visit, a return at gap \(j\) requires a fair log increment sum at least \(-1\), with exponentially small upper tail in \(j\) by the negative mean and a small positive exponential moment. Absolute summation in successive strips above \(h\) costs \(O_{A,\theta}((L^\gamma)^{1-A})\). Thus for all \(X\ge e^h\)
\[
           |U(X)|\le \sup_{e^h/2\le Y\le e^h}|U(Y)|
                     +O_{A,\theta}(L^{-\gamma(A-1)}).                \tag{4}
\]

## The genuine nonlinear oscillation on a merged block

For \(Y\) in (4), discard \(n<Y/L^2\) at normalized cost \(O(L^{-2})\). Set \(D=\lceil e^{2L^\gamma}\rceil\). Sliding over \(n,n+1,\ldots,n+D-1\) changes the average by \(O(D/Y)\) at the two endpoints. By PR222's counted-fusion theorem, outside relative proportion
\[
                   O_\theta((1+\log D)/\sqrt{\log Y}+2^t/Y),
       \qquad t=\lfloor c'_\theta\log_2Y\rfloor,
\]
the \(D\) actual inputs have a common endpoint and common odd count at \(t\). Choose \(0<c'_\theta<(1-\theta)/2\), or any fixed \(c'<1/2\) in the one-site case. The binary test on a full period is valid on all its lifts. An incomplete period has at most \(2^t\) integers. All trajectories remain above \(z^\theta\) through \(t\) in the minimum case. For a defect at one arbitrary site remove at most \(D2^t\) additional starts over the whole line. Without those defects all block labels agree by time \(t\). A retained block of mark zero contributes zero; on every other good block the exact physical formula is
\[
                   M(n+j)=\lambda(n+j),\qquad 0\le j<D,
       \qquad \frac{m_0}{n+D}\le\lambda\le\frac1n.                    \tag{5}
\]
Indeed \(\lambda=3^{J_t(n)}2^{-t}M(T^tn)/T^tn\) by the common state and count. This step produces a constant positive slope for the entire block and works for the complete escape mark too.

The consecutive phase increments \(\Delta_j=\tau[\phi(\lambda(n+j+1))-\phi(\lambda(n+j))]\) have one sign, magnitude comparable to \(|\tau|/n\), and magnitude less than \(1/2\) eventually on this source range. Their successive differences are \(O(|\tau|/n^2)\). Summation by parts with \((e^{i\Delta_j}-1)^{-1}\) therefore bounds every partial exponential sum by \(O((n+D)/|\tau|)\): the inverse increment has size \(O(n/|\tau|)\) and its total variation over the block is \(O(D/|\tau|)\). The smooth amplitude in (5) has bounded variation \(O(D/n)\), so the same bound holds with the weight. Division by \(D\) costs \(O(e^{-L^\gamma})\). This proves \(\sup |U(Y)|\ll_\theta L^{-1/2+\gamma}\) plus negligible terms. In (4) fix \(\gamma<\epsilon\), then take \(A\) large. The existing natural distribution of \(M\) identifies the limit in \(X\) and gives (1). The estimate before taking that limit is uniform at all \(X\ge e^h\).

## Real-coordinate consequences

1. At each nonperiodic odd unit \(a\), both natural and canonical inverse physical residuals \(L_a=a-R_\infty\) obey (1) after a fixed \(C^2\) change with nonzero derivative on their compact range, with constants allowed to depend on \(a\) and normalization. For the canonical law multiply the corresponding natural law by a constant times \(M\), using its earlier explicit change of measure. At a periodic root the canonical law is a countable mixture over the first finite exit from its cycle. After every specified exit prefix the residual is a positive constant multiple of a nonperiodic canonical residual. The transformed law is therefore Rajchman by dominated convergence over the prefix mixture; the foregoing argument does not give the same rate uniformly over that countable mixture. [Weaver 19/v2, (F11), (F13)](https://rstation.ai/problems/collatz/papers/19/v2) · [PR224, root-specific normalizations](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/MOVING_REAL_FIBRE_LIMITS.md)
2. For *any* two independent fixed-root inverse residuals, after separate fixed \(C^2\) coordinate changes with nonzero derivatives on the respective positive supports, their sum has an absolutely continuous distribution. In particular this holds for \(r L_a+s L_b\) and for \(r L_a^k+s L_b^\ell\) with \(rs\ne0,\ k,\ell>0\). To verify this apply the logarithmic-energy proof in PR224 to the transformed laws. Such changes preserve the gauge comparison \(g(h)=h\sqrt{\log(1/h)}(\log\log(1/h))^3\) on compact nonperiodic ranges; a countable compact exhaustion suffices for periodic exits. The second Fourier input is now (1) on each piece, including a nonperiodic exit at a periodic root. Their earlier proof splits the gauge input into restrictions with integrated square Fourier mass \(O((\log T)^u)\) for \(1/2<u<1\). Multiplying by the squared pointwise decay in (1) and summing on doubly exponential shells gives \(L^2\) on each such convolution piece and absolute continuity for the complete mixture. Their logarithmic-coordinate theorem already gives products and ratios. [PR224, detailed energy calculation and earlier scope](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md)
3. If \(y\) ranges through positive odd units with \(y\to\infty\) and \(d(y)\ge\delta>0\), its **natural** first-hit physical residual \(L_y\) becomes uniformly distributed modulo every fixed period. For any fixed nonzero character use (1) with frequency proportional to \(y\), normalized mass at most \(1/\delta\). At nonperiodic roots the canonical result follows from the bounded smooth size weight and its normalizing integral at least \(m_0\delta\). This is a pointwise moving-root law; it includes the full escaping spine at every late root if such a spine exists. At each fixed root the measure can still be singular. Earlier work gives a growing-resolution average along selected record crossings and pathwise lacunary averages. [Earlier record-scale theorem, 87be3aa8](https://github.com/GettysburgResearch/collatz/blob/87be3aa8837ecc64e83075d7571c6ab9e1646c2b/research/astra-global-rigidity-20261128/mass/ORDINARY_SOLENOID_SECTIONS.md) · [Pathwise record result and correct source location](ESCAPING_FORWARD_RECORD_PHASES.md)

All bounds above are written estimates on ordinary source laws, using the quoted signed-trit, synchronization, reciprocal-packing and fixed-root identifications. They leave the convergence of a given positive starting integer undecided.
