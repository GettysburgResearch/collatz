# A bounded eigenfunction and its sharp lower envelope on the positive integers

**Proposed written results.** We use the forward boundary measure
of [BOUNDARY](../avoidance/BOUNDARY.md), the geometry and spacing of
[BRIDGE_TRACE](../riemann/BRIDGE_TRACE.md), and
[TERNARY_TRACE](../riemann/TERNARY_TRACE.md) with its stated inputs.
The equality in (4) below is an ordinary integer result. It still
leaves the value on the right undetermined.

## 1. Statements

Use natural logarithms and put
\[
 a=\log2,\quad b=\log3,\quad \alpha=a/b,\quad p=1-\alpha,\quad
 z_*=\alpha/p,\quad \theta=b^{-1}\log z_*,\quad
 \rho=2^{H_2(\alpha)-1}.
\]
Here \(H_2\) is entropy in bits. For bit i let
\(F_i(y)=(3^i y+i)/2\), acting on the real or ternary coordinate
as appropriate. For a **physical-order** word v write
\[
 F_v(y)=C_v y+\beta_v=C_v(y+V_v),\qquad
 C_v=3^{Q(v)}2^{-|v|}.
\]
The oldest letter is applied first, so \(F_{vw}=F_w\circ F_v\).
For the infinite word e write \(e|t\) for its first t letters,
\(Q_t,C_t,V_t\) for those word values, and \(s_t=\log C_t\).
Let P denote independent sampling with probability \(\alpha\)
of one. The walk \(s_t\) is centered. Denote by \(\ell\) the
expected depth of its first strict record below zero. Thus
\(0<\ell\le a\). Write \(\mu_+\) for the sigma-finite forward
measure of BOUNDARY §1, which uses heights \(s_t/b\).

For trits \(z\in\mathbb Z_3\) let
\[
 D(z)=\sup_{v:\ z\in F_v\mathbb Z_3} C_v,\qquad
 A(e,z)=\sup_{t\ge0} C_t^{-1} D(F_{e|t}z).
\]
Empty words are allowed. For each \(\gamma>0\) the function
\[
                    g_\gamma(z)=\int A(e,z)^{-\gamma}
                                      \,d\mu_+(e)                \tag{1}
\]
is bounded, nonnegative and upper semicontinuous, and
\[
 g_\gamma(z)= p\,2^{-\gamma}g_\gamma(F_0 z)
               +\alpha(3/2)^\gamma g_\gamma(F_1 z).
\]
In particular with \(g=g_{1-\theta}\) one has
\[
                  \boxed{\displaystyle
          \tfrac14 g(F_0 z)+\tfrac34 g(F_1 z)=\rho\, g(z).}        \tag{2}
\]
This gives a positive eigenfunction on the ordinary positive
support, in the following strong sense. There is a constant
\(c_\gamma>0\) such that for **every** positive integer y,
\[
 c_\gamma\, y^{-\gamma}\log(2y)
     \le g_\gamma(y)
     \ll_\gamma D(y)^{-\gamma}(1+\log D(y)).                     \tag{3}
\]
Moreover \(g_\gamma=0\) at every negative periodic point, and the
Haar integral of \(g_\gamma\) is positive.

On the positive integers use the shortcut \(T x=F_{x\bmod2}(x)\)
and the survival product \(U(x)\) of \(3v/(3v+1)\) at all the
successive odd departures v. Put
\[
           m=\sup_{x\ge1}\frac{U(x)}x
             =\limsup_{y\to\infty,\ y\in\mathbb N} D(y)/y .
\]
The equality is part of the result. The sharp envelope is
\[
         \boxed{\displaystyle
        \liminf_{\substack{y\to\infty\\y\in\mathbb N}}
             \frac{y^\gamma g_\gamma(y)}{\log y}
                          =\frac{m^{-\gamma}}{\ell}.}             \tag{4}
\]
Use infinity when \(m=0\). In particular the quotient tends to
infinity if and only if there is no escaping trajectory. In the
other case the supremum defining m is attained. For every
sequence with \(D(y)/y\to m>0\), the quotient converges to the
finite value in (4). This handles escape alone; the infinite
case can include unknown additional cycles.

