# Real frequencies approaching zero and their ternary numerators

**PROPOSED written theorem, with finite arithmetic in
[TritResidues.lean](TritResidues.lean).** One signed test of a real
section isolates any specified ordinary start b. Its frequencies
collapse to a mass at zero, of size **exactly one or zero** according
as b escapes or stays bounded. This characterization alone amounts
to Fourier inversion. The estimates below concern **all** the
residue classes of the frequency numerators. For example, even if
the mass is one, the sum of the squared moduli of the contributions
of the classes modulo \(3^j\) tends to zero. This holds uniformly in
the later observation time. We give initial-interval estimates too.

We use the counted-pair bound (1) of
[PAIR at a73ba296](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md)
as a written input in §§4–7. That source includes a proof and
credits Leen's estimate and Said Duran's pair chain. The real
section is related to
[WINDOW (3)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/WINDOW.md).
We require no stationary density estimate or assumption on
ordinary basin densities.

## 1. Statement

Use the shortcut map \(T x=(3^i x+i)/2\) on the signed ring
\(\mathbb Z[1/3]\), taking i to be x modulo two in \(\{0,1\}\).
Let \(Q_n(x)\) count odd inputs at times \(0,\ldots,n-1\) and
\(A_n(x)=3^{Q_n(x)}2^{-n}\). On positive integers let \(E(b)\)
be the indicator of escape to infinity. Write
\(e(t)=\exp(2\pi i t)\) and
\[
     N=2^n,\qquad M=3^j,\qquad
     P_{n,d}(k)=\sum_{\substack{0\le r<N\\Q_n(r)=d}}e(kr/N).
\]
Choose \(\phi\in C^\infty_c((1,3))\) real and nonnegative with
\(\sum_{z\in\mathbb Z}\phi(t+z)=1\). For example divide a bump
positive on \([1.4,2.6]\) by its periodization. Fix \(b\ge1\)
integral and put \(H_b(t)=\phi(t)(e(-bt)-1)\).

For arbitrary complex numbers \(|a_d|\le1\) and a class
\(\ell\bmod M\), form
\[
 S_{n,j}(\ell)=\frac1N
   \sum_{\substack{N<k<3N\\k\equiv N\ell\bmod M}} H_b(k/N)
        \sum_{d=0}^n a_d P_{n,d}(k).
\]
The factor N in the congruence orders the classes and is invertible.
For every \(n,j\ge0\),
\[
 \begin{split}
    \sum_{\ell\bmod M} S_{n,j}(\ell)&=a_{Q_n(b)}-a_0,\\
    \boxed{\displaystyle
    \max_\ell |S_{n,j}(\ell)|
          +\sum_{\ell\bmod M}|S_{n,j}(\ell)|^2
       \ll_\phi \epsilon_{n,j}(b)},\qquad
    \epsilon_{n,j}(b)&=\min\!\left(1,
         \sqrt{\frac{1+\log b}{1+\min(n,j)}}\right).
 \end{split}                                                       \tag{1}
\]
The first identity and the estimates use the same single array of
masks on all classes. Take
\[
                  a_d=1_{3^d>2^n}.                                \tag{2}
\]
The first line then stabilizes at \(E(b)\). Consequently if b
escapes, any collection of \(o_b(\sqrt j)\) classes contributes
\(o(1)\) of the total along **any** sequence \(n\ge j\to\infty\).
For fixed b the remaining classes would have to sum to \(1+o(1)\).

## 2. A real section with an isolated starting integer

Let \(h(v)=\int\phi(t)e(tv)\,dt\) and \(h_b(v)=h(v-b)-h(v)\).
At integer v, \(h(v)=1_{v=0}\) by periodization. The signed section
\[
              F_n(u)=\sum_{x\in\mathbb Z} h_b(x+u/A_n(x))
\]
uses the kernel obtained by replacing the unit seed of WINDOW
by \(h_b\) and reversing the real displacement. The series
converges locally absolutely for each finite n. By grouping
modulo N and applying ordinary Poisson summation,
\[
            F_n(u)=\frac1N\sum_{N<k<3N} H_b(k/N)
                         \sum_{d=0}^n e(ku/3^d)P_{n,d}(k).          \tag{3}
\]
In particular the real frequency \(k/3^d\) belongs to
\((N/3^d,3N/3^d)\). These bands are disjoint as d varies.
The mask in (2) selects the bands with left endpoint less than
one. No zero frequency occurs at any finite date.

