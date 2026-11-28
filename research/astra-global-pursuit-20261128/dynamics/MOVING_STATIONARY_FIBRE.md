# Joint real and ternary law at a moving positive integer fibre

Keep the escaping component, odd starting source \(n\), relative integer
grade \(g(n)=0\), ordinary row \(A_0\), and mass \(P_0\) from
[GRADE_ENTRANCE_PROFILE.md](GRADE_ENTRANCE_PROFILE.md). Let \(y_k=U^k n\)
and \(s_k=\sum_{i<k}v_2(3U^i n+1)\). The stationary Syracuse affine pair
\((R,Z)\) consists of the same independent geometric-exponent series in the
real numbers and in \(\mathbb Z_3\). The geometry and the canonical Cesàro
real fibre at a **fixed** positive odd target are treated in Weaver 19, §9.2.
The following uses the *actual moving target*, full odd clock, and both
completed coordinates. [Weaver, Paper 19/v2](https://rstation.ai/problems/collatz/papers/19).

**Theorem.** Given \(Z=y_k\bmod3^k\), the law of
\[
   \frac{2^{s_k}}{3^k}\,(R-y_k, Z-y_k)
\]
converges in total variation on \(\mathbb R\times\mathbb Z_3\) to the
following countable mixture. Choose \(x\in A_0\) with probability
\(1/(P_0\xi(x))\), independently draw a fresh stationary pair \((R',Z')\),
and output
\[
                   \frac{\xi(n)}{\xi(x)}(R'-x,Z'-x).                 \tag{1}
\]
Every multiplier in (1) is a dyadic power and therefore a unit in
\(\mathbb Z_3\). The formula does not require a ternary subsequence for
\(2^{s_k}\), or regularity of a conditional density at a singleton.

Indeed, the first \(k\) exponents determine the congruence event and are
in bijection with \(B_k=\{x\in A_0:U^kx=y_k\}\) on that event. The
probability for the word of \(x\) is \(2^{-s_k(x)}\); by conformality the
conditional source weights are proportional to \(1/\xi(x)\). On this word
both coordinates satisfy
\[
 (R-y_k,Z-y_k)=3^k 2^{-s_k(x)}(R'-x,Z'-x).
\]
The exponent difference gives \(2^{s_k-s_k(x)}=\xi(n)/\xi(x)\) exactly.
Thus the finite conditional law is already the mixture (1) restricted
and renormalized to \(B_k\). These sets increase to \(A_0\). The total
variation error is at most \(1-P_0^{-1}\sum_{x\in B_k}1/\xi(x)\), which
vanishes. This argument works as well for arbitrary marks taken from the
fresh suffix, provided the source-dependent output map is fixed.

For example, consider the real overrun \(R>y_k\). At native depth the
conditional probability converges to
\[
            P_0^{-1}\sum_{x\in A_0}\Pr(R'>x)/\xi(x)>0.              \tag{2}
\]
Strict positivity uses only the positive probability of an arbitrarily
long initial run of exponent one in the real affine series. At larger
ternary depth \(m\) the *unnormalized* overrun profile is localized at the
native clock. For \(j\in\mathbb Z\) set
\[
       Q_j=\sum_{x\in A_j}\Pr(R'>x)/\xi(x).
\]
Then \(\sum_j Q_j<\infty\): the positive real perpetuity has
\(\mathbb E(R')^a<\infty\) for every \(0<a<1\), by the strict fractional
moment contraction \(3^a/(2^{1+a}-1)<1\). Markov's inequality and
\(\xi(x)\ge x\) give a convergent ordinary \(p\)-series. The exact identity
and its uniform consequence are
\[
\begin{split}
 \frac{3^m}{\xi(y_k)}\Pr(R>y_k, Z=y_k\bmod3^m)
  &=\sum_{x\in A_{k-m}:U^mx=y_k}\frac{\Pr(R'>x)}{\xi(x)},\\
 \sup_{m\ge0}\left|\frac{3^m}{\xi(y_k)}\Pr(R>y_k, Z=y_k\bmod3^m)
                      -Q_{k-m}\right|&\longrightarrow0.
\end{split}                                                         \tag{3}
\]
For each fixed row the fibres increase to the full row as \(k\to\infty\),
and the remaining rows have uniformly small total \(Q\)-mass. In particular
(2) becomes zero in the limit if conditioning at \(m-k\to+\infty\), since
the corresponding unmarked mass in the same normalization tends to
\(D_C>0\). This demonstrates a positive ordinary moving overrun while every
fixed nonperiodic canonical fibre has a gap at its own real endpoint. No
upper bound at the moving clock follows from that fixed-target gap.
