# Nearby multiplier survivors have the same future

**Proposed written theorems.** Use the shortcut map, \(S_t=Q_t-t\alpha\),
\(E_n,E\), unconditioned critical law P, uniform law \(P_n\) on \(E_n\),
and its cylinder limit \(P_\uparrow\) from [BALLOT](BALLOT.md).
Recall \(\alpha=\log_3 2\). All constants below are positive. No lower bound
for the number of ordinary points of E is assumed.

## Statements

Choose x uniformly in a complete binary period of \(E_n\).
There are absolute constants \(c,C,\kappa>0\) with the following property.
For \(1\le m\le n\), except with probability at most
\(C\exp(-c m^{1/3})\), **simultaneously** for every integer
\(|d|\le \exp(\kappa m^{1/3})\),
\[
 \begin{split}
 x+d\in E_n\quad\Longrightarrow\quad
 &Q_m(x+d)=Q_m(x),\qquad T^m(x+d)=T^m(x),\\
 &|d|\le m/3 .                                                   \tag{1}
 \end{split}
\]
Thus two such neighbors already share the exact same future and
odd count by date m. This is an ordinary-integer assertion for any
lifts with both starts positive. The predicate can be tested on the
first m letters of both words, as the multipliers at equality are the same.

There is a limiting neighborhood law. The random finite set
\[
          \{d\in\mathbb Z:|d|\le \exp(\kappa n^{1/3}),\ x+d\in E_n\}
                                                                     \tag{2}
\]
converges in total variation to
\(\{d\in\mathbb Z:x+d\in E\}\) under \(P_\uparrow\).
All fixed positive moments of the radius and cardinality converge.
The limit contains 0 and almost surely has finite radius, with
upper tail \(O(\exp(-c R^{1/3}))\). Every surviving translate of
this typical x coalesces with it at equal odd count.

In fact, define
\[
 {\cal M}=\{z\in\mathbb Z_2:\inf_{t\ge0} S_t(z)>-\infty\},\quad
 {\cal O}(x)=\{z\in\mathbb Z_2:\exists i,j\ge0,\ T^i z=T^j x\}.
\]
Almost surely under \(P_\uparrow\),
\[
 {\cal M}\ \cap\ \{A x+B\in\mathbb Z_2:
                    A,B\in\mathbb Q,\ A\ne0\}={\cal O}(x).        \tag{3}
\]
So even allowing a bounded loss in the log multiplier, every other
point on this rational affine family that survives forever has to be
an actual forward or backward relative. The restriction \(A\ne0\)
matters. The law is atomless and (3) says nothing pointwise about an
individual positive integer. In particular the rational input x would
itself invalidate the usual genericity argument.

The proof also treats **late merging at the critical bias**, a case
outside [LATE](LATE.md).

## 1. Two ways to hold the same bits

Let \(X=x\) have law P. For \(Y=A x+B\) with A an odd binary unit
and \(B\in\mathbb Z_2\), use e and f for the driver and second
parity words. At date t the chart has the form
\[
  Y_t=A_t X_t+B_t,\qquad A_t=A3^{D_t},\qquad
  D_t=Q_t(Y)-Q_t(X).
\]
All chart data are determined by the driver past. A mismatch is
predictable since its indicator is \(I_t=B_t\bmod2\). Thus
\[
 D_{t+1}-D_t=I_t(1-2e_t),\qquad M_t=\sum_{j<t} I_j .
\]
For fixed small \(\lambda>0\), \(a=E_P e^{\lambda(1-2e_0)}<1\), and
\[
                  E_P[e^{\lambda D_l}a^{-M_l}]=1 .              \tag{4}
\]
In the subsequence of marks the walk goes down with probability
\(\alpha>1/2\). One may generate it using a separate independent tape
at marks, leaving unused bits on the tape if the marks stop. Visits
of this walk to any fixed integer, counting the initial site and
each arrival once, have a uniform geometric upper tail. Indeed the
probability of a return from that site is \(2(1-\alpha)<1\), by
the elementary biased gambler's ruin formula. The upper bound still
holds when we stop reading the tape according to the path.

