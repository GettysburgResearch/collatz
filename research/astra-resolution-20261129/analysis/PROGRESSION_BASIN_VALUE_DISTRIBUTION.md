# Value distribution on every arithmetic progression of a positive basin

Fix the ordinary positive shortcut map \(T(2n)=n,\ T(2n+1)=3n+2\). Let \(f\) be any Boolean function constant along its edges. For integers \(a,b\ge1\) write
\[
 F_{a,b}(z)=\sum_{n\ge0} f(an+b)z^n,\qquad
 U(r)=\int_0^{2\pi}\log^+|F_{a,b}(re^{it})|\,\frac{dt}{2\pi}.
\]
All statements below are written deductions. No new formal verification is claimed.

**Dichotomy.** Unless \(f\) is constant on all positive integers, the following statements hold for *each* progression, including ones containing arbitrary powers of two or three in their common difference.

1. \(U(r)\to\infty\) as \(r\uparrow1\). On each open angular arc \(I\) the radial integrals \(\int_I |F_{a,b}(re^{it})|\,dt\) are unbounded.
2. Fix any nondegenerate bounded straight line segment \(J\) in the complex *value* plane, for example \([-2,-1]\). For arclength-almost every \(w\in J\),
\[
 \sum_{\substack{F_{a,b}(z)=w\\ |z|<r}}\log(r/|z|)
         =(1+o(1))U(r)\quad(r\uparrow1).
\]
Zeros have their analytic multiplicity. The single value \(F_{a,b}(0)\) may be discarded. In particular the inverse images of almost every such value violate the Blaschke condition \(\sum(1-|z|)<\infty\).
3. At \(r=e^{-1/N}\) one nevertheless has
\[
 U(r)\le\tfrac12\log N-\tfrac14\log\log N+O_{a,b}(1).
\]
The first two assertions require no probabilistic input about Collatz. The final estimate uses the published counted pair-fusion bound stated below.

Thus an upper Blaschke bound on an arbitrary positive-length subset of *one* real line segment for *one* progression of the actual convergence label would settle escape and all additional cycles. There is no such bound here. This criterion preserves source, progression, and interior-versus-exterior orientation.

## Dependencies and proof

Kenneth Monks proved that each infinite positive arithmetic progression meets the weak component of each positive integer: some member of the progression and the given source have intersecting forward orbits. If the trace of \(f\) on one progression were eventually periodic, a whole arithmetic subprogression of its tail would be monochromatic. Sufficiency would give that color at every source. In particular every progression trace of a nonconstant \(f\) fails eventual periodicity. This use of Monks does not assume the positive density of any predecessor set. [Primary proof](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf)

