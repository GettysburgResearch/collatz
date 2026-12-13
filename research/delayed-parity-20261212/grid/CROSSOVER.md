# The exact worst shifts at the square-root crossover

**PROPOSED written results, source-qualified.** Use shortcut
\(T(2u)=u,\ T(2u+1)=3u+2\) on binary Haar input x. As in
[RELEASE](RELEASE.md) let \(Q_n\) count odd departures through
n steps. For \(y=x+2^a g\) with g an odd positive integer,
write \(H_n(g),V_n(g)\) for the first absolute and second moments
of \(Q_n(y)-Q_n(x)\), suppressing a. The second moment is also
the mean number of parity disagreements.

Take \(a\to\infty,\ k/\sqrt a\to c\in(0,\infty)\). Put
\[
 \gamma=\log_2 3,\quad A=1/2,\quad B=1/\gamma-1/2,\quad
 \sigma=1/(2c),\qquad Z\sim N(0,\sigma^2).
\]
For \(t\in[0,1]\) and \(Q\in\mathbb R\), put
\[
 \begin{split}
 M(t,Q)&=\Pr\{Q-At<Z<Q+Bt\},\\
 w_H(t)&=1/(2\sqrt t),\qquad
 w_V(t)=(2/\pi)\sqrt{(1-t)/t},\\
 F_w(Q)&=\int_0^1 w(t) M(t,Q)\,dt .
 \end{split}
\]
Both weights have integral one. We use them on \(0<t<1\).

**G12.** At every such c,
\[
 \boxed{\begin{split}
   \min_{g\ {\rm odd}}\frac{H_{a+k}(g)}{\sqrt{k/\pi}}
             &\longrightarrow 1-\max_Q F_{w_H}(Q),\\
   \min_{g\ {\rm odd}}\frac{V_{a+k}(g)}{k/2}
             &\longrightarrow 1-\max_Q F_{w_V}(Q).
 \end{split}}                                                       \tag{1}
\]
The right sides are strictly between zero and one. As \(c\downarrow0\)
they equal respectively
\[
     1-\frac{\sqrt{2/\pi}}{3\gamma}c+O(c^3),\qquad
     1-\frac{\sqrt{2/\pi}}{4\gamma}c+O(c^3).
\]
For **any** fixed Q put \(b_*=\lfloor a/2\rfloor\) and take
\[
      q=b_*+\lfloor kQ\rfloor,\qquad g3^q\equiv1\bmod 2^k.
\]
Then both ratios without minima converge to \(1-F_w(Q)\)
for their respective weights.

**G13.** Each maximizing center \(Q_w\) is unique and
\(0<Q_{w_V}<Q_{w_H}\).
A sequence g realizes the minimum in (1) asymptotically
for a given w if and only if there exist \(q\ge0\) and nonzero
integers u prime to six, varying with the experiment, with
\[
 \log_2 |u|=o(k),\quad v_2(g3^q-u)\ge k-o(k),\qquad
 (q-b_*)/k=Q_w+o(1).                                               \tag{2}
\]
Use \(v_2(0)=+\infty\). No single sequence simultaneously attains
the two minima.

These are Haar averages. For a fixed ordinary input the shared
prefix grade need not have the distribution used here. We make no
claim of an individual orbit bound.

**Dependencies.** We use [DEFECT_CAPACITY](DEFECT_CAPACITY.md)
§4 and [RELEASE](RELEASE.md) §§2–3 with the precise source pins
there, especially PR 232 at fa63693e44312363bec66d8d3acb71dd55c68248,
under `research/pointwise-20261212/capacity/`, TOWERS §§1–2
and the uniform clock theorem SPECTRUM §2 (5). The arithmetic
comparison uses the classical rational S-adic Subspace Theorem as
in RELEASE §1. No December 11 OpenAI preprint is required here.
We use standard continuous-martingale facts including Itô's formula.

## 1. From narrow dyadic residues to triangles

Condition on the shared a dates. The released first state is
fresh Haar, the second differs by \(g3^b\), where
\(b=Q_a(x)\sim{\rm Bin}(a,1/2)\). In particular
\[
                 z=(b-b_*)/k\ \Rightarrow\ Z.
\]
The largest atom of b is \(O_c(1/k)\). We can change g modulo
\(2^k\) without changing either statistic through the k dates,
so the minima in (1) exist.

