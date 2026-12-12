# A rare meeting with a separate multiplier

**Proposed written estimates.** At one fair binary source, a meeting of
two affine arms separated by \(D\gg\sqrt m\) grades has cost
\(\exp(-(1+o(1))D^2/m)\). We need that exponent from both sides,
and an extra cost for an atypical grade on a third arm of a different
base. In the upper bound the meeting arms may be chosen *after* seeing
the bits, from an exponentially large family. We use these facts in
[NONRESONANCE](NONRESONANCE.md).

Use natural logs and the shortcut map \(T(2v)=v,T(2v+1)=3v+2\).
Write \(Q_s\) for the number of odd departures in s steps. Use a Haar
binary source \(w\). An arm \(A3^g w+c\) has positive odd integer base A,
nonnegative integer initial grade g and integer intercept c. Its grade
at s is \(g+Q_s\) of that arm. A resonance is equality of grades.
Joining means equality of both states and grades. Prefix statements can
be evaluated on any sufficiently large ordinary lift of the required
low bits. Unless indicated otherwise let
\[
        m\longrightarrow\infty,\qquad
        D\asymp\sqrt{m\log\log m},\qquad z=D^2/m.
\]

## 1. A stopped bracket estimate

We use [PR212, quantitative pair words, (2)](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/PRECRITICAL_PAIR_WORDS.md)
and the stopped argument of
[PR212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
For two arms denote the raw signs at t by \(\xi_t,\xi'_t\), twice
their parity minus one. If the two fixed bases have ratio outside
\(3^{\mathbb Z}\), set \(\tau=\infty\). For equal bases let \(\tau\)
be the first grade resonance. Uniformly in intercepts and initial
grades of size \(O(m)\), with any fixed \(\epsilon>0,A_0>0\),
\[
 \Pr\left(\max_{0\le r\le 2m\wedge\tau}
            \left|\sum_{0\le t<r}\xi_t\xi'_t\right|>\epsilon m\right)
               =O(m^{-A_0}).                                         \tag{1}
\]
For the first case use the quoted quantitative estimate at all
deterministic prefix lengths \(r\ge\epsilon m\) and sum. We detail
the quantitative stopped version for equal bases.

Given the low t bits, the states are Haar on a line \(Y=3^d X+h\)
with d the signed grade gap. The next two parities are either equal
or opposite, as determined by this line before reading the new bit.
On a mixed step the gap moves by a fair sign. Complete the walk after
the first zero by independent fair signs, with zero physical waits
then. At a nonzero level d the waiting time W through the next mixed
step satisfies, conditionally on the prefix at entry,
\[
      \Pr(W>r)\le \min(1,2^{v(d)-r}),\qquad
      v(d)=v_2(3^d-1).
\]
Indeed equal parity words of length r are equivalent to equal states
modulo \(2^r\), by successively exposing the binary digits. The
valuation is 1 for odd d, \(2+v_2(d)\) for even nonzero d. In the
first \(2m\) moves it is \(O(\log m)\) away from zero.

Fix \(l\ge3\). The directions in one class modulo \(2^l\) correspond
to at most one d-class J modulo \(2^{l-2}\), by the order of three.
Count physical dates in this class before the stop by the sum of
\(1_J(d)W\) over the first \(2m\) moves, including any unfinished
wait. Truncate waits at \(C_{A_0}\log m\) with failure \(O(m^{-A_0})\).
The sum of the truncated terms minus conditional means exceeds
\(\epsilon' m\) with probability \(O_{A_0,\epsilon'}(m^{-A_0})\) by
Azuma, for any fixed \(\epsilon'>0\). Bound those means by
\[
  (2+\min(v(d),K))1_J(d)+C\log m\,1_{\{v(d)\ge K\}},\qquad
           K=\lceil 4\log_2\log m\rceil ,
\]
putting \(v(0)=\infty\) in this majorant only. It is periodic with
period \(q=2^{K-2}\) for large m. Its mean on that cycle is
\(O((l+3)2^{-l})+o(1)\), by summing the frequencies \(2^{2-j}\)
of \(v(d)\ge j\) for \(j\ge3\). On the completed simple walk the sum
differs from \(2m\) times this cycle mean by at most \(\epsilon'm\)
outside \(O(m^{-A_0})\). In fact for a periodic f the equation
\((I-P)U=f-\bar f\), where P averages the two neighbors, admits
\(\|U\|_\infty=O(q^2\|f\|_\infty)\), by summing differences twice,
choosing the first difference of mean zero. Telescoping and Azuma
leave a polylogarithmic endpoint error and a martingale with
polylogarithmically bounded differences. This proves the indicated
occupation bound at all cells at finitely many fixed depths.

For clarity about the last entropy step, take \(r\ge\epsilon m\) and
\(r\le 2m\wedge\tau\). The empirical pair of states modulo \(2^L\)
through r differs, to arbitrary fixed accuracy, from the mixture of
its conditional line laws on those prefixes, outside
\(O_{L,A_0,\epsilon}(m^{-A_0})\) for fixed accuracy. For each cell
split dates modulo L, since L fresh bits determine the cell, and
apply maximal Azuma to the centered indicators. These tests can use
the full physical paths before selecting r. For two lines the
collision probability of independent points is at most
\(2^{-2L}2^{\min(v_2(\alpha-\alpha'),L)}\) with \(\alpha,\alpha'\)
their directions. Summing over agreements of directions to depths
through L, the preceding bounds give a mixture collision probability
\(O_\epsilon((L+1)^2 2^{-2L})\), taking \(\epsilon'\) sufficiently
small after L. The empirical distribution has this bound too by
choosing its fixed approximation tolerance sufficiently small. Its
entropy in nats is therefore at least \(L\log4-O_\epsilon(\log(2+L))\).
The map to pairs of length-L raw words is bijective. Subadditivity,
and the \(O(L/r)\) change of the empirical one-date marginal at
each shift below L, imply one-date entropy at least
\(\log4-O_\epsilon(\log(2+L)/L)-o(1)\). Choose L large, then m large,
so the sign product has empirical mean at most \(\epsilon/2\) in
absolute value. Shorter prefixes are trivial. This proves (1).

## 2. A low-bit event of nearly sharp probability

Fix \(0<\rho<1/10\). A small constant \(\eta>0\) may be chosen
arbitrarily small depending on \(\rho\), and \(\theta>0\) sufficiently
small after \(\eta\). At one odd Haar x require all of the following.

* The arms x and \(3^D x\), with grades 0 and D, join by m.
* For each level \(2\le u\le D\), test the \(3^{u-2}\) arms
  \(3^u x+6b+2,\ 0\le b<3^{u-2}\), at initial grade u. The sum of
  fractions joining x by m is at least \((D-1)/2\).
* On the two extreme arms, \(|Q_j-j/2|\le\eta D\) at every
  \(0\le j\le 2\theta m\).

Then the probability is at least
\[
                          \exp(-(1+\rho)z).                          \tag{2}
\]
All tests are on the m low bits. We take D integral here and below.

Choose \(0<\delta\ll\rho\). Up to grade resonance the extreme gap
moves on a fair simple walk at mixed steps. The fixed odd first
departure on both arms leaves the gap unchanged and the unread tail
Haar. If there is no resonance by \(\lfloor(1-\delta)m\rfloor\),
(1) gives at least \(N=\lfloor(1-2\delta)m/2\rfloor\) mixed steps
except on a set of polynomially small probability. This uses the
identity \(1_{\rm mixed}=(1-\xi\xi')/2\). The completed walk of
N steps from D has probability
\[
      \ge \exp\big(-(1+o(1))D^2/(2N)\big)
\]
of ending at or below zero. Sum the parity-compatible endpoints
between \(-\sqrt N\) and zero by Stirling's formula. Since \(z\to\infty\),
the extra \(O(D/\sqrt N+1)\) in the log cost is negligible. Thus
physical resonance has at least this probability up to the indicated
polynomial error.

Use the delay argument of [MEETING, (2)](../fiber/MEETING.md) with
\(\delta m-O(1)\) dates remaining. Its bound for any one pair is
\(O_\delta(\sqrt{(1+D+\log m)/m}+m^{-2})\). It uses the
arbitrary-displacement scalar counted agreement estimate given there.
Each tested arm must have resonated with an extreme by their first
resonance, by the order of integer walks moving relatively at most
one per date. Thus the extreme pair and the score requirement fail
on this event with only a polynomially small probability, by
averaging the three pair delays per test and using Markov. Finally
the additional prefix condition costs
\(O(\exp(-c\eta^2 z/\theta))\) by the fair maximal binomial estimate.
Choosing \(\delta,\theta\) sufficiently small proves (2).

## 3. A test against a second base

Fix positive odd integers \(A,B\) with \(B/A\notin3^{\mathbb Z}\),
a fixed constant \(C_0>1\) and a small fixed \(0<\lambda_0<1\).
Take the full family
\[
         A3^g w+c,\qquad 0\le g\le C_0 D,\quad |c|\le e^{C_0D},
\]
and one separate arm \(Y=B3^{g_0}w+c_0\), with the same bounds
on \(g_0,c_0\). At \(s=\lfloor\theta m\rfloor\) look at the
family's effective grades in
\([s/2-C_0D,s/2+C_0D]\). Let E be the event that some two in
this window have separation at least \((1-4\eta)D\) there and
join by m. With \(M=\lceil(1+\eta)m\rceil\), for \(\eta\) small
enough depending on \(\rho\) and then \(\theta\) small enough
also depending on \(\lambda_0\),
\[
 \begin{split}
 \Pr(E)&\ll \exp(-(1-\rho)z),\\
 \Pr(E,\ |Q_M(Y)-M/2|\ge\lambda_0 D)
       &\ll \exp(-(1-\rho+c_1\lambda_0^2)z)                         \tag{3}
 \end{split}
\]
for an absolute \(c_1>0\). Constants in the \(\ll\) may depend
on all fixed choices. In particular they need not be uniform in
\(C_0,A,B\).

### Reducing the adaptive choice to a finite grid

The expected number of distinct labels (state and effective grade)
of the family at s is \(O(1+D/\sqrt s)\). To see this, apply
[PR222, mixed affine families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
at the Haar base \(Aw\). At \(s_0=\lceil C_2 D\rceil\), with a
sufficiently large fixed \(C_2\), the expected sum of the distinct
labels' \(1+\sqrt{|R|}\) is \(O(D)\), where R is the deviation from
the affine center. Indeed the starting weight has logarithm \(O(D)\)
and the packing contraction at each step adds \(O(1+C_0D+s_0)\).
Sorting by grade, the total of adjacent scalar absorption numerators
is \(O(D)\) in expectation. Each adjacent nonagreement at s costs
its numerator divided by \(\sqrt{s-s_0}\) in conditional probability.
The distinct-label count is at most one plus the number of these
nonagreements. The same proof works directly with the w-prefix
\(w=r+2^j w'\), using affine center \(A3^k r/2^j\) at grade k.
At fixed grade the residuals have unit spacing, and each updates to
\((3^bR+b)/2\) upon a departure of parity b. This is precisely the
packing argument cited above.

At s retain one representative of each distinct label. Insert
artificial arms in the fresh \(w'\)-variable with slopes \(A3^k\),
initial grades k on an integer grid of spacing \(\lfloor\eta D\rfloor\)
covering the window, and intercepts nearest the corresponding affine
centers. All k are positive for large m. The grid has a bounded number
of members. At all dates from s through M the residuals of all these
arms and distinct original labels are at most \(m^{12}\) except with
probability \(O(m^{-3})\). In fact at each such date the expected
combined packing weight is \(O(m)\) by the same contraction and the
deterministic \(O(m)\) grade range. The inserted residuals begin at
most one, and the update with the original prefix center still holds.
Apply Markov to the square-root weight and sum over dates.

Any given grid arm and retained representative resonating between s
and m join by M except with probability
\(O_\eta(\sqrt{\log m/m})\) on the test of a first tie with both
residuals bounded as above. At that prefix their offset is an
integer of magnitude at most \(2m^{12}\) and the unread tail is
fresh. This is exactly the scalar agreement estimate from MEETING.
Apply it on the stopped prefixes after fixing the representative list
at s. Summation uses the **first moment** of that list size and a
bounded grid, so all failures together cost \(O(m^{-c})\) for
some \(c>0\), including the large-residual event.

On E each grid arm between the two witnessing grades at s resonates
with at least one witness by m. The witnesses themselves have joined
by m, so the two outermost such grid arms have joined by M except
on the failures just counted. They began at s with separation at
least \((1-7\eta)D\). This permits a bounded union over **grid pairs**
even though the witnessing pair was selected adaptively.

### The joint exponential bound

Condition on the s-prefix and fix one grid pair of that separation.
Use the fresh suffix to date M. Write Z for the signed change of their
grade difference in the direction of meeting, stopped at first
resonance. Its increments up to the stop are
\((\xi-\xi')/2\) with the appropriate ordering. Write U for the
centered Y odd count over this suffix, so its increments are half
the Y signs. The scaled slopes attached to the original unread
variable have bases A and B as required for (1). By (1), outside
probability \(O(m^{-3})\), the sum of the conditional variances of
Z is \(\le M/2+\epsilon m\), that of U is \(\le M/4\), and the
sum of their conditional covariances has magnitude \(\le\epsilon m\).
For the cross term apply the different-base case to both pairs up
to the random stop. The products of signs at each date are already
known before the next bit is read.

For any real \(v,w_0\), the next increment of \(vZ+w_0U\) is a
predictable size with a fresh fair sign. Its conditional exponential
moment is at most the exponential of half its conditional variance.
Thus the exponential of the sum minus half the accumulated conditional
variance is a supermartingale. On grid resonance \(Z\ge(1-7\eta)D\).
Take \(v=2(1-7\eta)D/M\), first with \(w_0=0\) and then with
\(w_0=\pm2\lambda_0 D/M\) to test \(\pm U\ge\lambda_0 D/2\).
The negative log bounds, up to the exceptional probabilities, are
\[
 \frac{D^2}{M}\left((1-7\eta)^2-O(\epsilon)\right),\qquad
 \frac{D^2}{M}\left((1-7\eta)^2+\lambda_0^2/2-O(\epsilon)\right).
\]
For the initial Y count through s the chance of an absolute centered
deviation of \(\lambda_0D/2\) is
\(O(\exp(-c\lambda_0^2 z/\theta))\). Taking \(\eta,\epsilon\) small
enough, then \(\theta\) sufficiently small, proves (3), for example
with \(c_1=1/8\). Every polynomial error in m is negligible here.
