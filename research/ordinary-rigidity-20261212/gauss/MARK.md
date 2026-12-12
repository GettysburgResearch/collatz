# A bounded positive slice and a uniform estimate of its fluctuations

**Proposed written theorem.** The formulas use the stopped comparison and
signed trit estimate of
[PR215, (1) and (3)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/escape/phase2/NATIVE_BINOMIAL_TRANSFER.md).
The consequences for the worst time exponent use the additional inputs of
[LATE](../pressure/LATE.md) and [EXPONENTS](../pressure/EXPONENTS.md).
Here and throughout, reaching 1 for all positive inputs is **open**.

Let \(T(2x)=x,\ T(2x+1)=3x+2\), \(q_n(x)\) count odd inputs among
the first n departures and put
\[
 S_j(x)=2q_j(x)-j,\qquad
 L(x)=\min\{j\ge0:T^j x=1\},\qquad \min\varnothing=\infty .
\]
Use the positive square slice of [RAY](../noether/RAY.md),
\(n=112m^2,\ k=63m^2,\ r=2k-n=14m^2\), with **one further condition**
\[
 G_m=\sum_{\substack{1\le x\le 2^n,\ q_n(x)=k\\
           S_{n+i}(x)>S_n(x)\ (1\le i\le n)}}\frac1x .           \tag{1}
\]
The inequality need only be checked through date \(2n\). The requirement
at \(i=2\) already excludes all inputs reaching the pair by n. The
remaining mark makes a crucial counting difference. Along any path the
marked dates through n occupy distinct score levels.

Write \(a=\log 2,\ b=\log 3,\ \nu=a-b/2,\ \kappa=2a/b-1\), with
natural logarithms. Use the clock and scalar
\[
  t_m=r/\kappa,\qquad c_j=\sum_{x>0:T^jx=4}\frac1x .
\]
Our assertions are as follows.

* The sequence \(G_m\) is **bounded**. It tends to zero if all
  positive integers reach 1. Otherwise it is bounded away from zero
  at every sufficiently late date. This differs from the unmarked
  case, where even boundedness would imply a quadratic bound on the
  time of every terminating start by [SPIKES](../noether/SPIKES.md).
* There is a bounded total error **on each block of squares**
  \[
    \boxed{\displaystyle
    \sum_{M\le m\le 2M}\left|G_m-2(\nu-c_{\lfloor t_m\rfloor})\right|
                \ll1 .}                                         \tag{2}
  \]
  In particular \(G_m\) tends in Cesàro mean absolute difference to
  \(2\nu D\), where D is the logarithmic density of the integers
  which never visit 1, by [FOUR](../pressure/FOUR.md). For any
  fixed positive tolerance, at most a bounded number of samples
  in a sufficiently late block miss that value by the tolerance.
* Even the **pointwise rate** uses the same exponent as the
  one-sided deficit. For each \(u>0\),
  \[
        \boxed{\displaystyle G_m=O(m^{-2u})\
         \Longleftrightarrow\
        (\nu-c_j)_+=O(j^{-u}).}                                   \tag{3}
  \]
  This includes the endpoint if the supremum is positive and finite.
  In particular, any positive power bound forces a polynomial time
  bound for every positive starting integer. We establish no such
  power bound.

Section 1 proves an estimate keeping the actual small starts in (1),
without any hypothesis on how soon they enter 1. Sections 2–3 give
the rate and Section 4 the error in (2). The mark in (1) is used in
both comparisons. No terminal membership oracle occurs in (1).

## 1. The scale of the delayed starts

Take \(J=\lfloor n^{1/4}\rfloor\) and use
\[
 Q(u,J)=\max_{0\le i\le J}
       \sum_{\substack{2^i<y\le2^{i+1}\\L(y)>u}}1/y .
\]
For all large m, and each fixed A, there are constants \(C_1,C_2>0\)
independent of m such that
\[
 \boxed{\displaystyle
 C_1 Q(t_m+C_2\sqrt n,J)
 \ \le G_m\le\
 C_2 Q(t_m-\sqrt n\log n,J)+O_A(n^{-A}) .}                        \tag{4}
\]
The positive constants can be chosen independent of A. In fact the
lower bound holds with J replaced by \(\lfloor\sqrt n\rfloor\) and a
change of constants. Here is the key finite observation.

