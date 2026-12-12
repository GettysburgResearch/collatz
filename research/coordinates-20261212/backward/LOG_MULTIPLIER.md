# A real logarithmic multiplier and the removed trit powers

**PROPOSED written theorem, conditional on (S) in
[DENOMINATORS §1](DENOMINATORS.md).** Here we treat the
integer lattice. We use natural logs. The Fourier coefficients
are those of [FREQUENCIES](../section/FREQUENCIES.md).
This estimate concerns the log multiplier **before removing
powers of two**. That qualification matters for an application
to prime powers.

Use the simultaneous stationary series \((B,Z)\) of
DENOMINATORS, with real distribution function
\(G(v)=\Pr(B<v)\). Set \(L=3^d\) and
\[
 \begin{split}
       K^{[d]}(v,z)&=L\Pr(B<v,\ Z\equiv z\bmod L),\\
       F^{[d]}(v,z)&=K^{[d]}(v,z)/(v(3v+1))\quad(v>0),\\
       f_d(u)&=\sum_{m\in\mathbb Z\ {\rm odd}} F^{[d]}(m+u,m),
             \qquad C_d=f_d(0)-\nu ,
 \end{split}
\]
extending F by zero on nonpositive real arguments. As usual
\(\nu=\log2-\tfrac12\log3\). The function \(f_d\) is bounded
at each fixed d, using \(G(v)\le2v\), and has period \(2L\).
It has mean \(\nu\) since the trit average of \(F^{[d]}\) is
\(G(v)/(v(3v+1))\) of integral \(2\nu\) by DENOMINATORS (5).

Let \(P_s(x)=s/(\pi(s^2+x^2))\), acting by convolution in
the real coordinate. Define
\[
    \mathfrak R_d=
         \int_0^\infty
            \left[e^{-s} C_d-((P_s*f_d)(0)-\nu)\right]\frac{ds}s.
                                                                    \tag{1}
\]
This is the Abel value of the Fourier multiplier
\(\log(2\pi|t|)\) at the origin, omitting zero, as detailed
in §6. On writing
\(t=k/(2L)\) we have
\(\log |k|=d\log3-\log\pi+\log(2\pi|t|)\).
The contribution for \(3^l\mid k\) at \(1\le l\le d\)
is \(C_{d-l}\) before multiplication by \(\log3\).

For an odd positive integer x let \(S^i x\) be its successive
odd states and put
\[
 E_i=\{x:22l_b(x)-35b\le0\ (1\le b\le i)\},\qquad
 c_i(x)=\prod_{b<i}\frac{3S^b x}{3S^b x+1},
\]
where \(l_b\) is the total number of shortcut steps through
b complete gaps. Use the strict mass \(\Lambda\) of (S) and put
\[
              a_i=\sum_{x\in E_i}\frac{\Lambda(x)}x
                                      (c_i(x)-c_{i+1}(x)).
\]
Then for some nonnegative summable sequence \(e_d\) and
an absolute constant C,
\[
 \boxed{\displaystyle
  \mathfrak R_d+(\log3)\left(d C_d-\sum_{j<d} C_j\right)
         \ \ge\ (\log2)\sum_{i\le d} i a_i-C-d e_d .}            \tag{2}
\]
The first moment on the right need not be assumed finite
as \(d\to\infty\). The mean cost of \(d e_d\) through D
is \(o(1)\). In particular the left side stays bounded below
in Cesàro mean. The result neither bounds the dyadic part
of the multiplier nor establishes the sign of a tail over
large prime powers.

## 1. The loss profile at integer targets

For comparison let \(K_j\) denote the column of DENOMINATORS
stopped at j ones, using only its finite real mark. For every
positive integer m a legal reverse word decodes to a positive
integer start. In fact the two inverse branches are doubling
and \((2m-1)/3\), with the latter used only when integral.
Both preserve strict positivity under these conditions.
Thus \(K_j(m,m)=\rho_j(m)\), the complete trit density,
and for every real v
\[
                      K^{[j]}(v,m)\le \rho_j(m).                 \tag{3}
\]

