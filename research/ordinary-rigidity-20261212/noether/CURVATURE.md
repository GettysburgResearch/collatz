# Curved images and affine shifts of an ordinary residual

**Proposed written theorem.** Let a and b be nonperiodic odd positive
ternary units. Use the inverse laws \(Q_a,Q_b\) and real residuals
\(L_a,L_b\) of [NONRESONANCE](NONRESONANCE.md).
The law of \(L_a\) is singular to the law of \(f(L_b)\) in each
of these cases.

* The real affine function \(f(y)=uy+c\) has arbitrary intercept
  and slope \(u\notin 2^{\mathbb Z}3^{\mathbb Z}\), including
  negative slopes.
* The function is \(C^2\) near a compact interval I, with
  \(f'f''\ne0\) there. Here restrict the b-law to \(L_b\in I\).
* The function is real analytic and nonaffine on an open interval.
  Restrict to that interval.

For example reflection, inversion and squaring give singular laws,
including when \(a=b\). Equivalently for the compact residual
sets \(A_a=a(1-K_a)\) of [EXACT](../fiber/EXACT.md) and likewise
\(A_b\), the corresponding intersections
\(A_a\cap f(A_b)\), with the same domain restrictions, have zero
Hausdorff measure for \(h(r)=r\sqrt{\log(1/r)\log\log\log(1/r)}\).
This follows from EXACT and the bounded distortion of h under fixed
bi-Lipschitz maps on the local pieces. Singletons have zero mass
and zero h-cost. The analytic case follows by a countable cover
away from the isolated zeros of \(f'f''\), and constant maps are
trivial. The case of **positive** \(u\in 2^{\mathbb Z}3^{\mathbb Z}\)
with a nonzero intercept is left open by this argument.

The new issue is the additive displacement, which can be of the
same order as the full physical height. We keep the exact two
clocks of the b-landing. Although there are more than a square
root's worth of possibilities, fixing them also gives a local
probability gain. With curvature we use two successive real
interval sizes to obtain this gain together with the cost of
an early deviation.

## 1. The scales and a local bound

Use the conventions of [IRRATIONAL](IRRATIONAL.md), including
natural logs, \(\nu=\log2-(\log3)/2,\ D_0=2\nu\), raw shortcut
dates and the notation
\[
 \begin{gathered}
 n=n_i,\quad n_{i+1}\ge R n_i,\qquad
 H=e^n,\quad n_-=n-C_2\sqrt{n\log i},\quad H_-=e^{n_-},\\
 m=\lfloor\lambda n\rfloor,\quad D=\lfloor\kappa\sqrt{n\log i}\rfloor,
 \qquad z_*=D^2/m,\quad \sqrt{\lambda}/2\le\kappa\le\sqrt\lambda .
 \end{gathered}
\]
Take \(\lambda<10^{-4}\) satisfying all earlier upper bounds.
The scales can be as sparse as desired. For an affine irrational
slope u require \(n_i=25\log q_i\) at a subsequence of reduced
continued fraction denominators of \(2u\). Thus
\(q_i=e^{0.04 n_i}\). No denominator condition is needed in the
other cases.

The additional input is [PR195, fixed-root clocks (1)](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md).
For prescribed positive integers \(s',j'\asymp n\) write
\(P=b2^{s'}3^{-j'}\). The number of odd x reaching b at precisely
raw date \(s'\) with \(j'\) odd departures, divided by P, is
\[
          (h_{\rm tr}(b)/b)\,g_{j'}(s')
                       +o(1/\sqrt{\log P}),                        \tag{1}
\]
uniformly as P tends to infinity, where g is the mass function of
the sum of independent positive geometric gaps with parameters
\(1/2\). Choose the scales so sparse that the remainder in (1)
for \(\log P\ge n_i/2\) is at most \(i^{-5}/\sqrt{n_i}\).
This is possible also with the denominator condition.

Consider uniform integers in an interval of length U and positive
endpoints comparable with U by fixed factors, with
\(0.8n\le\log U\le1.2n\). The chance of the specified visit is
\[
 \ll_b n^{-1/2},\qquad
 \ll_b n^{-1/2}i^{-\sigma_2}
                   \quad\text{if }|s'-2j'|\ge c' D,                \tag{2}
\]
where \(c'>0\) is fixed and \(\sigma_2>0\) can depend on it and
\(\lambda\). We use these estimates for \(s',j'\in[n,10n]\).
Indeed any hit implies \(P\asymp U\) by the simple-path product
bound of [DENSITY (3)](../fiber/DENSITY.md), since b is nonperiodic.
Strip any initial powers \(2^d\), discarding \(d>(\log n)^2\)
at negligible cost. Sum (1) at \(s'-d,j'\) with weights
\(O(2^{-d})\) from the factor \(2^{-d}P/U\).
For \(s'-d\asymp n,\ j'\asymp n\),
\[
    g_{j'}(s'-d)\ll n^{-1/2}
                 \exp(-c(s'-d-2j')^2/n)
\]
by the binomial mass formula and Stirling (with an exponential
tail outside a fixed interior range). This proves (2) since
\(D^2/n\ge(\lambda/5)\log i\) eventually. The implicit constants
allow the fixed interval factors. By the precision-five joint
progression comparison PR225 in NONRESONANCE §1, the same bounds
hold on **any** single class of odd modulus at most \(U^{c_5}\),
with additive error \(O(n^{-5})\). The specified visit is read
from the joint state and grade at \(\lfloor(\log_2 U)/4\rfloor<s'\).

## 2. Keeping the b-clocks

Localize to \(L_b\in I\), where I is compactly contained in a
positive interval on which \(f\) is positive and \(|f'|\) is
bounded above and away from zero. In the curved case impose the
same bounds on \(|f''|\). We need only these pieces since
\(L_a>0\). Fix a slightly larger compact interval \(I^+\) with the
same bounds, I in its interior. In NONRESONANCE §§2–5 use
\[
             \alpha=d(a){\cal L}(\log L_a),\qquad
             \beta=d(b){\cal L}(\log f(L_b);\,L_b\in I).
\]
Here the laws are under their respective inverse measures. Its
central mass estimate (5) holds with a leading constant allowed
to depend on the fixed piece, by pulling intervals back under
\(\log y\mapsto\log f(y)\) and splitting each into boundedly many
pieces of length at most \(100/H\). Use the prescribed clock bounds
of IRRATIONAL §1, which hold on the present sparse scales. Use
the first-root intervals and tests of IRRATIONAL §2 with v set
to one, including the small-offset condition there. Thus the
large first-root mass and limsup statements there still hold.

We must prove the summability in (10) of NONRESONANCE, with the
b-law modified as above. Write \(y=x_{H_-}\) for the b-landing
and s,j for its raw date and odd count to b. For any contributing
first-root interval let x,t,k be its corresponding point and
clocks. Put \(P=2^s3^{-j}\) in the rest of this note. On the regular
events, \(y=P L_b+O(n^C)\), and hence \(y/P\in I^+\).
The log aperture of radius \(10/H\) gives
\[
     x=2^{t-s}3^{j-k}\left(P f(y/P)+O(n^C)\right),\qquad
           0\le t-s\ll D,\quad |j-k|\ll D.                        \tag{3}
\]
Here the aperture itself costs just \(O(P/H)\) in the parentheses.
Take \(C_2\) sufficiently large that \(t-s\) also exceeds any
fixed shift needed for the rational-slope case.

Use the same enlarged odd progressions as in IRRATIONAL §3
and NONRESONANCE §4, writing their points as
\[
    y=y_0+2\cdot3^l r,\qquad
    2^{-h-1}H_-<y\le 2^{-h}H_-,\quad
          0\le h\le C_9\log n,\qquad 1\le l\le C_6\xi n .
\]
Here \(\xi>0\) can be taken sufficiently small after the meeting
parameters. The sum of the enlargement costs is bounded independently
of i, and the comparison error is \(O(n^{-5})\). On each progression
retain only \(y/P\in I^+\) when needed. For each band there are only
\(O(D)\) possible pairs \(s,j\), since
\[
     j=n_-/D_0+O(D),\qquad s\log2-j\log3=n_- -h\log2+O(1).         \tag{4}
\]
We sum upper bounds over these possibilities, requiring for each
exactly \(T^s y=b,\ Q_s(y)=j\). For noncentrality
\(|j-n_-/D_0|>\epsilon D\), we have
\[
        |s-2j|\ge D_0\epsilon D/\log2-O(\log n).
\]
Thus if at a raw date w we have
\[
      |Q_w(y)-w/2|\le\lambda_0D,\qquad
              \lambda_0=\epsilon\nu/(8\log2),                     \tag{5}
\]
then \(s'=s-w,\ j'=j-Q_w(y)\) satisfy the second condition
of (2) with \(c'=\epsilon\nu/\log2\) for large i.

## 3. Rational affine slopes

Let \(f(z)=2^\ell(p/q)z+c\), with p a nonzero signed odd integer,
q positive odd, and \(p/q\notin3^{\mathbb Z}\).
Take \(d=t-s+\ell\). At date d on the extreme arms \(X=3^h x\)
(here \(h=0,D\) is an arm grade), (3) gives
\[
         T^d X=3^{h+Q_d(X)+j-k}
                 ((p/q)y+2^{-\ell}Pc)+O(e^{O(D)}).
\]
With \(G=\lceil C_{10}D\rceil\) large and
\(y=q3^G w+r_0\), \(0\le r_0<q3^G\), these are among the arms
\[
  p3^g w+c',\quad 0\le g\le C_{11}D,\qquad
  |c'-p3^g\beta_*|\le e^{C_{11}D},\qquad
          \beta_*=\frac{(p/q)r_0+2^{-\ell}Pc}{p3^G},              \tag{6}
\]
where \(g=G+h+Q_d(X)+j-k\), and \(c'\) is integral. The second
base is the one input \(Y=q3^G w+r_0=y\).

The two bounds (3) of [BRACKET](BRACKET.md) hold for (6)
and this Y. To check the variations, in its packing and grid
proof use center \(p3^g(r+\beta_*)/2^a\) in the intercept at
effective grade g and prefix \(w=r+2^a w'\). All bounds are on
residuals relative to those centers, so there is no dependence on
\(\beta_*\). With p negative, its sign has no effect on the
same-base proof, since the common lower arm is still Haar. For
the cross estimate the direction is \(A3^d/B\) with opposite
signs of A,B. If \(|A/B|\notin3^{\mathbb Z}\), use the
equal-base proof of BRACKET (1) without killing, bounding
\(v_2(A3^d-B)\ll\log^2 m\) for \(|d|=O(m)\) using the
**positive** distinct-base bound of PR212 there on
\(A^2 3^{2d}-B^2\). If \(|A/B|\in3^{\mathbb Z}\), the direction
is \(-3^e\) and the valuation of \(1+3^e\) is at most two.
In either case each high-valuation set at level K is empty
or one class modulo \(2^{K-2}\), by the order of three. Thus
the occupation bound of BRACKET uses \(O(\log^2 m)\) instead of
\(O(\log m)\) for the possible high waits and a truncation at
\(C\log^2 m\). The high-valuation mean contribution remains
\(o(1)\) with \(K=\lceil4\log_2\log m\rceil\); the Poisson
equation and Azuma estimates remain superpolynomially accurate.
This justifies the cross estimate in all signed cases.

As in NONRESONANCE §4 the two witnesses give the event E in
BRACKET §3. Fix \(M=\lceil(1+\eta)m\rceil\). Split by
\(r_0\), then \(w\bmod2^M\). The same period count and image
progression as there apply, since the slope modulus is now
\(q3^G\), and the intercept does not change y. In particular the
image step is \(3^{Q_M(y)}\operatorname{lcm}(3^l,q3^G)\), small
enough for PR225. The image interval meets (2). Apply its first
bound if (5) fails at M and its second otherwise. The BRACKET
joint bound and the exact visit estimate give for this fixed
clock pair a fraction
\[
  \ll n^{-1/2}\left(e^{-(1-\rho+c_1\lambda_0^2)z_*}
              +i^{-\sigma_2} e^{-(1-\rho)z_*}\right)+O(n^{-5}).    \tag{7}
\]

## 4. Curvature and irrational affine slopes

For each fixed \(s,j\) put
\[
                     Z=\left\lfloor P3^{-l} f(y/P)\right\rfloor .
\]
By (3) and the same calculation as (6) of IRRATIONAL, the meeting
test implies the condition \({\cal A}_l\) there on
\(Z\bmod 2^{2m}\), with Haar fraction \(\ll e^{-(1-\rho)z_*}\).
Indeed \(x=2^{t-s}3^{j-k+l}(Z+O(1))+O(e^{O(D)})\). The rounding
and aperture errors are absorbed after \(r_1=\lfloor\theta m/2\rfloor\)
alignment burn by \(l\log3\le \nu r_1/2\). There is no change to
the centered packing proof.

We explain how to combine this event with the exact clocks. For
\(a_0=0.005\) or \(0.1\), use the dates
\[
       u_0=\lfloor a_0 n/\nu\rfloor,\qquad
       w=u_0+r_B,\qquad r_B=\lfloor\lambda_B n\rfloor
\]
with \(0<\lambda_B<0.001\) sufficiently small depending on
\(c_5\). Write \(w_1\) for w in the first case. On the original
enlarged progression we can discard the following failures for
both choices, **before** summing over \(s,j\):
\[
      E_{u_0}(y)> n^{10}\quad\text{or}\quad
                  |Q_{u_0}(y)-u_0/2|>C_{12}D .                     \tag{8}
\]
Their total fraction is \(O(n^{-5}+i^{-4})\) by the square-root
estimate and binomial tails at odd Haar y for sufficiently large
\(C_{12}\). Complete periods suffice since
\(u_0\log2\le0.49n\) and the progression has length at least
\(e^{0.9n}\).

### Bounding how many cells allow the prescribed visit

Use
\[
   q_0=\lfloor u_0/2-2C_{12}D\rfloor,\qquad
   W=2^{u_0}3^{-q_0}=\exp(a_0 n+o(n)),\quad z=\lfloor y/W\rfloor.
\]
Discard clipped cells at the two band boundaries at exponentially
small cost. Clipping by \(y/P\in I^+\) can also discard at most
two partial cells. In a retained cell
\[
                 T^{u_0}y=3^g z+c',\qquad
          0\le g\le C_{13} D,\quad |c'|\le e^{C_{13}D},             \tag{9}
\]
with integer \(c'\), \(g=Q_{u_0}(y)-q_0\), by (8).
Take **all** arms in (9), exposing \(z=z_0+2^{r_B}z'\).
As in IRRATIONAL §3 the expected number of labels after \(r_B\)
steps over uniform full-band cell indices is \(O(\sqrt{\log i})\).
For each \(z_0\) these labels have the form \(3^d z'+c''\);
the original endpoint \(T^w y\) has such a label with
\(Q_w(y)=q_0+d\). In particular its **entire** required remaining
clock pair \(s-w,j-q_0-d\) is fixed on the label.

Over the full band of cell indices the endpoints of each such label
form a single progression of stride \(3^d\) with ambient length
\[
                 U=\exp((1-a_0)n+O(r_B)+o(n)).
\]
More explicitly \(U=3^d2^{-r_B}J+O(3^d+1)\), with J the number
of full-band cells, \(J=\exp((1-a_0)n+o(n))\). As in IRRATIONAL,
\(d\le r_B+C_{13}D\), and
\[
 |c''|+1\le (3/2)^{r_B}
      \left(3^{C_{13} D}2^{r_B}+e^{C_{13} D}+1\right).
\]
Thus the endpoints are positive and comparable to U,
\(0.8n\le\log U\le1.2n\), and \(3^d\le U^{c_5}\) by our choice
of \(\lambda_B\). Both remaining clocks are in \([n,10n]\)
by (4). For upper bounds here we include the whole band even
when \(y/P\) was further restricted.

Use (2) on each individual label and sum by the expected count.
The fraction of cells that can contain any such prescribed visit
is at most
\[
       \ll \sqrt{\log i}\,(n^{-1/2} + n^{-5}).                     \tag{10}
\]
If one requires also (5) at w, a restriction on d, replace
\(n^{-1/2}\) by \(n^{-1/2}i^{-\sigma_2}\).

### Small cells when (5) holds at the early date

Take \(a_0=0.005\), so \(w=w_1\). In every full retained cell
the fraction of progression points satisfying \({\cal A}_l\)
is \(\ll e^{-(1-\rho)z_*}\). In fact the real function
\(P3^{-l}f(y/P)\) has derivative with respect to r bounded
above and away from zero in magnitude and of fixed sign.
Thus the integer sequence has bounded multiplicity and image
length at most a constant times its input length. This length
is \(W/(2\cdot3^l)+O(1)\gg 2^{2m}\). Multiply by the stronger
bound in (10), since full cells have comparable numbers of points.

### Large cells when (5) fails at the early date

Take \(a_0=0.1\), retaining the condition that (5) fails at
\(w_1\). We claim that except for an exponentially small fraction
of full cells, the joint fraction within **each cell** of this
early failure and \({\cal A}_l\) is
\[
                 \ll i^{-\sigma_1} e^{-(1-\rho)z_*},               \tag{11}
\]
for some \(\sigma_1>0\) independent of \(\kappa\) in its range.
This can then be multiplied by the ordinary bound (10) on the
fraction of cells. Note that the value w used in (10) here is
the *later* date, without restriction (5).

The early failure alone is read from \(r\bmod2^{w_1}\), and the
cell has exponentially many complete periods, giving its binomial
bound \(O(i^{-\sigma_1})\) as in IRRATIONAL. Fix one such residue.
The circle sequence for determining the low \(2m\) digits of Z is
\[
             P3^{-l}2^{-2m} f(y/P)\pmod1.
\]
With r increasing by \(2^{w_1}\), this is a rotation of step
\[
          \alpha=2^{w_1-2m}\,2 f'(zW/P)
\]
up to a uniform error \(O(W^2/P)=e^{-0.8n+o(n)}\) throughout
the entire cell, by Taylor's formula. There are at least
\(e^{0.06n}\) terms on this residue, since
\(w_1\log2<0.03n\) and \(l\log3\) is sufficiently small.

In the affine irrational case the rotation is exact.
Compare over blocks of \(q_i=e^{0.04n}\) points with the rational
step \(2^{w_1-2m}p_i/q_i\), where \(p_i/q_i\) is the convergent
of \(2u\). The drift and grid spacing are bounded by
\(2^{w_1-2m}/q_i\), as in IRRATIONAL. Thus every circle bin
of width \(2^{-2m}\) gets at most \(2\cdot2^{-2m}\) of a full
block for large i.

In the curved case set \(Q=\lfloor e^{0.04n}\rfloor\). Discard
cells whose step has an approximation
\[
                   |\alpha-p/q|\le1/(qQ),\quad
                            1\le q<e^{0.01n}.
\]
These cells have exponentially small fraction. Indeed as a function
of \(x=zW/P\) the step is monotone with derivative of magnitude
comparable to \(B=2^{w_1-2m}\ge1\) and range length \(O(B)\).
There are \(O(Bq+1)\) candidate numerators per q, each excluding
an interval of x-length \(O(1/(BqQ))\). Their total length is
\(O(e^{0.01n}/Q)\), with \(O(Be^{0.02n})\) intervals. The
x-mesh is \(W/P=e^{-0.9n+o(n)}\), and the full band in x has
length comparable to one by (4), so both contributions to the
discarded fraction are exponentially small.

In every other retained cell Dirichlet approximation gives a
reduced \(p/q\) with \(e^{0.01n}\le q\le Q\) at this accuracy.
In each block of q terms the drift from a grid starting at the
corresponding point of the linearization is at most \(1/Q\)
in addition to the Taylor error. The grid spacing is \(1/q\).
Again the fraction in each circle bin is at most \(2\cdot2^{-2m}\)
for large i. In both cases the incomplete block costs an exponentially
small fraction. Summing over \({\cal A}_l\)'s bins proves the
conditional estimate on each residue and hence (11).

Together the two sizes of cells give a bound per clock pair
\[
 \ll \sqrt{\log i}\ n^{-1/2}
     (i^{-\sigma_1}+i^{-\sigma_2}) e^{-(1-\rho)z_*}
                    +O(\sqrt{\log i}\ n^{-5}).                     \tag{12}
\]
The losses in (8) are separate and already summable.

## 5. Completion and scope

Sum (7) or (12) over the \(O(D)\) clocks and then with the
bounded total of enlargement costs. In the main terms the factors
outside the displayed decay rates are at most \(O(\log i)\) since
\(D/\sqrt n=O(\sqrt{\log i})\). Choose \(\epsilon\) for the
central mass contradiction as in NONRESONANCE §5. The constants
\(\lambda_0,\sigma_1,\sigma_2\) may then be fixed working throughout
the stated \(\kappa\)-range. Choose \(\kappa^2/\lambda<1\) sufficiently
close to one and then \(\rho>0\) sufficiently small that
\[
 \begin{split}
 (1+\rho)\kappa^2/\lambda&<1,\\
 (1-\rho+c_1\lambda_0^2)\kappa^2/\lambda&>1,\\
 (1-\rho)\kappa^2/\lambda+\min(\sigma_1,\sigma_2)&>1 .
 \end{split}
\]
As before choose the meeting parameters and then \(\xi\).
Since \(z_*=(\kappa^2/\lambda+o(1))\log i\), the estimates are
summable. This gives (10) of NONRESONANCE with the modified
second measure. Its §5 now excludes a common part.

In (6) a positive smooth slope would allow a genuine equality of
effective grades between the shifted family and Y. Their intercept
difference can be very large in real size but have many trailing
binary zeros. The uniform cross estimate used above does not
address that case. All assertions here are written mathematics
conditional on the cited analytic inputs.
