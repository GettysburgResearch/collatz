# A Maxwell law for the local mass of an ordinary correction measure

**Proposed written theorem.** Fix a positive odd integer b prime to 3.
Use the shortcut map T, and for each x that hits b write \(l(x),q(x)\)
for the first-hit date and the odd count before it. Let \(\lambda\)
be the **unnormalized** ordinary limiting measure of
\[
               z(x)=\log_2 x+\gamma q(x)-l(x),
                   \qquad \gamma=\log_2 3 .
\]
This is the real log residual at b. Its total mass is the natural
density \(d=d(b)>0\) of starts that visit b. Only first visits
are used, even at a periodic b. Equivalently \(z=\log_2 b-B/\log 2\),
where B is the sum of \(\log(1+1/(3y))\) over odd departures before
the visit. See [PR215, the ordinary law and its smooth approximation (3)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase7/UNTRIMMED_RENYI_ENERGY.md).
At a nonperiodic b this is also the image of \(d\,\mu_b\) of
[DENSITY](DENSITY.md) under \(R\mapsto\log_2(b(1-R))\).

Write \(\mu=1-\gamma/2,\ c=\mu^{3/2}\). Sample Z from \(\lambda/d\).
As \(r\downarrow0,\ n=\log_2(1/r)\), for every finite list of bounded
real intervals I,
\[
   \boxed{\qquad
      \left(Z,\ \left(\frac{\lambda(Z+rI)}{r\sqrt n}\right)_I\right)
          \ \Longrightarrow\ (Z,\ (|I|\,M)_I),\qquad
      \Pr(M\in du)=\frac{4c^3}{\sqrt\pi}\,
                      u^2 e^{-c^2u^2}\mathbf1_{u>0}\,du .
          \qquad}                                                   \tag{1}
\]
Here M is independent of Z. Thus the local shape in these coordinates
is flat in probability, with a random amplitude following a Maxwell
distribution. The amplitude is the **same** for all the intervals
at one scale. This is a convergence in law at a typical point, not
an almost-sure limit of the densities. The independence permits
any fixed absolutely continuous change to the sampling probability.

We use [COALESCENCE §§1–3,5](../marks/COALESCENCE.md), in particular
its result on exact equality of two integer clocks. The angular
spectrum theorem for labels on *different* surviving particles
is unnecessary. The point of this proof is to replace the very small
interval probabilities by an integer-valued counting function in
mean absolute error, before asking about its typical size. All large
counts outside a finite clock window will be handled in first moment
alone.

## 1. A density made of unit contributions

Take \(m=n+n^{1/4}\), v uniform on \([0,1)\) and
\(x(v)=\lfloor 2^{m+v}\rfloor\). On a hit use the real number
\[
                   z_m(v)=m+v+\gamma q(x(v))-l(x(v)).
\]
Take the pushforward of the restricted Lebesgue measure on v, without
normalizing it. Its density \(D_m\) exists: on each integer cell
\(v\mapsto z_m(v)\) is translation by a constant. Its value a.e. is
precisely the number of preimages, since at each m only finitely many
cells occur. The mass tends to d by ordinary density. The difference
from \(z(x(v))\) is \(O(2^{-m})\), so all these measures have a common
compact support by the simple-path reciprocal estimate.

