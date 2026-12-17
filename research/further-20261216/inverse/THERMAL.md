# The critical atom test from growth of inverse records

**Proposed conditional theorem.** The additional condition on
the weighted tree is (1) below. It involves records ending at
each possible terminal, with a fixed log scale up to bounded
error. We use [Weighted](WEIGHTED.md), [Jitter](JITTER.md),
[Dual](../bands/DUAL.md), and the analytical arguments of
[PR 237, Clocks][clocks] with their inputs, including
[PR 231, Gaps][gaps], [Cuts][cuts], [Pressure][pressure],
[Finite][finite] and [Clocked][clocked]. The dyadic sixth
moment is the result of [Six](../bands/SIX.md).
The critical series in [PR 243, Atoms (2)][atoms] is for a
single tree. The argument below would establish its divergence
from (1). It does not by itself prove (1). All logarithms
and entropies here use bits.

## 1. Statement and reduction

Use \(a=2/3,\ \gamma=\log 3,\ \lambda=\log(3/2)\) and the
shortcut \(T(X)=(3^e X+e)/2\) with e the parity.
Let \(q_i\) count odd departures through i steps and let
\(D_i=i-\gamma q_i\). Records have \(D_m>D_i\) at every
earlier date \(0\le i<m\). For integer terminals y define
\[
   F_m(y)=\sum_{T^m X=y,\ \mathrm{record}}a^{m-q_m(X)}.
\]
Assume for each \(\epsilon>0\)
\[
 \boxed{\displaystyle
     L(g)=\sup_y\sum_{m\ge0}
        \sum_{\substack{T^m X=y,\ \mathrm{record}\\
                         |D_m(X)-g|\le1}}a^{m-q_m(X)}
                           \ll_\epsilon (g+2)^\epsilon .}         \tag{1}
\]
This is [Weighted (8)](WEIGHTED.md). Then for all A,
\[
                \sup_y |F_{N+1}(y)-F_N(y)|\ll_A(N+2)^{-A}.        \tag{2}
\]
In particular the critical series in Atoms diverges,
and there are no finite positive atomic fixed measures of
\[
               K f(y)=a f(2y)+
                 \mathbf1_{y\equiv2\bmod3}f((2y-1)/3)
\]
on \(\mathbb Z_3\) except zero.

For the last assertion extend each \(F_N\) to the trits.
Inverse words are allowed exactly when all the indicated
intermediate divisions by three are integral. Their legality
is determined by the final terminal modulo three to the
power of the word's grade, with a single allowed residue
class. This follows by the affine composition formula or
direct induction. A trit terminal has the same counts as an
ordinary representative at the required precision. Thus (2)
gives uniform convergence to a continuous nonnegative
function, whose Haar integral is positive. Indeed the
integral of \(F_N\) is the probability that on independent
Bernoulli-\(1/3\) bits every **inverse** prefix has positive
scale. This has a positive lower bound by positive drift.
For example, condition on a fixed long initial run of zeros
and bound the chance that the remaining walk ever falls by
its length by summing exponential moment bounds with a small
negative parameter. The limit is therefore positive on a
trit cylinder. A bounded inverse gap starting at \(-2\)
can reach that cylinder, since a gap of length h maps
\(y\mapsto(2^h y-1)/3\) and 2 generates the units modulo
every power of three. The latter fact follows by cubing
from \(v_3(4^{3^j}-1)=j+1\). Hence \(K^N1(-2)\gg1\)
for all large N. Every first-hit path to \(-1\) except
the empty one passes through \(-2\) on the preceding
step. Conversely all inverse paths from \(-2\) stay on
integers at most \(-2\) and give such first hits.
Consequently the series in Atoms is
\(1+a\sum_{N\ge0} K^N1(-2)\), proving the assertion
using its atomic classification.

