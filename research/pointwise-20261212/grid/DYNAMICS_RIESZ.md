# Escape as a weak first moment of one ternary potential

**Proposed written theorem.** The inputs are the shortcut parity
permutation and an elementary product bound, both recalled below.
A single function of the tilted ternary random series detects
escape by the vanishing of its weak first-moment tail. Its sum
and maximum versions differ by a random variable in a strictly
higher moment space. A separate crossing statistic recovers
the exact Dirichlet sum of the escape weights. These conclusions
make no assumption on speed or parity frequency of an escaping
orbit. Proving the vanishing remains open. The test allows other
bounded cycles.

The tilted law appears in
[AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md).
The Riesz method is suggested by
[HARMONIC §§4–5](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/HARMONIC.md).
Neither of their theorems on regularity or uniqueness is
needed here.

## 1. Statement

Fix \(1<s\le\log_2(5/2)\) and put
\[
   p=1-2^{-s},\qquad q=\frac{3^s}{2^s-1},\qquad
   \beta=\log_3 q .
\]
Let \(\sigma_s\) be the law on \(\mathbb Z_3\) of
\[
 Z=\sum_{j\ge1} 3^{j-1}2^{-g_1-\cdots-g_j},\qquad
 \Pr(g_i=k)=p(1-p)^{k-1}\quad(k\ge1)
\]
with independent gaps. For \(y=1,2,\ldots\) put
\[
 D_y(z)=\frac{|z-y|_3^{-\beta}}{(y+1)^s},\qquad
 M_s(z)=\sup_{y\ge1} D_y(z),\qquad
 G_s(z)=\sum_{y\ge1}D_y(z).
\]
Write \(T(2u)=u,\ T(2u+1)=3u+2\). With the product over
**odd departures** only define
\[
 U(x)=\prod_{\substack{i\ge0\\T^i x\ {\rm odd}}}
           \frac{3T^i x}{3T^i x+1},\qquad
 W_s=\sum_{x>0\ {\rm odd}}\left(\frac{U(x)}x\right)^s.
\]
There is some \(\epsilon=\epsilon(s)>0\) such that, under \(\sigma_s\),
\[
  M_s,G_s\in L^{1,\infty},\qquad
  0\le G_s-M_s\le \sum_y \min(y,D_y)\in L^{1+\epsilon}.         \tag{1}
\]
For \(F=M_s\) and \(F=G_s\) we have
\[
 \boxed{\displaystyle
 W_s/q\ \le\ \liminf_{L\to\infty} L\sigma_s(F>L)
 \ \le\ \limsup_{L\to\infty} L\sigma_s(F>L)\ \le\ C_s W_s.}    \tag{2}
\]
In particular \(L\sigma_s(G_s>L)\to0\) iff every positive
trajectory is bounded. Indeed \(U(x)>0\) iff x escapes.

Here \(2^s<q<3\). The lower bound follows from
\((3/2)^s>3/2\ge2^s-1\), the upper one from strict convexity of
\(\log q\) in s and its equal values at 1 and 2. Thus \(\beta<1\),
and under Haar the sum even has a finite r-th moment for all
\(1\le r<1/\beta\), by Minkowski. The problem in (2) concerns
sampling by the tilted law. Its proposed absolute continuity
in this range alone does not settle the weak endpoint.

## 2. Exact change of counting measure

Start at any odd \(x\ge1\). Write
\[
  y_t=T^t x,\quad j_t=\#\{i<t:y_i\ {\rm odd}\},\quad
  A_t=3^{j_t}2^{-t},\qquad
  b_t=\left(\frac{A_t}{y_t+1}\right)^s.
\]
For the product \(U_t\) through departures \(i<t\),
\(A_t x=y_t U_t\) by induction. Consequently
\[
 b_t\le x^{-s},\qquad b_t\longrightarrow b(x)=(U(x)/x)^s.
                                                               \tag{3}
\]
A bounded trajectory repeats and has infinitely many odd departures,
so \(U=0\). Otherwise it has distinct sites and tends to infinity.
To see the positivity of U, count sites on this path in \([X,2X)\),
taking \(k=\lfloor (\log_2 X)/2\rfloor\). The first k shortcut
parities permute the classes modulo \(2^k\). Indeed adding \(2^k\)
preserves them and changes the k-th iterate by an odd number, giving
the induction step. Sites with at least \(0.6k\) ones have a power
saving in cardinality by the fair binomial tail. The others have
distinct images after k steps, all below
\(2X(3^{0.6}/2)^k+(3/2)^k\), a power saving too. Thus reciprocals
on the path sum to a finite number by octaves. Use
\(-\log(3y/(3y+1))\le 1/(3y)\). This proves (3) and the assertion
on escape.