A pointwise obstruction will also appear. For \(\mu_+\)-almost
every e, **simultaneously for all integers z**, the condition
\(A(e,z)=\infty\) is equivalent to the existence of a negative
periodic integer x, a date t and a word f of length t such that
\[
                          F_f(x)=F_{e|t}(z).                      \tag{5}
\]
These are affine evaluations, not prescribed arithmetic parities.
In §6 we exhibit a single positive-measure family of words on
which, for all positive integers z at once, every equal-date
competitor in (5) with ordinary x has **positive** x.

## 2. The boundary mass

Write \(B_u=\{\inf_{t\ge0}s_t>-u\}\) for \(u>0\).
For a finite word w,
\[
 \mu_+([w]\cap B_u)
     =1_{\{\min_{t\le |w|}s_t(w)>-u\}} P(w)\,M(u+\log C_w),
 \qquad
 M(u)=\mu_+(B_u)=u/\ell+O(1).                                     \tag{6}
\]
The cylinder identity is BOUNDARY (1) after rescaling heights.
For the last equality, the descending renewal mass equals the
sum over strict record dates including zero of probabilities
that the depth lies below u. The successive increases of depth
are iid, strictly positive, bounded by a and of mean \(\ell\).
The next such date is finite almost surely by
[BALLOT §1](../path/BALLOT.md), and independence follows from
the independent future at the first strict passage. The number
of increases needed to reach depth u has expectation \(M(u)\).
It is integrable by the binomial lower tail applied to increments
exceeding a sufficiently small positive constant. Its final depth
lies between u and \(u+a\). Summing the expected increments, with
the event of needing each increment determined beforehand, proves
(6). The mass is supported on finite depths.

The inequality \(A\ge\max(D(z),\exp(-\inf s_t))\) implies the
upper estimate in (3) and boundedness, using (6) through depth
\(\log D(z)\) and then unit shells of bounded mass. More precisely
for finite D tending to infinity the upper bound is
\[
             D^{-\gamma} \left(\frac{\log D}{\ell}
                                       +O_\gamma(1)\right).      \tag{7}
\]
When \(D=\infty\) the integral vanishes. All inverse legality
sets are clopen. Thus \(A^{-\gamma}\) is upper semicontinuous
in z for fixed e, dominated by the integrable
\(\exp(\gamma\inf s_t)\). This proves upper semicontinuity of
the integral. The prefix identities [CORNERS (1)–(2)](CORNERS.md)
give the displayed equation for \(g_\gamma\), by splitting the
integral at the first letter. For \(\gamma=1-\theta\), the ratio
of the two coefficients is 3 and their sum is
\(4p\,2^{\theta-1}=1/\rho\), proving (2).

## 3. A sharp exponential scale for the finite trit ratio

Let \(\rho_j(v)\) here denote the stationary trit cylinder
density of TERNARY_TRACE at depth j, including \(\rho_0=1\).
It is distinct from the scalar \(\rho\) in (2).
Put \(y_t=F_{e|t}(z)\). The quantity
\[
 K(e)=\sup_{t\ge0}\rho_{Q_t}(y_t)/C_t
\]
is independent of the trit z, since the word already fixes
\(y_t\bmod3^{Q_t}\). The ratios increase weakly with t:
the contribution of the observed last bit to the next density
is its multiplier times the preceding density, with inequality
also at depth zero.

We claim that for every fixed \(\epsilon>0\) and \(u\ge1\),
\[
 \mu_+\big(B_u\cap\{K(e)>e^{(1+\epsilon)u}\}\big)
                              \ll_\epsilon e^{-c_\epsilon u}.   \tag{8}
\]
The method of the first violation and the deterministic
summation rule are from BRIDGE_TRACE §§2–4. The present estimate
uses a variable lower barrier on the infinite measure. We give
the details of the normalization and exponent.

