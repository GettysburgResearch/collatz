# A biased parity source releases all the way past the common prefix

**PROPOSED written results G10 and G11.** Use the shortcut
\(Tz=(3^e z+e)/2,\ e=z\bmod2\) on \(\mathbb Z_2\).
An input tape consists of its successive **shortcut parities**
\(e_t=T^t x\bmod2\). It determines x by the parity bijection.
We study word frequencies under random input laws. In particular
we do not use a positive-entropy hypothesis for a fixed ordinary
integer.

## Statements

**G10.** Let the input parities be independent of bias
\(0<p<1,\ p\ne1/2\). Let \(y=x+2^a g\) with any fixed
binary unit g, allowing a new g at every a. The first a parities
agree and the next one differs. As \(a,k\to\infty\), **without
any condition on their relative sizes**, the empirical joint
word law during the next k dates converges in probability to
independent Bernoulli tapes of respective biases p and \(1/2\).
The assertion is uniform in g. In particular, for the odd counts
\(Q_n\) in the first n steps,
\[
 \frac{Q_{a+k}(x)-Q_{a+k}(y)}{k}\longrightarrow p-\tfrac12,
 \qquad
 \frac1k\sum_{i<a+k}1_{\{T^ix\not\equiv T^iy\bmod2\}}
      \longrightarrow\tfrac12                                      \tag{1}
\]
in probability and in every finite \(L^r,\ r\ge1\).
The uniformity concerns the error probabilities for separately
specified g. It does not allow selecting g after reading x.
For comparison, at \(p=1/2\) the second conclusion can fail
already at \(k\asymp\sqrt a\) by [RELEASE G4](RELEASE.md).

More generally for G10 we may start immediately at a random
pair \(x,x+d\), with d independent of the input and varying
along the experiment, provided
\[
 \lim_{m\to\infty}\limsup_{\text{experiments}}
        \max_{r\bmod2^m}\Pr(d\equiv r\bmod 2^m)=0.                  \tag{2}
\]
Only the sample length must tend to infinity in this formulation.

**G11.** Let the input tape have a stationary ergodic law with
positive entropy rate. On a two-sided stationary extension write
\(p_t=\Pr(e_t=1\mid e_{<t})\). Assume for some \(\eta>0\)
that either \(p_t\ge1/2+\eta\) almost surely or
\(p_t\le1/2-\eta\) almost surely. This allows arbitrary memory
and even deterministic choices on some pasts.

