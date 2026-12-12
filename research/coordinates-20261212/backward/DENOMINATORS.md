# Sampling the real and ternary coordinates at rational points

**PROPOSED written results, conditional on the strict-column estimate
in §1.** On positive integers use
\(T(2m)=m,\ T(2m+1)=3m+2\). For a positive rational \(x=m/q\)
with m and q odd, the next-odd map is
\[
         Sx=(3x+1)2^{-k},\qquad k=v_2(3m+q).
\]
The definition does not require reduced fractions. Only positive
integers q coprime to six will be used for sampling. Put
\(\nu=\log 2-\frac12\log3\).

We construct a **single** nonnegative lower semicontinuous function
F on \(\mathbb R\times\mathbb Z_3\) from the joint fair series,
without solving the fate of any forward trajectory. Its samples
\[
          D(q)=\sum_{\substack{m>0\\m\ {\rm odd}}}
                                      F(m/q,m/q)
\]
satisfy
\[
 \boxed{\quad 0\le q\nu-D(q)=o(q).\quad}                          \tag{1}
\]
The deficit is nondecreasing under divisibility. If even one
positive integer trajectory escapes, there is a fixed \(c>0\)
such that
\[
                  D(q)\le q\nu-c\quad\text{for every such q}.     \tag{2}
\]
Thus the question is at the **absolute** scale. The companion
[Fourier estimate](PRIME_AVERAGES.md) proves vanishing discrepancy
at that scale after a weighted prime average for almost every
translation. The actual translation is zero. This implication
tests escape only, allowing other bounded cycles.

For \(q=1\) compare [PR 231, FLUX](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/FLUX.md).
Its ordinary balance is a motivation. The proof here keeps the
real threshold that removes incoming negative rationals for
general q. It does not assume a predecessor lower bound or the
[real density theorem](REAL_TRACE.md).

## 1. Input, conventions and definition of F

Let \(F_0(u)=u/2,\ F_1(u)=(3u+1)/2\). For a finite bit word w,
compose with its leftmost bit outermost and write
\(F_w(u)=\beta_w+A_w u\), \(A_w=3^d 2^{-t}\) for length t
and d ones. Put \(D_w=22t-35d\). A word is legal at
\(z\in\mathbb Z_3\) if \(z_w=(z-\beta_w)/A_w\in\mathbb Z_3\).
This fixes one cylinder of depth d in z. A strict word has
\(D>0\) at every nonempty prefix.

At the j-th one stop exactly, with no trailing zeros. At \(j=0\)
use the empty word. Define finite measures
\[
 \begin{split}
 U_j^z &=\sum_{w\ {\rm legal\ at}\ z} A_w\,\delta_{\beta_w},\\
 V_j^z &=\sum_{\substack{w\ {\rm legal\ at}\ z\\ w\ {\rm strict}}}
                              A_w\,\delta_{\beta_w}.
 \end{split}
\]
These sums use only the specified stopping rule. In particular the
mass of \(U_j^z\) is \(\rho_j(z)\), the density on j-trit cylinders
of the fair series. It has mean one for additive Haar probability.
Strict marks lie in a fixed \([0,C]\), by summing a geometric
bound on the prefix slopes.

**Input (S).** The strict measures \(V_j^z\) tend uniformly to
measures \(\mu_z\) in bounded Lipschitz norm with error
\(O_L((1+j)^{-L})\) for every \(L>0\). The masses satisfy
\[
      c_0 1_{z\ {\rm unit}}\le\Lambda(z):=\mu_z(1)\le C_0.
\]
This is (4) and the accompanying mass bounds in
[PR 231, TERNARY_TRACE §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md),
including its signed source input. We take (S) as a hypothesis
with that review boundary. In particular \(\mu_z\) varies
continuously with z, with modulus \(O_L((1+n)^{-L})\) on
n-trit cylinders since \(V_n^z\) uses only n trits.

Let \(\mathcal N\) be the words attaining a weak minimum of D
at their last date, including the empty word. A nonempty such
word ends with a one. Cut a stopped word at the **last** date
of its minimum, so the remaining word is strict. Hence
\[
      U_j^z=\sum_{\substack{w\in\mathcal N\ {\rm legal\ at}\ z\\d\le j}}
                 A_w(F_w)_*V_{j-d}^{z_w}.                        \tag{3}
\]
Write
\[
 \begin{split}
 \mathcal U^z&=\sum_{w\in\mathcal N\ {\rm legal\ at}\ z}
                                  A_w(F_w)_*\mu_{z_w},\\
 K(v,z)&=\mathcal U^z([0,v)),\qquad K_j(v,z)=U_j^z([0,v)),\\
 F(v,z)&=\frac{K(v,z)}{v(3v+1)}\quad(v>0).
 \end{split}
\]
Take \(K,K_j,F=0\) for \(v\le0\). On compact sets the summands
of K are lower semicontinuous by the open threshold, weak
continuity and clopen legality. In particular F is lower
semicontinuous, and for every \(v,z\)
\[
                         K(v,z)\le\liminf_j K_j(v,z).             \tag{4}
\]
For (4), retain any finite collection in (3) and pass to lower
limits using (S).

