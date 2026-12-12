# The exact cost of suppressing disagreements

**PROPOSED written result.** Use [REALIZATION](REALIZATION.md),
[ABSORPTION G14](../grid/ABSORPTION.md) and
[CROSSOVER](../grid/CROSSOVER.md), with their stated dependencies.
The argument below uses the conditional Abel identity and the Gaussian
interval inequality of CROSSOVER §§4–6. No December 11 preprint
is needed.

## 1. Rate curve

Take \(T(2u)=u,\ T(2u+1)=3u+2\), binary Haar x and
\(y=x+2^a g\), with g odd and positive. Let \(Q_n\) count the odd
departures in n steps, \(a\to\infty,\ k/\sqrt a\to c\in(0,\infty)\).
For fixed g define
\[
 V_{a+k}(g)=\mathbb E_x\big[(Q_{a+k}(y)-Q_{a+k}(x))^2\big],\qquad
 D_k(g)=1-\frac{2V_{a+k}(g)}{k}.
\]
The variance here is also the expected number of disagreeing dates.
Write \(A=1/2,\ B=1/\log_2 3-1/2,\ Z\sim N(0,1/(4c^2))\).
Put \(R_c(0)=0\), and for \(0<m\le1\) define
\[
 R_c(m)=\max_Q\int_0^m \frac2\pi\sqrt{\frac{m-t}{t}}\,
                     \Pr(Q-At<Z<Q+Bt)\,dt .                       \tag{1}
\]
This is m times the maximum of \(F_{w_V}\) in CROSSOVER evaluated
at parameter \(cm\), by scaling the time, center and normal variable
by \(1/m\). The maximizer \(Q_c(m)\) in (1) is unique.
The function \(R_c\) is continuous and strictly increasing. Indeed
the kernel extended by zero increases strictly on its positive
range, and varies continuously in \(L^1\) by domination.

**Sharp bound.** For an admissible limiting triangle list \(\mu\)
of total height \(m=M(\mu)\) the limit of \(D_k\) exists and lies
in \([0,R_c(m)]\). For \(m>0\), equality at the upper endpoint holds
exactly for the single triangle
\[
                        (Q_c(m),0,m).                             \tag{2}
\]
Thus at every fixed positive cost the most effective precision
range is the initial one.

**Rate and count.** For uniformly random odd g modulo \(2^k\),
the scalar \(D_k\) satisfies a large deviation principle with
base-two logarithms as in REALIZATION (2), with rate
\[
 \mathcal I_c(d)=
 \begin{cases}
      R_c^{-1}(d)&0\le d\le R_c(1),\\
      +\infty&\text{otherwise}.
 \end{cases}                                                     \tag{3}
\]
For instance for every \(0<d<R_c(1)\),
\[
 \#\{1\le g<2^k:g\text{ odd},\ V_{a+k}(g)\le (1-d)k/2\}
               =2^{k(1-R_c^{-1}(d)+o(1))}.
\]
The shifts at the optimal exponent for a given positive deficit
concentrate near (2). This is an assertion about rare deterministic
shifts of a Haar experiment.

## 2. A conditional bound on freezing

Use the limiting difference process X of G14, with clock L and
\(J(t)=t-2L(t)\), the total time frozen up to t. Since the discrete
disagreement clock through the k steps divided by k is bounded by
one, G14 gives
\[
                     \lim D_k=\mathbb E J(1).
\]
Condition on \(Z=z\) for almost every z. The active times form a
finite union \(E_z\) of disjoint open intervals by G14. Let
\[
       f(t)=\mathbb E[|X(t)|\mid Z=z],\qquad
       j(t)=\frac d{dt}\mathbb E[J(t)\mid Z=z].
\]
The function f is continuous nondecreasing with \(f(0)=0\).
We have \(0\le j\le1\), supported up to null sets in \(E_z\).
The conditional forms of CROSSOVER (8)–(9) are
\[
   df(s)\ge\frac{1_{\{s\notin E_z\}}}{2\sqrt{\pi s}}\,ds,\qquad
   f(t)=\frac1{2\sqrt\pi}\int_0^t\frac{1-j(s)}{\sqrt{t-s}}\,ds .
\]
For the first inequality use the forward heat comparison on
each subinterval, retaining its nonnegative drift outside \(E_z\).
The lower bound for the expected smoothed second derivative still
uses the comparison starting at time zero.

