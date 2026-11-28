# Exact binary cylinders and an arbitrary finite collection of extra positive cycles

This calibrates the inference from real integer capture to one positive integer basin. Use the [LSW interpolation and the coordinator's bounded perturbation](../REAL_ABSORPTION_PERTURBATION_CONTROL.md). The canonical entire map \(G\) restricts to the shortcut Collatz rule at the integers and satisfies
\[
 G'(x)=\sin(\pi x)B_0(x),\qquad B_0(x)=\pi(x/2+1/4)+2\sin(\pi x).
\]
All the constructions below change the integer rule. They give controls for the full-basin conclusion, with no claim of escape under a cylinder-preserving perturbation.

## A two-cycle calculation with the coordinator's same bump

Put \(C(x)=(1-\cos\pi x)(1+\sin(\pi x/2))/4\). Then \(G+2C\) adds two to the ordinary shortcut image exactly on the class \(1\bmod4\). Its positive cycles include \(1\to4\to2\to1\) and \(5\to10\to5\). On odd inputs having the same residue modulo four the perturbation cancels in differences. Across the two odd classes the native image difference is odd and the perturbation difference is even. Thus for any two distinct odd integer inputs the valuation of their image difference is exactly one below the valuation of their difference. The even branch has the same property. This is sufficient for the literal parity-word bijection at every precision, as verified in general below.

The derivative bracket of \(G+2C\) adds \((\pi/4)(2+3\sin(\pi x/2))\) to \(B_0\). Its lower bounds are \(5\pi/4-2\) on \([1,2]\) and \(\pi-2\) above two. Hence all positive integer cells are monotone onto the intervals between their endpoint images. The bounded perturbation also retains the leading high real profile and its negative mean logarithmic ratio.

## Preserving any fixed finite check and the standard cycle

Fix a positive ordinary cutoff \(M\). Choose any even \(R\ge4\) with \(q=2^R\) and \(r=(q-1)/3>\max(M,2)\). Given any finite nonempty list of distinct integers \(L_i\ge R\), there is a real entire perturbation \(F=G+P\) with all the following properties.

* The real restriction of \(P\) and each of its fixed-order derivatives are bounded. All positive integer edges through \(M\), and the ordinary cycle through one, agree with \(G\).
* At each precision \(t\), the first \(t\) parity departures under the new integer rule give a bijection from integer residues modulo \(2^t\) to binary words of length \(t\).
* Every positive integer is a quadratic critical point. Every positive unit interval is monotone onto the full interval between the two integer endpoint images. The leading high-cell profile and its negative mean logarithmic ratio agree with \(G\). The high real Schwarzian is negative away from the critical points.
* In addition to the cycle through one, there are disjoint positive integer cycles of lengths \(L_i\), each entirely above \(M\). Each attracts an open neighborhood. In particular any finite list of checked integer edges and the standard cycle can coexist with several positive real and integer basins under these shared conditions.

For the integer rule let \(K\) be a positive odd common multiple of all \(2^{L_i}-3\) satisfying \(K\equiv1\pmod q\). Such multiples are arbitrarily large by the Chinese remainder theorem. Set
\[
 D=(K-1)/2,\qquad F(n)=T(n)+D\,\mathbf1_{n\equiv r\pmod q}.
\]
Take \(K>1\), so \(D>0\). Every even still halves, and the first positive modified source is \(r>M\). The odd integers \(m_i=K/(2^{L_i}-3)\) all satisfy \(m_i\equiv r\pmod q\), since \(2^{L_i}-3\equiv-3\pmod q\) and \(-3r\equiv1\pmod q\). In particular \(m_i\ge r\). Direct substitution gives
\[
                  F(m_i)=2^{L_i-1}m_i.
\]
The following \(L_i-1\) halvings return to \(m_i\). Each such cycle has exactly one odd site, and those odd sites are pairwise distinct. This proves both exact length and disjointness.

For the cylinder claim, on a same-parity pair at binary distance of valuation \(h\ge1\), the native difference has valuation \(h-1\). If the added terms differ, then \(h\le R-1\), and \(D\) is divisible by \(2^{R-1}\). The valuation of the new difference therefore remains exactly \(h-1\). It follows that two inputs congruent modulo \(2^t\) have equal first \(t\) bits. Conversely a difference of valuation \(h<t\) produces equal bits for exactly the first \(h\) departures, because its valuation drops by one at each of those shared-parity steps. The induced finite map is injective, and the two sets each have \(2^t\) elements.

## Entire interpolation with all positive cells monotone

Use the real nonnegative \(q\)-periodic trigonometric polynomial
\[
 J(x)=\left[\frac{\sin(\pi(x-r))}{q\sin(\pi(x-r)/q)}\right]^2,
\]
where the removable values are filled in. The geometric-series formula for the sine ratio proves the entire trigonometric-polynomial assertion. On the real line \(0\le J\le1\), with equality to one precisely at \(r+q\mathbb Z\), by the triangle-inequality equality case in the geometric sum. At all other integers it has a double zero, and at its unit maxima its derivative vanishes as well. Thus \(J'/\sin(\pi x)\) extends to a bounded smooth periodic function.

On the two unit intervals adjacent to a center \(r+qk\), \(J\) increases on the left and decreases on the right. For the right interval this follows from strict decrease of \(u\cot u\) on \((0,\pi)\) applied to the logarithmic derivative of the sine ratio, and the left follows by symmetry. Every center is odd, so \(J'/\sin(\pi x)\ge0\) on these intervals. On the closed region of a period outside their interiors, \(J\le\rho<1\). If \(B=\|J'/\sin(\pi x)\|_\infty\), take a positive integer \(p\) large enough that
\[
                     Dp\rho^{p-1}B<3\pi/4-2.
\]
Then \(P=DJ^p\) gives the desired integer samples. On the central intervals it adds a nonnegative derivative bracket. Elsewhere the absolute bracket change is less than \(3\pi/4-2\), while \(B_0(x)\ge3\pi/4-2\) for \(x\ge1\). The full bracket is consequently positive everywhere on that ray, including its continuous values at the integers. Critical points are quadratic and cells are monotone. The images of the integer endpoints lie in \([1,\infty)\), proving forward invariance of that interval.

The full derivative bracket is \(\pi x/2+O(1)\) with a smooth bounded periodic remainder and bounded derivatives. Thus \((\log|F'|)''=-\pi^2/\sin^2(\pi x)+O(1/x)<0\) for large positive nonintegers, and the Schwarzian, which subtracts another nonnegative half-square, is negative there. Boundedness of \(P,P'\) preserves the same rescaled high-cell profile and the limiting mean log ratio \(\log((2+\sqrt3)/4)\). Each indicated finite cycle has vanishing return derivative and therefore attracts an open neighborhood. This construction claims the stated geometric conditions. It does not require an almost-everywhere integer capture theorem for the perturbed maps.

## What the size of a cylinder-preserving perturbation controls

For any positive-integer self-map \(S=T+\delta\), its literal parity-word bijection at every binary length is equivalent to the binary 1-Lipschitz condition on the integer-valued difference
\[
       v_2(\delta(n)-\delta(m))\ge v_2(n-m)\qquad(n\ne m),
\]
with \(v_2(0)=+\infty\). The sufficient direction is the same distance-drop argument above. For necessity let \(h=v_2(n-m)\ge1\). The \(S\)-parity words of \(n,m\) agree for exactly \(h\) departures by the length-\(h\) and length-\(h+1\) bijections. Their images therefore share exactly \(h-1\) bits, forcing \(v_2(Sn-Sm)=h-1\) by the same equivalences. The native images also have difference of valuation \(h-1\). Subtracting these two differences gives divisibility by \(2^h\). The case \(h=0\) is automatic.

Consequently a bounded such difference of diameter \(B=\sup\delta-\inf\delta\) is periodic on positive inputs modulo any power of two \(Q>B\). Congruent inputs have differences of \(\delta\)-values divisible by \(Q\), while their absolute difference is at most \(B\). Thus agreement with the native rule on a full period of this size forces agreement everywhere. The perturbation bound in the construction depends on the cutoff and the prescribed lengths. A quantitative absorption argument tying a common perturbation bound to its verified low range is outside this control.

There is a pointwise version. If \(\delta(1)=0\) and the first nonzero integer change is at \(n\ge2\), compare with \(m=n-2^h\ge1\) for \(h=\lfloor\log_2(n-1)\rfloor\). Then \(\delta(m)=0\) and \(2^h\mid\delta(n)\). In particular \(|\delta(n)|\ge2^h>(n-1)/2\). A cylinder-preserving rule agreeing at one and having \(|\delta(n)|\le(n-1)/2\) everywhere is exactly the native rule.

Equivalently, the shortcut Collatz rule is the unique positive-integer map \(S\) with \(S(1)=2\), bijective parity cylinders, \(S(n)<n\) at every even \(n\), and \(n<S(n)\le2n\) at every odd \(n>1\). The integer ranges in this statement are exactly the preceding half-width bounds around \(T(n)\). An independently terminating symbolic model satisfying these coarse order conditions would therefore prove ordinary convergence. The assumed model is a remaining construction problem.

## An additional cycle can lie far above the perturbation norm

Fix \(M\) and \(A>0\). One can also arrange an extra positive integer cycle all of whose states exceed \(A\|P\|_{L^\infty(\mathbb R)}\), retaining agreement through \(M\), exact parity cylinders, and the stated real geometry. This addresses small relative perturbation *on the new orbit*. The first changed input elsewhere remains subject to the preceding lower bound.

Take a large positive \(t\), let \(s=\lfloor t\log_3 2\rfloor\), and use the periodic mechanical bits \(b_j=\lfloor(j+1)s/t\rfloor-\lfloor js/t\rfloor\). Any consecutive factor of length \(h\le t\), including one across the cut, has at least \(hs/t-1\) ones. Its homogeneous shortcut gain is consequently at least
\[
        3^{-1}(3^s/2^t)^{h/t}\ge1/9.
\]
The complete gain \(a=3^s/2^t\) belongs to \((1/3,1)\). The affine return map for each cyclic shift has positive fixed point \(z_i\), equal to its affine offset divided by \(1-a\). The offset is the sum of one half times each of the \(s\) suffix gains following an odd departure. Hence \(z_i\ge s/18\) at every phase. These points have odd denominators dividing \(2^t-3^s\) and follow the prescribed parity bits. Indeed a first invalid parity would introduce a binary denominator that could never disappear on the remaining proposed steps before return. Applying the affine letters cyclically identifies the successive fixed points. Repetition of a shorter primitive word is harmless here.

Choose \(s/18>\max(M,2,A)\). Every \(z_i\) is then distinct from each integer in \([1,\max(M,2)]\). Take a common binary precision \(R\ge4\) separating these finitely many pairs in \(\mathbb Z_2\). Let \(E\) be the set of residues of the odd \(z_i\) modulo \(q=2^R\). Choose a positive multiple \(d>1\) of \(2^t-3^s\) congruent to one modulo \(q\), and set \(D=(d-1)/2\). Add \(D\) to the native rule exactly on \(E\). Each \(n_i=dz_i\) is a positive integer in the residue of \(z_i\). At an odd phase its modified image is \((3n_i+d)/2=dT(z_i)\), and at an even phase it halves. Thus the \(n_i\) form a positive cycle. All selected residues avoid the prescribed low inputs. Since \(2^{R-1}\mid D\), the same valuation proof gives all binary cylinders.

For each distinct center \(r\in E\) take the preceding cardinal bump \(J_r\). Use \(P=D\sum_{r\in E}J_r^p\). Every center is odd, so the interiors of their central pairs of unit intervals are disjoint. At each real input at most one summand contributes a central derivative bracket, which is nonnegative. All other bracket contributions are collectively bounded in absolute value by \(|E|Dp\rho^{p-1}B\) with \(B<\infty\), \(\rho<1\), from the single-bump estimates. A sufficiently high \(p\) preserves strict monotonicity on all positive cells. On the real line the identity \(\sum_{r=0}^{q-1}J_r(x)=1\) follows by expanding the squared modulus of the normalized length-\(q\) geometric sum and using orthogonality over its translates. Since \(0\le J_r^p\le J_r\), the supremum of \(P\) is exactly \(D\), attained at each selected center. All the cycle sites satisfy \(n_i/\|P\|_\infty\ge ds/(18D)>s/9>A\). The limiting drift and high Schwarzian statements follow as before.
