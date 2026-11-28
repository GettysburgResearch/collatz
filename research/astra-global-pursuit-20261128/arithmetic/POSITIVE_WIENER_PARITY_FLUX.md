# Positive ordinary adjoint mass forces a signed singularity at minus one

Let \(Tn=r_n n+b_n\) be the shortcut map, with \((r_n,b_n)=(1/2,0)\) or \((3/2,1/2)\) at even or odd inputs, respectively. An escaping positive orbit exists if and only if a nonzero positive summable sequence \((w_n)_{n\ge1}\) satisfies the ordinary adjoint equation
\[
 w_y=2w_{2y}+\tfrac23{\bf1}_{y\equiv2\ (3)}w_{(2y-1)/3}.             \tag{1}
\]
In the existence direction the sequence can be chosen to have a finite moment \(\sum n^\epsilon w_n\) for some absolute \(\epsilon>0\). This is a *sum* over the incoming edges. Branchwise conformal masses with prescribed ratios on every edge have a different critical summability condition. [PR 221 comparison](https://github.com/GettysburgResearch/collatz/blob/f8602319553c29b7ed11d180369f7ef381fb0c5e/research/astra-nine-hour-resolution-20261128/arithmetic/ORDINARY_CONFORMAL_PRESSURE.md) · [historical unweighted generating-function approach of Berg and Meinardus](https://www.math.uni-rostock.de/math/pub/romako/heft48/berg2.html).

Indeed a positive atom propagates under (1) to each forward state. Around an ordinary cycle the product of the \(r_n\)'s is less than one, by the positive affine offset. Propagating a positive atom around such a lap would increase the lower bound for the same atom by a factor strictly above one. Thus its orbit escapes. Conversely complete a given escaping forward orbit by a backward ray of even lifts of its initial point. All states on this two-ended ordinary raw path are distinct. With \(H(Tx)=r_x H(x)\) the escape amplitude, assign \(1/H(x)\) on this path and zero elsewhere. The respective atoms transport exactly as (1). A simple raw positive segment has \(O(Y^\eta)\) states up to \(Y\), uniformly for some \(\eta<1\). Applying this to finite pieces, then summing octaves, gives \(\sum x^\epsilon/H(x)<\infty\) for \(0<\epsilon<1-\eta\). [Uniform simple-orbit packing](FINITE_CREST_CLASSES.md).

There is also an ordinary law positive at *every ternary unit* of a specified escape component. Let \(d(u)\) be its natural odd-source precursor density at an odd unit and set it to zero at other odd integers. For \(u\) odd and \(a\ge0\), put
\[
       m(2^a u)=\sum_{e\ge a+1:\ I_eu\ {\rm odd\ unit}} d(I_eu),
                      \qquad w_x=m(x)/H(x)\quad(x\in C),             \tag{2}
\]
with zero weights outside \(C\). At \(a=0\) the sum equals \(d(u)\) by the natural first-parent law. It is positive at each unit \(u\) and every \(a\), since arbitrarily large legal unit gaps exist. At a ternary nonunit the sum is empty. The two raw incoming terms of \(m(y)\) partition its gap sum into its first term and its tail, so (1) follows after homogeneous rescaling. To prove fractional summability, take any finite set of positive-mass sites and one common later odd unit \(z\). Under the natural inverse ray law from \(z\), expand each odd gap into raw steps. The probability of seeing any of those sites \(x\) is exactly \(m(x)/d(z)\), by the disjoint gap cylinders in (2). The uniform simple-path sum of \(x^{\epsilon-1}\) then bounds the finite partial moment by \(C d(z)\), uniformly in the finite set. At odd units the uniform precursor floor gives \(w_u\gg u^{-2}\) using \(H(u)\ll u\). [Natural law and unit floor](https://rstation.ai/problems/collatz/papers/12/v1) · [unit floor stated explicitly in Weaver 202/v1, input 1](https://rstation.ai/problems/collatz/papers/202/v1).

## An every-scale positive-sign restriction

Normalize any nonzero law in (1) by \(\sum w_n=1\) and let \(W(z)=\sum_{n\ge1}w_nz^n\), an analytic Wiener series on the disk. The coefficient equation is equivalent to
\[
 W(z^2)=W(z)+W(-z)+\tfrac z3\,[W(z^3)-W(-z^3)].                     \tag{3}
\]
In particular its odd mass is \(3/4\) and \(W(-1)=-1/2\). Set
\[
       U(s)=1-W(e^{-s}),\qquad V(s)=W(-e^{-s})+1/2.
\]
Then \(U(s)\) is nonnegative, \(U(s)/s\) is decreasing in \(s\), and \(V(s)\) is the odd part of the deficit \(U\) minus its even part. For a law with a finite positive fractional moment and \(0<\eta<1/3\),
\[
 \begin{split}
 \int_\eta^{3\eta}\frac{V(s)}{s^2}\,ds
     &=\tfrac12\log(1/\eta)+2\int_\eta^{2\eta}\frac{U(s)}{s^2}\,ds
                                 -\int_\eta^{3\eta}\frac{U(s)}{s^2}\,ds+O_w(1)\\
     &\ge \tfrac12\log(1/\eta)
             +\log(4/3)\frac{U(2\eta)}{2\eta}-O_w(1).                \tag{4}
 \end{split}
\]
Hence even the radial estimate \(V(s)=o(s\log(1/s))\) at minus one would exclude such a law. Only a signed parity transform is tested. Finite first moment would also exclude it immediately by the strictly positive odd drift of \(n\) in (1), but (4) does not require finite first moment or regular variation.

To verify (4), expand (3) as
\[
 U(2s)-U(s)-\tfrac13 U(3s)
   =-V(s)+\tfrac13 V(3s)+\tfrac12(1-e^{-s})
             -\tfrac13(1-e^{-s})[U(3s)+V(3s)].                       \tag{5}
\]
Integrate (5) with weight \(s^{-2}\) on \([\eta,1]\) and change variables at factors two and three. The upper endpoint integrals are bounded. The last term is integrable at zero since \(|V|\le U=O_w(s^{\min(\epsilon,1)})\). The first equality follows. For the lower bound, the two \(U\) integrals reduce to the difference over \([\eta,2\eta]\) and \([2\eta,3\eta]\). The decreasing function \(U(s)/s\) is respectively above and below its value at \(2\eta\), giving the indicated coefficient. With an arbitrary finite law the last integral is \(o_w(\log(1/\eta))\), still preserving the positive leading term.

## The same flux on a single true forward orbit

On any fixed escaping forward path \(x_t=T^t x_0\), now assign unnormalized \(w_{x_t}=H(x_t)^{-1}\), with zero elsewhere and no backward ray. Define \(U=\sum w_n(1-e^{-sn})\) and \(V=\sum(-1)^{n+1}w_n(1-e^{-sn})\). The first equality and inequality of (4) now hold with **\(2\log(1/\eta)\)** in place of \(\tfrac12\log(1/\eta)\), independent of the starting integer and its amplitude. Indeed (3) for the forward-only series has the additional source \(z^{2x_0}/H(x_0)\) on the right. With odd mass \(O=\sum_{t:x_t\ {\rm odd}}1/H(x_t)\), the forcing terms in (5) become \(\tfrac23 O(1-e^{-s})+(1-e^{-2s x_0})/H(x_0)\). Their linear coefficient is \(\tfrac23 O+2x_0/H(x_0)=2\), since \(F(Tx)-F(x)=1/(3H(x))\) on odd departures, zero on even departures, and \(F=x/H\to1\) forward. This retains the exact ordinary initial source; deleting it would change the coefficient.

The inequality gives a radial signed excess in every frequency band tending to the origin at the parity character. Relative to \(U(2\eta)/(2\eta)\), the excess also includes the positive \(\log(4/3)\) term. It can be carried by the selected forward orbit even though a typical backwards natural ray has fair raw bit frequencies. No upper parity cancellation of the needed size on this ordinary moving-height occupation is proved here. The reciprocal *defect* clock on a single forward history uses a different weight and a different test window. [Concurrent PR 221, reciprocal defect clock](https://github.com/GettysburgResearch/collatz/blob/96b55be5efe90dfdae0892a2e49de6b287ae8b8b/research/astra-nine-hour-resolution-20261128/arithmetic/RECIPROCAL_DEFECT_CLOCK.md).

For two calibrations, the signed-interior series \(\sum_{k\ge0}2^{-k}(z^{10\cdot2^k}-3z^{3\cdot2^k})\) solves (3). Its two incoming flows at 5 cancel. On the signed integers with the usual positive additive Collatz rule, put mass \(3/4\) at \(-1\) and \(2^{-k}/4\) at \(-2^k\), \(k\ge1\). This is an honest positive adjoint probability supported entirely on negative integers. Its generating series in the *absolute* exponents satisfies (3) with \(z^{-1}/3\) replacing \(z/3\). Its parity deficit is \(-s\log(1/s)/(4\log2)+O(s)\): the even dyadic terms up to \(2^k\le1/s\) each contribute \(s/4+O(s^2 2^k)\), and the remaining tail is \(O(s)\). Thus positivity of frequency support and the sign of the affine additive term enter the ordinary logarithm in (4).
