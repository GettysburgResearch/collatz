# The dyadic part measures a prefix followed by fair bits

**PROPOSED written theorem, conditional on (S) in
[DENOMINATORS §1](DENOMINATORS.md).** Use
\(f_d, G, K^{[d]}, F^{[d]}\) as in
[LOG_MULTIPLIER](LOG_MULTIPLIER.md). For \(d\ge1\) put
\[
 C_d(n)=\frac1n\sum_{a=0}^{n-1} f_d(2\cdot3^d a/n)-\nu .
\]
This is the sampled Fourier sum on multiples of n from
[FREQUENCIES](../section/FREQUENCIES.md), extended to even n.
Indeed \(f_d\) is continuous for \(d\ge1\) at all the
sampled points when \((n,3)=1\). At a possible zero real
argument the trit class is a nonunit, where \(K^{[d]}\)
vanishes. For all other terms use atomlessness of B and the
uniformly convergent tail at fixed d.

Let q be fixed and prime to six. On the lattice
\(X_q=\{m/q:m>0,\ m\ {\rm odd}\}\) use the sets
\(E_{i,\theta}, E_{\infty,\theta}\), strict masses
\(s_\theta\), and escape weights of
[RATIONAL_FLUX](RATIONAL_FLUX.md), at \(\theta=22/35\).
Write \(E_i,E_\infty,s\) for them here. Put
\[
       w(x)=s(x)c_\infty(x)/x,\qquad
        \sum_{x\in E_\infty} w(x)=\Delta(q),\qquad
               \gamma=\log_2 3,\quad T_d=\lfloor\gamma d\rfloor .
\]
Write \(Q_t(x)\) for the number of odd departures during the
first t shortcut steps from x. Define the elementary finite sum
\[
        H_d(x)=\sum_{t=1}^{T_d}
            \Pr\{Q_t(x)+\operatorname{Bin}(T_d-t,1/2)\le d\}.
\]
Thus the prefix is the actual one, and the remaining bits
through the critical time are independent fair bits. We prove
\[
   \boxed{\displaystyle
     \sum_{k\ge1} C_d(q2^k)
          =\frac1q\sum_{x\in E_\infty}w(x)H_d(x)+o_q(d).}        \tag{1}
\]
The left series is absolutely convergent at each d. It is
the dyadic valuation weight on the nonzero Fourier numerators
divisible by q, in the sense of summing the individual
divisibility traces. The elementary bound \(H_d\le T_d\)
gives
\[
          -o_q(d)\le\sum_{k\ge1} C_d(q2^k)
                         \le \frac{\gamma d}q\Delta(q)+o_q(d).
                                                                    \tag{2}
\]
The main term is also bounded below by a positive multiple of
\(d\Delta(q)/q\), as shown in §5. In particular this part
of a log multiplier cannot be omitted when testing for escape.

## 1. Removing a prescribed number of binary digits

For \(k\ge0\), the sample with \(n=q2^{k+1}\) is
\[
    C_d(n)+\nu=\frac1{2q2^k}
          \sum_{m>0}F^{[d]}(m/(q2^k),m/(q2^k)).
\]
In fact the odd translates in the fold, together with the
n shifts, run through every numerator once. For each real
argument the translation from the odd integer m in the fold
is a multiple of \(3^d\) in the trits.

