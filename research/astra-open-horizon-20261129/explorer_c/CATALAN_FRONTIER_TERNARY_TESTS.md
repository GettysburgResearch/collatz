# Finite ternary tests on both ends of an escaping component

Suppose an ordinary positive Collatz component escapes. Its high last-exit
vertices satisfy a family of exponentially rare ternary tests on a positive
fraction of levels. At the opposite end, the actual inverse rays of its
positive vertices eventually avoid the same tests, even when the trit
precision grows logarithmically with the index. The ordinary negative-level
word law is the fair Catalan law on long intervals of levels. The comparison
does not give equality of the laws at the two ends.

## Definitions and imported boundary

Use the shortcut map \(T(n)=n/2\) or \((3n+1)/2\) and its positive odd
acceleration \(U\). Use PR 222's exact homogeneous height \(\xi\) and integer
imbalance \(I\). Under a shortcut step, \(I\) changes by \(+1\) at an odd
departure and \(-1\) at an even departure. A member of \(M_i\) is an odd
vertex of imbalance \(i\) all of whose later imbalances exceed \(i\).
From \(r_0\in M_{i_0}\), let \(r_j\) be the successive last exits at
\(i_0+j\) on its actual forward orbit. One step \(r_j\to r_{j+1}\)
has parity word \(1w_j\) where \(w_j\) is Dyck of length \(2h_j\).
Its homogeneous slope is \(A_{h_j}=(3/2)(3/4)^{h_j}\).
Since \(\xi(r_j)\to\infty\), for all sufficiently large \(N\)
\[
 \sum_{0\le j<N}h_j\le\gamma N,\qquad
 \gamma=\log(3/2)/\log(4/3)=1.40942083965\ldots.                    \tag{1}
\]
In reverse raw order the pieces are first descents by one level. The fair
probability of a particular piece is \(2^{-1-2h}\), with \(C_h\) possible
pieces of size \(h\), where \(C_h\) is the Catalan number. The clipped fair
mean at four is \(187/128>\gamma\). All these facts, the natural laws
\(\nu_i(x)=d(x)/d_C\) on \(M_i\), their conservation under last exit,
and \(\nu_{i_0+j}(r_j)\to1\) are prior. [PR 222, CATALAN_LAST_EXITS,
full pin df768cc753e902553a54333e65e9188cb275a91a](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/wild/CATALAN_LAST_EXITS.md)

## The positive-level cylinders

For \(m\ge1\), \(a>0\), let \(A_m(a)\subset\mathbb Z_3\) be the union
of images of \(\mathbb Z_3\) under all forward affine words made of
\(m\) such pieces with total size \(H\le am\). Every image is one
cylinder of depth \(m+H\), since its linear factor is
\(3^{m+H}/2^{m+2H}\). This definition imposes no positivity on the formal
inputs, so it can only enlarge the actual endpoint set. In particular
membership is a finite test at depth \(m+\lfloor am\rfloor\).

