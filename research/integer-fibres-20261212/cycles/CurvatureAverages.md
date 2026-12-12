# Correction averages on neighboring ranks

**Proposed written result.** Use the odd Collatz map
\(2^{a_i}x_{i+1}=3x_i+1\), with all \(x_i\) positive odd integers
and \(a_i\ge1\). Suppose a primitive cycle has \(p\) distinct odd states,
minimum \(s\), and every state is less than \(4s\). Write
\(A=\sum a_i\) and enumerate the odd states by increasing value of their
unique dyadic lifts \(Y_r\in[2s,4s)\), with ranks taken modulo \(p\).
Let \(x(r)\) be the actual odd state at rank \(r\).
For \(1\le q\le p\) define
\[
 F_q(r)=\frac1q\sum_{t=0}^{q-1}\frac{2s}{x(r+tA)} .
\]
Thus this is an average over consecutive odd departures starting at rank
\(r\). When \(p\ge2\), the rank lift is strictly convex as specified
below, and \(s\le p^3\), the following bounds hold with absolute constants.
For any integer shift \(j\ge1\),
\[
\begin{split}
\max_r|F_q(r+j)-F_q(r)|&\ll p/s+
 j\left((s/p)^{1/4}/\sqrt q+1/\sqrt p\right),\\
\frac1p\sum_r|F_q(r+j)-F_q(r)|&\ll p/s+
 j\left(\sqrt{s/q}/p+1/\sqrt p\right).
\end{split}                                                     \tag{1}
\]
The conclusions hold with \(2s/x\) replaced by
\(6s\log(1+1/(3x))\), using natural logarithms. In particular, in the
range \(s=o(p^3)\), any windows of length \(q\gg1\) with
\(q/\sqrt{s/p}\to\infty\) have asymptotically equal normalized corrections
from **every pair of neighboring ranks**. The two launches may be far
apart in chronological order. The mean conclusion only requires
\(qp^2/s\to\infty\).

The input is the rank rotation and strict curvature of
[PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
That packet gives a finite criterion for the curvature and a
source-qualified proof for sufficiently large minima. The argument below
uses its finite conclusion explicitly. The use of positive curvature to
bound a Fourier coefficient of the normalized labels also has a precedent
in the section on Fourier consequences in [Short rank midpoints](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-diagonal-20261127/arithmetic/SHORT_RANK_MIDPOINTS.md).
Here we bound temporal averages of the actual corrections.

## Moving the curvature along the true clock

Put \(c_r=Y_r/x(r)\in\{1,2\}\) for \(0\le r<p\). Extend \(Y,c\) to
all ranks by doubling at each increase of \(p\). The rank rotation gives
\(Y_{r+A}=3Y_r+c_r\), with \(\gcd(A,p)=1\).
Assume \(Y_{r+2}-2Y_{r+1}+Y_r\ge1\) on the fundamental ranks.
For \(D_r=Y_{r+1}-Y_r\), this implies \(2D_0=D_p\ge D_0+p\).
Summing \(D_r\ge p+r\) gives \(4s\ge3p^2-p\), hence \(s\ge p\).

Use the periodic arrays \(z_r=\xi^{-r}Y_r, u_r=\xi^{-r}c_r\),
where \(\xi=2^{1/p}\). Write \(E\) for unit forward shift in rank,
\(\rho=\xi^A\), \(\lambda=\rho-3\), and put
\(h=(\xi E-1)^2z\), \(d=(\xi E-1)^2u\). Then
\[
 u=(\rho E^A-3)z,\qquad d=(\rho E^A-3)h .
\]
Here \(s\le z\le4s\), \(1/2\le u\le2\), and \(0<h\le8s\)
by strict curvature and increase of the lift. With bars denoting cycle
means, \(0<\lambda=\bar u/\bar z\le2/s\), \(3<\rho\le4\),
and
\[
 \bar h=(\xi-1)^2\bar z\le4s/p^2,
\]
where \(\xi-1\le1/p\) follows from convexity of the exponential.

Since \(|d|\le2(1+\xi)^2\le18\), the increment
\(h_{r+A}-h_r=(d_r-\lambda h_r)/\rho\) has magnitude below 12.
For \(n=\lceil\sqrt{s/p}\rceil\le p\), summing over the first
\(n\) distinct ranks of a trajectory and using positivity yields
\[
 h_r\le p\bar h/n+12n\le28\sqrt{s/p}.
\]
For \(f_q=q^{-1}\sum_{t<q} E^{tA}u\), exact telescoping gives
\[
 q(\xi E-1)^2f_q=\rho(E^{qA}h-h)+\lambda\sum_{t<q} E^{tA}h .
\]
In either the maximum norm or the normalized first moment norm this
is at most \((2\rho+q\lambda)\|h\|\le10\|h\|\).
Replacing \(\xi E-1\) by \(E-1\) in the square adds at most \(10/p\)
to the bound after division by \(q\), since \(\|f_q\|_\infty\le2\).
Consequently \(\|(E-1)^2 f_q\|\le B=10\|h\|/q+10/p\).

For any \(k\ge1\), averaging \(k\) successive first differences and
bounding each change by the second differences gives
\[
 \|(E-1) f_q\|\le 4/k+(k-1)B/2 .
\]
Choosing \(k=\lceil B^{-1/2}\rceil\) and adding \(j\) translated
bounds proves the desired two estimates for \(f_q\).
Finally \(|z_{r+A}-z_r|\le(2+8)/3\), so every \(z_r\)
differs from \(z_0=2s\) by at most \(4p\). As \(u_r=z_r/x(r)\),
the replacement by \(F_q\) costs \(O(p/s)\) uniformly in all indices.
The logarithmic replacement costs a further \(O(1/s)\) by the quadratic
Taylor estimate. This completes (1).

**Open.** A lower bound on variation between neighboring ranks is
missing. The estimates permit averages that are nearly constant and do
not exclude a cycle. No conclusion is drawn for excursions outside the
specified fourfold window.

## Lean scope

[CurvatureAverages.lean](CurvatureAverages.lean) proves the finite
uniform estimate before choosing \(k\). Take \(u(i,t)=u_{r+i+tA}\)
and \(h(i,t)=h_{r+i+tA}\). Then `CycleCurvature.uniform` controls
the difference of **sums** at neighboring ranks after multiplying by
\(k\). Divide by \(kq\) and use
\(2(\xi-1)(\xi+3)\le10/p\). The rank reduction, curvature bound,
mean version, change of weights and asymptotic estimates are written.
The Lean file uses Mathlib. The command
`lean -DwarningAsError=true CurvatureAverages.lean` passed on Lean
4.36.0. The printed results list only `propext`, `Classical.choice`
and `Quot.sound`.