Expose k independent outer bits e with
\(F_e(x)=\beta_e+A_e x\), \(b=\#1(e)\).
Writing \(v=m/(q2^k)\) gives
\(x=(v-\beta_e)/A_e=(m-q2^k\beta_e)/(q3^b)\).
The trit test requires the numerator of this last expression
to be divisible by \(3^{\min(b,d)}\), leaving
\(h=(d-b)_+\) trits to be tested on the remaining series.
Thus x runs through the positive grid with denominator
\(Q=q3^{(b-d)_+}\), and the conditional contribution to
\(K^{[d]}(v,v)\) before averaging e is
\(3^{\min(b,d)}K^{[h]}(x,x)\). Define
\[
           M^{[h]}(x)=K^{[h]}(x,x)/x,\qquad
           J_e(x)=\frac{A_e x}{F_e(x)}
                                   \frac1{3F_e(x)+1}.
\]
The result is
\[
 C_d(q2^{k+1})=
    \tfrac12\mathbb E_e\left[
      \frac1Q\sum_{m>0} M^{[h]}(m/Q) J_e(m/Q)
                -\int_0^\infty J_e(x) G(x)\frac{dx}x\right].     \tag{3}
\]
For the integral use stationarity
\(G(v)=\mathbb E_e G((v-\beta_e)/A_e)\), setting G zero
on nonpositive arguments, then change variables.
Its average with factor \(1/2\) is \(\nu\).

If \(b>d\) then \(M^{[h]}=G(x)/x\). The bracket in (3)
is \(O((1+\log Q)/Q)\), uniformly in e. Indeed
\(J_e\) is a product of monotone functions valued in
\([0,1]\). On each octave in \([1/Q,1]\) the total variation
of \(G(x)/x\) is bounded using \(G(x)\le2x\).
The range above one has bounded variation and below
\(1/Q\) the function is bounded. Ordinary grid quadrature
gives the claim. Since
\(\tfrac12\sum_{k\ge b}\binom kb2^{-k}=1\),
the total absolute cost from \(b>d\) is \(O_q(1)\).

## 2. Summing to a real height profile

In physical order take an independent fair bit sequence,
with \(n_i\) the time of its i-th one, starting the indexing
at one. Set
\[
 V_b=\sum_{i=1}^b 2^{n_i-1}/3^i,\quad
 L_b(y)=\mathbb E\left[\frac y{y+V_b}
                                  -\frac y{y+V_{b+1}}\right],
   \quad \Phi_b(y)=\sum_{a=0}^b L_a(y)
                            =\mathbb E\frac{V_{b+1}}{y+V_{b+1}} .
\]
Here \(V_0=0\), and the first bit need not be odd.
Reversing the k independent bits of (3), asking for b ones
and then taking one further odd departure gives exactly
\[
       \tfrac12\sum_{k\ge0}\mathbb E_e
                           [1_{\#1(e)=b}J_e(y)]=L_b(y).
\]
Indeed \(A_e y/F_e(y)=y/(y+V_b)\) for those chronological
bits. A further odd departure reduces this quantity by
\(J_e(y)\), and the position of that departure is \(n_{b+1}\).

It follows that
\[
  \sum_{k\ge1} C_d(q2^k)=
       \frac1q\sum_{b=0}^d\sum_{y\in Y_q}
                   M^{[d-b]}(y)L_b(y)-2\nu d+O_q(1),              \tag{4}
\]
where \(Y_q=\{m/q:m\ge1\}\) uses all numerators.
To check finiteness and the constant, write
\[
      V_b=2^{n_b-1}3^{-b} B'_b\quad(b\ge1).
\]
The factor \(B'_b\) has the law of one plus three times
the marked real series through \(b-1\) gaps, by reversing
the independent geometric spacings after the first one.
Hence \(B'_b\ge1\), \(\mathbb E\sqrt{B'_b}\ll1\), and
\(\mathbb E\log V_b=2\nu b+O(1)\).
The first moment of \(\sqrt{V_b}\) is at most exponential
in b, by subadditivity and \(\mathbb E 2^{n_1/2}<\infty\).
The discrete sums in (4) therefore converge by comparison with
\(3^d\mathbb E\sqrt{V_{b+1}}/y^{3/2}\). Summing the
continuum terms gives exactly
\[
       \int_0^\infty \Phi_d(y)G(y)\frac{dy}y
        =\mathbb E\log(1+V_{d+1}/B)=2\nu d+O(1)
\]
using independent B, \(V_{d+1}\ge1/3\) and the log moment
of B. All groupings over \(b\le d\) were of two finite
nonnegative totals. This also gives absolute convergence
of the series on the left.

We will use three elementary facts about \(L_b\):
\[
  \sum_{m\ge1}\frac{L_b(m/q)}m\ll_q1,\quad
  \sum_{a\ge0}L_b(2^a y)\ll_q1\quad(y\ge1/q),\quad
  \sup_{y>0} L_b(y)\longrightarrow0.                              \tag{5}
\]
For the first compare the positive harmonic difference
\(1/(m+qV_b)-1/(m+qV_{b+1})\) with its integral plus
the first term. For the second the function
\(t/(t+V_b)-t/(t+V_{b+1})\) has bounded variation and
its integral in \(dt/t\) above \(1/q\) is
\(\log((1+qV_{b+1})/(1+qV_b))\). These logarithms have
bounded expectation by the preceding calculation.

For the last fact, the largest atom of \(n_b\) is
\(O(1/\sqrt b)\) by the binomial formula
\(\Pr(n_b=t)=2^{-t}\binom{t-1}{b-1}\) and the elementary
central binomial bound. Consequently
\[
 \Phi_b(y)=
      \Pr\{n_{b+1}>\gamma(b+1)+\log_2 y\}+o(1)                  \tag{6}
\]
uniformly for all y as b grows. Indeed the factor \(B'_{b+1}\)
has \(\log_2 B'_{b+1}\le b^{1/4}\) except with vanishing
probability, and outside a window of width \(O(b^{1/4})\)
the ratio defining \(\Phi_b\) is uniformly close to the
indicated step function. No independence from \(n_{b+1}\)
is needed. The same estimate for \(\Phi_{b-1}\), and the
exponential tail of \(n_{b+1}-n_b\), give the last fact of
(5) by subtraction.

## 3. Fixed outer pieces give the continuum term

Let \(s_j^*(x)\) be the strict mass of LOG_MULTIPLIER §1
with the additional G factor at the decoded input, now on
\(Y_q\). These masses are uniformly bounded and converge
uniformly on this grid to
\(s(x)=\mu_x([0,x))\). Here \(\mu_x\) is the strict
limit from (S). For all sufficiently large x this follows
from the bounded strict marks, the exponentially small strict
slope and (S). There are finitely many other x. For each,
[RATIONAL_FLUX §2](RATIONAL_FLUX.md) excludes concentration
of legal strict marks just below x. The same argument holds
for even targets, since the simple-path bound is on shortcut
segments and a repeated endpoint entails full shortcut laps.
In detail, if the lap has nonpositive score, strictness
excludes it. Otherwise removing k laps of score D and slope
A costs at most \(C(1+k)^C(A e^{\kappa D})^k\) by the
score bound of BARRIER, with \(A e^{\kappa D}<1\).
A bounded number of laps leaves the ratio
\((x-\beta_w)/x\) bounded below on positive decodings.
On that part \(G((x-\beta_w)/A_w)\to1\) uniformly.
This proves the assertion by continuous cutoffs as in
RATIONAL_FLUX. On \(X_q\) this is the same s used in
the statement.

In (4) take the last-minimum cut in the stationary column.
For a fixed outer grade i and a fixed outer piece w, set
\(A=A_w\) and \(x=(y-\beta_w)/A\). The contribution
before division by q is
\[
  \sum_{b=0}^{d-i}
    \sum_{\substack{y\in Y_q,\ w\ {\rm legal}\ {\rm at}\ y\\x>0}}
             \frac{A}{y}s_{d-i-b}^*(x) L_b(y).                   \tag{7}
\]
At fixed i there are finitely many pieces including the empty
piece at grade zero. Use (5) and the uniform convergence to
replace the strict masses by s at cost \(o_{q,i}(d)\).
Replacing s by \(\Lambda(x)\) costs only \(O_{q,i}(1)\),
since they agree at all sufficiently large x and
\(\sum_{b\le d-i}L_b\le1\). The same bound permits dropping
the real cutoff, using the trit argument for \(\Lambda\).

The trit function \(A\Lambda(y_w)\) on the legal cylinder,
extended by zero, is continuous. On the numerator grid its
periodic approximations have the Haar means, since q is
coprime to three. The weight \(\Phi_{d-i}(y)/y\) decreases
in y. Hence, after division by q, the contribution (7) equals
its trit mean times \(2\nu d+o_{q,i}(d)\), up to
\(o_{q,i}(d)\). Indeed at fixed trit precision use summation
by parts, then let the precision grow. The weight itself
has sum \(2\nu d+O_{q,i}(1)\) after division by q, by
harmonic comparison with \(\mathbb E\log(1+qV_{d-i+1})\).
Over all fixed grades these means sum to one by the
last-minimum identity in DENOMINATORS.

## 4. Separating large inputs from fixed ones

For \(i\ge1\) the physical start x of the outer piece is
odd and the departure count is i. Write \(g_i=l_i-l_{i-1}\).
The possible endpoints are
\[
     y=2^a S^i x,\quad 0\le a<g_i,\qquad
       x\in E_{i-1},\quad 22(l_i-a)\le35i .                      \tag{8}
\]
Indeed the last halving run can be cut short. The physical
score must be nonpositive at every prefix and its possible
maxima after a departure occur at the last halving before the
next departure or at the endpoint. The outer factor in (7)
is \(A/y=c_i(x)/x\), independently of a. These statements
apply also for an even y and give exactly all the terms of (7).

For \(i\ge D\) and \(x\ge R\ge2\) their total is
\[
          O_q(d(e^{-c D}+R^{-c}))+o_q(1)                         \tag{9}
\]
for some \(c>0\), with d tending to infinity. Here and
below a bounded change of D can be absorbed into the constant.
We give details to account for the possibly large last gap.
For
any positive numerator m we have \(3m+q\le(3+q)m\).
Therefore
\[
               l_i\le i\log_2(3+q)+\log_2(qx).
\]
Also
\(y\ge e^{-\gamma' i} x\) on (8), with
\(\gamma'=35\log2/22-\log3\). On summing b in (7),
bounded strict mass and
\(\Phi_{d-i}(y)\le C^d/\sqrt y\) therefore make the
range \(x>e^{C_0 d}\) negligible for a sufficiently large
constant \(C_0\), even using the entire \(l_d\) possible
endpoints at x.

On a remaining large octave \([U,2U)\), set
\(m_0=\lfloor\epsilon\log_2 U\rfloor\) with sufficiently
small fixed \(\epsilon>0\). For \(i\le m_0\) the sum of
\(g_i/x\) over \(x\in E_{i-1}\) there is
\[
                        O_q(e^{-c i}+U^{-c}).
\]
To check this, the first \(i-1\) gaps on this event use at
most \(35(i-1)/22\) bits. The event has exponentially
small probability in i on the fair tape by the binomial
tail. The subsequent gap has the independent geometric law
from the new odd date. Truncate it at
\(\lfloor(\log_2 U)/4\rfloor\). The whole test then fits
in fewer than \(\lfloor\log_2 U\rfloor\) bits. Complete
binary periods bound the grid count by a constant times its
tape probability by the parity bijection on numerators.
The discarded part costs \(O_q(U^{-c})\) by the gap tail
and \(g_i\ll_q\log U\) here. For \(i>m_0\) the input
must lie in \(E_{m_0}\), whose reciprocal weight in this
octave is \(O_q(U^{-c})\) by the same test. The sum of all
its remaining gaps is \(O_q(d+\log U)\).
Using \(\Phi\le1\) and summing the octaves gives (9).

At each fixed x only \(x\in E_\infty\) contributes
unboundedly many possible dates, and all shortened gaps
in (8) are then allowed. For these x replace
\(s_{d-i-b}^*(x)\) by s in (7) with cost \(o_{q,x}(d)\)
over all i. Indeed the part
where \(d-i-b\) exceeds a fixed large cutoff has arbitrarily
small error per endpoint, by convergence and
\(\sum_{b\le d-i} L_b\le1\). The total number of endpoints
is \(l_d=O_{q,x}(d)\). For each fixed \(j=d-i-b\) left
over, first take b large. The supremum in (5) again makes
the error arbitrarily small per endpoint. For bounded b and
fixed j, i is determined, and the sum over a in (5) gives
bounded cost even if that particular last gap is large.
This proves the replacement claim.

Now replace \(c_i(x)\) by \(c_\infty(x)\) at fixed x,
using \(l_d=O_{q,x}(d)\) and convergence of this product.
By §3, (4), (9), and then letting D and R grow, the
dyadic tower equals
\[
  \frac1q\sum_{x\in E_\infty} w(x)
        \sum_{i=1}^d\sum_{a=0}^{g_i-1}
                       \Phi_{d-i}(2^a S^i x)+o_q(d).             \tag{10}
\]
To justify this last passage, the limiting weights are
bounded by \(C/x\) on \(E_\infty\). On that set the
full clock is at most \(35d/22\) and the sum of \(1/x\)
converges by the same octave parity bound. Thus the tail
of the proposed main term after division by d is uniformly
small. The finitely many fixed outer grades from §3 supply
the term \(2\nu d\) in the limit as D grows, canceling
the subtraction in (4).

## 5. The probability in (1)

Only escapes have positive w. At such a fixed x the
simple-segment estimate gives \(c_i(x)\ge b_q>0\). For
\(t=l_i-a\) as in (8),
\[
     Q_t(x)=i,\qquad
        \log_2(2^a S^i x)=\gamma i-t+\log_2(x/c_i(x)).
\]
Use (6) with \(b=d-i\). Its threshold is
\(T_d-t+O_{q,x}(1)\). For \(t\le T_d\), the probability
that \(n_{b+1}>T_d-t\) is precisely the binomial probability
stated in (1). Bounded changes of threshold cost \(o(1)\)
uniformly as b grows by the maximum atom bound. The total
number of times is \(O(d)\). For bounded b the sum over a
of the original \(\Phi_b(2^a S^i x)\) is bounded by the
square-root moment estimate and \(S^i x\ge1/q\).
The sum of the replacing binomial probabilities there is
also bounded, since for fixed b the probability of at most
b successes is summable in the length of the fair tape.
This gives total error \(o_{q,x}(d)\). The possible excess
\(l_d-T_d\) is bounded above at the fixed escape, and
\(Q_t>d\) for \(t>l_d\), so the endpoint conventions cost
only \(O_{q,x}(1)\). Summability of w now proves (1).

For every x, \(Q_t\le t\), so for any fixed
\(0<c<2-\gamma\), all \(1\le t\le cd\) have the
displayed binomial probability tending uniformly to one.
Thus \(H_d(x)\ge(2-\gamma-o(1))d\). At an escape having
\(l_i/i\to g\) with \(1\le g\le\gamma\), one also has
\[
                   H_d(x)/d\longrightarrow
                             (2-\gamma)g/(2-g).
\]
Indeed for \(t/d\to u\in(0,\gamma)\), the limiting
odd count divided by d is \(u/g\) and the fair part
concentrates at \((\gamma-u)/2\). The limiting indicator
changes only at the single threshold in the last formula.
This identifies a possible linear loss from the upper
bound in (2) for escapes growing exponentially. No such
growth assumption is used in (1).