Use the last minimum decomposition of DENOMINATORS (3).
In the stationary version, a word stopped at its h-th one
with mark \(\beta\) and slope A has the added real tail
\(AB'\), with \(B'\) an independent copy of B. Define
\[
        s_h^*(x)=
          \sum_{w\ {\rm strict,legal\ at}\ x}
                        A_w G((x-\beta_w)/A_w),
\]
with w stopped at h ones. Uniformly for positive odd x,
\[
             s_h^*(x)=\Lambda(x)+O_J((1+h)^{-J})\qquad(J>0).
                                                                    \tag{4}
\]
Without the G factor this is (S). For (4) the slope on a
strict word is at most \(e^{-\gamma h}\), where
\(\gamma=35\log2/22-\log3>0\).
On a simple segment the ratio \((x-\beta_w)/x\) is bounded
below by a positive constant by [STRIP §3](STRIP.md).
For \(x\ge3\) strictness forbids repetitions, as proved
in [ONE_POINT §3](ONE_POINT.md) using the check through 80
and the negative score of a hypothetical larger cycle.
For \(x=1\), segments with k or more final laps through 1
have strict mass
\[
           O((3/4)^k(1+k)^C e^{9\kappa k}),
                         \qquad \kappa=\log(3/2)/13 .
\]
Indeed remove k laps in reverse order, each of score 9
and slope \(3/4\). The continuation has a score allowance
of \(9k\), so the finite-grade bound from
[BARRIER §1](BARRIER.md) applies. Since
\((3/4)e^{9\kappa}<1\), this is exponentially small in k.
Use \(k=\lceil\epsilon h\rceil\) for sufficiently small
fixed \(\epsilon>0\). On the rest of the words
\((x-\beta_w)/A_w\gg (3/4)^k e^{\gamma h}\)
by removing the actual laps and applying the simple-path
bound. The square-root moment of B gives exponentially small
loss from G, proving (4).

Put \(b_i=\sum_{x\in E_i}(c_i-c_{i+1})/x\). We use
\[
         \sum_{i\ge0}\sum_{x\in E_i}
                    (1+\log(x+1))\frac{c_i(x)-c_{i+1}(x)}x
                                    <\infty .                    \tag{5}
\]
This is the summable comparison of
[RATIONAL_FLUX §3](RATIONAL_FLUX.md), with the extra logarithm.
Indeed for \(i\le a\log x\) with a small positive constant a,
\(S^i x\ge e^{-\gamma i}x\) on \(E_i\), giving summability
even after the logarithm. For larger i telescope at each x
and use the power saving on each octave from the first
\(\lfloor a\log x\rfloor\) parity bits.

