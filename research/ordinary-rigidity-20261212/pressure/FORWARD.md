# The infinite tower with only forward control of the clock

**Proposed written lemma.** Assume the hypotheses of
[INNOVATIONS §2](INNOVATIONS.md) and the recurrence, energy
and entropy hypotheses of [ASSEMBLY](../noether/ASSEMBLY.md).
Specifically, for the history of phases through the input
and the entire count environment, the next carry has strictly
positive integrated entropy. Then this tower cannot exist.
No regularity assumption on the environment beyond the integrated
causal divergence in INNOVATIONS is required.

We supply the changes from [REVEAL](../iris/REVEAL.md)
and ASSEMBLY. Use their notation and base-two logarithms.
The clock correction \(W_i\) exists by INNOVATIONS (7), taking
\(0<2d<\bar a\), and gives \(d\le T_{i:i+1}\le t\) exactly as
in ASSEMBLY. A backward drift estimate is not assumed.

## 1. An environmental event referring only to the end

For a block \([0,N)\) use
\[
    G_N^*=\{W_N=\max_{N\le j\le 2N}(d(j-N)-A_{N:j})\}.              \tag{1}
\]
For almost every path, **all** blocks of length N containing
the origin pass this test for all large N. Indeed their right
end u satisfies \(0\le u\le N\), so for \(j>u+N\) we have
\(j-u\ge j/2\). The forward asymptotic of INNOVATIONS (5) then
gives \(A_{u:j}>d(j-u)\), uniformly in u. The same proof works
if \(0\le u\le C N\) for any fixed C by using \(j/(1+C)\).

Use the active restriction and the good-environment cost
\(D_*(N)\) of REVEAL (3), now with (1). We prove the same
conclusion REVEAL (5), with just the parameter b for the
physical block size. As there, estimates are integrated on
\(G_N^*\), weighted by the total mass \(v=o(N)\) of a
restriction \(\rho\le\nu\) agreeing with \(\nu\) on active
words. The auxiliary observation B has
\(vI(U_N;B\mid\mathcal E)=o(N)\).

## 2. The ordinary announcements

Use REVEAL §3, always with its forward rule. A good physical
block now satisfies (1) at its own length. The location
cost of a pulse at i is
\[
              O(1+\log(2+\ell_i)+Z_i)
\]
by [OCCUPATION §3](../noether/OCCUPATION.md), since the
environment is known to the observer. This cost is integrable
on pulses by INNOVATIONS (6). The trigger comparison, the
bounded list of floors, and the code for the rest of a good
block in REVEAL §3 are unchanged. Each full good block costs
its \(D_*(b)\) at most once in weighted entropy, by the
submeasure argument of REVEAL §5. The number of charged
locations there has weighted expectation at most
\(\lfloor N/b\rfloor v_b\), where \(v_b=o(b)\) is the
active mass. On full bad blocks the mass of all pulses divided
by N tends to zero as b grows, since a pulse in a bad block
sees some block containing it failing (1). The short last
block contributes \(O(b)\). Truncating the displayed integrable
cost as in REVEAL bounds the total weighted overhead by
\(o_b(1)N+o_b(N)\), with N tending to infinity first.

## 3. Paying for a terminal stretch of poor growth

The correction \(W_i\) need not have an integrable logarithm on
pulses. The following argument deals with the terminal list
without such an assumption.

