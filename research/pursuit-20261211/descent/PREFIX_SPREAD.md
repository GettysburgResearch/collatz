# A shorter collision prefix and a local obstruction without a cycle

**PROPOSED written strengthening of [Parity Rank](PARITY_RANK.md).**
Write \(\gamma=\log_2 3\) and put
\[
 V_*=(2-\gamma)\frac53\gamma+(2\gamma-3)\frac32,\qquad
 \delta_*=\frac{3 V_*}{8\gamma}=0.31970447\ldots .
\]
Fix \(c>0,\ \alpha\ge0\), with
\(\delta_*+\alpha<1/3\).

* For distinct positive odd cycles with actual minima s and least
  odd periods p, eventually
  \[
     \#\{0\le i<p:x_i>(4-cs^{-\alpha})s\}
                 \ge s^{1/3-\delta_*-\alpha-o(1)}.                 \tag{1}
  \]
  In particular, any fixed ratio \(R<4\) is exceeded on more than
  \(s^{0.0136}\) dates, and the moving ratio \(4-s^{-0.01}\)
  is exceeded on more than \(s^{0.0036}\) dates. The cycle result
  uses the two external inputs in [Parity Rank](PARITY_RANK.md).
* The local estimate below applies to **any finite segment of distinct
  positive odd states**, using \(2^{a_i}x_{i+1}=3x_i+1\) with
  \(a_i\ge1\). Only Dobrowolski's theorem is used as an external
  number-theoretic input here. There is no assumption on an
  irrationality exponent or on closing a cycle.

More precisely, fix any \(\delta_*+\alpha<\beta<1/3\).
For real \(B\to\infty\), set
\[
         r=\lfloor B^\beta\rfloor,\qquad
         D=\left(\min_{1\le n\le4r}\|n\gamma\|\right)^{-1}.
\]
The norm is distance to the nearest integer. If L consecutive
distinct odd states all lie in \([B,(4-c B^{-\alpha})B]\),
then
\[
       L\ll \min\left\{B^{0.523},\
         r(\log B)^5+\frac{D r^3}{B}+
                      \left(\frac{D^2 r^4}{B}\right)^{1/3}\right\}.
                                                                    \tag{2}
\]
The implied constant may depend on \(c,\alpha,\beta\). For
arbitrarily large scales, in fact throughout the intervals
specified in §3, the second bound reduces to
\(O(r(\log B)^5)\).

## 1. Choose only ternary letters in the prefix

Use the two binary tags in (4) of [Parity Rank](PARITY_RANK.md)
and the same grouping on N dates. The numbers of ternary and
binary letters are
\[
             n_3=(2-\gamma)N+O(1),\quad
             n_2=(2\gamma-3)N+O(1).
\]
We prove that a family of M distinct words with no collision of
unordered pair sums satisfies
\[
                   \log_2 M\le \delta_*\gamma N+o(N).              \tag{3}
\]
Equivalently one may assume every nonzero ordered difference
determines the two ordered words. A ternary letter is one of
\(00,01,11\), so a nonzero difference also identifies the ordered
symbols within that letter. A binary letter has this property too.

Choose
\[
                       k=\lfloor \delta_* N\rfloor
\]
ternary positions as the prefix, where \(k\le n_3\) for large
N. The positions need not form an initial interval. Suppose that
\(\log_2 M\ge(\delta_*\gamma+\varepsilon)N\) with any fixed
\(\varepsilon>0\). Take X uniform in the family and Y uniform
in the prefix class of X, independently of X once the prefix
is known. Write W for their vector of suffix differences. Then
\(\Pr(W=0)\le 3^k/M=o(1)\), by summing over classes.
For \(W\ne0\) the ordered pair is determined, and any individual
ordered pair has probability at most \(1/M\). Thus, in bits,
\[
                H(W)\ge(1-o(1))\log_2 M .
\]
In a suffix letter of alphabet size a the zero difference has
probability at least \(1/a\) by conditional independence and
Cauchy on the a probabilities. The other symbols number at most
\(a(a-1)\). Therefore the entropy in that coordinate is at most
\[
                    (2-1/a)\log_2 a .
\]
For a direct proof, give the zero symbol reference weight \(1/a\)
and each other symbol \(1/a^2\). These weights sum to one, and
the mean negative binary log of the reference weights is at most
the indicated amount. Entropy is no greater, by concavity of
log applied to the ratio of reference and actual probabilities.
The same reasoning with the product of the reference weights
bounds the entropy of the entire vector W. Consequently
\[
       (1-o(1))\log_2 M
           \le V_* N-\tfrac53\gamma k+O(1)
           =\delta_*\gamma N+O(1),
\]
a contradiction proving (3). The choice of ternary prefix uses
the larger saving in suffix cost per bit spent in the prefix,
\(5/3\) against \(3/2\).

There are no more adjacent exclusions from the rule \(a_i\ge1\)
at a winding-two edge. All tag pairs there give \(a_i=1,2\)
or 3. A reduction of an isolated pair's carry modulo eight can
also undercount long words. To see the limitation, write \(d_i\)
for the difference of two binary tags and
\(B_i=\sum_{t<i}b_t\). The integer
\[
                  \sum_{i<N}3^{N-1-i}2^{B_i}d_i
\]
decodes all signed digits from the last date by reduction modulo
three and division by three, since every \(d_i\in\{-1,0,1\}\).
Its magnitude is \(O(N3^N)\) and \(2^{B_N}\asymp3^N\).
Only \(O(N)\) integer lifts can share a given final residue
modulo \(2^{B_N}\).

