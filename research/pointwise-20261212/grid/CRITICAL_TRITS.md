# Effective Shannon entropy at the inverse trit threshold

**Proposed written theorem.** Take positive independent geometric
gaps of parameter p, so \(\Pr(G=g)=p(1-p)^{g-1}\), and put
\[
       T_i=G_1+\cdots+G_i,\qquad
       Y=\sum_{i\ge1}3^{i-1}2^{-T_i}\in\mathbb Z_3,\qquad
       Z_n=[Y]_n=Y\bmod3^n .
\]
Read the residues as least nonnegative representatives. All entropies
and logarithms are binary. Write
\[
       \gamma=\log 3,\quad h=H(G)=H_2(p)/p,\quad
       d=\min(h,\gamma),\quad E_n=nd-H(Z_n),
\]
with \(H_2\) binary entropy. There is a uniform effective bound
on each compact subinterval of \(0<p<1\),
\[
                    0\le E_n\ll n\frac{\log\log n}{\log n}
                               \qquad(n\ge4).                     \tag{1}
\]
At the critical parameter \(p=\theta\), where
\(H_2(\theta)=\gamma\theta\), the other direction is
\[
            E_n\ge(\sqrt{2/\pi}+o(1))\sigma\sqrt n,
      \qquad \sigma^2=\operatorname{Var}(\log(p(1-p)^{G_1-1})).           \tag{2}
\]

There is a version without a random total time. Sample uniformly from
the \(\binom{t-1}{n-1}\) ordered positive compositions of t into
n gaps. Use the same formula for \(Z_n\). Uniformly when n/t lies
in a fixed compact subinterval of \((0,1)\),
\[
 \boxed{\quad H(Z_n)=
    \min\left(\log\binom{t-1}{n-1},\gamma n\right)
            +O\left(n\frac{\log\log n}{\log n}\right).\quad}       \tag{3}
\]
Thus at the critical ratio there are
\(3^n 2^{-O(n\log\log n/\log n)}\) or more distinct roots modulo
\(3^n\) of legal inverse words at that prescribed clock. This is
a statement on the number of roots. It does not give a positive
proportion of all roots, nor does it imply that any prescribed
positive integer is among them.

The qualitative entropy rate, including much more general gap laws,
is in [PR 231, ERGODIC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md).
We use its idea of reversing a prefix of known clock and trit residue.
Independence allows a **single trit** to measure the entropy gain
from the remaining ambiguity. This yields a direct quantitative
recursion. For the sharper integrability below the critical parameter
and singularity at the threshold see
[PR 231, AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md).
No absolute continuity or regularity theorem is needed here.

## 1. A quantitative gain on three symbols

