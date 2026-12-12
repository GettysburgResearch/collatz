# Exact terminal ties at the critical delay

**PROPOSED written result.** This uses [REALIZATION](REALIZATION.md),
the conditional Abel identity in [VARIANCE](VARIANCE.md), and the
[grid notes](../grid/README.md) specified below. In particular it
uses their classical inputs, with no December 11 preprint. A limiting
atom alone would not give a lower bound on exact discrete ties. The
last step uses shifts with the full required binary precision.

## 1. Statement

Let \(T(2u)=u,\ T(2u+1)=3u+2\), let \(Q_n\) count the odd departures
through n shortcut steps, and draw x from binary Haar measure.
For \(y=x+2^a g\), g odd and positive, define
\[
       P_k(g)=\Pr_x\{Q_{a+k}(y)=Q_{a+k}(x)\}.
\]
Take \(a\to\infty,\ k/\sqrt a\to c\in(0,\infty)\).
Put \(A=1/2,\ B=1/\log_2 3-1/2,\ Z\sim N(0,1/(4c^2))\), and
\[
 \tau_C(z)=\max((C-z)/A,(z-C)/B),\qquad
 G(u)=\frac2\pi\arcsin\sqrt u\quad(0\le u\le1).
\]
For \(0\le m\le1\) define
\[
 \begin{split}
 R(m)&=\max_C\mathbb E G((m-\tau_C(Z))_+)\\
     &=\max_C\int_0^m
     \frac{\Pr(C-At<Z<C+Bt)}
          {\pi\sqrt{(m-t)(1-m+t)}}\,dt .
 \end{split}                                                     \tag{1}
\]
The second expression is layer integration using \(G'\).
This function is strictly increasing and continuous. The expectation
increases strictly in m at any fixed C by positivity of the density.
For \(m>0\) its unique maximizing center \(C_m\) lies between
0 and \((A-B)m/2\). Indeed the derivative in C of the interval
probability divided by the density of Z at C is strictly decreasing
in C and has sign that of \((A-B)t/2-C\), as in
[CROSSOVER §5](../grid/CROSSOVER.md). This gives uniqueness for
the integrable positive weight in (1) and a common compact range
of centers. Continuity follows by bounded convergence.

**Optimal tie probability and exponential count.** We have
\[
   \lim_k\max_{g\ {\rm odd}} P_k(g)=R(1).
\]
For a uniformly random odd residue \(g\bmod 2^k\), \(P_k(g)\)
satisfies the large deviation bounds of REALIZATION (2) with rate
\[
 I(d)=
 \begin{cases}
     R^{-1}(d)&0\le d\le R(1),\\
     +\infty&\text{otherwise}.
 \end{cases}
\]
In particular for every \(0<m<1\),
\[
 \#\{1\le g<2^k:g\text{ odd},\ P_k(g)\ge R(m)\}
                       = 2^{(1-m+o(1))k}.                        \tag{2}
\]
Among these shifts, the fraction with lists outside any fixed
open neighborhood of the single **final** triangle
\[
               (Q,r,p)=(C_m+A(1-m),1-m,1)                       \tag{3}
\]
is exponentially small. All these conclusions continue to hold
if the tie is replaced by an absolute gap at most \(b_k\), for
any \(0\le b_k=o(\sqrt k)\).

## 2. The maximum possible atom

Pass to a limiting triangle list \(\mu\), with heights
\(d_i=p_i-r_i\) and total height \(m=\sum_i d_i\).
By [ABSORPTION G14](../grid/ABSORPTION.md), the count difference
divided by \(\sqrt k\) converges in law to \(X(1)\), the terminal
value of Brownian motion of speed \(1/2\) with specified intervals
of absorption at zero. Thus for any of the indicated shrinking
windows,
\[
        \limsup P_k(g)\le \Pr(X(1)=0)                             \tag{4}
\]
by first bounding with a fixed closed window after rescaling.

Condition on \(Z=z\). For almost all z the active set consists of
finitely many disjoint open intervals, of total length
\[
       D(z)=\sum_i D_i(z),\qquad
       D_i(z)=(d_i-\tau_{C_i}(z))_+,\qquad C_i=Q_i-Ar_i .
\]
We claim
\[
                  \Pr(X(1)=0\mid Z=z)\le G(D(z)).               \tag{5}
\]
Put \(F(t)=\sqrt\pi\,\mathbb E(|X(t)|\mid Z=z)\).
The conditional Abel identity of VARIANCE §2 gives
\(F(t)\le\sqrt t\), F nondecreasing and continuous, and
\[
 j(t)=1-\frac2\pi\int_{[0,t)}\frac{dF(s)}{\sqrt{t-s}}
\]
for almost every t, where \(j(t)\) is the conditional probability
of being frozen. By [DEVIATIONS §2](../grid/DEVIATIONS.md),
\(F(1)\ge\sqrt{1-D(z)}\). Indeed one may delete each absorbed
segment backwards by conditional Jensen, retaining the free
Gaussian convolutions of the convex absolute value.

The measure \(dF\) through t has total mass \(F(t)\). It is
stochastically later than the measure \(d\sqrt s\) stopped at
\(s=F(t)^2\), by the bound on the cumulative functions.
Integrating the increasing kernel, or its bounded truncations
first, gives
\[
 j(t)\le 1-\frac2\pi
       \int_0^{F(t)^2}\frac{ds}{2\sqrt{s(t-s)}}
       =G(1-F(t)^2/t).
\]
If there is no final active interval ending at 1 the terminal
atom vanishes by the last free convolution. Otherwise \(j(t)\)
approaches that atom as t tends up to 1 inside the last interval.
Indeed a Brownian motion starting at its left endpoint has zero
probability of a first hit exactly at 1. This proves (5).

For one final triangle the inequality is an equality. The process
is free until \(1-D(z)\) and its absolute moment is constant for
the rest of the experiment. Thus \(F(t)=\sqrt{\min(t,1-D(z))}\)
and both comparisons are equalities at the terminal limit.

## 3. Combining the triangular sections

We show
\[
          \mathbb E G(D(Z))\le R(m),
\]
strictly for more than one triangle. The function G here is not
convex on its whole domain. We use the geometry of the sections.

Take first finitely many triangles. Each \(D_i\) is supported on
\(I_i=[C_i-Ad_i,C_i+Bd_i]\). Translate the connected components
of the union of the \(I_i\) towards zero, keeping each component
intact, until their union is a single interval containing zero.
Keep any component containing zero fixed. Pack the positive
components from the left and the negative ones from the right,
in their original orders on each side. Different components
only meet at endpoints, so the expectation of G of the sum
cannot decrease, by the centered Gaussian density. Denote the
translated sum by \(\widetilde D\) and keep the notation \(I_i\)
for the translated intervals.

For any z and w in the packed support,
\[
          w-z+A\widetilde D(z)+B\widetilde D(w)
                          \le\sum_i |I_i|=(A+B)m .
\]
When \(z\le w\), the pieces of the intervals left of z cover the
charge \(A\widetilde D(z)\) in total length, and the pieces right
of w cover \(B\widetilde D(w)\). The middle is completely covered.
When \(w<z\) use \(\widetilde D\le m\) directly. Thus the interval
from the minimum of \(z-A\widetilde D(z)\) to the maximum of
\(w+B\widetilde D(w)\), over this support, has length at most
\((A+B)m\). Enclose it in \([C-Am,C+Bm]\). This means precisely
that \(\widetilde D\le(m-\tau_C)_+\) pointwise.

There is a quantitative strict gap. The enclosing interval contains
zero and lies in \([-(A+B),A+B]\), where the density of Z has a
positive minimum b. Since \(G'\ge2/\pi\), integration of the area
difference gives
\[
 R(m)-\mathbb E G(D(Z))
     \ge \frac{b(A+B)}{\pi}\Big(m^2-\sum_i d_i^2\Big).
\]
This passes to countable lists by monotone convergence and
continuity of R. Combining with (5) proves the upper bound
\(R(m)\) on the terminal atom, with equality at positive m only
for (3). A lone triangle with \(p<1\) leaves a free final interval,
and uniqueness for \(p=1\) follows from (1).

## 4. Realizing exact discrete ties

Fix \(0<m\le1\) and (3). Set \(b_*=\lfloor a/2\rfloor\) and
\(q=b_*+\lfloor kQ\rfloor\). Use families of odd g whose lists
converge to (3) and which also have
\[
          g3^q\equiv u\bmod 2^k,\qquad
          \gcd(u,6)=1,\qquad k^{-1}\log_2|u|\to r.               \tag{6}
\]
For \(0<m<1\) the target is a strict singleton in REALIZATION
§3. Its lower box construction with \(h_1=k\), excluding extra
labels as in §5 there and taking shrinking neighborhoods sufficiently
slowly, gives such families of size \(2^{(1-m+o(1))k}\).
For \(m=1\) take \(u=1\). The full triangle excludes other
positive heights by the budget.

We show exact tie convergence along **every** selection of these
shifts. Write \(b=Q_a(x)\), \(z=(b-b_*)/k\) and
\(D_j^{(k)}=Q_{a+j}(y)-Q_{a+j}(x)\).
Fix a compact interval K strictly inside the spatial projection
of the triangle, and \(s<t<1\) with
\(s>\max_{z\in K}(r+\tau_{C_m}(z))\). Consider the event
\[
  z\in K,\qquad D_j^{(k)}=0
     \ \text{at some }\lfloor ks\rfloor\le j\le\lfloor kt\rfloor .
\]
All but probability \(o(1)\) of this event results in an exact
tie at k.

To prove this, condition on b and take the first tie j at or
after \(\lfloor ks\rfloor\), requiring it by \(\lfloor kt\rfloor\).
With probability \(1-o(1)\) all first-arm released grades through k
are within \(k^{2/3}\) of half their dates by a binomial union
bound. Test this condition just at the stopped date, with common
released grade l. The interior margins as in CROSSOVER §4 give
\[
       b+l\ge q,\qquad 2^{-j}|u|3^{b+l-q}\le1.
\]
By (6) the shift for the remaining \(k-j\) steps can be replaced by
the **integer**
\[
                   d=2^{-j}u3^{b+l-q}+I'_j-I_j ,
\]
where the intercepts are those of
[DEFECT_CAPACITY §4](../grid/DEFECT_CAPACITY.md).
It differs from the true shift by a multiple of \(2^{k-j}\).
The first-tie estimate (12) there gives uniformly bounded
square-root moments for the two intercepts at this stopped date.
Thus d is tight on the retained event, in the sense that the
probability of retained prefixes with \(|d|>L\) is \(O(L^{-1/2})\).

Given the stopped prefix the future is a fresh Haar experiment
with the indicated replacement shift. For each fixed integer d
the two future counts eventually tie permanently almost surely.
Indeed (4) and (13) of DEFECT_CAPACITY imply finite expected
total launches from zero, and every nonzero excursion returns
almost surely by §2 there. Negative d exchanges the arms and
zero is immediate. Convergence of the tie probability to one is
therefore uniform on a fixed finite set of d as the remaining
horizon tends to infinity. Here \(k-j\ge (1-t)k\). Truncating d
first proves the claimed \(o(1)\) error.

The probability of a tie somewhere in the specified interval
with \(z\in K\) dominates the mean fraction of tie dates there
restricted to \(z\in K\). G14 and the clock identity in CROSSOVER
(6) give
\[
 \liminf_k P_k(g)\ \ge\
       \mathbb E\!\left[1_{\{Z\in K\}}\frac{J(t)-J(s)}{t-s}\right]
\]
where J is total frozen time in the limit. The boundary of K
is Gaussian null and the fractions are bounded. Take
\(t=(1+s)/2\) and let s increase to 1. The conditional mean
fraction tends to the terminal atom on K by §2. Exhaust the
projection by such K to conclude \(\liminf P_k(g)\ge R(m)\).
Together with (4) this proves exact convergence, hence the
same limit for every indicated shrinking window.

## 5. Rates

For the closed upper bound only the upper semicontinuity in (4)
is needed. If a closed set of probabilities has minimum \(d>0\),
every subsequential limiting list of shifts giving probabilities
there has cost at least \(R^{-1}(d)\) by §§2–3. If \(d>R(1)\)
no such sequences exist. For \(0<d\le R(1)\), the limiting
condition \(\Pr(X(1)=0)\ge d\) is closed on admissible lists
by REALIZATION §6 and the closed atom test. Apply REALIZATION (2)
to shrinking closed neighborhoods of that compact set. If the
closed set contains zero the upper bound is immediate.

For open sets use the families in §4 at each positive feasible
probability in the set. Zero is realized at exponent one by
the empty list and (4). This gives the large deviation bounds,
the maximum limit and the count (2) by comparing closed and open
tails at an interior threshold. Excluding a neighborhood of (3)
raises the minimum cost in the closed upper bound strictly by
uniqueness, compactness and lower semicontinuity.

The count ties here are for a randomized input and a fixed finite
horizon. The replacement in (6) only preserves the required parity
prefix. It need not produce equality of the original two states.

## 6. A simultaneous rate for all exponents from zero to one

The same geometry gives joint upper-tail counts for any fixed
finite collection of fractional moments and the exact tie test.
Let \(0<\rho\le1\), set \(K_\rho=\Gamma((1+\rho)/2)/\sqrt\pi\)
and write
\[
 \begin{split}
   D_{\rho,k}(g)&=1-
     \frac{\mathbb E_x|Q_{a+k}(y)-Q_{a+k}(x)|^\rho}
          {K_\rho k^{\rho/2}}, \qquad D_{0,k}(g)=P_k(g),\\
   G_\rho(v)&=\frac{\int_0^v u^{(\rho-1)/2}(1-u)^{-1/2}\,du}
                    {\int_0^1 u^{(\rho-1)/2}(1-u)^{-1/2}\,du}
           \qquad(0\le\rho\le1),\\
   L_\rho(m,C)&=\mathbb E G_\rho((m-\tau_C(Z))_+).
 \end{split}
\]
Thus \(G_0=G\), while \(G_1(v)=1-\sqrt{1-v}\) gives the
absolute-gap curve of DEVIATIONS.

For a nonempty finite set \(S\subset[0,1]\) and positive constants
\(a_\rho\) define
\[
           Y_k=\min_{\rho\in S}\frac{D_{\rho,k}}{a_\rho},
       \qquad R_S(m)=\max_C\min_{\rho\in S}
                                  \frac{L_\rho(m,C)}{a_\rho}.
\]
Then the large deviation assertion of §1 holds for \(Y_k\) with
\(R_S\) in place of R. In particular for \(0<m<1\),
\[
  \#\{g\bmod2^k\text{ odd}:\
       D_{\rho,k}(g)\ge a_\rho R_S(m)\ \text{for all }\rho\in S\}
                 =2^{(1-m+o(1))k}.                               \tag{7}
\]
Again there is exponential concentration on the single final
triangle (3), using the unique joint maximizing center in place
of \(C_m\).

**Conditional comparison.** Keep the notation \(F,j,D\) of §2.
For \(0<\rho\le1\), Itô's formula applied to the heat convolution
of \(|x|^\rho\) with variance \((\epsilon+1-t)/2\) at \(X(t)\)
gives
\[
 \frac{\mathbb E(|X(1)|^\rho\mid Z=z)}{K_\rho}
    =\frac{\rho}{2}\int_0^1 (1-j(t))(1-t)^{\rho/2-1}\,dt
    =\frac{\int_{[0,1)}(1-s)^{(\rho-1)/2}\,dF(s)}
           {\int_{[0,1)}(1-s)^{(\rho-1)/2}\,d\sqrt s}.
\]
Indeed the heat convolution at zero is
\(K_\rho(\epsilon+1-t)^{\rho/2}\). The drift lost to freezing
uses only the derivative of this expression there. Let
\(\epsilon\downarrow0\) by the integrable power kernel.
For the second equality insert the Abel expression for \(1-j\)
and interchange the nonnegative kernels. The inner integral is
a beta integral times \((1-s)^{(\rho-1)/2}\), with the constant
fixed by free Brownian motion \(F(s)=\sqrt s\).

The last integrand is nondecreasing in s. The same stochastic
comparison as in (5) bounds the numerator below by its value for
\(d\sqrt s\) stopped at \(1-D(z)\). Consequently the conditional
deficit is at most \(G_\rho(D(z))\). Equality holds for one final
triangle. For a single triangle ending before 1, strictness on
a set of positive probability follows from the strict Jensen
comparison in DEVIATIONS §2, since there \(F(1)>\sqrt{1-D(z)}\).
For \(\rho=0\) use (4)–(5).

**One center for all tests.** The construction in §3 dominates
\(D(z)\) after interval translations by a single function
\((m-\tau_C(z))_+\) independently of the test. Each \(G_\rho\)
has derivative bounded below by a positive constant, so the
strict area gap there applies to each test. For countable lists
use finite truncations and a common convergent subsequence of
the enclosing centers, which lie in \([-Bm,Am]\) since their
intervals contain zero. Hence for every limiting list the
deficits are simultaneously bounded above by \(L_\rho(m,C)\)
for one common C. The bounds are strict for all the tests if
the list has positive cost and is not a single final triangle.
In the tie case these assertions concern the upper bound by the
terminal atom. For positive exponents actual moments converge
by G14 and uniform integrability, using the second moment bound
\(\mathbb E_x(Q_{a+k}(y)-Q_{a+k}(x))^2\le k\).

Each \(L_\rho(m,C)\) for \(m>0\) is strictly increasing then
strictly decreasing in C, by the derivative test after (1)
with weight \(G_\rho'(m-t)\). Each individual maximum lies in
the same compact range. The minimum of finitely many normalized
profiles has a unique maximizing center. Indeed between any two
distinct centers with all profiles above or equal to a positive
level, every profile is strictly above the level. Also \(R_S\)
increases strictly and continuously, by the argument for (1).
For individual tests the maximizing centers are strictly decreasing
in \(\rho\). If \(\rho<\rho'\), the weight ratio is proportional
to \((m-t)^{(\rho-\rho')/2}\), strictly increasing with t.
At the center maximizing the \(\rho'\) integral, the integrand
of its derivative changes sign from negative to positive, so
this reweighting gives a strictly positive derivative.

For any prescribed center of a final triangle, §4 realizes the
tie upper bound simultaneously with all the limiting fractional
moments. Its proof uses only the full precision and the interior
margins. Thus the upper and lower arguments of §5 apply to
\(Y_k\), using the upper semicontinuous limiting terminal atom
for exponent zero and the continuous limiting moments otherwise.
All subsequential limits of the deficits are nonnegative by the
first integral above and the definition of the tie probability.
The strict comparisons and center uniqueness give the claimed
concentration. This proves (7).
