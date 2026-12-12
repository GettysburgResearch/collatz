# Where the angular energy goes

**Proposed written theorem.** Use \(\gamma=\log_2 3\),
\(a_0=1-\gamma/2\) and the shortcut \(T(2x)=x,\ T(2x+1)=3x+2\).
Let \(|f|\le1\) with \(f(Tx)=f(x)\) above a fixed height, and assume
that f and \(|f|^2\) have natural means p and q. Write
\(V=q-|p|^2\), \(F_n(v)=f(\lfloor2^{n+v}\rfloor)\) for \(0\le v<1\),
and \(Rv=\{v+\gamma\}\). For an integer \(\ell\ne0\) set
\[
        x_\ell=\frac{\log_2|\ell|}{n},\qquad
        z_\ell=\sqrt n\,(\ell\gamma-\operatorname{nint}(\ell\gamma)).
\]
Here n can tend to infinity through real values. The following finite
measures converge weakly:
\[
 \boxed{\quad
    \sum_{\ell\ne0}|\widehat F_n(\ell)|^2\delta_{(x_\ell,z_\ell)}
          \ \Rightarrow\ V\,{\cal L}(X,Z),
       \qquad
    X\sim\frac{\mathbf1_{0<x<1}\,dx}{\pi\sqrt{x(1-x)}},\quad
    Z\mid X=x\sim N\!\left(0,\frac{a_0^3}{2\pi^2(1-x)}\right).
       \quad}                                                        \tag{1}
\]
Thus the fraction of the log frequency scale has the arcsine law.
The phase law conditional on it is Gaussian. The marginal in phase
alone is not Gaussian. In particular, for any integers \(k_n\)
with \(k_n/\sqrt n\to t\),
\[
 \int_0^1 (F_n(v)-p)\overline{(F_n(R^{k_n}v)-p)}\,dv
             \longrightarrow V\,\operatorname{erfc}(a_0^{3/2}|t|).      \tag{2}
\]
For binary marks the limiting disagreement probability is twice V
times \(1-\operatorname{erfc}(a_0^{3/2}|t|)\).

