# A signed divisor sum at the central binomial clock

**Proposed written theorem, source-qualified.** Consider balanced
binary words of length \(2n\) with n ones. If their positions are
\(0\le i_1<\cdots<i_n<2n\), write
\[
     B_w=\sum_{r=1}^n3^{n-r}2^{i_r},\qquad
     K=(4/3)^n,\qquad Y=\exp(n^{2/3}).
\]
For \(s\ge0\) and integers \(2^s K/Y\le k< 2^s K\) let
\[
 m_{n,s}(k)=\#\left\{w:\ (2^s4^n-3^n k)\mid B_w,\quad
        z=\frac{B_w}{2^s4^n-3^n k}\ \text{odd},\quad
                      3\le 2^s z\le Y\right\}.                   \tag{1}
\]
Only \(s\le\log_2 Y\) can occur. For a positive odd modulus d
and any residue u modulo d put
\[
  M_n(s)=d\sum_{\substack{2^s K/Y\le k< 2^s K\\ k\equiv u\ (d)}}
            \frac{1-k/(2^s K)}{k}\,m_{n,s}(k).
\]
The case \(d=1\) uses no progression restriction.

Use the shortcut map \(T(2v)=v,\ T(2v+1)=3v+2\) on positive
integers and the ternary trace H of [TERNARY_TRACE](TERNARY_TRACE.md).
There is an absolute \(\eta>0\) such that **uniformly** for
\(d\le K^\eta\) and all u,
\[
 \boxed{\displaystyle
       M_n(0)-\sum_{s\ge1} M_n(s)
             \longrightarrow
       L=\sum_{\substack{a\ \mathrm{odd}\\a\text{ never reaches 1}}}
                         \frac{H(a)}{a(3a+1)}.}                   \tag{2}
\]
In addition \(\sum_s M_n(s)=O(1)\). If all trajectories
reach 1, even this unsigned sum goes to zero. If any trajectory
fails, bounded or unbounded, the right side of (2) is strictly
positive. Indeed every failure gives an odd failure prime to
three, and H is positive at every ternary unit. Consequently a
**single positive divisor sum** suffices:
\[
       \text{all positive integers reach 1}
              \quad\Longleftrightarrow\quad
                       \liminf_n M_n(0)=0.                      \tag{3}
\]
The choice of an allowed progression may change with n.

The proof does not give the vanishing in (3). It does give a
way to isolate the excess over the expected geometric proportions
of the powers of two in (1), as well as an obstruction to proving
uniform pointwise estimates by typical trit arguments. We give a
version without any divisor restriction in §6 and examine
simultaneous exact returns in [MULTIPLIERS](MULTIPLIERS.md).

## 1. What the summand counts

Write
\[
  e(x)=x\bmod 2,\qquad Q_j(x)=\sum_{r<j}e(T^r x),
  \quad c(x)=\begin{cases}3x/(3x+1)&x\ \text{odd},\\1&x\ \text{even},\end{cases}
  \quad U_j(x)=\prod_{r<j}c(T^r x).
\]
The full positive-integer domain is used even at even terminal
values. Put \(y=2^s z\), z odd. The word w is read in forward
order. Condition (1) for this y is equivalent to
\[
                  T^{2n}(k z)=y,\qquad Q_{2n}(k z)=n.           \tag{4}
\]
In fact the affine formula for the output is
\((3^n k z+B_w)/4^n\). Conversely, integrality of the final
output of any word forces all its parities: reduction modulo two
forces the first letter and then one cancels two and proceeds
by induction. Thus w is unique for the given k and y. In the
case \(s=0\), (4) asks for an ordinary fixed point y of
\(v\mapsto T^{2n}(k v)\) with exactly n odd departures.

The correction satisfies
\[
          U_j(x)=\frac{3^{Q_j(x)}x}{2^j T^j x}.
\]
On (4) it follows that \(U_{2n}(kz)=k/(2^s K)\).
The factor \(1-k/(2^s K)\) will let us sum over **one**
marked odd departure, counting repeated visits separately.
In particular a large number of relevant words near zero real
offset cannot simply be estimated without that weight.

## 2. Inputs and a one-sided local bound

Use [TERNARY_TRACE §§1–4](TERNARY_TRACE.md) with the signed
transfer input there, [POSITIVE_LIFT (5)](POSITIVE_LIFT.md),
and [FLUX (3)](FLUX.md). In particular, for all positive
integer v we have
\[
  F(v)=H(v)/v,\qquad F(v)=\sum_{Tx=v}c(x) F(x),\qquad
                \sum_{v\ge1}\frac{1+H(v)}{v^2}<\infty.          \tag{5}
\]
Indeed the second identity is the raw trace equation divided by v.
The sum over odd v follows from FLUX. The even terms are then
controlled by \(F(2v)\le F(v)\). We will also use the ordinary
progression input in §3.