First, for any fixed \(k>2,\delta>0\), except on a set of
\(B_u\)-mass \(O_{k,\delta}(e^{-cu})\),
\[
                  s_i\ge k\log(1+i)-(1+\delta)u
                                      \quad(i\ge0).             \tag{9}
\]
Indeed a violation requires \(1+i>e^{\delta u/k}\).
For each attainable height s at date i, (6) and the killed
kernel in BALLOT (3) bound the mass by
\(C(1+u)(1+u+s)^2(1+i)^{-3/2}\) on \(s>-u\).
Sum through \(k\log(1+i)\) on the lattice of spacing b
and then over the indicated i. On (9) we have
\(\sum_i C_i^{-1}\ll_k e^{(1+\delta)u}\); in particular so is
\(V_t=\frac13\sum_{i<t} e_{i+1} C_i^{-1}\).

Fix terminal date t and \(r=Q_t\). At \(y_t\) use the inverse
words in **gap** letters of BRIDGE_TRACE: in physical bit order
each nonempty word starts with 1. For d gaps, \(1\le d\le r\),
write i for the date just before the last d ones start in the
actual word. The actual suffix w starts with 1 and has length
\(t-i\). For \(d=0\) set \(i=t\). Take the absolute J large
enough for the deterministic rule BRIDGE_TRACE (5)–(6).
Test every legal d-gap alternative v against
\[
                C_v\le C_t e^{(1+2\delta)u}(1+i)^{-J}.           \tag{10}
\]
If all tests pass, the deterministic rule gives
\(\rho_r(y_t)\ll C_t e^{(1+2\delta)u}\), since \(i\ge r-d\).
The scale on the right without the power is at least one by
the barrier. The empty test passes on (9), with \(k>J\).

Suppose there is a violation at the smallest d. Put
\(h=t-i-|v|\). Since \(C_v=2^h C_t/C_i\), we have
\[
     ah>\delta u+(k-J)\log(1+i),\qquad
              V_w\ll 2^h(1+i)^J .                               \tag{11}
\]
For the second bound reset the reciprocal sum in (9) at i and
use \(C_i=2^h C_t/C_v\). All proper reverse prefixes of v have
gain at most \(C_t e^{(1+2\delta)u}\): the gap prefixes pass by
minimality and partial zero strings only decrease the gain.
Consequently the forward partial log gains of v are at least
\(-J\log(1+i)\). Its full log gain satisfies
\[
                    s_t<\log C_v+J\log(1+i).
\]

For fixed i,h and alternative v, the observed suffixes w have
the same count d, length and trit cylinder. Thus the spacing
of their \(V_w\)'s by at least one bounds their number by
\(O(2^h(1+i)^J)\) using (11). Each has P probability
\(p^h P(v)\), and the sum of probabilities of the omitted
initial words before i is at most one. The remaining cylinder
factor (6) costs at most
\[
                  C(1+u+J\log(1+i)+\log C_v).
\]
On alternatives with the stated forward floor the sum of this
factor against P over the fixed length \(t-i-h\) is
\(O(1+u+J\log(1+i))\). Indeed stop the centered log-gain walk
on first crossing below that floor or at the given length.
The lower overshoot is bounded by a, giving the assertion by
taking expectations. The alternative word itself specifies d,
so there is no additional sum over grades.

The total bound from these tests is at most a constant times
\[
 \sum_{i\ge0}(1+i)^J(1+u+J\log(1+i))
   \sum_{ah>\delta u+(k-J)\log(1+i)} (2p)^h .
\]
Take k large enough in terms of J, since \(2p<1\).
This is \(O_\delta(e^{-cu})\), independently of t.
Let t tend to infinity by monotonicity of the ratios. Choosing
\(2\delta<\epsilon\), and absorbing the fixed comparison constant
for large u, proves (8). In particular \(K<\infty\) almost
everywhere by exhaustion, using (8) with growing u on each
fixed smaller barrier.

