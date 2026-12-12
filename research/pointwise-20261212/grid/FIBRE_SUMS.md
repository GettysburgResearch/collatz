# Exact additive smoothing on prescribed ordinary preimages

**Proposed written results, source-qualified.**
Use [FIBRE_FOURIER](FIBRE_FOURIER.md) with its named inputs,
[STRICT_WINDOWS](STRICT_WINDOWS.md) and
[STRICT_ENTROPY](STRICT_ENTROPY.md).
Let T be the parity shortcut. Write
\[
        R=2^t3^{-q},\qquad |q-t/2|\le C_1\sqrt t
\]
for integers t, q with t sufficiently large. For **any** integer
\(Y\ge3\) prime to 3 let \(E_Y\) be the set of positive
integers whose t-step trajectory has endpoint Y, exactly q odd
departures, and positive score
\(22\,\mathrm{length}-35\,\mathrm{odd\ count}\) on every
nonempty chronological suffix. These are the strict cells of
[PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
By that result and the affine formula,
\[
     |E_Y|\asymp R/\sqrt t,\qquad E_Y\subset[(Y-C_0)R,YR]
\]
with \(C_0\) absolute. All implied constants below are
independent of the targets and allow dependence on \(C_1\).

For **any two targets** Y and Z, with the same t, q, we obtain
\[
  \boxed{\quad |E_Y\pm E_Z|\asymp R.\quad}                        \tag{1}
\]
Moreover there is an absolute \(c>0\) such that for every
integer \(|h|\le cR\),
\[
 \boxed{\displaystyle
 \#\{(x,x',u,u')\in E_Y^2\times E_Z^2:
                  x-x'+u-u'=h\}\asymp R^3/t^2 .}                  \tag{2}
\]
The upper bound holds at all h. A more precise local limit is given
in §4. One may take \(Y=Z\). Thus **every** integer has a
four-term representation within any one ordinary component
containing such a Y, with the four orbits coalescing at the
same date, grade and endpoint. This includes each escaping
component or nonstandard cycle basin if any exist. Choose a
unit Y after an odd step on the orbit, and then take t large
with \(q=\lfloor t/2\rfloor\). Neither implication establishes
that there is such a component.

The limiting assertion concerns the strict real-mark measures
\(\mu_y\) on **arbitrary** ternary unit roots. For every pair
\(y,z\in\mathbb Z_3^\times\) their sum or difference convolution
has a Lebesgue density with uniformly bounded \(L^p\) norm for
\(1\le p<3\), including the weak endpoint in §3. In particular
two singular laws from this family always have an absolutely
continuous convolution. Fourfold differences of the supports
contain a fixed neighborhood of zero.

## 1. The finite Fourier estimate

Use the strict measures \(U_y(t,q)\) of FIBRE_FOURIER and
\(A=1/R\). The first key bound is
\[
 \boxed{\displaystyle
      \sqrt t\, |\widehat{U_y(t,q)}(\xi)|
       \ll (\log(2+|\xi|))^{-1/2}
                  \qquad (|\xi|\le R/2).}                         \tag{3}
\]
The estimate goes up to the full half-period of the lattice.
An integer target Y need only agree with y through the q trits
for this cell. Different integer lifts change the preimages by
a common translation, leaving the marks unchanged. Indeed
forward integrality follows by peeling, and inverse branches
preserve positivity for every positive integer target.

Here are details giving uniformity up to the half-period. Use
the frequency and strip notation from FIBRE_FOURIER §§1–3,
with \(L=\log_2 |\xi|\) large, central **old** cells
\(.46s\le p\le .54s\), \(\lambda=s-\gamma p\),
\(\gamma=\log_2 3\), and \(D=L+l_0+3\).
For bounded frequencies (3) follows directly by the row bound.
In addition to the strip estimates there, use their following
single-cell versions when \(l_0\le l\le\epsilon L\).

* In (3) there, the right side at a single cell can be
  replaced by \(C L^{-1/2}\mathbb E P(X)+O(L^{-6})\).
  Use the same low-residue progression estimate with just the
  supremum mass of the remaining cell, instead of summing along
  the strip.
* Accordingly in (5) there, the bound at a single cell is
  \[
    C\frac{\sqrt{1+l}}{L}
        \begin{cases}
            1&a=0,\\
            (1+l)^{-4}&a=1,2
        \end{cases}
                    +O(L^{-5}).                                  \tag{4}
  \]
  Indeed the same argument multiplies the single-cell bound by
  the conditional failure and low-bit weight as in that proof.
  More explicitly it inserts their combined expectation in the
  first term, leaving the additive error unchanged.

First suppose \(\log_2 R<D\). Then \(|\xi|/R\) lies
between a fixed positive constant and \(1/2\). Translate the
integer sum for the desired Fourier transform by **one**.
The phase changes by the fixed multiplier \(e(\pm\xi/R)\)
separated from one. Dividing the differenced sum by the
corresponding factor, only failures of counted fusion by
\(m=\lfloor c_1 L\rfloor\) with shifts \(\pm1\) are needed,
as in (6) of FIBRE_FOURIER. The single-cell low-residue bound
applies here too since \(t\asymp L\), with the same proof.
These failures have Haar probability \(O(1/\sqrt L)\) by
the scalar fusion input there. Thus the transform before
multiplication by \(\sqrt t\) is \(O(1/L)\), as required.

