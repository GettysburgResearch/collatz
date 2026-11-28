# Exact marked transport past the original parity budget

Write \(T(n)=n/2\) for even \(n\), \(T(n)=(3n+1)/2\) for odd \(n\),
and \(Q_t(n)\) for the number of odd departures by time \(t\). Let
\(Z(x)=x/\xi(\lfloor x\rfloor)\) on an escaping ordinary component and
zero on other components, as in [the single-block
calculation](HOMOGENEOUS_REAL_TRANSPORT.md). All the successful steps
below preserve the underlying ordinary component, including in the
zero-mark case.

There are absolute \(c_1,c_2>0\) with the following property. Put
\(L=\log X\) and let \(x\) have normalized logarithmic measure on
\([X,2X)\). There is a random sequence of homogeneous dilations of
\(x\), each using the current actual source and an independent
nonnegative integer, which produces a real \(y\) such that, outside
probability \(O(\exp(-c_1\sqrt{\log L}))\),

* \(\log y=L\exp[-c_2\sqrt{\log L}+O(1)]\).
* \(Z(y)=Z(x)\) exactly. At every stage there is a literal common future
  with its stated raw-clock and odd-count differences.

The constants here do not depend on the Collatz conjecture. The nominal
raw-clock advance is \((1+o(1))L/\log(2/\sqrt3)\), which exceeds the
original raw parity precision \(L/\log 2\). The comparison does not
assert that an ordinary source visits \(y\). Each source and its new
representative are joined through a subsequent counted meeting.

## One block with a randomized excess grade

Let \(x\in [Y,2Y)\), \(n=\lfloor x\rfloor\), \(q=Q_t(n)\), and take
\(d\ge0\). Set \(A=3^q2^{-t}\), \(y=3^dAx\), \(m=\lfloor y\rfloor\).
On this octave the simultaneous equations
\[
       T^{t+J}(n)=T^J(m),\qquad Q_{t+J}(n)=q+d+Q_J(m)               \tag{1}
\]
fail on logarithmic measure at most
\[
             C(1+d)/\sqrt{1+J}+O(2^{t+J}/Y),                      \tag{2}
\]
when \(Y\ge2^{t+1}\). The same statement holds after normalizing the
octave to mass one.

