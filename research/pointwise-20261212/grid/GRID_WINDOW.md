# Exact sparse coverage under a moment budget and in the critical window

**PROPOSED written theorems, source-qualified.**
Use [THRESHOLD](THRESHOLD.md), [DYADIC_CORES](DYADIC_CORES.md)
and [GRID_BRIDGE](GRID_BRIDGE.md), with their respective inputs.
Thus \(N_k(A)\) counts distinct exact-denominator \(2^k\) outputs
in \(I=[a,b)\subset(0,\infty)\) using k unrestricted bits from
positive integer seeds in A. We use logarithms to base two unless
indicated and the same constant \(c_I\) as in those notes.
Fix \(1/2<p<\theta_*\), where \(h(\theta_*)=\gamma\theta_*\),
h is binary entropy in bits and \(\gamma=\log 3\). Put
\[
 s=\log_3(p/(1-p)),\qquad D=1-\gamma p,\qquad I_p=1-h(p),
 \qquad \chi(s)=\frac{1+3^s}{2^{1+s}},\qquad
 c=-\log\chi(s)=I_p+sD>0.
\]

### Moment budget

For an arbitrary budget \(W=W_k\ge1\), define the real number
\(t_0\ge0\) by
\[
                    W=2^{ct_0}\sqrt{1+t_0}.
\]
If \(n_0=k-t_0\to\infty\), then
\[
     \boxed{\displaystyle
       \max_{\sum_{v\in A}v^s\le W} N_k(A)
                    =(c_I+o(1))\frac{2^k}{\sqrt{n_0}} .}            \tag{1}
\]
This includes subexponential budgets, exponential budgets and
arbitrarily slowly diverging \(n_0\). The exponent s is fixed.
Every admissible A is a subset of \([1,W^{1/s}]\).

### Separate bounds on size and population

