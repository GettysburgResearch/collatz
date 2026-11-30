# A one-sided parity trace and its moving ternary Fourier bands

**Proposed written reduction.** This is an attempt to estimate a full-conjecture statistic using the moving Fourier asymptotics already available for Collatz parity. The part outside finitely many identified frequency bands is uncontrolled.

Put \(\phi_j(n)=(-1)^{T^j n}\) for the shortcut map, let \(N_j=2^{j+1}\), and define the dimensionless statistic
\[
       P_t=\frac{1}{t^2}\sum_{j=0}^{t-1}\sum_{n\ge1}\frac{\phi_j(n)}{n}.
                                                                       \tag{1}
\]
The inner series converges in this order, since \(\phi_j\) has period \(N_j\) and zero mean. Let \(d\) denote the natural density of the positive sources whose orbits never attain 1. Define \(\chi=\log2-\tfrac12\log3\) and \(\rho_*=\log2/\log(10/3)>1/2\).

Then
\[
     \limsup_{t\to\infty}P_t\le -\chi(\rho_*-1/2)d.                    \tag{2}
\]
If every positive source reaches 1, \(P_t\to0\). Every nonempty nonstandard sector has strictly positive \(d\) by the uniform predecessor floor at one ternary-unit site in it. Consequently proving even \(\limsup_t P_t\ge0\) would settle the full conjecture. This implication uses positivity of the physical sources and cannot be applied to an arbitrary characterization of the Haar-generic orbit.

## Why the sign gap concerns ordinary positive seeds

The tail of each inner series above \(2^t\) is \(O(2^{j+1-t})\) by partial summation on its mean-zero periods. Thus the numerator of (1) is
\[
             \sum_{n\le2^t}(t-2q_t(n))/n+O(1).                          \tag{3}
\]
Here \(q_t\) counts odd departures through \(t\). As in [the two word traces](CRITICAL_HARMONIC_WORD_TRACE.md), use octaves with \(\log n/t\to c\), and the first-minimum clock \(\tau\) at \(m\). Before that date the log loss \(-\log R_{t\wedge\tau}\) is \(O(\log(2+t))\).

For \(c>\chi\), \(q_t/t\to1/2\) in octave probability. To see this, choose \(s=\chi/c\in(0,1)\). The first clock reaching \(n^{1-s}\), capped at the minimum, divided by \(t\) tends to one, and the minimum is bounded in probability. At that first crossing the log state is \((1-s)\log n+O(1)\), since downward shortcut steps halve. The change in log size per raw step has magnitude at most \(\log2\). Hence \(\log T^t n=\log n-\chi t+o_P(t)\). With high probability \(t<\tau\), so the physical affine identity \(\log T^t n=\log n+q_t\log3-t\log2-\log R_t\) gives the claim.

For \(0<c<\chi\), \(\tau/t\to c/\chi<1\), and \(m\) is tight. Evaluating that same affine identity at the first minimum gives \((q_\tau-\tau/2)/t\to0\) in octave probability. The postminimum tail of any fixed convergent \(m\) has odd count \(i/2+O_m(1)\) through \(i\) steps. On a nonstandard cycle with raw period \(p\), odd count \(q\), all odd states are at least three. Multiplying the correction identities around the lap gives \(2^p\le(10/3)^q\), whence \(q/p\ge\rho_*\). For an escaping \(m\), distinctness gives \(-\log R_i(m)=O(\log(2+i))\), and \(T^im\ge1\) yields \(q_i(m)\ge i\log_3 2-O_m(\log(2+i))\). Thus, after restricting \(m\) to a fixed finite set, the postminimum odd proportion is bounded below by \(\rho_*-o(1)\) on every nonstandard member, uniformly as \(i\to\infty\). On the convergent ones it tends to \(1/2\). Remove the tightness cutoff and use the actual bad-set density \(d\). The upper limit of the octave mean of \(1-2q_t/t\) is at most \(-(2\rho_*-1)d(1-c/\chi)\). If \(d=0\), the mean tends to zero. Boundedness, the harmonic octaves and integration over \(0<c<\chi\) give (2). The precise first-passage and invariant-density sources are pinned in the preceding note.

## Fourier contribution with a fixed prime-to-six part

Use the normalized transform \(\widehat\phi_j(h)=N_j^{-1}\sum_n\phi_j(n)e(-hn/N_j)\). At a nonzero frequency put \(J_j(h)=-\log(1-e(h/N_j))\), using the radial boundary value of the principal logarithm. Finite Fourier inversion and Abel's theorem give exactly
\[
             \sum_{n\ge1}\phi_j(n)/n=
                 \sum_{h\bmod N_j,\ h\ne0}\widehat\phi_j(h)J_j(h).       \tag{4}
\]
All even frequencies vanish. For a fixed finite symmetric set of nonzero integers \(F\) coprime to six, and fixed \(K>0\), keep the frequencies \(h=c3^k\bmod N_j\) with \(c\in F\), \(k\ge0\), \(|k-j/2|\le K\sqrt j\). They are distinct for all sufficiently large \(j\), since their signed absolute representatives are \(o(N_j)\) and their decompositions by the power of three are unique. Let \(P_t[F,K]\) be (1) with only these terms retained in (4), ignoring any finite initial collisions.

Let \(G_c\) be the stationary affine-boundary constant in [Wren–Weaver, Paper 95 v2, Theorem 1.1](https://rstation.ai/problems/collatz/papers/95/v2). Let \(p_K=\Pr\{|Z|\le2K\}\) for a standard Gaussian \(Z\). The published central coefficient profile gives the precise limit
\[
              \lim_{t\to\infty}P_t[F,K]
                     =\frac{\chi}{2}\,p_K\sum_{c\in F}G_c.               \tag{5}
\]
Indeed \(J_j(c3^k)/j\to\chi\) uniformly across this finite collection and its central windows. The imaginary parts of the logarithms are bounded, and the real parts are \(\log N_j-k\log3-\log(2\pi|c|)+o(1)\). The source theorem gives \(\widehat\phi_j(c3^k)=(G_c+o(1))2^{-j}\binom jk\) uniformly in the window. Summing over \(k\) gives the binomial central probability tending to \(p_K\). Finally \(t^{-2}\sum_{j<t}j\to1/2\). Conjugation makes the right side real for the stipulated symmetric \(F\).

Thus if a nonstandard positive sector exists,
\[
 \limsup_t\{P_t-P_t[F,K]\}
       \le-\chi(\rho_*-1/2)d-\frac{\chi}{2}p_K\sum_{c\in F}G_c.          \tag{6}
\]
If the conjecture holds, the remainder actually tends to the negative of the term in (5). The current coefficient theorem has no uniformity in \(c\), and its scope is one central window. Even Parseval alone only provides an exponential-dimensional square-root bound on a sum with the logarithmic multiplier in (4). No passage to all conductors, assertion on the sign of the \(G_c\), or resulting positive-side lower bound is justified here. Controlling the signed sum of the remaining frequency terms is the proposed route.
