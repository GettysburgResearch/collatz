# Physical coalescence along an arbitrary integral polynomial

**SOURCE-QUALIFIED written theorem.** The shortcut map is
\(T(x)=x/2\) on even integers and \((3x+1)/2\) on odd integers.
Write \(J_t(x)\) for the number of odd departures in the first \(t\) steps.
Fix a degree \(D\ge1\). Let \(F\in\mathbb Z[U]\) have degree \(D\),
leading coefficient \(a\ne0\), and put \(w=v_2(Da)\). All lower
coefficients may vary arbitrarily with the sampling interval or clock.
Let \(s\ge0,d\in\mathbb Z\), where \(s\) is integral.
Except on a set of binary input classes modulo \(2^t\) of proportion

\[
 \ll_D \min\left(1,{1+w+s+\sqrt{\log(2+|d|)}\over\sqrt{t}}\right),
 \qquad t\ge1,                                                    \tag{1}
\]

**every** integer lift \(n\) with positive starts satisfies

\[
 T^t(F(n))=T^t(3^sF(n)+d),\qquad
 J_t(F(n))=s+J_t(3^sF(n)+d).                                      \tag{2}
\]

Thus at \(s=0\) both the actual state and the entire odd count agree.
The bound is uniform in the location of any full input block. For an
interval of length \(P\ge2^t\) one can cover by at most
\(\lceil P/2^t\rceil\) complete blocks, with at most a factor of two
in the relative bound. Monic polynomials have \(w=v_2(D)\), even
when they or their derivatives have repeated roots.

## Binary cylinders above a polynomial critical residue