For every \(q\in\mathbb Z_{\ge0}\) and integer u prime to six
make a triangle with parameters
\[
   Q=(q-b_*)/k,\qquad r=(\log_2|u|)/k,\qquad
   p=\min(1,v_2(g3^q-u)/k),
\]
retaining only \(r<p\). Its points \((z,t)\) satisfy
\[
       r<t<p,\qquad Q-At<z<Q+Bt-r/\gamma.                           \tag{3}
\]
Its apex has spatial coordinate \(Q-Ar\) and its section at
time t has length \((t-r)/\gamma\).

In each bounded Q-window, the number with \(p-r\ge\delta>0\)
is bounded uniformly for large k. Indeed interiors with slacks
\(>3/k\) in (3) are disjoint. At a point in two such interiors
let j be the nearest integer to \(b_*+k(z+t/2)\).
Then \(j\ge q\) for each, and \(u3^{j-q}\) in each case
is congruent to \(g3^j\) modulo \(2^{\lfloor kt\rfloor}\) and
has magnitude \(<2^{kt-2}\). They must be equal. Taking ternary
orders gives the same q and then the same u. The interiors
with these slacks have area bounded below in terms of \(\delta\)
for large k, proving the assertion.

Pass to subsequences with a locally finite list of limiting
triangles \((Q_i,r_i,p_i)\) on \(r_i<p_i\), retaining all
positive heights. More explicitly, on each bounded region of
parameters bounded away from \(r=p\) one can extract convergent
lists after allowing a slightly larger region. Use diagonal
extraction over these enlarged compact windows, or vague
subsequential convergence of their counting measures.
Every positive-height limit of actual triangles is included.
Every finite list of limiting triangles can be approximated
simultaneously. Their interiors are disjoint by the same slack
argument. In particular at any fixed t the triangles active
with \(r_i<t<p_i\) have distinct \(Q_i\), since their left
endpoints are \(Q_i-At\).

## 2. A cumulative budget for all the triangles

We claim that for \(0<t\le1\),
\[
                    \sum_i(\min(p_i,t)-r_i)_+\le t .              \tag{4}
\]
It suffices to use any finite list with \(r_i<t\) and write
\(P_i=\min(p_i,t)\) for it. Say the list has d indices. Use
approximating actual triangles with data \(u_i,q_i\) and set
\[
          q_*=\min_i q_i,\qquad Y_i=3^{q_*-q_i}u_i .
\]
Pass to an infinite subsequence in a rational linear subspace W
of \(\mathbb Q^d\) of least possible dimension R for this property.
No fixed proper rational subspace of W contains infinitely many
of these vectors. Write \({\rm rk}(J)\) for the rank of the
coordinate forms indexed by J on W. Call an index set a basis
if it gives R independent coordinates.

For every s the active forms \(r_i<s<P_i\) are independent.
Their \(Q_i\)'s are distinct, hence the ternary orders
\(q_*-q_i\) of their values are separated by \(\gg k\)
for this finite set. In a fixed nonzero rational relation there
would be a unique term of least ternary order.

For any basis use its coordinates as rational coordinates on W.
At infinity and three choose, independently, bases minimizing
the sums of
\[
                   \alpha_i=r_i-\gamma Q_i,\qquad
                   \beta_i=\gamma Q_i
\]
respectively. These are the limits of \(k^{-1}\log_2|Y_i|_v\)
up to common opposite offsets at the two places. At two choose
a basis maximizing the sum of \(P_i\), including an index j
of maximum \(P_i\). This is possible by greedy selection since
each coordinate is nonzero on W. Use \(Y_j\) and the differences
\(Y_i-Y_j\) within this basis. These are independent forms
and each difference has binary order at least \(kP_i-o(k)\),
by congruence to the common \(3^{q_*}g\).

Consequently
\[
 \max_{L\ {\rm basis}}\sum_{i\in L}P_i-\max_i P_i
 \ \le\ \min_{L\ {\rm basis}}\sum_{i\in L}\alpha_i
        +\min_{L\ {\rm basis}}\sum_{i\in L}\beta_i
 \ \le\ \min_{L\ {\rm basis}}\sum_{i\in L}r_i .                    \tag{5}
\]
Indeed violation of the first inequality gives a product of
absolute values of the fixed systems of forms \(\le2^{-\epsilon k}\)
for fixed \(\epsilon>0\). Clear denominators by
\(3^{\max q_i-q_*}\), leaving this product unchanged. The
integral vector has height at most \(2^{O(k)}\). Dividing
by a common gcd can only decrease the product. For \(R\ge2\)
the rational Subspace Theorem puts all such vectors in a fixed
finite union of proper subspaces, contradicting minimality.
Vectors of bounded primitive height give finitely many lines
and pose the same contradiction. For \(R=1\) the product formula
bounds the product below by a positive constant. The second
inequality in (5) uses \(\alpha_i+\beta_i=r_i\).