For a consecutive run of L identical letters starting at t the
triangular parity dictionary says
\[
                (A_t-1)X_t+B_t=0\pmod {2^L}.
\]
If \(A_t\ne1\) and \(v=v_2(A_t-1)\), the conditional probability is
at most \(\alpha^{(L-v)_+}\). Indeed when \(L>v\) at most one
residue of \(X_t\bmod 2^{L-v}\) works, and each prescribed word of
that length has probability at most \(\alpha^{L-v}\).
When \(A_t=1\) and \(B_t\ne0\) is rational of odd denominator dividing D,
we instead have the deterministic bound
\[
                         2^L\le D\,|B_t| .                      \tag{5}
\]
For A a power \(3^r\), call \(r+D_t=0\) grade zero. It is the only
grade at which we need (5). Otherwise for \(|r|\le l,\ t\le l\),
\[
              v_2(3^{r+D_t}-1)\le 2+\log_2(2l)
\]
by factoring powers of 3 by repeated squaring, also for negative powers.

We record a consequence for length l. Suppose
\[
 \max_{\substack{|i|\le l\\ A3^i\ne1}}
          v_2(A3^i-1)\le K\log(l+2).                            \tag{6}
\]
For any fixed J, except with probability \(O_{K,J}(e^{-c l})\),
if \(M_l\le J l^{2/3}\), then the total length of quiet runs
at grades \(A_t\ne1\) is less than \(l/4\). To prove this,
fix all mismatch positions. Insert the consecutive quiet runs,
including the initial and final ones. For each run there are two
possibilities, at or off grade zero. For any such specification,
iterate the conditional run bound, leaving marks and grade-zero
runs unrestricted. If the total length off grade zero is at least
\(l/4\), this costs at most
\(\alpha^{l/4-O_{K,J}(l^{2/3}\log(l+2))}\).
The number of specifications is \(\exp(O_J(l^{2/3}\log(l+2)))\).
All asymptotic inequalities here and below extend to small l by
increasing the constants.

## 2. A finite bound with floors

Consider first \(A=3^r,\ |r|\le l\), with rational B of odd denominator
dividing D. Assume
\[
      \log(2+D)+\log(2+|B|)+H\le C_0 l^{2/3},\qquad H\ge0 .
\]
Then
\[
 P\!\left(
   \min_{j\le l}\min(S_j(X),S_j(Y))\ge-H,\quad
   (A_t,B_t)\ne(1,0)\ \text{for }0\le t\le l
   \right) \ll_{C_0} e^{-c l^{1/3}} .                            \tag{7}
\]
For use with the nonresonant case, if (6) holds and no grade
\(A3^i=1\) occurs for \(|i|\le l\), the same bound holds for
**any** binary offset and \(H\le C_0 l^{2/3}\), with constants also
depending on K. No rationality assumption is needed in that case.

Except at cost \(O(e^{-c l^{1/3}})\), the driver satisfies
\(\max_{t\le l}|S_t(X)|\le l^{2/3}\) by Hoeffding and a union bound.
The terminal floor for Y therefore forces
\(D_l\ge-(1+C_0)l^{2/3}\). By (4), at the same allowed cost we have
\(M_l\le J l^{2/3}\) for a sufficiently large fixed J. Section 1
eliminates long total residence off grade zero. This already proves
the assertion in the nonresonant case.

