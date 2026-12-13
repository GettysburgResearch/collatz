# Density bounds for sums of ordinary correction variables

**PROPOSED written theorem.** Use the positive limiting measures
of [MOMENTS](MOMENTS.md) and the inputs of [FOURIER](FOURIER.md).
Let $\mu_i$ be any of the following, with choices independent
for each i.

* Use $\sigma_y$ at a fixed nonperiodic positive target y.
* Use the law $\sum_{C\in\mathcal C}\sigma_C$ for any set of
  escaping components.

These measures have not been divided by their masses. Each law
may first be multiplied by a bounded $C^1$ weight and pushed
forward by a $C^{1,1}$ function with derivative bounded away
from zero, as in FOURIER. The changes can also be chosen
separately on each escaping component. Constants are uniform
under the bounds on the weight and phase there.

Choose $\eta$ as in MOMENTS, using the indicated extra input
if taking $\eta=0.06538$. We have the endpoint estimate
$$
        |\{\xi:|\widehat\mu_i(\xi)|>s\}|\ll s^{-1/\eta}
                                    \qquad(s>0).                  \tag{1}
$$
For every $j\ge2$, $\mu_1*\cdots*\mu_j$ is absolutely continuous.
For $0<j\eta<1$ its density is bounded in
$$
             L^p(\mathbb R),\qquad 1\le p<1/(1-j\eta),            \tag{2}
$$
uniformly in the preceding choices. At the endpoint
$p=1/(1-j\eta)$ the density lies in weak $L^p$ when
$j\eta\ne1/2$. When $j\eta>1$ the density is bounded and
continuous. At equality $j\eta=1$ all finite p are allowed.

In particular the sum of two independent fixed positive-mass
correction variables has a density in $L^p$ through
$p<1/0.86924$ with the optional exponent. Sixteen summands give
a bounded continuous density at that exponent. Without the
additional exponent one can take $\eta=1/20$, giving
$p<10/9$ for pairs, and one can take $\eta>1/20$ for
bounded continuous density with twenty summands. The constants
for probability laws after normalization can depend on the
masses. For the comparison to natural precursor laws, the
logarithmic limit agrees with the natural one whenever the
latter is known, by partial summation. A positive power or
a logarithm of U is permitted on its common compact positive
range, so products and quotients have analogous estimates
after the final smooth transformation.

For comparison, [PR 226, real-coordinate consequences](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/NONLINEAR_FOURIER_DECAY_OF_ORDINARY_RESIDUALS.md)
obtained absolute continuity for pairs by decomposing the
laws into pieces with controlled logarithmic energy. Here the
whole convolution has a uniform density bound (2), before
normalizing by the masses. We use no existence assumption
on escaping components and make no claim of independence
between variables obtained from one common trajectory.

## 1. Fourier bounds for a single summand

Write $\mu=\sum_z P_z$ by [MOMENTS (7)](MOMENTS.md), including
any allowed changes of coordinates and weights in $P_z$.
The total variation norm satisfies $\|P_z\|\ll1/z$.
With $L_z(R)=\log(2+R/z)$, for $R\ge1$,
$$
 \begin{split}
 |\widehat P_z(\xi)|&\ll z^{-1} L_z(|\xi|)^{-1/2},\\
 \int_{-R}^R|\widehat P_z(\xi)|^2\,d\xi&\ll z^{-1}\sqrt{L_z(R)} .
 \end{split}                                                       \tag{3}
$$
The first line is exactly the application of FOURIER (1)
in its last paragraph. For the second let $R\ge z$. On the
mesh of length $1/R$ the sum of squared total variations
is $O(z^{-2}(z/R)\sqrt{L_z(R)})$ by MOMENTS (5). Indeed each
interval pulls back to one of length $O(z/R)$ in the raw
displacement b and each interval of length $z/R$ meets only
boundedly many of these preimages, by the two derivative
bounds. The estimate for $z/R$ comparable to one follows by
the total mass bound. Multiplication by $O(R)$ now gives the
second line. To see this, majorize the frequency cutoff by
a constant times $e^{-(\xi/R)^2}$. Its inverse transform has
absolute value $O(R e^{-c(Ru)^2})$. Group the double integral
on the physical mesh and apply Cauchy–Schwarz at each relative
mesh displacement. For $R<z$ use the mass bound directly.

Consequently for every $r>3$,
$$
                   \|\widehat P_z\|_r\ll_r z^{-1+1/r}.             \tag{4}
