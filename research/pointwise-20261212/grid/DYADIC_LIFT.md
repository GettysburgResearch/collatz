# Positive dyadic eigenmeasures at the ordinary threshold

**Proposed written theorem.** A finite positive eigenmeasure on
the trits can charge **every** ordinary positive odd integer at
once, and have all its mass on positive dyadic rationals. We prove
this for eigenvalues just above one. We also isolate the exact
alternative at one for this family of measures. The construction
uses the negative labels of [DYNAMICS_DYADIC](DYNAMICS_DYADIC.md).
The sums here are over inverse words, without a stationary-law
assumption. See also [TILT](TILT.md) for the distinct construction
through Haar-typical points.

## 1. Result

Write \(T\) for the ordinary shortcut map, and for \(s>1\) use
the odd-gap operator on the trits
\[
 K_s f(y)=\sum_{\substack{g\ge1\\2^g y\equiv1\bmod 3}}
             (3/2^g)^s f((2^g y-1)/3).
\]
The star denotes the adjoint on measures. Let
\[
  0<\epsilon<\epsilon_0(s),\qquad \lambda=e^\epsilon,\qquad
  b=s-\log_3\lambda.
\]
Take the fixed upper endpoint so small that \(b>1\) with a
fixed margin, and \(\lambda<(3/2)^s\) with a fixed margin.
Let \(D_+=\{m/2^k:m\ge1,\ k\ge0\}\) inside \(\mathbb Z_3\), let
\(\mathcal O\) be the positive odd integers and set
\[
 U(x)=\prod_{i:\ T^i x\ {\rm odd}}
         \frac{3T^i x}{3T^i x+1},\qquad
 \omega_s=\sum_{x\in\mathcal O} (U(x)/x)^s\delta_x .
\]
By [DYNAMICS_RIESZ §2](DYNAMICS_RIESZ.md), \(U(x)>0\) exactly
when x escapes. For the main comparison we only need the elementary
simple-path estimate there.

We construct finite positive measures \(\nu_\epsilon\) such that
\[
 \boxed{\quad K_s^*\nu_\epsilon=\lambda\nu_\epsilon,\qquad
       \nu_\epsilon(D_+^c)=0,\qquad
       \nu_\epsilon(\{x\})>0\quad(x\in\mathcal O).\quad}             \tag{1}
\]
In fact every positive integer has positive mass. The mass off
the positive odd integers is uniformly bounded. The scaled measures
\(\epsilon\nu_\epsilon\) are precompact in **total variation**
as \(\epsilon\downarrow0\). Every limit \(\omega\) satisfies
\[
       K_s^*\omega=\omega,\qquad
                  c_s\omega_s\le\omega\le C_s\omega_s             \tag{2}
\]
with constants \(0<c_s\le C_s<\infty\). Consequently
\[
   \boxed{\quad
   \liminf_{\epsilon\downarrow0}\epsilon\|\nu_\epsilon\|=0
    \quad\Longleftrightarrow\quad
   \text{all positive trajectories are bounded}.\quad}            \tag{3}
\]
In this case the full limit is zero. Each individual contributing
ray has zero scaled mass in the limit even without the boundedness
hypothesis. More strongly, use the same construction retaining only
rays of parameter \(K\le\epsilon^{-a}\) to define
\(\nu_{\epsilon,\le\epsilon^{-a}}\). For any fixed \(0<a<1\),
\[
           \lim_{\epsilon\downarrow0}\epsilon
                    \|\nu_{\epsilon,\le\epsilon^{-a}}\|=0 .       \tag{4}
\]
With the separate written [occupation estimate](../occupation/DYNAMICS_TWOBLOCK.md)
this holds up to any fixed \(a<1/0.9366\).

The estimates do not prove that the unrestricted limit is zero.
They show where control of a family of positive dyadic examples
would have to be uniform. A bounded cycle other than the usual
one also has zero mass in (2).

## 2. An increasing inverse tree along one ray

Use raw bits and define
\[
 A f(y)=2^{-s}f(2y),\qquad
 B f(y)=(3/2)^s1_{y\equiv2\bmod3}f((2y-1)/3),\qquad
 L=A+\lambda^{-1}B.
\]
We first work with \(L^*\). Put \(\rho=(3/2)^s/\lambda>1\).
Use one ray for each
\[
      K=n/3,\quad n\ge3\ {\rm odd},\qquad
      y_N=(3/2)^N K-1,\quad N\ge1 .
\]
The reduced denominator is exactly \(2^N\). The points are positive
and \(y_{N+1}=(3y_N+1)/2\). Form the increasing measures
\[
             M_{K,N}=\rho^{-N}\sum_{d\ge0}(L^*)^d\delta_{y_N},
                    \qquad M_K=\lim_{N\to\infty}M_{K,N}.           \tag{5}
\]
Initially allow infinite mass. The inverse odd step from \(y_{N+1}\)
contributes precisely \(\rho\delta_{y_N}\). This proves
monotonicity, including any multiplicities. We will show that
\[
                         M=\sum_K K^{-b}M_K                      \tag{6}
\]
is finite. It then follows from (5) that \(L^*M_K=M_K\), since
\(\rho^{-N}\delta_{y_N}\) tends to zero in mass, and \(L^*M=M\).