Give the input \(U\) the uniform binary digits of \(\mathbb Z_2\).
This device counts finite residue classes. For \(V=v_2(F'(U))\)
and \(D\ge2\), set \(e=D-1\). For integral \(j>w\),

\[
 \Pr(V\ge j)\le e\,2^{-\lceil(j-w)/e\rceil}.                       \tag{3}
\]

Indeed set \(l=\lceil(j-w)/e\rceil\). If that event occupied
\(e+1\) distinct residues mod \(2^l\), take ordinary distinct
representatives \(x_0,\ldots,x_e\) realizing
\(F'(x_i)\equiv0\pmod{2^j}\); every occupied residue has one, as
the congruences are finite. Rational Lagrange interpolation gives

\[
 Da=\sum_{i=0}^e F'(x_i)/\prod_{h\ne i}(x_i-x_h).
\]

Each denominator has valuation at most \(e(l-1)<j-w\). Every
summand has valuation strictly greater than \(w\), contrary to the
left side. This proves (3) with no conditions on the roots.
For \(D=1\), \(V=w\) identically. In particular
\(\mathbb E V\le w+C_D\) in either case and \(\Pr(V=\infty)=0\).

Condition on a residue \(U=r\bmod 2^{v+1}\) where \(v_2(F'(r))=v\).
This fixes \(V=v\). Write \(U=r+2^{v+1}u\), with \(u\) fresh uniform.
The integer polynomial Taylor expansion has the exact form

\[
 F(r+2^{v+1}u)=F(r)+2^{2v+1}\,[c u+2Q(u)],\quad
 c=2^{-v}F'(r)\text{ odd},\quad Q\in\mathbb Z[u].                    \tag{4}
\]

For distinct integers \(u,u'\), the difference of the bracketed
polynomial is \((u-u')(c+2k)\) for some integer \(k\). The bracket
therefore permutes each ring \(\mathbb Z/2^h\mathbb Z\) and preserves
the uniform law. In particular \(F(U)=2^k z+b\), with
\(k=2v+1,\ 0\le b<2^k\), has \(z\) uniform conditionally on the
selected residue, with the low \(k\) bits of the output predetermined.
At a prescribed clock \(t\ge k\), this argument requires only
\(v+1+t-k=t-v\le t\) input bits. No infinite ordinary source is
inferred from the conditioning.

## Accounting for all predetermined steps

The ordinary affine word formula holds on every lift in a binary
cylinder, including signed lifts used to compute its intercept:

\[
 T^k(2^kz+b)=3^A z+U_0,\qquad
 T^k(3^s(2^k z+b)+d)=3^{s+B}z+V_0,
\]

where \(A=J_k(b),\ B=J_k(3^s b+d),\ U_0=T^k(b),\ V_0=T^k(3^s b+d)\).
Orient the smaller slope as base, and set \(S=|A-(s+B)|\le s+k\).
The two states then have the form \(X,3^S X+D_0\), with
\(X\) uniform in every remaining binary precision since its slope in
\(z\) is odd. Whichever orientation occurs,

\[
 |D_0|/3^S\le |U_0|+|V_0|,\qquad
 \log(2+|U_0|+|V_0|)\ll 1+s+k+\log(2+|d|).
\]

The latter follows from \(1+|T(y)|\le (3/2)(1+|y|)\) on every
signed integer and \(0\le b<2^k\). No lower-coefficient height of
\(F\) enters. For \(k\le t/2\) apply the oriented binary absorption
estimate at horizon \(t-k\). Its conditional failure bound is

\[
 C{1+S+\sqrt{\log(2+|D_0|/3^S)}\over\sqrt{t-k}}
 \ll {1+s+k+\sqrt{\log(2+|d|)}\over\sqrt t}.
\]

Absorption makes both affine functions of the remaining high input
identical. Their full slopes at date \(t\) are proportional to
\(3^{J_t(F)}\) and \(3^{s+J_t(3^sF+d)}\), so it gives exactly both
equalities in (2) on every positive lift. This uses the absorbing
state in the cited proof, not a chance equality on one low lift.
For \(k>t/2\) charge full failure. Markov gives probability
\(\le 2\mathbb E k/t\), and \(\mathbb E k\le 2w+C_D\) by (3).
Average the conditional estimates to obtain (1). All exceptional
events are contained in unions of residue classes modulo \(2^t\):
the large-\(k\) event only inspects the required truncated derivative
valuation, and the other events use the at most \(t\) bits counted
after (4).

The sole Collatz input is the written oriented absorption result,
PR146, pin 0410811710af2f7da71522ec67233528048adb9a, including its
complete-block proof and its stated remaining-time input. Its earlier
examples include affine forms in a free digit and an exponential
parameter ranging over a dyadic subgroup. The derivative disintegration
and its coefficient-uniform bound extend that mechanism to polynomial
images with singular or highly nonuniform binary distributions.
[PR146, growing additive gaps](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

## Why merging distinct polynomial shapes takes longer

Let \(F,G\) be two integer polynomials of degrees at most \(D\). Suppose
\(cF-eG\) is nonconstant for every pair of positive rationals
\(c,e\) of the form \(2^i3^j\), \(i,j\in\mathbb Z\).
For any interval of integer parameters, the number of \(n\) for
which \(T^u(F(n))=T^v(G(n))\) for *some* \(0\le u,v\le t\) is at most

\[
                  C D (t+1)2^t.                                   \tag{5}
\]

For fixed clocks there are \(2^{\max(u,v)}\) parameter residues.
On each, both parities are fixed throughout and the equality is one
nonzero polynomial equation of degree at most \(D\). It has at most
\(D\) ordinary roots, over the entire integer line. Summing by the
maximum clock gives \(D\sum_{j=0}^t(2j+1)2^j\), proving (5).
For two monic polynomials this condition follows if their degrees
differ or if some nonconstant coefficient differs: cancellation of
equal leading monic terms would first force \(c=e\).

Thus even nearby squares \(n^2,(n+1)^2\) have no meeting at *any*
two clocks through \(\log_2 P-O(\log\log P)\) for most \(n\) near
\(P\), while \(n^2,n^2+1\) merge with equal grades for most inputs
by a much shorter deadline. All three starts might ultimately reach
one. Neither (1) nor (5) determines the component of the representative
square, or the eventual merger time for distinct polynomial shapes.