## 4. Competitors at or before the matched date

At date t, call an inverse at \(y_t\) short when its bit length
is at most t. Let
\[
     A_{\rm sh}(e,z)=\sup_{t\ge0}
                  \sup_{\substack{v\ {\rm legal\ at}\ y_t\\|v|\le t}}
                               C_v/C_t .
\]
The inner suprema increase weakly with t by appending the next
actual bit. Define the analogous \(B_{\rm sh}(e,z)\) by replacing
\(C_v\) with \(\beta_v\).

Here is a useful deterministic comparison. For **every** legal
word v with at most \(Q_t\) ones, regardless of its bit length,
\[
                    C_v+\beta_v\ll K(e) C_t .                    \tag{12}
\]
Indeed the sum of gains of reverse prefixes of v is bounded by
a constant times \(\sum_{d\le Q_t}G_d(y_t)\), using the \(G_d\)
of TERNARY_TRACE §2. To see this, group those prefixes by
their last minimum of the score \(22j-35Q_j\) read in reverse.
After the cut the remaining reverse prefixes are strict, so
their gains relative to the cut are bounded by \(e^{-c j}\)
at relative bit length j. Each cut is legal and contributes
to one of the \(G_d\). This gives the bound for the sum and
thus for the intercept, since each appended reverse bit adds
at most half the preceding gain. Apply (2) of TERNARY_TRACE,
as \(y_t\) is a unit when \(Q_t>0\). At zero count the estimate
is immediate.

If a short word has more than \(r=Q_t\) ones, stop reversing it
at the r-th one, using the empty cut if \(r=0\). Write the cut
length as \(t-i\). Then \(2^i\ll K(e)\) by (12), since the
cut gain is \(2^i C_t\). The remaining at most i letters cost
at most \((3/2)^i\) in gain and at most \((3/2)^i-1\) in
intercept. In particular for all trits simultaneously,
\[
  A_{\rm sh}+ B_{\rm sh}\ll K^{\log_2 3}.
\]
There is also the more useful estimate
\[
         B_{\rm sh}\ll K+(1+\log K)A_{\rm sh},                    \tag{13}
\]
since each reverse bit after the cut adds at most
\(A_{\rm sh}C_t/2\) to the intercept. Moreover \(V_t\ll K\)
for all t by (12) on the actual word.

To obtain the sharp constant in (4), the exponent \(\log_2 3\)
in the crude bound would be too large. For each fixed
\(\epsilon>0\), uniformly in z and \(u\ge1\), we claim
\[
 \mu_+\big(B_u\cap\{A_{\rm sh}(e,z)+B_{\rm sh}(e,z)>
                       e^{(1+\epsilon)u}\}\big)
                         \ll_\epsilon e^{-c_\epsilon u}.         \tag{14}
\]
The exceptional set is allowed to depend on z.

It suffices by (8) and (13) to estimate \(A_{\rm sh}\) alone
at threshold \(R=e^{(1+\delta)u}\) for any fixed
\(0<\delta<\epsilon\). Outside an exceptional set of the
permitted mass, (8) and (12) exclude violations by words with
at most \(Q_t\) ones, and \(V_t\le e^{(1+\delta/2)u}\) for
all t, for sufficiently large u.