To pass from bases to all indices, put
\(L_s=\{i:P_i>s\},\ H_s=\{i:r_i>s\}\).
For almost every \(s\in[0,t]\), \(H_s\subset L_s\) and the
forms in \(L_s\setminus H_s\) are independent. Thus the space
of relations on \(L_s\) projects injectively to the coefficients
on \(H_s\). Its image is contained in the projection of the full
relation space, giving
\[
 |L_s|-{\rm rk}(L_s)
             \le |H_s|-R+{\rm rk}(H_s^c).
\]
Integrate from zero to t. Greedy selection by decreasing \(P_i\)
gives \({\rm rk}(L_s)\) chosen indices in \(L_s\) for every s.
Greedy selection by increasing \(r_i\) gives
\(R-{\rm rk}(H_s^c)\) in \(H_s\). Hence
\[
      \sum_i P_i-\max_{L\ {\rm basis}}\sum_{i\in L}P_i
       \le \sum_i r_i-\min_{L\ {\rm basis}}\sum_{i\in L}r_i .
\]
Combining with (5) bounds \(\sum_i(P_i-r_i)\) by \(\max_i P_i\).
This proves (4) even when some triangles have the same Q at
disjoint ranges of times.

## 3. In the limit, holding at zero can occur only in triangles

Write \(D_j\) for the second minus first odd count after j released
dates. Given b, use the filtration of the first j digits of the
fresh state. The count difference is a martingale with increments
zero or a fresh fair sign according as the next parities agree
or differ. The choice is predictable. Put
\[
 X^{(k)}(j/k)=D_j/\sqrt k,\qquad
 L^{(k)}(j/k)=\frac1k\sum_{l<j}1_{\{\text{parities at l differ}\}},
 \qquad
 J^{(k)}(j/k)=\frac1k\sum_{l<j}1_{\{D_l=0\}} .
\]
Interpolate linearly. Extract a further joint subsequential
limit \((Z,X,L,J)\) with z as the first variable. The clocks are
1-Lipschitz, and tightness of X follows from the fourth moment
bound \(O((j-i)^2)\) for \(D_j-D_i\) by the martingale inequality
or conditional expansion. The martingale identities for
\(X^{(k)}\) and \((X^{(k)})^2-L^{(k)}\) at grid times pass
to the limit by the same moment bounds. Thus X is a continuous
martingale with bracket L in the joint filtration with Z known
at time zero. These identities also hold conditionally for almost
every Z by testing bounded functions of Z and using rational times.

The uniform SPECTRUM clock theorem applied on finite meshes,
then Lipschitz interpolation, gives
\[
                L(t)=(t-J(t))/2 .                                   \tag{6}
\]
In particular this includes the negligible mixed departures
from ties, as in SPECTRUM. The measure \(dJ\) is supported on
\(X=0\), since \(J^{(k)}\) increases only when
\(|X^{(k)}|\le1/\sqrt k\). For example pass the integral of
\(\min(1,|X^{(k)}|)\) against \(dJ^{(k)}\) to the limit.
We claim the additional localization
\[
        dJ(t)\ \text{is almost surely supported in }
              \{t:(Z,t)\in\mathcal T\}
        \quad\text{up to a null set},                              \tag{7}
\]
where \(\mathcal T\) is the union of the limiting open triangles.
Here (7) means zero mass on the complement.

We detail the changes to the board argument of RELEASE §§2–3.
Fix \(R>1,\ 0<\eta<1/10\) and use the dates
\(\eta k\le j\le(1-\eta)k\) and centers \(|b-b_*|\le Rk\).
Take \(M=k,\ T=\lfloor\theta k\rfloor\) there with
\(\theta>0\) sufficiently small relative to \(\eta\).
As there, enlarge g by choosing its residue modulo \(2^{10k}\)
plus \(2^{10k}\), leaving all triangles unchanged.
For each first grade m with \(|m-j/2|\le k^{2/3}\) use
the horizontal interval and the stack of vertical rectangles
there with date j and grade m.

