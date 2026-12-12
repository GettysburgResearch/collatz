# A bound for the frequencies almost fixed by multiplication by three

**Proposed written theorem with the inputs below.** Use the shortcut
\(T(2x)=x,\ T(2x+1)=3x+2\). Let \(|f|\le1\) on the positive integers
with \(f(Tx)=f(x)\) above a fixed bound. Set
\[
 F(w)=f(\lfloor2^w\rfloor),\qquad F_n(v)=F(n+v)\quad(0\le v<1),
 \qquad\gamma=\log_2 3,\quad Rv=\{v+\gamma\}.
\]
Use the usual circle Fourier coefficients. For every fixed \(A\ge1\),
\[
 \boxed{\quad
 \limsup_{n\to\infty}
 \sum_{\substack{\ell\in\mathbb Z\setminus\{0\}\\
                  \|\ell\gamma\|_{\mathbb R/\mathbb Z}\le 1/(A\sqrt n)}}
                       |\widehat F_n(\ell)|^2\ \ll\ 1/A .
 \quad}                                                             \tag{1}
\]
The implied constant is independent of A. The assertion holds for real
n as well. Thus no positive fraction of the energy can hide at phases
of size \(o(1/\sqrt n)\), even across arbitrarily many widely separated
frequency bands. This addresses a different question from
[PR219, moving bands](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md),
which gives little energy in one band of small relative log width.
The theorem permits the genuine visit-to-five indicator used there.

The proof uses the short-range correlations of [ANGLES](ANGLES.md).
In outline, a band first becomes visible at the scale of its physical
wavelength. A stopped walk transports that band to all larger heights.
Correlations of the data at the first scale, against powers of the
rotation, are small on average beyond a short distance. The size of the
remaining correlations need not be estimated separately. We compare
two averages which give them almost the same relative weights, and pay
for their combined contribution by Parseval **on a single common octave**.

## 1. Frequency bands and the stopped walk

Fix a real smooth compactly supported \(\psi\) with integral zero and
\(|\widehat\psi|\gg1\) on \(1\le|\xi|\le2\), for instance a derivative
of a sufficiently narrow smooth nonnegative bump of integral one.
Use
\[
 B_m(w)=\int\psi(u)F(w+2^{-m}u)\,du,\qquad
 \Delta_m F_n(v)=\int\psi(u)F_n(\{v+2^{-m}u\})\,du .
\]
The latter equals \(B_m(n+v)\) except for \(O(2^{-m})\) of the circle
at the seam. On any octave \(n\ge2\),
\(\sum_{m\ge1}\|\Delta_m F_n\|_2^2\ll1\) by Parseval, smoothness and
the zero integral. Each term controls its annulus \(2^m\le|\ell|\le2^{m+1}\)
from below with a fixed positive multiplier.