We claim that \(F_n\to E(b)\) as tempered distributions on the
whole line. Equivalently the complex frequency comb in (3)
tends to \(E(b)\delta_0\) in that sense. To see this, for a
Schwartz multiplier W of real frequency consider
\[
  h_A(v)=\int\phi(t)W(t/A)e(tv)\,dt,\qquad A>0.
\]
Every fixed number of derivatives of \(W(t/A)\) on the support
of \(\phi\) is bounded uniformly in A, by rapid decay when A is
small. Thus \(|h_A(v)|\ll_{\phi,W}(1+|v|)^{-2}\) uniformly. The
frequency comb tested against W gives exactly
\[
          \sum_{x\in\mathbb Z}
              \big(h_{A_n(x)}(x-b)-h_{A_n(x)}(x)\big).             \tag{4}
\]
This follows from the same periodization as (3).

On a positive integer orbit,
\[
 A_n(x)x=T^n x\prod_{\substack{i<n\\T^i x\ {\rm odd}}}
                      \frac{3T^i x}{3T^i x+1}.
\]
A bounded orbit repeats a cycle with an odd departure, so its
slope tends to zero. An unbounded orbit is simple and tends to
infinity. Its reciprocal sum is finite. Here is an elementary
proof of the latter fact. For each large \(Y=2^m\) test the
first m parity bits from each integer in \([Y,2Y)\). At most
\(O(Y^{1-\sigma})\) of them have more than \(0.55m\) ones,
for some absolute \(\sigma>0\), by the parity bijection and
the binomial bound. From any other start the value m steps
later is below \(Y^{0.94}\) for large Y, since the slope is
at most \(Y^{0.55\log_2 3-1}\) and the intercept is at most
\((3/2)^m-1\). The later values are distinct along a simple
path. Summing the resulting reciprocal bounds on octaves
proves the assertion. Hence the product has a positive limit,
so \(A_n(x)\to\infty\) on escape.

All negative integer orbits remain strictly negative. If they
are unbounded, \(A_n(x)|x|\ge |T^n x|\to\infty\), by the
nonnegative intercept. On a negative cycle the lap has positive
intercept, so its slope is greater than one. Thus every negative
integer has \(A_n(x)\to\infty\). At zero the slope tends to zero.
Finally each signed \(m/3^j\) eventually becomes an integer.
An odd step removes a factor of three from a reduced nonintegral
denominator, and an infinite tail of even steps is possible only
at zero. In particular the limit
\[
                E^*(x)=\lim_n 1_{A_n(x)>1}
\]
exists on this whole ring. The two limits of \(h_A(v)\) at
\(A=0,\infty\) are respectively zero and \(W(0)h(v)\). Dominated
convergence in (4) proves the claim, since \(E^*(0)=0\).
The same integer interpolation immediately gives the first
identity of (1).

## 3. Exact Fourier transform on the rational grid

For \(r=0,\ldots,M-1\) define
\[
 B_{n,j}(r)=\sum_{x\in\mathbb Z+r/M}
       h(x)\big(a_{Q_n(x+b)}-a_{Q_n(x)}\big).
\]
We have
\[
        S_{n,j}(\ell)=\frac1M
             \sum_{r=0}^{M-1}e(-\ell r/M)B_{n,j}(r).              \tag{5}
\]
Indeed, to impose the congruence on k insert
\(M^{-1}\sum_{s\bmod M}e((k-N\ell)s/M)\).
Periodizing at a representative z modulo N now evaluates the
kernel at \(x=z+Ns/M+Nw\) for all integers w. This runs once
over \(M^{-1}\mathbb Z\) as z, s, w vary. The input modulo N
is still z in the ring of odd-denominator rationals. So
\(Q_n(x)=Q_n(z)\), and the remaining phase is \(e(-\ell x)\).
Shifting by the integer b in the first term gives (5).

For fixed j and the mask (2), (5) converges pointwise as
\(n\to\infty\) with \(B_{n,j}\) replaced by
\[
 B_j(r)=\sum_{x\in\mathbb Z+r/M}
          h(x)\big(E^*(x+b)-E^*(x)\big).
\]
This follows by dominated convergence. The resulting class
weights are compatible under summation over the three lifts to
the next level, also directly from the congruence in (1).
This defines a finitely additive complex weight on ternary
cylinders. We make no assertion of bounded total variation.