For \(v\ge3\), write \(R=2^t3^{-q}\), and \(N_v(t,q)\) for the number of
positive x with \(T^t x=v,\ Q_t(x)=q\), no stopping
condition. In the range
\[
            t\le 2n,\qquad R\ge K/Y^3,
\]
we have, for each fixed B,
\[
 \frac{N_v(t,q)}R\ll_B
      \frac{1+H(v)}{\sqrt n}
      \left(1+\frac{(t/2-q)_+}{\sqrt n}\right)^{-B}.             \tag{6}
\]
For fixed v, if \(t=2n+O(\sqrt n),\ q=n+O(\sqrt n)\),
\[
       \frac{N_v(t,q)}R=
           \frac{H(v)}{\sqrt{\pi n}}e^{-(t/2-q)^2/n}
           +o(n^{-1/2}).                                       \tag{7}
\]
The error is uniform when the two implicit constants are bounded.
This last conclusion is unchanged on imposing a lower bound on
\(x/(vR)\) tending to zero.

Here are details of the bounds. Reverse each word and cut it at the
last minimum of \(22t-35q\), as in TERNARY_TRACE §2. The initial
part w belongs to its set \(\mathcal N\), with length h and grade g.
It is legal at v. The rest is strict and contributes the unmarked
strict kernel \(U_{v_w}(t-h,q-g;1)\) of that note, with the
additional factor \(A_w=3^g2^{-h}\). This is the weight of
each prefix under the counting normalization \(1/R\).
All integral inverses are positive. The sum of \(A_w\)
over the possible initial parts is bounded by \(C(1+H(v))\),
and the sum with \(\Lambda(v_w)\) inserted equals H(v).
As \(g\ge22h/35\), we have
\[
        R\le e^{\gamma h}2^{t-h},\qquad
          \gamma=\log 2-(22/35)\log3<0.003 .
\]
Hence \(t-h\gg n\) whenever the summand is nonzero.
The strict kernel is a convolution of the fair binomial rows
with the signed residual in TERNARY_TRACE (3), whose absolute
mass has uniformly bounded moments of every order. This gives
a bound by the right side of (6) without the \(1+H(v)\)
factor. Indeed use the binomial local bound
\(C m^{-1/2}\exp(-c(d-m/2)^2/m)\) for rows m comparable to n.
A shift of length l changes the distance from the center by
at most l. A polynomial loss in \(1+l\) is absorbed by the
residual. Shifts longer than half the row have arbitrarily small
polynomial tails. Finally
\((t-h)/2-(q-g)\ge t/2-q\).
This proves (6).

For a fixed cut term the binomial local limit gives the
displayed Gaussian in (7) times \(\Lambda(v_w)\), by the
convolution and its total mass identity in TERNARY_TRACE §1.
Summability over w gives (7). The optional lower restriction
costs nothing for a fixed cut once n is large, since on the
strict part
\[
           x\ge c_0 v_w R A_w
\]
by [RECORD_CONES §1](RECORD_CONES.md).
Here it matters that \(v\ge3\), since then no inverse point
\(v_w\) can be 1 or 2.

## 3. Marking one odd departure

On (4) use
\[
   1-U_{2n}(x)=\sum_{t<2n}(1-c(T^t x))U_t(x),\qquad x=kz .
\]
For a marked odd departure a at time \(t=2n-j\), put
\[
   y_j=T^j a,\qquad h_j=Q_j(a),\quad r_j=h_j-j/2,
   \quad V_j=U_j(a).
\]
Here \(1\le j\le 2n\), and a is at least 3 because the terminal
y is at least 3. This pair \((a,j)\) can contribute only for
\[
     y=y_j=2^s z\in[3,Y],\quad z\text{ odd},\qquad
     V_j\ge Y^{-1},\qquad q=n-h_j\in[0,t].
\]
For such a pair, the prefix must have \(T^t x=a,\ Q_t(x)=q\).
The corresponding summand per prefix x after division by k is
\[
       (1-c(a))\frac{U_t(x)}k
             =\frac{1-c(a)}{2^s K V_j},\qquad
                aR=K y V_j.                                   \tag{8}
\]
The interval for x can be taken as
\[
                        K y/Y\le x\le aR,                      \tag{9}
\]
since \(U_t(x)\le1\). For an odd marked departure at least
one factor in the full product is strictly less than one.
Thus the strict upper bound on k is automatic.