**Decoding.** Take a legal path of \(N-k\) inverse bits, \(0\le k\le N\),
of which j are zeros. Its endpoint v and its weight in (5) at
this depth are
\[
             v=(3/2)^k3^j K+u,\qquad
             \rho^{-k}(\lambda/3^s)^j,\quad
             -2^j\le u\le-1,\quad u\in\mathbb Z.                  \tag{7}
\]
Indeed invert the same bits from \(-1\). For \(k+j\ge1\) the
number of odd inversions is at most \(N-1\), and
\(y_N+1\in3^{N-1}\mathbb Z_3\). Thus all divisions remain
integral on this negative path. The affine difference gives (7).
If \(k=j=0\), all inversions are odd and fix \(-1\), also giving
(7). The negative bound follows since inverse odd steps cannot
increase absolute value there. The endpoint v is strictly positive,
including at \(k=j=0\) where legality requires K integral and
hence \(K\ge3\).

For \(k\ge1\) the reduced denominator of v is \(2^k\). At fixed
\(N,k,j\) there are at most \(2^j\) such paths, because forward
parities from u are forced through \(N-k\) steps. Thus the total
noninteger mass in (6) is at most
\[
             \sum_K K^{-b}\sum_{k\ge1}\rho^{-k}
                              \sum_{j\ge0}(2\lambda/3^s)^j=O_s(1).
\]
The ratio in the last sum is strictly below one with a fixed margin
since \(\lambda<(3/2)^s\) and \(s>1\). All further inverse steps
from a positive integer stay on positive integers.

## 3. Sources on the integer line

For a negative integer u reaching \(-1\), let \(\ell(u)\) count
even departures before first arrival. For a positive integer y put
\[
 \mathcal C(y)=
   \{u<0:T^j u=-1\ \text{for some }j,\quad
          K=3^{-\ell(u)}(y-u)\in\{1,5/3,7/3,9/3,\ldots\}\}.
\]
Equivalently \(3K\) is odd and at least three. Define
\[
                         D_b(y)=\sum_{u\in\mathcal C(y)}
                                               (y-u)^{-b}.
\]
At \(k=0\), (7) gives exactly the sources at y of (6), before
further integer inversions. In fact the path from u to \(-1\)
has j zeros, followed if needed by padding ones. Conversely, pad
that path to length N and apply the same word to y. The difference
formula gives \(y_N\), so all inversions are legal in the trits.
At fixed u the padding retains its weight. The weighted contribution
is \(K^{-b}(\lambda/3^s)^j=(y-u)^{-b}\).
Thus each source is counted once in the increasing limit.

Every y has at least one such u. Use \(-1\) for even y, and
\(-2\) for odd y. Moreover
\[
       y\le y-u\le3y,\qquad
       3^{\ell(u)}\le y-u,\qquad
       D_b(y)\asymp_s y^{-b}\#\mathcal C(y).                      \tag{8}
\]
Indeed \(y-u\ge3^\ell\), and \(2^\ell\le(2/3)3^\ell\) for
\(\ell\ge1\). At \(\ell=0\) the negative label must be \(-1\).