Convolve the second identity once more with \(t^{-1/2}\).
By the beta integral and integration against \(df\) this gives
\[
     2\int_{[0,t]}\sqrt{t-s}\,df(s)
              = \frac{\sqrt\pi}{2}\int_0^t (1-j(s))\,ds .
\]
Differentiating almost everywhere, justified also by Tonelli
applied to the nonnegative derivative kernel, yields
\[
 j(t)=1-\frac{2}{\sqrt\pi}\int_{[0,t)}\frac{df(s)}{\sqrt{t-s}}
      \ \le\ \frac1\pi\int_{E_z\cap(0,t)}\frac{ds}{\sqrt{s(t-s)}} .
                                                               \tag{4}
\]
Here the full integral over \((0,t)\) equals \(\pi\).

## 3. Packing the future times

Order the triangles by increasing \(p_i\), resolving ties by
enumeration. Write
\[
    d_i=p_i-r_i,\qquad S_i=\sum_{j\prec i}d_j,\qquad
    C_i=Q_i-Ar_i .
\]
By (1) in REALIZATION, \(S_i\le r_i\), also for infinite lists by
taking finite subsums. The intervals \((S_i,S_i+d_i)\) have
disjoint interiors in \([0,m]\).

Integrate (4) over \(t\in E_z\) and interchange s and t. For s
in the active interval of triangle i, put \(y=s-r_i\). The
active times after s have total length at most
\[
         p_i-s+\sum_{j\succ i}d_j=m-S_i-y .
\]
Indeed any earlier triangle ends by \(p_i\), and its active
interval cannot overlap the current one. Thus it cannot be active
after s. Since \(1/\sqrt{t-s}\) decreases with t, integrating it
over those future times gives at most \(2\sqrt{m-S_i-y}\).
Also \(s\ge S_i+y\). Average over Z to obtain
\[
 \mathbb E J(1)\le
 \sum_i\int_0^{d_i}\frac2\pi\sqrt{\frac{m-S_i-y}{S_i+y}}\,
                   \Pr(C_i-Ay<Z<C_i+By)\,dy .                     \tag{5}
\]

After scaling by m the terms in (5) are bounded by m times
the interval maxima of CROSSOVER §5 for parameter \(cm\),
on the corresponding packed intervals in \([0,1]\). By its
strict merging inequality (11) and §6 the sum is at most
\(R_c(m)\), strictly less for multiple triangles. In the
countable case split at an interior endpoint of one packed
interval and use finite subsums on each side before the final
strict merge. For a single triangle with \(r_i>0\) the estimate
\(s\ge S_i+y\) is strict on a set of positive area in (5).

For a single triangle with \(r=0,p=m\), every nonempty active
interval at z has form \((\tau,m)\). The process is free until
\(\tau\), then its absolute first moment is constant up to m.
Consequently the bound on \(df\) is exact through m, (4) is exact
on the active interval, and (5) is an equality. Uniqueness of
the maximizing center in (1) proves (2).

## 4. Contraction to the variance

The rate principle of REALIZATION §6 passes to the bounded continuous
clock statistic \(1-2\mathbb E L(1)\) by taking inverse images of
closed and open sets. The terminal clock always lies in \([0,1]\),
so one may clip the evaluation to this interval before integration.
The least possible cost for deficit d is (3) by the sharp bound
and realization of (2). The empty list realizes zero. Applying the
bounds to \(D_k\ge d\) and \(D_k>d\) and using continuity gives the
count stated in §1 for interior d.

