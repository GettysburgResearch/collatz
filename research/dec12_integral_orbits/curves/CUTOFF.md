# How much of a curved launch is hidden by an exact Collatz endpoint?

**Proposed written theorem.** For a random integer on a large
interval, give away the exact state after r steps, the odd count
and the high part of the original integer. How many initial parity
bits of a second, curved function of the same integer can still
be fair independent bits? There is a Gaussian transition. The same
transition applies to the last digits of the scaled real correction,
even with an arbitrary value assigned to every future.

We use only finite Fourier estimates and the ordinary binomial limit.
The starting point is the high-digit second moment of
[PR 233, PHASE §2](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/PHASE.md).
We keep the **squared** Fourier coefficients through the sum over
frequencies. This lets the number of observed words approach the
number of possible inputs per endpoint on the exponential scale.
Compare [MIXED](MIXED.md), which gives a result about two **late**
states. Here we read the entire **initial** word on the second path.

[Cutoff.lean](Cutoff.lean) proves a scaled remainder inequality,
the range of endpoints at fixed grade, the candidate count and
the cancellation of the class size in the weighted bound.
The harmonic analysis and asymptotic estimates are written proofs.

## 1. Statement

Write \(T(2x)=x,\ T(2x+1)=3x+2\). Let \(Q_r\) count odd departures
before date r. Set
\[
         R=2^r,\qquad \gamma=\log_2 3,\qquad
         \chi=1-\gamma/2=0.207518\ldots .
\]
Let \(r\to\infty\) and take integer \(d\ge1\) odd or twice odd,
\(0\le a<d\), and a real \(Y\) with
\[
                         Y\ge r^{20}(dR)^2 .                       \tag{1}
\]
Draw y uniformly in \([Y,2Y)\) congruent to a modulo d. Observe
\[
             H=(Q_r(y),T^r y,\lfloor(y-a)/(dR)\rfloor).
\]
The last coordinate may also be omitted. In particular H determines
every later pair of odd count and state. Let \(\psi\) be real on
\([1,2]\), with three continuous derivatives and
\[
      0<c\le|\psi''|\le C,\qquad |\psi'''|\le C.
\]
All parameters including \(\psi\) may vary with r except the bounds
c and C. There is no bound on an affine term in \(\psi\).
Use an **arbitrary** real function B of the observation. For
\(m\ge0\) put
\[
       Z_m=\lfloor Y\psi(y/Y)+B(H)\rfloor\bmod 2^m,\qquad
       D_m=d_{\rm TV}({\cal L}(Z_m,H),U_m\otimes{\cal L}(H)),
\]
where \(U_m\) is uniform on \(0,\ldots,2^m-1\). Equivalently replace
\(Z_m\) by the m-letter shortcut parity word on the integer inside
the reduction, using the same formula on negative integers.
This is a permutation of the cells by the parity bijection.

For **all** m with \(m+\log_2 d=\chi r+O(\sqrt r)\) we have
\[
  \boxed{\displaystyle
       D_m=(1-2^{-m})\Phi\left(\frac{m+\log_2d-\chi r}{(\gamma/2)\sqrt r}
                                                    \right)+o(1),} \tag{2}
\]
where \(\Phi\) is the standard normal distribution function.
This formula holds also when the argument diverges in either
direction. In fact the proof gives the following bounds for
\(20\log_2 r\le g\le40\log_2 r\), with
\(W=r-\gamma Q_r-\log_2 d\):
\[
       (1-2^{-m})\Pr\{W\le m-g\}-o(1)\ \le D_m\le\
                 (1-2^{-m})\Pr\{W<m+g\}+o(1).                    \tag{3}
\]
If the observed and available bit counts differ by a fixed positive
fraction of r in the typical case, then one can use any
\(g=c_1r,\ 0<c_1<1\), in (3) with errors \(O(2^{-c_2r})\)
**provided** \(Y\ge 2^{g}(dR)^2\) as well. In particular the
two off-center estimates have exponential error in that regime.
The prefactor accounts for bounded m on very thin progressions.

### Examples

* Read the initial word of \(\lfloor y^2/Y\rfloor\) after observing
  H. For \(d=1\) the transition occurs at about \(0.20752r\) bits.
* With natural logarithms, assign any real function f satisfying
  \(f(y)=\log(2Ty/(3^{y\bmod 2}y))+f(Ty)\) through the first r
  steps. Then
  \[
     Yf(y)=-Y\log(y/Y)+Y\left(f(T^r y)+
                       \log\frac{2^r T^r y}{3^{Q_r}Y}\right).
  \]
  Take \(\psi=-\log\) and the whole second term as B. This works
  for the finite r-step correction, for every real continuation
  at the endpoint and for the infinite sum on escaping inputs.
  In the last case use any continuation on the other endpoints
  and restrict the joint error to the escape event. Normalizing
  such a restriction can cost the reciprocal of its probability.
  There is no assumption that escape has positive probability.

## 2. Exact classes of low words

Remove the two possible incomplete blocks and write
\[
                y=a+d(Ru+w),\qquad 0\le w<R .
\]
This costs \(O(dR/Y)\) in probability. The two variables are now
independent uniforms on consecutive integers, u of length
\(U\asymp Y/(dR)\). With \(b=a+dw\) the pair has the exact lift
\[
        Q_r(y)=Q_r(b)=q,\qquad T^r y=T^r b+3^q d u .               \tag{4}
\]
See [Sampling.lean](Sampling.lean), theorem lift.
The modulo-R distribution of b is uniform if d is odd and
uniform with prescribed parity if d is twice odd. Thus q has
the binomial law of r fair bits, or of \(r-1\) fair bits plus
one fixed bit. The formula follows by conditioning on the
first bit and using the parity bijection, also valid at zero.

Group w by \((q,T^r b)\). For fixed q the number of nonempty
classes E is at most \(3d\,3^q\). Indeed \(b<dR\) and
\[
  0\le T^r b-3^q b/R
     =\sum_{j=0}^{r-1}\frac{e_{r-1-j}}{2^{j+1}}3^{q'_j}
     <3^q ,                                                       \tag{5}
\]
where \(e_i\) are the parities and \(q'_j\) counts ones among the
last j departures. Given u and E the observation is constant.
For the stronger observation it also determines u and E.

## 3. The conditional second moment

Take \(M=2^m\). On the classes with \(W\ge m+g\) we have
\(d\,3^q\le R/(M2^g)\). For \(1\le h\le K=\lfloor M2^{g/4}\rfloor\)
and each such class E put
\[
       F_{u,E}(h)=\frac1{|E|}\sum_{w\in E}
                 e\left(\frac hM Y\psi((a+d(Ru+w))/Y)\right),
                    \qquad e(z)=\exp(2\pi i z).
\]
The additive B disappears on taking absolute values.

For \(w\ne w'\), differentiate the phase difference in u.
Its derivative has constant sign and magnitude comparable to
\[
                 \lambda=\frac{h\,d^2 R|w-w'|}{M Y}.
\]
The second derivative is \(O(\lambda dR/Y)\). Throughout the two
allowed ranges for g, the derivative magnitude is at most
\(O(2^{g/4}(dR)^2/Y)=o(1)\). The sum over u of the phase factors
is \(O(1/\lambda)\). Indeed the successive phase increments have
absolute values comparable to \(\lambda\) and total variation
\(O(\lambda)\), so the reciprocals of e of these increments
minus one have size and total variation \(O(1/\lambda)\).
Sum by parts against the successive differences of the phase
factors. After dividing by U the bound is \(O(M/(hd|w-w'|))\).

Expanding the squared absolute value, using this on every off-diagonal
pair and summing the harmonic series for each w, gives
\[
         \mathbb E_u |F_{u,E}(h)|^2
                \ll |E|^{-1}\left(1+\frac{Mr}{hd}\right).          \tag{6}
\]
Weight by \(|E|/R\). Since \(\sum_{q:\,W\ge m+g} d\,3^q\)
is \(O(R/(M2^g))\) by geometric summation, the factor \(|E|^{-1}\)
costs only the **number** of classes divided by R. Summing also in h,
\[
 \sum_{E:\,W\ge m+g}\frac{|E|}{R}
       \mathbb E_u\sum_{h=1}^K |F_{u,E}(h)|^2
             \ll 2^{-3g/4}+ r^2 2^{-g}.                           \tag{7}
\]
If there are any such classes then \(m\le r\), so \(\log K=O(r)\).

Conditionally on u and E, smooth the circle law of
\((Y\psi(y/Y)+B(H))/M\bmod 1\) by the Fejér probability kernel of
order K. Its squared density error from one is at most twice the
corresponding Fourier sum in (7), by orthogonality. Thus the mean
total variation error on these classes is
\(O(2^{-3g/8}+r2^{-g/2})\), by Cauchy–Schwarz, with the original
class weights. The chance of noise exceeding \(2^{-g/8}/M\)
in circle distance is \(O(2^{-g/8})\) by the kernel tail. Except
on this event a cell change requires the **smoothed** point to
be within that distance of a boundary, of uniform probability
at most \(2^{1-g/8}\). This removes the smoothing at cost
\(O(2^{-g/8})\) plus the preceding variation error. The conclusion
also holds after forgetting u, provided B uses only the retained
observation. This proves the upper bound in (3), using the trivial
distance \(1-1/M\) on the other classes.

## 4. Too few possible inputs

The additive remainder in (5) is the same for y by (4). Its
square-root moment is bounded uniformly. In fact
\(\sqrt{\sum z_j}\le\sum\sqrt{z_j}\) for nonnegative terms, and
the expectation for the j-th term is at most
\[
           2^{-1/2}\left(\frac{1+\sqrt 3}{2\sqrt2}\right)^j
\]
since the last j bits for \(j<r\) are fair and independent.
The ratio is strictly less than one. Outside probability
\(O(2^{-g/4})\) the remainder is at most \(2^{g/2}\).

For each pair \((q,T^r y)\), therefore, the typical y are in a
single interval of length \(2^{g/2}R/3^q\). Restricting to the
progression gives at most
\[
                        1+2^{g/2}R/(d3^q)
\]
possibilities. If \(W\le m-g\), this is at most \(1+M2^{-g/2}\).
Given the observation, take the set of cells arising from just
these possibilities. It has conditional uniform mass at most
\(1/M+2^{-g/2}\). The actual joint law gives this test on the
specified grades at least their probability minus \(O(2^{-g/4})\),
including the negligible block error. This gives the lower bound
in (3) for either observation.

Finally \(W=\chi r-\log_2 d-\gamma(Q_r-r/2)\). Take
\(g=20\log_2 r=o(\sqrt r)\) and use the binomial normal limit,
uniform in the threshold by continuity of its distribution function.
For a linear-size margin use the binomial exponential tails and the
second choice of g. This proves (2).

The threshold describes what is hidden **on average over the exact
observations**. It does not certify the parity law of any fixed
trajectory. In particular the proof requires nonvanishing curvature.
For an affine launch equal to y, its r-letter parity word already
determines the observed grade.