Use an integer block length b to be fixed later. For a large
N write \(N=m+bn\) with \(n\asymp N\) and \(bn\le c m\)
for a sufficiently small absolute c. Let \(\nu\) be the
weighted origin measure on the last m steps into y, keeping
records with \(D_m\ge\gamma(bn+1)\). Then
\[
        F_{N+1}(y)-F_N(y)=\int (K^{bn+1}1-K^{bn}1)\,d\nu
                                                  +O(2^{-c' m}). \tag{3}
\]
Every full record gives a record on the last m steps.
Conversely for the retained last m steps **any** preceding
word of length \(bn+1\) or bn preserves the record,
since its most negative suffix scale is at least
\(- (\gamma-1)(bn+1)\). The discarded last m steps
have exponentially small total weight by the elementary
estimate of Ladders §1. Indeed for each grade of positive
scale below \(\gamma(bn+1)\), the number is
\(O((m+1)2^{\gamma(bn+1)})\) and there are at least
\((1-1/\gamma)m\) even bits. Choose c small enough
to absorb even the factor \((1+a)^{bn+1}\) bounding
the weights of preceding words. This proves (3).

## 2. The conditional increment

Use iid Bernoulli-\(1/3\) parity bits, with a single
innermost bit followed in chronological order by n blocks
of b bits. Each block reveals the grade h of the outermost
two bits and the grade k of the remaining \(b-2\).
Its clock t has iid law \(\pi\), trit multiplier
\(Q_t=3^{h+k}\), and binary denominator \(M=2^b\).
As in [PR 243, Masks §3][masks], put
\[
  \Phi_t(x)=\mathbb E[e(d(w)x)\mid t],\qquad
  d_t=\binom{b-2}{k},\qquad
  |\Phi_t(x)|^2=f_t(x)s_t(x),
\]
where \(e(u)=\exp(2\pi i u)\) and \(d(w)\) is the
integer digit of Weighted (4). The factor f is the squared
Fourier magnitude for a list of \(d_t\) distinct residues
modulo M, with the outer pair's order fixed. The mixed-pair
swap gives \(s_t=\cos^2(\pi 2^{b-2} x)\) at \(h=1\) and
one otherwise. We take b sufficiently large that
\[
              \mathbb E_\pi\log Q_t
                        <(3/5)\mathbb E_\pi\log d_t .            \tag{4}
\]
Indeed the two mean logs divided by b have limits
\(\gamma/3\) and \(H_2(1/3)\), with the strict inequality.

For fixed clocks, let \(g^+\) and \(g^-\) be the
trit densities on the terminal after composing the
conditional word maps on Haar input, respectively
including and omitting the innermost bit. Their clock
averages are \(K^{bn+1}1,K^{bn}1\). The quantity to bound
in (3) is at most
\[
                    \mathbb E_{\pi^n}\min(A,B'),
\quad
   A=\int(g^++g^-)\,d\nu ,
\quad
   B'=C\sum_{\rm lifts}
                  |\widehat\nu(v/Q)|\prod_{i<n}|\Phi_{t_i}(x_{i+1})|.
                                                                    \tag{5}
\]
Here Q includes the initial factor three for the single
bit, and the lifts start after a nonzero label of that
bit. Specifically the initial block has \(M_*=2,Q_*=3\)
and its outgoing phase is \(\pm 1/3\). For the remaining
n dates the equations are
\[
    Q_{t_i} x_{i+1}=M x_i+a_i,\qquad
        -1/2<x_i\le1/2,\qquad M x_n\equiv v/Q\pmod1 .
\]
To see (5), Fourier coefficients already on the old trit
group cancel. On the other characters use the lifts
of Masks (6), regarding the innermost difference as a
signed density on the group of order three. Equivalently
the difference emitted there is the odd bit's trit
density less one, times \(1/3\). Its Fourier coefficients
are bounded by a constant. All other block factors are
the displayed masks. The first block only changes the
formula for the paths by a bounded initial choice.
The kernels for prescribed runs on the remaining n dates
remain those of Restrict §2 with the full Q. The elementary
character calculations apply with this extra block
unchanged, since its denominator is also a dyadic unit
on the trit group.

## 3. Local atypicality on a list of physical intervals

Here is the physical input in a form separating the role
of (1). We will use (1) here only through a polynomial
upper bound for \(F_t\), which follows by summing the
at most \(t+1\) relevant integer scales.

Fix a positive tolerance \(\epsilon\) for total variation
distance of an empirical clock distribution from \(\pi\).
On a record path of length N partition the physical dates
into arbitrary consecutive intervals of lengths \(u_j\).
Select a subcollection of intervals with lengths divisible
by b. Impose on each selected interval that its empirical
distribution of b-bit clocks differ from \(\pi\) by more
than \(\epsilon\), with the blocks beginning at the left
end of that interval. Then for some \(c,C>0\) the total
weight into any given terminal is at most
\[
        2^{-c\sum_{\rm selected} u_j
                          +C\sum_j\log(2+u_j)} .                 \tag{6}
\]
The constants may depend on b and \(\epsilon\) but are
uniform over partitions and terminal values.

First, the total weight of record words of length t
with atypical clock distribution at **any fixed alignment**
is exponentially small as t grows. Allow partial boundary
blocks to be dropped. We derive this from
[PR 237, Pressure (1)–(4)][record], writing
\(\beta=.565\). Split the path at the first maximum of
\(\beta j-q_j\). The preceding part is a strict record
for this new score. The residual h steps have
\(q_i\ge\beta i\) throughout and final grade q strictly
below \(h/\gamma\) when \(h>0\), by the original record.
Given h, q and the endpoint, the split integer z is
in an interval of length \(O(2^{(1-\gamma\beta)h})\)
by the inverse affine formula in [Weighted §3](WEIGHTED.md).
Each split integer gives only one forward path, of weight
at most \(2^{-\lambda(1-1/\gamma)h}\). Since
\(\lambda(1-1/\gamma)>1-\gamma\beta\), the weight of
these residual choices decreases exponentially in h
after summing the polynomial grade choices.

For the preceding part the tangent bound at \(p=1/3\)
gives total weight \(2^{o(t)}\) uniformly, where for
a shorter part we take its own length in this estimate.
Every fixed positive deviation from grade fraction
\(1/3\) gives exponential decrease by using one of two
nearby tangents, since the binary entropy is strictly
concave. At grades tending to fraction \(1/3\), the
empirical frequencies of any fixed finite bit patterns
approach their iid values, with exponentially small
weighted exceptions at any fixed tolerance, by (3)–(4)
of that reference. This entails the same exponential
statement for aligned clock frequencies. Otherwise by
increasing a finite pattern list and decreasing tolerances
one obtains words with overlapping empirical limit the
Bernoulli law but the wrong aligned frequency. Every
aligned limit is invariant by a b-step shift, and the
average of its b shifts equals the Bernoulli law.
Ergodicity of that law for the b-step shift forces
equality of all the aligned limits. These assertions
hold also for negative terminals by trit legality.
Taking h sufficiently small relative to t preserves
a fixed positive deviation in the preceding part.
The exponentially decreasing bound at larger h and
a sum over all splits prove the first assertion.

To obtain (6), use the actual successive strict records
of D in the full word, including its two ends. A piece
between successive records of length l has scale in
\((0,1]\), and the weighted number into any terminal
is \(O(2^{-c_1 l})\) with \(c_1>0\). This follows
from the elementary tail estimate of Ladders (1).
Remove all such pieces whose interiors contain any
partition boundary. The remaining portion inside each
partition interval is a consecutive string of whole
pieces, possibly empty. It is a record word and has
at most polynomial total weight by the bound for F.
If a selected interval loses at most a sufficiently
small fraction of its length, its remaining string has
a fixed positive frequency deviation at the inherited
block alignment, for all large interval lengths. Then
the first assertion gives an exponential bound there.
In the other selected intervals use half of the
exponential payment on removed pieces. These losses
add without double counting since the original intervals
were disjoint. Bounded lengths are absorbed by the log
overhead. For precision when summing the removed pieces,
assign each to the first partition boundary in its
interior. Given that boundary and length l there are
at most l possible positions for its entrance. The
remaining half of the exponential payment makes the sum
over all these choices bounded by a constant per boundary,
including the option that no piece is assigned there.
For each consistent list the reverse order count multiplies
upper bounds, since later words fix the next terminal.
This proves (6).

## 4. The two entropy bounds under failure

Suppose (2) fails. By (3)–(5), pass to a sequence where
the expectation in (5) is at least \(n^{-C}\) for a
fixed C. Give the clock string law proportional to
its reference probability times \(\min(A,B')\).
Write \(D_n\) for its divergence from \(\pi^n\).
Conditional on the clocks, sample a lift with
probabilities proportional to the nonnegative summands
of \(B'\), including the choice of the initial one-bit
label. Write \(\mathcal H=H(\text{labels}\mid\text{clocks})\)
and \(J\) for the number of nonzero labels, including
that initial label, with \(B=\mathbb E J\). The elementary
variational identity for a finite positive sum gives
\[
   \mathcal H-D_n+
      \mathbb E\sum_{i<n}\log|\Phi_{t_i}(x_{i+1})|
              +\mathbb E\log|\widehat\nu(v/Q)|
                                  \ge -O(\log(n+2)) .             \tag{7}
\]
All expectations from now on use these sampled laws.
The measure \(\nu\) has polynomial mass by (1),
so the last term is bounded above by \(O(\log(n+2))\).

The summation and preliminary estimates of Clocks §2
and [Gaps (3),(11)][gaps] show
\[
 \log(n+2)=o(B),\quad K=O(B),\qquad
                 \mathbb E\sum_{\rm items}\log(1+h)=O(B),        \tag{8}
\]
where an item is a jump and its h subsequent zero
labels. Here K denotes the sum of the causal clock
divergences conditioned on all past clocks and labels,
as in Gaps. To spell this out, the chain rule gives
\(\mathcal H-D_n=\sum\mathbb E H_i-K\), including the
initial label entropy in the sum, with \(H_i\) the
causal label entropy after the current clock. By (7)
and Gaps (11), \(K=O(B+\log(n+2))\). The explicit
first label has bounded choices and starts the ordinary
clocks at \(\pm1/3\), so the argument of Gaps starts
at this first nonzero phase with no change except
bounded constants. In fact there is the stronger estimate
\[
                          B\gg (\log(n+2))^2.                    \tag{8a}
\]
At a regular gap with h zeros after a jump at date j,
\[
                  \sum_{\rm gap}\log(M/Q_{t_i})\ge c h
\]
for a fixed \(c>0\). The phase after the jump has
absolute value at least \(3^{-1-b(j+1)}\), taking the
extra first date to be \(j=-1\). Indeed it is nonzero
by the initial nonzero label and coprimality, and its
trit denominator divides the product so far. During
the zeros this absolute value grows by at least
\(2^{ch}\), so \(h\le C(j+2)\). Consequently the
increase in \(\log^2(t+3)\) across this item from
\(t=j\) to \(t=j+h+1\) is \(O(\log(h+2))\). This
follows from the derivative bound
\(O(\log(j+3)/(j+3))\) and monotonicity of
\(\log u/u\) for \(u\ge3\). On an irregular gap use
the trivial bound \(O(1+h)\). By Gaps (6) the expected
total irregular length is \(O(B+K)\). Thus telescoping
and Gaps (3) give \(\log^2(n+2)\ll B+K+\log(n+2)\),
proving (8a) and (8). This step uses no minimum-jump
Subspace Theorem estimate. The cuts used later have
their own analytical inputs.

Independently of the lift given the clocks, sample one
actual inverse word from A, including its branch choice
(plus or minus), with probabilities proportional to its
contribution. Let W denote this full word with its
branch. The ordinary clock string is determined by W.
Let e be the number of even departures in W. The
contribution to A from each such word at the given
clock is exactly \(a^e/\pi^n(\text{clock string})\).
Indeed the trit density of an individual affine branch
multiplies by three per odd step on the legal trit
class, cancelling its Bernoulli factor \(1/3\).
The initial bit in the plus branch was left independent.
The word W uses the retained m-step suffix and is a
record by the proof of (3). The same variational identity
with A gives
\[
                       H(W)-\lambda\mathbb E e
                                  \ge -O(\log(n+2)).             \tag{9}
\]
In detail both \(\mathbb E\log A-D_n\) and
\(\mathbb E\log B'-D_n\) are at least
\(\log\mathbb E_{\pi^n}\min(A,B')\), and the clock
entropy combines with the conditional word entropy
to give \(H(W)\). No estimate on the frequency of
exceptional clocks under the actual inverse word law
is being assumed.

## 5. Entropy of the sampled frequencies

We claim
\[
                   \mathcal H+6\mathbb E\log|\widehat\nu(v/Q)|
                                                    \le o(B)      \tag{10}
\]
in the sense of a nonpositive normalized upper limit.
For this estimate we use the full subpolynomial
hypothesis (1).

Work on a subsequence attaining that upper limit.
Choose a slowly increasing cutoff as in [Jitter §1](JITTER.md),
using (8). Supply the zones and their prescribed
zero-label intervals there. Their encoding costs
\(o(B)\) bits. They are clusters for
[Dual §§1–2](../bands/DUAL.md), including its bound (3)
by Jitter (4). The original item laws on the remaining
items have uniformly integrable log length, in the
precise sense of Dual (2). Take the subsequence of
Dual. For arbitrary \(\eta>0\) we obtain a fixed constant
\(C_\eta\) for the following procedure, independent of
the desired bound \(\eta'>0\) on the expected number
of intervals divided by B.

Supply the additional intervals, positions and label
strings of Dual §2, including the free zero intervals.
Use sufficient slack in the two parameters and a
sufficiently large threshold H there. Write Z for the
complete information consisting of all prescribed
positions and their prescribed labels, across the two
steps of this construction. We have
\[
    H(Z)\le\eta B,\qquad \mathbb E l\le\eta' B,\qquad
            \mathbb E\log(Q/|P|)\le C_\eta B,                    \tag{11}
\]
for all sufficiently large n. Here l is the number
of disjoint intervals in the combined list and P is
the box progression of [Restrict §2](RESTRICT.md).
The last bound is Dual (5),(10). It is important there
to bound the auxiliary count without requiring its
labels to have the original jump locations. Also
\[
                \mathbb E\sum_j\log(1+b|I_j|)=O(B)
\]
uniformly in the parameters. For the single-gap
intervals use (8), and for whole strings of items
bound the log of one plus the total length by the
sum of logs of one plus the individual lengths.
The fixed b introduces only a fixed factor.

Given the clocks and Z, the sampled frequency belongs
to the set E of [Weighted (9)](WEIGHTED.md) and determines
all lift labels. The first-bit convention causes no
change in that test or in the positive kernel,
as explained after (5). Using the entropy variational
bound with weights \(|\widehat\nu(v/Q)|^6\) gives
\[
 \begin{split}
 \mathcal H+6\mathbb E\log|\widehat\nu(v/Q)|
 &\le H(Z)+\mathbb E\log\sum_{v\in E}|\widehat\nu(v/Q)|^6\\
 &\le \eta B+\epsilon(C_\eta+O(1))B
                    +C'_\epsilon(1+\eta'B+\log(m+2)).
 \end{split}
\]
Take \(\eta\) small, then \(\epsilon\) small depending on
\(\eta\), then \(\eta'\) small depending on both. This
proves (10).

## 6. Recovering typical clocks from the actual words

Combining (7),(8),(10), multiplying by \(6/5\), and
dropping an additional nonpositive divergence term gives
\[
        \mathcal H-D_n+(3/5)\mathbb E\sum_{i<n}
                        \log(f_{t_i}s_{t_i})(x_{i+1})\ge-o(B).
                                                                   \tag{12}
\]
We use the retained and marked pieces of
[Clocks §2][clocks] on this law. They can be chosen
afresh, independently of the choices used in (10).
That argument requires \(D_n=O(B)\) rather than
\(o(B)\), which is why we use its modification of
[Cuts](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md).
As in Clocks, form a limiting stationary **item**
probability, using a random jump with paths counted
with multiplicity and the normalization B. Both marked
and retained flags are constant in each limiting
component. On each component sum counting measure on
the dates of the current item. This gives the invariant
date tower of total mass R, the component mean item
length, possibly infinite.

We show that on each **retained** component with
\(R<\infty\), apart from a null collection of components,
the one-clock law on the date tower normalized to
probability is \(\pi\). For this step, use (9) as
well as (6).

Partition each retained stretch into blocks of k
consecutive items as in Clocks §3, giving all physical
lengths and taking at most two end fragments per stretch.
Keep each marked piece of Cuts as a single interval.
Take a common offset in item order modulo k. Each
choice is allowed. In the iterated limit n first, then
k, the entropy cost of this partition divided by B
tends to zero. Moreover the expected sum of
\(\log(2+u)\) over the physical lengths u in the
partition, divided by B, tends to zero. For the
marked pieces this is Cuts (6), since their lengths
are at most a fourth power of the last gap length.
On the retained pieces use Cuts (10), specifically its
bound for the expected log lengths themselves from
the uniform integrability of the retained log gaps.
Both facts persist under \(D_n=O(B)\), as in Clocks
§§2–3. Units of b physical bits per ordinary clock
cost a bounded additive constant per interval.
The final m steps cost \(O(\log(m+2))\). Give the
branch choice in W, and add or omit the single
initial bit from the first relevant interval, which
alters the summed costs by \(O(\log(n+2))\).
Discard blocks touching that first position from
the following tests.

Choose a fixed \(R_*<\infty\) and a positive tolerance
for atypicality. For each full retained k-item block
of clock length at most \(R_* k\), supply one flag
for the test whether the empirical clock distribution
is atypical. The flag cost is \(O(B/k)\). Conditional
on the supplied data, apply the entropy variational
inequality to W using (6), with the flagged atypical
blocks as selected intervals. All words in the
conditional support obey those tests since their
clock strings agree with the corresponding samples.
The upper bound uses only this support condition.
By (9) and the stated costs, the expected sum of
physical lengths of the selected intervals divided
by B tends to zero in the iterated limit. The partition
data need not be determined by W, since their entropy
was supplied in the bound.

Average over the k offsets. Each k-item window of
consecutive retained items is counted once, up to the
initial boundary. Its contribution after the offset
average is its physical length divided by k times
the test indicator and the length cutoff. For fixed
k the test uses a finite window of the discrete
item data and the contribution is bounded in terms
of \(R_*\). Thus this expectation passes to the
stationary item limit. By the probability ergodic
theorem there, on a finite retained component with
\(R<R_*\), the length per item in clock units tends
to R and the empirical clock law tends to its one-date
marginal on the normalized tower. Fatou's lemma
therefore excludes every strict tolerance violation
apart from a null collection. Increase \(R_*\) and
decrease the tolerance through countable sets to
prove the claim.

## 7. The final contradiction

For completeness we identify the pressure inequalities
used to contradict (12). Apply [Clocks §2][clocks] and
the endpoint argument of [Masks §2][masks] to the
continuous powered masks \((f_t s_t)^{3/5}\), with
coefficient one on \(D_n\). Their preliminary and
limiting argument uses (8) and that the log masks
are nonpositive. In their notation the limiting
date tower with measure \(\mathfrak m\), integrated
over the item components, satisfies
\[
  0\le \int\big[1_{\mathrm{retained}}h_0-k_0+
              (3/5)\log(f_{t_0}s_{t_0})(x_1)\big]d\mathfrak m.  \tag{13}
\]
Here \(h_0\) is the causal conditional label entropy
given the past, current phase, flag and current clock,
and \(k_0\) is the clock divergence given the past,
current phase and flag. Both are integrable.
The first one-bit convention has no effect on this
limit. It adds at most one item at the left boundary
and bounded initial entropy. Equivalently run the cut
argument with that item, which is allowed by the
same fixed first-phase convention as in (8).
This is the only change to the path equations used
in the limit.

On an infinite retained component, the integral of
\(h_0-k_0\) is nonpositive by [Pressure §5][pressure]
and Clocked. On a marked component the positive
entropy term is absent and the other terms are
nonpositive. For a finite retained component, use
the finite-component inequality of Masks §2 for
power \(3/5\) and the clock marginal just proved.
The component average of
\(h_0-k_0+(3/5)\log f_{t_0}(x_1)\) is bounded above by
\[
            \big(\mathbb E_\pi\log Q_t-
                          (3/5)\mathbb E_\pi\log d_t\big)_+=0
\]
by (4). The inequality uses only this one-symbol
law, not independence of the limiting clocks.

In each case equality is impossible by the recurring
swap test of Clocks §4. On retained components the
mixed pair clock has positive limiting frequency,
by §6 at finite mass and by the finite integrated
clock divergence at infinite mass. On marked components
equality would force zero clock divergence and hence
the same occurrence assertion. Vanishing log swap
cost at all its occurrences makes the next phase
dyadic infinitely often. The equations propagate
dyadic phases backwards, and their orders decrease
going forwards until all later phases and labels
are zero. This contradicts recurrence of the jumps.
Every component thus contributes strictly negatively
to (13), with positive part integrable. The resulting
contradiction proves (2) under (1).

[clocks]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[gaps]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[cuts]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[pressure]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[finite]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[clocked]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md
[record]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md
[atoms]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ATOMS.md
[masks]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/MASKS.md