At a fixed t suppose the threshold is exceeded. We have
\(R C_t>1\). Stop a witnessing reverse word on the first
crossing of \(R C_t\), and write f for this stopped word in
physical order. Then
\[
         R'=C_f/C_t=3^q2^h\in(R,3R/2],\quad
               q=Q(f)-Q_t>0,\quad h=t-|f|\ge0 .
\]
Every nonempty forward partial gain of f is greater than one,
since the complementary proper reverse prefix had gain at most
\(R C_t\). For fixed \(q,h,f\), legality implies
\[
                V_t=R' V_f-z+3^q m,\qquad m\in\mathbb Z_3 .
\]
Here \(m=2^h F_f^{-1}(y_t)\). For two possible driver words
their \(V_t\)'s differ by an element of \(3^q\mathbb Z_3\)
and also belong to \(\mathbb Z[1/3]\). Thus the difference is
an **ordinary integer multiple of** \(3^q\), even for arbitrary
trit z. Distinct words at this fixed grade and length have distinct
V values by the parity dictionary. The number of drivers is
therefore at most
\[
                  1+ e^{(1+\delta/2)u}/3^q .
\]
Each has P probability \(z_*^{-q} p^h P(f)\). The cylinder
weight in (6) is \(O(1+u+\log C_f)\), because \(s_t<\log C_f\).
Summing this weight against P over the surviving alternatives
of length \(t-h\) costs \(O(1+u)\), by the same stopped-walk
bound as in §3, now with floor zero.

The resulting bound is a constant times
\[
  (1+u)\sum_{\substack{q>0,\ h\ge0\\bq+ah>(1+\delta)u}}
         z_*^{-q}p^h\big(1+e^{(1+\delta/2)u}/3^q\big).
\]
The terms from 1 give an exponential tail. In the others use
\(e^{(1+\delta/2)u}/3^q<e^{-\delta u/2}2^h\) and \(2p<1\).
This proves the desired estimate uniformly in t. Let t tend
to infinity by monotonicity, proving (14). The spacing by the
*excess* trit precision here is necessary for this argument at
the exponent \(1+\epsilon\).

## 5. Why the sign of an aligned preimage matters

Suppose \(K(e)<\infty\), and take any ordinary integer z. For
every legal f of length t at \(y_t\), its preimage x is an
integer. Indeed \(2^t y_t\) is integral and
\[
             x=(2^t y_t-C_f\,2^t V_f)/3^{Q(f)} .
\]
The numerator is integral and legality gives the trit divisibility.
Any longer reverse competitor at t can be analyzed by first
reversing exactly these t bits. Its remaining inverse starts
at this ordinary x, and can have any multiplier from the
ordinary row of x.

At \(x=0\) only halving steps can be inverted, so \(D(0)=1\).
At \(x>0\) any legal inverse has an ordinary source at least 1,
whence \(D(x)\le x\). At \(x<0\) all inverse sources are
negative. If x is nonperiodic, the signed simple-path estimate
[TERNARY_TRACE (14)](../riemann/TERNARY_TRACE.md) with denominator
one gives \(D(x)\ll |x|\). If x is periodic, a complete lap
has gain strictly greater than one from the positive affine
intercept and negative fixed point, hence \(D(x)=\infty\).
This proves the vanishing claim at negative periodic points.
For every nonzero integer x from the displayed equation,
\[
                   (C_f/C_t)|x|\le |z|+V_t+B_{\rm sh}.
\]
Thus (12)–(13) prove (5) in both directions. The exceptional
set where K is infinite is independent of z.

We also have positive Haar integral in (1). For instance the
positive phase mass in PHASE §5 gives a positive product-measure
set of forward words and trits with finite A. The same set works
for all \(\gamma>0\); use Tonelli's theorem. The integer
positivity proved next needs a separate argument because
individual trits have Haar mass zero.

## 6. Positivity even at the smallest positive inputs

We construct words e of positive \(\mu_+\)-mass with a uniform
bound
\[
                    A(e,z)\le z+C\qquad
                            (z\in\mathbb Z,\ z\ge1).              \tag{15}
\]
It suffices for (3) at bounded inputs. In particular this proof
does not assume that any specified input escapes.

