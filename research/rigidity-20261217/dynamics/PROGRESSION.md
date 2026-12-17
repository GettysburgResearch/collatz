# A second boundary for samples with periodic counts

**PROPOSED written theorem.** Let \(x_t\) be any positive escape under \(T_c\) of [Triple](TRIPLE.md). Fix integers \(a\ge1\), \(j\ge0\), and a nonzero rational r. Put
\[
    y_n=x_{an+j},\qquad w_n=q_{a(n+1)+j}-q_{an+j},\qquad
    G(z)=\sum_{n\ge0}y_n^r z^n,
\]
where \(q_t\) is the cumulative number of odd departures. Then there is a natural boundary in one of two precise forms.

1. If the counts \(w_n\) are not eventually periodic, the circle of convergence itself is a natural boundary, by [Radii §6](RADII.md).
2. If they are eventually periodic of period p, let K be their sum over a late period and
   \[
                \rho=3^K/2^{ap},\qquad S=\rho^{1/p}.
   \]
   Then \(S>1\). There is a rational function with poles on \(|z|=S^{-r}\) whose subtraction from G leaves a function with a **strong natural boundary** on \(|z|=S^{1-r}\). In particular for the heights \(r=1\), even in this case the unit circle is a natural boundary for meromorphic continuation. Assertion 2 applies also to any nonzero complex r, replacing r by its real part in the two radii.

A strong natural boundary at radius R means that on every nonempty open arc I the supremum over \(0<t<1\) of the integrals of the absolute value at \(Rt e^{i\theta}\), \(e^{i\theta}\in I\), is infinite. We do not assert periodic counts actually occur on an escape.

## Proof of assertion 2

For all sufficiently large n the recurrence over \(ap\) steps is
\[
                        y_{n+p}=\rho y_n+C_n ,
\]
where \(C_n\) lies in a fixed finite set of nonnegative rationals by [Packing (2)](PACKING.md). The number \(\rho\) cannot be one, and \(\rho<1\) would keep every residue class bounded, proving \(S>1\).

The sequence \(C_n\) cannot be eventually periodic. Indeed the count and additive constant of an \(ap\)-step word determine its required input residue modulo \(2^{ap}\), since \(2^{ap}y_{n+p}=3^K y_n+2^{ap}C_n\). This determines the whole parity word by the shortcut recurrence. Periodicity of the constants would therefore give eventual periodicity of the actual parities by taking the initial a bits each time. That is impossible by [Radii §6](RADII.md).

Define
\[
                   E_n=\sum_{k\ge0}\rho^{-1-k} C_{n+kp}
\]
for all large n. It is bounded and satisfies \(E_{n+p}=\rho E_n-C_n\). Consequently \(y_n+E_n=\eta_n S^n\) on the tail, with \(\eta_n>0\) periodic of period p. Extend \(\eta\) periodically to the origin. Subtract
\[
                 L(z)=\frac{\sum_{0\le n<p}\eta_n^r(S^r z)^n}
                                   {1-(S^r z)^p} .
\]
This has at least one pole on the stated inner circle. Use \(S^r=\exp(r\ln S)\) and similarly for the other positive bases. For the coefficients of \(B(z)=(G-L)(S^{1-r}z)\), Taylor expansion gives
\[
         b_n=-r\eta_n^{r-1} E_n+O(S^{-n}),\qquad
         b_{n+p}-\rho b_n=r\eta_n^{r-1} C_n+O(S^{-n}).
\]
The sequence \(r\eta_n^{r-1} C_n\) takes finitely many values and cannot be eventually periodic, since multiplying by a nowhere-zero periodic sequence preserves eventual periodicity in both directions. Its power series has a strong natural boundary on \(|z|=1\) by the finite-alphabet theorem in [Breuer and Simon, Theorem 5.1](https://web.ma.utexas.edu/mp_arc/c/10/10-29.pdf). The exponentially small errors and finitely many initial terms add a function holomorphic beyond that circle. If B had bounded radial integrals of the absolute value on any arc, so would the series of \(b_{n+p}-\rho b_n\) by the shift formula. This contradiction proves the assertion.

Consequently a progression of the actual heights with a meromorphic extension to a neighborhood of the closed unit disk cannot come from an escape, whether or not its counts have a limit law.