With \(m_3\) normalized ternary Haar measure, and \(0<s<3/4\),
\[
 m_3(A_m(a))\le \big[G(s)s^{-a}\big]^m,\qquad
 G(s)=\frac13\sum_{h\ge0}C_h(s/3)^h
     =\frac{1-\sqrt{1-4s/3}}{2s}.                                   \tag{2}
\]
Sum the measures of the individual image cylinders, multiply each summand
by \(s^{H-am}\ge1\), then remove the cutoff. No separation is required.
Equivalently there are at most \(\binom{m+2H}{H}\) concatenations of total
size \(H\): their raw bits have length \(m+2H\) and \(H\) zeroes, and the
first-descents in reverse order recover the break points. Define
\[
 D(u)=\frac{(1+2u)\log(1+2u)-u\log u-(1+u)\log(1+u)}
                  {(1+u)\log3},\quad D(0)=0 .
\]
For \(p=(1+u)/(1+2u)\), this equals
\([-p\log p-(1-p)\log(1-p)]/(p\log3)\), strictly increasing in \(u\).
Let \(a_*=1.79169063935\ldots\) be its unique root \(D(a_*)=1\).
For each \(a<a_*\) counting the cylinders by \(H\), with
\(\binom{n}{k}\le\exp(nH_{\rm bin}(k/n))\), proves
\(m_3(A_m(a))\le C_a e^{-c_a m}\). The same count gives
\[
 \dim_H \limsup_{m\to\infty} A_m(a)\ \le\ D(a)\quad(a<a_*).          \tag{3}
\]
Indeed, for \(s'>D(a)\), the sum over \(m\) and \(H\le am\) of
\(\binom{m+2H}{H}3^{-s'(m+H)}\) converges.

The entropy threshold is classical for tilted Syracuse gap laws. Here
\(p(a_*)=0.6090897679\ldots\) is the same critical parameter, and
\(D(\gamma)=H_2(\log_3 2)=0.9499555271\ldots\) is the earlier critical
inverse-speed dimension. Weaver 184 proves exact-dimensional pre-descent
laws on the latter locus. The stationary entropy theorem in the older
repository treats arbitrary ergodic gap processes as well. Our use here
is a uniform union of permitted last-exit certificates for a deterministic
ordinary spine and comparison with the actual opposite-end law, without
a positive-end ergodicity assumption. [Weaver 135, §1 and cited Leen
result](https://rstation.ai/problems/collatz/papers/135/v1) ·
[Weaver 184, Theorems 1–4](https://rstation.ai/problems/collatz/papers/184/v1) ·
[INVERSE_PROCESS_ENTROPY, e1ae70edda09c8dd08b91fe52c218f3461f0b010](https://github.com/GettysburgResearch/collatz/blob/e1ae70edda09c8dd08b91fe52c218f3461f0b010/research/profinite-orbit-averages/INVERSE_PROCESS_ENTROPY.md)

For any integer sequence \(1\le m=m_N=o(N)\), including a fixed \(m\),
\[
 \liminf_{N\to\infty}\frac1N
   \#\{m\le j\le N:r_j\in A_m(a)\}\ \ge\ 1-\gamma/a .               \tag{4}
\]
In fact the sum of the sliding \(m\)-block costs ending at these vertices
is at most \(m\sum_{i<N}h_i\). Every block of cost greater than \(am\)
consumes more than \(am\), and all remaining endpoints pass the test.
Concentration of \(\nu_{i_0+j}\) on \(r_j\) gives the same averaged lower
bound for those natural frontier laws, also with a moving \(m_N\):
the discrepancy of the two probabilities at level \(j\) for any test is
at most \(1-\nu_{i_0+j}(r_j)\).

Every subsequential positive empirical trit probability \(\mu^+\) has
\(\mu^+(A_m(a))\ge1-\gamma/a\) for each fixed \(m\), since the sets
are clopen. Take a sequence \(a\uparrow a_*\) through \(\gamma<a<a_*\).
The union of their limsup sets is a single universal Haar-null Borel
set carrying mass at least
\[
                        1-\gamma/a_*=0.21335703346\ldots              \tag{5}
\]
under every such \(\mu^+\). For each \(a\), continuity from above on
\(\bigcup_{m\ge M} A_m(a)\) proves the mass assertion for its limsup.
The dimension estimate (3) holds for each individual \(a<a_*\).

An exact rational example uses \(a=7/4\), \(s=77/108\), \(G(s)=6/11\).
Here \(6^4 108^7<11^4 77^7\), and \(\gamma<141/100\) because
\(3^{241}<2^{382}\). Thus the guaranteed mass exceeds \(34/175\) on
a limsup set of dimension at most \(D(7/4)=0.9953443268\ldots\).
The rational choices avoid a numerical root in this instance.

## A sitewise growing test on true incoming rays

From a fixed nonperiodic odd ternary unit \(y\) take the natural inverse
law \(Q_y\), or the canonical inverse law. Write \(X_j\) for its \(j\)-th
odd site outwards. At a periodic positive unit use the canonical law,
which leaves its cycle after a finite prefix almost surely. Fix
\(0<a<a_*\). There are constants \(K_a,\epsilon_a>0\) such that almost
surely, for all sufficiently large \(j\),
\[
 X_j\notin A_m(a)
 \quad\hbox{for all integers }\ K_a\log(j+2)\le m\le\epsilon_a j.    \tag{6}
\]
This excludes every competing short Catalan description of the trit
endpoint. Knowledge of the selected incoming gap sequence's own typical
clock would only test that one description.

For independent positive geometric gaps of probabilities \(2^{-e}\),
the first \(d\) gaps of a ternary affine code determine its residue
modulo \(3^d\). Its law is the projection of \(\rho\,dm_3\), the
stationary Syracuse law. The known \(\rho\in L^p(m_3)\) for
\(1<p<2\), together with (2) or its binomial version and Hölder, bounds
the probability of \(A_m(a)\) by \(C'_a e^{-c'_a m}\) for
\(d=m+\lfloor am\rfloor\). This calculation takes place under the iid
tape, before transporting the bounded bad-event test. [Weaver 9,
Theorem 8 in §7, crediting El Jaouhari for the sharp integrability threshold; see also the stronger tail estimates in Theorem 16](https://rstation.ai/problems/collatz/papers/9)

Take \(L=\log H\), \(\kappa=1.001\) and last exits \(t(H)\) as in
PR 222's proof. Use the combined block
\((t(H),t(H^{\kappa^2})]\), covering two successive shells. The
same first-passage telescope applies to arbitrary bounded tests of
this combined block, with cost \(O_A(L^{-A})/d(y)\) after conditioning
on the hit. Its moderate source can still be taken at
\(X=(H^{\kappa^2})^{1.01}\); explicitly
\(1.01\kappa^2-1<\log(4/3)/10\), so its \(\lfloor L/10\rfloor\)
forward iid gap tape crosses both thresholds apart from an exponentially
small error. Reverse the *order of gaps* to test the outward block.
The original finite iid tape reversed in full order still has the iid
product law, and every selected reversed segment is one of its subblocks.
For each start in that tape allow all \(m\ge K\log L\) for which its
next \(d\) gaps fit. The union bound is
\[
 O(L)\sum_{m\ge K\log L}C'_a e^{-c'_a m}=O_A(L^{-A})
\]
for \(K=K(a,A)\). Each finite trit test is a function of those gaps and
no unobserved terminal symbol: at the true site the rest of the ternary
code contributes a multiple of \(3^d\). The proof of the shell telescope
divides by the actual \(d(y)>0\) only after the smooth-source bound.
[PR 222, ORDINARY_INVERSE_SHELLS, exact telescope](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md) ·
[PR 222, ORDINARY_STATIONARY_RAYS, the prior selected-word and stationary marginal laws](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_STATIONARY_RAYS.md)

Use \(L_n=\kappa^n\). The fixed-root errors sum. Almost surely the second
shell in each sufficiently late pair contains at least \(cL_n\) complete
odd gaps, and the site indices in the first shell are comparable to
\(L_n\), by the prior shell length law. Thus when \(j\) is in the first
shell, the next \(m+\lfloor am\rfloor\) gaps fit inside the pair
through \(m\le\epsilon_a j\) with sufficiently small \(\epsilon_a\).
The logarithmic lower cutoff absorbs all fixed comparability factors.
This proves (6). The bounded equivalence of natural and canonical laws
and the periodic canonical exit give the other stated cases.

## Negative staircase law and the same moving test

In reverse raw order an odd gap \(e\) is \(e-1\) even inverse steps
followed by one odd inverse step. Reverse even steps increase the imbalance
by one, reverse odd steps decrease it by one. Put \(S_j=\sum_{l\le j}e_l\).
Starting with any fixed nonperiodic unit, let \(J_b\) be the odd index
at the first descending passage by \(b\) integer levels (\(J_0=0\)).
This passage is attained at a reverse odd step, hence at raw clock
\(\tau_b=S_{J_b}=2J_b-b\), where \(2J_b-S_{J_b}=b\).
PR 222's invariance principle and Brownian first-passage continuity give
for positive \(s_1,\dots,s_d\)
\[
  \big(\tau_{\lfloor s_i M\rfloor}/M^2\big)_{i=1}^d
      \ \Longrightarrow\ \big(\mathcal T_{s_i}\big)_{i=1}^d,\qquad
  \mathcal T_s=\inf\{t:B_t=-s\}.                                    \tag{7}
\]
Indeed \((S_{\lfloor M^2t\rfloor}-2\lfloor M^2t\rfloor)/
(\sqrt2 M)\) converges to standard Brownian motion. It crosses every
fixed negative level immediately after its first hit almost surely.
Localize to a finite time interval and then let its length grow.
The odd-time limits hit levels \(-s_i/\sqrt2\), and multiplication
of time by two gives (7) by Brownian scaling. No quantitative
invariance-principle error is required here. [PR 222,
INVERSE_CLOCK_INVARIANCE_PRINCIPLE, fixed and moving root laws](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/INVERSE_CLOCK_INVARIANCE_PRINCIPLE.md)

In particular \(\Pr(J_M\le M^3)\to1\). Since \(J_b\ge b\), (6) with
a sufficiently large \(C_a\) gives
\[
 \Pr\left(\exists \sqrt M\le b\le M:
               X_{J_b}\in A_{\lceil C_a\log M\rceil}(a)\right)\to0.   \tag{8}
\]
One can use any deterministic lower level tending to infinity faster than
\(\log M\) here. With the countable mixture over initial roots of
\(\nu_{i_0}\) on an escaping component, (8) still holds by bounded
convergence; here all first hits give actual \(M_{i_0-b}\) sites.
For \(\gamma<a<a_*\), (4) at \(m_N=\lceil C_a\log N\rceil\) gives a
positive lower frequency at the other end with the same finite tests.

For completeness the negative levels admit their complete finite-block
word law on mesoscopic windows, beyond (8). Fix a bounded test \(F\)
of \(d\) successive descending pieces in outward order, and let \(p_F\)
be its mean for \(d\) independent fair pieces. For a fixed root let
\(W_l\) be the actual \(l\)-th descending piece in that order. Then
\[
 \max_{\substack{0\le b<c\le M\\c-b\ge(\log(M+2))^6}}
 \left|\frac1{c-b}\sum_{l=b+1}^c F(W_l,\ldots,W_{l+d-1})-p_F\right|
 \ \xrightarrow{\ \Pr\ }\ 0.                                      \tag{9}
\]
Here the tests include a first-hit piece of unbounded length, but only
bounded values of \(F\) are used.

To see the concentration on a shell, encode its iid comparison gap tape
in raw reverse order. The first \(J\) iid geometric gaps in the reversed
array give the initial fair raw tape stopped at its \(J\)-th odd symbol.
Its length is \(O(L)\) except with exponentially small probability.
At each possible raw starting position, successive *complete* descending
pieces are independent with the fair first-passage law on an infinite
iid tape, by the strong Markov property. Any finite run fully contained
in the comparison array is included in this infinite-tape test. For
overlapping \(d\)-piece tests split indices modulo \(d\) and use bounded
independent concentration in each subsequence. Take a union over the
\(O(L)\) starts and possible run lengths at most \(O(L)\).
For every complete run of at least \((\log L)^3\) pieces the empirical
error is at most \(O_F((\log L)^{-1/2})\), except with
\(O_{F,A}(L^{-A})\) probability for every fixed \(A\). As above,
selected shell crossings do not require iid conditional on their times:
all of the subblocks were tested. The ordinary bounded-test telescope
and Borel–Cantelli give this property eventually on all shells.

An interval of consecutive global descending pieces cut by a shell
boundary loses at most one crossing piece and \(O(d)\) tests per boundary.
Its remaining pieces in each shell form one consecutive descending run
from their local start. Up to raw time \(J\) there are \(O_\omega(\log(J+2))\)
shells, by the shell length law. Short runs and boundary tests therefore
cost \(O_{F,\omega}((\log(J+2))^4)\) in total. Runs in sufficiently late
shells have arbitrarily small error, and the finitely many early pieces
give \(O_\omega(1)\). Now use (7) with \(M+d\) and \(\tau_{M+d}\le M^3\)
with probability tending to one to obtain (9). Mixtures of fixed
roots and bounded expectation versions follow by dominated convergence.

In particular the clipped mean is \(187/128\) in every such
negative-level average in probability. At the same negative frontiers
the trit empirical law in these windows converges weakly in probability
to \(\rho\,dm_3\). A fixed ternary cylinder is determined by a bounded
number of successive outward pieces, each containing at least one odd gap.
Under iid descending pieces their outward concatenation is the original
fair raw stream, by stopping it at its successive first descents; these
are all finite and exhaust the stream. Grouping the raw stream at odd
symbols gives independent geometric gaps, hence exactly the stationary
Syracuse trit marginal. The derivation does not assert convergence of the
expectation at every individual fixed-size negative-level window.

The moving-root passage process has a visible change of scaling. Start
at \(r_i\), and measure descending levels from that moving endpoint.
Then, jointly at every finite list \(u\ge0\),
\[
            \frac{\tau^{(i)}_{\lfloor ui\rfloor}}{i^2}
               \Longrightarrow \mathcal T_{(u-1)_+}.                 \tag{10}
\]
For any fixed \(b<i\) the reverse law follows the actual trunk down to
\(r_b\) with natural probability \(d(r_b)/d(r_i)\), approaching one
in the iterated limit \(i\to\infty,\ b\to\infty\). The analogous
canonical probability is the ratio of \(h/\xi\) at the same sites,
with the same iterated limit by PR 222. Its actual raw length to \(r_b\)
is \(O(i)\) by (1). On this event the remaining independent-transition
law starts at the fixed \(r_b\). For \(u<1\) all required levels are
inside the initial trunk eventually; for \(u=1\) the residual \(b\)
levels are tight at fixed \(b\); and for \(u>1\) apply (7) at targets
\(\lfloor ui\rfloor-i+b\). The \(O(1)\) level shift does not affect
the Brownian limit, by sandwiching between nearby fixed positive
rescaled levels and Brownian first-passage stochastic continuity.
This is an induced-clock consequence of PR 222's stronger moving
raw-clock invariance principle.

## Relation to the earlier compact record pole

At a new record of \(\xi(r_i)\) among \(r_0,\ldots,r_i\), every past
suffix of \(m\le i\) complete pieces has cost at most \(\gamma m\).
There are infinitely many such records. The analogous compact set
\(K_{\rm Cat}\) consists of trits with an infinite compatible backward
piece path on which every cumulative gain at piece boundaries is at
least one. Finite branching follows from the total cost bound at every
depth. The dimension upper bound is \(D(\gamma)\) from the cylinder
count. The earlier coefficient-record compact \(K_{\rm odd}\), defined
with every *odd-gap* prefix gain at least one, is contained in it.
Indeed its raw reverse imbalance through \(q\) odd symbols is at most
\((\log_2 3-2)q\), so its successive descending passages exist and
their gains are at least one. The inclusion is strict: \(-5\) has
the always-repeated forward piece \(110\) of boundary gain \(9/8\);
it is \(1\bmod3\), whereas every \(K_{\rm odd}\) target admits a
first inverse gap of length one and is \(2\bmod3\).
Thus the prior exact lower dimension of \(K_{\rm odd}\) gives
\(\dim_H K_{\rm Cat}=D(\gamma)\).

The standard pole reasoning already carried out for \(K_{\rm odd}\)
extends to these piece boundaries. A first odd departure supplies
at least one third of its piece gain to the affine intercept. If \(m\)
successive backward boundary gains are all at least one, the total
intercept is at least \(m/3\). At a positive odd ordinary target \(y\)
every legal odd inverse is positive, so this enforces \(m<3y\).
Even positive integers cannot lie in the ternary set for the same
positivity argument using the *affine odd-gap inverses*, whose first
inverse from an even positive integer, when integral, is already
positive odd. Every finite critical history can be extended backwards
formally from the \(-1\) fixed trit with repeated zero-size pieces.
At a record arising from the prefix \(w\) from \(r_0\), this gives
\[
   |r_i-F_w(-1)|_3=3^{-q-v_3(r_0+1)},\qquad q=i+\sum_{j<i}h_j .
\]
These pole, extension, distance and dimension mechanisms are prior for
the all-odd-prefix record set. They provide an informative comparison,
not a new general repulsion estimate. The stronger production of nearby
pole spikes and positive-point packing repulsion are in the earlier
record analysis. [RECORD_LIMITS, e1ae70edda09c8dd08b91fe52c218f3461f0b010](https://github.com/GettysburgResearch/collatz/blob/e1ae70edda09c8dd08b91fe52c218f3461f0b010/research/profinite-orbit-averages/RECORD_LIMITS.md) · [RECORD_POLE_RIGIDITY, same pin](https://github.com/GettysburgResearch/collatz/blob/e1ae70edda09c8dd08b91fe52c218f3461f0b010/research/critical-orbit-mellin/RECORD_POLE_RIGIDITY.md)

Equations (4)–(9) concern actual but different sampling procedures. The
fixed-root negative-end estimates start after ordinary last exits from
large real thresholds. At a moving positive frontier root the native
ray can first follow the entire true trunk back to a fixed small vertex.
Neither the rare-cylinder argument nor the conserved \(\nu_i\) moves
the iid trit bound to that initial segment. No positive orbit is excluded
by asserting equality between the two end laws.

**Verification.** This is a written argument from the pinned inputs.
[CatalanSeparator.lean](CatalanSeparator.lean) is a locally compiled
Std-only kernel for the rational generating-function comparison, the
entropy-budget constant, finite nonnegative-cost counting, and the
\(-5\) arithmetic check. The transfer, Brownian and dimension arguments
are written mathematical deductions. External certificates were not
rebuilt for this packet.
