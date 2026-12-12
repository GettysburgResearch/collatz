# One primitive denominator at exponentially fine scales

**PROPOSED written theorem, conditional on (S) of
[DENOMINATORS §1](DENOMINATORS.md).** Use the random word,
angle \(\theta\), offset \(\lambda\) and \(L=3^N\) of
[FAREY](FAREY.md). This time fix just one denominator q,
retaining only its reduced fractions. For \(X>1\) put
\[
  P_N(q,X)=\mathbb E
       \sum_{\substack{0\le p<q\\(p,q)=1}}
        \frac{1_{0<\theta-p/q<X/L}}{q(\theta-p/q+\lambda)} .
                                                                    \tag{1}
\]
Only active terms are evaluated. Take
\[
      q=2^k3^d r\le L/X,\qquad (r,6)=1,\qquad
                                2^k\le(\log X)^{1/5}.
\]
The limits below are uniform as X tends to infinity in this
range. The comparison value at an independent uniform angle
is exactly
\[
        \frac{\varphi(q)}q\mathbb E\log(1+X/\beta)
                   =\frac{\varphi(q)}q\log X+O(1),              \tag{2}
\]
by the log moment in FAREY and \(\mathbb E\sqrt\beta\ll1\).
Then
\[
         P_N(q,X)\ge\frac{\varphi(q)}q\log X-O(\log\log X).
                                                                    \tag{3}
\]
If an escape exists at reduced odd denominator \(r_0\) prime
to six, then there is a constant \(c>0\) for which
\[
   \boxed{\displaystyle
       P_N(2^k3^d r_0,X)
            \ge\left(\frac{\varphi(2^k3^d r_0)}{2^k3^d r_0}
                                +c\right)\log X .}               \tag{4}
\]
This holds throughout the stated range, once X is sufficiently
large. Any positive rational escape of odd denominator reaches
one of these lattices by reduction and removal of powers of
three. In particular an integer escape gives (4) for **every**
allowed pair of exponents with \(r_0=1\).

The windows can be much smaller than the polynomial widths of
FAREY. For example \(X=\log N\) gives width
\(3^{-N}\log N\), with the exponent d allowed almost to N.
Inequality (4) is a lower estimate only. No matching upper
bound is known here at any of those exponents.

## 1. Removing the powers while keeping the fraction primitive