Haar integration of the sum of legal weights for words of grade
d in \(\mathcal N\) gives \(\sum 2^{-t}\), exponentially small
in d for \(d\ge1\). Indeed their d-th one arrives by
\(\lfloor35d/22\rfloor\), a binomial upper-tail event. Therefore
(3) tends weakly for Haar-almost every z to \(\mathcal U^z\),
with an integrable mass majorant. It follows that \(\mathcal U^z\)
is the unnormalized real disintegration of the joint series
\[
    (B,Z)=\sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)}
                           \quad\text{in }\mathbb R\times\mathbb Z_3,
       \qquad \Pr(G_i=k)=2^{-k}
\]
with independent positive gaps. To check this test first by a
continuous bounded function of B times a fixed cylinder indicator
in z. Integration against \(U_j^z\) gives exactly the stopped
prefix expectation when j reaches that cylinder depth. Pass to the
limit on both sides. Finally
\[
 \int_{\mathbb R}\int_{\mathbb Z_3} F(v,z)\,dz\,dv
     =\mathbb E\int_B^\infty\frac{dv}{v(3v+1)}
     =\mathbb E\log(1+1/(3B))=2\nu.                               \tag{5}
\]
For the last step use \(B\stackrel d=(3B'+1)2^{-G_1}\) with
independent copy \(B'\). The logarithm is integrable since
\(B\ge2^{-G_1}\) and \(\mathbb E\sqrt B<\infty\) by geometric
summation of the square roots in the series.

## 2. Finite transport on the actual lattice

For \(X_q=\{m/q:m>0,\ m\ {\rm odd}\}\) write
\[
 M_j(x)=K_j(x,x)/x,\quad c(x)=3x/(3x+1),\qquad
 D_j(q)=\sum_{x\in X_q}(1-c(x))M_j(x).
\]
At \(j=0\), \(M_0(x)=1/x\). For any positive y in this lattice,
\[
                M_{j+1}(y)=\sum_{\substack{x\in X_q\\ Sx=y}}
                                             c(x)M_j(x).         \tag{6}
\]
Indeed an outer gap k gives \(x=(2^k y-1)/3\). Trit legality
gives division by three of the incoming numerator; the cutoff
in \(K_j\) requires positivity. The numerator is then odd and
the odd target makes k the full valuation. Dividing the slope
\(3/2^k\) by y gives \(c(x)/x\). Also the reduced denominator
is unchanged since both two and three are units modulo q.

Define the ordered harmonic difference
\[
       J_j(q)=\lim_{Y\to\infty}\sum_{\substack{x\in X_q\\x\le Y}}
                                                 (M_j(x)-1/x).
\]
For \(v>(3/2)^j\) all possible marks satisfy the strict cutoff
\(\beta_w<v\) by comparison with j consecutive ones. Thus in
this range \(K_j(v,z)=\rho_j(z)\). The trit densities on the odd
numerators have period \(3^j\) in the progression index and mean
one. This proves convergence. For \(Y>(3/2)^j\) the remaining
tail is \(O(3^j/Y)\) by partial summation, using nonnegativity
to bound incomplete-period sums.

The flux identity is
\[
                  J_{j+1}(q)-J_j(q)=q\nu-D_j(q).                 \tag{7}
\]
To see this, use (6) and let Y grow. The loss terms converge
absolutely by \(K_j\le 3^j\). The remaining sum has weight
\(M_j(x)(1_{Sx\le Y}-1_{x\le Y})\). For a fixed valuation k,
the first cutoff is \(x\le(2^kY-1)/3\). There is one class of
numerators modulo \(2^{k+1}\), all odd, and the trit factor has
mean one on that class by coprimality. The contribution tends to
\(q 2^{-k-1}\log(2^k/3)\). Summing gives \(q\nu\).
For domination at \(2^k>2q,\ k\ge2\), the least positive
numerator in the class is at least
\((2^k-q)/3>2^k/6\). On \(Y<x\le2^kY/3\) sum the reciprocal
over that progression by its largest term plus an integral. This
gives \(O(3^j q(1+k)2^{-k})\) uniformly in large Y, as needed.

## 3. The deficit and a fixed escaping orbit

First we show
\[
                  \liminf_{j\to\infty} J_j(q)/j\ \ge 0.          \tag{8}
\]
We use this simple consequence of (3). For each \(\epsilon>0\)
there is a bounded nonnegative function h of finitely many trits,
of Haar mean at least \(1-\epsilon\), such that
\[
           K_j(v,z)\ge h(z)\qquad (v\ge V,\ j\ge j_0)             \tag{9}
\]
for all z and some finite \(V,j_0\). Retain a finite sum of the
terms in \(\mathcal U^z\) capturing all but \(\epsilon/3\) of the
mean mass. Choose V larger than the largest possible transformed
strict mark from those terms. Their scalar sum in (3) then
converges uniformly by (S). Approximate the continuous limiting
sum from below by a finite-cylinder function, allowing a further
small uniform margin for the convergence and clipping below at
zero. This proves (9).

Apply (9) between V and \(Y_j=e^{Bj}\), \(B>\log3\) fixed.
The negative contribution below V is bounded independently of j.
The tail after \(Y_j\) is negligible by §2. Over the intervening
range, periodicity and the mean of h give the lower bound
\(-\epsilon q Bj/2+O_{q,\epsilon,B}(1)\) for the harmonic
difference. Let \(\epsilon\) decrease to zero. This proves (8).

The same argument works after restricting to the subset
\(X_q^\circ\) of **reduced** denominator exactly q. The
progression means are unchanged, since the condition on the
numerator uses only primes of q which are coprime to six.
Equivalently apply inclusion-exclusion to the finite-period
tail and the background sum (9). In (7) the coefficient q
becomes Euler's totient \(\varphi(q)\), by the same argument or
by subtracting the proper denominator terms. Equations (4),
(7) and (8), using Fatou on the Cesàro averages of the
nonnegative losses, give
\[
           \Delta^\circ(q):=\varphi(q)\nu-
                       \sum_{x\in X_q^\circ}F(x,x)\ge0,\qquad
              q\nu-D(q)=\sum_{d\mid q}\Delta^\circ(d).            \tag{10}
\]

Now suppose an integer orbit escapes. Choose an odd integer x on
it which is a trit unit and exceeds the strict mark bound C.
There are arbitrarily large such states because the first odd
transition produces a unit and every subsequent odd state is one.
For some \(c_1>0\) we have \(K_r(x,x)\ge c_1\) at all \(r\ge r_0\)
by (S). For \(y_i=S^i x\) and \(0\le i\le j-r_0\), (6) gives
\[
             M_j(y_i)\ge \frac{c_1}{x}
                       \prod_{l<i}c(y_l)\ge c_2>0 .
\]
The product has a positive lower bound by the reciprocal packing
in [STRIP §3](STRIP.md#3-separating-the-two-types-of-failure).
The \(y_i\) are distinct, and \(y_i+1\le (3/2)^i(x+1)\).
In (8) for \(q=1\) retain this improved bound at the \(y_i\)
between V and \(Y_j\). Only a fixed number lie below V. The
background cost \(\sum h(y_i)/y_i\) is bounded for each fixed
\(\epsilon\) by the same reciprocal packing. Consequently the
lower limit in (8) for \(q=1\) is at least \(c_2\).
Now (7) gives \(\Delta^\circ(1)\ge c_2\). This proves (2) by
(10), with the same constant at every denominator.

## 4. Relative convergence and the point that remains

Let
\[
   \mathcal S=(\mathbb R\times\mathbb Z_3)/
                        \{(2m,2m):m\in\mathbb Z\},\qquad
   f([u,z])=\sum_{m\in\mathbb Z\ {\rm odd}} F(u+m,z+m).
\]
This defines a nonnegative lower semicontinuous function on the
compact group, of mean \(\nu\) by (5) using \(du\,dz/2\) on
\([0,2)\times\mathbb Z_3\). The subgroup
\(\Gamma_q=\{[2i/q,2i/q]:0\le i<q\}\) has
\[
                \sum_{\gamma\in\Gamma_q} f(\gamma)=D(q).
\]
Here q is odd, so translating by the odd integers supplies each
positive odd numerator exactly once. The subgroups equidistribute
as q tends to infinity through the allowed values. For example,
on finitely many trits, split i into classes modulo \(3^h\)
for fixed h. In each class the real coordinates become uniform on
\([0,2)\) and the trit residues over all classes are permuted by
\(2/q\). This gives convergence for continuous tests. Lower
semicontinuity now gives \(\liminf D(q)/q\ge\nu\).
Together with (10) this proves (1).

The absolute error \(q\nu-D(q)\) lies between zero and \(o(q)\).
Even a uniform \(O(1)\) estimate would leave (2) possible. The
open step is an absolute bound tending to zero along some
denominators, or an averaged version with the same consequence.