For any fixed P, uniformly for \(w\ge m+2\) with m sufficiently large,
\[
     B_m(w)=\tfrac12B_m(w-1)+\tfrac12B_m(w+\gamma-1)
                                     +O_P((1+w-m)^{-P}).              \tag{2}
\]
Indeed in the physical variable the integral has a smooth weight of
total variation and supremum \(O(1/U)\) on an interval of length
\(O(U)\), \(U=2^{w-m}\). The even inputs give the first term by scaling.
For odd inputs write \(y=(3x+1)/2\), thus \(y=2\bmod3\).
Replacing the shift in the scaled weight costs \(O(1/U)\) in the
integral or sum, as does replacing a cell weight by its left endpoint.
Removing the trit condition with its density \(1/3\) gives the other
term. Here we use the uniform relative trit estimate on **translated**
intervals, as in
[PR223, block means (2)](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/analysis/BLOCK_VARIANCE_FLUX.md).
One explicit input is [PR225, local comparison (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md),
applied on each subinterval of length at least \(U^{1/2}\) before
partial summation. For shorter ones the trivial bound suffices.
The comparison date is at most \(\frac14\log_2 U+O(1)\), so the
current values of f are recovered from the endpoints even with its
finitely many exceptions.

Let \(\delta>0\) be as in ANGLES, put \(s=m+m^\delta\), and suppose
\(n\ge s+2\). Start the random walk in (2) at \(n+v\), and stop it
the first time its **absolute** log height is strictly less than s.
This choice of stopping level, the same for every v, will be important.
The expected number of visits to each unit strip before stopping is
bounded absolutely. From the first entrance a return t steps later
requires a displacement at least \(-1\), with exponentially small
probability by the strict negative drift. Stopping first at a bounded
date, summing (2) over the strips and taking the limit therefore gives
an error \(O_P(m^{-P})\) for every P, increasing the exponent in (2).
The walk is auxiliary. No individual orbit has been replaced by fresh bits.

## 2. The overshoot with its exact phase

Write \(D=n-s,\ a_0=1-\gamma/2,\ b_0=2-\gamma\).
Use a walk of **drops** with iid steps \(1,1-\gamma\), equally likely,
and define
\[
 h(z)=\Pr\{\text{every nonempty initial sum of drops is at least }1-z\},
                 \qquad 0\le z<1 .
\]
This is a bounded nondecreasing function. At stopping, for q occurrences
of the second step and total time t, necessarily
\[
 t=\lfloor D+v+\gamma q\rfloor+1,\quad
 z=\{D+v+\gamma q\},\quad \text{last height}=s-1+z .
\]
Given these t and q, the first-passage condition is precisely that
every nonempty partial sum in the **reversed** word of drops is at least
\(1-z\). This uses the strict stopping convention, including at equality.

Define
\[
 T_D=D/a_0,\qquad
 p_D(q)=\sqrt{2/(\pi T_D)}
          \exp\big(-(b_0 q-D)^2/(2T_D)\big),\qquad q\in\mathbb Z .
\]
These are unnormalized Gaussian weights of bounded total mass.
Uniformly in v, the stopping probabilities at q can be replaced by
\(p_D(q) h(\{D+v+\gamma q\})\), with an error at each q bounded by
numbers \(e_D(q)\) **independent of v** satisfying
\[
                  \sum_q e_D(q)\ll
             (1+D)^{-1/2}\log^C(2+D).                               \tag{3}
\]
Here and below absolute exponents C can increase.

To see this, outside \(|q-D/b_0|\le\sqrt D\log D\), both the Gaussian
and the binomial point bound at the specified t have summable
superpolynomial tails in D. For the binomial use
\(|2q-t|=|b_0q-D+O(1)|\), \(t\asymp D+q\) for \(q\ge0\), and zero
probability if the clocks are impossible. On the central range Stirling's
formula gives \(2^{-t}\binom tq=p_D(q)(1+O(D^{-1/2}\log^C D))\),
uniformly in the rounding and v. Retain the first \(J=\lceil C_0\log D\rceil\)
reversed letters. Their conditional law differs from fair letters in
total variation by \(O(J(\log D/\sqrt D+J/D))\), by exposing one at a
time without replacement. A failure of the reversed condition after J
has unconditional probability \(O(e^{-cJ})\) for independent bits.
For the specified endpoint we may pay this **absolute** error per q,
without dividing by its point probability. Choose \(C_0\) sufficiently
large and sum. This proves (3) for large D, and bounded \(D\ge2\)
requires only the trivial tail bound.

Set \(G_m(z)=h(z)B_m(s-1+z)\), \(P_D=\sum_q p_D(q)R^q\), with
\(R^q G(v)=G(\{v+q\gamma\})\). Translation by D on the circle is denoted
\(U_D\). Combining the preceding formulas,
\[
        \Delta_m F_n=U_D P_D G_m + E_{n,m},\quad
 \|E_{n,m}\|_2\ll_P m^{-P}
   +m^{-1/4+\delta/2}(1+D)^{-1/2}\log^C(2+D).                         \tag{4}
\]
Indeed (3) times the \(L^2\) norm of the untranslated band
\(B_m(s-1+\cdot)\) bounds the probability error by Minkowski, since
the dominating coefficients in (3) are independent of v. The norm
bound is ANGLES (1) with weight 1. The seam loss is exponentially small.
The factor \(m^{-1/4+\delta/2}\) lets us sum **squared** errors even
when the walk starts quite close to the stopping level.

For any fixed large cutoff \(m_0\),
\[
 \limsup_{n\to\infty}
 \sum_{\substack{m\ge m_0\\ n\ge s+2}}\|E_{n,m}\|_2^2
                                      \ll_P m_0^{1-2P}\quad(P\ge2).  \tag{5}
\]
Split at \(n/2\). Below it use \(D\gg n\), and above it sum the
logarithmic factors over D using the spacing of the s values.
The latter part is \(O(n^{-1/2+\delta}\log^{2C+1}(2+n))\).

## 3. Measuring the short correlations at a common height

Take \(r\le m<2r\) with r a large dyadic integer, and
\(N=4r,\ D_m=N-s\asymp r\). For \(\sqrt r/20\le H\le r^{3/4}\)
integral put \(A_H=H^{-1}\sum_{j=0}^{H-1}R^j\). We claim
\[
 \sum_{r\le m<2r}\|A_HG_m\|_2^2
                              \ll \sqrt r/H+r^{-c}                   \tag{6}
\]
for an absolute \(c>0\). Constants can accommodate any fixed
multiplicative change in those endpoints.

For fixed m use \(c_k=\langle G_m,R^kG_m\rangle\) as in ANGLES.
The quadratic form for the left norm has coefficients
\(a_k=H^{-1}(1-|k|/H)_+\) on these correlations.
The form for \(\|P_{D_m}G_m\|_2^2\) has coefficients
\(p_k^*=\sum_q p_{D_m}(q)p_{D_m}(q+k)\).
Elementary Gaussian comparison gives
\[
 p_0^*\asymp r^{-1/2},\quad p_k^*\ll r^{-1/2}e^{-c'k^2/r},\quad
       |p_k^*-p_0^*|\ll |k|/r .
\]
For example the last bound follows by taking the supremum of the
derivative of the Gaussian and summing its original values.

Let \(M=\lceil m^{1/8}\rceil\). For \(|k|\le M\) we have
\[
 \sum_{|k|\le M}|a_k-(a_0^{\rm av}/p_0^*)p_k^*|\,|c_k|
        \ll M^2 r^{-1}m^{-1/2+\delta}\ll r^{-1-c},
 \qquad a_0^{\rm av}=1/H .
\]
This uses only the first estimate in ANGLES. The drift constant \(a_0\)
in §2 and \(a_0^{\rm av}\) are distinct.
For \(M<|k|\le r^{3/4}\), use the second estimate there in dyadic
blocks of length comparable to K. Up to \(K\le\sqrt m\) each block
costs \(O(r^{-1-\eta})\) for either form, since the coefficients
are \(O(1/\sqrt r)\). Above \(\sqrt m\) the block **mean** is already
\(O(r^{-1-\eta})\), and the coefficients sum with the same bound
after weighting by the corresponding block maxima times lengths:
\(\sum_{K\le H}K/H\ll1\) over dyadic K, and
\(\sum_{K\ge\sqrt m} K e^{-c'K^2/r}/\sqrt r\ll1\).
The Gaussian tail beyond \(r^{3/4}\) is negligible. Negative k use
conjugation. Thus, decreasing c to absorb logarithms,
\[
 \|A_HG_m\|_2^2
      =\frac{1}{H p_0^*}\|P_{D_m}G_m\|_2^2+O(r^{-1-c}).              \tag{7}
\]
This comparison retains the **signed** contribution of all the short
correlations. Bounding each one by the norm would lose a growing factor.

By (4) at **one and the same** \(N=4r\), the sum of the reference
squared norms is bounded by twice the Parseval bound of §1 plus twice
the sum of squared errors, hence by an absolute constant. This proves (6).

## 4. Summing all annuli

For (1) put \(W=A\sqrt n\). At each dyadic block of m use
\[
             H=\left\lfloor\min(W/8,r^{3/4})\right\rfloor .
\]
On \(\|\ell\gamma\|\le1/W\) the multiplier of \(A_H\) has modulus
bounded below by an absolute constant, since the summands span less
than a quarter circle. For \(n\ge s+2\) the multiplier of \(P_{n-s}\)
is absolutely bounded by its coefficient sum. Apply (4) on the band of
each m, commuting the multipliers with translations. By (6) the total
on the tested frequencies in a block, apart from the squared errors,
is \(O(\sqrt r/W+r^{-1/4}+r^{-c})\), even for a partial block.
Sum over dyadic \(r\ge m_0\) through n, with \(m_0\) dyadic.
The first terms sum to \(O(1/A)\). The remaining terms tend to zero
as \(m_0\to\infty\), as does (5).

The top annuli with \(s+2>n\) lie above \(2^{n-O(n^\delta)}\).
They have total energy \(o(1)\). Indeed average the profile over an
angular interval of width \(2^{-n+3n^\delta}\). Outside the seam, each
such physical window lies in a block of width \(2^{O(n^\delta)}\).
Exactly as in ANGLES §3, all the labels in the window agree except on
\(O(n^{\delta-1/2})\) of the circle. For example use overlapping blocks
of this width with starts on a power-of-two grid, take the initial grid
digits off and apply the mixed-family bound on a fixed fractional
binary horizon. Thus the averaged profile differs by \(o(1)\) in
\(L^2\). Its averaging multiplier tends uniformly to zero on these
annuli, proving the assertion. At fixed \(m_0\) all nonzero
\(|\ell|<2^{m_0}\) eventually leave the test by irrationality.
This finishes (1).

## Consequences

If \(f\) has ordinary mean d, then in \(L^2\) on the circle,
\[
 \lim_{B\to\infty}\limsup_{n\to\infty}
     \left\|\frac{1}{\lfloor B\sqrt n\rfloor}
      \sum_{0\le j<\lfloor B\sqrt n\rfloor}R^j F_n-d\right\|_2=0 .
\]
Indeed the constant Fourier coefficient tends to d by partial
summation, the frequencies within \(1/(\sqrt B\sqrt n)\) cost
\(O(1/\sqrt B)\) in squared norm by (1), and on the others the
geometric mean multiplier is \(O(B^{-1/2})\).
The same statement holds with a discretized Gaussian of standard
deviation \(B\sqrt n\) in place of the uniform kernel, by the same
argument using the total variation of its coefficients. Translations
of the averaging kernel in grade are harmless.

In particular for a binary f with \(0<d<1\), its rotation disagreement
is \(\gg_d1/\sqrt n\) on **every** sufficiently large octave. Otherwise
the triangle inequality over \(B\sqrt n\) rotations would keep the
average too close to the original profile for some arbitrarily large n
at a sufficiently large fixed B. More explicitly the distance to d in
\(L^1\) tends to \(2d(1-d)\), whereas the averaged distance can be
made less than \(d(1-d)\). By
[PR229, Pointwise63Boundary (4)](https://github.com/GettysburgResearch/collatz/blob/4f444880aa53850e13c88142e48fc6cda227aebd/research/pursuit-20261211/pointwise/Pointwise63Boundary.md)
the fraction of adjacent disagreements on \([2^n,2^{n+1})\) at
integer n is also \(\gg_d1/\sqrt n\), with an endpoint error that is
exponentially small. The cited rotation comparison only uses the mark
identities at heights comparable to the current octave, so a fixed
low cutoff does not affect it. Its matching upper bound is counted fusion.
This strengthens the subsequence result there and the necessary
weighted divergence in [ROTATION](../noether/ROTATION.md).
It is consistent with either answer to the Collatz problem. In
particular the proof uses no exact invariance at low heights.
