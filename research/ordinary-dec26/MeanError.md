# A fixed number of additive copies under a bound on fluctuations

**Explore · PROPOSED.** This is a dichotomy for long paths in bounded
spread. One branch gives a lower bound on the fluctuations of the
reciprocal correction. In the other, a fixed number of independent
copies of the folded states suffices to cover a macroscopic arithmetic
progression with uniformly comparable representation counts. Neither
branch has been excluded for Collatz.

The proof modifies the frequency iteration in
[PR #234, Coefficient §1][coefficient] and the separated moment argument
of [PR #236, Endpoint §3][endpoint]. We give details from scratch.
The hypothesis here is stronger than a bound on the total variation of
the errors. Centering them allows a gain by a factor **strictly greater
than two** in the logarithmic distance from the units, against a
factor two in the negative logarithm of the correlation.

## 1. Statement for rotations

Let \(b>1\) be fixed and let
\(\|h\alpha\|\ge c_0 h^{-B}\) for all positive integers h, with
\(c_0>0, B\ge 1\) and distance to the nearest integer denoted by
\(\|\cdot\|\). Suppose \(X\to\infty\), \(N\ge X^\eta\)
for fixed \(\eta>0\), and
\[
  u_i\in[0,1),\quad y_i=b^{u_i},\quad
  u_{i+1}=u_i+\alpha+(a+e_i)/X\pmod 1
               \qquad(0\le i<N-1).
\]
Assume \(|a|,|e_i|\le C\), where a may depend on X. The extra
hypothesis is that for fixed \(0<\sigma<1,\ \tau>0\)
\[
 \frac1N\sum_{0\le i<N-h}\left|\sum_{0\le j<h}e_{i+j}\right|
          \le C h^{1-\sigma}
            \qquad(1\le h\le X^\tau,\ h<N).                     \tag{1}
\]
All constants below can depend on the displayed fixed parameters. Let
\(\mathrm e(t)=\exp(2\pi\mathrm i t)\) and put
\[
 D(v)=\sup_{I\subset[0,1)}
     \left|\frac1N\sum_{i<N}\mathbf1_I(u_i)\mathrm e(v y_i)\right|,
\]
where I ranges over intervals. Then for some \(\beta>0\)
\[
              D(v)\ll |v|^{-\beta}+(|v|/X)^\beta
                    \qquad(1\le |v|\le X).                      \tag{2}
\]
In particular there is a fixed \(r_0<\infty\) such that for
every 1-separated set \(\Lambda\subset[-X,X]\) and complex
weights with \(N^{-1}\sum |f_i|^2\le1\),
\[
 \sum_{v\in\Lambda}
        \left|\frac1N\sum_{i<N}f_i\mathrm e(vy_i)\right|^{r_0}
                             \ll 1 .                               \tag{3}
\]
The right side is independent of X, N and the weights.

Suppose further that \(Y_i=Xy_i\) are integers. Take \(Y\)
uniformly by date, with repetitions allowed, and form
\(Z=\sum_{j=1}^r (Y^{(j)}-\widetilde Y^{(j)})\) using
\(2r\) independent samples. There are fixed positive integers
r,L and constants \(c,c'>0\) such that
\[
 \sup_{t\in\mathbb Z}\Pr(Z=t)\ll X^{-1},\qquad
 \boxed{\Pr(Z=t)\ge c'/X\quad
    (t\in L\mathbb Z,\ |t|\le cX).}                               \tag{4}
\]
The progression in (4) concerns exact integer sums without rounding
or thickening.

## 2. From a fixed power gap to cancellation

First the angles have interval discrepancy \(O(X^{-d_0})\) for
some \(0<d_0<1/2\). Indeed take a Dirichlet approximation
\(p/q\) in lowest terms with \(q\le M\) and
\(|q\alpha-p|\le1/M\), where
\(M=\lfloor X^{\min(\eta,1)/3}\rfloor\).
Then \(q\gg M^{1/B}\). Each q consecutive observations lie
within \(O(1/M+M/X)\) of the corresponding points of a translated
q-grid in circle distance. The incomplete group costs \(O(M/N)\).
By integrating by parts on I and estimating the integral by the
substitution \(y=b^u\), this gives
\[
                 D(v)\ll 1/|v|+|v|X^{-d_0}\quad(|v|\ge1).         \tag{5}
\]

Here is the shift estimate used twice below. Write
\(\alpha_X=\alpha+a/X\), take integers \(J,Q\ge2\) with
\(JQ\le\min(X^\tau,N/2)\), and suppose
\(Q^{B+1}=o(X)\) and \(J/Q=o(1)\). Choose
\(1\le s\le Q\) and a signed \(z\equiv s\alpha_X\pmod1\)
with \(|z|\le1/Q\) by Dirichlet. We have
\(|z|\gg Q^{-B}\) since \(|a|Q/X=o(Q^{-B})\).
Then
\[
 \begin{split}
 D(v)^2 \le {}& 1/J+
   2\max_{1\le l<J} D\big(v(b^{lz}-1)\big)\\
 &+O\left(\frac{JQ}{N}+\frac JQ+\frac{JQ}{X}+X^{-d_0}
                  +\frac{|v|}{X}(JQ)^{1-\sigma}\right).
 \end{split}                                                       \tag{6}
\]
To see this, extend the summands by zero and average their translates
by \(0,s,\ldots,(J-1)s\), then apply Cauchy over the resulting
interval of length at most \(N+JQ\). Off diagonal each correlation
is at lag \(ls\). Apart from boundary dates of relative size
\(O(JQ/N)\), the only cut and wrap issues come from angles within
\(O(J/Q+JQ/X)\) of the endpoints of I or of \([0,1)\). Apply
discrepancy there. Elsewhere replace \(y_{i+ls}\) by
\(b^{lz}y_i\). The mean phase error costs the last term of (6)
by (1). This proves the bound. All child frequencies satisfy
\[
    c_1 |v| Q^{-B}\le |v(b^{lz}-1)|\le C_1 |v| J/Q.                 \tag{7}
\]

For every fixed small \(\lambda>0\) there is \(d_1>0\) with
\[
          D(v)\ll X^{-d_1}
          \quad(X^{d_0/2}\le |v|\le X^{1-\lambda}).              \tag{8}
\]
In fact use \(Q=\lfloor X^\xi\rfloor\) and
\(J=\lfloor X^{\xi/4}\rfloor\) in (6), choosing \(\xi\)
sufficiently small in terms of \(\tau,\eta,B,\lambda,d_0\).
All errors, including the diagonal, save a fixed power of X.
By (7) the logarithm of the frequency magnitude drops by between
\((\xi/2)\log X\) and \(2B\xi\log X\). Stop just below
\(X^{d_0/2}\), still above \(X^{d_0/4}\). At the leaves use (5).
There are boundedly many square roots, proving (8).

## 3. Amplifying the gap

Write \(k=\log(X/|v|)\), with natural logs. Choose fixed
\(s_*>1\) and small \(t_*>0\) so that
\[
      s_*-t_*>1,\qquad (s_*+t_*)(1-\sigma)<1.
\]
For \(k\) above a sufficiently large fixed threshold and
\(k\le\lambda\log X\), take
\(Q=\lfloor\exp(s_* k)\rfloor\),
\(J=\lfloor\exp(t_* k)\rfloor\).
Take \(\lambda\) so small that
\((s_*+t_*)\lambda<\min(1,\eta,\tau)/2\),
\((B+1)s_*\lambda<1/2\) and
\((2+B s_*)\lambda<1/2\).
Here (6) only needs \(J/Q\) sufficiently small, which the lower
threshold ensures. By (6) and (7), for fixed \(A>2,\ d_2>0\)
we have
\[
 D(v)^2\le 2\max_l D(v_l)+O(e^{-d_2 k}),\qquad
    A k\le\log(X/|v_l|)\le(2+B s_*)k .                            \tag{9}
\]
Indeed any \(2<A<1+s_*-t_*\) works after increasing the threshold.

Choose \(0<\beta<\min(d_1,d_2/2,d_0/2,1)\). For gaps in
\([\lambda\log X,(\log X)/2]\), (8) gives
\(D(v)\le M e^{-\beta k}\) with a fixed large M. The same
bound propagates downwards by (9). Its right side is at most
\((2M+O(1))e^{-2\beta k}\le M^2 e^{-2\beta k}\) if the bound
holds on the children. Each path ends in the stated base range, so
this is an ordinary finite induction. Bounded gaps are covered by
enlarging M. For the remaining smaller frequencies use (8) and
then (5). This proves (2).

## 4. Separated moments and exact sums

For \(0<\zeta\le1\) choose \(R=C_2\zeta^{-2/\beta}\) and
\(W=X/R\) with \(C_2\) sufficiently large. If
\(R\le |v|\le W\), then \(D(v)\le\zeta^2/2\) by (2).
Inside an interval of length W take an R-separated list of frequencies
where the modulus in (3) is at least \(\zeta\). Orient the
corresponding unit vectors \((\mathrm e(v y_i))_i\) in normalized
Euclidean norm so their real inner products with
\((\overline f_i)_i\) are at least \(\zeta\). Distinct vectors
have inner products of modulus at most \(\zeta^2/2\). For m vectors
their sum has squared norm between \(m^2\zeta^2\) and
\(m+m(m-1)\zeta^2/2\), hence \(m\le2/\zeta^2\).
A maximal list covers the large values within distance R. Counting
1-separated points in those neighborhoods over \(O(R)\) intervals
gives at most \(O(\zeta^{-2-4/\beta})\) large values. This
argument also works when \(W<R\). Dyadic summation gives (3) for
any integer \(r_0>2+4/\beta\).

Let \(\phi(\theta)=\mathbb E\,\mathrm e(\theta Y)\). Integrate
(3) with unit weights over translated integer grids in \([-X,X]\),
and substitute \(v=X\theta\), to get
\[
                \int_{-1/2}^{1/2}|\phi(\theta)|^{r_0}\,d\theta
                        \le C_3/X.                                  \tag{10}
\]
By (2) and periodicity there are constants \(R_*>1\) and
\(0<\rho<1/2\) such that \(|\phi(\theta)|\le1/2\) if
\(R_*/X\le\|\theta\|\le\rho\). Fix
\(Q_*=\lceil1/\rho\rceil\), \(L=\operatorname{lcm}(1,\ldots,Q_*)\).
If \(|\phi(\theta)|>1-\epsilon\) for sufficiently small fixed
\(\epsilon>0\), then \(|\phi(q\theta)|>1/2\) for all
\(1\le q\le Q_*\). Indeed the mean squared distance of
\(\mathrm e(\theta Y)\) from a suitable unit complex number is
at most \(2\epsilon\), and taking qth powers increases this by at
most \(q^2\). By Dirichlet some \(1\le q\le Q_*\) has
\(\|q\theta\|\le\rho\), so \(\|q\theta\|<R_*/X\).
Thus for \(t\in L\mathbb Z\) with \(|t|\le X/(6R_*)\) we have
\(\cos(2\pi t\theta)\ge1/2\) throughout the near-unit set.

Fourier inversion expresses \(\Pr(Z=t)\) as the integral of
\(|\phi|^{2r}\cos(2\pi t\theta)\). For \(2r\ge r_0\) the upper
bound follows from (10). On the near-unit set and for t as above,
the contribution is \(\gg_b1/(rX)\) for all sufficiently large r.
Indeed \(|\phi|\ge1-1/(4r)\) when
\(|\theta|\le1/(8\pi b rX)\), using \(Y<bX\). Elsewhere
outside the near-unit set the absolute contribution is at most
\(C_3(1-\epsilon)^{2r-r_0}/X\) by (10). Taking r sufficiently
large proves (4).

## 5. Application to positive paths and the gap

For successive odd states \(2^{a_i}x_{i+1}=3x_i+1\) with
\(S\le x_i<2^d S\) for a fixed positive integer d, put
\(X=2^{d-1}S\) and let \(Y_i=2^{g_i}x_i\in[X,2X)\) be the
unique lift by a power of two. All \(g_i\ge0\). Here
\[
 b=2,\qquad \alpha=\log_2 3,\qquad
          a+e_i=X\log_2(1+1/(3x_i)).
\]
The Diophantine condition follows from the classical finite
irrationality measure for the quotient of two logarithms.
One can use the mean correction for a. Equivalently one can test
(1) with the centered quantities \(X/(3x_i\log 2)\), decreasing
\(\tau\) to at most one if needed. The error per date is
\(O_d(1/X)\). For \(N\ge X^\eta\), (4) therefore applies if
the centered errors obey (1). No hypothesis on the joint laws
of independent *steps* is made.

In particular if no fixed constants in (4) work along a sequence
of such paths, (1) cannot hold uniformly for any fixed
\(\sigma,\tau>0\) with \(\sigma<1\). For each such pair, along
a subsequence there are lags \(h\to\infty\), \(h\le X^\tau\)
for which the left side divided by \(h^{1-\sigma}\) is unbounded.
This is an alternative, not a proof that fluctuations must be large.
Even exact sums of many independent states need not themselves
be states on the same path. An escape need not contain stretches
of bounded spread of polynomial length in the floor.

[coefficient]: https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/waves/COEFFICIENT.md
[endpoint]: https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor/ENDPOINT.md