Put \(B_j(y)=y+3^j\mathbb Z_3,\ H_j(y)=q^j/(y+1)^s\), and
\(h_t=H_{j_t}(y_t)\). For each \(j\ge1,\ y\ge1\) we have
\[
        H_j(y)\sigma_s(B_j(y))
     =\sum_{\substack{x>0\ {\rm odd},\,t\ge1\\
                  j_t(x)=j,\ y_t(x)=y}} b_t(x).               \tag{4}
\]
In fact a j-gap prefix of total length t has probability
\((2^s-1)^j2^{-st}\). Its cylinder condition is exactly integrality
of the successive inversions \(z\mapsto(2^g z-1)/3\) starting at
y. This follows by taking one inverse in the series congruence at
a time. Each inverse gives a positive odd integer whenever integral.
In forward time each segment begins with an odd departure and
uses \(g-1\) halvings. The last endpoint y may be even, so the last
segment may stop before the next odd. Conversely every pair on the
right decomposes uniquely in this way, read from the end. Multiplying
the prefix probability by \(H_j(y)\) gives \(b_t\).

The choice of shift \(y+1\) makes the height strictly increasing:
\[
 \frac{h_{t+1}}{h_t}=
 \begin{cases}
   2^s/(2^s-1),& y_t\ {\rm odd},\\
   ((y_t+1)/(y_t/2+1))^s,& y_t\ {\rm even}.
 \end{cases}                                                   \tag{5}
\]
Both ratios lie in \([3/2,q]\). At the odd steps the ratio is
at least \(5/3\). Iterating these observations gives
\[
 h_t\ge\frac{(3/2)^t}{(x+1)^s},\qquad
 h_t\ge\frac{(5/3)^{j_t}}{(x+1)^s},\qquad
 y_t+1\le(3/2)^{j_t}(x+1)
       \le h_t^{4/5}(x+1)^{1+4s/5},                           \tag{6}
\]
where \((3/2)^5<(5/3)^4\).

The following exact crossing test is immediate. Write
\(e(y)=1_{\{y\ {\rm odd}\}}\). Then
\[
 \boxed{\displaystyle
 \lim_{L\to\infty}
 \sum_{\substack{j\ge1,\ y\ge1\\
 H_j(y)\le L<H_{j+e(y)}(Ty)}} H_j(y)\sigma_s(B_j(y))
       = W_s.}                                                 \tag{7}
\]
By (4) each x contributes \(b_t\) at exactly one t when \(L>q\).
That t tends to infinity. Apply (3) by dominated convergence.
Formula (7) remains true for every \(s>1\) since the ratios in
(5) remain uniformly greater than one. In a truncated sum through
grade J, an omitted crossing has \(t>J\) and \(h_t\le L\).
Thus for the original range of s, the omitted mass is bounded
by the sum of \(x^{-s}\) over \(x+1>((3/2)^J/L)^{1/s}\).
For fixed j the labels in (7) are finite and the cylinders can
be evaluated by reducing gaps modulo the order of 2 modulo \(3^j\)
and summing geometric progressions.

## 3. The maximal tail

