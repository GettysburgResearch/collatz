# Extremal ordinary sites at consecutive odd dates

**Source-qualified written result, conditional on one positive escaping component.** Write \(Ux=(3x+1)/2^{e(x)}\) on odd integers. In the component \(C\), retain the odd sites prime to three. Mark them by an integer date \(J\) with \(J(Ux)=J(x)+1\), the actual corrected height \(H(x)\), and \(F(x)=x/H(x)\). In particular \(H(Ux)=3H(x)/2^{e(x)}\). Forward orbits in the same component have a common future. At every date \(j\), the minimum survival \(f_j=\min_{J(x)=j}F(x)\) is attained at a unique genuine positive integer \(x_j\).

**Priority.** PR222 established the native edge and integer switch formulas (1)–(2), the native exponent bound four, and all-grade reciprocal summability (3), even for more general thresholds in the transport formula. They are reconstructed here to examine the height-layer surplus in (4)–(5) and the explicit finite switch in the residue of 19. The four local Lean roots check finite ingredients of this prior transport. [Existing threshold transport, PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/DYADIC_SUCCESSOR_TRANSPORT.md)

These integer extremizers either follow an actual short-valuation odd edge, or jump past six times the old source. More precisely there exists a unique \(k_j\in\mathbb Z\) satisfying
\[
 H(x_{j+1})=3\,2^{-k_j}H(x_j),\qquad
 0<2^{k_j}x_{j+1}-3x_j\le1.                                      \tag{1}
\]
If \(k_j\ge0\) then \(1\le k_j\le4\) and \(x_{j+1}=Ux_j\). Otherwise, writing \(b=-k_j\ge1\),
\[
 x_{j+1}=3\cdot2^b x_j+r,\qquad
 1\le r\le2^b-1,\quad r\text{ odd}.                               \tag{2}
\]
Every \(x_j\) itself has \(1\le e(x_j)\le4\), independently of which transition (1) takes. Moreover
\[
             \sum_{j\in\mathbb Z}x_j^{-1}<\infty.                  \tag{3}
\]
This is one selected site at *each* date. The chosen sites can change branches at (2).

## Attainment and proof

The date-wise compact survival spectrum from PR224 identifies the closure of the unit survival values at date \(j\) with the union of the actual unit values at dates \(k\ge j\) and the additional point \(1\). Different ordinary unit sites on the component have different survival values. More explicitly their ratio equals their ordinary rational ratio times a power of two and a power of three. Equality requires the unit sites equal by stripping these two primes. The smallest element of the compact set cannot be \(1\). A site at a later date has a unit inverse and this inverse has strictly smaller survival, so the compact minimum is attained at date \(j\). This also gives \(f_j<f_{j+1}\). The same spectrum theorem, or its reciprocal packing proof, gives \(f_j\to1\) as \(j\to+\infty\). [PR224, ordinary survival spectrum](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/ORDINARY_SURVIVAL_SPECTRUM.md)

For every unit target there is a least unit inverse exponent \(e_*\le4\). The eligible exponents without the unit condition have one specified parity. Of the first two with that parity, their inverse sources are \(u\) and \(4u+1\); one is prime to three. Siblings leading to the same parent \(y\) satisfy
\[
       F(u)=F(y)-1/(2^eH(y)).
\]
Consequently \(x_j\) must be the least unit inverse of its own parent, and \(e(x_j)\le4\). Its parent has survival \(F(Ux_j)=f_j+1/(3H(x_j))\). By date-wise minimization,
\[
        0<f_{j+1}-f_j\le1/(3H(x_j)).
\]
The corrected-height ratio of any two sites a single date apart belongs to \(3\cdot2^{\mathbb Z}\) by taking their common future. This proves (1). For \(k_j\ge0\), its middle difference is a positive integer at most one. The oddness of both sites forces \(k_j\ge1\), then supplies the native valuation and the already proved bound four. For \(k_j<0\), clearing the denominator and using oddness gives exactly (2).

In a native transition, \(H(x_{j+1})(f_{j+1}-f_j)=2^{-k_j}\ge1/16\). At a switch this product is the positive integer \(r\) in (2). The survivals are uniformly bounded below on \(C\), by simple-trajectory reciprocal packing or by summing the uniform reciprocal tail plus the finitely many small sites. Thus \(1/x_{j+1}\ll f_{j+1}-f_j\), and telescoping on finite subintervals proves (3).

## Least corrected height and integer recovery

