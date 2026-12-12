# The final trits of an arbitrarily long ordinary residue

**PROPOSED written theorem.** Write \(T(2n)=n\) and \(T(2n+1)=3n+2\). Fix a function \(f\) of modulus at most one on the positive integers with \(f(Tn)=f(n)\) for \(n>M\). The cutoff \(M\) is fixed, and \(f\) can vary with the observation scale.

For positive integers \(X=qV\) and \(d\mid X\), set
\[
 a_d(r)=\frac dX\sum_{X\le n<2X,\ n\equiv r\ (d)} f(n).
\]
Let \(p\) be 2 or 3 and \(p^H\mid q\), \(H\ge 1\). If \(X\) is sufficiently large in terms of \(M\), then
\[
 \boxed{\quad
 \frac1q\sum_{r=0}^{q-1}|a_q(r)-a_{q/p^H}(r)|^2
 \ll \frac{H}{L}+\frac L{\sqrt{\log X}}+\sqrt{\frac{3^L}{V}}
 \quad}                                                       \tag{1}
\]
for every integer \(L\ge H\). In particular if \(V\to\infty\) and
\(H=o(\min(\sqrt{\log X},\log V))\), the last \(H\) binary or ternary digits of the input modulo \(q\) give vanishing additional mean-square information, **conditional on its whole residue modulo \(q/p^H\)**. There is no upper bound on the number of earlier digits in terms of \(V\). For example one may have \(q=3^j\), \(V=\lceil\log j\rceil\) and \(H=1\).

The earlier [PR225 physical transfer](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) compares every odd class with the unrestricted mean, and even compares whole future laws, in a small-power modulus range. The same pass gives [lower proportions on much larger smooth progressions](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md) with polynomially many unread inputs. Equation (1) is an average conditional estimate in a different range.

## The finite variation input

Put \(F(x)=f(\lfloor x\rfloor)\) and
\[
 D(X)=\frac1X\sum_{\lfloor X/20\rfloor\le n\le 20X}|f(n+1)-f(n)|.
\]
The proof below gives (1) with \(L D(X)\) in place of its middle term, without any statistical hypothesis. The sole imported mathematical input for (1) is
\(D(X)\ll (\log X)^{-1/2}\), by a bounded number of octaves in [PR219, equation (3), shift 1](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md). This uses the outside counted-merger bound there.

For \(0\le i\le L\) take
\(a_i'=\lfloor i\log_2 3\rfloor\) and \(s_i=3^i/2^{a_i'}\in[1,2)\).
Over \(X/2\le x<2X\),
\[
 X^{-1}\int |F(s_i x)-F(x)|\,dx\ll iD(X).                      \tag{2}
\]
Indeed for \(u=s_jx\), let \(m=\lfloor u/2\rfloor\). Then \(F(u)\) uses one of \(2m,2m+1\), while \(F(3u/2)\) uses one of \(3m,3m+1,3m+2\). The equality \(f(2m+1)=f(3m+2)\) pays for the comparison by at most three adjacent differences. Each \(m\) costs an interval of length at most 2. The alternative next ratio \(3/4\) also costs the comparison of \(F(3u/4)\) with \(F(3u/2)\), controlled by \(f(2n)=f(n)\) and one adjacent edge at \(2n\) for \(n=\lfloor 3u/4\rfloor\). All arguments are in the displayed height range and the exact edges are above \(M\). Sum over \(j<i\).

## Orthogonality of the conditional tests

Use the \(q\)-periodic step function
\(G(x)=a_q(\lfloor x\rfloor)-a_{q/p^H}(\lfloor x\rfloor)\). It has the exact cancellation
\[
 \sum_{r=0}^{p^H-1}G(x+rq/p^H)=0.                               \tag{3}
\]
Write \(E\) for the left side of (1). With measure \(dx/X\) on \(I=[X/2,2X)\), let
\[
 G_i(x)=1_{[X,2X)}(s_i x)G(s_i x).
\]
Direct substitution and the elementary projection identity for averaging a finite vector show
\[
 \|G_i\|_2^2=E/s_i,\qquad
 \langle F(s_i\cdot),G_i\rangle=E/s_i.                           \tag{4}
\]
As usual the inner product conjugates the second argument.

If \(j-i\ge H\), the product \(G(s_i x)\overline{G(s_j x)}\) has integral zero on each full period \(P=q2^{a_j'}\). To check it, substitute \(t=s_i x\), so that the two arguments are \(t,At/B\) with \(A=3^{j-i}, B=2^{a_j'-a_i'}\). The full period becomes \(qB3^i\) in the variable \(t\).
For \(p=3\), translating \(t\) by \(qB/p^H\) fixes the second factor and cycles the first through the shifts (3), since \(p^H\mid A\) and \(B\) is a unit modulo \(p^H\). For \(p=2\) the same translation fixes the first factor and cycles the second, since \(p^H\mid B\) and \(A\) is a unit modulo \(p^H\). Translation preserves the integral over that full period in both cases. The intersection of the two supporting intervals is one interval, so only a terminal incomplete period can contribute. Consequently
\[
                 |\langle G_i,G_j\rangle|\le 4\,3^L/V.             \tag{5}
\]

Average \(G_i\) over \(i=0,H,2H,\ldots\le L\), a set of size \(N> L/H\). Its squared norm is at most \(E/N+4\,3^L/V\). By (2), (4) and Cauchy–Schwarz, the real part of its pairing with \(F\) is at least \(E/2-C\sqrt{L D(X)E}\). The norm of \(F\) is bounded by \(\sqrt{3/2}\). Absorbing a quarter of \(E\) using the elementary product inequality gives
\[
               E\ll H/L+L D(X)+\sqrt{3^L/V}.
\]
For the limit choose \(H\ll L=o(\min(\sqrt{\log X},\log V))\) with \(L/H\to\infty\).

## Scope

This argument does not treat the single physical integer left at \(V=1\). Nor can its errors simply be summed over \(\asymp\log X\) digits. Every step works for finitely many exceptional edges. The visiting-5 mark described in PR219 has such an edge, positive limiting variance and the same estimate (1). Excluding actual additional components still requires the complete edge equation at the base, or a separate argument sensitive to that equation.

## Exact integer check

[Conductor.lean](Conductor.lean) proves (3) for arbitrary centered integer data and the two full-period grid cancellations behind (5). After changing variable to \(t\), one period of length \(qB\) has \(qB^2\) cells of length \(1/B\), on which the factors are constant with respective arguments \(\lfloor Bn/B^2\rfloor,\lfloor An/B^2\rfloor\). The test vector for a Boolean label has integer entries after clearing the common denominator. The proof uses the Euclidean algorithm on the periods of the correlation. Lean 4.36.0 with Std reports only `propext` and `Quot.sound` for `ternary_grid`, `binary_grid`, `centered_period` and `centered_zero`. The norm bounds, integrals and counted-merger input are written arguments.