For independent U,V in \(\mathbb Z/3\), write \(w=H(V)\).
There are absolute positive constants c,C with
\[
 H(U+V)-H(U)\ge c(\gamma-H(U))\,\frac{w}{\log(C/w)},             \tag{4}
\]
interpreting the last factor as zero at zero. Indeed the gain is
the mean relative entropy of the translates of the law P of U
from their mixture. Pinsker's inequality and the variance identity
in Euclidean norm bound this below by a constant times
\[
        \mathbb E\,\|P(\cdot-V)-P(\cdot-V')\|_2^2
\]
for an independent copy V'. Either nontrivial translation gives
squared distance \(3\|P-\mathrm{unif}\|_2^2\), which dominates
a positive multiple of \(\gamma-H(U)\) by the chi-square upper
bound on relative entropy. With \(e=1-\max_v\Pr(V=v)\), the
two copies differ with probability at least e, while
\(w\le H_2(e)+e\le e\log(8/e)\). Inverting this increasing
bound on \([0,2/3]\) gives \(e\gg w/\log(C/w)\). For example
one can substitute \(e=w/(4\log(32/w))\) to verify a lower
bound of this form.

For large C the function \(f(w)=w/\log(C/w)\) extended by zero
is increasing and convex for \(0\le w\le\gamma\), by differentiation.

## 2. The entropy of the unknown translate

Write \(H_j=H(Z_j)\), with \(H_0=0\), and
\(e_j=d-(H_j-H_{j-1})\). Then \(e_j\ge0\) is nonincreasing.
In fact the entropy increment is at most \(\gamma\) as it adds
one trit. It is also at most h because
\[
 H_j=H_{j-1}+h-H(G_1\mid Z_j).
\]
This follows by conditioning on the first gap and using that the
remaining series is independent, with multiplier 3 times a unit.
The conditioning in the last term becomes finer with j.

Let \(A=T_n\), let W be the first n gaps, and write
\[
 B=\sum_{i=1}^n 3^{i-1}2^{A-T_i},\qquad
 C_0=(A,Z_n),\qquad V=\frac{B-2^A Z_n}{3^n}\in\mathbb Z .
\]
Then, with an independent series Y' of the same law,
\[
            (Y-Z_n)/3^n=2^{-A}(Y'+V).                            \tag{5}
\]
Given \(C_0\), the integer V recovers W. Indeed B is known, and
its least binary exponent gives the exponent of the last term
since the coefficients are odd. Subtract that term and continue.
Consequently, writing \(a=h-d\ge0\), we have
\[
 H(V\mid C_0)=nh-H(Z_n)-H(A\mid Z_n)
                    \ge an+E_n-O(\log(n+1)).
\]
The logarithmic bound follows from the mean of A, for example by
comparison with a geometric distribution of that mean.

Fix an integer r large enough depending only on the compact
parameter range and take \(m=rn\). Then
\[
       H([V]_m\mid C_0)\ge an+E_n-C_1\log(n+1).                   \tag{6}
\]
Indeed \(|V|\le 2^{A+1}\), and \(\mathbb E[A; A>K n]\)
decays exponentially for K large enough by the geometric moment
generating function. Take r large enough that the reduction is
injective on the stated range of V for \(A\le K n\). The entropy
cost on the other event is bounded by that truncated expectation,
since conditional on A there are at most \(2^A\) compositions.

## 3. Recursion on geometric scales

Let \(b=\gamma-d\ge0\). By (5),
\[
        H_{n+m}-H_n\ge H([Y'+V]_m\mid C_0).
\]
In expanding the right-hand side one digit at a time, condition
on the separate lower digits of **both** summands. This only
decreases each entropy and fixes the incoming carry. At position
\(j=0,\ldots,m-1\), the conditional trits are independent, and
the conditional law on the Y' side is independent of \(C_0\) and
the V past. Its average deficit from \(\gamma\) is
\(b+e_{j+1}\ge b+e_m\). Apply (4) and take expectations. The two
factors in its lower bound average separately. Summing in j,
convexity then gives
\[
 E_n+E_m-E_{n+m}\ge
       c(b+e_m)\,m f\big(H([V]_m\mid C_0)/m\big).                \tag{7}
\]

Set \(u_n=E_n/n\), nonincreasing by §2. Whenever
\(nu_n\ge 2C_1\log(n+1)\), the following bound holds with
fixed positive constants:
\[
         u_{(r+1)n}\le u_n-
                   c'\frac{u_n^2}{\log(C'/u_n)}.                 \tag{8}
\]
Indeed if \(e_m\le u_n/2\), the last n increments of E through
\(m+n\) are at most \(u_n/2\), and \(E_m\le m u_n\).
This already gives a fixed proportional decrease. Otherwise
use (6)–(7) with the lower bound \(nu_n/2\) in (6).

For clarity, take \(n=(r+1)^j\) and examine the last half of
the j scale steps. If the size requirement for (8) fails anywhere
there, monotonicity already bounds \(u_n\) by
\(O(j(r+1)^{-j/2})\). If a value is below \(1/j\) the desired
bound follows as well. Otherwise the denominator in (8) is
\(O(\log j)\), and the reciprocal of u increases by at least
\(c''/\log j\) per step. This gives \(u_n\ll(\log j)/j\).
Monotonicity between the scales proves (1).

## 4. Retaining the estimate at one prescribed clock

Take \(p=n/t\), and realize the composition law by conditioning
iid geometric gaps on \(A=t\). Split the n gaps into two
consecutive blocks of lengths \(l=\lfloor n/2\rfloor,n-l\).
On either block the new marginal law P' is bounded by a constant
times the old law P, uniformly in the specified parameter range.
Indeed \(\Pr(A=t)=p\Pr(\operatorname{Bin}(t,p)=n)\gg n^{-1/2}\)
by Stirling's formula. The maximal probability of any total on the
other block is \(O(n^{-1/2})\), by the same binomial formula and
the maximal binomial atom bound.

Let \(W_i,Z_i',A_i\) denote the gaps, trit residue and total of
block i, using a fresh series formula for each residue. Under the
conditioned law we have
\[
   H(Z_n)\ge H(Z_1')+H(Z_2')-H(A_1).                              \tag{9}
\]
Indeed the low l trits give \(Z_1'\). Condition further on
\(W_1\) to bound the entropy of the other trits below.
Their conditional law is an invertible affine transformation
of the second residue, whose distribution depends on the first
block only through \(A_1\). Also \(H(A_1)\le\log(t+1)\).

If \(h\ge\gamma\), the entropy deficit from uniform trits
on each block after conditioning is \(O(1+E_{|W_i|})\).
In fact for distributions \(P'\le C P\) and uniform base U,
\[
       D(P'\Vert U)\le \log C+C\big(D(P\Vert U)+O(1)\big),
\]
by bounding the negative part of the log likelihood in expectation
under P, using boundedness of \(-x\log x\) on the unit interval.
Apply this to the block residue and use (9).

If \(h\le\gamma\), consider instead the ambiguity of a block.
Under the original law
\(H(W_i\mid Z_i')=E_{|W_i|}\), while after conditioning it is at
most \(C E_{|W_i|}\) by domination of the joint laws and the
cross-entropy bound using the old conditional probabilities.
Consequently
\[
   H(W\mid Z_n)\le
       H(W_1\mid Z_1')+H(W_2\mid Z_2')
                   \le C(E_l+E_{n-l})
\]
in the conditioned law. Here the low trits supply the first
residue, and after recovering the first block one recovers the
second residue as well. The word entropy under conditioning is
exactly \(\log\binom{t-1}{n-1}\). Both cases now give (3) by (1)
and the two trivial upper bounds. Each root residue represents
trit legality through n inverse gaps, with no restriction that
the final inverse value stay a unit. This follows by solving the
affine identity modulo \(3^n\) and peeling the n gaps.

## 5. Fluctuation obstruction at equality

Return to iid geometric gaps with \(h=\gamma\). Write
\(W_l(z)=3^l\Pr(Z_l=[z]_l)\), and let \(Y^{(j)}\) denote the
infinite tail starting after the first j gaps, in its own coordinates.
Keeping only that particular prefix gives
\[
   \log W_n(Y)\ge
      S_j+\log W_{n-j}(Y^{(j)}),\qquad
   S_j=\sum_{i=1}^j \log(3p(1-p)^{G_i-1}).
\]
This holds for every \(0\le j\le n\) with \(W_0=1\).
The chance that some tail logarithm drops below \(-L\) is at most
\((n+1)2^{-L}\) by summing the masses of its small cylinders,
then taking a union bound. Thus
\[
      E_n=\mathbb E\log W_n(Y)\ge
                 \mathbb E\max_{0\le j\le n} S_j-O(\log(n+1)).
\]
The increments are centered with variance \(\sigma^2>0\).
Donsker's theorem and the Brownian reflection principle give
\(\mathbb E\max_{j\le n}S_j/\sqrt n\to\sigma\sqrt{2/\pi}\),
with uniform integrability by the martingale \(L^2\) maximal
inequality. This proves (2).

These estimates are written proofs. They leave a substantial gap
between the two rates for the critical entropy loss. In particular
(3) does not decide the first logarithmic correction in the inverse
clock needed for a positive density of trit roots.

## 6. Quantitative bounds on either side

The very same recursion gives explicit dependence on the distance
in entropy from the threshold. With constants uniform on the compact
parameter range,
\[
 u_n\ll
 \begin{cases}
  \exp(-c\,a\log n/\log(C/a)), &a=h-\gamma>0,\\
  \exp(-c\sqrt{b\log n}), &b=\gamma-h>0 .
 \end{cases}                                                       \tag{10}
\]
In the proof of (8), under the same size requirement, one can
retain both a and b to get
\[
 u_{(r+1)n}\le u_n-
       c\,(b+u_n)(a+u_n)/\log(C/(a+u_n)).
\]
For \(e_m>u_n/2\) use (6) and (7). Otherwise the earlier
proportional decrease suffices because \(ab=0\) and all
parameters are bounded. In the first case of (10), apply the
resulting proportional decrease with factor
\(1-c a/\log(C/a)\) over the final half of the scale steps
as before. In the second case, each such step increases
\(\big(\log(C/u_n)\big)^2\), with the square on the logarithm, by
at least a constant times b. Indeed the logarithm increases
by at least \(c'b/\log(C/u_n)\), provided the next deficit
is positive. The small-value and zero cases are immediate.
The same estimates with an added \(O(\log n/n)\) hold for the
error in (3) divided by n, by the two-block argument. For
\(h>\gamma\) at a fixed parameter, AC cited above is stronger.
The explicit uniform estimates are useful as p varies.

[CriticalTrits.lean](CriticalTrits.lean) checks the three-symbol
Euclidean identities in (4), the integer rearrangement underlying
(5), and the reciprocal iteration used after (8). The entropy
inequalities and probability limits are written arguments.

## 7. Exact exponent for outputs retaining a fixed displacement

There is an application to the threshold in [THRESHOLD](THRESHOLD.md)
when the **grade** is also specified. Write \(F_b(x)=(3^b x+b)/2\)
for either bit. For a chronological k-bit word w of grade q, write
\(F_w(v)=\beta_w+3^q2^{-k}v\). Fix an interval
\(I=[a_0,b_0]\) with \(0<a_0<b_0\), and let
\(0<\eta<a_0\). Let M count distinct outputs in I of exact
denominator \(2^k\), for all such words and all nonnegative
integer seeds v, imposing the extra condition
\[
                         3^q2^{-k}v\ge\eta .
\]
Set \(p=q/k\). Uniformly on compact subintervals of
\((0,1/\gamma)\),
\[
      \boxed{\quad \log M =
       k\big[1-(\gamma p-H_2(p))_+\big]
              +O\big(k\log\log k/\log k\big).\quad}                \tag{11}
\]
In fact the lower bound holds already with \(\beta_w\) at most
any fixed positive constant, however small. Thus the seeds can be
restricted to one fixed multiplicative window at the height
\(2^{k-\gamma q}\). For p uniformly separated from \(\theta\),
(10) improves the error term as there. At \(q=\theta k+O(1)\)
the estimate gives \(M=2^{k-o(k)}\). The barrier in THRESHOLD
§4 applied at this grade gives \(M\le2^k k^{-3/2+o(1)}\), by
(3) and (4) there and the elementary count of eligible seeds.
The present entropy argument leaves a gap in that polynomial range.

Indeed the upper bound in (11) follows by counting all points on
the grid or at most \(O_I(2^{k-\gamma q})\) seeds per word.
For the other direction, read a uniform composition at the clock
\(t=k,n=q\) from §4 as specifying the positions \(T_i\) of ones
measured from the outer end of a word. Its final such position is
k. We have
\[
        \beta_w=\sum_{i=1}^q3^{i-1}2^{-T_i},\qquad
                   2^k\beta_w\equiv2^k Z_q\pmod {3^q}.
\]
A proportion bounded away from zero of these words have
\(\beta_w\le\epsilon\) for any fixed \(\epsilon>0\).
To see this, the outer \(k-1\) bits are uniform of fixed weight
\(q-1\), and the innermost bit is one. Require a fixed h leading
zeros from the outer end, at constant probability cost. On the
remaining bits let \(Q_j\) be the grade of the first j. For
\(j\le k-1-h\) and sufficiently small fixed \(s>0\), sampling
without replacement gives
\[
      \mathbb E\big[3^{sQ_j}2^{-sj}\big]\le
      \left(\frac{1+(3^s-1)(q-1)/(k-1-h)}{2^s}\right)^j
                       \le\rho^j
\]
for some \(\rho<1\), uniformly for large k at fixed h. The first
inequality follows by expanding the product of factors
\(1+(3^s-1)b_i\) and bounding the all-ones probabilities by the
corresponding powers of the sample proportion. The strict inequality
in the base follows by differentiation at zero since \(p<1/\gamma\)
with uniform slack. Thus the s-moment of the remaining intercept
is bounded by an absolute geometric sum for this parameter range,
using \(s<1\). The h zeros scale it by \(2^{-h}\), proving the claim
by choosing h large.

Apply the entropy bound (3) also after restricting to this event of
positive probability. In detail set
\(D=\min(3^q,\binom{k-1}{q-1})\). On either part of the partition
by this event the entropy is at most \(\log D\), and the partition
costs at most one bit. Hence on the retained part the deficit from
\(\log D\) is bounded by the old deficit plus one, divided by the
retention probability. This argument also preserves the rates (10).
There are at least
\(D\,2^{-O(k\log\log k/\log k)}\) distinct residues with this
intercept bound.

Use \(\epsilon<a_0-\eta\). For each retained residue fix one
representing word and take **every** odd c in \(2^k I\) with
\(c\equiv2^k Z_q\bmod3^q\). There are
\(\gg_I 2^{k-\gamma q}\) choices for every residue, without any
overlap. The integer \(v=(c-2^k\beta_w)/3^q\) is an eligible
seed since \(c/2^k-\beta_w>\eta\). This proves (11) by Stirling's
formula. The counting argument is for the entire source window.
It gives no comparable lower bound for a prescribed sequence of
individual seeds.