Fix a small \(\kappa>0\), say \(d/4\). For the whole block call
a pulse i exceptional if \(W_i\ge\kappa(N-i)\). On \(G_N^*\)
let m be the largest \(N-i\) of an exceptional pulse, or zero
if none. Then
\[
    \int_{G_N^*} m\,d\rho=O(N),\qquad
    \int\#\{\text{exceptional pulses}\}\,d\rho=o(N).              \tag{2}
\]
The second follows by stationarity and Cesàro averaging, since
\(W_0<\infty\) on the finite pulse set. For the first it
suffices to use \(\nu\). Condition just after the first pulse
in \([0,N)\), at site p, including its count pair and carry.
These disjoint stopping events have total mass \(v_N=o(N)\).
If an exceptional pulse \(i\ge p\) occurs on \(G_N^*\), there
is some \(i<j\le2N\) with
\[
                  d(j-i)-A_{i:j}\ge\kappa(N-i).
\]
Indeed the maximum defining \(W_i\) can be taken through \(2N\)
by (1). Define \(m'\) by the largest \(N-i\) among all
\(p\le i<N\) with such a witness j, **without requiring
a pulse at i**, using zero on the empty set. This variable
uses only the pair at p and later pairs. Under independent
prior pairs after p its tail at h is bounded by \(Ce^{-ch}\),
uniformly in p, N and the known pair. To see this, \(j-i\)
must be at least a fixed positive multiple of \(N-i\) by bounded
increments. For each such length use the iid deviation bound
with the one possible fixed term, then sum the geometric bounds
over lengths and over the one possible i per \(N-i\ge h\).
The entropy inequality for a small positive exponential moment
of \(m'\) bounds its conditional actual mean by a constant
times one plus the conditional mean of \(\sum_{p<j<2N}K_j\).
The events at p are known by the conditioning history, so
integration and summation cost \(O(v_N+N\int K_0\,d\nu)\).
This proves (2).

At depth \(J=\lfloor T_{0:N}\rfloor\) keep using ordinary
announcements while triggered. If a pulse i is next and there
is no trigger, REVEAL (8) gives
\[
                 d(N-i)\le W_i+\ell_i+tb+7.
\]
Send a flag for termination or the next case whenever there
is no trigger at this depth. For a nonexceptional next pulse
one can send \(N-i\) directly at cost
\(O(1+\log(2+\ell_i)+\log(2+b))\), followed by the same good
or bad content rule as before. The extra \(\log(2+b)\)
factor can be avoided for all \(N-i>C_t(1+b)\), taking
the constant large in terms of d and t. The remaining final
\(O_t(1+b)\) sites can be paid for separately at cost
\(O_b(\log(2+N))\) in weighted entropy by the single-site
bound of REVEAL §4. For clarity, the total direct costs on
the earlier nonexceptional, nontriggered pulses are even
\(o_b(N)\) for fixed b: the depth inequality forces
\(\ell_i\gg N-i\), and one uses the integrable log cost
and Cesàro averaging.

For exceptional nontriggered pulses send their positions
as one list at depth J, and pay a bounded symbol cost
individually. The list can be sent as an auxiliary message
at the beginning of this depth: use the set of **all**
exceptional pulse positions, identifying which are next at
nontrigger decisions by the flags. If one of these positions
has already been disclosed, ignore it. Ordinary announcements
at J still use exactly their usual rule. A description of m
costs \(O(1+\log(1+m))\) bits. Given m use an indicator word of
length m with Bernoulli parameter sufficiently small that a zero
costs at most \(\epsilon\) bits. This costs
\(\epsilon m+C_\epsilon\#\{\text{exceptional pulses}\}+O(1)\).
Also \(1+\log(1+m)\le\epsilon m+C_\epsilon\).
By (2) the combined weighted cost is \(o(N)\), sending
\(\epsilon\) to zero last. Each nonterminal flag can be
charged to a pulse, and the last flag costs at most v.
The rules specify the whole word by depth J.

It follows that REVEAL (9) holds with \(\epsilon_b\to0\) in
place of its two-parameter error. The chain rule of REVEAL §6,
including its allowance for extra information disclosed in
the messages, proves convergence of \(D_*(N)/N\) and the
asserted later-information estimate. Below J the ordinary
trigger still has bound (4) of REVEAL and advances the prefix
through at least one new pulse. Thus both estimates of
[LOCAL](../noether/LOCAL.md) hold on (1).

## 4. Contradiction

Use ASSEMBLY §§1–2 unchanged, in particular its subsequence (3)
and estimates (4), with \(N=(k+1)n\). In §3 take
\[
 G_N=\{W_n\le n\}\cap\{G_{kn}^*\text{ for the tail }[n,N)\},
 \qquad m_n=\lceil n(t\gamma+1)\rceil+2 .
\]
Take \(kd>t\gamma+2\). For an origin anywhere in the first
word of length n, both tests hold simultaneously for all
large n by (1) and INNOVATIONS (7), since the middle and
terminal endpoints are **in the future** of the origin.
The proof of (5) in ASSEMBLY thus applies: the entropy lower
bound is anchored inside that first word, and the grid of
step \(2^{-W_n}3^{-\sum_{i<n} r_i}\) is separated at
precision \(m_n\). The proof using the exact initial state
needs no earlier regularity. Since \(m_n\le\lfloor T_{n:N}\rfloor\)
eventually, the two LOCAL estimates proved above contradict
(5) exactly as in ASSEMBLY §4. This proves the lemma.