Indeed write \(x=2^ts+b+u\) with \(b\in\{0,\ldots,2^t-1\}\),
\(0\le u<1\). The two comparison arms are
\[
       v=3^q s+T^t(b),\qquad m=3^d v+
                    \lfloor 3^d A(b+u)\rfloor-3^dT^t(b).
\]
For the lower-count arm \(v\), the scalar estimate at initial grade
difference \(d\) has normalized offset at most \(1+A+B\), where
\(B=T^t(b)-Ab\ge0\). Fix \(b,u\); the coefficient of \(s\) in \(v\)
is odd. The finite Haar comparison at \(J\) therefore costs
\(O(2^{t+J}/Y)\). Under equally weighted \(b\) the fractional moments
of \(A,B\) at every fixed power in \((0,1)\) are uniformly bounded
by the previous single-block calculation. Applying the scalar bound
and then averaging proves (2), first for ordinary uniform weight and
then by the bounded change to logarithmic weight. A partial unit
interval costs \(O(1/Y)\). On (1) \(m\) belongs to the component of
\(n\), and on escape \(\xi(m)=3^dA\xi(n)\), giving the mark identity.
The scalar input is [Weaver 124 v1, Lemma 2 and its cited Leen
estimate](https://rstation.ai/problems/collatz/papers/124/v1).

Also, for \(M=\sqrt{B_0t\log L}\) and \(L\ge2\), the logarithmic
measure where \(|q-t/2|>M\) is \(O(L^{-2B_0}+2^t/Y)\). This follows
from the binomial law on a complete binary period and Hoeffding's
bound. These estimates apply to the full reference measure on each
physical octave. We next establish what domination the selected
sources actually retain.

## A common mantissa and its conditional grade distribution

Write \(u=\log x=\theta+j\log3\), \(0\le\theta<\log3\), \(j\in\mathbb Z\).
Under unnormalized logarithmic measure on one initial octave the
sum over \(j\) of its densities above each \(\theta\) is at most one,
since \(\log2<\log3\). For a common deterministic raw length \(t\),
the actual update is
\[
              u'=u-t\log2+(q+d)\log3 .
\]
It rotates the mantissa by the fixed \(-t\log2\). Consequently,
arbitrary dependence of \(q\) on \(x\) preserves the bound of one
for the total mass over the integer grade coordinate at each mantissa.
Here and below this means a conditional density relative to
\(d\theta\), without normalizing each fibre separately.

Choose \(d\) independently and uniformly from \(\{0,\ldots,K\}\).
At the output, every individual grade then has density at most
\(1/(K+1)\) relative to logarithmic Lebesgue measure. Indeed each
incoming conditional distribution is convolved in the grade coordinate
with this uniform law after the native update. Discarding unsuccessful
transitions, even by a criterion depending on \(d\), only decreases
the output submeasure. Both the bound on total mantissa density and
the new individual-grade bound thus apply at every stage. This step
works after the original bits have been spent.

## Schedule and sum of physical errors

Fix \(c_0=1/8\), \(\delta=\log(2/\sqrt3)\),
\(\lambda=1-c_0\delta\in(0,1)\), and \(\ell_i=\lambda^iL\). Set
\[
     R=\lfloor c\sqrt{\log L}\rfloor,\quad
     t_i=J_i=\lfloor c_0\ell_{i-1}\rfloor
                       \quad(1\le i\le R),
\]
for a sufficiently small absolute \(c>0\). Choose a fixed
\(D>2+|\log\lambda|\). Use independent uniform excess grades with
\[
   K_i=\lceil\exp[DR(R-i)]\rceil\quad(1\le i<R),\qquad K_R=0.
\]
Decrease \(c\) to make \(K_1\le2L^{1/4}\) for large \(L\). For gates
at dates \(i\), keep only transitions satisfying (1) and
\(|q_i-t_i/2|\le\sqrt{3t_i\log L}\). Then all incoming surviving
sources lie in the log-height interval
\[
        [\,\ell_{i-1}-W,\ \ell_{i-1}+W\,],\qquad
                      W=C_0\sqrt{L\log L}.                         \tag{3}
\]
In fact the real log-height increment is
\(-\delta t_i+(q_i-t_i/2+d_i)\log3\). Its cumulative difference from
\(\ell_i-L\) is bounded by the rounding cost \(O(R)\), the initial
octave width, \(O(\sum_i\sqrt{t_i\log L})=O(\sqrt{L\log L})\), and
\(O(\sum_i K_i)=O(L^{1/4})\). Also \(W=o(\ell_R)\).

The first stage costs \(O((1+K_1)/\sqrt L+L^{-6}+e^{-c'L})\) directly.
At later stages cover (3) by \(O(1+W)\) full dyadic octaves. The
retained input has density at most \(1/(K_{i-1}+1)\) there. Apply (2)
and the binomial tail to each reference octave, then average over the
independent \(d_i\). On these octaves \(2^{t_i+J_i}/Y\ll
e^{-c'\ell_{i-1}}\) by the choice of \(c_0\). The mass lost at stage
\(i\ge2\) is therefore at most
\[
  C\frac{1+W}{1+K_{i-1}}
  \left(\frac{1+K_i}{\sqrt{\ell_{i-1}}}+L^{-6}
                           +e^{-c'\ell_{i-1}}\right).              \tag{4}
\]
Here \((1+K_i)/(1+K_{i-1})\ll e^{-DR}\), and
\(W/\sqrt{\ell_{i-1}}\ll\sqrt{\log L}\,\lambda^{-R/2}\). Summing
(4) and the first-stage cost gives \(O(e^{-c''R})\). Normalizing by
\(\log2\) just changes an absolute constant. The terminal height from
(3) is \((1+o(1))\lambda^R L\), giving the assertion with
\(c_2=c|\log\lambda|\). The sum of \(t_i\) is
\(c_0L(1-\lambda^R)/(1-\lambda)+O(R)=(1+o(1))L/\delta\).

The final \(\log y\) still tends to infinity. Its distribution can
have thin, selected pieces on many different physical octaves.
The estimate does not give a uniformly bounded physical terminal
height or show that the continuous escape mark has an absolutely
continuous component.
