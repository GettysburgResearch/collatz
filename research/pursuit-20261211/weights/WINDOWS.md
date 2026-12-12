# How many translates can have an exceptional odd count?

**PROPOSED written theorems.** Use the shortcut map
\(T(x)=(3^e x+e)/2\), where \(e=x\bmod2\) is in \(\{0,1\}\).
Write \(S_j(x)=2Q_j(x)-j\) for its signed sum of j parities, with
no stopping. Work with signed integers in the estimates. The
convergence question concerns the positive integers only. Put
\[
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 D=2^{\mu m},\quad n=m+R,\quad H=R+\sqrt m,
\]
where m is a large integer and R is any nonnegative integer.

In the real interval \([C,C+D)\), choose a point uniformly and
round down to an integer x. Denote by \(P_C\) the law of
\(S_n(x)\), and by \(M(C)\) its mean. These are periodic in C
with period \(2^n\). Rounding the interval endpoints or giving
all its integers equal weight costs \(O(1/D)\) in variation
and \(O(n/D)\) in the mean. Let \(W_j\) be a sum of j independent
fair signs.

* **Concentration across intervals.** For each real 1-Lipschitz
  function f and \(a>0\), the fraction of integer centers C
  modulo \(2^n\) with
  \[
     \left|\int f\,dP_C-\mathbb E f(W_n)\right|>a
  \]
  is at most
  \[
                         2\exp(-c a^2/H).                           \tag{1}
  \]
  This uses an absolute positive c. For example if \(R=0\),
  outside a fraction \(O_\epsilon(\exp(-c_\epsilon\sqrt m))\),
  the distribution functions of \(S_n/\sqrt n\) in individual
  intervals are within \(\epsilon\) of the standard normal.
