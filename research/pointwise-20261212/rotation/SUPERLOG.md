# Shorter high paths and exclusion of arithmetic progressions

**PROPOSED written theorems.** With a common floor S we obtain interior
digit estimates on paths whose length N can be subpolynomial in S.
We also give a consequence for actual parity words and for arbitrary
integer arithmetic progressions. In particular, on paths confined
between S and a constant times S for \(N\ge S^\eta\) odd dates,
the proportion of states in **any one residue class modulo d** is
\(O(d^{-c_{\eta,\epsilon}})\) for \(S^\epsilon\le d\le S\), with the exponent
also depending on \(\epsilon\). A quantitative version reaches much
smaller moduli and shorter paths. The proof combines [the rotation
estimate](ROTATION.md) with a bilinear argument of Korobov and an
explicit Vinogradov mean value estimate.

## 1. Statements

Logarithms are natural. Let \(x_i\), \(0\le i<N\), be successive
positive odd states with
\[
  2^{e_i}x_{i+1}=3x_i+1,\qquad e_i\ge1,\qquad x_i\ge S .
\]
No simplicity assumption is made. Set
\[
 L=\log S,\qquad U=\min(L,\log N),\qquad
 \Psi(k)=\min\!\left(\frac{k}{\log(2L/k)},\
              \frac{U^2}{L^2}\min(k,U)\right)
                         \quad(0<k\le L).
\]
Write \(u_i=\{\log_2 x_i\}\), \(y_i=2^{u_i}\),
\(e(z)=\exp(2\pi\mathrm i z)\).
There are absolute positive constants c,C such that, for large S and
\(1\le |v|<S\),
\[
 \boxed{\displaystyle
 D(v):=\sup_{I\subset[0,1)}
 \left|N^{-1}\sum_{i<N}1_I(u_i)e(vy_i)\right|
      \le C\left(|v|^{-1}+
                \exp(-c\Psi(\log(S/|v|)))\right).}                \tag{1}
\]
The supremum uses intervals. The argument also works for consecutive
**shortcut** states \(T(2x)=x,\ T(2x+1)=3x+2\), replacing both
bases 2 in \(u_i,y_i\) by 3. Write N for the number of states in
the chosen convention. In this ternary version the rotation increment
is \(-\log_3 2\), with error zero on even steps and
\(\log_3(1+1/(3x_i))\) on odd ones.

Here are two applications.

1. **Interior digits.** Take \(\log N\ge L^\theta\) for fixed
   \(2/3<\theta\le1\). For either base \(b=2,3\), with its respective
   time convention, after the leading digit read
   \(n=\lfloor\log_b S\rfloor\) digits. For a uniform date, any fixed
   number of distinct digits in
   \([n^\delta,n-n^\delta]\), with \(2-2\theta<\delta<1\),
   are jointly uniform up to \(O_A(n^{-A})\) in total variation for
   every A. Except on an \(O_A(n^{-A})\) fraction of dates, in every
   subinterval of the n digits of length at least \(n^\delta\) the
   frequency of a fixed word w differs from \(b^{-|w|}\) by less
   than any given positive tolerance. If \(\theta>3/4\), sums of
   the digits centered and scaled to mean zero and variance one
   under the uniform digit law, interpolated on the unit interval
   and divided by \(\sqrt n\), converge to standard Brownian motion.
   All fixed moments of the endpoint converge.
2. **Arithmetic progressions.** Use the odd dates. Let \(d\ge2\) be
   *any* integer, \(E=\Psi(\min(\log d,L))\), and a any residue.
   For some absolute \(c_0,c_1>0\), if
   \(x_i\le S\exp(c_0 E)\) throughout, then
   \[
      \boxed{\displaystyle
       N^{-1}\#\{i<N:x_i\equiv a\bmod d\}
                                      \ll \exp(-c_1 E).}          \tag{2}
   \]
   When d is odd no ceiling is needed. Instead count only the
   arrivals \(x_i\le S\exp(c_0 E)\) in that class and keep N as
   denominator. For \(d=2^m\), (2) applies to the frequency of
   every m-step shortcut parity word starting at odd dates.

