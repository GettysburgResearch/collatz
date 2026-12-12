# First upward passages isolate the escape mass without a cap

**Proposed written theorem, source-qualified.** We use a first
passage in the last-minimum expansion of the trit trace. At every
height the resulting first moment separates, in total variation on
the actual odd labels, into a logarithmic-depth part with a bounded
moment of order greater than one and **one moving atom for each
escaping component**. This gives a variant of the sampling problem in
which first-moment uniform integrability is exactly equivalent to
absence of escape. There is no hypothesis on speed of escape or
total time spent near the height. The vanishing of the atoms is
open. Additional cycles are outside the test.

## 1. The passage measure

Let \(Sx=(3x+1)/2^{g(x)}\) on positive odds, where
\(g(x)=v_2(3x+1)\). Write
\[
 L_d(x)=\sum_{0\le j<d}g(S^jx),\qquad
 U_d(x)=\prod_{0\le j<d}\frac{3S^jx}{3S^jx+1},\qquad
 E_d=\{x:22 L_j(x)-35j\le0\quad(1\le j\le d)\}.
\]
The score restriction is inherited by every shorter prefix. Put
\(U=\lim_d U_d\) and \(E=\bigcap_d E_d\).

We use the nonnegative bounded continuous trit function
\(\Lambda\) of the strict columns in
[TERNARY_TRACE (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md).
The trace expansion there, also in
[FLUX (8)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/FLUX.md),
is
\[
     \frac{H(y)}y=\sum_{d\ge0}
              \sum_{x\in E_d,\ S^dx=y}\frac{U_d(x)\Lambda(x)}x .   \tag{1}
\]
The density H is the limit of the normalized ternary cylinder
densities of the fair affine series. We only use the written trit
and record results stated here, with their dependencies.

For real \(Y\ge10\), write \(I_Y\) for the positive odd y with
\(Y\le y\le 3Y/2+1\). On these labels retain the terms of (1)
that make their **first upward passage** at y,
\[
 Q_Y(y)=\sum_{d\ge1}\ \sum_{\substack{x\in E_d,\ S^d x=y\\
                                     S^j x<Y\ (0\le j<d)}}
                          \frac{U_d(x)\Lambda(x)}x .               \tag{2}
\]
All exits have this range by \(Sx\le(3x+1)/2\). Every source occurs at
most once in (2) over all y and d. Its sites strictly before exit
are distinct, since a prior repetition would prevent exit. Thus the
sum uses fewer than Y steps per source. Define the short part \(P_Y\)
by keeping \(d\le m=\lfloor\tfrac14\log_3 Y\rfloor\).

For each escaping component C choose one fixed positive odd
representative \(x_C\), for example its least one. Put
\[
 r_C(Y)=\text{first odd site at least Y on its odd orbit},\qquad
 w_C=\nu d(U1_C),\qquad \nu=\tfrac12\log(4/3).
\]
The ordinary means use all positive integers, ignoring initial
halvings in U. A component consists of inputs whose orbits meet,
allowing different dates. Use the following sum only for
representatives below Y.

**Theorem.** For some \(\epsilon>0\), as \(Y\to\infty\),
\[
 \boxed{\displaystyle
   \sum_{y\in I_Y}\left| Q_Y(y)-P_Y(y)-
             \sum_{C:\ x_C<Y}w_C 1_{\{y=r_C(Y)\}}\right|=o(1),
 \qquad
 \frac1Y\sum_{y\in I_Y}(y P_Y(y))^{1+\epsilon}\ll1 .}             \tag{3}
\]
In the sum over C only escaping components occur. The convergence
allows testing against any bounded functions varying with Y, even
on single labels. It does not require replacing \(r_C(Y)\) by a
distributional limit.

In particular, with y uniform on \(I_Y\), the variables \(y Q_Y(y)\)
are uniformly integrable exactly when no positive orbit escapes.
For every real \(p>1\),
\[
     \lim_{Y\to\infty}\sum_{y\in I_Y} Q_Y(y)^p
                       =\sum_{C\ {\rm escaping}}w_C^p.             \tag{4}
\]
If the atoms vanish these tests do not distinguish bounded
components.

## 2. The short law

An outer-first word of d gaps \(v=(g_1,\ldots,g_d)\) has length
\(t=\sum g_i\) in shortcut steps and uses the maps
\(u\mapsto(3u+1)/2^{g_i}\) in the displayed order of composition.
Write \(A_k=3^k2^{-\sum_{i\le k}g_i}\) and \(b_k\) for the
multiplier and intercept of its prefix of k gaps. Put
\(A_v=A_d\) and \(M_v=\min_{1\le k\le d} A_k\).
Use \(\mathcal N_d\) for words such that every initial j gaps in
**reversed** order sum to at most \(35j/22\). These encode \(E_d\).

The word is legal at trit a on exactly one class modulo \(3^d\).
Indeed at every step the inverse is \(z\mapsto(2^g z-1)/3\),
taking one trit of precision and acting bijectively on the
remaining trits. Write \(a_v\) for the result. At an ordinary
positive odd y, every legal inverse step gives a positive odd
integer whose actual next-odd gap is g. Hence for \(v\in\mathcal N_d\)
the contribution to \(yQ_Y(y)\) is exactly
\[
           A_v\Lambda(y_v)
              1_{\{y<\min_{1\le k\le d}(A_kY+b_k)\}}             \tag{5}
\]
when legal. This uses \(U_d(y_v)/y_v=A_v/y\). In particular for a
fixed word the limiting real cutoff at \(y/Y=u\) is \(u<M_v\),
up to its single boundary.

On \([1,3/2]\times\mathbb Z_3\) define the nonnegative function
\[
 G(u,a)=\sum_{d\ge1}\ \sum_{\substack{v\in\mathcal N_d\\
                                 v\ {\rm legal\ at}\ a}}
                  A_v\Lambda(a_v)1_{\{u<M_v\}} .
\]
With \(U^*\) uniform on the real interval and \(Z^*\) independently Haar
on the trits, both \(yP_Y(y)\) and \(yQ_Y(y)\) converge in
distribution to \(G(U^*,Z^*)\). The short law gives the explicit
first moment
\[
 \lim_{Y\to\infty}\sum_{y\in I_Y}P_Y(y)
 = B:=\frac{\int\Lambda\,d{\rm Haar}}2
     \sum_{d\ge1}\sum_{v\in\mathcal N_d}
          2^{-t}\big[\log\min(3/2,M_v)\big]_+ .                  \tag{6}
\]
Thus the corresponding limit for \(Q_Y\) is
\(B+\sum_C w_C\). The lower and upper cutoff events at a fixed
height need no independence assumption on the actual orbit.

To prove the short law, for \(d\le m\) the mean of (5) summed
over \(\mathcal N_d\) is bounded by
\[
        C\sum_{v\in\mathcal N_d} A_v3^{-d}
           = C\sum_{v\in\mathcal N_d}2^{-t}\ll e^{-cd}           \tag{7}
\]
for constants \(C,c>0\). The first bound counts a single class
modulo \(3^d\) on an odd interval, using \(3^d\le Y^{1/4}\).
The second sum is bounded by the fair probability of seeing d
ones by date \(\lfloor35d/22\rfloor\), exponentially small by the
binomial tail. The same estimate applies on the product law at
every d. The supremum of either grade contribution is at most
\(C3^d\), since the sum of \(2^{-t}\) over **all** d-tuples is
one. The moment bound in (3) follows by choosing
\(\epsilon\log3<c\), bounding the \((1+\epsilon)\)-th moment
of a grade by its mean times its supremum to the power
\(\epsilon\), then summing norms.

For each fixed truncation in d the joint limit of \((y/Y,y)\)
with the second coordinate in the trits is the indicated product
law, by counting each residue in subintervals. Continuity of
\(\Lambda\) and the finitely many cutoff boundaries give the
short convergence at fixed truncation. Equation (7) removes
that truncation. For (6) use the same limit with weight \(1/u\).
On the legal class \(a_v\) is Haar, and
\(A_v 3^{-d}=2^{-t}\). Also \(|I_Y|/Y\to1/4\).
This proves (6).

## 3. Long first passages

For an absolute \(\delta>0\), all \(R\ge1\) and large Y,
\[
  \sum_{\substack{R<x<Y\\ x\in E_m}}\frac1x
             \ll R^{-\delta}+(1+\log Y)e^{-\delta m}.             \tag{8}
\]
In an octave \([X,2X)\) test the first
\(k=\min(m,\lfloor\log_2 X\rfloor)\) shortcut parities.
At a member of \(E_m\) at least \(22k/35\) are ones. Indeed the
score during any next-odd gap first drops by 13 and then increases
in steps of 22, so it has no larger maximum than at the endpoints.
The k-bit shortcut words permute the classes modulo \(2^k\):
adding \(2^k\) preserves the first k parities and changes the
state after them by an odd number, proving the assertion inductively.
The binomial tail now bounds the reciprocal mass on this octave by
\(O(e^{-c k})\), using \(2^k\le X\). Summing proves (8), and
also \(\sum_{x\in E,x>R}1/x\ll R^{-\delta}\) by letting Y grow.

The restriction to first passages is used at precisely this point.
For each x in (8) there is at most one term of \(Q_Y-P_Y\)
over **every** later grade combined, with mass at most \(C/x\).
Its inclusion requires \(x\in E_m\) by nesting. Thus sources above
R contribute \(O(R^{-\delta})\) in the upper limit of the total
mass.

For a fixed source x the long-passage term vanishes eventually if
its path is bounded or its membership in \(E_d\) fails at any
finite date. If x escapes and \(x\in E\), the exit grade is
eventually greater than m since
\(S^d x+1\le(3/2)^d(x+1)\). Its mass tends to
\(U(x)\Lambda(x)/x\). The exit label agrees exactly with
\(r_C(Y)\) for all sufficiently large Y by coalescence after
fixed finite prefixes. First sum for \(x\le R\), then let R
increase using (8). This proves the total variation assertion in
(3) with weights
\[
                    \sum_{x\in E\cap C}\frac{U(x)\Lambda(x)}x .
\]
They equal \(w_C\) by
[RECORD_CONES (19) and the identification preceding (9)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md),
applied on each escaping component. In particular the weights
are summable. Each is positive by the same cone theorem and
the simple-path product bound. For detection alone, every
escaping orbit has a unit in E on its tail. Indeed after the
last visit below 1000 the forward score tends to minus infinity
by \(\log_2(3+1/1000)<35/22\). A date of its maximum gives
such a unit after discarding at least the first odd step.

Distinct components have distinct exit labels. Their weighted
point masses yield (4) by the triangle inequality, since the
error in (3) has vanishing \(\ell^p\) norm and
\(\|P_Y\|_1\ll1\), \(\|P_Y\|_\infty=o(1)\) by the short bound.
After retaining finitely many components the probability of
sampling an atom is \(O(1/Y)\). The remainder contributes
arbitrarily little first moment by summability. This proves the
claimed distributional limit for the full law. In the absence
of atoms, (3) gives first-moment uniform integrability directly.
A single atom of weight w gives \(Q_Y(r_C(Y))\ge w/2\) eventually
and therefore violates that uniform integrability.

## 4. Rational finite arrays

All conclusions remain valid with \(\Lambda\) in (2) and its
short part replaced simultaneously by the **finite** rational sum
\[
 s_n(z)=\sum_{\substack{b\in\{0,1\}^n\ {\rm legal\ at}\ z\\
             22k-35\#1(b|k)>0\ (1\le k\le n)}}
                             3^{\#1(b)}2^{-n},
 \qquad n=\lfloor\log_2Y\rfloor .
\]
Here legality is stepwise application of the shortcut inverses
\(u\mapsto2u\) at zero and \(u\mapsto(2u-1)/3\) at one, requiring
integrality. Uniform convergence to \(\Lambda\) is the row
statement preceding (9) of RECORD_CONES. The total error from
the substitution is \(o(1)\) since the sum of weights with
\(\Lambda\) replaced by 1 is uniformly bounded, by (7) and
(8) with the single small source included. The short moment
estimate is unchanged by uniform boundedness. In this formulation
(4) tests escape by finite arithmetic at each height, without
knowing components or their representatives. No bound making
that limit zero is established here.

## 5. One sample per height and variation of the barrier

Take Y on the odd integers only, and extend the arrays by zero
off their indicated label ranges. Write
\(w_{\max}=\sup_C w_C\) over escaping components, using zero if
there are none. Then
\[
 \boxed{\displaystyle
   \limsup_{Y\to\infty\ {\rm odd}}Q_Y(Y)=w_{\max},\qquad
   \limsup_{Y\to\infty\ {\rm odd}}\|Q_{Y+2}-Q_Y\|_1=2w_{\max}.}  \tag{9}
\]
Both statements also hold for the finite rational arrays. The
first upper bound follows immediately from (3). For each C,
infinitely many distinct odd states on the chosen orbit are
strict new records in height. At each of these heights, after
the first, the corresponding atom is precisely at Y. This
gives the lower bound.

For clarity the short part satisfies
\(\|P_{Y+2}-P_Y\|_1=o(1)\). First freeze its depth at any fixed
cutoff. Every fixed word in (5) changes its set of eligible
ordinary labels by only a bounded number, since all endpoints
move by bounded distances. The weights at retained labels are
unchanged, and each changed weight costs \(O(1/Y)\). Then
use (7) to remove the fixed truncation. The rationals of §4
differ by \(o(1)\) in the same norm. Among any finite list
of components, once all representatives are below Y, at most
one atom can change when Y increases to \(Y+2\). It must
currently be at Y, and then it moves to a distinct label in
the same component. The norm of this change is twice its
weight. Approximate by finite lists using summability and apply
(3). This proves the second identity.

The array \(Q_Y(Y)\) has a forced last gap when nonzero. For
an ordinary odd predecessor x strictly below the odd Y,
\(2^gY=3x+1<3Y\), so \(g=1\) and \(Y\equiv2\pmod3\).
This alone gives no decay of the array on that progression.


## 6. An elementary two-term formula below exponent one

Take a **fixed** nonnegative function h of the input modulo
\(3^r\), where r is fixed. This includes the constant 1. Write
\(Q_Y^h,P_Y^h,G_h\) for (2), its short part and the real-trit
function of §2 with h in place of \(\Lambda\). For every escaping
component put
\[
               m_C(h)=\sum_{x\in E\cap C}h(x)U(x)/x.
\]
For some absolute \(p_0<1\), and each \(p_0<p\le1\), we have
\[
 \boxed{\displaystyle
    \sum_{y\in I_Y}Q_Y^h(y)^p
        = B_p(h)Y^{1-p}+\sum_{C\ {\rm escaping}}m_C(h)^p+o(1),}   \tag{10}
\]
where
\[
    B_p(h)=\frac12\int_1^{3/2}\int_{\mathbb Z_3}
                (G_h(u,a)/u)^p\,d{\rm Haar}(a)\,du .
\]
Thus even for sublinear powers, with a generally **divergent**
leading term, the escape correction occurs at order one.
If \(A_p(Y)\) denotes the sum on the left and \(p<1\), the
leading coefficient need never be evaluated:
\[
      \frac{2^{1-p} A_p(Y)-A_p(2Y)}{2^{1-p}-1}
                  \longrightarrow \sum_C m_C(h)^p .              \tag{11}
\]
For h equal to 1 the limit is zero exactly under absence of
escape. Equations (10) and (11) use only the elementary word and
counting arguments, with no trit trace theorem or mean existence
input. In particular h need not approximate \(\Lambda\). The
statement with h fixed does not give an order-one second term
for arbitrary continuous functions h.

**Long part.** Every source of \(Q_Y^h-P_Y^h\) lies in the
single set
\[
             \mathcal B=\{x:x\in E_{\lfloor(\log_3 x)/4\rfloor}\}.
\]
Indeed \(x<Y\). On \([X,2X)\) this set has cardinality
\(O(X^{1-\delta})\) for some absolute \(\delta>0\) by the
binomial argument of §3 with
\(k=\lfloor(\log_3 X)/4\rfloor\). Hence
\(\sum_{x\in\mathcal B}x^{-p}<\infty\) whenever
\(p>1-\delta\). Repeat §3 with the power p, using
\(|u+v|^p\le |u|^p+|v|^p\). This gives
\[
 \sum_{y\in I_Y}\left| Q_Y^h(y)-P_Y^h(y)-
             \sum_{C:\ x_C<Y}m_C(h) 1_{\{y=r_C(Y)\}}\right|^p=o(1).
\]
The short masses have supremum \(O_h(3^m/Y)=o(1)\).
Therefore adding any fixed finite set of atoms adds their
p-th powers to the p-th power sum up to \(o(1)\). Removing
the other atoms costs at most their summable p-th powers,
since \(|a^p-b^p|\le |a-b|^p\) for nonnegative a,b. This
identifies the second term in (10).

**Short part.** Write \(G_{h,m}\) for \(G_h\) through grade m.
The p-th power sum of the short masses differs from that of
\(G_{h,m}(y/Y,y)/y\) by \(o(1)\). In fact each word of grade d
moves its boundary, in ordinary y units, by at most
\(\max_k b_k\le (3/2)^d\), by comparison with d gaps of size
one. It changes only \(O(1)\) labels in its single residue
class modulo \(3^d\). Subadditivity bounds the cost by
\[
       O_h\left(Y^{-p}\sum_{d\le m}
                   \left(\frac{3^p}{2^p-1}\right)^d\right)=o(1)
\]
for p sufficiently close to 1, where the geometric factor
sums \(A_v^p\) over all d-tuples.

On each class modulo \(3^{m+r}\),
\((G_{h,m}(u,a)/u)^p\) is fixed as a function of u, decreasing
weakly and bounded by \(O_h(3^{mp})\). The odd mesh on each class
has spacing \(2\cdot3^{m+r}/Y\) in u. The monotone rectangle
estimate, including endpoint conventions, thus replaces the
last p-th power sum by the integral in (10) truncated at m,
times \(Y^{1-p}\), at cost
\[
                    O_h(Y^{-p}3^{m+r+mp})=o(1).
\]
Finally the tail has integral \(O_h(e^{-cm})\) before the
p-th power by (7), so including all grades costs
\(O_h(Y^{1-p}e^{-cpm})=o(1)\) by concavity after taking p
sufficiently close to 1. This proves (10).

For positivity at h equal to 1 use the existence of a tail
site in E as in §3. The product U is positive there since
reciprocals are summable on a simple path. To recall the short
proof, on each octave \([X,2X)\) take
\(k=\lfloor(\log_2 X)/2\rfloor\). Sites having at least
\(0.6k\) ones in k shortcut steps have a power saving in
cardinality by the parity count. The remaining images after
k steps are distinct on an escaping path and below
\(2X(3^{0.6}/2)^k+(3/2)^k\), also giving a power saving.
Summing reciprocal contributions over octaves proves the
claim by \(-\log(3x/(3x+1))\le 1/(3x)\).

## 7. Verification scope

[DynamicsExits.lean](DynamicsExits.lean) checks uniqueness of
the first exit, the absence of repeated sites up to that exit,
a finite time bound, equality of exit labels after coalescence,
and the source-by-source total variation inequality used in
§3. These are general deterministic and finite estimates. The
sampling laws, sparse count, asymptotic arguments and cited
inputs remain written mathematics.
