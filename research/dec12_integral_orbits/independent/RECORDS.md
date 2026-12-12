# Record times and a hierarchy of binary windows for strict bridges

**Proposed written theorem.** The exact flat estimate of
[BINARY](BINARY.md) on a band of slopes improves the bound for
every strict bridge, even when the slope is far outside that
band. We give the transport inequality and explicit constants.

Use \(a=\log2,\ b=\log3,\ \alpha=a/b\), natural logs and
binary entropy h. Fix \(1/2<\theta<\alpha\) and put
\(L=1-\theta/\alpha\). A bridge family of length n consists
of physical shortcut words with one common terminal trit,
one common grade \(Q_n=\theta n+o(n)\) and
\[
                   Q_j\ge\theta j-o(n)
             \qquad(0\le j\le n)                                 \tag{1}
\]
uniformly. Let E be the supremum of upper limiting log
cardinalities per step over all such families.

For \(1/2<x\le0.5435\) put
\[
 \begin{split}
 I(r)&=a-h(r),\qquad G_0=I(\alpha)/a,\qquad
 D=\frac1b\log\frac{x}{1-x},\\
 A&=\frac{I(x)}a+D(1-x/\alpha),\qquad
 z=1-A/G_0,\qquad
 c_x(\theta)=\frac{A-D L}{1-z(1-L)} .
 \end{split}
\]
Then
\[
                    \boxed{E<a L(1-c_x(\theta)).}                \tag{2}
\]
The specific x may be selected separately for each target
slope. The estimate is useful when \(c_x(\theta)>0\).

Here are some values, rounded. In the last column p solves
\(C_p(\theta)=a L(1-c_x(\theta))\) on \((1/2,\theta)\),
with \(C_p(r)=-r\log(3p)-(1-r)\log(1-p)\).
The strict inverse pressure conclusion of
[MIXTURES §6](MIXTURES.md) applies through a neighborhood
of each displayed p, by the same renewal argument. That
pressure conclusion uses the external inputs specified
there. The bridge estimate (2) itself uses BINARY and the
elementary arguments below.

| \(\theta\) | x | right side of (2) | p |
|---:|---:|---:|---:|
| .520 | .5140 | .12149309 | .50543436 |
| .539 | .5230 | .10010956 | .50616371 |
| .548 | .5262 | .09001647 | .50606627 |
| .556 | .5290 | .08108075 | .50583002 |
| .580 | .5361 | .05454339 | .50453022 |
| .600 | .5412 | .03280805 | .50297358 |
| .610 | .5435 | .02208831 | .50207728 |
| .620 | .5435 | .01147441 | .50111592 |
| .625 | .5435 | .00620856 | .50061339 |

## 1. A resource measured at records

Take an extremal sequence, which exists by diagonal choice.
Pigeonhole the cumulative grades at a grid of \(O(\sqrt n)\)
cuts of mesh \(O(\sqrt n)\), costing \(\exp(o(n))\).
After extraction,
\(Q_{\lfloor nt\rfloor}/n\to q(t)\) uniformly for the words
and \(t\in[0,1]\). The limit q is 1-Lipschitz, nondecreasing,
and satisfies \(q(t)\ge\theta t,\ q(1)=\theta\).
Lift each terminal to a single sufficiently large integer
and sample the remaining family uniformly. Denote the word
by W and the integer states by \(X_i\). Define, with the
subscripts on W denoting fractional times rounded down,
\[
 B(t)=\lim_{n\to\infty}
      \frac{H(W_{[0,t)}\mid X_{\lfloor nt\rfloor})}{a n}.
\]
The suffix at t determines the state there by inversion
from the common terminal, and the state determines that
suffix by forward iteration. Thus normalized conditional
entropies on \([s,t)\) given the state at t equal the
differences of the displayed expressions before the limit.
The functions converge uniformly after passing to a
subsequence, since these differences are between zero and
\(t-s+1/n\). In particular \(a B(1)=E\).

Use
\[
   R(t)=t-q(t)/\alpha,\qquad
   \mu(t)=\max_{0\le u\le t} R(u),\qquad
   \nu(t)=\mu(t)-B(t),\qquad w(t)=\mu'(t).
\]
We have \(0\le\mu(t)\le Lt,\ \mu(1)=L,\ 0\le w\le1\)
almost everywhere for the derivative. At a record date s,
meaning \(R(s)=\mu(s)\), the real-width formula
[MIXTURES (6)](MIXTURES.md) gives the following on
\([s,t)\), at a fixed terminal state and fixed segment grade.
The sources are in one interval of length
\[
             \exp\{an(\mu(t)-\mu(s))+o(n)\}.
\]
Indeed the partial logarithms of the inverse slope divided
by \(an\) are \(R(u)-R(s)+o(1)\) on that segment. Conditioning
on the grade costs at most \(\log(n+1)\), negligible here.