## 2. The local estimate

We give the modifications to [Parity Rank, §§1–6](PARITY_RANK.md)
in detail. One may decrease c so \(c<1\).
Use B as floor, \(R=4-c B^{-\alpha}\),
\(N=\lceil\log_3(32B)\rceil+2\), and
\(\eta=c B^{-\alpha}/1000\) for the angular packet width.
The margin \(2-\log_2 R\) is at least
\(c B^{-\alpha}/(4\ln2)\). The cumulative perturbation
\(O(N/B)\) on the short windows is negligible compared with
this margin. Thus exactly the argument of (5) there gives
\(L\le B^{0.523}\), using distinctness of the odd states.
On the full segment \(O(L/B)\) is still negligible compared
with the margin. In particular the two-grade labels are valid
both in (4) there and throughout the simultaneous translates
in the sign lift of §4 there.

If the bound (2) fails along a sequence, we now have
\(L/(r(\log B)^5)\to\infty\). There are
\(\gg r\eta\gg B^{\beta-\alpha}\) offset columns in one
packet. Since \(\beta-\alpha>\delta_*\), (3) gives the
required collision at the terminal word. The same backward
propagation, finite recurrence, determinant estimate, sign lift
and polynomial gcd argument in §§2–5 of that note apply.
A short binomial would repeat two distinct states of the run,
which is already impossible. This leaves the two slopes
\(\lambda_1,\lambda_2\) of §6 there and
\[
      \min(1,L|\lambda_1-\gamma|)
      \min(1,L|\lambda_2-\gamma|)\ll L/B.                           \tag{4}
\]

The failure of (2) implies \(Dr^3/B=o(L)\). Thus
\(Dr/B=o(L/r^2)=o(1)\), since \(2\beta>0.523\).
Each slope with reduced denominator \(e\le4r\) has
\(|\lambda_i-\gamma|\ge1/(eD)\), much greater than \(1/B\).
This rules out either truncation at one in (4) and yields
\[
                |\lambda_1-\gamma||\lambda_2-\gamma|\ll 1/(BL).
\]
If distinct they differ by at least \(1/(16r^2)\), so
\(L\ll Dr^3/B\), a contradiction. If equal, their
common reduced denominator g satisfies \(g\gg\sqrt{BL}/D\),
and the least common multiple of their two periods is
\(\ll r^2/g\ll r^2D/\sqrt{BL}=o(L)\) by the assumed failure.
The squared binomial and the monomial argument at the end
of §6 there again force a repeated state. This proves (2).

## 3. Favorable scales independent of a cycle

There are unbounded record indices n for which
\(\|n\gamma\|<\|j\gamma\|\) at all \(1\le j<n\), by
pigeonholing multiples of the irrational \(\gamma\).
For any such n take
\[
                 n^{2/(1-\beta)}\le B\le(n/8)^{1/\beta}.
\]
These intervals have growing endpoint ratio because \(3\beta<1\).
For \(1\le j\le4r<n\), the nearest integer approximations to
\(j\gamma,n\gamma\), divided by \(j,n\) respectively, are
different by the record property. Hence
\(1\le n\|j\gamma\|+j\|n\gamma\|\le2n\|j\gamma\|\),
so \(D\le2n\le2B^{(1-\beta)/2}\).
Both \(D r^2/B\) and \(D^2r/B\) are bounded, which proves the
asserted simplification of (2).

## 4. Visits on cycles

Take \(B=s\) in (2) and let Q be the reduced denominator of
\(A/p\) as in [Parity Rank](PARITY_RANK.md). Then
\(p\ge Q\ge s^{1/3-o(1)}\), and \(A/p-\gamma=O(1/s)\).
For any \(1\le n\le4r\) and any integer m,
\[
     |\gamma-m/n|\ge s^{-3\beta-o(1)}\gg1/s
\]
with ratio to \(1/s\) tending to infinity by the irrationality
exponent bound. Since \(n<Q\), the separation
\(|A/p-m/n|\ge1/(nQ)\) and the triangle inequality therefore
give \(\|n\gamma\|\ge1/(2Q)\) eventually. Thus \(D\le2Q\).
After dividing (2) by p, the exponents of the three terms in
its sum are at most
\[
         \beta-1/3+o(1),\qquad
         3\beta-1,\qquad (4\beta-1-1/3)/3+o(1).
\]
The first is largest in the limit. It follows that any run
of good sites in a lap has \(L/p\le s^{\beta-1/3+o(1)}\).
The gap between consecutive visits above the bound is at most
one plus the longest such run, and at least one visit must
occur. Summing the gaps yields the lower exponent \(1/3-\beta\)
for the visit count. Letting \(\beta\) decrease to
\(\delta_*+\alpha\) proves (1).

No lower bound by a fixed positive fraction of the period follows,
and (2) permits unbounded sequences of distinct states with
frequent excursions. An arbitrary fixed ordinary start has not
been shown to descend.

## Finite checks

[Direct63PrefixSpread.lean](Direct63PrefixSpread.lean) proves the
two conditional agreement inequalities on class counts, the signed
digit decoding step, and the cleared margins
\(\delta_*<0.31972\), \(1/3-\delta_*>0.0136\).
Run `lean -DwarningAsError=true Direct63PrefixSpread.lean`
with Lean 4.36.0. The printed dependencies of the first two
theorems are `propext`, `Classical.choice` and
`Quot.sound`, and the last has none. The information-theoretic
and asymptotic arguments are written mathematics.