At odd targets a cut with i outer ones is equivalent to
\(x\in E_i\) at the cut state, ending at \(m=S^i x\).
The remaining strict mass has the stationary factor in (4).
The same transport calculation as RATIONAL_FLUX (4) gives
\[
 \begin{split}
      C_d+\nu
         &=\sum_{i\le d}\sum_{x\in E_i}
                 s_{d-i}^*(x)\frac{c_i(x)-c_{i+1}(x)}x
           =\sum_{i\le d}a_i+O(e'_d),\\
      \sum_{m>0\ {\rm odd}}
            \frac{\rho_d(m)\log m}{m(3m+1)}
         &\le C+\log(3/2)\sum_{i\le d}i a_i + d e'_d ,
 \end{split}                                                       \tag{6}
\]
where \(e'_d\ll\sum_{i\le d}b_i(1+d-i)^{-2}\) is
summable. In the second line the strict masses have no G
factor by (3). Use \(m+1\le(3/2)^i(x+1)\), (S) and (5).
The same sum without \(\log m\) is bounded uniformly in d,
again by (5) and (S).

## 2. The high grades away from the positive diagonal

We need to control the positive convolution integrals
\[
 \sum_{m\in\mathbb Z\ {\rm odd}}
          \int_{v>0} H(v-m) F^{[d]}(v,m)\,dv.                    \tag{7}
\]
Call the region \(m>0,\ m/2\le v\le2m\) the diagonal.
Off this region \(|v-m|\ge\max(1,v,|m|)/2\).
We first take any \(0\le H(u)\le1/|u|\).

On the shell \(R\le |v-m|<2R\), R dyadic from \(1/2\)
upward, let \(n=\max(1,\lfloor(\log_3 R)/2\rfloor)\).
For \(d>n\) split into last-minimum pieces. Those with
outer grade \(i>n/2\) contribute at most a constant to (7)
off the diagonal, **summed over all the shells**.

Here is the proof of this uniform bound. A retained piece
has mark \(\beta_w<v\), length t, slope \(A=3^i/2^t\)
and \(t\le35i/22\). Its strict continuation has bounded
mass, so the weight before the real kernel is \(O(A)\).
The signed integer
\[
                      x=(m-\beta_w)/A
\]
is odd, as the last reverse bit of w is one. In physical
order T acts on signed integers with the usual two branches.
Every legal inverse of a negative integer is negative, so
x has the sign of m. Since \(A\ge e^{-\gamma i}\) and
\(|m|,v\le4R\), we have
\[
                   i\gg\log(2+|x|).
\]
Also every physical prefix through t has at least \(22/35\)
of its bits odd by the last-minimum condition. The possible
signed x therefore have a power saving in each large octave
of \(|x|\). Indeed test a small fixed positive multiple of
\(\log(2+|x|)\) bits by the parity bijection on signed
integers and use the binomial tail.

It remains to bound the cost **per x**, allowing arbitrarily
many prefixes and either sign. Follow the actual odd trajectory
from x. Let \(g_i\) be its i-th full gap, \(l_i\) the full
clock, and put
\[
      A_i=3^i/2^{l_i},\qquad V_i=\sum_{h=1}^i
                        2^{l_{h-1}}/3^h,\qquad
               V_{i+1}=V_i+1/(3A_i).
\]
Here \(l_0=0\). Every piece above stops in the i-th gap
at some one of its \(g_i\) possible halving counts.
Its slope is \(A=2^a A_i\) for some
\(0\le a<g_i\), its mark is \(A V_i\), and
\(m=A(x+V_i)\). In particular \(V_1=1/3\).
Write \(U=|x|\).

If x is positive, the kernel bound off the diagonal is
\(2/[A(U+V_i)]\). If x is negative, we have \(V_i<U\) and
\(v-m\ge A U\), since \(v>A V_i\). Thus the cost at each i,
after allowing all positive \(v>A V_i\) in the remaining
integral and summing a, is bounded by a constant times
\[
  \frac{1}{W_i}\sum_{a\ge0}\log\left(1+
                         \frac{2^{-a}}{3 A_i V_i}\right),
     \qquad
       W_i=\begin{cases}U+V_i&x>0,\\ U&x<0.\end{cases}             \tag{8}
\]
The sum over a is at most
\[
       C(1+\log(2+U))\log(V_{i+1}/V_i).
\]
Indeed use the elementary bound
\(\sum_{a\ge0}\log(1+2^{-a}z)
 \ll (1+\log(1+z))\log(1+z)\)
by splitting at \(2^a=z\). Here
\(1/A_i\le U+V_i\) since \(A_i(x+V_i)\) is a nonzero
integer.

For x negative the log increments telescope up to
\(\log(3U)\). For x positive sum them while \(V_i\le U\).
The last jump takes \(V_{i+1}\) to at most \(2U\), by
\(1/A_i\le U+V_i\). Above U split into dyadic ranges of
\(V_i\). Within each range the total log increment is
bounded, since \(V_{i+1}/V_i\le 5/3\) there.
Thus (8) costs \(O((1+\log(2+U))^2/U)\) in total at x.
This is summable on the set of x just proved sparse.
In this calculation we used each prefix and v at most once
before dropping the shell restriction.

## 3. The remaining off-diagonal terms

We now take
\[
            H(u)=\int_1^S P_s(u)\,ds/s\quad(S\ge1)
                \qquad\text{or}\qquad H(u)=P_1(u).
\]
Both are nonnegative, even, decreasing away from zero,
and satisfy the bound of §2. We claim the off-diagonal
part of (7) is at most
\[
                         \nu\int H(u)\,du + O(1),               \tag{9}
\]
uniformly in d and S.

On a shell as in §2, put \(h=\min(n,d)\). When \(d>n\)
we may upper bound the terms of outer grade \(i\le n/2\)
by replacing \(F^{[d]}\) by \(F^{[n]}\) in (7), with
a summable error. We give the comparison in detail since
the mark threshold moves with v.

Let \(V_{j}^{*,z}\) denote the strict column of grade j with
the extra real tail \(A_u B'\) at each stopped mark.
For \(j,j'\ge n/2\), their cumulative functions
\(H_j^z(t)=V_j^{*,z}([0,t))\) satisfy uniformly in z
\[
         \int_0^\infty
             |H_j^z(t)-H_{j'}^z(t)|\,\frac{dt}{t(1+t)}
                              \ll_B (1+n)^{-B}  \quad(B>0).     \tag{10}
\]
For the unperturbed columns (S) controls the integral on
\([\epsilon,C+1]\) with loss \(O(1/\epsilon)\), since
the marks are bounded by C. Indeed integrate against the
sign of the difference there and reverse the order of
integration. The resulting bounded Lipschitz test has norm
\(O(1/\epsilon)\). The remaining upper tail comes just from
the difference of total masses. Adding \(A_u B'\) changes the
integral above \(\epsilon\) by at most
\(C\mathbb E\log(1+e^{-\gamma j}B'/\epsilon)
\ll e^{-\gamma j/2}/\sqrt\epsilon\)
and the corresponding bound at \(j'\).

At small t the strict cumulatives are uniformly
\(O(t^\eta)\) for some \(\eta>0\), for every positive grade.
Indeed a mark less than \(2^{-k}\) requires k initial zeros.
Deleting them gives weight at most
\(C2^{-k}(1+k)^C e^{22\kappa k}\) by the same score bound
as in §1. We have \(22\kappa<\log2\).
Adding the real tail can only decrease these cumulatives.
Choose \(\epsilon\) a sufficiently small power of
\((1+n)^{-1}\), and apply (S) with a sufficiently large
exponent. This proves (10).

For a fixed outer word w the argument of the strict cumulative
is \(t=(v-\beta_w)/A_w\). In changing variables we have
\[
       \frac{dv}{v(3v+1)}
          \le\frac{dt}{t(1+3A_w t)} .
\]
For the empty word this permits (10) directly. For a nonempty
word \(\beta_w\ge A_w/3\) and \(A_w\ge e^{-\gamma i}\).
In this case the weight is bounded also by
\(dt/(t+1/3)\). The proof of (10) through \(C+1\)
therefore applies without change. Beyond \(C+1\) the
total-mass error costs an additional factor
\(O(1+i)\), by integrating \(1/(t(1+3A_w t))\)
there. The translation error is still at most the logarithmic
bound used in proving (10), which only needs \(dt/t\).
Thus the integrated comparison at each such word costs
\(O_B((1+n)^{-B})\) before the outer slope, since
\(i\le n/2\) and the exponent is arbitrary.

In the original shell, H is \(O(1/R)\) and \(|m|\le4R\).
The legality of w selects one trit class modulo \(3^i\)
and the total of its outer weights over those m is
\(O(R A_w/3^i)=O(R2^{-t_w})\), writing \(t_w\)
for its length. The sum of \(2^{-t_w}\) over all
last-minimum pieces is bounded by the binomial tail in
DENOMINATORS §1. Hence the entire shell comparison costs
\(O_B((1+n)^{-B})\), summable in the dyadic shells.
If \(d\le n\) no comparison is required.

Use the full nonnegative replacement \(F^{[h]}\) and now
allow the entire shell, dropping the off-diagonal restriction.
At fixed v the odd progression of m has period \(3^h\) in
its index, with mean
\(\overline F(v)=G(v)/(v(3v+1))\). Nonnegativity bounds
the incomplete-period error by \(O(3^h\overline F(v))\).
By summation by parts the resulting sum on the shell is
\[
     \frac{\overline F(v)}2
               \int_{R\le|u|<2R} H(u)\,du
                     + O(3^h\overline F(v)/R).
\]
The error is summable over the shells since
\(3^h\ll\sqrt R\), and \(\int\overline F=2\nu\).
This proves (9) using also §2.

## 4. On the positive diagonal

For \(H=P_1\) the diagonal part of (7) is bounded uniformly
by (3) and the unweighted sum in §1. In particular (9)
gives \((P_1*f_d)(0)\ll1\). For the other H of §3,
\[
                     H(u)\le\min(1/\pi,1/(2|u|)).
\]
Use (3) and integrate on \([m/2,2m]\).
Replacing \(1/(v(3v+1))\) by its value at m in this upper
bound costs \(O(1/m^2)\) before the factor \(\rho_d(m)\),
by the derivative bound \(O(1/m^3)\) and
\(|v-m|H(v-m)\le1/2\). The integral of H there is at
most \(\log m+C\), with coefficient **one**.
Together with (6) and (9) this proves
\[
     \int_1^S ((P_s*f_d)(0)-\nu)\frac{ds}s
             \le C+\log(3/2)\sum_{i\le d}i a_i+d e'_d .          \tag{11}
\]

## 5. Uniform control at small real scales

We record an elementary concentration estimate for B.
There is an absolute \(\delta>0\) such that
\[
                \sup_x \Pr(B\in[x,x+r])\ll r^\delta
                                                     \quad(r>0).
\]
Group the independent fair bits coding B into consecutive pairs.
Condition on the count of ones in each pair. Each mixed pair
then has an independent fair orientation, affecting its mark
by \(1/4\) and leaving its slope unchanged. The pair slopes
are \(1/4,3/4,9/4\). Their products decay almost surely by
the strong law. For \(1\le i\le n\), take the pair immediately
after the first product at most \(32^{-i}\). That product lies
between \(32^{-i}/4\) and \(32^{-i}\). These chosen pairs
are distinct, and their mixed indicators are independent
Bernoulli variables of mean \(1/2\) by successive stopping.
Condition also on all unselected orientations. The selected
mixed orientations contribute coefficients separated by ratios
at most \(1/8\). Thus their possible sums have mutual spacing
at least \(c32^{-n}\), by domination at the first difference.
For a shorter interval the conditional probability is at most
\(2^{-M}\) with M the number of selected mixed pairs.
Its expectation is \((3/4)^n\), giving the estimate.

In particular, uniformly for \(x\ge1\) and
\(0<r<1/2\), the probability that B is within \(rx\)
of x is \(O(r^{\delta'})\) for some \(\delta'>0\).
Use the last estimate at \(x\le r^{-1/2}\) and the
square-root moment at larger x.

We claim \(|f_d(u)-f_d(0)|\ll |u|^{\delta''}\) uniformly
in d for small u, with \(\delta''>0\). Only positive odd m
are present. Changes to the real weight outside the cumulative
cost \(O(|u|)\) by (3), (6). Inside the cumulative use
the finite legal words through d ones, with inverse input
\(x=(m-\beta_w)/A_w\ge1\).
When \(m-\beta_w\ge\sqrt{|u|}\), changing v by u changes
the argument of G by at most \(\sqrt{|u|}\,x\). Apply the
relative concentration estimate and (6). The remaining words
have total slope divided by m at most
\(C\sqrt{|u|} B_1(m)/m\) by
[MICROSCOPE (7)](MICROSCOPE.md). This is summable by (6)
of that note. This proves the claim.

Using the bound for \(P_1\) in §4 for the tails yields
\[
 (P_s*f_d)(0)=f_d(0)+O(s^\eta),\qquad
       \left|\frac{d}{ds}(P_s*f_d)(0)\right|\ll s^{\eta-1}
                                    \quad(0<s\le1)               \tag{12}
\]
for some \(0<\eta<1\). For the derivative subtract the
constant \(f_d(0)\) first and use
\(|\partial_s P_s|\le P_s/s\).

## 6. Combining the estimates

At each d the integrand in (1), before \(ds/s\), decreases
exponentially at infinity by periodicity and boundedness.
At zero use (12), uniformly in d. To see the multiplier
interpretation replace \(f_d\) by \(P_\epsilon*f_d\) and
\(C_d\) by its corresponding centered value. The series
is absolutely convergent even with a logarithmic factor.
A nonzero mode t receives multiplier
\[
          \int_0^\infty(e^{-s}-e^{-2\pi |t|s})\,ds/s
                                 =\log(2\pi|t|).
\]
The derivative bound in (12) gives domination near zero as
\(\epsilon\downarrow0\), since integrating it between
\(\epsilon\) and \(s+\epsilon\) costs \(O(s^\eta)\).
This proves the Abel assertion.

Finally (11), (12) and boundedness of \(C_d\) give
\[
         \mathfrak R_d\ge -C-\log(3/2)\sum_{i\le d} i a_i
                                                     -d e'_d .
\]
By the first line of (6),
\[
              d C_d-\sum_{j<d}C_j
                  =\sum_{i\le d} i a_i+O(1+d e'_d).
\]
Subtracting the coefficients of the same first moment proves
(2) with a summable error sequence. The proof permits an
unbounded first moment and does not use any assertion that
all ordinary trajectories remain bounded.