For each positive integer x put
\(v_t=T^t x\), \(i_t=\#\{l<t:v_l\text{ odd}\}\),
\(C_t=3^{i_t}2^{-t}\) and let \(U_t\) be the product defining U
through t departures. The integer part of (6) is exactly
\[
                  M(\{x\})=\sum_{t\ge0}\lambda^{-i_t}
                                      C_t^s D_b(v_t).             \tag{9}
\]
This follows from forward determinism on the integer line.
Using \(v_t U_t=C_t x\), and writing \(\alpha=\log_3 2\), we
get the useful cancellation
\[
             \lambda^{-i_t} C_t^s v_t^{-b}
                     =x^{-b} U_t^b e^{-\alpha\epsilon t}.         \tag{10}
\]
In particular the remaining exponential uses only elapsed time.

## 4. Packing and convergence

Here is the packing argument of [DYNAMICS_DYADIC §2](DYNAMICS_DYADIC.md)
with no truncation at the odd count. For \(B\ge20,\ H\ge1\),
\[
 \begin{split}
 \sum_{0\le t<H}\#\mathcal C(v_t)&\ll H+\log(2x),\\
 \sum_{0\le t<H}\#\{u\in\mathcal C(v_t):\ell(u)\ge B\}
             &\ll H/B+\log(2+H+\log(2x)).                        \tag{11}
 \end{split}
\]
Indeed (8) and \(v_t\le 2^t x\) give \(\ell\ll H+\log(2x)\).
Suppose two distinct contacts have \(\ell,\ell'\in[A,1.1A]\),
\(A\ge20\) and dates \(t,t+d\), \(0\le d\le A/10\).
Pull the second negative label back d steps along the positive
word, giving a negative integer w. This is integral since
\(v_{t+d}-u'\) is divisible by \(3^{\ell'-1}\). For \(d>0\)
w has the parity of \(v_t\), opposite to u. For \(d=0\) the labels
are distinct by assumption. Consequently
\[
                3^{0.9A-1}\le |w-u|\le 2^{1.2A},
\]
which is impossible. The lower bound follows by pulling back
divisibility and the upper one by at most d doublings. Sum the
bound \(1+10H/A\) over geometric bins, handling the bounded
grades by \(|u|\le2^\ell\). This proves (11).

Equations (8)–(11), or summation by parts, give
\[
       \epsilon M(\{x\})\ll_s x^{-b}(1+\epsilon\log(2x)).           \tag{12}
\]
The right side is summable uniformly by our choice of
\(\epsilon_0\). This proves finiteness. For each fixed x, replace
\(x^{-b}U_t^b\) in the two comparisons for (9) by \(x^{-s}U(x)^s\)
at cost \(o(1)\) after multiplying by \(\epsilon\). Indeed on any
long enough tail this is a uniformly small error by convergence
of \(U_t\), uniform continuity of powers on \([0,1]\) for the
indicated b and (11). Initial terms have vanishing scaled mass.
The lower bound from one contact per time and the upper bound
from (11) show
\[
  c_s (U(x)/x)^s\le
       \liminf_{\epsilon\downarrow0}\epsilon M(\{x\})
       \le\limsup_{\epsilon\downarrow0}\epsilon M(\{x\})
                         \le C_s (U(x)/x)^s .                      \tag{13}
\]

Put \(\nu_\epsilon=(I-A^*)M=\lambda^{-1}B^*M\). It is positive.
Since \(\|A\|\le2^{-s}\) and \(K_s=(I-A)^{-1}B\), this is (1).
The projection from raw bits to odd gaps requires care because
a half-integer can double to an odd integer. On odd x we have
\[
        \nu_\epsilon(\{x\})=\rho M(\{(3x+1)/2\})
                =M(\{x\})-2^{-s}M(\{x/2\}).                      \tag{14}
\]
On even x the quantity \((3x+1)/2\) is a half-integer as well.
For this reason, take the projection onto the integer line only
after scaling by \(\epsilon\). The error terms at all odd x
together and the even x contributions together are \(O_s(1)\)
before scaling. Formula (14) and positivity in (9) give positive
mass on every odd x. For even x, the half-integer \((3x+1)/2\)
is \(y_1\) with \(K=x+1\) and receives positive mass from (5).
The noninteger part is bounded by that of M.
Uniform summability (12) together with diagonal extraction proves
total variation precompactness. The operator \(K_s^*\) is bounded
on finite measures since \(\sum_g (3/2^g)^s<\infty\), so (2)
and (3) follow.

## 5. The cutoff and the missing estimate

Restrict (6) to \(K\le\epsilon^{-a}\). The contribution to
\(\epsilon M(\{x\})\) with \(\ell\ge B\) has upper limit
\(O_s(x^{-s}/B)\) at each fixed x by (10)–(11).
For bounded \(\ell<B\) all contributing integer states are
at most \(3^B\epsilon^{-a}\) by (7). For a bounded orbit
the result already follows from (13). Otherwise these states
are distinct, so there are \(O_B(\epsilon^{-a})\) such dates,
each with \(O_B(1)\) labels. After scaling by \(\epsilon\)
this contribution vanishes. With the occupation estimate one can
use \(O_B(\epsilon^{-0.9366a})\) dates instead. Let B grow and
apply (12) and the noninteger bound to obtain (4).

Closing (3) in the bounded direction requires control of the much
larger K terms in (6). For example, uniform summability in K of
the scaled total masses, down to arbitrarily small \(\epsilon\),
would imply this conclusion. The finiteness for each
\(\epsilon>0\) and the vanishing for every fixed K do not give
that uniform summability.


## 6. Lean scope

[DyadicLift.lean](DyadicLift.lean) checks the conversion from
congruence to equality at the separation used in (11), the
comparison of the two heights in (8), the source weight and
the full cancellation (10) in real powers. The infinite trees,
passage to the limit, and claims (1)–(4) are written arguments.