For each fixed real \(C>0\) we have
\[
        \sup_{|h|\le Cr}\|D_m(\cdot+h)-D_m\|_1=o(1).                 \tag{2}
\]
Indeed translating the source coordinate v by h costs \(O(|h|)\)
at the seam. If the two inputs have the same pair of first-hit
clocks, their pushforwards differ by exactly h, and if both miss
there is no contribution. For any fixed v all inputs produced by
these shifts are within \(O_C(2^{m-n}+1)\) integers of \(x(v)\).
By [PR222, mixed families (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md),
on a fair tape the whole family of additive shifts about the base
joins with common odd count by \(\lfloor m/3\rfloor\) dates except
with probability \(O_C((1+m-n)/\sqrt m)=o(1)\). This tests only
that many low bits, so complete periods and the bounded ratio of
log-uniform to uniform weights give the same conclusion here.
All inputs stay above b by the halving bound. Thus the pair of
clocks or miss status agrees on the successful inputs. Integrate
against arbitrary tests of absolute value at most one to get (2).

For every fixed bounded interval I of positive length,
\[
           \left\|\frac{\lambda(\cdot+rI)}{r|I|}-D_m\right\|_1=o(1).
                                                                         \tag{3}
\]
Compare first with the box average of \(D_m\) by duality. Convolution
of a test bounded by one with the unit-mass box gives a bounded
function of Lipschitz constant \(\le2/(r|I|)\). Apply the cited
smooth approximation (3) of PR215 with \(X=2^m\) and test Lipschitz
bound \(O_I(2^n)\), including the fixed change of log coordinate.
Its \(\log(X/T)\) grows like \(n^{1/4}\). The sharp log-uniform
source weight is permitted at the cost of an \(o(1)\) error:
approximate the density \(1/(u\log 2)\) on \([1,2)\) in \(L^1\)
by fixed smooth probability densities supported inside \((1,2)\),
apply the estimate for each, then take the approximation error
to zero. The integer log cell weights differ from their left-end
values by \(O(2^{-m})\) in total. The small fractional change in
\(z_m\) costs \(O_I(2^{n-m})\). This proves the first comparison.
The averaged \(D_m\) can be unsmoothed by (2), proving (3).

## 2. Counting the partners of a sampled preimage

The law of the count of interest is initially **size biased**:
sample v on a hit and evaluate \(D_m(z_m(v))\). Set
\(v_k=\{v+k\gamma\},\ j_k=\lfloor v+k\gamma\rfloor\).
Except on the null set of cell boundaries, every other preimage is
exactly one such \(v_k\) satisfying
\[
 \begin{gathered}
       x(v_k)\to b,\quad k+q(x(v_k))=q(x(v)),\\
                         j_k+l(x(v_k))=l(x(v)).                      \tag{4}
 \end{gathered}
\]
This follows by subtracting the real formulas for \(z_m\).
Each qualifying integer gives a distinct preimage by irrationality.
In particular k=0 counts the sampled point. No approximate agreement
of grades was used.

Let \(D_{m,A}^*(v)\) count just \(|k|\le A\sqrt m\) in (4).
On misses define this count as zero. For any fixed \(j\ge1\)
and bounded continuous function f,
\[
 \begin{split}
 &\lim_{m\to\infty}\int_{x(v)\to b} f(z_m(v))
          \left(D_{m,A}^*(v)/\sqrt m\right)^j dv\\
 &\quad=\int f\,d\lambda
    \int_{[-A,A]^j} \operatorname{erfc}\!\left(
       c(\max(0,t_1,\ldots,t_j)-\min(0,t_1,\ldots,t_j))\right)dt.     \tag{5}
 \end{split}
\]
For \(f=1\), expand the power. Each tuple of k's uses exactly (2)
and (10) of COALESCENCE, with the additional arm of index zero.
The convergence is uniform on the box when the continuous limit
is evaluated at the actual scaled indices, by compactness and
the statement along every convergent sequence. Take Riemann sums.

Here is why one may also include f. In COALESCENCE §2, on the
one-cluster event the test can be read on the representative
landing state. On the true path the correction accumulated before
the landing is \(O(m2^{-N})\) on the high-probability event (3)
there, with \(N=\lfloor\kappa m\rfloor\). Before the ensuing
synchronous join both the true and representative paths stay
above \(2^{N/2}\) for large m, so the two further corrections
are \(O(m2^{-N/2})\). The joined suffix is identical. Thus uniform
continuity permits substitution of the representative residual.
The same reasoning applies to each rounded ideal grade chosen
in (9) there. On integrating its uniform phase, the limit of this
weighted hit test is \(\int f\,d\lambda\), by ordinary convergence
and partial summation on the log octave, uniformly in the shift.
All bin and equality errors are unchanged up to a bounded factor.
On the event of different clusters, (4) for the full tuple has
vanishing probability. This proves (5), and the statement for power
zero follows by the ordinary law.

## 3. The limiting width

Let \(L,R\ge0\) have joint upper tail
\[
                \Pr(L>s,R>t)=F(s+t),\qquad
                F(u)=\operatorname{erfc}(cu),\quad s,t\ge0 .
\]
This is a probability law: its density on the positive quadrant is
\(F''(s+t)=4c^3(s+t)e^{-c^2(s+t)^2}/\sqrt\pi\), with unit integral.
The integral in (5) is the j-th moment of
\(M_A=\min(A,L)+\min(A,R)\), by integrating the membership
indicators of \(t_i\) in \([-L,R]\). All the normalized truncated
counts are bounded by \(2A+1\). Polynomial approximation on compact
sets therefore proves joint weak convergence with \(z_m\), with
the indicated independent limiting variables.

To remove the cutoff, let \(D_m^0\) count only preimages with
\(|q-m/(2\mu)|\le A\sqrt m/2\). The omitted density integrates to
a quantity whose limsup tends to zero as A grows by
[COALESCENCE (7)](../marks/COALESCENCE.md). On sampling v in this
central window, every other central preimage is counted by
\(D_{m,A}^*\). For any fixed \(\epsilon>0\), the sampled probability
without normalization that
\[
           D_m(z_m(v))-D_{m,A}^*(v)>\epsilon D_m(z_m(v))
\]
is at most \((1+\epsilon^{-1})\int (D_m-D_m^0)\): discard the
noncentral samples, then use Markov's inequality under density
\(D_m\) on the relative omitted fraction. Thus the relative error
vanishes in probability in the successive limits. The truncated
limiting variables are bounded by \(L+R\), so this also gives
tightness for the full scaled count and convergence in distribution
to \(M=L+R\). Integrating the joint density along the segment of
length u in the first coordinate gives exactly the density in (1).
We have proved
\[
       (z,D_m(z)/\sqrt n)\ \Longrightarrow\ (Z,M)
            \quad\text{under normalized }D_m(z)\,dz.                \tag{6}
\]
We used \(\sqrt{m/n}\to1\). No bound on the maximal first-hit
time of integers in the octave is needed.

## 4. Returning to the singular sampling law

If \(U_r\ge0\) and \(\|U_r-D_m\|_1=o(1)\), then under the law in
(6) the ratio \(U_r/D_m\) tends to one in probability: integrate the
absolute error divided by \(D_m\) against that density. By tightness
we can therefore replace the second coordinate in (6) by
\(U_r(z)/\sqrt n\) with vanishing error in probability. This works
for every fixed finite list of such functions.

Take \(Z\sim\lambda/d\) and add to it an independent shift uniform
on \([-\epsilon r,\epsilon r]\), giving \(Z'\). Its law is within
\(o(1)\) in total variation of the normalized density \(D_m\), by
(3). Fix finitely many intervals I. With \(I^+\) enlarged and
\(I^-\) contracted by \(\epsilon\) at both ends,
\[
       \lambda(Z'+rI^-)\le\lambda(Z+rI)\le\lambda(Z'+rI^+).
\]
For nondegenerate intervals take \(\epsilon\) smaller than half
the shortest length. By (3) and the preceding ratio argument,
each bounding quantity divided by \(r\sqrt n\) differs in probability
by \(o(1)\) from \(|I^\pm|D_m(Z')/\sqrt n\). The same random
amplitude occurs in every bound. Now let \(\epsilon\) decrease,
using tightness and \(|Z'-Z|\le\epsilon r\). Degenerate intervals
are covered by the upper bound alone. This proves (1). Since
continuous functions on a fixed compact set are dense in \(L^1\)
of any finite Borel measure there, the assertion about changes in
sampling law follows by approximation of its Radon–Nikodym density.

## 5. Consequences

**Arbitrary translated grids.** In any grid of mesh r, let \(J_r(Z)\)
be the box containing Z. Jointly with the location,
\(\lambda(J_r(Z))/(r\sqrt n)\) has the same limiting independent
law as M. Indeed the endpoints relative to Z are in \([-1,1]\),
one unit apart after scaling. Sandwich these random intervals by
finitely many deterministic inner and outer intervals of length
arbitrarily close to one, using (1) for the whole list at once.
The same argument works uniformly for intervals of length bounded
above and bounded below away from zero inside any fixed compact
range of relative positions.

**Exact low moments.** Set \(g=1-H_2(\log_3 2)+1/351\) as in
[PR215, untrimmed energy (1)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase7/UNTRIMMED_RENYI_ENERGY.md).
For every \(1<p<1+g\) the grid conclusion and that input give
\[
 \lim_{r\downarrow0}
   \frac{\sum_{J}\lambda(J)^p}{(r\sqrt{\log_2(1/r)})^{p-1}}
    = d\,\mathbb E M^{p-1}
    = d\,\frac{2\,\Gamma((p+2)/2)}{\sqrt\pi\,c^{p-1}}.              \tag{7}
\]
The PR215 bound at any strictly larger permitted exponent gives
uniform integrability, unchanged under a fixed affine change of
coordinates. Integrate the Maxwell density. For all \(p>1\) the
right-hand side is a lower bound for the liminf by truncation.
We do not assert uniform integrability for the second moment sum.

**Local rigidity on overlaps.** Suppose \(\lambda_1,\lambda_2\)
are two such unnormalized log measures. Let \(\phi\) be a \(C^1\)
diffeomorphism on an open interval in the real coordinate. Restrict
to that interval and its image as needed. On their common part,
\[
 \boxed{\quad
      \frac{d(\phi_*\lambda_2)}{d\lambda_1}(z)
                   =\frac1{|\phi'(\phi^{-1}z)|}.
              \quad}                                               \tag{8}
\]
Precisely, take the Radon–Nikodym derivative of the absolutely
continuous part and restrict to where it is positive and finite.
On any subset of positive \(\lambda_1\) mass in this region, the
sampling probability proportional to the restricted \(\lambda_1\)
is also absolutely continuous with respect to \(\phi_*\lambda_2\).
At almost every such point, the ratio of the masses in centered
intervals of length r converges to this derivative by differentiation
of measures. By (1) and the independence from location, the rescaled
\(\phi_*\lambda_2\) mass there has limiting conditional law
\(M/|\phi'(\phi^{-1}z)|\) given z. This uses the simultaneous
interval assertion, approximating the inverse derivative on compact
subintervals by a finite mesh, then exhausting the domain.
The same rescaled mass is the product of the converging ratio and
the rescaled \(\lambda_1\) mass. Its limiting conditional law
is therefore the derivative of measures times M. To justify
multiplying by a measurable function of z use truncation and
approximation in probability by continuous functions, with
tightness of the rescaled masses. The two positive scales must
agree almost everywhere, since the law of M changes under every
nonidentity positive dilation. This proves (8).

In particular for translations in log coordinates the two measures
agree on their common part, even when their total masses differ.
Under any sampling law absolutely continuous with respect to both,
their normalized local amplitudes then differ by \(o_{\Pr}(1)\).
A common part can actually occur for related target sites and a
specific translation supplied by the forward path. The result
neither asserts arbitrary mutual singularity nor eliminates the
possibility of an escaping orbit.
