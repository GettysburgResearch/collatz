# One exceptional site on a polynomial scale

**Proposed deduction.** The finite construction in §1 uses the
unreviewed [linear merger proof][linear] in PR 242. The conclusions
about colors also use the analytic inputs in
[UniformBranchWitnesses](UniformBranchWitnesses.md).
The [fixed-window argument](Isolated.md) needs neither quantitative
input for its qualitative conclusion.

Write $T(2n)=n,\ T(2n+1)=3n+2$. Consider a fixed binary function $f$
invariant under $T$ outside a fixed finite set, with natural mean
$0<p<1$. Write $X=2^n$. There is an absolute $c>0$ such that for
every fixed $0<\epsilon<1$ and **each** bit $b$, for all sufficiently
large $n$ there are at least $X^{1-\epsilon}$ different $x\in[X,2X)$
with
$$
 f(x)=b,\qquad f(x+s)=1-b\quad(1\le |s|\le X^{c\epsilon}).
$$
All the neighbors of each such $x$ can be required to reach **one
common value at the same time, with the same odd count**. At that
time the center has made $\Omega(\epsilon n)$ fewer odd steps.
The time is $O(\epsilon n)$ and is common to the whole construction.

For the basin of 1, the conditional premise is exactly failure of
Collatz, given the density inputs below. Thus failure would produce
both polynomially long stretches of hits with one miss and
polynomially long stretches of misses with one hit. There is no
freedom to scatter the test locations. Conversely, centers of either
one type are automatically spaced by more than the tested radius,
so a power loss in the count is necessary for a power radius.
Section 3 derives a finite-row determinant statement from the same
construction.

## 1. A linear-time merger leaving a designated arm behind

Start with a finite family of integer affine forms
$$
 A_i(x)=3^{a_i}x+c_i,\qquad 0\le a_i\le k,\quad |c_i|\le 2^{2k+2}.
$$
There is at least one other arm besides arm zero. Suppose
$a_i\ge a_0$ and $s_i=c_i-3^{a_i-a_0}c_0\ne0$ for each $i\ne0$.
For all sufficiently large $k$ we can choose $h=Lk+2$ with an
absolute integer $L$ independent of the list, and a residue $r$
in the middle half of $[0,2^h)$, such that on $x=2^h z+r$ all
$T^h A_i(x)$ for $i\ne0$ are the same affine function of $z$.
Its exponent of 3 in the slope exceeds that of $T^h A_0(x)$ by
at least $k$. The conclusions hold for every lift with positive
starts. We may deduplicate the list, so its size is $2^{O(k)}$.

**Initial gap.** Take $H=Dk$, for a sufficiently large absolute
integer $D$. Set $A_0(x)=0\bmod 2^H$ by prescribing $H$ low bits.
Then arm zero has adjusted odd count (initial exponent plus odd
departures) $a_0$ at time $H$. Every other count is
$a_i+Q_H(s_i)$ where $Q_H$ counts odd departures for the signed
shortcut map. Since $s_i$ is a nonzero integer, its orbit cannot
hit zero. An odd step increases the absolute value by at most a
factor of two and an even step halves it. Consequently
$$
 1\le |T^H(s_i)|\le 2^{2Q_H(s_i)-H}|s_i|,\qquad Q_H(s_i)\ge .45H
$$
for large $D$, using $|s_i|\le 2^{5k}$ for large $k$.

**Reduction.** Apply [LINEAR §1][linear] to the outer arms only
with parameter $H$, prescribed length $H$ and $S=H$. At
$b=(K_0+1)H$ (take $K_0$ integral), with probability at least
one half over fair extensions, the number of distinct outer
formulas is $O(\sqrt H)$, each adjusted count is at least $H$,
their spread is $O(H)$ and their absolute offsets relative to
$3^{\text{count}}2^{-b}x$ are at most $H^{10}$. The reduction
applies to a sublist since all these properties hold
simultaneously for the full list there. Each original arm including
arm zero sees a binomial count on the $K_0H$ fresh bits, because
its unread slope stays odd. By Hoeffding and a union bound the
deviations from $K_0H/2$ are all at most $H/20$ with probability
$1-o(1)$, taking $D$ sufficiently large **after** fixing $K_0$.
Fix a prefix $x=u+2^b w$ with both properties. The smallest
outer count $q$ exceeds the center's by at least $H/3$.

**Merger.** Use the auxiliary trajectory
$$
 Y=3^d w+\lfloor 3^d u/2^b\rfloor,\qquad d=q-\lfloor H/8\rfloor .
$$
All outer counts exceed its count by between $H/9$ and $O(H)$.
It exceeds the center by at least $H/6$. Apply the policy of
[LINEAR §§2–4][linear] with $N=K_1H$ fresh bits, $K_1$ a
sufficiently large absolute integer. The reference parity is odd
with probability $.51$, reset to $.50$ whenever any outer arm
has first tied its count and is still waiting to merge with it.
The center is never put on this waiting list.