* **Many translates of any one exception.** Uniformly in real C,
  integers \(0\le q\le m/2\) and arbitrary integers b, write
  \(v=m/2-q,\ C'=C+2^n b/3^q\). For every fixed A,
  \[
    \|P_C-P_{C'}\|_1+
          \frac{|M(C)-M(C')|}{H}
      \ll_A \exp(-c v^2/m)+m^{-A}.                                 \tag{2}
  \]
  If \(M(C)\ge\epsilon H\) anywhere, then
  \(M(C')\ge\epsilon H/2\) at a fraction at least
  \[
                       c_\epsilon 2^{-R-K_\epsilon\sqrt m}           \tag{3}
  \]
  of all integer centers. The same holds with the sign reversed.
  Both upper and lower bounds allow arbitrary prescribed low
  binary digits through \(m-O_\epsilon(\sqrt m)\) places,
  with details in §4.
* **Where the positive integers enter.** At \(C=D\),
  uniformly for \(R\ge0\),
  \[
  \begin{array}{ll}
    \text{all positive starts reach 1} & M(D)=o(H),\\
    \text{at least one avoids 1} & \displaystyle
            \liminf_{m\to\infty}\inf_{R\ge0} M(D)/H>0 .
  \end{array}                                                       \tag{4}
  \]
  At \(C=-2D\) the positive lower bound always holds.
  Thus the exponential order in (1) at \(a\asymp H\) can be
  attained unconditionally. The exceptional bands in (3) forced
  by a positive counterexample would also be on this scale.

The input used throughout is the depth-one case of the proposed
[PR229 source comparison](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/symbolic/Symbolic63Transfer.md),
including its outside estimates. The second line of (4) further
uses positive lower density of the avoiding set in each high
octave, as supplied by
[PR229, component densities](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/pointwise/Pointwise63Critical.md).
The signed moment in (4) is closely related to
[PR229, lower tails](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/LOWER_TAIL.md).
We use the same synthetic walk. The translation estimates will
depend on its *width* even at positions extremely far from zero.

## 1. Transport of one interval

At an interval \([c,c+2^u)\), with u large, one step of
synthetic transport replaces it with equal probabilities by
\[
     [c/2,(c+2^u)/2),\qquad [3c/2,3(c+2^u)/2),
\]
recording respectively a minus or a plus. For any bounded test
of the total signed count and terminal state after t dates,
\(t\ge u/4\), the error in its expectation is
\(O_A(u^{-A})\) times its supremum. A test of the count
through \(t-1\) and the last parity separately works too if
\(t-1\ge u/4\).

Indeed the two actual images, up to rounding and a shift of
size at most one, fill the first interval and the class 2
modulo three of the second. Boundary errors are
\(O(2^{-u})\). Remove this trit condition by the specified-residue
comparison, running \(\lfloor u/8\rfloor\) further dates and
then continuing with the exact state and count. For a general
length use whole blocks of \(2^{\lfloor u/2\rfloor}\) integers
and discard the last incomplete block. For signed intervals one
can first translate a block by a sufficiently large positive
multiple of \(3\cdot2^t\). The original count and original terminal
state are then functions of the translated count and endpoint
by the affine formula.

For tests of counts or counts and the last parity alone, when
\(1\le t\le u/4+2\) we may instead compare the parent and
each synthetic child with complete parity periods. For those
periods the replacement is exact. The relative remainder is
\(O(2^{-u/2})\). Thus for these tests one-step transport
holds at every remaining horizon \(t\ge1\), recording the final
sign directly if \(t=1\).

Starting from \([C,C+D)\), put
\[
   B_j=(j+W_j)/2,\qquad
   u_j=\mu m-j+\gamma B_j=\mu(m-j)+(\gamma/2)W_j.
\]
At date j the synthetic left endpoint is \(3^{B_j}2^{-j}C\)
and the width is \(2^{u_j}\). At any stopping rule decided by
the synthetic signs and bounded by \(\min(n,2m)\), we can
run the actual remaining trajectory from a sample of this last
interval. If all continuing widths have \(u_j>L=m^{1/8}\),
the error on any test of norm at most one is \(O_A(m^{-A})\).
This follows by iteration and increasing the exponent. The
same reasoning works over any smaller number of dates.

## 2. The martingale in the center

For \(0\le i<n\) and any function h of norm at most one, set
\[
  A_i(C,h)=\mathbb E_{[C,C+D)}
       h(S_i(x))\big(2(T^ix\bmod2)-1\big).
\]
Uniformly for all C and h,
\[
  |A_i(C,h)|\ll_A
       \exp(-c (m-i)_+^2/m)+m^{-A}.                               \tag{5}
\]
For \(i\le m\), run the synthetic walk through date i, stopping
earlier if \(u_j\le L\). If \(u_j\) stays above L, the last
unexamined parity has mean \(O(2^{-L})\) on the resulting
interval and h is fixed. For \(m-i\ge 2L/\mu\), reaching the
width cutoff requires \(\max_{j\le m}|W_j|\gg m-i\).
The maximal exponential bound for fair signs proves (5).
For the other i the trivial bound suffices.

Fix the fractional part of C and take its integer part uniformly
modulo \(2^n\). Reveal the binary digits of the integer part
starting at the low end. Put
\[
 f_i(s)=\mathbb E f(s+W_{n-i}),\qquad
 Z_i(C)=\mathbb E_{[C,C+D)} f_i(S_i(x)).
\]
Then \(Z_i\) is determined by the first i digits and
\[
 Z_{i+1}-Z_i=A_i(C,h_i),\qquad
      h_i(s)=\tfrac12(f_{i+1}(s+1)-f_{i+1}(s-1)).
\]
The norm of \(h_i\) is at most one. Adding \(2^i\) to C
preserves the first i parities of every input and flips the next,
since the corresponding endpoint changes by the odd integer
\(3^{Q_i}\). Hence the increments are fair signs times predictable
magnitudes. The sum of their squared bounds from (5) is
\(O(R+\sqrt m)\), taking the trivial bound for \(i\ge m\).
The exponential martingale estimate now gives (1), since
\(Z_0=\mathbb E f(W_n)\). This also proves the uniform
deterministic estimate
\[
           \sup_C |M(C)|\ll H                                      \tag{6}
\]
by summing the absolute bounds for the identity function.

For the distribution function assertion one can use a quantitative
version. For \(C_0/\sqrt n\le \epsilon\le1\), the exceptional
fraction for Kolmogorov distance exceeding \(\epsilon\) from
the fair sign sum is
\[
                O\big(\epsilon^{-1}
                       \exp(-c\epsilon^4 n/H)\big).                  \tag{7}
\]
Indeed every binomial atom is \(O(n^{-1/2})\). Choose
\(O(1/\epsilon)\) consecutive quantile intervals each of mass
at most \(\epsilon/4\) including the tails, with \(C_0\)
large enough. At each finite cut sandwich the indicator by two
ramps of width \(c_0\epsilon\sqrt n\), with \(c_0\) small
enough that the change in reference expectation is at most
\(\epsilon/4\). Scale each ramp to Lipschitz constant one
and use (1), then use monotonicity between cuts. This proves (7).
In particular it gives a normal limit in most translated intervals
whenever \(R=o(m)\).

## 3. A translation which becomes a period

Use the same synthetic walk for both C and \(C'\) of (2).
Stop at the first of
\[
       B_j=q,\quad u_j\le L,\quad j=m .
\]
At the first event the translated endpoints differ by
\(2^{n-j}b\), a full parity period of the remaining trajectory.
This gives identical count laws, with the same earlier signed sum.
If instead the width cutoff is reached with \(B_j<q\), then
\[
              m-j=u_j+\gamma(m/2-B_j)\ge L-1+\gamma v.
\]
Since \(u_j\le L\), this implies
\(\max_{i\le m}|W_i|\gg v\) for \(v\ge C_1 L\).
At \(j=m\) with \(B_m<q\) the same follows from
\(W_m<-2v\). Consequently the probability of these failures
is \(O(\exp(-cv^2/m))\), also for the remaining small v.

On a failure the number of dates remaining is at most
\(R+C(L+\max_{i\le m}|W_i|)\). Thus its expectation restricted
to failures is \(O(H\exp(-c'v^2/m))\) by the second moment
maximal bound and Cauchy–Schwarz. The earlier count cancels
in comparing the means. The transfer error from §1 can be
multiplied by n here since \(n/H\le1+\sqrt m\).
This proves (2). The same proof bounds the difference of
expectations of every 1-Lipschitz f in place of the mean,
subtracting \(f(0)\) before transport.

## 4. Counting exceptional centers in every binary class

For the mean, fixing any j low bits with
\(j\le m-K\sqrt m\) changes the starting point of the
martingale from zero by at most
\[
               O(\sqrt m\exp(-cK^2))+o(1)
\]
by summing (5). For fixed \(\epsilon>0\) and K large enough
the conditional upper bound for \(|M|\ge\epsilon H\)
therefore remains \(2\exp(-c\epsilon^2 H)\), decreasing c.

For the lower bound choose \(q=\lfloor m/2-K'\sqrt m\rfloor\)
with \(K'\) large in terms of \(\epsilon\). Every one of
the \(3^q\) translates in (2) has mean at least
\(3\epsilon H/4\) if the original one has mean at least
\(\epsilon H\). Each translate also has a full interval of
centers of length \(\delta D\) keeping mean at least
\(\epsilon H/2\), for a fixed small \(\delta=\delta(\epsilon)>0\).
Here is the required local bound. Uniformly in the initial position,
\[
                  \mathbb E_{[C,C+D)}|S_n(x)|\ll H.                 \tag{8}
\]
This follows by adding the deterministic increment estimates (5)
for \(f(s)=|s|\) to \(\mathbb E|W_n|\le\sqrt n\ll H\).
For a displacement at most \(\delta D\) compare the two end
pieces, majorizing each by an interval of length
\(2^{\mu m'}\) between \(\delta D\) and \(2\delta D\).
For fixed \(\delta\) and sufficiently large m the new
\(H'=n-m'+\sqrt{m'}\) is at most \(2H\). Thus (8)
bounds the change in the mean by \(O(\delta H)\)
with an absolute constant.

These bands are disjoint modulo \(2^n\) since their spacing
is \(2^n/3^q\ge D\). Their starting positions reduced modulo
\(2^j\) form a uniform real grid with spacing \(2^j/3^q\),
because \(2^{n-j}\) permutes residues modulo \(3^q\).
For each fixed integer residue modulo \(2^j\), the number
of its lifts in the bands differs from \(\delta D3^q/2^j\)
by at most one. Indeed counting those lifts counts points of
a translated grid of that spacing in a single real interval
of length \(\delta D\). This main term exceeds two for every
\(j\le m-K\sqrt m\), with fixed \(K>\gamma K'\)
and large m. Dividing by \(2^{n-j}\) proves (3), including
the assertion on prescribed bits after increasing K as needed.

## 5. The two sides of zero

For this section the interval is either \([D,2D)\) or
\([-2D,-D)\). Its synthetic descendants always have the
same form. Stop at the first width \(u_j\le B\) or at
\(k=\min(n,2m)\), where B is a fixed sufficiently large
constant. Call the resulting date \(\sigma\) and let Y
be the rounded sample at that date. In first moments,
\[
 M(C)=\mathbb E S_{n-\sigma}(Y)+O_A(H B^{-A}).                    \tag{9}
\]
The earlier synthetic sum has mean zero by bounded stopping.
For the error, each continuing one-step comparison costs
\(O_P((n-j)u_j^{-P})\), since one may subtract the known
earlier sum before making it. Use
\[
 n-j\le R+C\big(u_j+\max_{i\le 2m}|W_i|\big).
\]
For each unit strip the number of visits before k has bounded
second moment uniformly in the strip. After the first visit,
a further visit after l steps requires a displacement of at
least \(-1\) by the walk in u of strictly negative drift.
The exponential tail in l bounds the second moment of the
last such lag, hence of the visit count. Apply Cauchy–Schwarz
using also \(\mathbb E\max_{i\le 2m}|W_i|^2\le8m\), and sum
over the strips above B with \(P>A+3\). This proves (9).

Let E mean that the width cutoff was reached. If the date
cutoff comes first there is either no remaining time or,
when \(n>2m\), a probability \(O(e^{-cm})\) for the event
by the sign bound at \(2m\). Its contribution is \(o(H)\).
Moreover with B fixed,
\[
       \mathbb E[(n-\sigma){\bf1}_E]\gg H                         \tag{10}
\]
with absolute constant for all large m. Indeed at
\(j=\lfloor m-\sqrt m\rfloor\), the unrestricted walk
has \(u_j\le B\) with probability bounded below by the
fair-sign central limit theorem.

On E we have \(|Y|\) between \(2^{B-1}-1\) and \(2^{B+1}+1\).
For negative Y no trajectory leaves the negative integers and
\[
        S_t(Y)\ge(2/\gamma-1)t-(2/\gamma)\log_2|Y|
\]
by \(1\le |T^tY|\le 3^{Q_t(Y)}2^{-t}|Y|\).
Equations (9)–(10), first taking m large and then B large,
give the claimed unconditional lower bound at \(-2D\).

For positive Y we have \(S_t(Y)\ge-O(B)\) for every t and
\(S_t(Y)\ge t/7-O(B)\) if Y avoids 1. Indeed until reaching
the pair every odd state is at least three and an odd step
multiplies by at most \((10/3)/2\). Hence
\(1\le Y(10/3)^{Q_t}2^{-t}\) on that segment and
\((10/3)^4<2^7\). On entering the pair, each further sign
sum is bounded by one. If any start avoids 1, the positive
density input gives a fixed lower bound for the probability
that Y avoids 1, uniformly on E for all sufficiently large B.
The lower bound (4) follows by (9)–(10). If every start
reaches 1, all sign sums on this finite set of possible Y
are bounded in absolute value by a constant depending on B.
Divide (9) by H, take m to infinity and then B to infinity
to finish (4).

**Open point.** At \(R=0\), (1) and (3) allow a positive
exceptional band at the prescribed place \(C=D\). They also
explain why discarding even a stretched exponentially small
fraction of translates can lose the decisive information.
The estimate \(\liminf_m M(D)/\sqrt m\le0\) at \(R=0\)
would suffice and is not obtained here. All analytic and
asymptotic claims in this file are written arguments.
