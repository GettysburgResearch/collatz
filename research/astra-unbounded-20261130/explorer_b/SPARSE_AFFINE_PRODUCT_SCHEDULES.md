# Moving integer factors through an entire family of true Collatz prefixes

Write \(T(2n)=n,T(2n+1)=3n+2\) and \(J_t\) for the odd count
through the first \(t\) shortcut steps. All dates below are raw shortcut
dates. Let \(p_1,\ldots,p_r\) be specified positive odd integers, with
product \(P\). An insertion schedule starts with \(x\), takes \(N\) true
shortcut steps, and multiplies the current state by each indicated
factor exactly once at dates between zero and \(K\), before the subsequent
shortcut when the two dates coincide. A multiplication consumes no
shortcut date and contributes no odd departure. Factors inserted at the
same date may simply be multiplied together. The schedule can respond
to the exposed low bits: the choice just before shortcut date \(s\)
may depend on \(x\bmod 2^s\). All multipliers must have been inserted
by date \(K\), including those inserted immediately after the first \(K\)
shortcuts.

**Source-qualified written theorem.** Consider a family of \(m\ge1\)
such specified schedules, including insertion of all factors at date
zero. Put \(\ell=\log(2m)\). For binary Haar \(x\), the probability
that the states or total odd counts of the schedules disagree at date
\(N\ge K\) is at most
\[
 C\min\!\left(1,
  {1+\sqrt{\ell(K+\log(2P)+\ell)}\over\sqrt{N-K+1}}\right).          \tag{1}
\]
There is one exceptional set for the whole family. A schedule from it
may thus be selected after observing all paths. Its individually
prescribed rules must respect the preceding low-bit requirement.
The successful comparison persists on **every ordinary positive lift**
of the successful residue classes modulo \(2^N\).

In particular, for one multiplier \(p\), take all \(K+1\) single
insertion dates. On the successful event, simultaneously for all
\(0\le k\le K\),
\[
 T^{N-k}(pT^k x)=T^N(px),\qquad
 J_k(x)+J_{N-k}(pT^kx)=J_N(px).                                      \tag{2}
\]
These are actual asynchronous mergers with the indicated arithmetic
starts. Before the insertion the displayed \(k\) steps belong to the
cofactor path. For all schedules of \(r\) labeled factors,
\(m\le(K+1)^r\) suffices. Octaves of ordinary inputs of size \(X\)
admit \(N\le\log_2X\) up to a bounded domination constant. For prime
inputs in an octave one may take \(N\le(1-\epsilon)\log_2 X\);
the single-class Brun–Titchmarsh estimate gives domination by
\(O_\epsilon(1)\) times the binary failure fraction, including the
odd-residue restriction. For (2) high probability follows, for example,
when \((K+\log(2p))\log(K+2)=o(\log X)\). No RH is used.