For clarity about the changed initial gap, the proof of (5) there
uses the initial lower bound only in
$\rho^{\mathrm{gap}}\sqrt{|\mathrm{offset}|}$, now at most
$\rho^{H/9}H^5$ and still uniformly bounded for fixed $\rho<1$.
The mixed-step clock and downward-drift bounds in §4 use just the
$O(H)$ upper bound. Thus the same expected total pause bound
$O(\sqrt{HN})$ and success probability at least $1/2$ apply.
This argument uses the proof with a shifted auxiliary trajectory.
The conclusion of the all-arm merger theorem alone would not suffice.

The reference count minus the center count is a submartingale.
Whether the next parities differ is known before the draw, since
both slopes are odd. When they differ, the reference is at least
as likely to be odd as even. The increments have absolute value
at most one. Hence the chance that the final gap is below $H/12$
is at most $\exp(-c_1H^2/N)=o(1)$ by Azuma. There is a simultaneous
success. Append two bits with value 1 modulo 4 in the remaining
high variable, putting the residue in the middle half and losing
at most two counts. This proves the construction for
$L=(K_0+1+K_1)D$.

## 2. Coloring the two outcomes

For ordinary translates $A_s(x)=x+s$, $|s|\le2^k$, designate
$s=0$. The middle-half condition ensures $0\le r+s<2^h$. Thus
the two final formulas are ordinary depth-$h$ branches of $T$.
Set $k=\lfloor\epsilon n/(2L)\rfloor$, $m=n-h$ and let
$2^m\le z<2^{m+1}$. Then $m$ and $h$ are comparable with constants
depending on $\epsilon$, and $m\ge n(1-\epsilon/2)-2$.
The starts and all intermediate values are above any fixed
exceptional set for large $n$, by the worst-case halving bound.

The two exponents differ by at least $k$. Thus the two colors
disagree **in each specified direction** on a positive fraction
of these $z$, uniformly for large $n$. Only the following short
part of [the branch estimate](UniformBranchWitnesses.md) is needed.
Project each endpoint function of $z$ minus $p$ on bins fixing
$j=\lfloor m/2\rfloor$ high bits. By the progression comparison
and the diagonal case of the bin covariance formula there, the
squared norm for exponent $a$ is
$$
 p(1-p)\frac{2}{\pi}\arcsin\sqrt{\frac{j}{m+a\log_2 3}}+o(1).
$$
The norms differ by a fixed positive amount, by compactness
and the linear exponent gap. Projection contracts distances,
so the unprojected squared distance, exactly the disagreement
probability, is bounded below. Both marginals tend to $p$,
hence each direction has asymptotically half this probability.
For $f$ the basin indicator we use the existence and positivity
inputs cited in that note. The constants give no effective onset
uniform in hypothetical basins.

Each of these distinct $z$ gives a distinct $x$ in the stated
octave. A constant times $2^m$ eventually exceeds
$X^{1-\epsilon}$, and $2^k\ge X^{\epsilon/(3L)}$.
This proves the assertion with $c=1/(3L)$.

## 3. A determinant of absolute value one

Let $N(k)$ denote the number of distinct depth-$k$ branch formulas
as in [CycleRanks](CycleRanks.md). Choose one representative
$r_i$ per formula and order them by increasing initial exponent
$a_i$, breaking ties arbitrarily. Consider the table
$$
 \left(1,\ f(2^k x+r_1),\ldots,f(2^k x+r_{N(k)})\right).
$$
There is an absolute integer $C$ such that for all sufficiently
large $k$ there is a square minor of size $1+N(k)$ of determinant
$\pm1$ using only rows $2^{Ck}\le x<2^{Ck+1}$.

Indeed $A_i(x)=T^k(2^k x+r_i)=3^{a_i}x+c_i$ has
$0\le c_i<2\cdot3^{a_i}$. For $a_i>0$, $c_i$ is a ternary unit
by the last odd step, and for $a_i=0$ we have $c_i=0$. Thus
distinct arms have distinct normalized intercepts $c_i/3^{a_i}$.
On each suffix with at least two arms, designate its first.
Apply §1 and then §2 with $m=Ck-h$, for example $C=2L+2$.
All retained endpoints are ordinary branches of depth $k+h$,
and their grade gap is still linear in this depth. We obtain
a row with first suffix color one, every later color zero, and
no constraint on earlier colors. The last color can be set to
one by its positive marginal. An all-zero color row is obtained
by applying §1 to the full list with an extra designated arm
$x-1$. Only the common original endpoint is used here, and its
marginal tends to $p<1$. Constants and onsets are uniform across
suffixes because the projection estimates are uniform across
branches. With the all-zero color row first, this is a unit
lower triangular matrix, as claimed.

This strengthens tail rank for binary invariant observables in
two ways. It gives one integral basis of actual rows and a bound
on their bit lengths. It supplies no decision rule for computing
the entries of a hypothetical nontrivial basin.

[linear]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md