## 4. The probability estimate

For binary Haar X consider \(X,X+b\) with the same initial
grade. Let \(\tau\) be the first date of simultaneous equality
of state and grade. The input PAIR (1) gives
\[
                 \Pr(\tau>t)\ll
        \min\!\left(1,\sqrt{\frac{1+\log b}{1+t}}\right).          \tag{6}
\]
We justify the logarithmic dependence. Run first for
\(r=\lceil C\log(2b)\rceil\) dates. The grade difference is a
martingale with increments bounded by one, since the two
individual next bits are fair conditionally on the low bits
already exposed. The expected absolute difference at r is
at most \(\sqrt r\).

At that time order the states by grade and write the upper
one as \(3^k\) times the lower one plus an integer c. The
initial Haar input is fresh in the unrevealed higher bits,
so conditionally the lower state is Haar. Indeed its coefficient
of that fresh input is a power of three, possibly \(3^0=1\). The offset c is dyadic rational by composition
and binary integral, hence an integer. Its normalized size
is bounded by
\[
      |c|/3^k \le b(A_r(X)+A_r(X+b))+\beta_r(X)+\beta_r(X+b)
\]
where \(\beta_r\) is the nonnegative real intercept of the
corresponding affine word. Each marginal word is fair. Its
slope has square-root moment
\(\chi^r\), \(\chi=(\sqrt{1/2}+\sqrt{3/2})/2<1\).
The square-root moment of its intercept is bounded by summing
the same geometric series over suffixes. Thus for C sufficiently
large \(\mathbb E\sqrt{|c|/3^k}\ll1\). PAIR (1) from this
state with exponent \(1/2\) bounds the remaining tail by
\(O((1+\sqrt r)/\sqrt{1+t-r})\) if \(t>2r\). The other
case is immediate after adjusting the constant.

## 5. Proof of (1)

Take \(t=\min(n,j)\). For rational x of denominator M, failure
of counted fusion of \(x,x+b\) by date t depends only on x
modulo \(2^t\). Indeed both slopes and grades use just these
bits. Once the grades are equal, adding the same multiple
of \(2^t\) to both inputs changes both outputs by the same
amount. Fusion persists at all later dates. These finite
implications and the affine lift used in §3 are proved for
signed numerators in TritResidues.lean.

In any unit interval containing M successive grid points
the fraction of failures is at most twice (6). Multiplication
by \(M^{-1}\) permutes binary residues, and \(M\ge2^t\).
On success the two terms in the grade difference cancel
identically. By summing over integer translates and using
the rapid decay of h,
\[
    \max_r |B_{n,j}(r)|\ll_\phi1,\qquad
    \frac1M\sum_r |B_{n,j}(r)|\ll_\phi\epsilon_{n,j}(b).           \tag{7}
\]
The triangle inequality and Parseval in (5) give (1).