Thus \(B(t)-B(s)\le\mu(t)-\mu(s)\). This extends to all s
by taking the previous record at the same value of \(\mu\),
if necessary. Both B and \(\nu\) are nondecreasing and
1-Lipschitz and are constant on every plateau of \(\mu\).
In particular reverse branching has zero rate on every
excursion below a record, including the recovery.

## 2. Two lower bounds for the deficit

Define functions on \([0,1]\) using
\(r=\alpha(1-w)\). Write U for the right side in
[BINARY (1)](BINARY.md).
\[
 \begin{split}
 G(w)&=1-h(\max(1/2,r))/a,\\
 F(w)&=\begin{cases}
   w-U(r)/a & 1/2\le r<\alpha,\\
   0 & r=\alpha\text{ or }r<1/2 .
 \end{cases}
 \end{split}
\]
The first bound is local,
\[
                        \nu'(t)\ge F(w(t))\quad\text{a.e.}       \tag{3}
\]
Only \(w>0\) and \(r\ge1/2\) need proof. At common points
of differentiability of q, \(\mu,B\) with \(w>0\), we have
\(R=\mu\) and \(q'=r\). On sufficiently short intervals from
that date, the q profile differs from the linear profile of
slope r by o(length) uniformly. Taking a diagonal sequence
of such intervals at n sufficiently large therefore gives
flat words, for this derivative r. The conditional entropies
are bounded by the log sizes at a fixed endpoint and grade,
plus at most \(\log(n+1)\) for the grade. Apply BINARY,
choosing n at each stage so this logarithm and all profile
and entropy errors are negligible relative to the segment
length in steps. This proves (3).

The second bound uses **all intervals**. Set
\(\ell=\mu(t)-\mu(s)\). Then
\[
          \boxed{\nu(t)-\nu(s)\ \ge\
                      \int_s^{s+\ell} G(w(u))\,du .}            \tag{4}
\]
First suppose s is a record. Use the width in §1. Given
the first \(\lfloor n\ell\rfloor\) physical bits of the
segment, its source is specified modulo the corresponding
power of two. Only \(\exp(o(n))\) sources per grade and
terminal state remain. Consequently
\[
       a[B(t)-B(s)]\le \int_s^{s+\ell} h(q'(u))\,du .
\]
For this entropy estimate, partition the displayed window
into finitely many intervals, bound the count in each by
the binomial estimate from its limiting grade, then refine.
The averages of \(q'\) on the shrinking cells converge to it
almost everywhere and h is continuous and bounded.

On the record set, \(w=1-q'/\alpha\) almost everywhere.
On every complementary excursion in the window,
the average of \(q'\) is \(\alpha\). A final partial
excursion has average at least \(\alpha\).
By concavity the integral of \(1-h(q')/a\) on each such
portion is at least its length times \(G(0)\). These are
countably many disjoint open intervals. This proves (4)
from a record. For s inside an excursion let \(s_0\) be
its left endpoint. The values of \(\mu,\nu\) are unchanged.
Moving the window start from \(s_0\) to s cannot increase
the integral, since \(G(0)\) is the global maximum and
\(w=0\) between them. This proves (4) in full.

## 3. An affine minorant

For the constants of (2),
\[
     0<z<1,\quad A,D>0,\quad
      (1-z)G(w)+z F(w)\ge A-Dw .                                 \tag{5}
\]
The only equality dates in this scalar inequality are
\(w=0\) and \(w=v:=1-x/\alpha\). Also
\[
                           G(v)/v<G_0 .                          \tag{6}
\]
To verify these assertions, put \(r_0=3^{-r_0}\),
\(w_0=1-r_0/\alpha\). On \(w\ge w_0\) the two functions
F and G coincide and the line is the tangent to G at v.
The clipped G is convex and strictly convex before the
clipping point, so equality there requires \(w=v\).
At zero the line agrees with \((1-z)G_0\).
For \(r_0<r<\alpha\) the unnormalized second derivatives
with respect to r are
\[
   (aG)''=\frac1{r(1-r)},\qquad
   (aF)''=-\frac{2b\,3^r}{3^r-1}
           -\frac{(1-r)b^2\,3^r}{(3^r-1)^2}.
\]
Their respective bounds from above are
\(1/[\alpha(1-\alpha)]\) and
\(-4b-2(1-\alpha)b^2\).
Thus \((1-z)G+z F\) is concave on \([0,w_0]\)
provided
\[
           z\ge[1+\alpha(1-\alpha)
                      (4b+2(1-\alpha)b^2)]^{-1}.
\]
The right side is below .449. The intercept A is increasing
in x on the given range and starts at zero. At \(x=.5435\)
we have \(.4510<z<.4512\) and \(G(v)/v<.0395\);
the latter ratio is increasing and \(G_0>.0500\).
Also \(r_0>.5478\). These numerical inequalities follow
for instance by the interval comparisons in
[check_records.py](check_records.py).
The chord on \([0,w_0]\) now proves (5), strictly in the
interior because the tangent inequality is strict at \(w_0\).

## 4. Geometric averaging at successive windows

Start at \(s_0=0\), put
\(d_j=L-\mu(s_j),\ s_{j+1}=s_j+d_j\), and let
\(J_j=[s_j,s_{j+1}]\). These intervals cover the full unit
interval up to endpoints. Indeed
\[
 L(1-s_j)\le d_j\le 1-s_j,\qquad
 s_j\ge1-(1-L)^j,\qquad
 d_j-d_{j+1}=\int_{J_j}w.
\]
Allow zero lengths after reaching 1.
Apply (4) from \(s_j\) through 1, and (3) on all earlier
intervals. The result is
\[
           \nu(1)\ \ge\
       \sum_{i<j}\int_{J_i} F(w)+\int_{J_j} G(w).
\]
Average these estimates with the probability weights
\((1-z)z^j\). By (5) this yields
\[
 \begin{split}
 \nu(1)&\ge \sum_{j\ge0}z^j
              \int_{J_j}[(1-z)G(w)+z F(w)]\\
       &\ge \sum_{j\ge0}z^j\big[(A-D)d_j+D d_{j+1}\big]\\
       &=(A-D+D/z)\sum_{j\ge0}z^j d_j-DL/z .
 \end{split}
\]
The coefficient of the series is positive. Since
\(s_j\ge1-(1-L)^j\), summation by parts gives
\(\sum z^j d_j\ge L/[1-z(1-L)]\).
Substitution gives \(\nu(1)\ge L c_x(\theta)\).

Equality would force equality in (3) almost everywhere
and in (5) almost everywhere along the profile, as all
the averaging weights are positive. Thus w takes only
the values \(0,v\), and \(\nu=(G(v)/v)\mu\).
For every \(s<1\), the terminal resource
\(L-\mu(s)\ge L(1-s)\) is positive. By continuity every
sufficiently short length \(\ell>0\) equals
\(\mu(t)-\mu(s)\) for some \(t\ge s\).
Consequently (4) gives \(G(w)\le G(v)/v\) almost
everywhere by differentiation. This excludes \(w=0\) by
(6). If \(w=v\) almost everywhere, then
\(L=v\) and \(\nu(1)=G(v)\), strictly greater than
\(L c_x(\theta)=v G(v)/[1-z(1-v)]\). This too is impossible.
Finally \(E=a(L-\nu(1))\), proving (2).

This proof excludes the extremal profile of the affine
relaxation. It gives no quantitative size for that final
strictness. Neither a bound at pressure above the displayed
range nor a descent result for all individual starts follows.


## 5. Finite form of the geometric comparison

[Records.lean](Records.lean) checks the algebra of the
following alternative to summation by parts. Put
\(u_j=1-s_j,\ y_j=\nu(1)-\nu(s_j)\). The bounds (3) and
(4) give
\[
 y_j\ge\int_{J_j}F+y_{j+1},\qquad y_j\ge\int_{J_j}G .
\]
Combining with (5) gives
\(y_j\ge(A-D)d_j+D d_{j+1}+z y_{j+1}\).
For \(B_*=1-z+z L\) put
\[
  R_j=z B_* y_j-[z A+(1-z)D] L u_j+D B_* d_j .
\]
Then \(R_j\ge z R_{j+1}\) by \(d_j\ge L u_j\) and
\(u_{j+1}=u_j-d_j\).
The checked iteration gives
\(z[B_* y_0-L(A-D L)]\ge z^n R_n\).
The right side tends to zero since all quantities in the
residual are bounded and \(0<z<1\).