If a band meets a non-normal rectangle, the rounded point of
RELEASE §2 **before** the final coarse rounding gives integers
\(l=j+O(T),\ i=b+m+O(T)\) with
\[
        \operatorname{dist}(2^{-l}g3^i,\mathbb Z)\le2^{-\kappa T}
\]
for an absolute \(\kappa>0\). In particular \(0<l<k\).
Let h be the signed least residue of \(g3^i\bmod 2^l\).
It is odd with \(\log_2|h|\le l-\kappa T\).
Write \(e=v_3(h),\ u=3^{-e}h,\ q=i-e\), so \(q\ge0\) for
large k since \(b_*/k\to\infty\). This gives an actual triangle
with \(p\ge l/k\) and \(p-r\ge\kappa T/k\).
The point
\[
              ((i-b_*)/k-l/(2k),\ l/k)
\]
lies in its closure. Indeed \(i\ge q\) gives the left boundary
condition and \(\log_2 |u|+\gamma e\le l\) gives the right one.
This point is within \(C\theta+o(1)\) of \((z,j/k)\).
Its parameter satisfies \(|Q|\le R+4\) for large k.

Here is the resulting bound for tie occupation. For fixed
\(\theta\), exclude the closed \(2C\theta\) neighborhoods of
the closures of the limiting triangles with
\(|Q|\le R+5,\ p-r\ge\kappa\theta/2\), increasing C as needed.
All the non-normal cases just described are excluded for large k
by compactness and the extraction of §1. On the remaining
bands the crossing and bad slice counts in RELEASE §3,
for fixed \(\delta>0\), cost
\(O_R(\delta k)+o(k)\) centers per \(j,m\). Indeed the stack
has \(O(1+Rk/T)\) rectangles, each giving length
\(O(\delta T)\) of bad slices in the normal case, and bands
have centers spaced by one. These exceptional-center estimates
precede the tie restriction and can be summed using the common
first grade distribution. The atypical first grades and either
arm's large intercept cost \(o(1)\) per date after normalization
as there. At every remaining tie the conditional drift in
\(|D_j|\) through \(6T\) further dates is
\(\gg_\delta\sqrt T\) by exactly the same changed-bit law and
TOWERS estimate. All other prefixes have nonnegative drift.
For each b the total expected drift over j is
\(O(T\sqrt k)\), since every nonnegative one-step expected
drift is counted at most \(6T\) times.

Using the maximal binomial atom, the expected mass of the
remaining ties in this window, normalized by k, is therefore
\[
                  O_{R,c}(\delta)+O_\delta(\sqrt\theta)+o(1).
\]
This passes to the open region outside the closed neighborhoods
and strictly inside the window. Indeed the expected measures
\(\mathbb E[k^{-1}\sum_{j<k}1_{\{D_j=0\}}\delta_{(z,j/k)}]\)
converge weakly to \(\mathbb E[\delta_Z\otimes dJ]\)
by convergence of the Lipschitz cumulative functions.
This last measure is bounded by the law of Z times Lebesgue
time measure. The area of the neighborhoods outside
\(\mathcal T\) is
\[
      O\left(\sum_{p_i-r_i\ge\kappa\theta/2}
                  (\theta(p_i-r_i)+\theta^2)\right)=O(\theta)
\]
by (4). Let \(\theta\downarrow0\), then \(\delta\downarrow0\),
then exhaust by the windows. This gives (7).

## 4. Heat comparison and the exact profile of a single triangle