A rational Taylor series with coefficients in a finite alphabet is eventually periodic. Indeed, beyond its polynomial numerator the coefficient recurrence has finite memory, so repetition of a state forces periodicity. Cantor's Theorem 1 makes an integer-coefficient series of bounded characteristic rational. For the present analytic series bounded characteristic is exactly boundedness of \(U\); the latter is nondecreasing by subharmonicity. Boas's finite-alphabet strong natural-boundary theorem in Breuer–Simon, Theorem 5.1, supplies the arc statement. Bell–Lagarias previously established the ordinary natural-boundary classification for the usual inverse-orbit series, including its small-root exceptions. This argument concerns arbitrary progression sections of a fully invariant label and the values they assume inside the disk. [Cantor, 1963, Theorem 1](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf) · [Breuer–Simon, Theorem 5.1](https://web.ma.utexas.edu/mp_arc/c/10/10-29.pdf) · [Bell–Lagarias](https://doi.org/10.4064/aa170-2-1)

Here is the value estimate explicitly. Write \(\lambda\) for normalized length on \(J\). There is a finite \(C_J\) with
\[
 \sup_{u\in\mathbb C}\int_J
       \big|\log|u-w|-\log^+|u|\big|\,d\lambda(w)\le C_J.
\]
For \(|u|>2(1+\sup_J|w|)\) the logarithm of the ratio is bounded. On the remaining compact disk the positive part is bounded, while \(\lambda\{|w-u|<s\}\le 2s/|J|\) integrates the negative logarithm. Jensen's formula, first for \(w\ne F(0)\) and then integrated over the segment, therefore gives
\[
 \int_J|N(r,w)-U(r)|\,d\lambda(w)
 \le C_J+\int_J|\log|F(0)-w||\,d\lambda(w)<\infty
\]
uniformly in \(r\). Here \(F=F_{a,b}\) and \(N\) is the weighted count in statement 2. Since \(U\) increases continuously to infinity, take radii \(r_k\) with \(U(r_k)=k^2\) for all large \(k\). Markov and Borel–Cantelli give \(N(r_k,w)/k^2\to1\) almost everywhere (use countably many tolerances). Monotonicity of both quantities and \((k+1)^2/k^2\to1\) give the assertion along all radii. Each compact subdisk has only finitely many inverse images, so divergence of the logarithmic weights is equivalent to divergence of the Blaschke sum.

For the upper, put \(c_n=f(an+b)\). In a physical interval of length \(X\), spacing \(a\) has Haar counted nonmeeting by depth \(t\) at most \(O_a((1+t)^{-1/2})\); agreement by counted meeting forces equal labels. The event is periodic modulo \(2^t\). In an index octave \([Y,2Y)\), enlarge the progression sample to the containing physical interval of length \(O_a(Y)\), and use \(t=\lfloor\frac12\log_2Y\rfloor\). The dilation and incomplete period errors give
\[
 \sum_{Y\le n<2Y}|c_{n+1}-c_n|^2\ll_{a,b}Y/\sqrt{\log(2Y)}.
\]
This uses only physical positive starts, and an exact finite meeting. Parseval applied to \((1-z)F\), followed by summing the octaves against \(e^{-2n/N}\), bounds its squared circle norm by \(O_{a,b}(N/\sqrt{\log N})\). Jensen's inequality for \(\log(1+|g|^2)\) gives the claimed bound on the logarithmic characteristic of \(g=(1-z)F\). The difference \(U(r)\le U_g(r)+\int\log^+|1-re^{it}|^{-1}\,dt/(2\pi)\) costs \(O(1)\), since the logarithmic singularity is integrable uniformly in \(r\). [Weaver 124/v1, Lemma 2 and physical counted fusion](https://rstation.ai/problems/collatz/papers/124/v1) · [Prior octave reconstruction](../../astra-nine-hour-resolution-20261128/analysis/BLOCK_VARIANCE_FLUX.md)

## The exact equation and its signed control

Set \(F(z)=\sum_{n\ge0}f(n)z^n\) with arbitrary \(f(0)\) and let \(\omega=e^{2\pi i/3}\). The shortcut recurrence is exactly
\[
 3z\big(F(z^3)-F(z^6)\big)=\sum_{j=0}^2\omega^j F(\omega^j z^2).
\]
The coefficients at \(6n+1\) impose even descent and those at \(6n+4\) impose the odd edge. The analytic-functional-equation approach is classical and the elementary filter identity is not presented as new. The previous binary/ternary automaton equivalence is already in [Paper 64/v2, Theorem 1 and Proposition 6](https://rstation.ai/problems/collatz/papers/64/v2). [Berg–Meinardus approach and references](https://arxiv.org/abs/2510.06736)

For \(T_-(2n+1)=3n+1\) the analogous native identity is \(3(F_-(z^3)-F_-(z^6))=z\sum_j\omega^{-j}F_-(\omega^j z^2)\). There are distinct actual positive minus-cycles, for example those through 1 and 5. The reciprocal \(F_-(1/z)\) of the argument, meaning composition with \(z\mapsto1/z\), satisfies the displayed *plus* equation on the exterior disk. This follows by substituting \(1/z\) and reversing \(j\). For the basin of its cycle through 1, \(F_-\) is nonrational: if its coefficients were eventually periodic, doubling lifts would kill the two-part of the period; the odd branch \(r\mapsto 3r-1\) then kills the three-part by iteration, and on a remaining modulus prime to six the two branches imply equality between every pair of adjacent classes by comparing \(6r-1\) and \(6r-2\). This contradicts the other positive minus-cycle. Hence that exterior solution has unbounded characteristic on approach to the circle from outside, and a strong natural boundary there. Any modulus estimate ignoring positive Fourier support and the side on which the equation is solved meets this actual signed control. No opposing positive-interior estimate has yet been obtained.