For example, with \(U=L^\theta\), \(2/3<\theta<1\), and moduli
whose logarithms are between \(\epsilon L\) and L,
\(E\gg_\epsilon L^{3\theta-2}\). With \(U\gg L\) one gets
\(E\gg \log d/\log(2L/\log d)\) for \(d\le S\). Thus in the
constant-ratio case even a collection of \(\exp(o(E))\) classes
modulo d cannot cover a positive proportion when \(E\to\infty\).
These bounds exclude a form of concentration. They do not show
equidistribution for fixed moduli, or rule out all cycles or escapes.

## 2. A bilinear estimate for the real exponential phase

The following version uses growing degree. Put \(P\to\infty\),
\(|\tau|\asymp P^{-3}\), \(R=\log_P |W|\),
\(k=\lceil R\rceil+5\) with \(512\le k\ll\sqrt{\log P}\). Then
\[
       P^{-2}\left|\sum_{x,y=1}^P e(W\exp(\tau xy))\right|
                         \ll \exp(-c\log P/k^2).                  \tag{3}
\]
Constants may depend on the fixed comparison constants. We give
the bilinear step for clarity. Its model is the Korobov bound in
[Kerr, Mérai and Shparlinski, Lemma 2.5](https://ems.press/content/serial-article-files/25418#page=6).
The external mean value input is their Lemma 2.4 on the same page,
a consequence of Ford's explicit bound.

Taylor expansion through k gives a uniform phase error
\(O(P^{-4})\), since \(|W|\le P^{k-5}\),
\(|\tau xy|\ll P^{-1}\), and \(C^k=P^{o(1)}\) for fixed C.
Drop the constant phase. With \(\xi_j=W\tau^j/j!\), we have
\[
         P^{-.55k}\le|\xi_j|\le P^{-.18k}
               \qquad (.4k\le j\le .5k) .                      \tag{4}
\]
Indeed \(\log_P|\xi_j|=R-3j+O(k\log k/\log P)\) and
\(k-6<R\le k-5\). At least \(.09k\) indices lie in this range.

Take \(2k^2\le r\le4k^2\) as in Lemma 2.4. Denote by J(z) the
number of r-tuples \(x_1,\ldots,x_r\) in \([1,P]\) with vector of
power sums \(z_j=\sum_{a=1}^r x_a^j\), \(1\le j\le k\).
The quoted estimate gives
\[
          \mathcal J:=\sum_z J(z)^2
           \le k^{3k^3}P^{2r-k(k+1)/2+k^2/1000}.                 \tag{5}
\]
Write \(\langle z,w\rangle=\sum_j\xi_j z_j w_j\) and
\[
          A=\sum_{x,y=1}^P e\left(\sum_{j=1}^k\xi_j x^j y^j\right).
\]
Hölder in x followed by expansion of the r-th power in y gives
\[
    |A|^r\le P^{r-1}
        \left|\sum_w J(w)\sum_{x=1}^P
                 \alpha_x e(\langle (x^j)_j,w\rangle)\right|
\]
for unit phases \(\alpha_x\) chosen to align the powers. Raise
to r again and use Hölder with weights J(w), of total \(P^r\).
Align the resulting powers in x by unit phases \(\beta_w\) and
expand. This gives
\[
    |A|^{r^2}\le P^{2r(r-1)}
        \left|\sum_w J(w)\beta_w
                         \sum_z J'(z)e(\langle z,w\rangle)\right|
\]
where \(|J'(z)|\le J(z)\). Cauchy in w costs \(\mathcal J\) in
the squared estimate. Extend the second squared sum over w to its
whole box \(1\le w_j\le M_j=rP^j\). Expand the square and use
the geometric sum bound in each coordinate. For each vector of
differences u, \(\sum_z J(z)J(z+u)\le\mathcal J\). Thus
\[
  |A|^{2r^2}\le P^{4r(r-1)}\mathcal J^2
         \prod_{j=1}^k\sum_{|v|\le M_j}
                \min(M_j,1/\|\xi_jv\|).                          \tag{6}
\]
The summand at a zero denominator is \(M_j\).

Each factor is at most \(3M_j^2\). On (4) it is at most
\(M_j^2P^{-.1k}\). Indeed for \(a=|\xi_j|\) split into blocks
of \(\lfloor1/(2a)\rfloor\) consecutive integers. Within each
block the points are a-separated on the circle, giving the bound
\[
        O\big((1+M_j a)(M_j+a^{-1}\log(2M_j))\big).
\]
After division by \(M_j^2\), use (4) and \(M_j\ge P^{.4k}\).
In (6) the exponent \(k(k+1)\) from \(\prod P^{2j}\) cancels
the corresponding negative exponent in (5) squared. All the
factors \(k^{6k^3}(3r^2)^k\) together are \(P^{o(k^2)}\).
The saving \(.009k^2\) exceeds the loss \(.002k^2\), giving
\[
            |A/P^2|^{2r^2}\le P^{-.005k^2}
\]
eventually. This proves (3).

## 3. Rotation over a shorter horizon

It suffices to take \(U\ge L^{2/3}\). Otherwise (1) is trivial
after adjusting C. For either clock we have
\[
        u_{i+1}=u_i+\alpha+\epsilon_i\bmod 1,\qquad
                   |\epsilon_i|\le C/S .
\]
For \(\alpha=\log_2 3\) or \(-\log_3 2\) use
\(\|j\alpha\|\ge c j^{-B}\) with a fixed \(B\ge1\), by the
two-logarithm theorem cited in [ROTATION §1](ROTATION.md).
In both cases the form is an integer combination of \(\log2,\log3\)
with coefficients \(O(j)\). The discrepancy of the \(u_i\) is
\(O(e^{-a U})\) for some fixed \(a>0\). For completeness, use
blocks of \(M=\lfloor e^{U/2}\rfloor\) dates. On each block the
rotation error is \(O(M/S)\). A reduced Dirichlet approximant
\(p/q\) with \(q\le\sqrt M\),
\(|q\alpha-p|\le 2/\sqrt M\) has \(q\gg M^{1/(2B)}\).
Each complete group of q angles in the ideal rotation differs from
a translated q-grid by \(O(M^{-1/2})\). Allow for the incomplete
groups and final block, costing \(O(q/M+M/N)\).
By bounded variation and integration by parts in the uniform
angular measure, this gives
\[
                D(v)\ll |v|^{-1}+|v|e^{-aU}\qquad(|v|\ge1).     \tag{7}
\]

Fix \(0<\lambda<1/(16(B+1))\). First prove, for
\(\log(S/|v|)\ge\lambda U\), that
\[
               D(v)\ll |v|^{-1}+\exp(-cU^3/L^2).                \tag{8}
\]
Equation (7) treats \(|v|\le e^{aU/4}\), decreasing a if needed.
For larger v select an integer
\(1\le d\le e^{\rho U}\) with signed nearest-integer remainder
\(\beta=d\alpha-\operatorname{nint}(d\alpha)\) satisfying
\[
                   c e^{-B\rho U}\le|\beta|\le 2e^{-\rho U}.
\]
Choose the fixed \(\rho>0\) small enough in terms of \(\lambda,B,a\)
and put \(P=\lfloor|\beta|^{-1/3}\rfloor\). Then
\[
       \log P\asymp U,\qquad dP^2\le e^{\lambda U/2},
       \qquad \log P\le aU/3000 .
\]
Average the sum defining D over translations of its index by dxy,
\(1\le x,y\le P\). The boundary cost is \(O(dP^2/N)\). At
each original date with room for every translation, the new
angle equals \(u_i+\beta xy+O(dP^2/S)\) modulo one. Discard the
angles within \(O(P^{-1}+dP^2/S)\) of zero or either endpoint
of I. Their proportion is \(O(e^{-cU})\) by discrepancy. Elsewhere
the indicator stays fixed, and
\[
     v y_{i+dxy}=v y_i\exp(\beta(\log b)xy)+O(|v|dP^2/S).
\]
The last error is \(O(e^{-\lambda U/2})\). Apply (3) with
\(W=v y_i,\ \tau=\beta\log b\). The degree is at least 512 and
\(k\ll L/U\ll\sqrt{\log P}\). This proves (8), uniformly in I.

### Reaching the last frequencies

For \(k_0=\log(S/|v|)<\lambda U\), start at \(v_0=v\) and use the
squaring step of [ROTATION §2](ROTATION.md). That step applies in
either base. In the notation there the exceptional endpoint cost
is \(O(e^{-aU})\), and \(2^{h\beta}-1\) is replaced by
\(b^{h\beta}-1\). Everything uses only the angular equation above.
Put
\[
     \sigma=\frac1{100\log(2U/k_0)},\qquad
      H_i=\lfloor e^{\sigma k_i}\rfloor,\qquad
      Q_i=\lfloor e^{(1-2\sigma) k_i}\rfloor .
\]
We may assume \(\sigma k_0\) larger than a fixed constant since
otherwise (1) is trivial. While \(k_i<\lambda U\) take the
maximizing correlation frequency \(v_{i+1}\), and set
\(k_{i+1}=\log(S/|v_{i+1}|)\). The shift inequality there gives
\[
 \begin{split}
 D(v_i)^2&\le D(v_{i+1})+C e^{-c\sigma k_i},\\
 k_{i+1}&\ge (2-4\sigma) k_i,\qquad \log |v_{i+1}|\ge L/2 .
 \end{split}                                                       \tag{9}
\]
Indeed \(H_iQ_i\le e^{(1-\sigma)k_i}\) pays for both the end of
the sum and the phase error. The lower bound on frequency follows
from \(|v_{i+1}|\gg |v_i| Q_i^{-B}\) and the choice of \(\lambda\).

If m steps are needed to reach \(\lambda U\), then
\(m\ll\log(2U/k_0)\). Consequently
\(k_i\gg2^i k_0\) for \(i\le m\), since \((1-2\sigma)^m\gg1\).
Also \(2^m\ll U/k_0\) by the penultimate step. Using
\(x+y\le2\max(x,y)\) in (9) before taking square roots costs
at most a bounded prefactor over the iteration. Equation (8) at
the end now gives
\[
       D(v_0)\ll
       \exp\!\left(-c\min\left(\frac{k_0}{\log(2U/k_0)},
                             \frac{U^2 k_0}{L^2}\right)\right).
\]
Together with (8) this gives (1).

## 4. Applications

### Bulk patterns and fluctuations

For the first application take a margin \(n^{\delta'}\) with
\(2-2\theta<\delta'<\delta\). For the Brownian assertion use
\(\delta'<1/2\). Approximate digit intervals by the Fejér upper
and lower polynomials of [DIGITS §1](DIGITS.md), of degree
\(M=n^{O_{A,r}(1)}\) for a test of r digits. In base b use the
intervals of length \(1/b\). Every nonzero frequency in the
product has magnitude between \(b^{n^{\delta'}-O(1)}\) and
\(rM b^{n-n^{\delta'}}\). Thus \(\Psi\) at the gap exceeds a
positive power of n. Equation (1) saves every power of n after
the polylogarithmic cost of summing coefficients. The zero mode
is the average for uniform y on \([1,b)\), under which the r
digits after the leading digit are independent and uniform.
The upper-minus-lower errors are controlled in the same way.
The moment and tightness argument in [DIGITS §2](DIGITS.md)
applies verbatim to bounded, centered, variance-one digit variables.
For the local count the discarded margin is \(o(n^\delta)\), and
for the process it is \(o(\sqrt n)\).

### Arithmetic progressions

We may suppose E exceeds any sufficiently large fixed constant.
Then \(U\ge L^{2/3}\). Choose \(a>0\) as in (7), reducing a to
be at most one. For \(d\ge S e^{-aU/4}\) the interval
\([S,S\exp(c_0 E)]\) contains at most
\(1+\exp(c_0 E+aU/4)\) numbers from the class. Any one integer
has frequency \(O(e^{-aU})\) by angular discrepancy, by shrinking
a test interval onto its angle. This gives (2) since \(E\le U\)
and \(c_0\) is sufficiently small.

Otherwise take \(D\) to be the larger of the odd part and the
power-of-two part of d, and reduce the given residue to
\(0\le b_0<D\). Thus \(\log D\ge(\log d)/2\).
Write \(x_i=DY+b_0\) on the class in question.
Choose \(t=\lfloor\kappa E\rfloor,\ \ell=5t\) for a sufficiently
small absolute \(\kappa>0\), then take \(c_0\) sufficiently small
in terms of \(\kappa\). The following alternatives produce a state
of the form \(A Y+B\) with **odd** A.

* For D odd use \(A=D,\ B=b_0\) at the original date.
* For \(D=2^m\) advance m shortcut steps to obtain
  \(A=3^{q_m(b_0)},\ B=T^m b_0\), where \(q_m(z)\) counts odd
  departures in the first m shortcut steps. The formula follows
  by iteration since the low m bits fix the parity word.
  Conversely the word determines the low bits by the odd slope.

Discard the last \(m+\ell\) odd dates, taking \(m=0\) in the first
case. This costs \(O(L/N)\), negligible in (2). Every filled-in
shortcut state is at least S, since even intermediate states halve
down to the next odd one. The state \(AY+B\) is at most
\(2S\exp(c_0 E)\). For D odd this uses only the imposed arrival
condition at i. For D even it uses the ceiling throughout and the
fact that the first step from an odd state increases it at most
twofold.

The next \(\ell\) shortcut steps from \(AY+B\) must have at least
\(3t\) odd departures. Otherwise the final value is at most
\[
    2S\exp(c_0 E)\,(27/32)^t\exp(O(t/S)) < S
\]
for sufficiently large E. Yet for an odd A and fixed B the residues
of Y modulo \(2^\ell\) satisfying this condition number at most
\[
                         2^\ell(243/256)^t.                      \tag{10}
\]
Indeed the sum of \(2^{q_\ell(AY+B)}\) over these \(2^\ell\)
possible inputs before restriction is \(3^\ell\). Split Y into
even and odd to see this by induction, with one even and one odd
first step and both resulting slopes still odd. The [Lean
file](SuperlogWords.lean) verifies the unread-bit formula, the
weighted identity and (10) for the shortcut map.

Finally on each octave \(2^h\le x_i<2^{h+1}\), the event
\(\lfloor x_i/D\rfloor\equiv j\bmod 2^\ell\) places
\[
                  \left\{\frac{2^h y_i}{D\,2^\ell}\right\}
         \in [j/2^\ell,(j+1)/2^\ell).
\]
We bound this event over all dates, dropping the octave restriction
while keeping h fixed. Put \(M=2^\ell\). The indicator of an
interval of length \(1/M\) centered at z is bounded by
\(C M^{-2}|\sum_{s=0}^{M-1}e(s(\,\cdot-z))|^2\), by the
sine quotient formula. The coefficient sum in absolute value is
bounded and the constant term is \(O(1/M)\). At nonzero frequencies
\(|v|=s\,2^h/(DM)\), \(1\le s<M\), one has
\[
        \log |v|\ge aU/8,\qquad
        \log(S/|v|)\ge(\log d)/4
\]
for all octaves meeting the arrival interval. This uses
\(d<S e^{-aU/4}\), \(\log M\le5\kappa U\), and \(E\le\log d\).
Hence (1) bounds the event by \(O(1/M+\exp(-cE))=O(1/M)\)
on taking \(\kappa\) small enough. Sum over (10) and
\(O(1+E)\) possible octaves to prove (2).

The anti-concentration step uses the continued existence of
high *ordinary integer states* after the reading. An arbitrary
array with the same mantissa statistics need not have that property.