For a word u let
\[
 V(u)=\sum_{0\le i<|u|}\frac{u_i}{3}\,3^{-S_i(u)} .
\]
The affine iterate is \(3^{S_t}(x+V)\) over t letters. At grade zero
the intercept is therefore
\[
 B_t=3^{S_t(Y)}\big(B+V(f_{[0,t)})-3^r V(e_{[0,t)})\big).           \tag{8}
\]
Equivalently \(2^t B_t=3^{Q_t(Y)}B+C_f-C_e\), with integer word
constants C. Binary integrality implies \(D B_t\in\mathbb Z\).
By the two floors the V terms are bounded by \(l3^H/3\).
Moreover \(S_t(Y)=S_t(X)-r\) and at any such visit \(|r|\le M_l\).
Hence (5) gives a length at most \(C_1 l^{2/3}\) for each quiet run
at grade zero before merging. For large l, at least \(l/2\) dates
must be in such runs. This would require at least
\(l^{1/3}/(2C_1)\) visits in the marked walk. Their probability is
\(O(e^{-c l^{1/3}})\), proving (7).

## 3. The critical late-merge bound

Let \(A=3^r,\ |r|\le l^{1/3}\), and take **arbitrary**
\(B\in\mathbb Z[1/3]\) with \(3^{\max(0,-r)}B\) integral.
For \(0<\eta\le1\), under P,
\[
 P\!\left(
    (A_l,B_l)=(1,0),\quad
    (A_t,B_t)\ne(1,0)\ \text{for }0\le t<\eta l
       \right)\ll_\eta e^{-c_\eta l^{1/3}} .                    \tag{9}
\]
There are no path floor conditions here. As before we may restrict
to \(\max_{t\le l}|S_t(X)|\le l^{2/3}\).
This time \(D_l=-r\), so (4) permits \(M_l\le J l^{1/3}\)
for large fixed J at cost \(O(e^{-c l^{1/3}})\).
Consequently **every** subinterval of either word has log
multiplier in base three bounded in absolute value by
\(2l^{2/3}+J l^{1/3}\). At any grade-zero visit \(B_t\)
is an integer, since \(Q_t(Y)\ge\max(0,-r)\).
Use the future instead of the past in (8).
By [LATE, equation (3)](LATE.md), at these dates
\[
                  B_t=V(e_{[t,l)})-V(f_{[t,l)}).
\]
Thus (5) again gives a bound \(O(l^{2/3})\) for every quiet
grade-zero run before merging. On the first
\(\lfloor\eta l\rfloor\) letters §1 applies with the adjusted
constants, and the same geometric tail proves (9).
The result transfers to \(P_l\) at cost \(O((1+l)^{3/2})\)
by the exact change of law and the denominator estimate in BALLOT.
It transfers to \(P_\uparrow\) at cost \(O(l+1)\) by (1) of that note.
Both costs can be absorbed by reducing c.

## 4. Ordinary intervals and limiting clusters

For (1) apply (7) with \(r=0,\ B=d,\ H=0\) at
\(l=\lfloor m/2\rfloor\) for \(m\ge2\). The probability transfer
from P to \(P_n\) costs \(O(l+1)\) by BALLOT. Use \(C_0\) fixed,
say 10, and then \(\kappa\) small enough to sum the exceptions
over all the indicated d. Equality of charts is absorbing.
For a merge at equal grade by time m,
\(d=V(e_{[0,m)})-V(f_{[0,m)})\). Both V terms lie in \([0,m/3]\)
when both words survive. This proves (1).

The same argument applies under \(P_\uparrow\) with the requirement
\(x+d\in E\). On a fixed finite interval of offsets, membership in
the neighborhood can be approximated by the cylinder test of survival
through m **and** coalescence at equal count by m. The error for
all offsets together goes to zero with m, uniformly for \(n\ge m\)
once the interval fits inside the allowed window. If the test succeeds,
the common word beyond m survives whenever the original one does.
Cylinder convergence thus gives convergence on fixed finite intervals.

