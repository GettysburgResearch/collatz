# A nonzero parity Fourier profile and a one-sided test

**Proposed written theorem.** Let \(T(x)=x/2\) for even x and
\((3x+1)/2\) for odd x. We use the sign \((-1)^{T^n x}\).
With \(G_c\) in [Wren and Weaver, Paper 95](https://rstation.ai/problems/collatz/papers/95),
we propose
\[
           \boxed{\quad G_c\ne0\quad\text{for some positive }
                             c\text{ coprime to }6.\quad}        \tag{1}
\]
In particular the maximum absolute Fourier coefficient of that
sign at depth n is \(\gg n^{-1/2}\) for **all** sufficiently large n,
on using Paper 95 at one fixed c. We do not specify which c.
The proof tests all c together. There is an asymmetry between the
two sides of the point being tested. One side sees negative integers
and proves (1) unconditionally. The other detects obstructions on
the positive integers. The [octave argument](../arithmetic/OCTAVE.md)
uses (10a) below to obtain a square-integrable real density and
complete the equivalence for the unmodified positive test.

## 1. Two orientations at the origin

Write \(\gamma=\log_2 3,\ \theta=1/\gamma-1/2\), and use the
joint stationary real and ternary law of
[Weaver, Paper 19](https://rstation.ai/problems/collatz/papers/19).
Denote a sample by \((R,Z)\). At each step apply, on both coordinates,
one of
\[
             x\mapsto x/2,\qquad x\mapsto (3x+1)/2
\]
with equal probabilities. The two coordinates are evaluations of
the same convergent random series
\[
           \sum_{i\ge1} 3^{i-1}2^{-D_i},\qquad
           D_i=A_1+\cdots+A_i,\qquad \Pr(A_i=a)=2^{-a}\ (a\ge1)
\]
with independent gaps. We use \(\mathbb E R^{1/2}<\infty\) and
\[
       \sup_u\Pr(R\in[u,u+v])\ll v(1+|\log v|)\qquad(0<v\le1)
                                                               \tag{2}
\]
from Paper 19, (Q7).

For \(d\in\mathbb Z\) set \(z_d=Z\bmod 3^d\), represented in
\([0,3^d)\), if \(d>0\), and set \(z_d=0\) otherwise.
Choose \(b_d\in 2\mathbb Z\) congruent to \(z_d\) modulo \(3^d\)
if \(d>0\), and take \(b_d=0\) otherwise.
Put \(t_d=(R-b_d)/3^d\) on the circle of length two.
For every odd integer c define
\[
      G_c=\sum_{d\in\mathbb Z}\mathbb E e(c t_d/2),
              \qquad e(x)=\exp(2\pi i x).                        \tag{3}
\]
This is precisely the profile constant in Paper 95, (S4) and (S10),
since \(b_d/2\) represents \(2^{-1}Z\) modulo \(3^d\).
In particular \(G_{-c}=\overline{G_c}\), and \(G_{3c}=G_c\)
by shifting d. For a smooth function satisfying \(f(t+1)=-f(t)\),
write
\[
  \Lambda(f)=\sum_d\mathbb E f(t_d)
           =\sum_{c\text{ odd}}\widehat f(c)G_c,\qquad
  \widehat f(c)=\tfrac12\int_0^2 f(t)e(-ct/2)\,dt .              \tag{4}
\]
We justify this and the one-sided tests below in §3.

For \(i\ge0\) take the two antiperiodic functions
\[
      f_i^-(t)=2^i\sum_{m\in\mathbb Z}(-1)^m
                      {\bf1}_{[0,2^{-i})}(t-m),\qquad
      f_i^+(t)=f_i^-(-t).
\]
Thus the minus superscript uses a **lower** lift of the real value,
and tests just to the **right** of zero. Define
\[
        C_n^\pm=\sum_{0\le i<n}\Lambda(f_i^\pm).
\]
The claims are
\[
 \begin{split}
   \limsup_{n\to\infty} C_n^-/n^2 &\le-\theta^2,\\
   \limsup_{n\to\infty} C_n^+/n^2 &\le 0 .
 \end{split}                                                     \tag{5}
\]
If any positive integer avoids 1, the latter upper bound is
**strictly negative**. We also give a test with the contribution
from negative d at the input removed. For that version the
corresponding upper limit is zero if all starts reach 1.
We do not prove an upper bound on odd frequency that would imply
the conjecture.

## 2. A finite transport identity

Let \(y_d^-\le R<y_d^+\) be the consecutive lifts from
\(z_d+3^d\mathbb Z\). Extend T to rational numbers with
power-of-three denominator by the same rule, taking parity in
\(\mathbb Z[1/3]/2\mathbb Z[1/3]\). All boundary points in the
following discussion are null by (2). Then
\[
    f_i^\pm(t_d)=2^i(-1)^{y_d^\pm}
          {\bf1}_{|R-y_d^\pm|<3^d2^{-i}},                         \tag{6}
\]
where the exponent on minus one means the parity bit.
Starting from \(d_0=d,\ y_0=y_d^\pm\), set
\[
    a_j=y_j\bmod2,\qquad d_{j+1}=d_j+a_j,\qquad y_{j+1}=Ty_j .
\]
Applying the affine map of bit \(a_j\) to the real and ternary
sample multiplies the distance to the chosen lift by
\(3^{a_j}/2\). The new lift lies in the required lattice
at \(d_{j+1}\). Indeed for \(d_j\ge0\) this is the ordinary
integer rule and ternary congruence. For \(d_j=-r<0\), write
\(y_j=m/3^r\). Its new numerator at denominator
\(3^{r-a_j}\) is \((m+a_j3^{r-1})/2\). The short distance implies
that it is the unique lift on the prescribed side.

Conversely, choose a final d and a final lift on the event of (6),
after applying an independent fair affine word of length i to the
initial sample. Undo its bits in reverse order, lowering d by one
at each odd branch. If the current level is positive and the branch
is odd, the ternary congruence says exactly that \((2y-1)/3\)
is integral and congruent at the preceding level. At level zero
or below this expression lies on the preceding grid. For an even
branch the preimage is \(2y\). In all cases the parity of the
preimage is the branch bit. The normalized distance doubles at
each undo, so the initial lift is again unique. We obtain the exact
identity
\[
  \mathbb E f_i^\pm(t_d)
     =\sum_{d-i\le b\le d}
         \mathbb E\big[(-1)^{T^i y_b^\pm}
                          {\bf1}_{b+Q_i(y_b^\pm)=d}\big],          \tag{7}
\]
where \(Q_i\) is the number of odd departures. The factor \(2^i\)
cancels the weight of the unique admissible word. In particular
\[
     C_n^\pm=\sum_{b\in\mathbb Z}
          \mathbb E\,[n-2Q_n(y_b^\pm)].                          \tag{8}
\]
Here a boundary correction in summing (7) must be checked.
At each far end, for fixed i, the first \(i+1\) bits from
\(y_b^\pm\) tend in law to fair independent bits. Thus the signed
term even with an indicator prescribing \(Q_i\) tends to zero.
This justifies (8) by truncating the d sum and then enlarging
the truncation. Quantitative estimates proving convergence and
this endpoint assertion follow next.

## 3. Convergence and testing the profile

For \(d\to+\infty\), the law of \(Z\bmod3^d\) can be
replaced in total variation by the uniform lift of its law at
\(\lfloor d/2\rfloor\), with error \(O_A(d^{-A})\) for every
fixed A. This is ordinary smoothing from
[Weaver, Paper 5](https://rstation.ai/problems/collatz/papers/5).
For tests of \(t_d\) on the circle we may drop \(R/3^d\), since
except with exponentially small probability its magnitude is
at most \(3^{-d/2}\) by the fractional moment. Under the lift,
\(-b_d/3^d\) is uniform on a translate of a regular grid of
\(3^{d-\lfloor d/2\rfloor}\) points. Thus every interval has
probability equal to its normalized length up to \(O_A(d^{-A})\).

For \(d=-r\to-\infty\), \(t_d=3^rR\) modulo two.
[Paper 95, Theorem 3.2](https://rstation.ai/problems/collatz/papers/95)
gives \(O_A(r^{-A})\) for all odd frequencies uniformly. Even
frequencies follow by induction on the power of two in the frequency
using
\[
  2\,\mathbb E e(2uR)=\mathbb E e(uR)+e(u)\mathbb E e(3uR)
\]
from stationarity. Indeed start at \(u=c3^r/2\) with c odd, and
use the estimate simultaneously for all \(3^j u,\ j\ge0\).
The interval discrepancy inequality of Erdős and Turán, or a
smooth Fourier cutoff at any sufficiently high fixed power of r,
now gives the same interval error \(O_A(r^{-A})\).

These discrepancy bounds give
\(\sum_d|\mathbb E e(ct_d/2)|\ll1+|c|\) for odd c by integration
by parts, proving (4). They apply to the one-sided tests and
all their translates at each fixed i, with a constant depending
on i. Thus \(\Lambda(f_i^\pm)\) is also the limit after smoothing
the tests on the circle by a smooth approximate identity,
by dominated convergence and absence of atoms. In particular if
every \(G_c\) vanished, every \(C_n^\pm\) would be zero.

For positive b the same lifted law makes
\[
      y_b^+=z_b,\qquad y_b^-=z_b-3^b                              \tag{9}
\]
except with probability \(O_A(b^{-A})\). Indeed except at that cost
\(R<3^{b/2}<z_b\). The lifted grid of integers has stride
\(3^{\lfloor b/2\rfloor}\), so either sign in (9) has residues
modulo \(2^n\) within \(O_A(b^{-A})\) of uniform for \(b\ge3n\).
The sum of the corresponding tails in (8) is negligible. For
negative \(b=-r\), the inputs are
\[
    y_{-r}^-=\lfloor3^rR\rfloor/3^r,\qquad
    y_{-r}^+=(\lfloor3^rR\rfloor+1)/3^r .
\]
The stronger real estimate in §4 gives the same conclusion for
\(r\ge n^{6/5}\). Uniformity of the first n bits in either case
follows from the parity bijection on inputs modulo \(2^n\). This
bijection works over \(\mathbb Z[1/3]\), since adding \(2^i\)
does not change the first i bits and changes the state after i by
an odd number.

## 4. A block of digits in the real marginal

For integers \(r\to\infty,\ 1\le n\le r^{5/6}\), we claim
\[
   \left\|{\cal L}(\lfloor 3^rR\rfloor\bmod2^n)
                       -{\rm Unif}(\mathbb Z/2^n\mathbb Z)\right\|_1
                           \ll_A r^{-A} .                         \tag{10}
\]
More precisely, put \(\psi(t)=\mathbb E e(tR)\). Uniformly for
\(0\le n\le r^{5/6},\ 0\le s\le1\), we will show
\[
    \sum_{1\le k\le 2^{r^{17/20}}}
       |\psi(3^r(k+s)2^{-n})|^2\ll_A r^{-A} .                     \tag{10a}
\]
The difficulty is the exponential number of Fourier modes in this
claim. We make a common cut in the series, **before** its multiplier
is too small. The prefix gives uniform Fourier decay while the
independent remainder controls the sum of squares. Here are details
of the stopping argument in the notation of
[Paper 95, §§3–4](https://rstation.ai/problems/collatz/papers/95).

Pair the gaps \(A_{2j-1},A_{2j}\), revealing their totals. Mark
the sites \((j,l)=(j,D_{2j})\) with pair total three. The marked
sites are a renewal walk with independent increments
\((J,L)\) of exponential tails and means \(4,16\), including
the first increment from zero. Put
\[
        \tau=l-j\log_2 9,\qquad
        M(j,l)=3^{r+2j}2^{-l-n},\qquad
        \log_2 M(j,l)=\gamma r-n-\tau .
\]
Cut just after the first marked pair with
\(\log_2 M(j,l)\le r^{9/10}\), calling the site B.
Write \(R_{\le B}\) for the prefix. Then
\[
             3^r R/2^n=3^r R_{\le B}/2^n+M(B)R',
\]
where \(R'\) has the original law and is independent of the past.
Except with probability \(O(\exp(-\kappa r^{9/10}))\), B is
among the first \(C r\) marks, both its coordinates are \(O(r)\),
and \(1\le M(B)\le 2^{r^{9/10}}\). Indeed
\(\Delta\tau=L-J\log_2 9\) has positive mean and an exponential
moment in a neighborhood of zero. Use exponential concentration
at \(\lceil Cr\rceil\) with C large, and bound any overshoot by
the maximum L in these steps. Denote this good stopping event by H,
using bounds depending only on the revealed pair totals.

### Prefix bound

For any fixed D, every real \(1\le v\le 2^{r^{17/20}}+1\), and
every weight V of magnitude at most one determined by the pair
totals through B, we have
\[
       \left|\mathbb E[V e(v3^r R_{\le B}/2^n)]\right|
                              \ll_D r^{-D}.                        \tag{11}
\]
It suffices by bounded convergence to take v dyadic, with constants
independent of its denominator. At a marked pair the two
equiprobable splits have phase difference in turns
\[
            v3^{r+2j-2}2^{1-l-n}.
\]
Write \(v=2^u c\) with c odd and u an integer, possibly negative.
This is the phase of Paper 95 at \((j,l')=(j,l+n-1-u)\),
with m there equal to r. Ignore marks until \(l'\ge1\).
Starting there, the domain, triangles, white points and renewal
increments are exactly those of Paper 95.
In particular if a mark is white the conditional modulus loses a
factor at most \(e^{-\varepsilon^3}\), for the fixed sufficiently
small \(\varepsilon\) in that proof. The initial eligible mark
has
\[
        P=\Phi(j,l')=\log_2 M(j,l)+\log_2(2v/(9\varepsilon))
                           \asymp r                               \tag{12}
\]
and occurs before the cut except with exponentially small
probability. This follows by the increment tail and \(u\le\log_2 v=o(r)\).
An arbitrarily negative u gives immediate eligibility. The large
positive shift in \(l'\) in that case cancels the matching term
of \(\log_2 c\) in (12).

We recall exactly the local input of Paper 95, §4.4, (4.5) and
Cases 1–3. For each fixed \(a\ge1\), one can choose
\(\varepsilon>0\) fixed so that from any eligible site with
\(P\ge C_a\) there is a positive stopping length K in marks,
stopped also on first reaching \(\Phi\le0\), for which
\[
      \mathbb E\left[e^{-\varepsilon^3 N}
                       \left(\frac{P}{\max(1,P')}\right)^a\right]
                                      \le 1.                      \tag{13}
\]
Here \(P'\) is the new potential and N counts white sites from
the starting mark up to but excluding the new mark. This is
the expectation bounded by \(1-\eta\) there, before estimating
the supremum over starting sites. It is uniform in c and r.
Only this **one-block** bound and the described choices of K
are used. For a white start K is one. For a triangle of vertical
depth s, K is no more than the first passage above the top,
plus a number bounded in terms of a and \(\varepsilon\).
The depth satisfies \(s\le P\).

With probability \(1-O_a(e^{-\kappa_a P})\) the potential at
every mark through this block is at least \(P/3\).
Indeed the total l increment through the block is at most \(1.1P\)
except at that cost. At most \(\lfloor P\rfloor+1\) increments
are needed to pass the top, so a union bound controls the crossing
increment and the bounded number of additional increments.
Also \(\Delta\tau-L/2\) has negative mean and an exponential
moment near zero. The exponential supermartingale bound gives
\(\sum\Delta\tau\le\tfrac12\sum L+0.05P\) at every intermediate
date except at exponentially small cost. This proves the assertion.

Starting at (12), concatenate the blocks until the first block
boundary with \(P'\le r^{19/20}\). This happens almost surely
since \(\tau\) has positive drift. By (13), optional stopping
first at a bounded number of blocks and then Fatou's lemma,
the expected discount through all these blocks is
\[
                    O_a(r^{-a/20}).
\]
Indeed the accumulated discount multiplied by
\(\max(1,P')^{-a}\) is a nonnegative supermartingale, and the
terminal potential is at most \(r^{19/20}\).
Except with superpolynomially small probability the blocks
are finished by mark B. Otherwise the block containing B would
see potential \(O(r^{9/10}+n)\) from an initial potential greater
than \(r^{19/20}\), contradicting the preceding within-block bound.
A union bound for at most \(Cr\) starting marks suffices on H,
using the conditional bound at each block start. Thus the
discount through B has expectation \(O_a(r^{-a/20})\) plus
a superpolynomial error. Choose \(a>20D\).
The splits are independent given the pair totals, including up
to this stopping rule. This proves (11).

### Sum over the modes

Write \(K=\lfloor2^{r^{17/20}}\rfloor\).
Uniformly for \(1\le M\le2^{r^{9/10}}\),
\[
              \sum_{|k|\le K}|\psi((k+s)M)|^2\ll r^3 .
\]
Indeed the image of the real law under multiplication by M
modulo one gives any interval of length \(1/K\) mass at most
\[
                      O(K^{-1}(1+\log(MK))^3).
\]
On \([0,2]\) apply (2) to \(O(M)\) intervals of length
\(1/(MK)\). On \([j,j+1]\), \(j\ge2\), apply (15) of §5
to the corresponding intervals. The additional factor
\((1+\log j)^3/j^2\) is summable. Estimate (15) uses only (2)
and the random affine series.
The squared Fourier bound follows by the Fejér kernel of order
\(2K+2\), applied to two independent copies with phase weight
\(e(sM(R-R'))\) of modulus one. Its Fourier weights
are at least \(1/2\) in the indicated range, and summing the
kernel bound \(O(K/(1+K^2\|t\|^2))\) in strips of width \(1/K\)
gives the claim.

On H only \(O(r^2)\) sites are possible. At frequency \(k+s\)
the term for each such site \(\beta\) is the product of
\(\psi((k+s)M(\beta))\) and a prefix factor of size
\(O_D(r^{-D})\), by (11) with \(V={\bf1}_{H,B=\beta}\).
Use the triangle inequality for the Euclidean norm over
\(1\le k\le K\). The contribution of \(H^c\) is at most
\(O(\sqrt K\exp(-\kappa r^{9/10}))\), smaller than every power
of \(1/r\). This proves (10a).

For (10) convolve the law of \(3^rR/2^n\bmod1\) with the
Fejér kernel of order K. By Parseval and (10a) with \(s=0\)
the convolved law is superpolynomially close in \(L^1\) to
Lebesgue measure. The convolving shift has absolute value at
most \(w=2^{-n}r^{-A-1}\) except at probability \(O(1/(Kw))\).
A change of bin then requires the convolved point to lie
within w of a boundary. The total length of these strips is
\(O(2^nw)\). This bounds the error in the \(2^n\)-bin law by
\(O_A(r^{-A})\), proving (10).

## 5. Before reaching the integer grid

For \(1\le r\le n^{6/5}\) we will show, for either orientation,
\[
        \mathbb E[n-2Q_n(y_{-r}^\pm)]
                  \ll \sqrt{n\log n}+(\log n)^2
                               + n(1+r)3^{-r}.                   \tag{14}
\]
This is an **upper bound only**. In particular the sum of all
negative-level terms of (8) is bounded above by \(o(n^2)\),
using (10) for the remaining terms.

### A local real estimate

For \(Y\ge1,\ 0<v\le Y/2\) we have
\[
       \Pr(R\in[Y,Y+v])\ll
           \frac{v}{Y^2}(1+\log(Y^2/v))^3 .                       \tag{15}
\]
Write the infinite affine series by individual fair bits in
outer-to-inner order. At depth h its multiplier is
\(L_h=3^{Q_h}2^{-h}\) for the count of ones in these bits.
The offset increment at the next bit is at most \(L_h/2\).
The multipliers form a mean-one martingale with
\(\mathbb E L_h^{1/2}=\rho^h,\ \rho<1\), by strict concavity.
Take \(s=\lceil C(1+\log(Y^2/v))\rceil\) with C large.
Stop if some \(L_h\ge Y/(2s)\) for \(0\le h\le s\).
The probability of stopping is at most \(2s/Y\). Given a stopped
prefix, the independent remainder has multiplier at least
\(Y/(2s)\), so (2) bounds the conditional interval probability by
\(O((sv/Y)(1+\log(Y/v)))\). Here one may use the bound with
the enlarged interval length \(2sv/Y\), or the trivial bound if
this length exceeds one. Without a stop, the first s increments
sum to at most \(Y/4\). The contribution of the remainder
exceeding \(Y/2\) has probability at most
\(O(\rho^sY^{-1/2})\) by its fractional moment. This proves (15).

### A bound that permits restarting

Set \(y=y_{-r}^\pm\). With probability \(O(n^{-10})\) or less
the initial R exceeds \(n^{20}\). Retain the complementary event
E, so \(0\le y\le K=2n^{20}\). Write \(y=m/3^r\).
By (2) each m has probability at most \(C(r+1)/3^r\).
For \(0\le i\le n,\ q\le r\) and \(z\ge0\) an integer, put
\(X=z/3^{r-q}\). There is an absolute exponent B with
\[
 \Pr(E,\ Q_i(y)=q,\ T^i y=X)
                 \ll n^B3^{q-r}(1+X)^{-2}.                        \tag{16}
\]
For each word w of length i with q ones put
\(\lambda=3^q/2^i\) and write its forward affine endpoint as
\(\lambda y+R_w\). Each word and endpoint determine at most
one m. We bound the number of possible words by
\(n^{O(1)}3^q/(1+X)^2\).

To see this, draw w by fair bits and extend the affine offset by
a real seed \(R'\) with the stationary law, independent of the
word. Then \(R_w+\lambda R'\) has the stationary real law.
For each retained word, \(R_w\in[X-K\lambda,X]\).
The seed lies in \([0,K]\) with probability bounded below.
If \(X\ge2\) and \(X>6K\lambda\), use (15) on
\([X-K\lambda,X+K\lambda]\) and multiply by \(2^i\).
Its logarithmic factor is polynomial in n, since
\(2^{-n}\le\lambda\le(3/2)^n\) and the affine formula gives
\(X\le(K+1)(3/2)^n\). For \(X<2\) use (2) or the trivial
probability bound to get \(O(n^{O(1)}2^i\lambda)\).
If \(2\le X\le 6K\lambda\), the number of words with this
multiplier is at most \(2^i/\lambda=3^q/\lambda^2\)
by the mean-one martingale. This is also sufficient.
Multiplying the word bound by the probability bound on m proves
(16), increasing B if necessary.

Sum (16) over \(X>n^D\) on its mesh, then over i and q.
With a sufficiently large fixed D, outside probability \(O(n^{-8})\)
every state through the loss of the last denominator factor and
through date n is bounded by \(n^D\), meaning the assertion is used
up to the earlier of these times.

At any date i with \(q=Q_i(y)<r\) put \(h=r-q\) and take a block
of \(b=\min(h,n-i)\) further steps. On the mesh
\(X=z/3^h\) every string of b parities occurs on one class of z
modulo \(2^b\). Since \(2^b\le3^h\), among states at most
\(n^D\) those with the block odd count outside
\[
               b/2\ \pm\ C\sqrt{b\log n}
\]
number at most \(O(n^D3^h n^{-2C^2})\) by the fair binomial bound.
By (16) we may take C large enough that, outside total probability
\(O(n^{-6})\), **every** such block, for all i and q, satisfies
the count bound. No conditioning at a rare chosen state is needed.

Starting at zero time, use these blocks while
\(h>16C^2\log n\). Every full block removes at least a quarter
of the remaining denominator exponent. The sum of the square
roots of their lengths, including a possible last truncated block,
is \(O(\sqrt n)\) by geometric decrease. Thus the accumulated
sign is at most \(O(\sqrt{n\log n})\). With
\(0<h\le16C^2\log n\), each numerator up to the integer grid
is polynomially bounded. Unless it is zero, each run of even
departures therefore costs \(O(\log n)\) steps. The cost up to
the end of the smaller exponent range is \(O((\log n)^2)\).
An initially positive numerator cannot become zero, and
initial zero has probability \(O((r+1)3^{-r})\).

If the path reaches the integer grid, its state then is a positive
integer at most \(n^D\). On any number of subsequent steps its
sign sum is bounded **above** by \(O_D(\log n)\) by
[Delay.bounds](../arithmetic/Delay.lean), whether or not it
ever reaches 1. Use the trivial bound n on all exceptional events.
This proves (14).

## 6. Integer starts and the harmonic sum

Define the part of (8) with nonnegative **initial** levels by
\[
             D_n^\pm=\sum_{b\ge0}\mathbb E[n-2Q_n(y_b^\pm)].
\]
We claim
\[
     D_n^\pm=\frac1{\ln3}\sum_{x\ge1}
                 \frac{n-2Q_n(\pm x)}x+o(n^2).                    \tag{17}
\]
These series use natural order. For \(F_n^\pm(x)=n-2Q_n(\pm x)\)
on positive integer x, let
\[
             A_n^\pm(X)=X^{-1}\sum_{1\le x\le X}F_n^\pm(x).
\]
The function \(F_n^\pm\) has period \(2^n\), mean zero over a
period and absolute value at most n. Hence
\[
     \int_0^\infty A_n^\pm(3^s)\,ds
                       =\frac1{\ln3}\sum_{x\ge1}F_n^\pm(x)/x ,
\]
by first integrating over a finite range and using the period bound
at infinity. We give the two comparison steps to this integral.

Fix \(0<\epsilon<1/10\). For \(\epsilon n\le b\le3n\), (9)
and ordinary ternary smoothing show that one may draw an integer
on \([1,3^b]\) with either sign as indicated, uniformly in a
random residue modulo \(3^{\lfloor\epsilon n/1000\rfloor}\),
up to a superpolynomial error. This means replacing the high
digits of \(z_b\) by uniform digits. For the minus orientation
the absolute value is \(3^b-z_b\), with the reflected residue.
The [specified-residue transfer](Symbolic63Transfer.md) removes
the remaining low digits with error \(o(1)\) for the normalized
test \(F_n^\pm/n\), uniformly over the indicated b. Indeed this
test is determined by the exact state and odd count at any
earlier time. Use blocks of \(2^{\lfloor\epsilon n/2\rfloor}\)
consecutive integers and time \(\lfloor\epsilon n/8\rfloor\).
These have the required fixed margins, and the remainder has
exponentially small relative size even on each residue. For
negative starts one may translate each block into the positive
integers by a multiple of \(2^n\), shifting the residue condition.
Thus (8), (9) and the bound for \(b\ge3n\) give
\[
       D_n^\pm=\sum_{\epsilon n\le b\le3n} A_n^\pm(3^b)
                      +O(\epsilon n^2)+o_\epsilon(n^2).           \tag{18}
\]

For the second comparison, at \(X\ge e^{\epsilon n}\)
the same specified-residue transfer gives
\[
 A_n^\pm(X)=\tfrac12 A_{n-1}^\pm(X/2)
                  +\tfrac12 A_{n-1}^\pm(3X/2)+O_{\epsilon,M}(n^{-M})
                                                                \tag{19}
\]
for every M. The initial sign sums to \(O(1)\). The even images
fill the smaller interval and the odd images fill one residue
modulo three of the larger one, up to bounded rounding.
Use the same blocks and test at depth one in the residue.
Iteration for \(t=\lfloor\epsilon n/4\rfloor\) steps keeps
a fixed margin on both remaining time and log scale, using a
smaller fixed parameter in (19). It expresses the average up to
\(o(1)\) as
\(\mathbb E A_{n-t}^\pm(3^Q2^{-t}X)\) with \(Q\) fair binomial
of size t. The cost of replacing X by \(3X\) is
\(O_\epsilon(\sqrt n)\) by the sum of the absolute first
differences of the binomial probabilities. Applying (19) at
\(2X\), and using \(|F_n^\pm-F_{n-1}^\pm|\le1\), also bounds the
cost of replacing X by \(2X\) by \(O_\epsilon(\sqrt n)\).

Consequently, uniformly for \(X\ge e^{\epsilon n}\) and
\(0\le v\le1\),
\[
                A_n^\pm(3^vX)=A_n^\pm(X)+o_\epsilon(n).
\]
Indeed products of integral powers of two and three are dense
in the positive reals. Use a fixed finite net of these products
on \([1,3]\), first taking n large. Negative powers are allowed
by shrinking the fixed parameter. A relative perturbation by
\(\eta\le1/2\) costs \(O(n\eta+n/X)\) directly. Then let the
mesh tend to zero. This proves the asserted integral comparison
on (18). The integral below \(\epsilon n\) costs
\(O(\epsilon n^2)\), and that above \(3n\) is exponentially small
by periodicity. Letting \(\epsilon\) decrease proves (17).

For the minus orientation, each trajectory from a negative
integer stays negative and satisfies
\(1\le|T^n(-x)|\le3^{Q_n(-x)}2^{-n}x\).
It follows that
\[
                 F_n^-(x)\le -2\theta n+2\log_3 x .
\]
On the range \(0\le s\le\theta n\) this gives
\(A_n^-(3^s)\le-2\theta n+2s+O(n3^{-s})\).
For the rest through \(3n\) we have \(A_n^-(3^s)\le o(n)\)
uniformly. Indeed apply (19) down to remaining time or log scale
at most \(\epsilon n\), now using the initial n as the size
parameter in its error term. The transfer uses blocks and times
from this parameter, decreased by a fixed factor if necessary.
At the time cutoff the trivial upper bound is \(\epsilon n\).
At the spatial cutoff use \(F_m^-(x)\le 2\log_3 x\) for every
remaining time m. There is at most a superpolynomial error in
total. Let \(\epsilon\) decrease. Integration gives
\[
                 \limsup D_n^-/n^2\le -\theta^2.                  \tag{20}
\]

For the plus orientation, write \(h\) for the density of starts
avoiding 1. By [ONEBIT, §§1–3](../arithmetic/ONEBIT.md), if
\(L_i=\sum_{x\ge1}(2(T^ix\bmod2)-1)/x\), then
\[
         \liminf L_i/i\ \ge\ (\ln(2/\sqrt3))\,h/7,
      \qquad L_i/i\longrightarrow0\quad\text{if }h=0.
\]
Here h is positive if any start avoids 1, using the positivity of
component densities cited there. Since (17) is
\(-\sum_{i<n} L_i/\ln3+o(n^2)\) for this sign, we obtain
\[
          \limsup D_n^+/n^2\le -\theta h/14,
        \qquad D_n^+/n^2\longrightarrow0\quad\text{if }h=0.       \tag{21}
\]
Combining (20) and (21) with the upper bound of §5 proves (5),
including the strict inequality when claimed. The first inequality
of (5) and the smooth approximation in §3 force (1).

This argument gives a sufficient condition for universal
convergence in terms of the profile alone, namely
\(\limsup C_n^+/n^2\ge0\). The version with \(D_n^+\) is
equivalent to universal convergence. The [density and tightness argument](../arithmetic/OCTAVE.md)
uses (10a) to control arrivals from negative levels and gives the
converse also for \(C_n^+\). We have not proved the sign condition.


## Verification boundary

[Symbolic63Profile.lean](Symbolic63Profile.lean) uses stock Lean
4.36.0. With the real coordinate represented by an integer fraction
and the lift denominators cleared, it verifies uniqueness, the
shrinkage of the gap, and both directions of one step of (7).
The denominator update, distinctness of the offsets at prescribed
length and weight, and the deterministic negative-integer product
bound are also checked. The stationary-law argument, Fourier analysis,
probability estimates, limits and nonvanishing assertion remain
written mathematics with the stated external inputs.
