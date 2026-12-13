# Moving rational slopes on a shared binary input

**PROPOSED written theorem.** Section 2 uses the stationary classification
cited below. Section 5 gives a separate proof from empirical word
frequencies.
The map is \(T(x)=(3^e x+e)/2\), where \(e=x\bmod 2\).
Here it acts on \(\mathbb Z_2\), and \(Q_j\) counts the first j odd departures.
All the finite tests use only sufficiently many actual binary digits.
The calculation protecting against long waits in §1 is elementary.

Let \(h\to\infty\), and take any fixed finite number of arms
\[
                    x_i=c_i w+d_i.
\]
Here \(w\) has Haar probability on \(\mathbb Z_2\),
\(d_i\in\mathbb Z_2\) are arbitrary, and \(c_i\) are **signed** odd
integers, allowed to vary, with \(\log |c_i|=o(h)\).
Suppose \(c_i/c_j\notin3^{\mathbb Z}\) for every pair of different arms.
Then
\[
      \left((Q_h(x_i)-h/2)/\sqrt h\right)_i
                           \ \Longrightarrow\ N(0,I/4).                \tag{1}
\]
In the proof, "odd" on a rational means a unit at 2. The excluded group
contains only positive rationals.

[PR230, JOINT §1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md)
proves a version for fixed positive odd multipliers times powers \(3^{O(\sqrt h)}\).
We allow exceptional congruences of precision \(o(h)\), potentially
much greater than \(\sqrt h\). Paying that precision on every return
of the difference walk may cost more than the whole observation time.

## 1. Recovering the last digits before a long wait

Take one pair and put \(\alpha=c_2/c_1\). A mismatch is a time when the
two departure bits differ. The integer level before date t is
\(s_t=Q_t(x_2)-Q_t(x_1)\). For integer s put
\[
                     v(s)=v_2(\alpha3^s-1)<\infty.
\]
Let \(R\) be a large integer and \(B\ge1\). For fixed s and
\(t\ge v=v(s)\), consider the event
\[
 s_t=s,\qquad T^t x_2\equiv T^t x_1\pmod {2^R}.                       \tag{2}
\]
The congruence is equivalent to equality of the next R parity bits,
by the parity bijection. If \(v\ge R\), then
\[
       \Pr((2))\le 2C B^{-1/2}
                       +(v+1)^2(2B+2)\,2^{-R}.                       \tag{3}
\]
The absolute C is independent of the slopes and offsets.

