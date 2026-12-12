# A ballot ending with exactly one extra odd step

**PROPOSED, source-qualified written theorem.** This gives a thinner
finite test and an obstruction to solving it by counting the initial
words only. It uses the coarse record inputs of
[PR 231, RC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
via [SMALL_DRIFT §§1–4](SMALL_DRIFT.md). It does not need the
progression comparison or a Brownian functional limit.

Write \(T(2x)=x,\ T(2x+1)=3x+2\) on positive integers.
Let \(Q_j(x)\) count odd departures in j steps and put
\[
 R_j=2Q_j-j,\qquad D_j=22j-35Q_j=(9j-35R_j)/2,\qquad
 \nu=\tfrac12\log(4/3),\quad a=\log2/\nu\in(4,5).
\]
Here a unit means a positive integer prime to three.

## 1. A finite test

In \(2^m\le x<2^{m+1}\) keep units x only. Run through \(10m\)
steps and let s be the **first** maximum date of D on \([0,10m]\).
Put \(y=T^s x\). Define \(J_m\) by all the following conditions.

1. The path avoids 4 through \(10m\) steps.
2. \(4m\le s\le5m\) and \(3\le y\le m\).
3. \(R_j>0\) at each \(1\le j\le s\) and **\(R_s=1\)**.

Let \(d_E\) denote the ordinary natural density of starts never
reaching 1. There are absolute positive constants \(c_1,c_2\) such
that, for integer \(M\to\infty\),
\[
 \boxed{\displaystyle
 c_1 d_E\le
 \liminf \sqrt M \sum_{M\le m<2M}2^{-m}|J_m|
 \le
 \limsup \sqrt M \sum_{M\le m<2M}2^{-m}|J_m|
 \le c_2 d_E.}                                                    \tag{1}
\]
In particular an upper bound \(o(M^{-1/2})\) on the sum on even
one unbounded sequence of M implies universal convergence. The
average count scale per octave, after division by the octave size,
is \(M^{-3/2}\). No individual-octave lower bound follows.
Each retained x passes the test in [OCTAVE (1)](OCTAVE.md)
because \(R_{s+j}\ge R_s+9j/35\) through the horizon.

The linear cutoff \(y\le m\) in condition 2 may be replaced by
\(y\le f(m)\) for **any** function \(3\le f(m)\le m\) tending
to infinity. More generally, fix any unit \(y\ge3\) in advance
and drop the test after reaching y. On its own the strict word
condition ending at that particular y occurs on the **full**
\(M^{-3/2}\) averaged scale, with constants comparable to \(1/y\).
This includes **\(y=4\)**. Thus it would be incorrect to try
to save a factor uniformly merely by requiring a ballot word
realized at the small target. The open issue is the later trajectory.

## 2. First passage in reversed time

Use the backward chain of SMALL_DRIFT, from any fixed unit \(y\ge3\).
A backward edge goes to the previous strict D record z and has
probability \(y\lambda_z/(z\lambda_y)\). Write \(L_i\) for elapsed
raw duration and \(W_i\) for the sum of \(j-2Q_j\) along the i
reversed edges. Let
\[
       \rho=\inf\{i\ge1:W_i<0\},\qquad
       L=L_\rho,\quad U=-W_\rho,\quad X_*=Y_\rho .
\]
The a.s. finiteness and uniform exponential tail for U, and
\(\Pr_y(L>N)\ll N^{-1/2}\), come from SMALL_DRIFT (9)–(10).
With its correctors \(c_y,d_y\) and coefficient \(H_y\) in (12),
for fixed \(0<p<q<\infty\),
\[
 \lim_{N\to\infty}\sqrt N\,\Pr_y(pN<L\le qN)
            =H_y\sqrt{2/\pi}\,(p^{-1/2}-q^{-1/2}).                 \tag{2}
\]
In particular \(H_y\) is bounded above and below by positive
absolute constants.

To prove (2) take small \(r>0,\ b=\log\cosh r\) and
\(h_r(y)=1-r c_y+r^2d_y/2\). The one-step defect in
\(e^{-rW_i-bL_i}h_r(Y_i)\), divided by the incoming exponential,
is \(O(r^3)\) by SMALL_DRIFT (7) and the exponential duration
bound. Until the hit the incoming exponential is at most
\(e^{-bi}\) at index i. As \(\Pr(\rho>i)\ll(1+i)^{-1/2}\),
summing the expected stopped defects costs \(O(r^3/\sqrt b)=O(r^2)\).
Pass to the hit by boundedness before the hit and the exponential
undershoot bound there. This gives
\[
 \mathbb E_y[e^{rU-bL}h_r(X_*)]=1-r c_y+O(r^2),\qquad
 1-\mathbb E_y e^{-bL}=rH_y+o(r)
\]
by dominated convergence, since \(H_y=c_y+\mathbb E_y[U-c_{X_*}]\).

For an explicit passage to (2), put
\(\mu_N=\sqrt N\,{\cal L}_y(L/N)\). For every \(t>0\),
\[
       \int(1-e^{-tu})\,d\mu_N(u)\to H_y\sqrt{2t}.
\]
The right side is the same integral against
\(d\mu(u)=H_y u^{-3/2}du/\sqrt{2\pi}\) by integration by parts.
The finite measures \((1-e^{-u})d\mu_N\) pushed to \([0,1]\) by
\(v=e^{-u}\) converge on all polynomial moments by subtraction
of these limits, including the total mass. Polynomial approximation
gives weak convergence, and removal of the factor on the stated
interval proves (2).

We also need a bound on a large undershoot **jointly** with late
passage. There exist absolute constants \(C,\eta>0\) such that
\[
          \Pr_y(L>N,\ U>B)
               \le C N^{-1/2}e^{-\eta B}+Ce^{-\eta N}
                  \quad(N\ge1,\ B\ge0).                           \tag{3}
\]
Stop at the first index i with \(L_i>N/2\). If \(i<\rho\), the
probability to have reached this point alive is \(O(N^{-1/2})\)
and SMALL_DRIFT (9) is uniform from the current height. If
\(i=\rho,\ L>N\), one of at most \(1+N/2\) candidate edges had
length exceeding \(N/2\). This gives the second term after reducing
the exponent.

## 3. The arithmetic meaning of undershoot one

Fix \(y\ge3\) a unit. For the moment make no assumption about
its own trajectory. Consider all unit x in the strict D cone \(A_y\),
so the endpoint y at date s is a strict D record. Its earlier
strict D records determine a unique reversed chain prefix from y
to x. Along that path the reversed W at the record corresponding
to forward date j is \(R_j(x)-R_s(x)\). The prefix ends in first
passage exactly when \(R_s>0\) and every strictly intermediate
D record satisfies \(R_j\ge R_s\). The last condition concerns
only strict D records. Every individual chain prefix has weight
\(y\lambda_x/(x\lambda_y)\).

In the case \(R_s=1\) first passage is equivalent to
\(R_j>0\) at every \(1\le j\le s\). To see this, between two
consecutive strict records, if j is d positive steps after the
earlier one at i and before the later one, then
\(D_j-D_i\le0\) and \(R_j-R_i\ge9d/35>0\).
This includes the first interval starting at date zero.
Conversely the strict ballot makes every intermediate record
value at least one. If a path with \(s\ge5\) satisfies the strict
ballot and \(R_s=1\), the endpoint is automatically a strict
D record. For \(1\le j<s\),
\[
              2(D_s-D_j)=9(s-j)+35(R_j-1)>0,
\]
and \(2D_s=9s-35>0\). In particular, summing over any chosen
set of lengths \({\cal I}\subseteq\{5,6,\ldots\}\),
\[
   \sum_{\substack{3\nmid x,\ T^s x=y,\ s\in{\cal I}\\
                   R_j(x)>0\ (1\le j\le s),\ R_s(x)=1}}
                       \frac{\lambda_x}{x}
       =\frac{\lambda_y}y\Pr_y(L\in{\cal I},U=1).                 \tag{4}
\]
Each x occurs only once by the RC strict-record uniqueness.

A possible difficulty is that (2) includes larger undershoots.
The raw update resolves this at the level of two-sided bounds.
For any fixed \(0<p<q\),
\[
        \Pr_y(pN<L\le qN,\ U=1)\asymp_{p,q}N^{-1/2}                 \tag{5}
\]
as \(N\to\infty\), with comparison constants independent of y
and onset allowed to depend on y. The upper bound follows from
the L tail. For the lower bound choose a closed inner interval
of positive length in \((p,q)\), and bound U by a sufficiently
large fixed integer B. By (2)–(3) these prefixes still have
mass \(\gg_{p,q} N^{-1/2}\).

Take such a prefix arriving at x with \(R_s=U\). Take the **last** time \(d'\) with \(R_{d'}=U-1\) before date s,
allowing \(d'=0\). This exists by unit steps. Between the first
positive D record and s, R is at least U by the first-passage
condition and the between-record inequality above. Thus \(d'\)
is before the first positive D record and
\(9d'/35\le U-1\). With \(x'=T^{d'}x\) the remaining trajectory
has strictly positive odd excess ending at one, in time \(s-d'\).
It stays within the larger length window for large N. The new
start is a unit. For \(0\le d'\le 35B/9\) there are at most
\(\sum_{j\le 35B/9}2^j\) possible preimages of each \(x'\), and
\(x'\le 2^{d'}x\) gives the required lower comparison on
\(\lambda_{x'}/x'\) using the uniform unit bounds on \(\lambda\).
Summing these comparisons and applying (4) proves (5).

## 4. The cutoff in the ordinary test

With \(b(y)\) the first time y hits 4 or infinity, put
\[
 C=\{y\ge3:D_j(y)\le0\text{ for all }1\le j\le b(y)\},\qquad
 C_E=C\cap E .
\]
This is the coarse terminal set of FINITE_CLOCK §1. The reciprocal
sum over C converges and
\(\sum_{y\in C_E}\lambda_y/y=\nu d_E\).

For all sufficiently large m a source passing conditions 1–2
of §1 must have \(y\in C\). Indeed if a first positive D record
from y occurred at \(l\le b(y)\) it would end at a state at least
3 and by RC §1 give
\[
                y\ge 3c_0e^{\gamma l},\qquad
                \gamma=\log2-(22/35)\log3>0 .
\]
Thus \(l=O(\log(2m))\) since \(y\le m\). This is within the
remaining \(10m-s\ge5m\) steps, contradicting the observed maximum.
For \(y\in C\), the requirement of no visit to 4 through the
horizon is simply \(b(y)>10m-s\), and the maximum condition then
holds automatically for a strict D record reaching y. In
particular for any fixed convergent y the contribution is
eventually zero. This is not a uniform claim over all y.

For the upper bound in (1) replace \(2^{-m}\) on each tested
source by its comparable \(\lambda_x/x\). For fixed y the possible
lengths lie in \([4M,10M]\). Formula (4) and the uniform tail bound
give \(O(\lambda_y/(y\sqrt M))\). The summable bound on C justifies
discarding the convergent contributions in the limit, and the
remaining sum proves the upper estimate.

For the lower bound take any fixed unit \(y\in C_E\) and lengths
in \([1.2aM,1.8aM]\). The strict D affine estimate gives, for
\(R_s=1\) and \(T^s x=y\),
\[
                    \log x=\log y+\nu s-(\log3)/2+O(1).
\]
Hence the associated octave index m satisfies \(M\le m<2M\),
\(4m\le s\le5m\), and eventually \(y\le f(m)\) even with the
optional smaller cutoff. Every such source in (4) passes all
tests, and (5) gives a contribution \(\gg\lambda_y/(y\sqrt M)\).
Distinct y give disjoint sources by uniqueness of the observed
maximum. Take any finite subcollection and then exhaust \(C_E\).
This proves (1). The very same calculation without the post-y
tests proves the fixed-target assertion of §1 using (4)–(5),
with no future assumption on y.

## 5. A related exact limit

There is an exact version if one retains the weights and larger
undershoots. Keep conditions 1–2 and replace condition 3 by
\(R_s>0\) and \(R_j\ge R_s\) at every strictly intermediate
D record. Call the resulting set \(I_m\). Then
\[
 \lim_{M\to\infty}\sqrt M\sum_{M\le m<2M}
                      \sum_{x\in I_m}\frac{\lambda_x}{x}
   =\sqrt{\frac{2}{\pi a}}\left(1-\frac1{\sqrt2}\right)
                       \sum_{y\in C_E}\frac{\lambda_y H_y}{y}.     \tag{6}
\]
For fixed y, (3) discards \(U>\sqrt M\) at negligible cost on the
length range under consideration. On smaller U the height formula
is now \(\log x=\log y+\nu s-(\log3)U/2+O(1)\), so \(s=am+O_y(\sqrt M)\).
For each fixed failing unit y, the octave window therefore lies
between length windows with endpoints \((a\pm\epsilon)M\) and
\((2a\mp\epsilon)M\), using inner and outer choices respectively,
with \(4m\le s\le5m\) automatic there for sufficiently large M
and small \(\epsilon\). Use (2), let \(\epsilon\downarrow0\),
and sum by the same domination as in §4. This yields (6).
The finite unweighted criterion (1) avoids any need to evaluate
\(\lambda_x\) or \(H_y\) in an experiment.