Put
\[
 \chi_n(z)=1_{\{S_i(z)>0\ (1\le i\le n)\}},\qquad
 R_y=\begin{cases}S_{L(y)}(y)&L(y)<\infty,\\
                         \infty&L(y)=\infty.\end{cases}
\]
The mark on an intermediate date j is
\(\chi_n(T^j y)=1\). If two such dates \(0\le j<j'\le n\)
occur, \(S_{j'}(y)>S_j(y)\) by addition of the scores.

Define
\[
           \eta=\frac{2a}{\log(10/3)}-1>1/8.
\]
Up to and including a first hit one has
\[
       S_j(y)\ge\eta j-\frac{2\log y}{\log(10/3)} .              \tag{5}
\]
Indeed each earlier odd departure is at least 3 and
\(1\le T^j y\le y (10/3)^{q_j(y)}2^{-j}\).
At a finite first hit we also have
\[
  \kappa L(y)-\frac2b\log y-O(\log(2+L(y)))\le R_y
       \le\kappa L(y)-\frac2b\log y.                             \tag{6}
\]
Multiply the exact height factors. The logarithm of the correction
product is between zero and \(\sum_{i<L(y)}1/(3T^i y)\), which is
\(O(\log(2+L(y)))\) by distinctness before the hit.

Fix \(\sigma\) with \(1/(8\eta)<\sigma<1\) and take a sufficiently
small absolute \(\delta>0\). Uniformly for \(\log y\le2\sqrt n\)
and integer \(v\) with \(|v-r|\le\delta n\), the following holds
for all sufficiently large n.
There is a marked date \(j<n\) with \(S_j(y)=v\) **if and only if**
\(v<R_y\). In that case j is the last visit to v, and \(j<\sigma n\).

In fact any such marked date is before a hit, since the period-two
pair fails the mark. Formula (5) puts it below \(\sigma n\).
If the first hit comes by \(j+n\), its score must exceed v.
Otherwise (5) gives that bound whenever a finite first hit comes
later. Conversely, for \(v<R_y\) the score starts at zero and
eventually stays strictly above v, since after a finite first hit
the scores alternate between \(R_y\) and \(R_y+1\).
The steps are \(+1,-1\), so the last visit exists, is marked, and
is below \(\sigma n\) by (5). In the forward direction (5) also
excludes every later return after the n dates of the mark and
before the first hit. Thus all these dates are the same intrinsic
last-visit dates as the sampling parameter m varies.

## 2. Pointwise upper and lower bounds

### Upper bound

No term of (1) has \(x\le e^{c n}\) for a small absolute \(c>0\),
by (5), since it would have to survive through n. On each remaining
octave \((2^{i-1},2^i]\) dominate the reciprocal sum by twice the
probability of the test under a uniform positive start through \(2^i\).

Apply PR215 (1) at date n and height \(J\log 2\), reserving
\(d=\lfloor n/32\rfloor\) dates. With superpolynomially small
error the tested pair may be replaced in law by
\[
       (B_s+q_{n-s}(y),T^{n-s}y).
\]
Here \(B_s\) counts fair ones up to s and s is the earlier of
\(n-d\) and the first crossing
\[
                 i a-sa+b B_s\le Ja.
\]
Conditional on the walk y is uniform through
\(\exp(i a-sa+bB_s)\). The mark is a test of the genuine second
coordinate, so the cited comparison applies. On the time stop
without a height crossing, the test forces \(2B_s-s\ge r-d\), of
exponentially small probability. On crossing the upper cutoff for y
is in \([2^{J-1},2^J]\). In all cases \(s\gg n\) by the lower
bound on the source octave.

For a given s and integer \(u=2B_s-s\), a crossing can apply at
**at most two** values of i by the final strip of width a.
The probability is at most
\[
            C n^{-1/2}\exp(-c' u^2/n)
\]
for each, by the binomial point bound at the fixed date s.
After crossing the grade condition becomes \(S_{n-s}(y)=r-u\).
For each y and u at most one s can work, by uniqueness of the
marked date. The range \(|u|>\kappa\sqrt n\log n\) costs less
than any inverse power after summation. In the remaining range
Section 1 and (6) force \(L(y)>t_m-\sqrt n\log n\).
Summing first over s and i at fixed u and y, using the conditional
probability bound \(2^{1-J}\) per y, and then summing the Gaussian
over u proves the upper bound. We used
\[
  2^{-J}\#\{1\le y\le2^J:L(y)>v\}\le 2 Q(v,J)\qquad(v>0).
\]
The total comparison error stays smaller than every fixed inverse
power on summing over \(O(n)\) octaves, by increasing its exponent.

### Lower bound

Use the unrestricted central first-arrival input in
[FLOOR §1](../arrival/FLOOR.md) with real cap \(1/32\).
As in [DELAY §2](../noether/DELAY.md), start with the maximizing
octave, allowing even \(J=\lfloor\sqrt n\rfloor\) for this
argument. Remove powers of two, retaining one valuation. This
leaves odd integers in one octave of reciprocal mass at least half
the original, since the original weights at valuation l were
\(2^{-l}\) times the new weights. The new first times are reduced
by at most \(J+1\). Keep the units modulo three or the multiples,
whichever has greater mass. In the latter case replace each odd z
by \(4z+1\). This costs at most a factor five and sends the octave
two places higher. The new unit reaches \(Tz\) after three steps
without an earlier hit. Thus we have odd units y in one octave,
\(\log y\le2\sqrt n\), retaining a positive fraction of the mass.

Take \(C_2\) sufficiently large. Then \(R_y>r+\sqrt n\) by (6)
if \(L(y)\le n\), and by (5) or avoidance otherwise.
For every integer v within \(\sqrt n\) of r take the marked date
j from Section 1. Write \(s=n-j,\ l=k-q_j(y)\).
Then \(s\asymp n,\ 2l-s=r-v\), and \(j\ge v\). With
\(Y=2^s3^{-l}\) the first-arrival estimate supplies
\(\gg Y/\sqrt n\) different x with
\[
   T^s x=y,\quad q_s(x)=l,\qquad Y(y-1/32)<x<Yy .
\]
All are within the cutoff since \(2^s y\le2^n\). Each has
the desired total grade and the required future mark.

The lists are disjoint. At a single date s the endpoint fixes y
and j fixes v. If a path visits an earlier odd unit z in the
same octave, the suffix from z to y of multiplier \(\lambda\)
contributes at least \(\lambda/3\) to the real affine correction
at y. The full correction is below \(1/32\). Thus
\(y<(3/32)z+1/32\), impossible in the same octave.
There are order \(\sqrt n\) lists per y, each of reciprocal mass
\(\gg1/(y\sqrt n)\). This proves (4).

## 3. Consequences for the deficit and for individual starts

The upper bound in (4) gives \(G_m=O(1)\). For the rate one can
use [LATE (1)](../pressure/LATE.md) with its octave exponent
\(1/4\), allowing changes of constant in the time parameters.
In detail, if \((\nu-c_i)_+=O(i^{-u})\), choose
\(N=\lfloor t_m/3\rfloor\) in LATE with octave exponent \(1/3\).
Its delay maximum at date \(2N\) then dominates
\(Q(t_m-\sqrt n\log n,J)\), since entering the pair and first
visiting 1 differ by at most one step. This gives \(G_m=O(n^{-u})\).
If all starts reach 1, then \(c_i\to\nu\) by FOUR and exactly
the same comparison gives \(G_m\to0\).

Conversely for large i choose \(m\asymp\sqrt i\) with
\(t_m+C_2\sqrt n<i/2\), by taking a small constant in the choice.
The unsmoothed [EXPONENTS (2)](../pressure/EXPONENTS.md)
at \(Y=2^{\lfloor n^{1/4}\rfloor}\) gives
\[
    \nu-c_i\le \tfrac12 Q(t_m+C_2\sqrt n,J)+O_A(i^{-A})
\]
since delay at date i implies \(L>i\). Now apply the lower
bound of (4). This proves (3). The worst-time implication follows
also directly from (4), since a single delayed \(x>1\) through the
chosen octave range charges \(1/x\) there. In particular a single
fixed avoiding x bounds every sufficiently late \(G_m\) away
from zero by a constant depending on x.

## 4. Comparison with the reciprocal mass at 4, with no block growth

Use \(b_y=3\mathbf1_{y\equiv2\bmod3}/(2y-1)-1/(2y)\) and let
\(\pi_s(h)=2^{-s}\binom{s}{h}\), zero off the support. Define
\[
 K_m(y)=\sum_{0\le j<n}
       \chi_n(T^j y)\,\pi_{n-1-j}(k-1-q_j(y)).
\]
For a block \(M\le m\le2M\) put \(Y=2^{\lfloor\sqrt M\rfloor}\).
Uniformly on the block, with arbitrary fixed A, we have
\[
 \begin{split}
 G_m&=\sum_{y\le Y}b_y K_m(y)+O_A(M^{-A}),\\
 \nu-c_{\lfloor t_m\rfloor}
     &=\sum_{y\le Y} b_y\,\mathbf1_{L(y)>\lfloor t_m\rfloor+1}
                                     +O_A(M^{-A}).                \tag{7}
 \end{split}
\]
The second line is [FOUR (2)–(3)](../pressure/FOUR.md), including
its proof by truncated trit comparison. For the first line the
terminal mark requires care with the cutoff because it uses future
letters. Fix n and write
\[
  H_j(l,X)=\sum_{\substack{1\le x\le X\\q_j(x)=l}}
                           \chi_n(T^j x)/x.
\]
Use integer X, \(X_0=\lfloor X/2\rfloor\),
\(X_1=\lfloor(3X+1)/2\rfloor\). The exact recursion is
\[
 H_{j+1}(l,X)=\tfrac12 H_j(l,X_0)+\tfrac12 H_j(l-1,X_1)
       +\sum_{\substack{y\le X_1\\q_j(y)=l-1}}
                                    b_y\chi_n(T^j y).
\]
Indeed the odd preimage of y is \((2y-1)/3\) when legal.
Starting at \(H_n(k,2^n)\), every cutoff with j dates left
lies between \(2^j\) and \(4^n\). Thus the final \(H_0\) terms
cost \(O(n\pi_n(k))\). The signed terms with \(j\le n/32\)
are also exponentially small after summing over branches, by
the fair count tail for the earlier \(n-1-j\) decisions and the
trivial \(O(n)\) bound per sum.

For \(j>n/32\), each signed term can be cut at Y with error
\(O_A(M^{-A})\), uniformly in every label and preceding branch.
Apply PR215 (3) on each initial interval and then partial summation
on each octave for the joint test of grade and endpoint, using
\(b_y=(3\mathbf1_{y\equiv2\bmod3}-1)/(2y)+O(y^{-2})\).
There are \(O(n)\) octaves and both the log cutoffs and the time are
at least a fixed positive power of M. Increase the input exponent to
absorb the octaves and dates. At each date the preceding branch
weights sum to one, and the common cutoff now gives exactly the
binomial kernel in \(K_m\). This proves (7).

### A deterministic block estimate for one starting integer

Uniformly for \(y\le Y\),
\[
 \sum_{M\le m\le2M}
       \left|K_m(y)-2\mathbf1_{L(y)>\lfloor t_m\rfloor+1}\right|
                                                    \ll1 .         \tag{8}
\]
We give details because the dates of the last visits can jump,
even though their score increments are one.

For every positive integer \(v<R_y\) let \(d(v)\) be the last
date with \(S_{d(v)}(y)=v\). The dates are strictly increasing.
Extend the function by zero at nonpositive v and by its last
value once the range is exhausted, using zero everywhere for
an empty range. Truncate its values above \(500M^2\).
For each m also put \(d_m(v)=\min(d(v),\lfloor\sigma n\rfloor)\).
Neither truncation changes a date used in Section 1.

In \(K_m\) the terms with \(|S_j(y)-r|>\delta n\) are exponentially
small by the binomial bound, using the exact centered displacement
\(r-1-S_j(y)\). For the rest use Section 1, and set
\[
        \varphi(s,u)=\sqrt{2/(\pi s)}\,e^{-u^2/(2s)}.
\]
For large n this gives
\[
       K_m(y)=
        \sum_{1\le v<R_y}
              \varphi(n-1-d_m(v),r-1-v)+O(n^{-1/2}).            \tag{9}
\]
Indeed \(n-1-d_m(v)\asymp n\), the parity is correct in the
retained range, and the binomial local estimate by Stirling has
uniform additive error \(O(n^{-3/2})\) there. For example use
the Taylor expansion on \(|u|\le\sqrt n\log n\), keeping the
Gaussian times the fourth-degree polynomial in \(u/\sqrt n\)
in the error, and exponential tails elsewhere. Extending the
Gaussian sum outside the retained range costs exponentially little.

In (9) freeze \(d_m(v)\) at \(d_m(r)\).
The total absolute cost at m is at most
\[
       \frac Cn\sum_{l\in\mathbb Z}
         \big(d(l+1)-d(l)\big)e^{-c(l-r)^2/n}.                   \tag{10}
\]
In fact \(|\partial_s\varphi(s,u)|\ll n^{-3/2}e^{-c u^2/n}\)
in this range of s. Bound the change in date by summing the
increments between v and r, interchange the sums, and use a
one-sided Gaussian sum bounded by
\(C\sqrt n\, e^{-c'(l-r)^2/n}\) for the v beyond each increment.
The shifts by one cost a constant. Since \(r=14m^2\) has spacing
at least \(28M\), the sum in m of these exponentials is uniformly
bounded at each l. The total increase of d is at most \(500M^2\).
Thus (10) costs \(O(1)\) on the whole block.

The full frozen Gaussian sum over all integer v equals
\(2+O(n^{-1/2})\) by comparison to its integral. The factor two
comes from the span-two binomial law evaluated at consecutive
score levels with different dates. Omitting \(v\le0\) costs
exponentially little. For a finite \(R_y\) the upper truncation,
when compared to \(2\mathbf1_{R_y>r}\), costs at most
\(O(n^{-1/2}+e^{-c(R_y-r)^2/n})\), again summable on the block
by spacing. Finally \(\mathbf1_{R_y>r}\) and
\(\mathbf1_{L(y)>\lfloor t_m\rfloor+1}\) can differ at only
\(O(1)\) samples. There is no difference when \(L(y)\ge n\),
by (5), including infinite times. Otherwise (6) bounds the
distance between \(R_y\) and \(\kappa L(y)\) by \(O(\sqrt M+\log M)\).
Apply spacing once more. This proves (8).

### Combining the signed terms once per block

A direct absolute sum over \(y\le Y\) in (7)–(8) would lose
a factor \(\log Y\). Instead choose any signs \(\epsilon_m\)
on the block and form
\[
    F(y)=\sum_{M\le m\le2M}\epsilon_m
       \left(K_m(y)-2\mathbf1_{L(y)>\lfloor t_m\rfloor+1}\right).
\]
It is bounded uniformly on \(y\le Y\) by (8). Delete the terms
\(j\le n/32\) inside each kernel, with uniformly exponentially
small cost. The resulting function is still uniformly bounded.
On each octave \((2^i,2^{i+1}]\) through Y put
\(h=\lfloor i/4\rfloor\). The whole function there is a test of
\((q_h(y),T^h y)\), since all remaining j exceed h and the delay
event can be read at a later date. In detail \(L(y)>t+1\)
is equivalent to \(T^t y>2\) for integer \(t\ge0\).
The test can be extended by zero off the observed finite pairs.
PR215 (3) with partial summation bounds its signed contribution by
\(O((1+i)^{-2})\), using the trivial bound for small i.
Thus \(\sum_{y\le Y} b_y F(y)=O(1)\) uniformly in the signs.
Taking the signs of the actual discrepancies in (7) proves (2).

The argument permits large jumps in the last-visit dates, so
(2) does not assert convergence of the difference at every m.
The pointwise comparison (4) is separate. It shows precisely
where a delayed small source can still keep the marked sum
positive, even though the mark bounds the entire sum.

## Relation to the strict parity gate and Lean scope

The infinite strict future gate and its sampling at the initial date
have been studied in [PR213](https://github.com/GettysburgResearch/collatz/pull/213),
including `SHARP_TRUE_GATE_SAMPLING.md` and `SUPERCRITICAL_TRUE_GATE_RETURNS.md`.
Here the test is at the other end of a prescribed atypical total,
on a finite horizon. Uniqueness of the marked date bounds the
positive sum, and monotonicity of those dates as functions of the
level controls the fluctuations. No gate sampling theorem is used.

[LastVisit.lean](LastVisit.lean) checks the score reindexing
(`sum_bound`) and the crossing argument for a path with high
future scores (`crossing`). Under the explicit `OrdinaryRay.Arrival`
hypothesis from [Ray](../noether/Ray.lean), `forced` checks that
any avoiding input forces a positive lower bound at all sufficiently
large m even within the intersection of (1) with
[RestrictedRay.selected](../pressure/RestrictedRay.lean). This includes
the option of any additional finite observation time depending on m.
The statement `convergence_of_thin` checks the resulting implication
from a subsequence tending to zero in (1). The arrival estimate, the
two-way bounds (4) and the analytic conclusions (2)–(3) are written
arguments only.