Indeed, condition on the lowest \(t-v\) bits of w. The current arms
are \(A_i z+D_i\), with \(z\) a fresh Haar tail, \(A_i=c_i3^{p_i}\)
where \(p_i\) is the grade so far, and \(D_i\in\mathbb Z_2\).
Write \(z=u+2^v Z\), \(0\le u<2^v\). Over the next v steps let the
grades be \(q_i\), and let \(C_i\) be the integer carries in
\(2^v T^v y=3^{q_i}y+C_i\). Given the conditioned prefix, each
individual arm has fair independent parity bits. Its real error
\(C_i/2^v\) is nonnegative with square-root moment at most C, since
the error starts at zero and updates as \((3^e R'+e)/2\), with
\(\tfrac12(2^{-1/2}+(3/2)^{1/2})<1\) as the coefficient for the square-root
moment. Discard either error above B at the stated probability cost.

For fixed \(q_1,q_2\) giving the required level, the coefficient
\[
             H=(3^{q_2}A_2-3^{q_1}A_1)/2^v
\]
is odd. The state difference is
\[
     H(u+2^vZ)+(3^{q_2}D_2-3^{q_1}D_1+C_2-C_1)/2^v.                  \tag{4}
\]
The last quotient is integral at 2, because the difference and
first term are. Thus the ordinary integer \(C_2-C_1\) lies in one
fixed class modulo \(2^v\) and in \([-B2^v,B2^v]\), giving at most
\(2B+2\) values. For each value the congruence in (2) determines
u modulo \(2^R\). The variable u was uniform **before** choosing the
grades or errors. Taking their union bound gives (3).

If \(v<R\), condition instead on all t bits. The difference at t is
an affine function of the unread tail with coefficient of valuation v,
so on \(s_t=s\) the conditional probability of the congruence is at
most \(2^{v-R}\). We will use (3) with a shorter test when v is close
to R.

### A useful uniform version and its boundary

For a fixed t, s and \(r\ge1\) with \(t\ge v(s)\), the probability of
level s and \(2r\) consecutive matching bits starting at t is
\(O((v(s)+1)^2 2^{-r/3})\). Use the preceding conditional bound for
\(v<r\), and (3) with \(R=r,\ B=2^{2r/3}\) otherwise. This proves
exponential decay in the required common run length **after** the
precision \(v(s)\) is available. Before that time a uniform version
is false. At date 0 the inputs \(w,(1+2^v)w\) agree for v bits with
certainty. More generally, the proof works at nonzero levels for
equal slopes whenever \(v(s)<\infty\). It cannot be used at a genuine
slope equality.

## 2. Removing the stationary atom

We use the compact pair kernel and its stationary classification in
[PR214, INDEPENDENT_MULTIPLIER_PATHS](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/literature/INDEPENDENT_MULTIPLIER_PATHS.md#the-compact-pair-kernel-for-an-odd-unit-slope),
including the cited Leen input. The first current arm is a fresh
binary base conditional on the past. The second is \(\alpha3^s\)
times the first plus D. On exposing first-arm bit e, set
\(e'=(e+D)\bmod2\). The next pair satisfies
\[
          s'=s+e'-e,\qquad 2D'=3^{e'}D+e'-e\alpha3^{s'}.               \tag{5}
\]
Regard s and D as binary integers. Take any subsequence along which
\(\alpha\to\alpha_*\) in \(\mathbb Z_2^\times\). The transition
operators on continuous tests converge uniformly, by joint continuity
and compactness. Each subsequential weak limit in law of the random
occupation probabilities through time h is almost surely stationary
for the kernel at \(\alpha_*\). Indeed test the telescoping difference
against a countable dense set of continuous functions, using the
vanishing normalized second moments of bounded martingale differences.

By PR214 the stationary law must be product Haar, except for possible
mass at \((s_*,0)\) where \(\alpha_*3^{s_*}=1\). Suppose such a level
exists. We show that even its first coordinate receives no atom. This
is needed also when the limiting multiplier is 1.

Between successive mismatches the level stays fixed. Conditional on
the state entering s, the duration including the next mismatch has
tail at duration \(>l\) bounded by \(2^{-(l-v(s))_+}\), by the
fresh affine congruence. Hence it is finite almost surely, with
conditional expectation at most \(v(s)+2\). At a mismatch the fresh bit
chooses either direction fairly, so the levels at successive visits
form a simple symmetric walk starting at zero, counting repeated visits.
There are at most h visits begun before date h. The expected visit
count to each level through the first h visits is \(O(\sqrt h)\)
by the elementary binomial local bound. With probability \(1-O(M^{-2})\)
all these levels lie in \([-M\sqrt h,M\sqrt h]\), by the martingale
maximal inequality.

Fix M and restrict to levels in this range. Their maximal valuation
\(V_h\) is \(o(h)\), since \(3^s c_2-c_1\), with powers cleared for
negative s, is a nonzero integer of log magnitude \(o(h)\).
At any precision \(j\ge3\), all levels with \(v(s)\ge j\) are in
one class modulo \(2^{j-2}\) if present. This follows by division
of the congruences and the order of 3 modulo \(2^j\).
In particular there is at most one level with
\(v(s)>J=\lceil3\log_2(h+2)\rceil\) for all large h.

Fix \(a\ge1\). For all levels other than this possible exceptional one,
summing the tail layers gives
\[
 \sum_{\substack{|s|\le M\sqrt h,\ s\equiv s_*\bmod 2^a\\v(s)\le J}}
       (v(s)+2)
       \ll_M (a+1)2^{-a}\sqrt h+J+a.
\]
Indeed for \(j\le a+2\) count the entire tested class, and above that
count at most \(1+2M\sqrt h/2^{j-2}\) points per layer.
Multiplying by the expected visit bound controls the expected total
duration there. We charge whole visits conditional on their incoming
states and do not condition their durations on future directions.

For the exceptional level discard the first \(V_h\) **dates**, at
cost \(o(h)\). By §1 with \(r=\lceil30\log_2(h+2)\rceil\) and a union
over t, with probability \(1-o(1)\) every later run at this level has
length at most \(2r+1\), including any remainder of an earlier visit.
Its expected total time through h after the discard is therefore
\(O(\sqrt h\log h)+o(h)\). The bound charges the bad event at most h.

Divide occupations by h, then take the scale limit, \(a\to\infty\)
and \(M\to\infty\), in that order. The residue-class tests are clopen,
so their expectations pass to the limit. The expected limiting mass
at the exceptional point is zero. This proves convergence in probability
of the empirical law to product Haar, including for moving multipliers
and arbitrary incoming offsets. For the ratio \(-1\) specifically,
\(-3^s\) is 5 or 7 modulo 8, so no exceptional point can occur at all.

## 3. From the pair to a vector

All centered bit increments are martingale differences relative to
the bits of w. Their conditional variances are \(1/4\). The conditional
covariance of a pair is \((-1)^D/4\) using (5), and its average tends
to zero in probability by §2. The bounded-increment martingale central
limit theorem and linear combinations give (1).

We will also need the following version for vector inputs. Let w have
independent Haar entries, let the integer row vectors \(c_i\) have
maximum norm at most \(\exp(o(h))\), each with an odd entry, and
assume no two are related by multiplication by an element of
\(3^{\mathbb Z}\). Then (1) holds for \(x_i=c_i\cdot w+d_i\).

In fact at every step each bit is an affine function over the binary
field of that date's fresh vector of bits, with linear part the row
modulo 2. For rationally proportional rows take the common primitive
integer row as a single Haar input and use §2. The resulting bracket
test depends on the two parity histories, so it has the same law under
the vector input. For nonproportional rows, take a nonzero two-column
minor and let b be its valuation at 2, necessarily \(o(h)\). Their
joint image contains \(2^b\mathbb Z_2^2\) by the adjugate identity.
Thus conditional on their two residues through b bits their higher
input bits are independent Haar. By the parity bijection the two
higher parity tapes are independent fair tapes in that conditional
law. The observed average product of centered bits tends to zero in
probability. Its difference from the average conditional covariance
under the original vector filtration is a normalized sum of bounded
martingale differences. This gives the required bracket for every
pair and proves the vector version. No independence of the original
vector of input arms is assumed.

## 4. Genuine equality far away

For (1) one may also allow a ratio \(c_i/c_j=3^{a_h}\)
on any subsequence on which
\[
                        |a_h|/\sqrt h\longrightarrow\infty .
\]
The same exception works in the vector version for two proportional
rows. Indeed for every fixed M and all sufficiently large h the level
of actual equality is outside \([-M\sqrt h,M\sqrt h]\). On this range
every valuation is finite and the proof of §2 applies unchanged up
to the first exit. If one wishes to define the first h directions in
advance, continue by independent fair directions after that exit.
No duration estimate is needed outside the range. The martingale
maximal inequality still costs \(O(M^{-2})\), and taking M large proves
the stated extension. This is uniform along sequences with arbitrary
mixtures of the original and extended hypotheses.

## 5. A second proof using the empirical word estimate

There is an alternative to the stationary classification input
of §2. In particular it suffices for the label arguments in
[CURVES](CURVES.md) and [PRIMES](PRIMES.md) to use the written
proof of [Joint words (1)](../probe/JOINT.md) at word length one,
using [Residence](../probe/RESIDENCE.md). Those arguments require
only the raw affine dynamics. Here are the details of the stopping
convention.

For a pair in (1), including the allowance in §4, take any fixed
\(M>0\) and stop just when \(|s_t|>M\sqrt h\), with the run
truncated at h. The finite valuations for \(|s|\le M\sqrt h\)
are bounded by \(V=o(h)\) by the nonzero numerator estimate in
§2, and for large h there is no exact equality in this range.
The probability of exit is \(O(M^{-2})\) since \(s_t\) itself is
a bounded-jump martingale with second moment at most h.

Joint words (1) applies to this stopped prefix. More explicitly,
apply Residence only to the sites before exit. The visit count
upper bound (3) there still uses at most the first h positions
of the padded walk. All retained finite valuations meet the bound
V. The deletion of V dates and subsequent recovery and packing
in Residence concern just the selected intervals, truncating at
exit if necessary. For Joint words §1 the retained indicator is
multiplied by the predictable test that no exit has occurred
by the given date. The class bounds still follow from the full
padded walk. The same predictable multiplier is allowed in the
martingale differences of Joint words §2. Thus for any fixed
positive tolerance the probability of deviation beyond that
tolerance **and no exit** tends to zero. Use the stopped word law
with the minimum proportion equal to one.

Let h grow, then M grow. The fraction of mismatches over the
original h dates tends in probability to one half. Given the
common binary prefix, the two signs at a date always agree or
always disagree. Consequently the average conditional covariance
of the two bits tends to zero, as needed in §3. Its vector
argument for nonproportional rows is unchanged. This proof
does not require uniqueness of a stationary law on the compact
space.