Observe any finite list of nonconstant integral polynomials
\(P_i(x)\), at the aligned dates
\[
           s_i=v_2(P'_i(x)),\qquad Y_{i,t}=T^{t+s_i}P_i(x).
\]
The shifts are almost surely finite. Include \(P_0(x)=x\).
Group i and j precisely when \(Y_{i,t}=Y_{j,t}\) at some
\(t\ge0\). Almost surely the empirical joint word law converges
to the following law with this actual partition.

* The input class has the given input tape law.
* Each other class receives a fair iid tape, independently of
  all the other classes and the input. Within each class the
  tape is copied.

One can allow \(\eta=0\) if each affine observation other than
the designated input has linear coefficient u with
\(u/2^{v_2(u)}\notin 3^{\mathbb Z}\).
This restriction is unnecessary when \(p_t=1/2\) almost surely,
already covered by prior results. Thus G11 includes iid shortcut
inputs of every bias, even above \(\log_3 2\). The one-sided
conditional hypothesis is relevant. The supercritical block
example in TWINS §6 below has conditional probabilities on both
sides of \(1/2\) and a nonfair affine observation outside the
input class.

## Dependencies

* For G10 we use the proposed one-output stationary theorem
  [PR 233, SLOPES §1](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SLOPES.md).
  The needed version has no auxiliary tape.
* G11 uses the proposed results of PR 234 at
  4512e5be3999a7631a8a711fe85f50c1f38f7a34, with their
  dependencies. [TWINS §§1–5](https://github.com/GettysburgResearch/collatz/blob/4512e5be3999a7631a8a711fe85f50c1f38f7a34/research/integer-fibres-20261212/directions/TWINS.md)
  gives the empirical stationary extension and classification
  by upper information dimension.
  [CURVATURE](https://github.com/GettysburgResearch/collatz/blob/4512e5be3999a7631a8a711fe85f50c1f38f7a34/research/integer-fibres-20261212/directions/CURVATURE.md)
  treats nonlinear marginals and pairs with nonproportional
  derivatives. [CLOCK_MATCH](https://github.com/GettysburgResearch/collatz/blob/4512e5be3999a7631a8a711fe85f50c1f38f7a34/research/integer-fibres-20261212/directions/CLOCK_MATCH.md)
  excludes any weight on copies of nonmeeting proportional
  observations with subcritical marginal components. The new step
  needed for G11 is to control the affine observations of the
  shortcut input itself.
* For a fixed rational binary unit \(\lambda\) we use the
  classical p-adic logarithm bound of K. Yu for a nonzero linear
  form in fixed algebraic numbers, in the following form only,
  \[
          v_2(\lambda3^d-1)\ll_\lambda\log(2+|d|)
                   \quad(\lambda3^d\ne1,\ d\in\mathbb Z).          \tag{3}
  \]
  This is the fixed rational two-factor case of Yu's
  *p-adic logarithmic forms and group varieties*. For
  \(\lambda=\pm3^h\) the bound is elementary by lifting powers
  of three. In particular **G10 does not need Yu's theorem**.
  More generally the proof below only uses (3) as a hypothesis
  on the initial slope.

The use of holds between disagreements is related to
[PAIR_KERNEL §1](../slopes/PAIR_KERNEL.md) for Haar inputs.
We need a different control because a biased source need not
have a contracting real affine intercept.

## 1. Returns of the affine slope

Put \(U_t=T^t x\), and for a single observation write
\[
 Y_t=A_t U_t+B_t,\qquad f_t=Y_t\bmod2,\qquad
 A_t=\lambda3^{\sum_{i<t}(f_i-e_i)} .
\]
Here \(\lambda\) is a fixed binary unit satisfying (3) and
\(B_0\in\mathbb Z_2\) is fixed or sampled independently of the
entire input. The update
\(2 B_{t+1}=3^{f_t}B_t+f_t-A_{t+1}e_t\)
preserves binary integrality. The event \(J_t=\{e_t\ne f_t\}\)
is known before observing \(e_t\), since it says exactly
that \(B_t\) is odd.

Choose \(\varepsilon=1\) for upward input bias, \(-1\) for
downward, and put \(K_t=\varepsilon\sum_{i<t}(e_i-f_i)\).
At dates \(J_t\), the step in K is \(+1\) with conditional
probability at least \(1/2\), and otherwise \(-1\). On all
other dates it is zero. Define
\[
 v(d)=v_2(\lambda 3^{-\varepsilon d}-1),\qquad v_2(0)=+\infty.
\]
At each \(r\ge3\) all d with \(v(d)\ge r\) occupy one
residue class modulo \(2^{r-2}\), if any. Indeed division
of the two congruences gives this by the order of three.

We need the following bound even for a walk whose conditional
probabilities can depend on the entire past. Write \(J_t\) also
for its indicator. For any integer \(m\ge3\), except on an
event of probability \(O_\lambda(e^{-c n^{1/3}})\),
\[
 \sum_{\substack{t<n\\m\le v(K_t)<\infty}} J_t(1+v(K_t))
   \ \ll_\lambda\ n(m+1)2^{-m/2}+ n^{2/3}\log(2+n).                \tag{4}
\]
These estimates hold simultaneously in m, uniformly in the
initial intercept.

Here is an elementary occupation inequality. For an integer
modulus \(M\ge2\), let \(L=\lfloor\sqrt M\rfloor\) and prescribe
the forward difference of a periodic potential G on
\(\mathbb Z/M\mathbb Z\) by
\[
 G(j+1)-G(j)=g_j=-2(1-j/L)_++(L+1)/M,\qquad 0\le j<M .
\]
These differences sum to zero, \(|g_j|\le2\), and the oscillation
of G is \(O(\sqrt M)\). For a deterministic forward step the
increment is at most \(C/\sqrt M-1_{\{j=0\}}\). For a fair step
the expected increment \((g_j-g_{j-1})/2\) obeys the same
inequality. By interpolation this works for every forward
probability in \([1/2,1]\). Apply it with \(j=K_t-a\bmod M\)
at the predictable jump dates. Telescoping and Azuma give
\[
 \sum_{t<n}J_t1_{\{K_t\equiv a\bmod M\}}
   \ll n/\sqrt M+\sqrt M+n^{2/3}
\]
except with probability \(O(e^{-c n^{1/3}})\). By (3) the
finite valuations needed are \(O_\lambda(\log(2+n))\).
Use the inequality for the single residue class at each
precision, reducing the modulus when larger than n to the
largest power of two at most n. The \(m\)-th class costs
\(m+1\) copies, and each higher precision one copy.
This proves (4) by a union bound and geometric summation.
Infinite valuations can be included in the upper estimates
for the residue classes.

## 2. Removing long waits at finite precision

A visit to a level begins at time zero or immediately after
a jump. Include the final jump date in the visit if it occurs.
At any visit start s with \(v=v(K_s)<\infty\), consider
\(-B_s/(A_s-1)\). If binary integral, predict the future
input letters by the T-parities of this point until the
visit ends. Otherwise predict zero. This prediction is
causal. If there are l initial agreements at the visit,
\((A_s-1)U_s+B_s\equiv0\bmod 2^l\) by the parity bijection.
For \(l>v\) the first \(l-v\) predictions must therefore
be correct. A visit, even if cut off, costs at most \(v+1\)
mistakes.

Set \(H_t=1_{\{m\le v(K_t)<\infty\}}\).
The prediction on these dates makes at most the number of
mistakes bounded in (4), plus \(O_\lambda(\log(2+n))\) for
one unfinished visit. Write \(r_t=\min(p_t,1-p_t)\) for the
conditional error probability of the best prediction.
A bounded martingale difference estimate shows
\[
 \frac1n\sum_{t<n}H_t r_t
   \ \ll_\lambda\ (m+1)2^{-m/2}+o(1)                               \tag{5}
\]
almost surely for each fixed m. In the iid case this holds
in expectation as well, with error \(O_\lambda(n^{-1/3}
\log(2+n))\), uniformly even in a sequence of experiments
with varying intercept law. Then \(r_t\) is a fixed positive
constant.

For general stationary ergodic input of positive entropy,
\(\bar r=\mathbb E r_0>0\). The indicator \(H_t\) changes
at most twice the number of visits it marks, hence at most
\(O_\lambda(n(m+1)2^{-m/2})+o(n)\) times by (4).
For each fixed positive integer d, replacing \(r_t\) in (5)
by the average over the next d dates changes the left side
by at most d times the number of changes divided by n, plus
\(O(d/n)\), by shifting indices. Replacing that average by
\(\bar r\) then costs in limsup at most
\(\mathbb E|d^{-1}\sum_{i<d}r_i-\bar r|\) by ergodicity.
First take \(n\to\infty\), then \(m\to\infty\), then
\(d\to\infty\). This gives
\[
       \lim_{m\to\infty}\limsup_{n\to\infty}
             \frac1n\sum_{t<n}1_{\{m\le v(K_t)<\infty\}}=0          \tag{6}
\]
almost surely. In the iid case the expectation version holds
uniformly in the intercept law.


## 3. Exact slope equality

Suppose now the bias has the strict margin \(\eta>0\).
With \(M_t=\sum_{i<t}J_i\), for suitable \(c,\xi>0\)
depending on the margin,
\[
                    \exp(-\xi K_t+c M_t)
\]
is a nonnegative supermartingale. This follows from the lower
bound \(1/2+\eta\) for the forward probability at a jump.
Consequently, for each fixed integer h,
\[
       \Pr\{\exists t:M_t\ge l,\ K_t=h\}
                           \le e^{\xi h-cl}.                       \tag{7}
\]
On a trajectory with no actual meeting, there must be
infinitely many jumps, since agreement forever from any
date means equality by the parity bijection. Thus a level
where the slope is exactly one, if it exists, is visited
only finitely often almost surely on nonmeeting.
Together with (6), this shows that every subsequential
empirical limit of the affine records on such a trajectory
gives mass zero to \(A=1\). The same conclusion holds with
no strict margin when \(\lambda\notin3^\mathbb Z\), since
there is then no exact level.

In G10 the intercept varies, so we also need uniformity in
time. Take \(\lambda=1,\ B_0=d\) as in (2).
For each fixed l the time of the l-th jump is tight as the
experiment index grows, counting a missing jump as infinite.
Indeed at each fixed date s the probability of R agreements
in a row there tends to zero as R tends to infinity after
taking limsup over experiments. To see this, fix a pair of
s-prefixes w and b, with w the input. Let \(q_w,q_b\) be
their grades and \(C_w,C_b\) their *integer* intercept numerators
in \(2^s F_w z=3^{q_w}z+C_w\). Agreement requires
\[
 (3^{q_b}-3^{q_w})x+3^{q_b}d+C_b-C_w
                                  \equiv0\pmod {2^{s+R}}.
\]
For any x this specifies a single residue of the independent d,
and there are at most \(4^s\) prefix pairs. Thus (2) suffices.
Induct on l by first cutting off the time of the preceding
jump at a fixed large date, and taking a finite union over
possible next visit starts before letting R tend to infinity.
By (7) with \(h=0\), after l jumps the probability of any
exact slope equality is \(O(e^{-cl})\). Hence if \(n\to\infty\)
is the sample length, the expected proportion of dates having
\(A_t=1\) tends to zero. This argument allows even intercept
laws with small atoms in each finite experiment.

## 4. Proof of G10

Take the empirical distribution through n dates of the future
paths with coordinates \(U_t,Y_t,A_t,B_t\). This is a random
probability measure on a compact metrizable space. Along any
subsequence take a further weak limit in distribution. It
is supported on stationary laws of the same affine equations
by telescoping and continuity. By (6) in expectation and §3,
almost surely the resulting law gives zero mass to \(A_0=1\).
Indeed each congruence \(A_0\equiv1\bmod2^m\) is clopen.

In each such law \(U_0\) has the required iid input parity law
independent of \(A_0,B_0\). To verify this, test a fixed number
of initial input letters against a cylinder in the current
coefficients. In the original sample the coefficients are
known before these fresh input bits. Split the centered
average into residue classes modulo the tested word length.
Each class is a bounded martingale difference sum with
normalized second moment \(O(1/n)\) for the fixed test.
This proves the assertion by countably many tests. Now apply
PR 233 SLOPES §1 with one output. The parity projection is
the deterministic product law in every limit. This proves
convergence in probability under (2).

For the forced common prefix apply its actual affine map
to obtain \(T^a y=T^a x+3^{Q_a(x)}g\). The new input \(T^a x\)
is fresh and independent of \(Q_a(x)\). At each fixed
\(m\ge3\) the binomial exponent becomes uniform modulo
\(2^{m-2}\) by the elementary finite Fourier formula, since
\(0<p<1\). The order of three modulo \(2^m\) is \(2^{m-2}\).
Thus the limsup in (2) is \(2^{2-m}\), independent of the
choice of the odd multiplier. Applying the result to every
sequence of multipliers proves the claimed uniformity.
The normalized statistics in (1) are bounded, giving also
the stated moment convergence.

## 5. Proof of G11

If the mean input bit is \(1/2\), the one-sided condition
forces \(p_t=1/2\) almost surely. Then x is Haar, so its
ordinary binary digits are iid fair. Apply the ordinary-digit
theorem of PR 234 CLOCK_MATCH including \(P_0\) among the
outputs and discard the ordinary digit coordinate. Henceforth
the mean input bit differs from \(1/2\).

For an affine observation \(P_i(x)=u x+b\), the first
\(s_i=v_2(u)\) letters are fixed since the initial residue
modulo \(2^{s_i}\) is fixed. At the aligned time its slope
is \(\lambda=3^q u2^{-s_i}\), with q the grade of those
initial letters. Its intercept is a fixed integer. Thus
§§1–3 apply to each such observation. On a typical input
remove observations that actually meet the aligned input,
since their tapes agree with it from then on. For nonlinear
observations an input meeting is almost surely impossible
by the fair marginal result of CURVATURE. For each retained
affine observation every limiting record law gives zero
mass to slope one.

Use TWINS §5 to take a subsequential empirical limit with
the affine records (for nonlinear observations these are
the asymptotic Taylor records). Almost every ergodic component
satisfies the hypotheses of TWINS §1. In particular, with
\(\mathcal F_t\) generated by the coefficients and the
entire joint letter past, the conditional probability of
an input one given \(\mathcal F_t\) agrees with that given
the input past. The input law in each component is unchanged
by its ergodicity. Nonlinear output marginals in the limit
are iid fair by CURVATURE and remain so in almost every
component by ergodicity of that marginal. They therefore
have different mean from the input, so their upper slope
information dimension is one by TWINS §2.

For a retained affine observation fix such a component.
If \(f_t\) has different mean from \(e_t\), again TWINS §2
applies. Otherwise
\[
       0=\mathbb E(e_t-f_t)=\mathbb E[J_t(2p_t-1)]
\]
forces \(p_t=1/2\) on the mixed dates by the one-sided
hypothesis. Mixed dates must have positive probability.
Indeed if there were none, the entire future states would
agree, forcing equal slopes by the conditional nonatomicity
in TWINS §1. This would contradict the absence of mass at
slope one.

Let \(\zeta\) be the nonnormalized law of \(A_t\) restricted
to mixed dates on this component. Stationarity of the full
slope law, canceling the unchanged slopes on nonmixed dates,
gives
\[
           \zeta=\tfrac12(3\cdot)_*\zeta+
                 \tfrac12(3^{-1}\cdot)_*\zeta .
\]
On the units modulo \(2^m,\ m\ge3\), its mass is constant
on each orbit of multiplication by three, by the maximum
principle on a finite cycle. Each orbit has size \(2^{m-2}\).
By concavity the entropy of the full slope law at that
precision is at least \(\zeta(\mathbb Z_2^\times)(m-2)\).
Thus here too the upper information dimension is positive.

The stationary classification in TWINS now leaves only
copies of independent fair tapes outside the input class,
independent of that class. The partition could so far vary
with the ergodic component. For each pair of retained outputs
with nonproportional derivatives, CURVATURE gives independent
fair marginals jointly, so equality of the entire two future
tapes has probability zero. For proportional derivatives
with no actual meeting, both marginals have fair components,
whose mean \(1/2\) is strictly below \(\log_3 2\).
The shortcut version of CLOCK_MATCH thus gives the same
zero probability of equality. Pairs with an actual aligned
meeting agree permanently thereafter. Since there are only
finitely many pairs, the partition is the claimed one in
almost every component of every limit. This proves G11.

The step in §3 involving (7) does not apply when the
conditional bias can vanish and the initial slope is a
power of three. In the supercritical case this leaves open
whether visits to a transiently equal slope can support an
empirical copy without a meeting. The argument gives no
ordinary escape or cycle exclusion.