First choose a positive finite mass family of words u starting
in zero and with the two properties
\[
 K(u)\le K_0,\qquad
       \frac{F_{u|s}(-1)+1}{C_{u|s}}<2
                       \quad\text{for every }s\ge0 .             \tag{16}
\]
Indeed, whenever \(C_i\) are the gains of a word v, one has
\[
    \frac{F_v(y)+1}{C_v}=y+1+
           \sum_{\substack{0\le i<|v|\\ v_{i+1}=0}}
                                      \frac1{2C_{i+1}} .          \tag{17}
\]
On a positive finite mass set of tails \(\sum_i C_i^{-1}\)
is bounded, by (9) and exhaustion. Prepend a zero and then
sufficiently many ones to such tails. The first zero contributes
one to the sum in (17), and the remaining contribution can be
made less than one. By CORNERS (1) this still gives positive
finite mass. Take \(K_0\) sufficiently large using (8).

Now let \(e=1^m u\) with m a large fixed integer. These words
have positive mass and uniformly bounded K for fixed m. For the
last assertion use
\(\rho_{r+m}(v)\le3^m\rho_r(v)\) by cylinder inclusion and
\(C_{1^m}=(3/2)^m\), treating the first m dates directly.
For such e we claim that every aligned ordinary preimage is
positive, simultaneously in all \(z\ge1\) and dates, for all
sufficiently large m. At dates at most m this follows because
the all-one word maximizes the final height from zero among all
words of the same length, and every slope is positive.

At date \(m+s\) write
\[
         Z=F_1^m(z)=(3/2)^m(z+1)-1,\qquad r=Q(u|s).
\]
Suppose f of length \(m+s\) has \(F_f(x)=F_{u|s}(Z)\)
with an ordinary \(x\le0\). If f has at most r ones, (12)
applied to u with starting trit Z bounds its intercept divided
by \(C_{u|s}\) by \(O(K_0)\), impossible for large m.
Otherwise cut f from the end when r ones have been read,
taking the empty cut for \(r=0\). Write f as \(w v\), with
v this terminal piece of length \(s-i\) and w of length \(m+i\).
Then
\[
 \begin{split}
   &2^i=C_v/C_{u|s}\ll K_0,\qquad
     c= V_{u|s}-2^i V_v,\qquad |c|\ll K_0,\\
   &W=F_w(x)=2^{-i}(Z+c),\qquad
                  F_v(2^{-i}(y+c))=F_{u|s}(y).                  \tag{18}
 \end{split}
\]
These bounds again use (12), including the bound on
\(\beta_v/C_{u|s}\). If d is the number of zeros of w,
\[
                  W+1\le(3/2)^{m+i-d},                          \tag{19}
\]
by increasing x to zero and deleting all halvings from this
nonnegative comparison path. Equations (18)–(19) force \(i>0\)
for large m. Indeed for \(i\le0\), \(2^{-i}(Z+c)\) already
exceeds \((3/2)^m\) for large m, uniformly in \(z\ge1\).
Thus i is positive and bounded, and (18)–(19) then imply
that d is bounded. Because \(i>0\), c is an even integer:
it lies in \(\mathbb Z[1/3]\), belongs to \(\mathbb Z_3\)
by (18), and is even in \(\mathbb Z_2\) by its formula since
\(u|s\) starts with zero.

If these exceptions occur for arbitrarily large m, pass to a
sequence with i and c fixed. The trit limit of W is
\(a_*=(c-1)/2^i\), since \(Z\to-1\) in the trits uniformly
over all ordinary z. This limit is the image of \(-1\) under
some finite bit word. To see this, pass to a subsequence on
which the first j letters read from the end of w stabilize for
every fixed j. The resulting infinite sequence has boundedly
many zeros, hence is eventually all ones. Each one determines
one more trit of precision regardless of the earlier input,
and the all-one tail has trit value \(-1\).
Since c is even and \(i>0\), \(a_*\ne-1\). Any finite image
of \(-1\) different from \(-1\) has real value at least
\(-1/2\), since the first zero maps it to \(-1/2\) and the
half-line above that value is invariant. Here we use equality
of these rational numbers in the trits to identify them as
ordinary rationals.

