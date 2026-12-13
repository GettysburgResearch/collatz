# A fourth moment test using only the period

**Scope update.** The [square-root period argument in PR 242](https://github.com/GettysburgResearch/collatz/blob/5e88fc0be43237fa4ee48393c0bdaef0f699f1ea/research/critical-20261213/cycle/CLOCK.md)
uses [CurvePeriods.irrationality_exponent at openai/math 0a7d702](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L64).
The displayed Lean statement and field definition have been inspected
without rebuilding the external development. The integrals of
\(t^{-1}dt\) on the punctured affine line from 1 to 2 and 3 put both
logarithms in that field. Their irrational ratio has exponent two
under the cited theorem. Together with
\(0<(\sum_i a_i)/p-\log_2 3\ll 1/s\), this implies
\(s\le p^{2+o(1)}\) for all growing positive odd cycles.
**Under that input the cycle range below is empty.** We retain the
analytic reduction under its explicit hypotheses as a separate test
that does not require this exponent-two theorem.

**PROPOSED written reduction, source-qualified for the zeta input.**
Take a primitive positive odd cycle
\[
    2^{a_i}x_{i+1}=3x_i+1,\quad a_i\ge1,\quad
    p=\text{odd period},\quad s=\min_i x_i,\quad \max_i x_i<4s.
\]
Consider a sequence with
\[
                p\longrightarrow\infty,\qquad
                  p^{2.53}\le s\le p^{3+o(1)}.                    \tag{1}
\]
Write \(\|\cdot\|\) for distance to the nearest integer. Form the
following list of phases and counts on the circle using **only p**.
\[
   u_g=p\log_2(2^{g/p}-1)\pmod 1,\qquad
   F_{G,r}(x)=\sum_{G\le g<\min(2G,p)}
                       \mathbf 1_{\|u_g-x\|\le r},\qquad
   \mu_{G,r}=\int_0^1 F_{G,r}(x)\,dx .
\]
Use powers of two G with nonnegative integer exponent below p, and
\(r=2^{-j}\) with \(j\) a positive integer. Assume the zeta bound
\[
         |\zeta(1/2+it)|\ll_\epsilon (1+|t|)^\epsilon
                          \quad(\epsilon>0).                      \tag{2}
\]
Then along (1), for all sufficiently large p,
\[
  \boxed{
  \max_{G,\ 1/G\le r\le1/8}
    \frac{\int_0^1 |F_{G,r}(x)-\mu_{G,r}|^4\,dx}{(rG)^2}
    \ge p^{0.063}.}                                                \tag{3}
\]
The selected \(rG\) lies between \(64W\) and \(128W\), with
\(W=\max(1,p^3/s)\). There is also a test with no scale parameters.
\[
  \boxed{\displaystyle
      \int_0^1\left(\sum_{1\le g<p}
             \mathbf 1_{\|u_g-x\|\le 1/g}\right)^{20}dx
         \ge p^{0.0036}.}                                          \tag{4}
\]
Thus even an upper bound \(p^{0.06}\) for the maximum in (3)
would exclude every growing sequence in this range. For comparison,
independent uniform phases have fourth central moment
\(O((rG)^2)\) for each scale here. We make no independence
assumption for the actual phases.

The zeta estimate (2) is the Lindelöf bound, a standard consequence
of RH. See the [MIT verification record](https://math.mit.edu/~drew/grh/)
for the November 2026 RH proof. We have not replayed that proof.
Section 3 below also gives the precise alternative if (2) is omitted.
The range (1) is explicit so that the reduction does not require
a proof of any irrationality measure. The original motivation was
[AXES](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/AXES.md)
and the stated bound in
[Chudnovsky, Corollary 1.2](https://arxiv.org/html/2611.30820v1#S1.SS2).
The former gives \(\limsup\log p/\log s<0.393\) in this setting.
The latter, also not replayed here, gives the other end by
\(0<(\sum a_i)\log 2-p\log 3\le p/(3s)\) in natural logs.

The method combines the conditional pair draw from
[PAIR_FIBRES §2](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/cycles/PAIR_FIBRES.md)
with two descriptions of a difference. One counts the entropy of
a short signed word. The other counts its possible rank gaps
against a list of ordinary logarithms whose second moment is controlled
by (2). Passing to the fourth moment removes that second list,
the unknown prefix, its calendar and the cycle minimum from the test.
The two counts can be very uneven and we need no pointwise bound
on the logarithms. For an earlier use of Mellin phases for cycles
see [MELLIN_RANK_SPACING](https://github.com/GettysburgResearch/collatz/blob/67e5cdb3c1689836bf1dc01a57a7e46b85449dcd/research/astra-six-hour-20261127/arithmetic/MELLIN_RANK_SPACING.md).

## 1. Forcing many repeated differences

Here are the needed rank facts from
[ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md).
Fold an odd state x to \(Y=cx\in[2s,4s)\), with \(c=1\) or 2.
Distinct odd parts give distinct lifts. Number the lifts by increasing
rank \(Y_0,\ldots,Y_{p-1}\). In temporal order the recursion is
\(2^bY'=3Y+c\), with \(b=a+\log_2 c-\log_2 c'\in\{1,2\}\)
by the range. The numerators increase strictly with rank. Those at
least \(8s\) have \(b=2\) and their images precede every image with
\(b=1\). Thus time advances the rank by the number of twos,
namely \(A-p\) for \(A=\sum_i a_i\). This rotation is transitive.
The winding b at rank h is \(\lfloor(h+A)/p\rfloor\). With
\(\gamma=\log_2 3\), the product identity gives
\(3<2^{A/p}\le3+1/s\) and \(A/p=\gamma+O(1/s)\).
The normalized labels \(2^{-h/p}Y_h\) change by at most 2 on
each time step, by substituting the recursion and this bound on
\(2^{A/p}\). Since \(Y_0=2s\), we have
\[
              |Y_h-2s\,2^{h/p}|\le4p.                              \tag{5}
\]

Set
\[
  q=1.9147,\qquad w=\log_p W\in[0,0.47],\qquad
  k=\lfloor q\log_3 p\rfloor,\qquad n=\lceil 4\log_3 p\rceil.
\]
Fix a common winding word for the \(2n\) departures from local
times \(-n\) through \(n-1\) for at least \(M\ge p/(2n+1)\) choices
of the rank at time zero. There are at most \(2n+1\) such calendars
by the floor cuts in the rotation. On any segment of length l here
the sum of b is \(\gamma l+O(1)\). There are no adjacent ones in b.
A winding one forces \(c\le c'\), by the formula for b and \(a\ge1\).
Pair each winding one with the next date if present. A paired letter
has alphabet size 3 and a singleton has size 2. Their respective
counts are \((2-\gamma)l+O(1)\) and \((2\gamma-3)l+O(1)\).

Draw one of the M launches uniformly. Conditional on its tag
prefix P on \([0,k)\), draw the second independently and uniformly
in the same prefix class. Write \(Z\) for the ordered pair and H
for the difference of their lifts at time zero. Entropy below uses
base p. Put
\[
  a=4-\gamma-3/\gamma<0.52225,\qquad
  \eta=19/3-5\gamma/3-9/(2\gamma)<0.85255 .
\]
The prefix count is \(O(p^{a q})\), with \(a q<1\).
The diagonal has probability at most the prefix count divided by M,
hence \(o(1)\). Also
\[
            \mathcal H(Z)=2\log_p M-\mathcal H(P)\ge1-o(1).
\]
The common prefix implies \(Q\mid H\), for
\(Q=2^{\sum_{[0,k)} b}\asymp p^q\), by subtracting the two recursions.
In the past take \(m=\lceil\log_3(8s/Q)\rceil\) dates, fewer than n.
Their signed tag differences determine H modulo \(3^m\), by the
recursion and invertibility of 2. They determine H itself since
\(|H|<2s\) and \(Q3^m>4s\).

For a past letter of alphabet size t, output zero for agreement
and the ordered pair of symbols otherwise. Its probability of
agreement is at least \(1/t\) by conditional independence and Cauchy.
Against reference masses \(1/t\) at zero and \(1/t^2\) on each
unequal pair, its cross entropy is at most
\((2-1/t)\log_p t\). This bounds the entropy since relative entropy
is nonnegative. Summing these costs over the past letters gives
\[
  \mathcal H(H)\le\eta(3-w-q)+o(1),\qquad
  \mathcal H(Z\mid H)\ge 0.074727+0.852w-o(1).                    \tag{6}
\]
Here \(s=p^{3-w+o(1)}\) by (1), and the expression for \(\eta\)
uses the same letter proportions as a.

Let \(m(H)\) be the number of ordered pairs in the draw giving that
difference. Conditional entropy is at most
\(\mathbb E\log_p m(H)\), and \(m(H)\le M\) since one member and
H fix the other. By (6) a positive constant of the probability
is on nonzero H with
\[
                       m(H)\ge p^{0.0746+0.852w}.                 \tag{7}
\]
We may take H positive by symmetry. Each pair has probability
at most \(1/M\). Consequently there are at least \(p^{1-o(1)}\)
distinct such pairs in total.

## 2. Turning a difference into a phase

Put \(\tau=0.0745+0.852w\) and \(T=p^\tau\).
For each positive H in (7) keep a dyadic range \([G,2G)\)
of rank gaps g accounting for at least a fraction
\(\gg 1/\log p\) of its pairs. Then select one common G by
pigeonholing, still retaining at least \(p^{1-o(1)}\) pairs.
Each retained H now has \(\ge T\) representations at that G.

Write a retained representation as \(H=Y_{v+g}-Y_v=Qh\), so
\(h\) is a positive integer. Equation (5) gives
\[
     H=2s\,2^{v/p}(2^{g/p}-1)+O(8p),\qquad
     X/2\le h\le 16X,\qquad X=\frac{sG}{pQ}.
\]
Here the absolute error is at most \(8p\). The main term is at
least \((2\ln 2)sg/p\), so the relative error is \(o(1)\) uniformly.
Taking the logarithm gives
\[
      |p\log_2 h+p\log_2(Q/(2s))-p\log_2(2^{g/p}-1)-v|
                           \le 20 W/G .                            \tag{8}
\]
At fixed h and g this leaves at most \(1+40W/G\) possible v.
Hence \(T\le G+40W\). Since \(\tau-w>0.0049\), we have
\(G\ge T/2\) and at most one v per h and g for all sufficiently
large p. Thus there are at least \(p^{1-o(1)}\) distinct incidences
\((h,g)\), with each selected h incident to at least T gaps.

Take dyadic \(64W/G\le r\le128W/G\), so eventually \(r\le1/8\).
Set \(v_h=p\log_2 h+p\log_2(Q/(2s))\) modulo 1. Choose a fixed
nonnegative smooth function \(\phi\) supported in \([1/4,32]\)
and at least one on \([1/2,16]\). On the circle set
\[
    F=F_{G,r},\qquad B(x)=\sum_{h\ge1}\phi(h/X)
                  \mathbf 1_{\|v_h-x\|\le r},\qquad
    \mu=\int F\le2rG,\qquad \nu=\int B\ll r X.
\]
For each selected h, throughout the arc of radius \(r/2\) around
\(v_h\), every associated gap is counted in F by (8).
Summing over h, even if the arcs overlap, gives
\[
                   \int_{F\ge T} F B\ge r p^{1-o(1)}.             \tag{9}
\]
We have \(rG\asymp W\), \(rX\le p^{2-q+o(1)}\) and
\(T/\mu\to\infty\). No weight depending on the tag words appears
in either list any longer.

## 3. An ordinary logarithm list, then a fourth moment

Let \(V=\int |B-\nu|^2\). Under (2),
\[
                         V\le p^{2-q+o(1)} .                       \tag{10}
\]
Indeed for nonzero integral j the j-th harmonic of B has magnitude
at most
\[
    \min(2r,1/|j|)\,
           \left|\sum_{h\ge1}\phi(h/X) h^{it}\right|,\qquad
                 t=2\pi pj/\ln 2 .
\]
The absolute value absorbs the common translation of the phases
and the sign of t. The inner sum is
\(\ll_\epsilon X^{1/2}(p|j|)^\epsilon\) for every \(\epsilon>0\).
To see this, insert Mellin inversion for \(\phi\), starting at real
part 2, to integrate \(\widehat\phi(z)X^z\zeta(z-it)\) with the
usual \(1/(2\pi i)\) factor. Here
\(\widehat\phi(z)=\int_0^\infty\phi(u)u^{z-1}du\).
Move the line to real part \(1/2\), using polynomial growth on
vertical strips away from the pole and rapid decay of the smooth
Mellin transform. The residue at \(1+it\) is
\(O_A(X(1+|t|)^{-A})\) for each A and is negligible since
\(X\le p^2\) and \(|t|\gg p\). The new line gives the stated bound
by (2). Parseval and a split at \(1/r\), for
\(0<\epsilon<1/4\), give
\[
        V\ll_\epsilon Xp^{2\epsilon}r^{1-2\epsilon}
               \le Xr\,O_\epsilon(p^{4\epsilon})
\]
since \(r\ge1/p\). This proves (10).

Now let \(M_4=\int |F-\mu|^4\). On \(F\ge T\) we have
\(F\le2|F-\mu|\) for large p. Separate the mean of B and use
Cauchy for its fluctuation. Equation (9) gives
\[
     rp^{1-o(1)}
      \le 16\nu T^{-3} M_4 + 4 V^{1/2}T^{-1}M_4^{1/2}.             \tag{11}
\]
Indeed on the high set \(T^3 F\le F^4\) and
\(T^2 F^2\le F^4\). With \(R=M_4/(rG)^2\), \(rp\ge rG\),
\(rG\asymp p^w\) and \(\nu\le p^{2-q+o(1)}\), (11) forces
at least one of
\[
       R\ge p^{3\tau-w-(2-q)-o(1)},\qquad
       RV\ge p^{2\tau-o(1)}.                                      \tag{12}
\]
This is also the alternative **without** (2). The first exponent
before the vanishing error is at least 0.1382. Under (10) the
second alternative gives \(R\ge p^{0.0637-o(1)}\), proving (3).

For (4) use \(M_{20}=\int F^{20}\) without subtracting the mean.
In (11) the corresponding two terms become
\(\nu T^{-19} M_{20}\) and \(V^{1/2}T^{-9}M_{20}^{1/2}\).
Hence by (10)
\[
   \frac{M_{20}}{(rG)^{20}}
    \ge p^{18(\tau-w)-(2-q)-o(1)}
    \ge p^{0.00362-o(1)} .
\]
Cover an arc of radius r by \(O(rG)\) translates of the arc of
radius \(1/(2G)\), using the same translations at each center.
For each contributing g the latter radius is at most \(1/g\).
Thus F is bounded above by a sum of \(O(rG)\) translates of the
single count in (4). The triangle inequality in \(L^{20}\) proves
(4), absorbing the constant for all sufficiently large p.

## Replay and open point

[Check the arithmetic](check_lag_moments.py) with
\(\texttt{python -OB check_lag_moments.py}\).
The script checks rational enclosures, exact finite incidence examples
and a circle sweep against an independent subdivision on a discrete
circle. An optional numerical mode evaluates the fourth moment
for arbitrary p. [LagMoments.lean](LagMoments.lean) checks the
two coprime-modulus steps, a cell inequality giving the moment
estimate after optimization, and the exponent margins. For the cell
inequality F and H denote the two counts, D and E bounds on the
absolute deviations, and L a free multiplier. The inequality is
homogeneous after assigning L the scaling of the second count.
All variables in the kernel are natural numbers. The rational
version follows by scaling, and real limits, entropy, integration
and the analytic input are parts of the written proof. With Lean
4.36.0 and Std run
\(\texttt{lean -DwarningAsError=true LagMoments.lean}\).

**OPEN.** We have no uniform upper bound contradicting (3) or (4).
Even (2) concerns only the ordinary logarithms in the second
list. The nonlinear phases \(p\log_2(2^{g/p}-1)\) remain.
The reductions concern strict fourfold cycles. They do not settle
larger excursions or any escaping orbit.