$$
Indeed the range $|\xi|\le2z$ is immediate. On the ranges
$2^l<L_z(|\xi|)\le2^{l+1}$ use the supremum bound to the
power $r-2$ and the second line for the remaining square.
This costs $O_r(z^{1-r}2^{(3-r)l/2})$ per range, a summable
series in $l\ge0$.

Set $P[Z]=\sum_{Z\le z<2Z}P_z$ for dyadic Z. By the root count,
$$
       \|P[Z]\|\ll Z^{-\eta},\qquad
       \|\widehat{P[Z]}\|_r\ll_r Z^{1/r-\eta}\quad(r>3).          \tag{5}
$$
Choose $3<r<1/\eta$, and take small s. The sum above
$Z_0=(C/s)^{1/\eta}$ has Fourier supremum at most $s/2$,
taking C large. The rest has $L^r$ Fourier norm
$O_r(Z_0^{1/r-\eta})$. Chebyshev gives (1). Boundedness of
the transform covers larger s and yields membership in
every strong $L^r$ for $r>1/\eta$.

## 2. Smoothing by at least two measures

Consider first two individual pieces with $z\le w$.
By (3) and Plancherel,
$$
   \|P_z*P'_w\|_2
      \ll z^{-1/2}w^{-1}(1+\log(w/z))^{1/4}.                    \tag{6}
$$
Here the second measure may be chosen independently. Indeed
up to frequencies $2w$ take its supremum and integrate the
first square by (3). On successive ranges
$2^l<L_w(|\xi|)\le2^{l+1}$, the second square is bounded by
$O(w^{-2}2^{-l})$. The integral of the first square there is
$O(z^{-1}\sqrt{2^l+\log(w/z)})$. Summing proves (6).

For j pieces order their dyadic scales
$Z_1\le Z_2\le\cdots\le Z_j$, allowing all permutations.
Use (6) for the first two, counting comparable z,w in either
order, then use the mass bounds for the other factors.
Each such convolution has a density and its $L^2$ norm is
at most a constant times
$$
          Z_1^{1/2}(1+\log(Z_2/Z_1))^{1/4}
                           \prod_{i=1}^j Z_i^{-\eta}.
$$
Its $L^1$ norm is at most a constant times the last product.
Summing over every scale except $Z_1=Z$ gives a density
$f_Z$ satisfying
$$
           \|f_Z\|_1\ll Z^{-j\eta},\qquad
           \|f_Z\|_2\ll Z^{1/2-j\eta}.                            \tag{7}
$$
These bounds are on sums of norms, with constants depending
on j. In particular the full density exists in $L^1$.

When $j\eta<1/2$, put $p_*=1/(1-j\eta)$. To bound the
measure where this density exceeds $s\ge1$ in absolute
value, split at $Z=s^{p_*}$. Use the $L^1$ bound on the
tail, the $L^2$ bound on the earlier scales, and Chebyshev.
The two costs are $O(s^{-1}Z^{-j\eta})$ and
$O(s^{-2}Z^{1-2j\eta})$, both $O(s^{-p_*})$. Below one the
$L^1$ bound suffices. This proves the asserted weak endpoint
and all smaller strong exponents by integration. At
$j\eta=1/2$, interpolate in (7) between 1 and 2 before
summing for every exponent strictly below two.

## 3. Higher degrees of smoothing

By (1) the product of j transforms lies in weak
$L^q$, $q=1/(j\eta)$, by testing whether any factor
exceeds the j-th root of the threshold. For $1<q<2$ its inverse
transform lies in weak $L^{q/(q-1)}$. Here is the short
argument. At physical threshold $s\ge1$ split the frequency
function at magnitude $v=(C/s)^{1/(q-1)}$. The part above v
has $L^1$ norm $O(v^{1-q})$, so its inverse transform has
supremum at most $s/2$ when C is sufficiently large.
The part below v has squared $L^2$ norm $O(v^{2-q})$.
Plancherel and Chebyshev give
$O(s^{-2}v^{2-q})=O(s^{-q/(q-1)})$ as required. The $L^1$
density bound again suffices for the lower thresholds.

For $q=1$, boundedness of the Fourier product gives membership
in every strong $L^r$, $1<r\le2$, so Hausdorff–Young and the
$L^1$ bound suffice. For $q<1$ boundedness and the weak
bound give an integrable Fourier product. Fourier inversion
then gives the bounded continuous version. This proves all
the estimates.
