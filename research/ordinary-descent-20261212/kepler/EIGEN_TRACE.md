# Tracing the avoidance eigenfunction and protecting the first arrival

**Proposed written results.** Use all notation and inputs of
[INTEGER_EIGEN](INTEGER_EIGEN.md). We give an integer trace of the
initial boundary tests underlying [PHASE](../avoidance/PHASE.md).
This also gives a direct construction relevant to the tie issue
in [Weaver, paper 178, §2](https://rstation.ai/problems/collatz/papers/178).
It permits the alternative path to use arbitrarily many trits.
Neither the trace nor the construction assumes convergence of all
positive trajectories.

## 1. Statements

Let h be a probability Haar trit. For fixed \(\gamma>0\) at
**every positive integer** z we have the full-sequence trace
\[
              \lim_{N\to\infty}
                {\mathbb E}_h\,g_\gamma(z+3^N h)=g_\gamma(z).
                                                                    \tag{1}
\]
In fact for every finite \(\mu_+\)-mass set E of words,
\[
     A(e,z+3^N h)\longrightarrow A(e,z)
         \quad\text{in measure on } E\times\mathbb Z_3              \tag{2}
\]
with the compactified range \([1,\infty]\).
For a fixed threshold \(a_0>0\) there is also convergence of
the indicator that **some** competitor meets the threshold,
whether the chosen test is \(>\) or \(\ge\).

At date t, a competitor is a finite word f, legal at
\(F_{e|t}(z)\), with score \(C_f/C_t\). For the tied score
one, unique factorization forces \(|f|=t,\ Q(f)=Q_t\).
Legality at such a tie is independent of z. When z represents
a positive ordinary source in a prescribed parity class, the
alternative source at a tie is smaller exactly when \(V_f>V_t\).
Indeed its value is the original input plus \(V_t-V_f\).
So the **no smaller arrival** boundary event, with all scores
at most one and no such adverse tie, has the same trace as in
(2). The stronger event
\[
 {\cal T}(e,z)=
  \{\text{at every t the actual word is the unique competitor
                          with score at least one}\}                \tag{3}
\]
has this trace too.

There is a positive finite \(\mu_+\)-mass set E of words,
all with strictly positive forward partial log gains, such that
\[
  \begin{split}
     &{\cal T}(e,1)\quad(e\in E),\\
     &\inf_{e\in E}\Pr_h({\cal T}(e,1+3^N h))\ge 0.9
                        \quad \text{for all sufficiently large }N,\\
     &\int_E\Pr_h({\cal T}(e,1+3^N h))\,d\mu_+(e)
                                  \ \longrightarrow\ \mu_+(E).
  \end{split}                                                       \tag{4}
\]
In particular strict protection has positive mass under independent
positive-conditioned forward letters and Haar trits. The relation
at z equal to 1 here is an affine statement; the letters e are
not the arithmetic parity itinerary of 1. No result on an
individual infinite ordinary survivor is asserted.

## 2. Two preliminary facts

The first is a rapid approximation at an aligned competitor with
large deficit. For \(\mu_+\)-almost every e, for every fixed J
and every starting trit z,
\[
  \sup_t\ \sup_{\substack{v\ {\rm legal\ at}\ F_{e|t}(z)\\Q(v)\le Q_t}}
           (1+Q_t-Q(v))^J\,C_v/C_t <\infty,                       \tag{5}
\]
with a bound independent of z. Indeed the proof of INTEGER_EIGEN
(10) shows this estimate at each **fixed** t outside a set of
\(B_u\)-mass \(O(e^{-cu})\), at threshold \(e^{(1+2\delta)u}\).
Increase J first if needed; any fixed sufficiently large J
works by choosing the envelope exponent k accordingly.
There i is at least the grade deficit, and any initial zeros
of v may be deleted, increasing the gain without changing
legality. The fixed-date supremum is nondecreasing by appending
the next actual bit, which preserves the deficit. Also the
legality test in (5) is independent of z. Passing to the limit
as in INTEGER_EIGEN (8) proves (5) for all integer J at once.

For an aligned integer preimage p at a positive integer z, namely
\[
       |f|=t,\quad F_f(p)=F_{e|t}(z),\quad d=Q_t-Q(f)\ge0 ,
\]
we deduce the simultaneous estimates
\[
               3^{-d}p=z+V_\infty(e)+O_{J,e}((1+d)^{-J}),
                 \qquad V_\infty(e)=\lim_t V_t .                  \tag{6}
\]
Indeed \(3^{-d}p=z+V_t-\beta_f/C_t\). Use (5) with J increased
by two on all reverse prefixes of f. At each fixed count b,
successive gains before the next reverse one decrease
geometrically. Thus their total divided by \(C_t\) is
\(O_{J,e}((1+Q_t-b)^{-J-2})\). Sum over \(b\le Q_t-d\)
to bound the intercept. The tail of \(V_t\) decays faster than
every power in t by INTEGER_EIGEN (9), using every sufficiently
large integer k in that estimate and then exhausting by u.
Here \(t\ge d\).

The second fact is that \(V_\infty\) has **no atoms** on any
finite restriction of \(\mu_+\). Work on \(B_u\), of finite mass,
and group the letters in consecutive pairs. Infinitely many
pairs contain one of each letter almost surely. For instance
the probability under P that any prescribed sequence of n
disjoint pairs is unmixed throughout decreases exponentially
in n. On prefixes ending at a given date the factor from (6)
of INTEGER_EIGEN is at most linear in that date for fixed u.
This excludes every eventually unmixed tail. Also \(C_t\to\infty\)
almost surely by the same envelope as above.

Select in order mixed pairs whose entrance log gain exceeds
\(-u+\log2\), requiring each selected entrance multiplier after
the first to be at least three times the last selected one.
Arbitrarily many such pairs exist almost surely. The selection
depends only on the pair counts. Exchanging the two letters
at any of them preserves the floor, all subsequent pair
entrances and the measure, by the cylinder formula (6) of
INTEGER_EIGEN. More explicitly, partition according to the
locations of the first l selected pairs and fix their pair
counts and those of all intervening pairs. On this partition
each swap preserves the masses on every subsequent cylinder,
hence on all measurable sets. The two orientations of a selected
pair alter \(V_\infty\) by exactly \(1/(3C_i)\), where i is its
entrance date, since the contribution from \(10\) is \(1/(3C_i)\)
and that from \(01\) twice as large. The first l such changes
decrease at least geometrically by a factor of three. All
\(2^l\) combinations give distinct sums. A fixed value therefore
has mass at most \(2^{-l}\mu_+(B_u)\). Let l tend to infinity
and exhaust the space by u.

## 3. Continuations using more trits than the source cylinder

Fix the positive integer z. Up to date t, compare the two
inputs z and \(z'=z+3^N h\) with the **same** letters e.
The tested endpoints differ by \(C_t3^N h\). All inverse
competitors with grade at most \(Q_t+N\) therefore have exactly
the same legality for these two endpoints.

Take a finite restriction E on which \(A(e,z)<\infty\) and
\(K(e)\le K_0\) from INTEGER_EIGEN. We show that for any
\(a_0>0\),
\[
 \int_E\Pr_h\left(\begin{array}{c}
       \exists\,t,v,\quad v\ {\rm legal\ at}\ F_{e|t}(z'),\\
       Q(v)>Q_t+N,\quad C_v/C_t\ge a_0
              \end{array}\right)d\mu_+(e)\ \longrightarrow 0 .     \tag{7}
\]
This is a simultaneous statement over all dates and all
visitor lengths. For sufficiently large N the short-word bound
of INTEGER_EIGEN §4 excludes such words of length at most t,
uniformly in \(z'\). Reverse the first t letters from this
endpoint, calling the corresponding physical-order word f.
Its deficit \(d=Q_t-Q(f)\) satisfies \(d\ge-C(K_0)\),
since \(3^{-d}=C_f/C_t\). Assume \(N+d>0\). Then f is legal
at the original trit as well. Its two preimages are
\[
                  p,\qquad p+3^{N+d}h ,
\]
where p is an ordinary integer. It cannot be negative periodic
by (5) of INTEGER_EIGEN. Continue reversing up to the next
\(N+d\) ones. For the resulting j letters, in physical order,
legality is the same at both points. The new pair of preimages is
\[
                       w,\qquad w+2^j h ,
\]
with an ordinary integer w. In particular
\[
       p=T^j w,\quad d=Q_j(w)-N,\quad
                   \lambda=3^N2^{-j}=3^{-d}3^{Q_j(w)}2^{-j} .    \tag{8}
\]
Here and below apply the parity rule on signed integers too.
The number \(\lambda\) is the total relative gain so far.
The case \(w=0\) is impossible since this last word has a one.

Conditional on e, for each such pair \(w,j\) the remaining
gain is bounded by \(D(w+2^j h)\), at a Haar-uniform trit.
For any \(R>0\) the Haar probability of \(D\ge R\) is at
most \(R^{-2}\), by the first-crossing bound of Weaver 178
(3). Indeed each inverse word at first crossing above a level
\(r\ge1\) has Haar mass \(3^{-Q}\), and its mass times the
squared gain is the probability of that word under independent
bits of bias \(3/4\). Such reverse words are prefix-free.
Use \(r\uparrow R\), with the trivial bound for \(R\le1\).
Thus each eligible pair in (8) costs at most
\((\lambda/a_0)^2\), **regardless of how many times or words**
give the same pair. The remaining trit is exactly the same
function of h in all of them.

There is a summable majorant. Indeed \(3^{-d}|p|\ll_{z,K_0}1\)
by the aligned intercept bound, and the j-letter multiplier is
at most \(C |p|/|w|\) by the ordinary and signed bounds in
INTEGER_EIGEN §5. Thus \(\lambda\ll_{z,K_0}1/|w|\). For each
fixed w the eligible \(\lambda\)'s are drawn from \(3^N2^{-j}\),
so summing the squares in j gives \(O_{z,K_0}(1/w^2)\).
This is uniform in e and N.

Fix w and discard \(\lambda<\delta\), at a cost per w bounded
by \(4\delta^2/(3a_0^2)\). The remaining j belong to a bounded
width interval about \(N\log_2 3\). We show that the
\(\mu_+\)-mass of e in E admitting any one such pair tends
to zero. If w has bounded trajectory, negative periodic
endpoints are excluded and on positive cycles
\(3^{Q_j(w)}2^{-j}\to0\). Since \(d\ge-C(K_0)\), (8) makes
\(\lambda\ge\delta\) impossible eventually. If w escapes in
absolute value, then \(|p|=|T^j w|\to\infty\) and the uniform
bound on \(3^{-d}|p|\) forces \(d\to\infty\). But for fixed
\(N,w,j\), both p and d in (8) are determined. By (6),
\(V_\infty(e)\) must be within a vanishing distance of
the prescribed number \(3^{-d}p-z\). The constants in (6)
can first be bounded outside a set of arbitrarily small
mass in E. The distribution of \(V_\infty\) on E is finite
and atomless, so the masses of intervals of shrinking length
tend uniformly to zero. This proves the assertion for fixed w.
Let \(\delta\) decrease to zero and sum in w by the majorant,
proving (7).

On any finite restriction with A finite at z, exhaust by
\(K_0\) to remove that additional bound. A witness at the
original trit remains legal for all sufficiently large N;
the threshold test can turn from false to true only by (7).
This proves convergence of the stated threshold indicators.
On the locus \(A(e,z)=\infty\), every finite threshold already
has a finite witness at z. The same comparison therefore gives
(2), e.g. by using a finite grid of strict thresholds on the
compactified range. The tie tests are unchanged since equal
scores with the actual word use exactly its grade. This proves
the corresponding indicator assertions, restricting to the
event that no score exceeds one. For (1) integrate the bounded
continuous test \(A^{-\gamma}\) on the finite restrictions
\(B_u\), then use the uniform integrable majorant of
INTEGER_EIGEN §2.

## 4. A protected family at a concrete positive integer

Take the positive mass family \(e=1^m u\) of INTEGER_EIGEN §6,
enlarging the fixed m as needed. We use that section's
\(K_0\) for u, and take a uniform bound on K for the prefixed
family once m is chosen. The bound on the reciprocal gains
of u there ensures \(C_t>1\) at all positive dates of e
for large m. In fact we can use \(C_{u|s}\) uniformly bounded
below by (12) of INTEGER_EIGEN applied to the empty reverse
word. Also, for every date t,
\[
                     1+V_t+1/C_t<3 .                             \tag{9}
\]
At the initial all-one dates the left hand side is 2.
Subsequently use \(V_{1^m}=1-(2/3)^m\) and the uniform
bounds on \(V_{u|s}\) and \(1/C_{u|s}\).

We prove (3) at z equal to 1. At each date t every aligned
ordinary preimage p is positive by INTEGER_EIGEN §6. If f
is the aligned word, applying (17) there gives
\[
             (C_f/C_t)(p+1)\le1+V_t+1/C_t<3 .
\]
The ratio is a power of three. Thus it is either at most
\(1/3\), or is one with \(p=1\). In this last case f coincides
with the actual word by equality of the intercepts at fixed
length and grade. Any competitor of length greater than t
has a positive integer source w and uses ordinary steps from
w to such a p before the aligned word. For score at least one
it needs \(w\le 1+V_t<3\). Both 1 and 2 stay in the standard
cycle, so \(p\le2\) and the multiplier to p is at most two.
This excludes aligned ratio at most \(1/3\). For aligned
ratio one, a nonempty ordinary word arriving at \(p=1\)
has multiplier strictly below one, since the source is at
least one and an arrival of gain one is impossible at
positive length.

It remains to exclude **shorter** competitors with score at
least one. At \(t\le m\) the initial ones have the largest
possible gain even before the trit tests. At date \(m+s\)
write \(r=Q(u|s)\) and \(Z=F_1^m(1)\). A competitor with
at most r ones is excluded by (12) of INTEGER_EIGEN applied
to u, since the actual multiplier has the additional factor
\((3/2)^m\). Otherwise cut from the end after exactly r
ones, again taking the empty cut for \(r=0\). Use (18) of
that note for the terminal piece v of length \(s-i\).
If the competitor is shorter by h, its first piece has
length \(m+i-h\). Write d for the number of zeros in that
piece. Its total score is
\[
                            3^{i-d}(2/3)^h .
\]
Thus \(h\ge1\) forces \(i\ge1\) and \(0\le d<i\), and i
is bounded by (18).

The trit argument of INTEGER_EIGEN §6 applies verbatim to
this cut: the preimage of the terminal piece is
\(W=2^{-i}(Z+c)\), with c a bounded even integer. The first
piece maps a trit integer to W and has boundedly many zeros.
Its length tends to infinity if occurrences persist for
arbitrarily large m, since h is bounded by the score formula.
Pass to a fixed i and c and stabilize the reversed letters of
the first piece along this sequence. The limit
\((c-1)/2^i\) must be a finite image of \(-1\) different
from \(-1\). Equations (16)–(18) of INTEGER_EIGEN again
force \(i=1,\ c=0\). The limiting reversed word must contain
a zero, impossible since \(d<i=1\). This proves (3)
simultaneously at all dates for sufficiently large fixed m.

Finally repeat the risk bound in §3 with threshold one and
this family. All possible w there are positive and
\(\lambda\le(1+V_t)/w<3/w\) by positivity. Hence the total
risk for \(w>200\) is at most
\[
                   \frac43\cdot9\sum_{w>200}w^{-2}
                                              <0.06 .
\]
Each \(w\le200\) has a verified bounded orbit, as in
[RECORD_CONES §1](../riemann/RECORD_CONES.md), so the
contribution of these remaining pairs tends to zero uniformly
in e. Indeed use \(d\ge0\) from the aligned ratio, so at
large j the factor \(\lambda\) in (8) is uniformly small,
and \(j\ge N\) by the required count. Sum by geometric
spacing as before. This proves the uniform part of (4).
The full average limit follows from (7).
On the positive-conditioned forward event all the letters
used here have exactly the law obtained by restricting
\(\mu_+\) to paths with minimum at zero, by its construction.
This completes the direct protection argument.