Let \(f(t)=\mathbb E|X(t)|\), and write \(j(s)=\dot J(s)\in[0,1]\)
almost everywhere. For \(\epsilon>0\) use
\[
        G_\epsilon(x)=\mathbb E|x+\sqrt{\epsilon/2}\,N|,
      \quad N\sim N(0,1),\qquad
        G_\epsilon''(x)=\frac{2e^{-x^2/\epsilon}}{\sqrt{\pi\epsilon}}.
\]
Then \(\partial_\epsilon G_\epsilon=G_\epsilon''/4\).
By Itô's formula applied to \(G_{\epsilon+t-s}''(X(s))\)
on \([0,t]\), the drift is
\(-G_{\epsilon+t-s}^{(4)}(X(s))j(s)/4\).
It is nonnegative since \(dJ\) is carried by \(X=0\).
Consequently
\[
           \mathbb E[G_\epsilon''(X(t))\mid Z]
                           \ge G_{\epsilon+t}''(0).
\]
Apply Itô's formula forward to \(G_\epsilon(X(s))\) with
drift \(G_\epsilon''(X(s))(1-j(s))/4\).
Keep just the pairs \((Z,s)\) outside \(\mathcal T\) in this
nonnegative drift, using (7) and then the conditional inequality.
Let \(\epsilon\downarrow0\) to get
\[
         f(t)\ge\frac1{2\sqrt\pi}
           \int_0^t\frac{\Pr((Z,s)\notin\mathcal T)}{\sqrt s}\,ds .
                                                                        \tag{8}
\]
For the second moment there is an exact Abel identity.
Apply Itô's formula backwards to \(G_{\epsilon+t-s}(X(s))\),
with drift \(-G_{\epsilon+t-s}''(0)j(s)/4\).
Let \(\epsilon\downarrow0\), justified by the integrable kernel.
This gives
\[
 f(t)=\sqrt{t/\pi}-\frac1{2\sqrt\pi}
                  \int_0^t\frac{\mathbb E j(s)}{\sqrt{t-s}}\,ds,\qquad
 2\mathbb E X(1)^2=\frac2{\sqrt\pi}\int_0^1\frac{f(t)}{\sqrt{1-t}}\,dt .
                                                                        \tag{9}
\]
For the latter identity use (6) and
\(\int_s^1[(t-s)(1-t)]^{-1/2}dt=\pi\).
The subsequential limits of the two normalized statistics are
\(\sqrt\pi f(1)\) and \(2\mathbb E X(1)^2\) by the moment bounds.
Thus (8)–(9) give, for each of the two weights, a lower bound
\[
                   1-\int_0^1 w(t)\Pr((Z,t)\in\mathcal T)\,dt.  \tag{10}
\]

Suppose the limiting list contains a triangle with \(r=0,p=1\),
at some Q. By (4) it is the only one. Let
\[
            \tau(z)=\min(1,\max((Q-z)/A,(z-Q)/B)).
\]
In this case equality holds in (8). To prove the upper bound,
fix \(t<1,\ 0<\xi<1\). Conditional on b, take
\(j_0=\lfloor k\min(t,\tau(z)+\xi)\rfloor\).
By RELEASE §5, uniformly for deterministic fresh shifts,
\[
            \mathbb E[|D_{j_0}|\mid b]
                         \le\sqrt{j_0/\pi}+o(\sqrt k).
\]
This includes small \(j_0\) by the crude second moment bound.
If \(j_0<\lfloor kt\rfloor\), consider the first tie j at or
after \(j_0\). There is no drift of the absolute gap before that
tie. If \(j\le\lfloor kt\rfloor\), write m for the common grade.
Except at cost \(o(1)\) in probability uniformly in b, all first
grades through k are within \(k^{2/3}\) of half their dates by
Hoeffding's bound.

For an actual approximating triangle \(q,u\), on a typical
grade at this tie, the \(\xi\) margin gives
\[
       b+m\ge q,\qquad
       2^{-j}|u|3^{b+m-q}\le 1,\qquad
       v_2(g3^q-u)\ge\lfloor kt\rfloor .
\]
Hence for the remaining dates one may replace the shift by
\[
                d=2^{-j}u3^{b+m-q}+I'_j-I_j ,
\]
with the intercepts of DEFECT_CAPACITY §4. This expression
differs from the true fresh shift by a multiple of
\(2^{\lfloor kt\rfloor-j}\) in the integers, so in particular
it is integral. By (12) and (13) there, the remaining expected
absolute-gap drift on these tie prefixes contributes \(O(1)\)
after averaging. Indeed the first tie after a deterministic
cutoff has bounded square-root intercept moments, and the
future absolute moment at any horizon costs
\(O(1+\sqrt{|d|})\). Negative shifts exchange the arms. On the
exceptional stopped grades use the uniform \(O(\sqrt k)\)
future bound times their negligible probability. The grade
test at j uses only the stopped prefix.