For \(L\ge1\) the event \(D_y>L\) is a single \(B_j(y)\) with
\(L<H_j(y)\le qL\), uniquely. Write \(N_L(z)=\#\{y:D_y(z)>L\}\).
Summing (4) yields
\[
   L\mathbf E_{\sigma_s} N_L
    =\sum_{x>0\ {\rm odd}}\ \sum_{t:\, L<h_t\le qL}
                         \frac{L}{h_t} b_t(x).                \tag{8}
\]
Each x has between one and a bounded number \(C_s\) of such
times by (5). Hence \(L\mathbf E N_L\ll_s1\), and by (3)
we can replace \(b_t(x)\) by \(b(x)\) with total error \(o(1)\).

At most one of the y counted by \(N_L(z)\) can be at most L.
Indeed their defining moduli \(3^j\) all exceed L since \(q<3\).
Two distinct such labels cannot agree modulo the smaller modulus.
For the labels \(y>L\) in (8), (6) shows that
\(x+1\gg_s L^\eta\), where \(\eta=1/(5+4s)>0\). Consequently
\[
  L\mathbf E (N_L-1)_+
       \le L\sum_{y>L}\sigma_s(D_y>L)
       \ll_s L^{-\eta(s-1)}.                                  \tag{9}
\]
In particular the exact tail formula is
\[
  L\sigma_s(M_s>L)=
     \sum_{x>0\ {\rm odd}} b(x)
              \sum_{t:\,L<h_t\le qL}\frac{L}{h_t} +o(1).        \tag{10}
\]
It gives (2) for \(M_s\). The inner sum may depend on the
specific orbit and threshold.

## 4. Controlling the sum minus the maximum

For every \(L>0\) we have
\[
        (N_L(z)-1)_+\le \#\{y>L:D_y(z)>L\},
\]
trivially for \(L<1\). Integration in L proves the inequality in
(1) wherever the sum is finite, and first gives
\(G_s\le M_s+\sum_y\min(y,D_y)\) with extended values.

On an octave \(R\le y<2R\), \(R=1,2,4,\ldots\), put
\(F_R=\sum_{R\le y<2R}\min(y,D_y)\). Uniformly in z,
\(F_R\ll_s R\). Indeed take the first j with \(3^j>2R\). At most
one pole in this interval matches at depth j, and it is clipped at
\(2R\). The remaining sum is bounded by
\[
       R^{-s}\sum_{0\le k<j} q^k (1+R/3^k)\ll_s R^{1-s}.
\]
For the expectation, use
\[
 \min(y,D_y)\le \sum_{j\ge0:\ H_j(y)\le 2qR}
                              H_j(y)1_{B_j(y)}.
\]
This includes the full value if \(D_y\le 2qR\), or at least
one term greater than \(2R\) otherwise. Grade zero contributes
\(O_s(R^{1-s})\) in total. In all other grades use (4). The
conditions \(y_t\ge R,\ h_t\le2qR\) imply \(x+1\gg_s R^\eta\)
by (6), and there are \(O_s(1+\log R+\log x)\) eligible times
per x, again by (6). We get
\[
           \mathbf E F_R\ll_s (1+\log R) R^{-\eta(s-1)}.
\]
Hence \(\mathbf E F_R^{1+\epsilon}\ll_s
(1+\log R)R^{\epsilon-\eta(s-1)}\), which gives summable norms
over octaves when \(0<\epsilon<\eta(s-1)\). This finishes (1).
Use \(\{G_s>L\}\subseteq\{M_s>(1-\delta)L\}\cup
\{G_s-M_s>\delta L\}\) and then let \(\delta\downarrow0\)
to finish (2).

## 5. An exact stationary defect

The same weighted sum \(W_s\) measures failure of naive stationary
integration. With \(a=2^{-s}=1-p\) set
\[
   Rf(z)=a f(z/2)+p f((3z+1)/2).
\]
The tilted law is stationary for R by the memoryless first gap.
Write \(w(y)=(y+1)^{-s}\) and set
\[
 c=p\sum_{y\not\equiv2\ (3),\ y\ge1}w(y),\qquad
 D(z)=\sum_{x\ge1\ {\rm even}}
             \big(w(x)-w(x+1)\big)|z-x|_3^{-\beta}.
\]
Then
\[
  R G_s-G_s=c-D\in L^1(\sigma_s),\qquad
  \boxed{\displaystyle
    \int(R G_s-G_s)\,d\sigma_s=(1-q^{-1})W_s.}                  \tag{11}
\]
Indeed, the first branch gives the poles at \(x=2y\) with
coefficient \(a w(y)=w(x+1)\). In the other branch \(y\equiv2\)
gives \(x=(2y-1)/3\) with coefficient \(p q w(y)=w(x)\).
All other terms of this branch give c. This proves the pointwise
difference a.e., using (1) and stationarity for finiteness.

Put \(D_0=\sum_{x\ {\rm even}}(w(x)-w(x+1))\). The expansion
\[
     |z-y|_3^{-\beta}=1+(1-q^{-1})
                              \sum_{j\ge1}q^j1_{B_j(y)}(z)
\]
and (4) give
\[
 \mathbf E D
 =D_0+(1-q^{-1})
      \sum_{x>0\ {\rm odd}}\ \sum_{t\ge1:\,y_t\ {\rm even}}
                                     (b_t(x)-b_{t+1}(x)).
\]
For even \(y_t\) the difference is exactly
\(A_t^s(w(y_t)-w(y_t+1))\). At odd departures it vanishes,
including at \(t=0\). Hence the inner sum is \(w(x)-b(x)\)
by (3), proving integrability. Finally,
\(c-D_0=(1-q^{-1})\sum_{x\ {\rm odd}} w(x)\), by summing the
same two branch coefficient identities, since
\(\sum_{y\equiv2}p w(y)=q^{-1}\sum_{x\ {\rm odd}} w(x)\).
This proves (11).

In particular simply pairing a difference with the stationary
law, even after establishing integrability of that difference,
would require a further argument here. Establishing
\(G_s\in L^1(\sigma_s)\) would suffice. The weak vanishing in
(2) is the condition proved equivalent to boundedness.

## 6. Verification scope

[DynamicsRiesz.lean](DynamicsRiesz.lean) checks a deterministic
finite separation inequality for poles, the bound of one small
pole per level, a finite version of the clipping inequality in
(1), and the geometric crossing argument used in (7). The
probability, counting, orbit and asymptotic statements are
written proofs.
