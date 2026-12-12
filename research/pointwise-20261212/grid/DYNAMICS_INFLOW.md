# A limiting measure for the inflow of exact-denominator words

**Proposed written theorem.** Start at a fixed positive integer x
and allow arbitrary finite compositions of
\[
                   F_b(y)=(3^b y+b)/2,\qquad b=0,1 .
\]
In [DYNAMICS_REACH](DYNAMICS_REACH.md) and [BRIDGES](BRIDGES.md)
we counted distinct outputs of exact denominator \(2^k\).
Here we count the words, weighted by the derivative of the
**entire** word, and retain both the real and ternary locations.
The limiting measure detects escape on every fixed compact real
interval with nonempty interior in \((0,\infty)\).

At derivative power one each new step transports the measure by
independent bits of bias \(3/4\). Nevertheless the profile on
bounded sets at a source of zero counting exponent uses the **fair**
stationary series, integrated once in the real coordinate. It is
absolutely continuous in both coordinates. Its source is the
inflow from arbitrarily large true-orbit states. The exponent for
a more slowly escaping orbit, and a change of the bias in its
profile, have explicit formulas below.

## 1. Definitions and main conclusions

Let w be a finite chronological word, with \(F_w\) the composition
and \(A_w=3^{\#1(w)}/2^{|w|}\) its derivative. Use the natural
embedding of dyadic rationals into \(\mathbb Z_3\). For \(s>0\)
and \(k\ge1\) define a locally finite measure on
\([0,\infty)\times\mathbb Z_3\) by
\[
 \Psi_k=2^{-k}\sum_{w:\ \operatorname{den}(F_w(x))=2^k}
             (A_w x)^s\,\delta_{(F_w(x),F_w(x))}.                 \tag{1}
\]
There is no length bound. Multiple visits count separately.
Use natural logarithms. For \(a\ge0\) put
\[
 \lambda=\log3,\qquad
 P(a)=\log\frac{2^a+(2/3)^a}{2},\qquad
 p(a)=\frac{1}{1+3^a},\qquad d(p)=\log2-p\lambda .
\]
For \(p=p(a)\) let \((R_p,Z_p)\) be the real and ternary limits from
zero using iid bits of bias p, composed first bit **outermost**.
They exist by the strong law and \(d(p)>0\).
For continuous compactly supported tests \(\phi\) use
\[
 \mathcal H_{s,a}(\phi)=
     \mathbb E\int_0^\infty \phi(R_p+t,Z_p)t^{s+a-1}\,dt .          \tag{2}
\]

Write \(v_i=T^i x\) for the actual shortcut orbit, taking the
branch of the correct parity. If the orbit is bounded then
\(\Psi_k\) tends to zero **exponentially** on every compact set.
If it escapes put
\[
 U=\prod_{i:\ v_i\ {\rm odd}}\frac{3v_i}{3v_i+1}>0,\qquad
 N(Y)=\#\{i:v_i\le Y\},\qquad
 a=\limsup_{Y\to\infty}\frac{\log N(Y)}{\log Y}.
\]
Here \(0\le a\le1\). For every nonnegative test we have
\[
 \boxed{\displaystyle
   \liminf_{k\to\infty}\Psi_k(\phi)
       \ \ge\ \frac{U^s}{2\log(3/2)}\,\mathcal H_{s,0}(\phi).}      \tag{3}
\]
With unrestricted ternary coordinate and any bounded interval
I containing a positive open interval,
\[
 \boxed{\displaystyle
   \limsup_{k\to\infty}\frac1k\log\Psi_k(I\times\mathbb Z_3)=P(a).} \tag{4}
\]
The lower bound in (3) is nonzero on such intervals because
\(R_{1/2}\) has positive probability to be arbitrarily small,
by prescribing initial zeros.

For a more precise shape let \(p=p(a)\), \(h_i=\log v_i\) and
\[
 z_{ki}=\frac{k\log2-h_i}{k\lambda},\qquad
 I_0(z)=z\log(2z)+(1-z)\log(2(1-z)).
\]
Use any fixed closed interval J in \((0,1)\) containing p in
its interior. Define
\[
 w_{ki}=\frac{\exp(-k I_0(z_{ki}))}
                   {\sqrt{2\pi k z_{ki}(1-z_{ki})}}
                       \ \ (z_{ki}\in J),\qquad
 W_k=\sum_i w_{ki},
                                                                    \tag{5}
\]
with zero weights outside J. When \(a=0\) one has
\[
                  \frac{\Psi_k}{W_k}
              \ \longrightarrow\ \frac{U^s}{2\lambda}
                                   \mathcal H_{s,0}                \tag{6}
\]
vaguely, along **all** k. For general a, take any sequence
\(k\to\infty\) with \(\log W_k=P(a)k+o(k)\), which always exists.
Along such a sequence for every test \(\phi\),
\[
 \lim_{L\to\infty}\limsup_{k\to\infty}
 \left|\frac1L\sum_{l=0}^{L-1}\frac{\Psi_{k+l}(\phi)}{W_{k+l}}
   -\frac{U^s}{\lambda}\left(1-\frac{e^{-P(a)}}2\right)
                    \mathcal H_{s,a}(\phi)\right|=0.              \tag{7}
\]
No claim of (6) without averaging is made for positive a.

Each profile in (2) is an eigenmeasure for
\[
            \mathcal L_s\rho=
         \tfrac12\sum_{b=0}^1 (3^b/2)^s(F_b)_*\rho ,
\]
with eigenvalue \(e^{P(a)}\), applying each map in both coordinates.
Indeed change the integration variable to \((3^b/2)t\) and use
the bias p. Also \(\Psi_{k+1}=\mathcal L_s\Psi_k\) exactly.
All the profiles in (2) are absolutely continuous for product
Lebesgue times ternary Haar measure, using
[PR 231, AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md)
for the ternary marginal. Indeed a product-null set has null
horizontal sections at almost every trit under that marginal, and
the integration in t then gives zero. This is the only conclusion
here using AC. In contrast the fair joint series itself has a
singular law by [DYNAMICS_SOLENOID §6](DYNAMICS_SOLENOID.md).

## 2. Exact decomposition

An integer remains integral at its unique correct choice. At the
other choice it goes to an odd numerator over two. Every further
choice increases the exact denominator exponent by one. Thus the
words in (1) are obtained by following the true orbit through i
departures and taking k new bits, the first chronological bit
being wrong at \(v_i\). This also proves the asserted propagation
by \(\mathcal L_s\).
Write \(U_i\) for the product defining U restricted to dates
before i. The derivative of the true prefix times x is
\(U_i v_i\), by multiplying the individual ratios.

For a fresh fair word of k bits, write r for its grade,
\(\beta\) for its intercept and \(A=3^r/2^k\). With
\(b_i=v_i\bmod 2\), the exact formula is
\[
 \Psi_k(\phi)=
   \sum_i U_i^s\,\mathbb E\!\left[
   1_{\{\text{first chronological bit}\ne b_i\}}
    (A v_i)^s\phi(\beta+A v_i,\beta+A v_i)\right].                 \tag{8}
\]
Here and below all trit arguments before taking limits are the
images of the displayed dyadic rationals. For an escaping orbit
the \(v_i\) are distinct and only those with \(v_i\le B 2^k\)
can contribute on \([0,B]\). On a bounded orbit \(U_i\) decays
exponentially because of the odd departures on its eventual
cycle. For \(0<s'\le\min(s,1/2)\), replace \((A v_i)^s\) on
that interval by the upper bound \(B^{s-s'}(A v_i)^{s'}\);
\(\mathbb E A^{s'}=((2^{-s'}+(3/2)^{s'})/2)^k\) decays
exponentially by strict convexity between exponents zero and one.
This proves local finiteness and the bounded case.

For clarity, on escape the positive product U follows by a short
packing argument as in [DYNAMICS_SAMPLING §2](DYNAMICS_SAMPLING.md).
For starts in \([Y,2Y)\) test
\(r=\lfloor(\log_2Y)/2\rfloor\) true departures. The parity
words permute the residues modulo \(2^r\), by the odd change
in the endpoint under lifting by \(2^r\). The starts with more
than \(0.6r\) ones have a power saving in count by the binomial
bound. All other starts have images below
\(2Y(3^{0.6}/2)^r+(3/2)^r\), a power saving since
\(3^{0.6}<2\). On the path these images are distinct.
Summing reciprocal costs over octaves proves positivity.

## 3. A local estimate at a prescribed grade

Suppose \(r/k\to p\in(0,1/2]\). Given r, the probability of
a wrong first bit is
\[
       D_i(r/k),\qquad
       D_i(z)=\begin{cases} z & b_i=0,\\ 1-z & b_i=1.\end{cases}
\]
Given also that wrong bit, the outer end converges on every fixed
number of bits to iid bits of bias p by binomial ratios. This gives
joint convergence of the intercept in the two coordinates to
\((R_p,Z_p)\). In the trits, fixing any required number of outer
ones fixes that depth. In the real coordinate, the expected
square root of the intercept contributed after the first m
outer bits is \(O(\theta^m)\) for a fixed \(\theta<1\) and all
large k. In fact the bit at outer position \(j+1\) contributes
at most \(3^q/2^{j+1}\) with q ones among the first j bits.
The expected value of \(3^{q/2}\) is at most
\((1-p'+p'\sqrt3)^j\), where \(p'\) is the fraction among the
\(k-1\) free positions. Expand the product and use that any l
specified positions are all ones with probability at most
\((p')^l\), by sampling without replacement. Since \(p'\to p\)
and \((1+\sqrt3)/(2\sqrt2)<1\), summing square roots proves the
assertion. The argument includes the contribution of the fixed
innermost bit.

In particular, on any bounded range of the real translation
\(t=A v_i\), the conditional expectation of the last test in
(8) equals
\[
                         F_p(t)+o(1),\qquad
     F_p(t)=\mathbb E\phi(R_p+t,Z_p).                              \tag{9}
\]
This is uniform along all such sequences by uniform continuity,
as the translation vanishes in the trits through depth r.

## 4. An inflow on every scale

Here the only bias needed in (9) is \(p=1/2\). Put
\(\nu=d(1/2)\) and define the continuous periodic function
\[
    H(u)=\sum_{l\in\mathbb Z}3^{s(l+u)}F_{1/2}(3^{l+u}),\qquad
    \int_0^1 H(u)\,du=\mathcal H_{s,0}(\phi)/\lambda .              \tag{10}
\]
The upper end is cut off by the support of the test and the lower
tail is geometric. For fixed \(M>0\), the contribution of i with
\(|h_i-\nu k|\le M\sqrt k\) in (8) is
\[
 U_i^s\sqrt{\frac{2}{\pi k}}\,
  e^{-2(h_i-\nu k)^2/(k\lambda^2)}
       \left[\tfrac12 H((h_i-k\log2)/\lambda)+o(1)\right] .        \tag{11}
\]
Indeed the possible log-base-three translations are precisely
\(r-kz_{ki}\), \(0\le r\le k\). At any bounded distance from
zero use the local binomial estimate and (9). The remaining
negative tail is uniformly negligible after scaling by \(\sqrt k\)
by the maximal binomial atom. This proves (11) with uniform errors
inside the brackets.

Divide the log-height interval
\([\nu k-M\sqrt k,\nu k+M\sqrt k]\) into full bins of width
\(L_k=k^{1/4}\), ignoring a final piece. At the first crossing
of each left endpoint select
\[
                     m_k=\lfloor L_k/\log(3/2)\rfloor-3
\]
consecutive dates starting there. The selected blocks are disjoint
for large k. The crossing overshoot is at most \(\log2\), and all
subsequent increments in that block are at most
\(\log(3/2)+O(e^{-\nu k/2})\), since no step loses more than
\(\log2\) in height. This gives disjointness by
\(3\log(3/2)>\log2\). Throughout each block the log height
differs from the left endpoint by \(O(L_k)\), so one may use
(11) with \(M+1\) and freeze the Gaussian at that endpoint.
Also \(U_i\to U\) uniformly on the chosen blocks.

Modulo one the arguments of H on a block follow rotation by
\(-\log 2/\lambda\) with total error
\(O(L_k e^{-\nu k/2})\), by the true shortcut identity.
This irrational rotation averages H to its integral, uniformly
in the starting angle, as follows by approximation by trigonometric
polynomials. Sum (11) on the blocks for \(\phi\ge0\), using a
Riemann sum of mesh \(L_k/\sqrt k\) in the Gaussian. The lower
bound is
\[
 \frac{U^s\mathcal H_{s,0}(\phi)}{2\lambda\log(3/2)}
          \int_{-M}^M\sqrt{2/\pi}\,e^{-2u^2/\lambda^2}\,du
\]
in the lower limit. Send M to infinity to obtain (3).

## 5. Counting exponent and concentration

For escape write \(p=p(a)\). The exact tilt relation for a
binomial grade r under the fair law is
\[
  \Pr(r=j)(2^k/3^j)^b
      =e^{P(b)k}\Pr\{\operatorname{Bin}(k,p(b))=j\}.               \tag{12}
\]
It also gives the identity
\[
   a d(z)-I_0(z)=P(a)-
          \left[z\log(z/p)+(1-z)\log((1-z)/(1-p))\right].         \tag{13}
\]
The bracket is strictly positive except at p.

Given \(b>a\), we have \(N(Y)\ll_b Y^b\) for all \(Y>0\).
Thus on \([0,B]\), (8) is bounded by
\[
        B^s\mathbb E N(B/A)\ll_{b,B,s}e^{P(b)k}.                   \tag{14}
\]
Letting b decrease to a gives the upper rate in (4).
By (12), for any fixed \(\epsilon>0\), the part with
\(|r/k-p|\ge\epsilon\) is \(O(e^{(P(a)-c)k})\) for some
\(c>0\), taking b sufficiently close to a and using the binomial
large deviation bound. The part with \(|z_{ki}-p|\ge2\epsilon\)
has the same saving. Indeed if r is within the indicated tolerance
then \(A v_i=3^{r-kz_{ki}}\) would be either too large or below
\(3^{-\epsilon k}\). In the latter case use this smaller bound
in place of B in the factor \(B^s\) of (14).

The weights W have upper rate at most \(P(a)\), with an
exponential saving off every neighborhood of p. This follows
by grouping the \(h_i\) into unit intervals, applying
\(N(Y)\ll_b Y^b\) and using (13), then taking b close enough
to a. There are \(O_J(k)\) such intervals and the exponents in
(5) vary by \(O_J(1)\) in each. For \(a=0\), every k has
\(W_k\gg1\) by the first crossings in §4, or just by using
\(\gg\sqrt k\) dates starting at the crossing of \(\nu k\).
For \(a>0\) there are values \(H\to\infty\) with
\(\#\{i:h_i\in[H,H+1)\}=\exp((a+o(1))H)\), by the definition
of a and summing the unit intervals. Take k nearest to
\(H/d(p)\). At all these i we have \(z_{ki}=p+O(1/k)\), and
(13) gives \(\log W_k=P(a)k+o(k)\) along this sequence.

## 6. The profile at the top exponential rate

Work along any sequence with
\(\log W_k=P(a)k+o(k)\), using all k at \(a=0\).
On this sequence only \(z_{ki}=p+o(1)\) need be retained,
by the last section. More precisely, take successively smaller
fixed neighborhoods, or shrink one sufficiently slowly.
All sums below involving weights use the same convention as
(5). With
\[
 \xi_{ki}=(h_i-k\log2)/\lambda\pmod1,\qquad
 H_a(u)=\sum_{l\in\mathbb Z}3^{(s+a)(l+u)}F_p(3^{l+u}),
\]
we claim
\[
 \frac{\Psi_k(\phi)}{W_k}
      = \frac{U^s}{W_k}\sum_i w_{ki}D_i(p)H_a(\xi_{ki})+o(1).
                                                                    \tag{15}
\]
For retained i and \(r-kz_{ki}\) bounded, Stirling's formula
and \(I_0'(p)=-a\lambda\) give uniformly
\[
           2^{-k}\binom kr=(1+o(1))w_{ki}\,3^{a(r-kz_{ki})}.
\]
Use (9), the wrong-bit probability, and \(U_i\to U\) since
\(h_i=k(d(p)+o(1))\). The upper end in r is cut off at
\(kz_{ki}+O_B(1)\). Descending from \(\lfloor kz_{ki}\rfloor\)
the ratio of consecutive binomial masses is
\(r/(k-r+1)\le 3^{s/2}\) for large k, since \(p\le1/2\).
The factor \((A v_i)^s\) therefore gives a uniformly summable
lower tail relative to \(w_{ki}\). This proves (15), with no
restriction on the number of retained i.

We record two estimates on the weights, with errors summed in
absolute value:
\[
 \begin{split}
 \sum_i|w_{k+1,i}-e^{P(a)}w_{ki}|&=o(W_k),\\
 \sum_i|w_{k,i+1}-(2/3^{b_i})^a w_{ki}|&=o(W_k).                  \tag{16}
 \end{split}
\]
For the first estimate use (5). At retained i the change in the
logarithm of its exponential factor is
\(-I_0(p)-I'_0(p)(\log2/\lambda-p)+o(1)=P(a)+o(1)\)
by (13). For the second estimate the corresponding change is
\(-a(h_{i+1}-h_i)+o(1)\), and
\[
              h_{i+1}-h_i=b_i\lambda-\log2+O(1/v_i).
\]
The square-root prefactors change by ratios tending to one.
Both substitutions change the argument z by \(O(1/k)\) on
the union of the relevant index sets. Away from any fixed
neighborhood of p the weights on either side have an exponential
saving by §5. These facts prove (16), including the edges of J.
In particular
\[
 W_{k+1}/W_k\to e^{P(a)},\qquad
 \frac1{W_k}\sum_i w_{ki} D_i(p)\to 1-\frac{e^{-P(a)}}2 .         \tag{17}
\]
For the last limit note the exact identity
\(D_i(p)=1-(2/3^{b_i})^a/(2e^{P(a)})\), and
\(w_{k0}=o(W_k)\) since \(z_{k0}\to\log2/\lambda>1/2\).

For \(a=0\) the second estimate in (16) says that consecutive
weights can be shifted by one at negligible total cost.
Also \(\xi_{k,i+1}=\xi_{ki}-\log2/\lambda+o(1)\) modulo one
on the retained set. Hence any weak limit of the normalized
weighted angles is invariant under this irrational rotation.
It is uniform by the Fourier coefficients. Now
\(D_i(p)=1/2\), and the integral of \(H_a\) over the angle
is \(\mathcal H_{s,a}(\phi)/\lambda\) by the change of variable
in (10). This proves (6).

For arbitrary a and fixed l the first estimate in (16)
transfers the normalized weights from k to \(k+l\) with
vanishing total cost, by iteration, since (17) ensures the same
top rate at each succeeding k. The angles change by exactly
\(-l\log2/\lambda\) modulo one. Average (15) over these l
for fixed L, then let L increase. Uniform convergence of
the rotation averages of \(H_a\), and (17), give (7).

Finally choose a nonnegative continuous test at most one,
depending only on the real coordinate, supported inside I
with positive \(\mathcal H_{s,a}\) mass. By (7) there is a
fixed L such that along the sequence provided in §5 some
\(0\le l<L\) gives a positive constant lower bound for
\(\Psi_{k+l}(\phi)/W_{k+l}\). By (17) these denominators
have the required exponential rate. This proves the remaining
inequality in (4).

## 7. Scope

A subexponential bound on (1) at one positive derivative power
on a single nontrivial compact interval would already give
\(N(Y)=Y^{o(1)}\) on any escaping orbit. A subsequence tending to
zero there would rule out escape entirely. Neither estimate is
proved here. The absolutely continuous inflow in (2) describes
the one-sided limits compatible with large ordinary states.
It concerns weighted words and does not bound their pointwise
multiplicities at fixed outputs.

[DynamicsInflow.lean](DynamicsInflow.lean) verifies the exact
prefix derivative, the wrong-bit probability identity in (17),
the tilt identity for a given grade and the elementary relations
between branch weights and bias.
The probabilistic and asymptotic arguments are written proofs.