Dividing by \(\sqrt k\), averaging over b and letting
\(\xi\downarrow0\) gives
\(f(t)\le\mathbb E\sqrt{\min(t,\tau(Z))/\pi}\).
This is exactly (8)'s right side, including \(t=1\) by
continuity. Thus both normalized limits equal \(1-F_w(Q)\)
whenever a full triangle occurs.

## 5. Merging Gaussian intervals with unequal expansion rates

For the rest of the proof use either of our two weights. Put
\[
 I(s,e;Q)=\int_s^e w(t) M(t-s,Q)\,dt,\qquad
 I(s,e)=\max_Q I(s,e;Q),\qquad 0\le s<e\le1 .
\]
The maximum exists by continuity and decay at infinity. We show
\[
             I(s,u)+I(u,e)<I(s,e)\qquad(s<u<e).                  \tag{11}
\]
The small rational bounds below include a finite certificate,
replayable with [check_cone.py](check_cone.py).

Put \(D=(A-B)/2\) and let \(\phi_\sigma\) be the centered Gaussian
density of standard deviation \(\sigma\), with \(\Phi\) the
standard normal distribution function. Every maximizing center
on \([s,e]\) lies in
\[
                   0<Q<\min(D(e-s),0.83\sigma).                  \tag{12}
\]
Indeed the derivative of \(M(y,Q)\) in Q is
\(\phi_\sigma(Q+By)-\phi_\sigma(Q-Ay)\). For \(y>0\)
its sign is that of \(Dy-Q\). This gives the first bounds.
For \(Q\ge0.83\sigma\) the unweighted integral of this derivative
over \(0<y<\infty\) equals
\[
        (1-\Phi(Q/\sigma))/B-\Phi(Q/\sigma)/A<0
\]
since \(\Phi(0.83)>0.793>\gamma/2=A/(A+B)\).
Truncating and using a decreasing weight preserves strict
negativity by the single sign change. This proves (12).
The maximizing center is unique. Indeed
\[
 \frac{\partial_Q M(y,Q)}{\phi_\sigma(Q)}
 =e^{-(B^2 y^2/2+BQy)/\sigma^2}
    -e^{-(A^2 y^2/2-AQy)/\sigma^2}
\]
is strictly decreasing in Q for every \(y>0\), and the same
holds after integration.
The numerical inequalities follow from
\(1.5849<\gamma<1.586,\ \pi<22/7\), and integrating
\(1-v+v^2/2-v^3/6\le e^{-v}\) at \(v=y^2/2\) from 0 to 0.83.

Take maximizing centers q and R on \([s,u],[u,e]\) respectively.
Write \(\Delta=u-s\). If \(R\le q+B\Delta\), use q on the
whole interval. At \(t=u+y\) its interval contains that of R,
since \(q<R+A\Delta\) by (12). The containment is strict
in length, proving (11).