Now (16)–(18), with \(y=-1\), give
\[
                      2^i(a_*+1)<2 .
\]
Thus \(i=1\), \(a_*=-1/2\) and \(c=0\), by the half-integer
lattice. The stabilized reversed word has a zero, so \(d\ge1\)
eventually. But then (18) gives
\(W+1=(3/2)^m(z+1)/2+1/2>(3/2)^m\), contradicting (19).
This contradiction proves uniform positivity of every aligned
source.

For fixed m on this family, short relative gains are uniformly
bounded by §4. Every longer inverse at t must pass through a
positive ordinary x at the matched date, so it has relative gain
at most \(z+V_t\) by positivity of all subsequent inverses.
This proves (15).

## 7. The exact lower envelope

At a positive integer y, inversion in the trits is the actual
shortcut predecessor relation. By multiplying the affine
corrections on each path,
\[
                D(y)/y=\sup_{x,t:\ T^t x=y} U_t(x)/x,
\]
where \(U_t(x)\) is the first t factors by shortcut date,
inserting 1 on even departures. Thus the limsup of \(D(y)/y\)
is at least each \(U(x)/x\), by following the trajectory when
this number is positive. Indeed every bounded trajectory has
zero product, whereas every escaping trajectory has a positive
product by the simple-path reciprocal estimate in RECORD_CONES §1.
Conversely if the limsup is positive, choose nearly realizing
words on a sequence of y tending to infinity. The x are bounded
since \(U_t\le1\). Take a subsequence with x fixed; then the
dates tend to infinity, so the limsup is \(U(x)/x\).
This proves the assertion defining m and its attainment when
positive.

Fix \(0<\eta<1\), and take \(u=(1-\eta)\log y\). Choose
\(\epsilon>0\) so \((1+\epsilon)(1-\eta)<1\).
By (6) and (14), outside a set of mass tending to zero in
\(B_u\), all short gains and intercepts divided by \(C_t\)
are \(O(y^{1-\eta'})\), where \(\eta'>0\) is fixed.
The actual word is among these tests, so this bounds \(V_t\)
as well. At every aligned ordinary preimage x we then have
\[
              x=\frac{y+V_t-\beta_f/C_t}{C_f/C_t}
                         \gg y^{\eta'} .
\]
All longer inverse words pass through such an x. Their relative
gains are at most
\[
             (y+V_t)\,\sup_{x\gg y^{\eta'}}D(x)/x
                            \le (m+o(1))y .
\]
Together with the short-word estimate, this gives
\(A(e,y)\le(m+o(1))y\) there, with the error uniform on the
indicated set. Its mass is \((1-\eta)\log y/\ell+O(1)\).
Inserting into (1) and letting \(\eta\) decrease to zero gives
the lower bound of (4), including divergence to infinity for
\(m=0\). Since \(m\le1\), this also gives the large-input lower
bound of (3).

If \(m>0\), take any sequence \(D(y)/y\to m\) at infinity.
Equation (7) gives the matching upper bound on that sequence,
proving (4) and the asserted convergence. Neither (2) nor the
Haar positivity rules out pointwise decay on a subsequence at
the finite-envelope rate. Excluding that possibility would still
be required to prove absence of escape this way.

## 8. Formalized portion

[Envelope.lean](Envelope.lean), importing [Ladder.lean](Ladder.lean),
formalizes the integer argument in the first paragraph of §7.
Here D in Lean is defined by actual natural-number predecessors.
The quantity called `rate x t` is the finite product ratio
\(C_t/(T^t x)\), and `survival x` is its infimum over t.
The proof checks convergence of these ratios for each positive
input, positivity of the limit exactly on injective trajectories,
attainment in every positive row, attainment of a positive
global supremum, the exact limsup of the normalized row maxima,
and convergence to zero exactly when all trajectories repeat.
No boundary-measure argument or trit dictionary is used in
this Lean portion.