First discard \(a>Y^2\). On each complete path the sum of
the discarded terms before division by k is \(O(n/Y^2)\).
For each y the sum of \(d/k\) in the indicated progression
and k interval is \(O(1+\log Y)\), by comparison with an
integral and the lower bound on k. There are at most Y
choices of y and at most one path per k and y. The total
discarded mass is \(o(1)\), even in the unsigned sum.

For \(a\le Y^2\), we have \(R\ge K/Y^3\), so (6) applies.
In (9) impose \(x\equiv zu\pmod{zd}\). By
[PR225, translated progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md),
the count of qualifying prefixes in this progression is
\[
      \frac{1}{zd}\left(N_a(t,q;\text{interval (9)})
                       +O_A(aR\,n^{-A})\right).                \tag{10}
\]
Here \(A=5\) suffices. To handle possibly short intervals
subtract two initial-interval counts. Both upper endpoints
are between \(K/Y\) and \(KY\), their logarithms are
comparable to n, the odd modulus is \(zd\le Y K^\eta\) for
a sufficiently small fixed \(\eta>0\), and
\(t\ge\log_2 R\) is larger than a quarter of each binary
logarithm for large n. Thus one can use the genuine clock and
integer endpoint in the cited estimate. Rounding costs are
absorbed as well. The progression is tested on the prefix
**before** fixing the continuation from a.

Multiply (10) by d and (8). The result, without the sign in
(2), is
\[
  \frac{1-c(a)}a\,
              \frac{N_a(t,q;\text{interval (9)})}{R}
                   +O_A((1-c(a))n^{-A}).                      \tag{11}
\]
The sum of the errors is \(O_A(n^{1-A}(1+\log Y))\).
Thus (11) holds also when summing any bounded multipliers
depending on the marked pair and the terminal site.

## 4. Controlling long continuations

We justify summation over all marks without an extra logarithmic
moment assumption on (5). By (6) and \(t/2-q=r_j\), the
unsigned main term in (11) is bounded by
\[
       C_B\,\frac{1+H(a)}{a^2\sqrt n}
                     (1+(r_j)_+/\sqrt n)^{-B}.                 \tag{12}
\]
Where \(r_j\ge j/20\), this is summable over j uniformly
in n with the summable majorant \(C(1+H(a))/a^2\),
using \(B=3\). Restricting there to \(j>M\sqrt n\) gains
\(O((1+M)^{-2})\).

In the other range \(r_j<j/20\), write
\(A_j=3^{h_j}/2^j\). We have
\[
      A_j\le\exp(-c_* j),\qquad c_*=\log2-.55\log3>0.08.
\]
Also for all the segments under consideration
\[
                     V_j\gg \exp(-j/603).
\]
Indeed, up to first entrance to \([1,200]\) this follows from
the correction factors. Thereafter only a bounded number of
dates is possible with terminal \(y_j\ge3\), by the finite
check of [RECORD_CONES §1](RECORD_CONES.md). A repeated
nonstandard cycle outside this interval is allowed in this
argument. Since \(V_j=A_j a/y_j\), in the other range
\(a\gg\exp((c_*-1/603)j)\).
Thus the part from \(1/a^2\) in (12), summed over a in this
range, has an exponentially small coefficient in j.

For the part from \(H(a)/a^2\) use the exact relation
\[
          \frac{F(a)}a
              =\frac{A_j}{V_j^2}\frac{V_j F(a)}{y_j}.
\]
Summing over a, the first factor is exponentially small in j
in the other range. For a fixed y the sum of \(V_j F(a)\)
over **all** a with \(T^j a=y\) equals \(F(y)\) by (5)
and iteration. Hence (5) controls the rest after summing over
y. The entire other range in (12) contributes \(O(n^{-1/2})\).
This also proves the asserted uniform bound for the unsigned
sum.

## 5. The centered parity is an exact difference

It now suffices to handle each fixed a and
\(j\le M\sqrt n\), sending M to infinity at the end.
Apart from the condition \(y_j\ge3\) all restrictions in §3
are automatic for these j once n is large. Indeed
\(y_j\le2^j a\), \(V_j\ge (3/4)^j\),
and \(q,t-q=n+O_M(\sqrt n)\).
The lower bound in (9) divided by aR is \(1/(Y V_j)=o(1)\)
uniformly. Thus the main term of (11) is
\[
      \frac{(1-c(a)) H(a)}{a\sqrt{\pi n}}
                e^{-r_j^2/n}+o_{a,M}(n^{-1/2}).                \tag{13}
\]
If a reaches 1, only finitely many j give \(y_j\ge3\), and
this part tends to zero even without signs.