These arguments also allow replacing
\(a_d\phi(s)\) by \(a_d\phi(s)W(Ns/3^d)\) in the **estimates**
of (1), provided \(W(s),sW'(s),s^2W''(s)\) are bounded on the
positive axis. The constants acquire the corresponding norms.
In (5), h in each term becomes the kernel for its own grade.
The bounds in (7) hold since all the kernels are
\(O((1+|x|)^{-2})\), and on success the grades agree exactly.
Thus localizing the real frequency continuously near zero,
even at a moving scale, retains the residue bounds.

## 6. Initial intervals of reordered classes

Let \(U\) be uniform among units modulo M and V uniform modulo M,
independent. The unit U can equally be chosen as a power of
two with exponent uniform modulo \(2\cdot3^{j-1}\) for \(j\ge1\),
since two generates this unit group. For \(0\le L\le M\) put
\[
 D_L=\sum_{r=0}^{L-1}S_{n,j}(Ur+V)
                       -\frac{L}{M}\sum_{\ell\bmod M}S_{n,j}(\ell).
\]
For each prescribed L,
\[
                  \mathbb E|D_L|^2\ll_\phi
                                  (L/M)\epsilon_{n,j}(b).        \tag{8}
\]
After (5), averaging the square in V leaves the sum over
\(m=1,\ldots,M-1\) of
\[
        M^{-2}|B_{n,j}(m)|^2
                 \left|\sum_{r<L} e(-rUm/M)\right|^2 .
\]
Reduce \(m/M\) to denominator \(3^s\). Complete periods in
r vanish, and the remaining interval has length at most L.
The mean square over U is at most \(3L/2\), by enlarging the
unit sum to all residues modulo \(3^s\) and using orthogonality.
Now apply (7). This is an estimate for each L, without a
maximum over L inside the expectation.

Here is a version uniform in the initial point **without**
the random translation V. For \(0<\delta<1/4\), convolve any
arc indicator on the real unit circle with a fixed smooth
nonnegative probability bump dilated to radius \(\delta\).
Call the resulting function W. For \(n\ge j\),
\[
 \mathbb E_U\sup_W\left|
   \sum_{r\bmod M} W(r/M) S_{n,j}(Ur)
       -\left(\frac1M\sum_{r\bmod M}W(r/M)\right)
                                   \sum_{\ell\bmod M} S_{n,j}(\ell)
                 \right|
       \ll_\phi (1+\log(1/\delta))\epsilon_{n,j}(b).               \tag{9}
\]
The implied constant also depends on the bump. To prove this,
expand W in Fourier modes with coefficients bounded for
\(m\ne0\) by \(C\min(1/|m|,1/(\delta m^2))\). Multiples of M
cancel exactly. The remaining m term evaluates
\(B_{n,j}(U^{-1}m)\) times the coefficient. If \(s=j-v_3(m)>0\),
this is a uniform unit argument of \(B_{n,s}\), since only
the reduced fraction matters. Thus its expected modulus is
\(O_\phi(\epsilon_{n,s}(b))\) by (7). For \(s\ge j/2\) this
is \(O_\phi(\epsilon_{n,j}(b))\). For \(s<j/2\) the sum of
coefficient bounds costs at most
\(O(3^{-j/2}(1+\log(1/\delta)))\) by restricting to multiples
of \(3^{\lceil j/2\rceil}\). This proves (9).

There is also an estimate with **the given order**, \(U=1\).
At each j choose \(n_j\ge j\) and the grade mask independently.
For fixed b and fixed taper width \(\delta\), write \(D_j(W)\)
for the expression inside the absolute value of (9) with \(U=1\).
Then
\[
  \frac1J\sum_{J\le j<2J}\sup_W |D_j(W)|
       \ll_{\phi,b,\delta}
                  \frac{1+\log\log J}{\sqrt{\log J}}\quad(J\ge3). \tag{10}
\]
The argument uses alignment of the actual rational inputs.
Expand W as above. The Fourier modes with \(|m|>3^{J/2}\)
cost \(O_\delta(3^{-J/2})\) by (7). For every other nonzero
mode write the rational grid in \(B_{n_j,j}(m\bmod M)\) as
\(x=a+m/3^j,\ a\in\mathbb Z\), with
\(|h(x)|\ll_\phi (1+|a|)^{-2}\). Test the pair at
\(t=\lfloor\log_2 J\rfloor\) and put \(v=v_2(m)\).
For each a the proportion of j giving any prescribed residue of
x modulo \(2^t\) is \(O(2^{v-t})\). When \(t-v\ge3\), powers of
three modulo \(2^{t-v}\) have order \(2^{t-v-2}\), by repeated
squaring, and the sample covers at least one full period.
The other case is trivial. Consequently the mean failure
probability at that mode is \(O_b(\min(1,2^v/\sqrt{\log J}))\)
by (6) and the periodic test. Sum over a and use the absolute
Fourier coefficient bounds from (9). For fixed v their sum is
\(O_\delta(2^{-v})\). Summing over v gives (10).

## 7. What would still be needed

The estimates permit a coherent sum of order one. For example
uniform weights \(1/M\) meet the size bounds and have zero
discrepancy in (8) and (9). Those weights are a model for the
bounds alone. They need not have the Fourier representation
(5) with the actual Collatz grades. In particular an argument
using cancellation after subtracting the uniform component
must also control that component. Excluding a unit mass at
zero for the actual frequency comb in (3) remains **OPEN**.
This would rule out escape, still allowing extra bounded
cycles.

[check_trit_residues.py](check_trit_residues.py) checks the signed
lifts, pair periodicity, finite Fourier identities and discrepancy
calculation independently at small sizes. The analytic limits
and PAIR input are written arguments.