More precisely for an interior threshold d, imposing also that the
list stay outside any fixed open neighborhood of (2), with
\(m=R_c^{-1}(d)\), costs a strictly larger exponent in probability.
Otherwise compactness, lower semicontinuity of M and continuity of
the limiting process law would give a second minimizing list. The
upper bound follows as in REALIZATION §6 by restricting to limiting
lists satisfying both closed conditions.

## 5. Other weights and the characteristic function

There is a family of exact rate curves with the same initial
precision range. Take a continuous nondecreasing weight w on
\([0,1]\), positive for \(t>0\), such that \(w(t)/\sqrt t\) is
nonincreasing there. This includes \(w(t)=t^\alpha\) for
\(0\le\alpha\le1/2\). Let \(B_j\) indicate a disagreement of
parities at date \(a+j\) and replace \(D_k\) by
\[
        \frac1k\sum_{j=0}^{k-1} w(j/k)\big(1-2\mathbb E_x B_j\big).
\]
The sharp bound, unique optimal triangle, rate and interior tail
counts of §1 hold with (1) replaced by
\[
 \begin{split}
 R_{c,w}(m)&=\max_Q\int_0^m W_m(s)\Pr(Q-As<Z<Q+Bs)\,ds,\\
 W_m(s)&=\frac1{\pi\sqrt s}\int_0^{m-s}
                                 \frac{w(s+u)}{\sqrt u}\,du .
 \end{split}                                                     \tag{6}
\]
Use the maximizing center of (6) in (2).

Indeed the limiting functional is \(\mathbb E\int w\,dJ\)
by clock convergence and continuity of w. For fixed \(s>0\),
\(w(s+u)/\sqrt u\) decreases in u. For fixed \(u>0\),
\(w(s+u)/\sqrt s\) decreases strictly in s, since it is
\(w(s+u)/\sqrt{s+u}\) times \(\sqrt{1+u/s}\). Thus the
two packing steps after (4) still hold. First decrease s to
\(S_i+y\) while keeping the actual positive lags u fixed,
then move those lags down to fill \((0,m-S_i-y)\).
This avoids evaluating w beyond 1 and gives (5) with
\(W_m(S_i+y)\) in place of its kernel. The bound is strict
for one triangle with \(r_i>0\). The same argument shows
\(W_m\) is decreasing in s. Its ratio to the variance kernel
is nondecreasing, since it equals
\[
            \frac12\int_0^1 w(s+(m-s)v)\,\frac{dv}{\sqrt v}.
\]

For clarity, these two properties suffice for the strict
interval inequality in CROSSOVER §5 after scaling by m.
The bound on maximizing centers uses only a decreasing weight.
The translation and Jensen steps in (13) use an upper bound
on the ratio of an earlier weight to the weight at the cut.
The lower bound on the gain in (14) uses a lower bound on
the ratio of a later weight to the weight at the cut. Both
bounds for the variance weight therefore still hold here.
All other constants in that comparison are unchanged. The
uniqueness test by differentiation is valid for every positive
integrable weight. This gives the same merging and rigidity
conclusions. The kernels in (6), extended by zero, increase
strictly with m on their positive range and are bounded by a
constant times \(s^{-1/2}\). Thus the rate inversion and
concentration arguments apply as before.

In particular, for any \(0<|\xi|\le\sqrt2\) the statistic
\[
      \mathbb E_x\cos\!\left(\xi\,
          \frac{Q_{a+k}(y)-Q_{a+k}(x)}{\sqrt k}\right)
                         -e^{-\xi^2/4}
\]
has exactly this rate for
\(w(t)=\lambda e^{-\lambda(1-t)}\), \(\lambda=\xi^2/4\).
Indeed in the G14 limit apply Itô's formula to
\(e^{-\lambda(1-t)}\cos(\xi X(t))\).
Since \(d[X]=(dt-dJ)/2\) and \(dJ\) is supported at zero,
the drift is \(w(t)\,dJ(t)\). The required weight condition
holds since \(\lambda\le1/2\), and the observable of the
terminal gap is bounded and continuous.