Let \(h_j\) be the smallest corrected height in the unit layer \(J=j\). Each layer is nonempty, since unit inverses reach arbitrary depth and forward images remain units. Bounded height admits only finitely many positive integers (\(x<H(x)\)), so \(h_j\) is attained and \(h_j\to\infty\) in both directions. At a fixed date every corrected height has the form \(2^s h_j\) for \(s\ge0\) integral. The true forward image of a height minimizer and the least unit inverse of a height minimizer in the next layer give
\[
        h_{j+1}=3\,2^{-\kappa_j}h_j,\qquad
        1\le\kappa_j\le4.                                          \tag{4}
\]
Indeed the first gives \(h_{j+1}\le3h_j/2\), and the second gives \(h_j\le16h_{j+1}/3\). Put \(H(x_j)=2^{s_j}h_j\), with \(s_j\ge0\). Then
\[
 k_j=\kappa_j+s_j-s_{j+1},\qquad
 0<2^{\kappa_j}\frac{x_{j+1}}{2^{s_{j+1}}}
          -3\frac{x_j}{2^{s_j}}\le2^{-s_j}.                       \tag{5}
\]
Hence the selected sites give an honest bounded-valuation forward orbit whenever \(s_{j+1}\le s_j+\kappa_j\) throughout a tail. In particular this holds if \(s_j\le1\) throughout the tail. Any transition that fails has \(s_{j+1}\ge s_j+\kappa_j+1\). On a length-\(L\) run with \(\kappa=1\), starting from *any* height minimizer gives \(L\) consecutive actual valuation-one edges: the minimum property forces equality of both heights at each step. Therefore \(2^L\mid x+1\) at its initial ordinary site. This does not require the survival minimizer there to minimize height.

At a switch there are explicit same-height competitors in the new layer. The actual odd successor \(y=Ux_j\) has the same corrected height after multiplying it by \(2^{b+e(x_j)}\) as \(x_{j+1}\). The even site's positive excess over \(x_{j+1}\) is \(2^b-r\). These are genuine members of the same component. The smaller site may select a different future until they merge. I found no proof excluding infinitely many switches or giving a uniform bound \(s_j\le1\), nor a proof ruling out all true positive escapes with valuations bounded by four. Uniform ordinary minimum moments also give no date-wise bound on \(s_j\). [Earlier value-moment and time distinction, §3](https://github.com/GettysburgResearch/collatz/blob/research/optimal-critical-ancestors-20261124/research/optimal-critical-ancestors-20261124/FIRST_PASSAGE.md)

[ExtremalDates.lean](ExtremalDates.lean) checks the unit predecessor in four divisions, the native integer numerator, the strict odd switch-digit bounds, and the exact size of the even partner gap. All four roots compiled locally with Lean 4.36.0 and Std. Their printed axiom lists contain only propext and Quot.sound. The compactness, height-minimization and infinite-sequence statements are written arguments.

## A switch on arbitrarily high finite positive inverse cones

Fix an odd unit target \(y\) and a depth \(d\). Minimize survival up to this one physical target over all its unit ancestors at exactly that depth. For an inverse word with total \(A\), forward intercept \(B\), and source \(u\), one has \(u=2^A(y-B)/3^d\). Thus the extremal source maximizes \(B\). With \(B_0^*(y)=0\),
\[
 B_d^*(y)=\max_{e:u=(2^ey-1)/3\ {\rm unit\ odd}}
         2^{-e}\bigl(1+3 B_{d-1}^*(u)\bigr).
\]
The absolute upper bound \(B_d^*(y)\le(3/2)^d-1\) follows inductively. It makes the branch search finite after the first legal branch. Two different words reaching the same terminal have distinct normalized survival, since equality would equate their odd sources after multiplication by a power of two, and the forward map is deterministic.

For \(y=19\), the depth-three maximizing exponents in backwards order are \((2,4,4)\), with intercept \(313/1024\) and source \(709\). At depth four they are \((4,1,2,1)\), with intercept \(85/256\) and source \(59\). Therefore \(709=12\cdot59+1\) is a switch of the form (2) in a wholly ordinary tree. The exact finite optimization and additional lifts replay in [check_extremal_switch.py](check_extremal_switch.py). Every depth-four word's ternary integrality and final unit condition depend only on \(y\bmod 3^5\), and its intercept depends only on the word. For every positive odd \(y\equiv19\bmod3^5\) the extremizers are therefore the same two words. Their sources are \((1024y-313)/27\) and \((256y-85)/81\), so their switch identity holds identically. The example refutes forced compatibility from the finite inverse cone alone. An infinite escape-component layer includes all sites of a date and its complete future.
