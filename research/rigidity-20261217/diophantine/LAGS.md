# Concentration of every window count on a positive cycle

**PROPOSED written results.** They use [Ratios](RATIOS.md) and
an elementary bound for two logarithms recalled below.

Use binary logarithms and \(\gamma=\log 3\).
Consider a primitive positive cycle on the odd clock,
\[
  2^{a_i}x_{i+1}=3x_i+c,\qquad
  A_{i,h}=\sum_{0\le t<h}a_{i+t},\quad
  A=A_{i,p},\quad \rho=A/p .
\]
Here p is the least odd period, \(a_i\ge1\), \(x_i\) are odd,
\(s=\min x_i\), \(R=\log s\) and
\[
                       1\le c\le s^{1/100},\qquad c\text{ odd}.
\]
In particular the ordinary map is allowed. All claims are
uniform for sufficiently large s. A positive rational cycle of
the ordinary odd map with common odd denominator c and least
numerator s obeys the conclusions whenever the displayed bound
on c holds, by clearing the denominator.

For \(1\le h<p\) let
\[
          D_h=h\rho-\min_i A_{i,h},\qquad
          D'_h=\max_i A_{i,h}-h\rho .
\]

* **No spread hypothesis.** Uniformly for every h,
  \[
       \boxed{\quad
       \min(D_h,D'_h)\gg
       \frac{1}{R}\left(\frac{\log R}{\log\log R}\right)^{1/3}.
       \quad}                                                     \tag{1}
  \]
  The December 13 [Lag][lag] gives order \(1/R^2\) in general
  and \(1/R\) for bounded spread. The first gain here is already
  elementary counting. Walk farther along the lag from a minimum
  and allow repeated positions. To go beyond \(1/R\), also
  translate the walk by many consecutive dates. This creates a
  two-dimensional array whose angular repetitions can be
  controlled.
* **With low states.** For \(H\ge R\) put
  \[
    P_H=\frac1p\#\{i:\log x_i\le H\},\qquad
    J=\frac{R}{\log(2H/R)}.
  \]
  Then, for every h and every integer b with
  \(|h\rho-b|\ge s^{-1/400}\),
  \[
       \boxed{\quad
       \frac1p\#\{i:A_{i,h}\ne b\}
               \gg \frac JH\big(P_H-s^{-1/500}\big).
       \quad}                                                     \tag{2}
  \]
  This charges only the **number** of discrepancies. Their
  sizes may be arbitrarily large. In particular, if a fixed
  positive fraction of the states lie below \(s^{B}\) for
  some fixed B, both \(D_h,D'_h\) are bounded away from zero
  uniformly in h. The counts b giving the two extrema are
  outside the exception in (2) by (1). There is no bound on
  the remaining states.
* **Locally.** Put \(T=\lceil6H\rceil+1\). For some absolute
  \(\eta>0\), whenever \(s^{-1/400}\le |h\rho-b|\le H\),
  at most \(p s^{-1/500}\) indices i satisfy all three tests
  \[
       \log x_i\le H,\qquad A_{i,h}=b,\qquad
       \#\{0\le t<T:A_{i+t,h}\ne b\}\le\eta J.                \tag{3}
  \]
  Thus with \(H=O(R)\) a matched count must give way to a
  positive density of discrepancies in this short window,
  outside a power-saving fraction of starts. The bounds are
  uniform in the lag and the count. They do not assert a
  common exceptional set of indices. There is also a shortcut
  version in §5.

Neither the size nor the occurrence of a nontrivial ordinary
cycle is decided by these bounds.

## 1. The correction and the angular grid

Write \(\epsilon=A-p\gamma\). We will use
\[
 \epsilon=\sum_{i=0}^{p-1}\log(1+c/(3x_i))\le s^{-1/100}.          \tag{4}
\]
For this, consider the shortcut cycle
\(2y_{t+1}=3^{e_t}y_t+ce_t\), \(e_t=y_t\bmod2\).
It has A distinct states, its odd states being the given cycle.
Two states with the same first l shortcut bits are congruent
modulo \(2^l\) by the affine recurrence. Thus in the shell
\([2^l,2^{l+1})\), at most \(2^{H_2(3/5)l}\) states have more
than \(3l/5\) odd bits in those steps, by the binary entropy bound.
For the others the l-step images are distinct and at most
\((2+c)3^{3l/5}\) by the affine expansion. The whole shortcut
cycle lies above or at s, since every even state is a power of
two times a later odd state. Summing the reciprocal bounds
over the shells proves (4), since \(H_2(3/5)<.971\) and
\(3\gamma/5<.951\).

Put \(q=p/\gcd(A,p)\). We use
\[
                           q\ge s^{1/60}.                       \tag{5}
\]
Indeed \(0<\rho-\gamma\le c/(3s\ln2)\). For
\(d\le b\le 2d\) the elementary estimate in [Log][log] gives
\(|2^b3^{-d}-1|>2^{-378}d^{-52}\). Taking \(d=q\) and
\(b=q\rho\) gives (5), since \(.99/53>1/60\).

On the odd clock put
\[
          G_{i+1}-G_i=\rho-a_i,\qquad \min G_i=0.
\]
The oscillation of \(\log x_i-G_i\) is at most \(\epsilon\)
by (4), since its increments are the summands there minus
\(\epsilon/p\). Consequently
\[
          \log x_i=R+G_i+O(\epsilon),\quad
          G_i\equiv G_0+i\rho\pmod 1 .                           \tag{6}
\]
These phases form a grid of size q, with equal multiplicities.

## 2. A long walk from a minimum

Write \(b=\min_i A_{i,h}\), \(\delta=D_h\), \(k_i=A_{i,h}-b\).
Then \(\delta>0\), since otherwise the whole valuation word would
be h-periodic. Equal infinite valuations give equal odd states
by binary divisibility, contradicting primitivity. We can assume
\(\delta<1/4\). Set
\[
        n=\lfloor R/\delta\rfloor,\qquad m=\lfloor R\rfloor,
        \qquad i(j,u)=i_0+jh+u,
\]
where \(G_{i_0}=0\). We use all \(nm\) pairs
\(0\le j<n\), \(0\le u<m\), including multiplicities.
Since
\[
              G_{i+h}-G_i=\delta-k_i,\qquad G_{i+1}-G_i<1,
\]
we have \(G_{i(j,u)}\le j\delta+u\) for any nonnegative j,u.
In particular the launches at \(i=i(j,u)\) and at \(i+h\)
have \(\log x\le H_0=4R\).

Set \(T_0=\lceil2H_0\rceil\),
\(K_{j,u}=\sum_{t<T_0}k_{i(j,u)+t}\). For each u,t we have
\[
   \sum_{j<n}k_{i(j,u)+t}
       =G_{i_0+u+t}+n\delta-G_{i_0+u+t+nh}\le u+t+R .
\]
It follows that
\[
            \frac1{nm}\sum_{j,u}K_{j,u}\ll R^2/n\ll R\delta.    \tag{7}
\]
Every \(K_{j,u}\) is at least one. Indeed if \(k_i=0\), then
\[
             A_{i+h,t}-A_{i,t}=k_{i+t}                            \tag{8}
\]
by subtracting translates of the h-window. If also \(K_{j,u}=0\),
the first \(T_0\) odd-clock prefix translations agree. Thus
\(2^{T_0}\mid x_{i+h}-x_i\), impossible by distinctness and
the size bound. We get \(\delta\gg1/R\) and \(n\ll R^2\) already.

To improve this, assume \(\delta\le R^{-1/2}\). Keep the pairs
with \(k_i=0\) and \(K_{j,u}\le C R\delta\), for a sufficiently
large absolute C. This retains at least half of the array by (7)
and the fact that \(\sum_{j<n}k_{i(j,u)}\le u+R\).
At every retained pair use \(z_{j,u}=x_{i+h}-x_i\). By (6),
\[
     z_{j,u}=(2^\delta-1)x_i\big(1+O(R\epsilon)\big)>0.
\]
Also subtraction of the normalized odd-clock recurrences gives
\[
 v_2\left(z_{j,u}+c\sum_{t<T_0}
        (2^{A_{i+h,t}}-2^{A_{i,t}})3^{-t-1}\right)
                                      \ge T_0.                   \tag{9}
\]
Here \(A_{v,t}\le\rho t+\log x_v-R+O(\epsilon)\) by (6).
Expand each difference in (9) into powers of two. By (8) this
uses exactly \(K_{j,u}\) unit terms in total, all exponents
\(O(H_0)\).

Apply [Ratios](RATIOS.md) with \(H_0\), \(k=\lceil C R\delta\rceil\),
\(L=\lfloor R/500\rfloor\) and the usual normalizations
\(w=2^{-\lfloor\log z\rfloor}z\). Its condition (1) holds since
\(k\ll R^{1/2}\). Modulo one the log of w is
\[
   W+j\delta+u\rho+O(R\epsilon),\qquad W=R+\log(2^\delta-1).
\]
Group pairs of retained indices by both index differences and the
integer needed to lift the difference of phases into \([-1,1]\),
allowing the displayed error. This gives \(Q\ll nm\) classes
as required there. For each pair of differences only a bounded
number of lift choices is possible.

We claim \(\mu\ll R\) in Ratios. In an interval of length
\(2^{-L/4}\), the difference \((a,b')\) of any two indices
satisfies
\[
           |a\delta+b'\rho-t|\ll 2^{-L/4},\qquad
           |a|\le n,\quad |b'|\le m
\]
for some integer t. Two linearly independent such differences
would give \(0<|d|\ll R^3\) and
\(\|d\rho\|_{\mathbb R/\mathbb Z}\ll R^2 2^{-L/4}\) by
eliminating \(\delta\). This contradicts [Log][log] since
\(|\rho-\gamma|\ll s^{-.99}\). Hence the indices in the interval
are collinear. If u varies, there are at most m such indices.
Otherwise their nonzero differences a have
\(|a|\ge1/(2\delta)\) by \(\delta\gg1/R\). This gives at most
\(1+2n\delta\ll R\) indices as well.

Since the retained array has size at least \(nm/2\), the ratio
of its size to \(\mu H_0\) is \(\gg n/R\gg R^{1/2}\).
Ratios (3) gives \(k\gg(\log R/\log\log R)^{1/3}\).
This proves (1) for \(D_h\). Apply it to \(p-h\) for \(D'_h\).

## 3. Counting low starts on either clock

For the occupation claim we can use direct counting. Suppose
a set of starts i on either clock has states \(u_i\) of log
height at most H and associated positive integers \(z_i\)
satisfying, for one common real W,
\[
               \log z_i=W+\log u_i+O(s^{-1/200}).               \tag{10}
\]
For \(H\le s^{1/10000}\), each fixed value of \(z_i\) occurs
at most \(p s^{-1/250}\) times for large s. Indeed the next
odd state, including the current date when odd, is some
\(x_j\), and \(u_i\) is a power of two times \(x_j\).
There are at most \(H+1\) possibilities for i per j.
By (6) and (10), a fixed value confines \(G_0+j\rho\)
modulo one to an arc of length \(O(s^{-1/200})\). The grid
count with (5) gives
\[
                    O\big(p(H+1)(s^{-1/200}+1/q)\big)
                        \le p s^{-1/250}.
\]

We will have at most \(s^{1/1000}\) possible values of z.
The elementary count we use is that a bounded number of
increasing lists, each of length at most \(2\eta J\) and
entries in \([0,C H]\cap\mathbb Z\), can be specified in
at most \(2^{R/1000}\) ways, taking \(\eta\) sufficiently
small for the fixed bounds. Bounded alphabets attached to the
entries are also allowed. Indeed for \(m=\lfloor2\eta J\rfloor\)
the log of the count is zero when \(m=0\), and otherwise at most
\[
                    O(m\log(C' H/m))
                      \ll \eta\log(2/\eta)R
\]
by the binomial bound, since \(J=R/\log(2H/R)\).
When \(H>s^{1/10000}\) we can take \(2\eta J<1\). In that
case the empty lists alone will be impossible.

## 4. The odd clock

Suppose i passes (3). Write \(d=h\rho-b\), so
\[
          \log(x_{i+h}/x_i)=d+O(\epsilon),\qquad
          z_i=|x_{i+h}-x_i|\le2^{3H}.
\]
The difference has the sign of d and (10) holds with
\(u_i=x_i\) and \(W=\log|2^d-1|\), by \(|d|\ge s^{-1/400}\)
and (4). The two prefix recurrences give
\[
 v_2\left(z_i+c\,\operatorname{sgn}(d)
       \sum_{t<T-1}(2^{A_{i+h,t}}-2^{A_{i,t}})3^{-t-1}\right)
       \ge T-1.                                                \tag{11}
\]
Both starts have log height at most \(2H+1\), so the exponents
are \(O(H)\) by (6). The summand is nonzero exactly when
\(A_{i+t,h}\ne b\) by (8), which here uses only
\(A_{i,h}=b\). Record its date and its two binary exponents.
These are three strictly increasing lists with at most
\(\eta J\) entries each. They determine \(z_i\) uniquely
by (11) since \(T-1\ge6H\). Empty lists are impossible
since \(z_i>0\). Combining with §3 proves the local claim.

For \(|d|\le H\), let N count all indices with \(A_{i,h}\ne b\).
At least \(pP_H-N-p s^{-1/500}\) starts have more than
\(\eta J\) discrepancies in their T-step windows, so
\[
                TN\ge\eta J(pP_H-N-p s^{-1/500}).
\]
This proves (2). For \(d>H\), a match cannot end at a state
of log height at most H, since it would multiply a state of
size at least s by \(2^{d+O(\epsilon)}\). For \(d<-H\),
a match cannot start there. Thus \(N\ge pP_H\) in both
remaining cases.

## 5. The shortcut clock

Let \(y_i\) now denote all A shortcut states and \(n_{i,h}\)
the number of odd departures in h consecutive shortcut steps.
Put \(P_H^*=A^{-1}\#\{i:\log y_i\le H\}\). For
\(1\le h<A\), every integer b with \(|b\gamma-h|\ge s^{-1/400}\)
satisfies
\[
        \frac1A\#\{i:n_{i,h}\ne b\}
                \gg \frac JH\big(P_H^*-s^{-1/500}\big).          \tag{12}
\]
For \(s^{-1/400}\le |b\gamma-h|\le H\), at most
\(p s^{-1/500}\) starts satisfy (3) with \(x_i,A_{i,h}\)
replaced by \(y_i,n_{i,h}\), reducing \(\eta\) if necessary.

Indeed in (10) use \(d=b\gamma-h\) and \(z_i=|y_{i+h}-y_i|\).
At a matched start \(\log(y_{i+h}/y_i)=d+O(\epsilon)\) by
(4). The normalized affine translation on each of the two
paths is the sum
\[
                   c\sum_{t<T-1}e_{i+t}2^t3^{-n_{i,t+1}}
\]
with the appropriate start index. Subtract as in (11).
A summand cancels whenever both \(n_{i+t,h}\) and
\(n_{i+t+1,h}\) equal b. Indeed the two corresponding
prefix counts then coincide at both times t and \(t+1\),
and so do the departure bits. Thus at most \(2\eta J\) dates
need to be kept. For each path record the increasing list of
the retained odd departure times and the increasing list of
their prefix counts including that departure. These lists
determine z by binary divisibility, and all lists cannot
be empty. Apply §3 and repeat the double count of §4, using
\(p\le A\).

For context, \(|b\gamma-h|<s^{-1/400}\) can hold for only
\(O(A s^{-1/400})\) choices of h. If it holds,
\(\|hp/A\|_{\mathbb R/\mathbb Z}\ll s^{-1/400}\) by
(4), and the reduced denominator of \(p/A\) is at least q,
so the grid count follows from (5). Similarly only
\(O(ps^{-1/400})\) odd-clock lags can admit an exceptional b
in (2). No assertion is made about the frequency of an
exceptional count at those lags.

[lag]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/cycle/LAG.md
[log]: https://github.com/GettysburgResearch/collatz/blob/337a6a973bd4a9ef0b77d33d2c175caaeed4c3f8/research/pointwise-20261213/sorted/LOG.md