Now suppose \(\log_2 R\ge D\). Put
\(K(n,j)=2^{-n}\binom nj\) on \(0\le j\le n\), zero
elsewhere. With J the signed difference in FIBRE_FOURIER §3
tested against the pure Fourier character, use the exact identity
\[
   \widehat{U_y(t,q)}(\xi)
       =\sum_{s,p} K(t-s,q-p) J(s,p).                              \tag{5}
\]
For the portion \(s-\gamma p<D\), the same cancellation as
there leaves **only** unsigned cells in the boundary band
\(|s-\gamma p-D|\le1\), now with coefficients bounded by
\(K(t-s,q-p)\) in absolute value. Indeed at each cell the
two successor coefficients with factors \(1/2\) sum to
this coefficient, except at \((t,q)\) itself. That cell is
outside the low portion and its successors have zero weights.
For the portion \(s-\gamma p\ge D\) use the expansion (8)
there on the old cell \((s-1,p-1)\), with coefficient
\(K(t-s,q-p)\). Thus the kernel arguments can shift by one
when the cell indices are shifted.

We spell out the two weight bounds. For old dates at most
\(t/2\), the external \(\sqrt t\) times the K coefficient
is bounded by an absolute constant by the largest binomial
atom estimate. The absolute strip sums in FIBRE_FOURIER §3
therefore apply directly. For later dates use
\[
    \sup_I\sum_{n,j:\, n-\gamma j\in I} K(n,j)\ll1                 \tag{6}
\]
where I has length at most four. In fact the sum is the expected
number of visits to I by the walk with independent fair steps
\(1,1-\gamma\). Conditional on its first visit, the expected
number including all later returns is bounded by
\(\sum_{n\ge0}\Pr(|S_n|\le4)<\infty\) for the same walk
from zero. Its drift is positive, giving an exponential tail
by the binomial bound. Reflection and translation of a strip
in (5) give precisely an interval of the form in (6).

For later old dates and \(l\le\epsilon L\), we have
\(t\ll L\). Within one strip, apply (4) followed by (6)
and multiply by \(\sqrt t\). In the boundary band there
are only a bounded number of strips with fixed l. Elsewhere
the constant mode in (8) there has the extra factor
\(O(2^{-l})\), and the nonconstant modes have the summable
factor in (4). This gives \(O(L^{-1/2})\) after summation.
For later dates and \(l>\epsilon L\) use the arbitrary
inverse powers per cell in FIBRE_FOURIER §3 and
\(t\ll_\epsilon l\). Noncentral cells at all strips are
absorbed by the same argument with arbitrary inverse powers of
\(L+l\), as in that proof. This proves (3).

## 2. Integrated control at all scales

Let \(\eta_y\) be \(U_y(t,q)\) divided by its total mass, and
let \(\sigma_y=\mu_y/\mu_y(1)\), using unit roots only.
For either measure \(\nu\), write F for its transform, restricted
to \([-R/2,R/2]\) in the finite case and set equal to zero
outside that interval. Then
\[
    |F(\xi)|\ll (\log(2+|\xi|))^{-1/2},\qquad
    \int_{|\xi|\le W}|F(\xi)|^2\,d\xi
                          \ll \sqrt{\log(2+W)} .                   \tag{7}
\]
The pointwise bound uses (3) or FIBRE_FOURIER (1), and the
uniform mass floors in the indicated normalizations.
Uniformity of these floors for arbitrary trit units follows
by lifting through q trits in the finite case and by
TERNARY_TRACE (4) for the limit.