Let \(V=2^{Dk+o(k)}\), \(M=2^{I_p k+o(k)}\). Define
\[
  p_t=\frac{t-\log V}{\gamma t},\qquad
  \Delta=\tfrac12\log k+k(1-h(p_k))-\log M .
\]
If \(\Delta\to\infty\), then
\[
      \boxed{\displaystyle
      \max_{A\subset[1,V],\ \#A\le M}N_k(A)
             =(c_I+o(1))2^k\sqrt{c/\Delta}.}                       \tag{2}
\]
For the lower bound for general sublinear errors we use the
extension of the trit estimate explained in §5. No such extension
is needed in (1) or for (2) with
\(\log V-Dk,\log M-I_pk=O(\sqrt{k\log k})\).

In particular take \(V=2^{Dk}k^v\), \(M=2^{I_p k}k^m\). If
\(d=1/2-m-sv>0\), then \(\Delta=d\log k+o(1)\) and the
maximum is
\[
             (c_I\sqrt{c/d}+o(1))\frac{2^k}{\sqrt{\log k}}.          \tag{3}
\]
For \(d=0\) a positive fraction is possible, and for \(d<0\)
all ternary units in density, by GRID_BRIDGE. No endpoint
assertion at \(p=\theta_*\) is intended.

**One infinite set.** For \(\rho=I_p/D\in(0,1)\) and
\(\lambda\in\mathbb R\), take the random set A of
[SPARSE_GRID (4)](SPARSE_GRID.md). Almost surely,
simultaneously for every fixed real v with
\(d=1/2-\lambda-(\rho+s)v>0\), the count
\(N_k(A\cap[1,2^{Dk}k^v])\) has asymptotic (3).
Thus the same set gives the exact constants both here and in
the fixed-exponent regime of SPARSE_GRID.

## 1. A uniform survival bound

For a real seed \(0<v\le V\) with \(V\ge1\), write \(Z_j\) for
the state after j fair chronological bits, \(Q_j\) for their
grade and \(A_j=3^{Q_j}2^{-j}\). For fixed sufficiently large H
one has
\[
  \Pr_{1/2}\{Z_i\ge H\text{ for }0\le i\le t\}
                  \ll \frac{V^s\chi(s)^t}{\sqrt{1+t}}.             \tag{4}
\]
This estimate is uniform with p in a compact subinterval of
\((1/2,\log_3 2)\), without the trit upper restriction on p.

We give the refinement of the crossing argument of THRESHOLD §5
that removes logarithmic losses away from the ballot constraint.
Under independent bits of bias p the fair likelihood at j is
\(\chi(s)^j A_j^{-s}\). Let \(\tau\) be the first date
\(VA_j\le1\), allowing infinity. On \(\tau>t\), sum the
likelihood over \(Q_t\) with \(VA_t>1\) using the maximal
tilted binomial atom \(O((1+t)^{-1/2})\). Consecutive
likelihoods at increasing grades form a geometric progression
of ratio \(3^{-s}\), and the largest one here is at most
\(V^s\chi(s)^t\). This gives (4) for this portion.

Choose \(s'>s\) with \(s'<1\) and H large enough that
\[
       \xi=\frac{1+(3+1/H)^{s'}}{2^{1+s'}}<\chi(s).
\]
This is possible since \((\log\chi)'(s)=-D<0\). On compact
parameter ranges use a common small increment, a common H
and a uniform strict bound on \(\xi/\chi(s)\). From a state z
the probability of remaining above H for l more fair steps,
including its current date, is bounded by
\((z/H)^{s'}\xi^l\), by iteration of the moment inequality.

For \(\tau=j\) we claim
\[
               \mathbb E_p[1_{\tau=j}Z_j^{s'}]
                                      \ll(1+j)^{-1/2}.             \tag{5}
\]
Indeed \(1/2< VA_j\le1\) forces at most one grade at j, and
\[
           Z_j=A_jv+\tfrac13\sum_{i=1}^j b_i A_j/A_i
\]
with \(b_i\) the i-th bit. On this event every ratio in the
sum is at most one. Use subadditivity at power \(s'\).
The first term costs \(O((1+j)^{-1/2})\). For \(l=j-i\)
replace the powered ratio by
\(\min(1,(A_j/A_i)^{s'})\) and retain only the final grade
restriction. Conditional on the last l bits, this restriction
costs \(O((1+j-l)^{-1/2})\) by the binomial bound on the
other bits. The mean of the capped term is \(O(e^{-c_1l})\)
for some \(c_1>0\) uniformly, since
\(A_j/A_i\le2^{-Dl/2}\) outside an exponentially small
upper tail. Summing proves (5), also valid for date zero.

The fair likelihood through the crossing is at most
\(2^sV^s\chi(s)^j\). Use (5) and the fair survival bound
thereafter, then sum
\[
     \sum_{0\le j\le t}(\xi/\chi(s))^{t-j}(1+j)^{-1/2}
                                  \ll(1+t)^{-1/2}.
\]
This proves (4).

## 2. Transferring coverage of almost all intermediate units

Here we record why a missing proportion \(o(1)\) on the
intermediate grid is enough, with no required rate.
Let \(k=t+n\) with both t and n tending to infinity.
Assume that for every fixed integer \(j\ge1\), the t-step
outputs from A cover all but \(o(2^t)\) of the points
\[
         c'/2^t\in[2^{-j},2^j],\qquad \gcd(c',6)=1.
\]
Then
\[
            N_k(A)\ge(c_I-o(1))2^k/\sqrt n.                       \tag{6}
\]

Use the grid \(K_{k,n+j}(1)\) of DYADIC_CORES. Its sample
of representations consists of a uniform dyadic seed in
\([0,1)\) of exact denominator \(2^{t-j}\) and a uniform word
of length \(n+j\). Its first j steps give a point on the
required intermediate grid except possibly at j zeros,
by THRESHOLD §3. For a fixed j-bit word the affine map is
injective on the initial seeds. The uncovered intermediate
points thus cost an additional proportion \(o_j(1)\)
as \(k\to\infty\). Consequently the lost representations have
proportion at most \(2^{-j}+o_j(1)\).

Let R be the multiplicity of the endpoint in this original
grid. The number of distinct endpoints with *no* retained
representation is at most
\[
  \frac{2^{k-1}}{\sqrt{n+j}}\,
       \mathbb E\!\left[1_{\rm lost}\frac{\sqrt{n+j}}{R}\right].
\]
By the reciprocal uniform integrability used in DYADIC_CORES
§1 from [PR 230, MAXWELL](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md),
the expectation tends to zero in the iterated upper limit
\(k\to\infty\) then \(j\to\infty\). Explicitly, cap the
reciprocal at a large constant B, paying a uniform tail and
at most \(B(2^{-j}+o_j(1))\) on the truncated part. All the
retained endpoints in I are covered. DYADIC_CORES (3) and
\((n+j)/n\to1\) at fixed j prove (6).

## 3. Optimizing the moment budget

For the upper bound in (1) take \(t=\lceil t_0+\sqrt{n_0}\rceil\)
and use (4) at \(V=v\) for each seed. The outputs from words
that stay above H through t cost at most
\[
          O(2^k W\chi(s)^t/\sqrt{1+t})\ll 2^k2^{-c\sqrt{n_0}} .
\]
The other outputs belong to
\(\bigcup_{k-t\le l\le k}K_{k,l}(H)\). Since \(k-t\sim n_0\),
DYADIC_CORES (3), (6) give the upper bound.

For the lower bound we can pass to any subsequence on which
\(t_0/k\) converges. If it tends to zero, use seed one and
DYADIC_CORES (1), (2). Otherwise take
\[
   t=\lfloor t_0-\sqrt{n_0}\rfloor,\qquad V=2^{Dt},\qquad
   M=\lfloor W/V^s\rfloor.
\]
Then \(t\asymp k\), \(k-t\sim n_0\) and
\(M=2^{I_p t+o(t)}\ll V\) with exponential separation.
Sample each integer seed through V with probability
\(M/(2V)\) independently. Almost surely the number is
at most M for all sufficiently large k by concentration.
For each fixed j use the grade
\(q=\lceil\log_3(2^j 2^t/V)\rceil=pt+O_j(1)\). Its intensity
in GRID_BRIDGE is
\[
          \frac{M}{2V}\frac{\binom tq}{3^q}
           \asymp_j \frac{M 2^{-I_p t}}{\sqrt t}
           \gg_j 2^{c\sqrt{n_0}} .
\]
Almost surely the coverage hypothesis in §2 holds at every
fixed j by countable intersection. In applying the almost
sure statement at lengths t that may repeat, its exceptional
probabilities for each fixed lower intensity are exponentially
small in \(t\asymp k\), by GRID_BRIDGE §4. This proves (1).

## 4. Two separate cutoffs

Set \(f(t)=\tfrac12\log t+t(1-h(p_t))-\log M\).
Uniformly for \(t=k+o(k)\) its derivative is
\[
     f'(t)=1-h(p_t)+\log_3(p_t/(1-p_t))(1-\gamma p_t)
                     + O(1/t)=c+o(1) .
\]
By hypothesis \(f(k)=\Delta=o(k)\).
First take \(t=k-\lfloor(1-\epsilon)\Delta/c\rfloor\)
with small fixed \(\epsilon>0\). Then
\(f(t)=(\epsilon+o(1))\Delta\).
In (4) at this t use the bias \(p_t\) and
\(s_t=\log_3(p_t/(1-p_t))\). The union bound over seeds
for the case without a visit below H costs
\[
  O\left(2^k M V^{s_t}\chi(s_t)^t/\sqrt t\right)
                         = O\left(2^k 2^{-f(t)}\right) .
\]
This is negligible. As in §3 the low visits cost at most
\((c_I+o(1))2^k/\sqrt{k-t}\).

For the lower bound take
\(t=k-\lceil(1+\epsilon)\Delta/c\rceil\), so
\(f(t)=(-\epsilon+o(1))\Delta\). Sample through V with
probability \(M/(2V)\) as before. For each fixed j take
\(q=\lceil\log_3(2^j 2^t/V)\rceil=p_t t+O_j(1)\).
By Stirling the intensity is of order \(2^{-f(t)}\)
with constants depending on j. Apply GRID_BRIDGE, including
§5 below when needed, then (6). Send \(\epsilon\downarrow0\)
in both bounds. This proves (2). For (3), Taylor expansion
uses \(h'(p)=-\gamma s\).

For the infinite set assertion the count bound of SPARSE_GRID
(4) allows \(M\asymp 2^{I_p k}k^{\rho v+\lambda}\). Fixed
multiplicative constants in M contribute only \(O(1)\) to f.
For the lower bound the individual inclusion probabilities
through V are uniformly at least a constant times \(M/V\).
Apply the argument above by thinning to a common probability.
Intersect the almost sure conclusions for rational \(\epsilon\)
and v in the strict range, then use monotonicity in v and
continuity of the answer there.

## 5. Why the trit estimate also applies to moving biases

Only needed for the general lower bound in (2).
We record explicitly the compactness extension being used from
[PR 231, AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md)
and the accompanying GAPS, CUTS and PRESSURE proofs. It is an
extension of the written argument, not a stated uniform bound
in AC.

In GRID_BRIDGE, let \(q/k\to p\in(1/2,\theta_*)\) with no
rate. Work at bias \(q/k\), exactly the grade fraction.
Use a **fixed** block length as in AC §1, chosen so both
strict inequalities PRESSURE (1) hold on a closed neighborhood
of p. The finite clock alphabet, mask functions and digit lists
do not change. The clock probabilities are positive continuous
functions bounded below there. The mean real drift and grade
are bounded below as well. In this setting the small positive
moment in PRESSURE (3) and the bounds by every fixed inverse
power there can be taken uniformly. Here are the points of
the proof relevant to this assertion.

1. In GAPS the constants are uniform on this neighborhood.
   The reference drift and atom estimates use a bounded
   alphabet, a positive drift bound and two probabilities
   bounded below at distinct grades. The rotation
   used in GAPS §5 has log step \(\log M_0/\log3\) with
   \(M_0\) equal to two to the fixed block length, independent
   of the bias. The charging and entropy estimates use those
   constants and apply to moving reference laws as well.
2. In CUTS §1 measure regularity from the mean grade of
   the current reference law. Its failure estimate is uniform.
   The prediction proof by contradiction is uniform too.
   Pass to a convergent subsequence of reference laws, then
   the normalized log products on regular intervals tend to
   the limiting mean times \(\log3\), strictly below
   \(\log M_0\). The same fixed ratio in the Subspace Theorem
   argument works along this subsequence. The partition and
   coding in CUTS §§2–3 need no change. For the finite-word
   tests of §4 use the current product probability as reference
   and pass to its limit at every fixed tolerance.
3. To prove the strict cost in PRESSURE (4) uniformly,
   take a putative contradicting sequence with the power
   denominator tending to infinity and pass to a convergent
   subsequence of reference laws. Through PRESSURE §§1–3
   keep the current law in every divergence. No cost
   proportional to the horizon times a change of law is
   paid. At the limit on bounded age slices each finite
   partition divergence is continuous in the positive
   reference vector. The earlier uniform tail bounds apply.
   The item limits thus satisfy PRESSURE (6) at the limiting
   reference law. On retained finite components CUTS §4
   gives that very iid law. The infinite components have
   its mean drift and positive frequency of the reserved
   clock by PRESSURE §4. The contradiction of §5 uses only
   that limiting law, which still has the strict margins.
   Finally the large deviation estimate and primitive
   minimum-jump argument in PRESSURE §6 are uniform by
   the same positive drift bound and fixed alphabet.

This supplies (3) of GRID_BRIDGE uniformly, by AC §2 with
a common interpolation exponent. The infinite ternary density
at the moving bias converges in that norm to the density at p,
since the fixed-block truncations depend continuously on the
bias and their tails are uniformly small. In conditioning on
the grade, the event now has probability of order \(k^{-1/2}\)
and the prefix likelihood ratio relative to the current law
is \(1+o(1)\) as before. A bounded remainder or fixed initial
word changes the required grade by \(O(1)\), with the same
argument. The real tail bound remains uniform by strict drift.
Thus GRID_BRIDGE (1) holds in the stated moving-bias setting.
All asserted limits remain subject to the analytic inputs in
the cited work.