Suppose instead \(R>q+B\Delta\), and use \(Q'=R-B\Delta\)
throughout. Put
\[
                  x=\Delta/R,\qquad \lambda=R/\sigma.
\]
Then \(0<x<1/B,\ 0<\lambda<0.83\), and \(e-u>R/D\).
On the first interval the loss from changing the center is at
most
\[
 \begin{split}
 I(s,u;q)-I(s,u;Q')&
    \le (1-e^{-(Q'-q)^2/(2\sigma^2)}) I(s,u;q)\\
 &\le C_0\frac{\lambda^2}{3}\sqrt{1+Dx}\,(1-Bx)^2,\qquad
 C_0=w(u)(A+B)\Delta^2\phi_\sigma(0).
 \end{split}                                                       \tag{13}
\]
For the first inequality integrate over the old intervals with
weight \(w(t)\phi_\sigma(z)\,dz\,dt\). The weighted mean of z
is zero by differentiation at the maximizing q. After translating
by \(Q'-q\) the density ratio is
\(e^{-(Q'-q)^2/(2\sigma^2)}e^{-(Q'-q)z/\sigma^2}\), so Jensen
gives the bound. For the second inequality use
\(1-e^{-v}\le v,\ 0<Q'-q<R(1-Bx)\), and
\(M(y,q)\le(A+B)y\phi_\sigma(0)\).
For \(0<y\le\Delta\),
\[
     \frac{w(s+y)}{w(u)}
        \le\sqrt{\Delta/y}\sqrt{1+Dx},
\]
since \(\Delta/(1-u)\le\Delta/(e-u)<Dx\). Integrating
\(y\sqrt{\Delta/y}\) gives \(2\Delta^2/3\) as used in (13).

On the second interval the right endpoint is unchanged and
the left endpoint moves left by \((A+B)\Delta\).
For \(0\le y\le\Delta/2\), a range available since \(Dx<2\),
keep just the added length
\(\min((A+B)\Delta,R)\) immediately to the left of \(R-Ay\).
Throughout it the absolute coordinate is at most
\(R\max(1,x/4)\). Also
\[
      w(u+y)/w(u)\ge\sqrt{(1-Dx/2)/(3/2)} .
\]
The gain on this half-length range alone is therefore at least
\[
 C_0\frac{\sqrt{1-Dx/2}}
             {\sqrt6\max(1,(A+B)x)}
          \exp\!\left(-\frac{\lambda^2}2\max(1,x/4)^2\right).     \tag{14}
\]

For clarity, the following rational inequalities certify that
(14) strictly exceeds (13). Use \(B>0.13,\ D<0.185,\ A+B<0.631\).
For \(i=0,\ldots,30\) put
\[
 a=i/4,\quad b=(i+1)/4,\quad d=0.185b,\quad r=\max(1,0.631b),
 \quad v=0.83^2\max(1,b/4)^2/2,\qquad
 P=\sum_{\nu=0}^{11}(-v)^\nu/\nu! .
\]
In each case \(P>0\) and
\[
          \frac{(1-d/2)P^2}{6r^2}
                  >\frac{0.83^4}9(1+d)(1-0.13a)^4 .
\]
The script checks all 31 inequalities as fractions. The smallest
ratio of left to right exceeds 1.18. Taylor's theorem gives
\(P\le e^{-v}\). For \(a\le x\le b,\ x<1/B\), the two sides
bound the squared gain factor below and the squared loss factor
above, respectively. These intervals cover the whole range.
This proves (11).

## 6. Optimization and rigidity

For a limiting triangle put \(d_i=p_i-r_i\). Its contribution
to the integral in (10) is
\[
            I(r_i,p_i; Q_i-Ar_i).
\]
These contributions add by disjointness. For any finite list
order by increasing \(p_i\), with ties resolved in any consistent
order, and assign consecutive intervals of lengths \(d_i\)
starting at zero. By (4) every new start is at most the old
\(r_i\). The weight is decreasing, so each contribution is at
most I of its new interval, with the maximum over centers.
By (11) the sum is at most \(I(0,1)=\max F_w\).
Taking the supremum over finite lists proves the bound for the
whole integral.

Equality requires one triangle of height one. Indeed for a
countable list order ties by enumeration and use the new starts
\(s_i=\sum_{j\prec i}d_j\) in that same order. Again \(s_i\le r_i\).
The intervals \([s_i,s_i+d_i]\) have disjoint interiors. If
there is more than one, some endpoint u lies strictly between
zero and one, cutting none of their interiors. Any finite set on
each side has sum of maxima at most \(I(0,u)\) and \(I(u,1)\)
respectively by (11), inserting gaps if needed. This gives a
strict overall inequality by (11) once more. A single triangle
of height less than one also gives a strict inequality.
Thus equality forces the full triangle at a maximizing Q.

Combining with (10) and the matching construction in §4 proves
(1). For necessity in (2), every subsequential limiting list
of an asymptotically minimizing sequence must contain a full
triangle at some maximizing center. If (2) failed, some fixed
positive tolerance in at least one of the three simultaneous
bounds would be impossible along a subsequence. Extracting its
limiting list contradicts the approximation of that full triangle
by actual triangles. Conversely the maximizing set is compact
by (12), and (2) ensures a full triangle at a maximizing center
after further extraction from any subsequence. Section 4
then gives the required limit. The derivative in the H integral
at an H maximum is zero
with exactly one sign change from negative to positive as t
increases. Multiplying by \(w_V/w_H=(4/\pi)\sqrt{1-t}\) makes
the derivative integral strictly negative. Thus
\(Q_{w_V}<Q_{w_H}\) by the uniqueness argument above.

Finally (12) bounds the optimizing centers independently of c.
Uniformly on this bounded range,
\(M(t,Q)=(\sqrt{2/\pi}/\gamma)ct+O(c^3)\) for \(0\le t\le1\)
as \(c\downarrow0\). The means of t for the two weights are
\(1/3\) and \(1/4\), proving the expansions above.