In the limiting case the integral bound follows from
STRICT_ENTROPY (1) and Plancherel, as in MOVING_GRID (6).
In the finite case write \(M=|E_Y|\), so the integral over
the full half-period on each side is \(R/M\ll\sqrt t\)
by orthogonality. This suffices for \(W\ge e^{ct}\) with
any fixed \(c>0\). At smaller W, with c sufficiently small
and \(W\ge1\), put \(r=1/(4W)\). By STRICT_WINDOWS (6),
\[
  \frac{\eta_y([x-r,x+r])}{r}
      \ll \frac{\mu_y([x-Cr,x+Cr])}{r}+e^{-c't}
\]
for some \(c'>0\) and a fixed large C. The exponentially
small term is needed only on a common bounded interval.
Use STRICT_ENTROPY (1) to bound the squared integral of
the right side by \(O(\sqrt{\log(2+W)})\), treating fixed
bounded W directly. Plancherel gives (7) since the Fourier
multiplier of the normalized box is bounded below on the
frequency interval under consideration.

In particular, uniform in the roots and parameters,
\[
   |\{\xi: |F(\xi)|>u\}|\ll u^{-3},\qquad
   \int_{|\xi|>W}|F(\xi)|^4\,d\xi
                         \ll(\log(2+W))^{-1/2}.                   \tag{8}
\]
For the first assertion use the pointwise bound to cut at
\(W=\exp(C/u^2)\) and then use the integral bound. For
the second, divide \(\log(2+|\xi|)\) into dyadic ranges
starting at \(\log(2+W)\) and use both estimates in (7).

## 3. Pair sums and the weak endpoint

For two independent marks, either both finite at the common
t, q or both limiting, the transform G of their sum or
difference is a product of two transforms in §2 allowing
conjugation. The same frequency interval convention applies.
It satisfies
\[
                 |\{|G|>u\}|\ll u^{-3/2},\qquad
                 \int |G|^2\ll1 .                                \tag{9}
\]
In the limiting case the resulting law has a density by
Plancherel. In the finite case the law is on a translate of
\(R^{-1}\mathbb Z\). Use counting measure with mass \(1/R\)
per grid point, so its density at a point is R times that
point's probability. The same Fourier inversion and Plancherel
statements hold on this lattice with the indicated frequency
interval. In either case its density f satisfies
\[
                    |\{f>u\}|\ll u^{-3}.                          \tag{10}
\]
Indeed by the first bound of (9) the part of G above threshold
b in modulus has integral of its absolute value \(O(b^{-1/2})\).
The remaining part has squared integral \(O(b^{1/2})\).
For large u take \(b=C/u^2\) with C sufficiently large.
The inverse of the first part has supremum at most \(u/2\),
and the second gives (10) by Chebyshev and Plancherel.
Small u follows from the unit mass. This also gives uniform
\(L^p\) bounds for \(1\le p<3\).

By (9) and Cauchy–Schwarz the support has measure at least a
positive constant in either case. For actual Y and Z each
mark from Y is \(Y-x/R\). Thus in the finite case this
proves (1), with the upper bound from the containing intervals.
In the limiting case it gives positive Lebesgue measure for
the sum or difference of the closed mark supports. Also the
convolution of **any two finite unrestricted real fibres**
of TERNARY_TRACE is absolutely continuous. Indeed by its (9)
each is a countable sum of translated and nonzero rescaled
strict measures. Every pair of fixed rescalings still has
a square-integrable product of Fourier transforms, by (8)
and Cauchy–Schwarz. Sum the positive measures. No uniform
density bound on that unrestricted convolution is asserted.

## 4. A fourfold local limit at the exact lattice spacing

For arbitrary trit units y and z put
\[
        D_{y,z}(u)=\int_{\mathbb R}
              |\widehat\sigma_y(\xi)|^2|\widehat\sigma_z(\xi)|^2
                             e(\xi u)\,d\xi .
\]
These are bounded continuous densities by (8). Uniformly for
all the allowed parameters and integers h,
\[
 \frac{R}{|E_Y|^2 |E_Z|^2}
     \#\{(x,x',u,u')\in E_Y^2\times E_Z^2:x-x'+u-u'=h\}
             =D_{Y,Z}(h/R)+o(1),                                 \tag{11}
\]
using Y and Z on the right as trit roots.

To check convergence on any fixed bounded frequency interval,
use the identity \(U_y=K*J_y\) and the absolute moment bounds
for the signed measures \(J_y\) from
[PR 231, TERNARY_TRACE §1, (3)–(4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
For fixed s, p one has
\(K(t-s,q-p)/K(t,q)\to1\) uniformly in the grade window, by
the factorial ratios. For \(s\le t/2\) the ratios are bounded,
and otherwise they are \(O(\sqrt t)\). The signed moment
bounds thus give
\[
       U_y(t,q)/K(t,q)-\mu_y\longrightarrow0
\]
in bounded Lipschitz norm uniformly in y. This applies to the
total mass as well, so the transforms of \(\eta_y\) and
\(\sigma_y\) differ by \(o(1)\) uniformly on that fixed
interval. By (8) and Cauchy–Schwarz the integral of either
fourfold product outside a large interval is uniformly small.
Hence the products differ in \(L^1\) by \(o(1)\), with the
finite one extended by zero. Exact lattice inversion now gives
(11), as the target translations cancel in the differences
and the product is even.

Near zero the transforms of all the limiting probabilities
have absolute value at least \(1/2\) on a common interval,
by compact mark support. Thus \(D_{y,z}(0)\) is uniformly
positive. The common tail bound and boundedness of the
integrands give uniform continuity of the family. It follows
that \(D_{y,z}(u)\gg1\) for \(|u|\le c\) with c absolute.
This proves (2) and the fixed-interval assertion for the
fourfold differences of the limiting supports.

All analytic, probabilistic and limiting statements here are
written proofs. They concern the large sets of preimages at
a common date and grade. A single forward segment need not
contain even two of those preimages.

[FibreFourier.lean](FibreFourier.lean) verifies the finite
weighted cancellation and unit-band estimate in §1 on an
abstract finite transition system satisfying the backward
weight identity. The binomial and Fourier estimates and the
local limit are written proofs.