For a failure, every j is allowed. In (2) the sign on the term
is \(2e(y_j)-1=2(r_{j+1}-r_j)\). Also
\[
                         r_j\ge c j-O_a(1)
\]
for some absolute \(c>0\), since
\(3^{h_j}2^{-j}=V_j y_j/a\gg e^{-j/603}/a\).
In particular
\[
     \frac{1}{\sqrt{\pi n}}\sum_{j\ge1}
             2(r_{j+1}-r_j)e^{-r_j^2/n}\longrightarrow1.        \tag{14}
\]
To see this, first sum to \(M\sqrt n\) and compare with
the integral of \(2e^{-v^2}/\sqrt\pi\) between the scaled
endpoints. The increments are \(\pm1/(2\sqrt n)\), so
the absolute accumulated comparison error is \(O_M(n^{-1/2})\).
The integrals telescope even when the sequence goes backwards.
Let n tend to infinity and then M to infinity. The initial
endpoint goes to zero and the far tails cost \(O_a(e^{-c'M^2})\).
This proves (14).

Since \(1-c(a)=1/(3a+1)\) for odd a, (13) and (14), with
the domination in §4, give (2). Under universal convergence
the argument for fixed a with the unsigned sum proves its
vanishing. In the other direction \(M_n(0)\) is at least
the signed sum, which proves (3).

## 6. Without division by the odd part

One can instead count every word whose endpoint trit residue
has a small positive representative. For each w let
\[
     y=[4^{-n}B_w]_{3^n},\quad
     x=(4^n y-B_w)/3^n,\quad U=x/(K y),
\]
taking the least nonnegative residue. For n positive, y is a
unit and the corresponding x is a positive integer by integral
reversal. Retain the words with \(3\le y\le Y\) and
\(U\ge1/Y\). Then
\[
   \boxed{\displaystyle
     \sum_{w\ \mathrm{retained}}(-1)^{y+1}\frac{1-U}{x}
                         \longrightarrow L.}                    \tag{15}
\]
Here \(Y<3^n\) for large n. At each such y the admissible
words correspond exactly to its integer sources at this clock
and grade. The proof of (15) is the same, with no progression
input. In (8) the weight per marked site after division by
x is \((1-c(a))/(K y V_j)\) so that the count on all of
(9) immediately gives (11). The very large a estimate is
unchanged. This version has the same unsigned vanishing
under universal convergence. Thus even the sum (15)
restricted to odd y, now nonnegative, gives a test as in (3).

The unknown estimate concerns words with a **simultaneously**
large real offset and small ordinary representative of its
full terminal trit class. Ignoring the real mark, or replacing
the full class by a bounded number of terminal trits, would
not establish (3).

## 7. Separating the two failure mechanisms

Split every sum in (2) by whether
\[
               \frac{k}{2^s K}\ge \exp(-n^{1/4})              \tag{16}
\]
or the reverse strict inequality holds. There are separate
limits:
\[
 \begin{split}
  M_n(0;\text{(16)})-\sum_{s\ge1}M_n(s;\text{(16)})
            &\longrightarrow
        \sum_{a\ \mathrm{odd,\ escaping}}\frac{H(a)}{a(3a+1)},\\
  M_n(0;\text{complement})-\sum_{s\ge1}M_n(s;\text{complement})
            &\longrightarrow
        \sum_{\substack{a\ \mathrm{odd,\ bounded}\\
                       a\text{ never reaches 1}}}\frac{H(a)}{a(3a+1)} .
 \end{split}                                                    \tag{17}
\]
Each part separately gives the same vanishing test as (3)
with \(M_n(0)\) restricted accordingly. Here escape means
the positive trajectory is unbounded, hence simple and tending
to infinity.

Indeed the extra threshold in (9) for the first part is
\(K y\exp(-n^{1/4})\), still within the range used in (10)
when at most aR. For an escaping a the product \(V_j\)
stays bounded below by an absolute positive constant on all j,
by [RECORD_CONES §1](RECORD_CONES.md). Thus (13) still applies,
and the unsigned complementary mass for a fixed such a
vanishes by the optional lower restriction in (7). For a fixed
a entering a cycle, \(V_j\ll_a e^{-c_a j}\) with \(c_a>0\)
because every positive cycle has an odd departure. Thus (16)
restricts any contributing j to \(O_a(1+n^{1/4})\), costing
\(o(1)\) after (12). The same tail domination proves (17)
and the unsigned assertions.

## Finite verification

[ReturnTrace.lean](ReturnTrace.lean) proves the integral word
equivalence, including the shifted denominator in (1), the
marking telescope and weight, and the discrete centered step
and telescope. [check_return_trace.py](check_return_trace.py)
checks all balanced words up to n equal to 9 against direct
integer paths, and checks the two marking identities with
rational arithmetic. The analytic bounds and limits are written
proofs.