Put \(T=\log X\). Use the splitting of
[ALL_DENOMINATORS §2](ALL_DENOMINATORS.md). First expose k
outer reverse bits e, then a word u through its h-th one with
\(h=N-d-\#1(e)\), then a word v through its d-th one.
We have \(h\gg T\) since
\[
           h\ge\log_3 X-k\ge T/(2\log3)
\]
for all sufficiently large T. The word v is empty for \(d=0\).
Write \(F_w(t)=\beta_w+A_w t\) for any of these pieces.
For \(z=m'/r>0\) use legal u with \(\beta_u<z\) and put
\(x=(z-\beta_u)/A_u\), so \(rx\) is integral. Require
\(\beta_v<x\) and \(F_e(z)<X\). Define
\[
  b=q(x-\beta_v)/A_v,\qquad
  m=q F_e(z)=3^d( r 2^k\beta_e+3^{\#1(e)}m').
\]
Both are positive integers with \(Lb+qI=Dm\). In particular
\(b<D qX/L\le D\). Thus
\(p=(q a_w-b)/D=\lfloor q\theta\rfloor\), and
\(\theta-p/q=b/(qD)<X/L\). Every such word and m are
used at most once, since the cut and m' are determined and
the input b lies in a single period. Its contribution after
word probability in (1) is \(1/(b+qV)=A_e A_u A_v/m\)
provided p is primitive.

The precise primitivity conditions are
\[
 \begin{array}{lll}
        (m',r)=1,\\
        m' + e_k\equiv1\pmod2 &\text{if }k>0,\\
        2^{g}x\not\equiv1\pmod3 &\text{if }d>0 ,
 \end{array}                                                       \tag{5}
\]
where \(e_k\) is the innermost bit of e and g is the first
gap in **reverse** order of v. Indeed with
\(a=a_w,\ h_w=(La+I)/D\) we have \(m=q h_w-Lp\).
This gives the condition at r and, since
\(2^k\beta_e\equiv e_k\pmod2\), the parity condition.
At three, p is prime to three precisely when b is. If
\(A_v=3^d/2^{t_v},\ \beta_v=I_v/2^{t_v}\), then
\[
         b=2^k r(2^{t_v}x-I_v),\quad
                      I_v\equiv2^{t_v-g}\pmod3 .
\]
This proves (5). These tests are included in
[check_farey.py](check_farey.py).

Let \(G_d^*(x)\) be the fair probability on v of
\(\beta_v<x\) and the third test in (5), omitting that test
at d zero. Define
\[
    K_h^*(z)=
       \sum_{\substack{u\ \mathrm{legal\ at}\ z\\ \beta_u<z}}
                A_u G_d^*((z-\beta_u)/A_u).
\]
The same weight calculation as in ALL_DENOMINATORS gives
\[
         P_N(q,X)\ge \mathbb E_e
          \frac1r\sum_{m'}
             \frac{K_h^*(z)}{z}\frac{A_e z}{F_e(z)},              \tag{6}
\]
where m' runs over the first two tests of (5) and
\(0<F_e(z)<X\) with \(z>0\). The bits e are independent
fair bits. No truncation in t is needed in (1).

## 2. A final trit on a strict column

For \(d>0\), set
\[
   \alpha(\xi)=1-\sum_{g\ge1}2^{-g}1_{2^g\xi\equiv1\bmod3}
                          =1-\rho_1(\xi)/3 .
\]
It is at least \(1/3\). For \(d=0\) take \(\alpha=1\).
The square-root bound in FAREY gives, on positive grid points,
\[
                 G_d^*(x)\ge \alpha(x)-C x^{-1/2}.
\]
For \(d>0\), uniformly at every trit argument z, the
strict column of grade j satisfies
\[
   \sum_{w\ {\rm strict,legal}} A_w\alpha(z_w)
        =\tfrac23\Lambda(z)+O_B((1+j)^{-B})
                                        \qquad(B>0).              \tag{7}
\]
Indeed the sum with \(\rho_1(z_w)\) in place of \(\alpha\)
is the strict mass at grade \(j+1\) plus the mass of the
extensions by one gap which cease to be strict. Their original
words end at a score \(0<D_w\le13\) since the new gap has
score at least \(-13\). Their mass is exponentially small,
as we now verify.

For fixed length t and grade j of these original words, all
their marks are bounded by a constant C from strictness.
Take an integer target above C in the prescribed trit class.
As in [BARRIER §1](BARRIER.md) the decoded integers are
distinct in an interval of length \(C/A_w\), where the slope
\(A_w=3^j/2^t\) is common. Here \(22t-35j\) lies from 1
to 13, so \(A_w\) decreases exponentially in j. A physical
prefix of length i has score at most 13, by subtracting the
score of the complementary strict reverse prefix from the
final score. At
\(i=\min(t,\lfloor\log_2(C/A_w)\rfloor)\gg j\)
this forces at least \((22i-13)/35\) odd departures.
The parity bijection and the binomial upper tail therefore
give total slope \(O(e^{-c' j})\) in this cell. Only boundedly
many t occur, and the extension has total legal weight at most
three. This proves the exponential bound. Applying (S) at
grades j and \(j+1\) gives (7). On nonunits both the limiting
mass and every positive-grade strict column vanish, so the
comparison on units can be made relative.

## 3. The uniform contribution

Take complete octaves \(2^l\le z<2^{l+1}\) in
\([T^4,X/T^4]\) and put
\(n=\min(\lfloor h/2\rfloor,\lfloor l/8\rfloor)\).
There is a nonnegative trit function g using n trits and of
mean at most one and at least \(1-O((1+n)^{-3})\), for which
\[
         K_h^*(z)\ge a_d(1-O(2^{-c' l}))g(z),
            \qquad a_d=\begin{cases}1&d=0,\\2/3&d>0.\end{cases}
                                                                    \tag{8}
\]
To see this keep last-minimum pieces of grade \(b\le n/2\)
followed by strict suffixes as in
[THREE_FACTORS (10)](THREE_FACTORS.md). The transformed
marks and slopes are at most \(C(3/2)^{n/2}\), so every x
in this sum exceeds \(c'2^l(3/2)^{-n/2}\). Since
\(\alpha\ge1/3\) the square-root error is a relative
\(O(2^{-c' l})\) error. Apply (7) to the suffix of grade
\(h-b\), comparing it to the unweighted strict mass of grade
\(n-b\) times \(a_d\) by (S). The relative loss
\(O((1+n)^{-3})\) can be put into g. For \(d=0\) simply use
(S) twice. Discarded outer pieces at grade n have exponentially
small Haar mean as in THREE_FACTORS. This gives (8).

Every e has \(A_e\ge T^{-1/5},\ \beta_e,A_e\le T^{1/5}\),
so the real cutoff holds and \(A_e z/F_e(z)\ge1-T^{-3}\).
The first two conditions of (5) select a fraction
\[
           a_{k,r}=\frac{\varphi(r)}r
                          \begin{cases}1&k=0,\\1/2&k>0\end{cases}
\]
of the integers, independently of the n trits. Over a full
period of \(2r3^n\) numerators the g-weight has exactly the
mean \(a_{k,r}\int g\). Positivity and this total period
bound give, by partial summation, an error
\(O(3^n/2^l)\) on the octave after weighting by \(1/(rz)\).
Since \(a_d a_{k,r}=\varphi(q)/q\), summing (8) proves
(3). All errors from the complete octaves are bounded, using
\(h\gg T\) and \(l\ll T\). The discarded ends cost
\(O(\log T)\).

## 4. The contribution from a fixed escape

Take \(r=r_0\) and choose a sufficiently large odd unit
\(x_0\) on the escape. Each \(y_i=S^i x_0\) is odd and has
reduced denominator r. Just as in ALL_DENOMINATORS §4,
\[
          K_h^*(y_i)/y_i\ge c_1>0\qquad(0\le i<T/10).
\]
Indeed the preimages at \(x_0\) of the strict columns of grade
\(h-i\) exceed \(x_0-C\) by the bounded marks and slope at
most one. Choose \(x_0\) large enough that \(G_d^*\ge1/6\)
there uniformly in d. Now prepend i actual odd transitions,
using (S) and the positive simple-segment product bound of
[RATIONAL_FLUX §2](RATIONAL_FLUX.md).

When \(k>0\) retain just the half of e with \(e_k=0\) for
these extra terms. They obey both numerator tests. All but
\(O_r(\sqrt T)\) of the indicated states exceed \(\sqrt T\)
by distinctness. All obey \(F_e(y_i)<X\) for large T by
\(y_i+1\le(3/2)^i(x_0+1)\), and on the retained states
\(A_e y_i/F_e(y_i)\ge1/2\). The background already counted
in (8) is \(o(1)\) per such state before division by r.
Indeed \(g\le3^n\) by its construction, and
\(3^n/2^l\to0\). At states outside the retained octaves no
background was counted. Hence (6) improves by at least
\(c_2 T/r\). With r fixed this absorbs the \(O(\log T)\)
error of (3), giving (4).