The result concerns actual labels on the ordinary integers. It does
not require them to have been decided by an early observation time.
For instance the label of visiting 5 has one exceptional edge and
positive variance. This differs from sampling the centered grade
paths through their binary horizon, as in
[PR220, multiplicative windows](https://github.com/GettysburgResearch/collatz/blob/330dc8f7f1f7e970ad52b2835bf151cc71e44030/research/astra-critical-rigidity-20261128/literature/MULTIPLICATIVE_WINDOW_LAWS.md).
We use [SPECTRUM](SPECTRUM.md), [ANGLES](ANGLES.md) and their
cited inputs, including counted synchronization. No further path
limit theorem is needed.

## 1. Continuous resolution of the frequency scale

Take the real function \(\psi\) of SPECTRUM §1 and set
\[
        C_\psi=\int_{\mathbb R}|\widehat\psi(2^{-v})|^2\,dv.
\]
This is positive and finite by smoothness and the zero integral.
At each integer m and \(0\le u\le1\) use the kernel
\(\psi_u(v)=2^u\psi(2^u v)\) in \(\Delta_m\) of SPECTRUM.
Write the result as \(B_{m,u,n}\), with circle multiplier
\(\widehat\psi(-2^{-m-u}\ell)\). All bounds there and in ANGLES are
uniform for this compact family, since support and the finitely many
smooth norms used are bounded uniformly. In particular the lower
annulus bound on the original \(\psi\) is not required for any of
the resulting upper estimates.

For any bounded uniformly continuous \(\Phi\) on the line,
\[
 \begin{split}
 &\sum_{\ell\ne0}\Phi(x_\ell)|\widehat F_n(\ell)|^2
                           \exp(-2\pi i k\ell\gamma)\\
 &\quad=\frac1{C_\psi}
 \sum_{m\in\mathbb Z}\Phi(m/n)\int_0^1
      \langle B_{m,u,n},R^k B_{m,u,n}\rangle\,du+o(1),                 \tag{3}
 \end{split}
\]
uniformly in integer k, with the inner product linear in its first
entry. Indeed the total squared multiplier for each nonzero frequency
after summing m and integrating u is exactly \(C_\psi\). Its mass
outside \(|m-\log_2|\ell||\le J\) tends uniformly to zero with J.
Use Parseval and the modulus of continuity on the remaining terms.

## 2. A nonnegative sequence of band weights

Fix \(0<\epsilon<1/4\). For \(\epsilon n\le m\le(1-\epsilon)n\),
let \(D=n-s,\ s=m+m^\delta\), and let \(G_{m,u}\) be \(G_m\) of
SPECTRUM (4) with kernel \(\psi_u\). In this range \(D\asymp_\epsilon m\).
Use also a reference \(D'=4r-s\) on each dyadic block \(r\le m<2r\).
Define, for all large m,
\[
 W_m=\frac{\sqrt{D'}}{C_\psi}\int_0^1
                           \|P_{D'}G_{m,u}\|_2^2\,du .
\]
Put \(W_m=0\) at the finitely many smaller positive m. These numbers
are independent of n and nonnegative. As in SPECTRUM §3 we have
\(\sum_{r\le m<2r} W_m\ll\sqrt r\): use the common height \(4r\)
in (4) there and sum squares. Consequently
\[
                         \sum_{1\le m\le y} W_m\ll\sqrt y .           \tag{4}
\]

We claim that, uniformly in integers \(|k|\le C\sqrt n\),
\[
 \frac1{C_\psi}\int_0^1\langle B_{m,u,n},R^k B_{m,u,n}\rangle\,du
       =\frac{W_m}{\sqrt{n-m}}\exp\!\left(-\frac{a_0^3k^2}{n-m}\right)
                                                   +e_{n,m}(k),
 \qquad
 \sum_{\epsilon n\le m\le(1-\epsilon)n}|e_{n,m}(k)|=o(1).              \tag{5}
\]
First replace each B by \(U_D P_D G_{m,u}\) using SPECTRUM (4).
The errors in the inner products have total \(o(1)\) by Cauchy–Schwarz:
the sum of squared norm errors on this range is \(o(1)\) and the sum
of squared original norms is bounded. The translations commute.

Put \(p^*_{D,j}=\sum_l p_D(l)p_D(l+j)\), so the resulting expression
before integration over u uses coefficients \(p^*_{D,j-k}\) on
\(c_j=\langle G_{m,u},R^jG_{m,u}\rangle\).
From the Gaussian formula in SPECTRUM §2,
\[
 p^*_{D,j}=\frac{C_*}{\sqrt D}\exp(-a_0^3j^2/D)
                          (1+O(D^{-1/2})),\qquad C_*>0 .             \tag{6}
\]
Indeed the exponent in a single weight is
\(-2a_0^3(l-D/(2a_0))^2/D\). Multiply two such Gaussians, complete
the square, and bound the remaining sum by its integral with absolute
error at most the total variation, uniform in the center.

Compare \(p^*_{D,j-k}\) to \(p^*_{D',j}\) times \(p^*_{D,k}/p^*_{D',0}\).
The ratio is bounded in the given middle range. On \(|j|\le m^{1/8}\)
the difference is \(O_\epsilon(|j|/m)\) by the derivative estimate
of SPECTRUM §3. Multiplying by \(|c_j|\ll m^{-1/2+\delta}\)
and summing gives \(O_\epsilon(m^{-1-c})\) for some \(c>0\).
For the other j, the same dyadic calculation as in (7) of SPECTRUM
gives \(O_{\epsilon,C}(m^{-1-c})\), since the shifted envelope is
still \(O_{\epsilon,C}(m^{-1/2}e^{-c_\epsilon j^2/m})\).
All sums are uniform in u. Use (6) for the ratio and (4) for summability
of the relative error. Replacing D by \(n-m\) costs \(o(1)\) in total,
since the relative change of the Gaussian kernel here is
\(O_{\epsilon,C}(m^{\delta-1})\). This proves (5).

## 3. There is no hidden endpoint mass

For the upper end, the total Fourier energy at
\(|\ell|\ge 2^{(1-\epsilon)n}\) is \(O(\sqrt\epsilon)+o(1)\)
for small fixed \(\epsilon>0\). Indeed average \(F_n\) over shifts
of angular size \(2^{-n+2\epsilon n}\). The multiplier of this average
is uniformly small on the indicated frequencies. For the squared
cost of replacing the profile by its average, Jensen and \(|f|\le1\)
reduce matters to the mean absolute change at each integer shift
of size \(O(2^{2\epsilon n})\), averaged over these shifts. More
explicitly the induced probability of any individual shift for a
given physical x is \(O(2^{-2\epsilon n})\) by the Jacobian.
The seam costs exponentially little. For each fixed integer shift h,
the counted-fusion bound
\(O(\sqrt{(1+\log(2+h))/n})\) on the octave suffices. This is
[PR219, (3)](https://github.com/GettysburgResearch/collatz/blob/b1f2276c45218b0a05a6c4c0e413fec1e4e4dd46/research/astra-wild-nine-hour-20261128/dynamics/MOVING_BAND_ENERGY.md).
Only this single additive pair bound is needed here.

For the lower end we prove
\[
 \limsup_{n\to\infty}\sum_{0<|\ell|\le 2^{\epsilon n}}
                             |\widehat F_n(\ell)|^2\ll\sqrt\epsilon .   \tag{7}
\]
It suffices to count the squared band norms through \(m\le2\epsilon n\)
in (3), since the omitted multiplier tail on the indicated frequencies
is negligible. A fixed upper cutoff in m and all lower m have vanishing
total as n grows. Indeed the means imply weak convergence of \(F_n\)
to p against fixed continuous tests by partial summation, and the
multipliers at fixed and lower m together tend uniformly to zero at
large frequencies, vanishing also at frequency zero.

For the remaining annuli use (4)–(5) of SPECTRUM. In a block
\(r\le m<2r,\ m\le2\epsilon n\), put \(H=\lfloor\min(\sqrt n,r^{3/4})\rfloor\).
For all real \(\omega\), writing \(\theta=\|\omega\|\),
\[
 \left|\sum_q p_D(q)e^{2\pi i q\omega}\right|^2
   \ll \min(1,(H\theta)^{-2})
   \ll \frac1H\sum_{H/2\le h\le H}
                \left|\frac1h\sum_{j<h,\ j\ge0}e^{2\pi i j\omega}\right|^2 .
\]
At zero use the continuous convention. The first bound uses
\(D\gg n\), total mass and total variation. For the second, at
\(H\theta\le1/4\) use the short arc. Above a sufficiently large
absolute constant sum \(\sin^2(\pi h\theta)\) by the geometric
formula, giving \(\gg H\). On the intervening compact range use
the uniformly positive integrals of \(\sin^2(\pi t H\theta)\) for
\(1/2\le t\le1\) and uniform Riemann approximation for large H.
Apply Parseval and SPECTRUM (6) at each such h. The block sum is
\(O(\sqrt{r/n}+r^{-1/4}+r^{-c})\), plus its squared approximation
errors. Sum from a fixed large cutoff up to \(2\epsilon n\) and then
take the cutoff to infinity, proving (7).

The rapid tails of the squared multipliers in (3) now show that the
contribution from \(m\notin[\epsilon n,(1-\epsilon)n]\) has limsup
\(O(\sqrt\epsilon)\) in absolute value for bounded tests of norm one.
This follows by enlarging the endpoint zones by a factor two in their
log widths and using the same bound on the inner products by the
squared norms.

## 4. Inverting the square-root kernel

For large real R form the locally finite measures
\[
                       \mu_R=R^{-1/2}\sum_{m\ge1}W_m\delta_{m/R}.
\]
Here R denotes a scale instead of the rotation. By (4) their masses
on \([0,x]\) are \(O(\sqrt x)\) uniformly. Pass along any vaguely
convergent subsequence on \([0,\infty)\), of limit \(\mu\), which
therefore has no atom at zero.

For **every fixed** \(y>0\), take \(n=yR,\ k=0\) in (3) and (5).
The variance of the profile tends to V by partial summation. Insert
continuous cutoffs supported strictly inside \(0<x<y\), tending
monotonically to one there, equal to one away from progressively
shorter endpoint zones. By the preceding endpoint bounds and vague
convergence,
\[
                     V=\int_{[0,y)} (y-x)^{-1/2}\,d\mu(x).           \tag{8}
\]
The same subsequence works for all fixed y, since all the interior
test functions are continuous with compact support. Multiply (8)
by \((z-y)^{-1/2}\) and integrate for \(0<y<z\). Tonelli and the
beta integral give
\[
                   2 V\sqrt z=\pi\mu([0,z)) \qquad (z>0).
\]
Thus every limit is \(V\,dx/(\pi\sqrt x)\) and the entire family
converges vaguely to that measure. Positivity in the definition of
\(W_m\) makes this inversion possible.

## 5. The joint limit

For \(k_n/\sqrt n\to t\), (3)–(5), the measure just determined, and
the endpoint bounds give
\[
 \lim_{n\to\infty}\sum_{\ell\ne0}
     \Phi(x_\ell)|\widehat F_n(\ell)|^2 e^{-2\pi i k_n\ell\gamma}
 =\frac V\pi\int_0^1
       \frac{\Phi(x)e^{-a_0^3t^2/(1-x)}}{\sqrt{x(1-x)}}\,dx .           \tag{9}
\]
The scaled phases are tight in the limit. In fact
\(\|F_n\circ R-F_n\|_2^2\ll n^{-1/2}\), and more generally
\(\|F_n\circ R^k-F_n\|_2^2\ll k/\sqrt n\) for \(k\ge1\).
For the first bound in \(L^1\), if \(x=2^{n+v}\) compare x and
\((3/2)x\) to \(2j+1,3j+2\), \(j=\lfloor x/2\rfloor\); when
the rotation gives \((3/4)x\), compare instead to \(4j+2,3j+2\),
\(j=\lfloor x/4\rfloor\). These integer pairs have equal labels
at high x and the bounded displacements cost \(O(n^{-1/2})\)
by additive fusion. The bound in \(L^1\) telescopes, and boundedness
gives the stated squared estimate. Average it for
\(1\le k\le\lfloor 2\sqrt n/B\rfloor\); on \(|z_\ell|\ge B\)
the geometric sum bound gives a lower bound by a positive constant
on the averaged squared multiplier of \(R^k-1\) for large n. Thus the
limsup energy there is \(O(1/B)\). In (9) one can consequently replace
\(k_n/\sqrt n\) by t in the exponent with the centered phase.
Using the exponential functions for \(\Phi\) proves (1) by the
characteristic function theorem, including the trivial case \(V=0\).

Finally with \(\Phi=1\), substituting \(x=u^2/(1+u^2)\) gives
\[
     \frac2\pi\int_0^\infty
                    \frac{e^{-s^2(1+u^2)}}{1+u^2}\,du
          =\operatorname{erfc}(s),\qquad s=a_0^{3/2}|t| .
\]
Differentiate at \(s>0\) and use the value at zero. This proves (2).

A second form of the law concerns local averages. Average \(F_n\)
on a moving angular interval of length \(2^{-(1-\beta)n}\), where
\(0<\beta<1\). Its squared distance from p in \(L^2\) converges to
\[
                        \frac{2V}{\pi}\arcsin\sqrt{1-\beta}.
\]
Indeed the multiplier tends to one below log frequency \(1-\beta\)
with any fixed margin, and to zero above. The limiting frequency
law has no atom at that point. Thus even exponentially many physical
neighbors of order \(2^{\beta n}\) can retain a definite fraction
of the variance of the mark. There is no conclusion about a
particular starting integer or a prescribed short interval.