PR222 already proves the sparse affine family estimate with unequal grades,
arbitrary real centers and signed offsets, as well as the sharp dense-interval
bound. Its estimate (1) gives (3) below directly, since multiplication by a
fixed odd number preserves Haar measure. We include the drift argument to
track the initial residuals of the physical multiplication schedules. Explorer
A independently reconstructed the block compression in this pass.
[PR222, mixed affine families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md) · [PR222, growing blocks](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md) · [This pass's interval reconstruction](../explorer_a/SHARP_SIMULTANEOUS_COUNTED_FUSION.md)

PR224 already compared a product to the
cofactor row at specified clocks. The new quantifier permits every
insertion schedule in one coupled family. [Earlier native product clock strips](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NATIVE_PRODUCT_CLOCK_STRIPS.md) · [Weaver 124, scalar inequality (3)](https://rstation.ai/problems/collatz/papers/124/v1)

## Sparse affine families with a common odd slope

Take a common positive odd \(a\), nonnegative initial grades \(d_i\),
and integer offsets \(b_i\) of either sign. On the same fresh binary
Haar parameter \(z\) start the \(i\)th arm at
\(a3^{d_i}z+b_i\) with accrued count \(d_i\). Set
\[
 B=\max_i d_i-\min_i d_i,\quad
 H=2+\max_i|b_i|,\quad \ell=\log(2m).
\]
Failure of simultaneous physical and accrued-count fusion through \(u\)
has probability
\[
 \ll \min\!\left(1,
 {1+B+\sqrt{\ell(\log H+\ell)}\over\sqrt{u+1}}\right).                \tag{3}
\]
One may translate the common parameter by any fixed integer before
measuring \(H\). The common odd slope has no cost in (3).

Fix \(0<\eta<1\), for instance \(\eta=1/2\). At date \(s\) write the
current symbolic state as \(a3^g2^{-s}z+R\), where \(g=d_i+J_s\).
Conditioning on the first \(s\) bits of \(z\) fixes every grade and
residual. Duplicates with the same grade and residual represent just
one arm thereafter. For each grade all retained residuals belong to
a single translate of the integers, since evaluation at the fixed
residue representative supplies integer states with identical leading
term. Let \(M_s\) be the retained count, \(V_s=\sum|R|^\eta\).
For either fresh branch \(e\in\{0,1\}\) the residual becomes
\((3^e R+e)/2\). Each arm's bit is conditionally fair because its
coefficient in the next free bit is odd. No joint independence of the
arms is assumed. Concavity, then dropping duplicates, gives
\[
 \mathbb E(V_{s+1}\mid\mathcal F_s)\le
   \chi V_s+M_s,\qquad \chi=(2^{-\eta}+(3/2)^\eta)/2<1.
\]
For every \(A\ge1\), write \(G_s\) for the current grade span of the
original family. Integer spacing on \([-A,A]\) gives
\[
           M_s\le(2A+2)(1+G_s)+A^{-\eta}V_s .
\]
Choose fixed \(A\) with \(\chi+A^{-\eta}<1\).
Every individual \(J_s\) has the \({\rm Bin}(s,1/2)\) law. A union of
Hoeffding tails followed by integration yields
\(\mathbb E G_s\le B+C\min(s,\sqrt{s\ell})\), irrespective of dependence.
The two preceding inequalities imply
\[
 \mathbb E V_s+\mathbb E M_s\ll
  (\chi+A^{-\eta})^s m H^\eta +1+B+\min(s,\sqrt{s\ell}).
\]
At \(s=\lceil C_1(\log H+\ell)\rceil\), with sufficiently large
absolute \(C_1\), the first term is bounded.

Condition at this burn date and sort retained arms by grade.
In an adjacent comparison of grade gap \(j\), the second arm has
the exact form \(3^jZ+c\) over the first. Here \(c=R'-3^j R\) is
an integer by evaluating on any lift, and
\(|c|/3^j\le |R|+|R'|\). The base state \(Z\) under the fresh digits
has odd coefficient and is Haar. Weaver's cited scalar estimate bounds
its remaining failure probability by
\(C_\eta(1+j+|R|^\eta+|R'|^\eta)/\sqrt{u-s+1}\).
Sum these adjacent comparisons. The gaps telescope to \(G_s\) and
each of the residual moments occurs at most twice. Agreement along the
chain means agreement of every state and **accrued** count. Take
expectations for \(u\ge2s\). For \(u<2s\), the numerator in (3) is at
least a constant times \(\sqrt{s}\), so an enlarged absolute constant
handles the trivial bound. This proves (3).

## Exact slope and intercept for a schedule

Write \(x=d+2^Kz\) on a fixed cylinder, \(0\le d<2^K\).
At any date \(s\le K\), after the insertions made by then, a schedule's
state has the form
\[
     P_s3^{A_s}2^{K-s}z+b_s,
\]
where \(P_s\) is the product already inserted, \(A_s\) counts its odd
departures, and \(b_s\) is the physical replay of this cylinder at
\(x=d\), allowing the nonnegative boundary start zero. Each insertion
multiplies both coefficients exactly. Each shortcut divides the leading
coefficient by two and, on an odd branch, additionally multiplies it
by three. The branch is fixed through date \(K\). At \(K\) every slope
is exactly \(P3^{A_K}\), including for schedules that inserted their
last factors at that date. The inequality
\(T(v)+1\le(3/2)(v+1)\) on nonnegative integers and
\(p(v+1)\ge pv+1\) for \(p\ge1\) yield
\[
                 0\le b_K+1\le P(3/2)^K(d+1)\le P3^K .
\]
Thus the \(H\) in (3) satisfies \(\log H\ll1+K+\log(2P)\).

For each schedule the next emitted bit is fair conditional on the
exposed low cofactor bits, even when the choice of factors to insert
there depends on those bits. Indeed after those insertions the
coefficient of the free high integer is odd at that date. Iterating
conditional probabilities gives \(A_K\sim{\rm Bin}(K,1/2)\) for each
schedule. A union tail bound and integration therefore give
\(\mathbb E[\max A_K-\min A_K]\ll\sqrt{K\ell}\). Apply (3) on
each cylinder using fresh \(z\) for \(u=N-K\), then average. This
proves (1). A successful finite-prefix argument identifies the same
symbolic affine function for every schedule, giving the asserted
full-lift statements. The original prime-octave bound follows because
each admissible residue contains \(O_\epsilon(X/(2^N\log X))\) primes.

In applications the smallest ordinary lift still has only its own
native binary digits. For instance \(T^k x\ge x2^{-k}\): at
\(k=o(\log x)\) an unbounded cofactor cannot have reached 1.
The result provides a physical row comparison at all such dates without
a numerical sum of per-step failures, but does not carry the row
through the true first-minimum scale or assert universal convergence.

## Stop-selected grade bands with low residual cost

Allow a pool of at most \(m\) predictable insertion schedules. At a
low-bit stopping time \(\tau\le L\), keep any nonempty subset having the
same product \(P\) inserted and accrued grades in an interval of width
\(B\). The interval and subset may be chosen at the stop. Run the kept
arms by genuine shortcut steps thereafter, with no further insertions.
The probability that they disagree in state or accrued grade after
\(u\) additional shortcuts is
\[
 \ll \min\!\left(1,
 {1+B+\sqrt{\ell\,[\log(2P)+\ell+\log(L+2)]}\over\sqrt{u+1}}\right).   \tag{4}
\]
This also bounds the joint event of making an admissible selection
and later disagreement when the rule is allowed to discard all arms.
For a fixed, possibly very late date the \(\log(L+2)\) term disappears.
For this bound suppose that the partial product of any arm retained at
a possible stopping date is at most \(P\) there, as is automatic for
positive factors with that prescribed product. The \(m\) counts the
whole pool inspected by the selection.

To prove (4) center an arm at date \(t\) by its straight-line term,
writing its state symbolically as \(P_t3^{A_t}2^{-t}x+R_t\). The
normalized residual \(R_t/P_t\) is unchanged by an insertion. At a
shortcut of parity \(e\) its update is
\[
 R_{t+1}/P_{t+1}=(3^e(R_t/P_t)+e/P_t)/2
\]
when any following insertions have already been incorporated on the
left. Conditional fairness and \(P_t\ge1\) give a uniform fixed-date
bound \(\mathbb E|R_t/P_t|^\eta\ll1\), starting at zero. Thus the
expected sum of \(|R_\tau|^\eta\) over selected arms is at most
\(C(L+1)mP^\eta\) by summing over possible dates and the entire
specified pool. At a fixed date use \(CmP^\eta\).

On the stopped cylinder write \(x/2^\tau=z+d/2^\tau\). Use
\(w=z+d/2^\tau\) as the common formal center, so the initial offsets in
the next phase are exactly \(R_\tau\), possibly rational. All arguments
for (3) remain valid with this center. At equal grade two residuals
differ by an integer, and at unequal grades the canonical comparison
offset is an integer by evaluation at any ordinary lift. Each arm has
odd coefficient in the next free high digit. The future-binomial
span estimate applies conditionally to the selected pool and the
moment contraction applies from its (random) starting residuals.
Take \(s=\lceil C[\log(L+2)+\log(2P)+\ell]\rceil\) to erase their
expected initial cost; omit the first term at a fixed date. The
expected surviving cost and grade span are then
\(O(1+B+\sqrt{s\ell})\). The adjacent comparisons and trivial
small-horizon regime used for (3) prove (4).

For example, all single-switch product rows whose *actual* grades
match the original product row at date \(K\) can be tested together.
For fixed \(p\), the fresh horizon needed for their counted fusion
in probability is \(u/\log^2(K+2)\to\infty\), even for \(K\) of
order the input digit length, provided the total ordinary digit budget
still covers \(K+u\). This statement controls a selected set; finding
a specified late cofactor state among its members is a separate issue.