For tightness, take an integer \(1\le R\le n\), and apply (1) for
all \(m=R,\ldots,n\), losing \(O(e^{-c'R^{1/3}})\) in total.
A distance \(D>R\) within the window of (2) is impossible. For
\(D\le n\) use \(m=D\), and for \(D>n\) use \(m=n\).
Treat bounded R by increasing the constant, so that
\(D\le \exp(\kappa D^{1/3})\) for all relevant large D.
The same sum with no terminal cutoff applies to the limiting law.
This proves tightness and thus total variation convergence on the
countable space of finite subsets. To pass to *all* moments despite
the expanding window, we next strengthen the bound at n.

## 5. A saving from the count in a long common word

In (7), (9) and (1), one may replace the error by
\[
  O(\exp(-c\, l^{1/3} g(l)^{2/3})),\qquad
  g(l)=\frac{\log(l+2)}{\log\log(l+e^e)},                       \tag{10}
\]
with l replaced by m in (1). In (1) this permits **any fixed**
\(\kappa>0\) after adjusting constants.

Here are details. Consider the process at a visit to grade zero
with \(B_t\ne0\). The complete quiet length starting at that visit
is \(L=v_2(B_t)\), known from the past. Suppose \(l^{1/3}\le L\le l\).
Conditionally on the past the shared word has count
\(q\sim{\rm Bin}(L,\alpha)\). At its end the intercept is
\(3^q b\), \(b=B_t/2^L\) a binary unit.
We claim that the conditional probability of a **later** grade-zero
visit before merging with quiet length at least \(l^{1/3}\)
is at most \(\exp(-c g(l))\). Visits here mean arrivals in the
marked walk, not successive dates in a quiet run.

Let \(J=\lfloor\epsilon g(l)\rfloor\). A return to grade zero after
more than J marks has probability \(O(e^{-cJ})\) by summing the
biased walk bound over the number of marks. Among the first J marks,
the chance that the total number of subsequent quiet letters spent
off grade zero exceeds \(\delta\log l\) is at most
\[
                  \exp(-c_1\delta\log l+O(J\log(J+2))).
\]
Indeed just after each mark the grade has absolute value at most J,
so the conditional tail for the next off-zero quiet length h is
bounded by \(\alpha^{(h-2-\log_2(J+1))_+}\) at threshold h.
Its exponential moment at a fixed small positive parameter is
polynomial in \(J+2\). Iterate this bound, counting zero for visits
to grade zero or absent marks. These estimates use fresh driver
letters only at stopping times.

Take the first subsequent arrival before merging at grade zero with
quiet length at least \(L_0=\lceil\log_2(l+1)\rceil+3\).
For large l this must occur by the time of any later long hold.
Before it all intervening grade-zero holds have lengths below
\(L_0\). Outside the two exceptions above, encode the path from the
end of the initial quiet run to this arrival by giving


* the at most \(J+\delta\log l\) pairs of bits at marks and
  off-zero quiet dates, and
* the positions, lengths and shared counts of at most J intervening
  zero-grade quiet runs.

The total number of codes is
\(\exp(O(\delta\log l+J\log\log l))\). Each code of duration h
specifies an intercept map
\[
                        z\longmapsto (3^a z+C)/2^h
\]
with integers a and C. This follows from the two-word formula between
grade-zero endpoints. The omitted bits matter only through their
counts, since at grade zero the shared update multiplies the
intercept by \(3^{q'}/2^{L'}\) on a common word. This code is a
candidate specification, with no independence presumed between it
and the first q.

For that candidate to work we need
\[
                    3^{a+q} b+C=0\bmod 2^{h+L_0}.
\]
There is at most one \(0\le q\le L\), since b is a unit and the
order of 3 modulo \(2^{L_0}\) is \(2^{L_0-2}>l\).
Thus each code costs at most \(O(1/\sqrt L)=O(l^{-1/6})\) by the
binomial bound. First choose \(\delta>0\) small, then \(\epsilon>0\)
sufficiently small compared to \(\delta\). Both the resulting union
bound and the exceptional time bound are negative powers of l.
This proves the claim.

Now replace the driver tolerance \(l^{2/3}\) by
\(W=l^{2/3}g(l)^{1/3}\). Its exceptional probability has the size
in (10). In both proofs take \(M_l\le C_2 W\) via (4).
The off-zero argument in §1 still gives an exponential bound, since
\(W\log(l+2)=o(l)\). Each pre-merge grade-zero quiet run is at most
\(C_3 W\) on the event, by the same intercept bounds as before.
This bounds the complete quiet length, even when only part of the
run is observed. If the total number of visits exceeds \(l^{1/2}\)
we already win by the geometric bound. Otherwise lengths below
\(l^{1/3}\) contribute at most \(l^{5/6}\) letters. At least
\(c_4 l/W\) long holds are therefore necessary. Successive long
arrivals are stopping times because the lengths are known there.
The preceding conditional bound applies at each such visit with
length at most l. Iteration costs
\(\exp(-c_5 (l/W)g(l))\), giving (10).

In (2) the contribution of radii exceeding n to any fixed moment
of order p is now at most
\(\exp(p\kappa n^{1/3})O(\exp(-c n^{1/3}g(n)^{2/3}))=o(1)\).
For smaller radii §4 supplies a summable tail, proving moment
convergence. Cardinality is bounded by twice the radius plus one.

## 6. The whole rational affine family

We first observe that for any fixed binary unit A which is not
a power of 3 there are arbitrarily large l satisfying (6) with
an absolute K. Here no p-adic linear forms theorem is required.
If the maximum on \(|i|\le l\) ever takes a large value
\(v>4\log_2(l+2)\), extend the range to
\(l'=\lfloor 2^{v-4}\rfloor\). There is at most one i on this
larger range with \(A3^i=1\bmod 2^v\), by the order formula.
The old maximizer still attains exactly v, so the new maximum
satisfies (6). Either there are arbitrarily large such extensions
or (6) already holds eventually.

Fix rationals A nonzero and B and restrict to \(Y=A X+B\in\mathbb Z_2\).
If \(v_2(A)=j\ge0\), advance Y by j dates to obtain an odd unit
slope relative to X. If \(v_2(A)=-j<0\), advance X by j dates
instead, writing the original X in terms of \(T^j X\) on each
prefix. In both cases there are only finitely many resulting
rational charts and their offsets must be binary integers whenever
the two shifted points are binary integers. A finite shift preserves
membership in \({\cal M}\).

We may thus fix one resulting chart and a fixed common lower floor
\(-H\) for the two new paths, taking a countable union over integral
H afterwards. Under \(P_\uparrow\) a test on their first l letters
costs at most \(O_j(1+l)\) times its P probability on a fresh
driver. Indeed enlarge the event by dropping any prefix restrictions,
apply [BALLOT, (1)](BALLOT.md) with depth at most \(l+j\), and
use independence of disjoint driver letters under P.
If the slope is not a power of 3 use the nonresonant case of
(7) along the sequence just constructed. The probability of
survival forever above the common floor is zero. If it is a
power of 3, then (7) applies for every sufficiently large l and
shows the two points must eventually agree. In either case almost
surely the only surviving affine relatives are in \({\cal O}(X)\).
Countability gives the simultaneous assertion. Conversely every
point sharing a forward iterate is a rational affine function of X
with nonzero slope by the two finite word formulas, and shares
membership in \({\cal M}\). This proves (3).

## Scope

A complete binary period and a critical lower bound on the *multiplier*
are essential to the sampling assertion. The additive correction is
used in (8) to control coalescence, not discarded when testing equality.
No limiting law here supplies a lower bound for the number of actual
escaping ordinary starts. A single thin path could lie in the exceptional
sets at every tested scale. The late-merge estimate (9) requires exact
terminal slope and offset equality, even at the critical bias.

### Formal coverage

[Cluster.lean](Cluster.lean) proves the common-word integer divisibility,
the bound on \(3V\) from the multiplicative prefix inequalities,
and the distance bound at a merge with equal multiplier.
[OrderThree.lean](OrderThree.lean) checks the order divisibility and
uniqueness of the candidate count in §5, given the two congruences
with unit coefficient. The laws, stopping arguments, ballot limits
and passage from the rational chart to those residue conditions are
written arguments.
