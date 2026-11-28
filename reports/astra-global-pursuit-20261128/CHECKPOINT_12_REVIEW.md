# Checkpoint 12: one ladder target and ordinary repayment

**28 November 2026. Active research through 21:31:15 UTC. No complete
Collatz proof is claimed.** The coordinator read and independently
reconstructed the arguments below. This is a written mathematical
review, with finite replays separated from infinite deductions.

## A sufficient ladder inequality for both kinds of failure

Author commit `67aa653b781037b307f8dbdc85b46de353061d37` adds
`wild/CYCLE_LADDER_THRESHOLD.md` and extends the exact ladder control.

For the raw shortcut map, define the time-indexed imbalance
`W_t=2Q_t-t`. On a path with `W_t` tending to positive infinity, the
last visits to consecutive imbalance levels delimit a leading odd
step followed by a Dyck word. If that word has length `2h`, its
homogeneous gain is `(3/2)(3/4)^h`. The coordinator checked that
`min(h,4)` is decided by at most seven reversed parity decisions,
although finding the actual last-exit dates uses the full future.

Escape makes the homogeneous gain tend to infinity. Its ladder
averages therefore have upper limit at most
`log(3/2)/log(4/3) < 141/100`. The integer comparison is
`2^382>3^241`. This is a deterministic statement along the actual
path, not a claim of independent parity bits.

For a nonstandard positive cycle with raw period `S`, odd count `q`
and minimum odd value `m`, the actual cycle product gives
`a=S/q <= log_2(3+1/m)`. Its time cover gains `J=2q-S>0` imbalance
levels per lap. On that cover the last exits obey
`tau_(i+J)=tau_i+S`; hence the exact mean of `h` is
`(S-q)/(2q-S)=(a-1)/(2-a)`. A physical cycle vertex cannot be assigned
a single global imbalance in this argument. No escape precursor-flow
law is imported onto the cycle.

All 2,411 odd starts through 4,821 reach one in at most 150 raw
shortcut steps in the independent finite replay. Thus a nonstandard
minimum is at least 4,823. The exact integer comparison
`(3*4823+1)^241 < 2^382*4823^241` makes even the unclipped cycle mean
strictly less than `141/100`. Bounded ordinary trajectories repeat;
an unbounded nonrepeating ordinary trajectory visits each finite
set only finitely often and therefore tends to infinity. These are
the two failure types.

Consequently the proposed universal lower bound

    limsup_N average_(i<N) min(h_i,4) >= 141/100

on every positive ordinary ascending ladder would prove the complete
conjecture. **That lower bound remains unproved.** The Haar mean is
`187/128`, but it has not been identified with the deterministic
moving ladder average. The signed fixed point at minus one and the
negative three-cycle supply exact low-average calibrations, so a
successful comparison must use positive ordinary information.

The ladder checker again returned 6,918 first-passage words and
13,836 positive ordinary endpoints. Its added cycle comparisons and
small-start computation agreed in normal and optimized Python.

## A normalized improvement must repay on the actual orbit

Author commit `32735c7fa86b269f1b111b4d71a7a516c1d2b9ae` supplies
`arithmetic/CYCLIC_OPTIMIZER_CLOCKS.md`; author commit
`845abc5776860d5161da2753cbc11b1cc7862e8b` extends its finite control.

For synchronously merging odd sources `v,n`, the coordinator
rederived the remaining clock difference `a_i` and the normalized
physical difference `D_i=2^(-a_i) U^i(v)-U^i(n)`. Their exact
recurrence is

    D_(i+1)=2^(-e(U^i n)) (3D_i+2^(-a_i)-1).

If `D_i<0` while `a_i>=0`, the next difference stays strictly
negative. At the common endpoint both differences vanish. Hence
an initial strict improvement with positive clock excess must cross
to `a_i<0` strictly before merger, while still negative. The integer
`2^(-a_i) U^i(v)` is then a smaller ordinary member of the balanced
class of `U^i(n)`. Initial nonpositive clock excess already gives
such a smaller ordinary member.

This is a genuine integer repayment, but it can occur at a later
site larger than the original start. For `n=19,v=37`, repayment is
`28<29`; it is not a descent below 19. If every future site were
least in its balanced class, each would instead be its own permanent
intercept optimizer, with native valuations at most four. The crest
exclusion uses the previously proved counted-crest theorem, including
its exception bound; it is not a new all-start assertion.

On a genuine cycle, let `u_i` be the permanent unit optimizer of
each synchronous phase and retain its stabilized clock offset `a_i`.
The effective exponents are `e_i*=f_i+a_i-a_(i+1)` and sum to the
actual cycle total `S`. Testing the native successor and all unit
parents gives the strict positive interval

    0 < 2^(f_i) r_(i+1)-3r_i <= 2^(-a_i),  r_i=2^(-a_i)u_i.

Integrality and parity leave exactly a native edge with exponent
one through four, or a switch `e_i*=-k` with
`u_(i+1)=3*2^k*u_i+d`, `0<d<2^k`, `gcd(d,6)=1`. Every switch has
a strict normalized improvement on actual synchronously merging
integer rows and therefore the repayment just proved. The switch
count is at most `floor((4q-S)/5)`, so more than half the edges are
native. The coordinator also checked the logarithmic winding
identity and the negative affine increments after moving all rows
one actual odd step.

These local rules do not by themselves establish a new cycle or a
smaller starting phase. The displayed spurious circuit
`7,43,65,49,37,7` belongs entirely to the known basin. The permanent
optimizer and true phase requirements remain essential.

The exact control agrees in normal and optimized Python: 52 direct
rooted maxima, 543 native transitions, 17 switches, 833 unit lifts,
549 strict improvements and 127 deferred ordinary repayments.

## Why the exact optimizer language needs more than finite state

Author commit `4fdb8f6c` supplies `arithmetic/OPTIMIZER_LANGUAGE.md`.
An input includes the initial ternary unit and a finite word of
positive odd exponents. Acceptance tests whether the initial source
maximizes the inverse intercept at every prefix endpoint. The
coordinator checked that this is independent of the positive
ordinary lift: each endpoint residue modulo `3^(i+1)` is fixed by
the initial trit and exponent prefix, which determines all legal
unit inverse words at that depth.

Appending enough exponents one to any prescribed finite word gives
a periodic affine fixed point in negative rationals. Its common
reduced denominator `Q` is prime to six. The signed raw dynamics on
positive numerator magnitudes is `a/2` or `(3a-Q)/2`. The proof
explicitly supplies the needed signed simple-path product bound;
it does not invoke the positive `3n+1` bound without modification.

At depth `t=ceil(log_2 X)`, parity words with at most `3t/5` odd
symbols have `O_Q(3^(3t/5)+(3/2)^t)` possible image values, while the
other words number `O(2^(H_2(3/5)t))`. Both exponents relative to X
are strictly below one. On a simple trajectory their images are
distinct, apart from a final t-site segment. Dyadic summation then
bounds the reciprocal sum, hence the signed multiplicative product,
uniformly on every such incoming segment. The finitely many
numerators near `Q/3` cause only a Q-dependent constant.

The cycle product is greater than one, so a competitor beating a
cycle phase can have only bounded first-entry depth. The existing
finite inverse-intercept cap then supplies a permanent optimizer
in the rational negative component. Its future repeats the chosen
word. Every finite prefix and all its finite optimizer tests transfer
by binary/ternary congruences to positive ordinary integers. Thus
every finite exponent word occurs arbitrarily late inside accepted
ordinary inputs.

For a finite deterministic recognizer, prefix closure and this full
factor property force a live state accepting every continuation over
each finite alphabet. A repeated state as the alphabet grows then
accepts every finite exponent continuation. To contradict this with
an actual positive source, choose the endpoint
`y=(4^j-1)/3` in the required ternary residue and reverse the fixed
accepted prefix. The valuation identity for powers of four supplies
arbitrarily large j. The resulting source is positive, is not one,
and reaches one. It cannot be a permanent optimizer because the
known basin has only optimizer one. The same argument applies to
a bit recognizer by composing its transitions into gaps.

This excludes exact finite-state recognition of this specific
language, even with the initial trit. It does not exclude arithmetic
proofs with unbounded state, sufficient certificates, or global
positive-source arguments. The research has pivoted onward.

## Outside proof audit and local Lean receipt

The separate [bounded-clock audit](EXTERNAL_BOUNDED_CLOCK_AUDIT.md)
pins the complete outside source and reproduces its exact map and
counter. One explicit axiom in AIDoctrine/CollatzLayerA asserts a
bounded clock with at most 44 odd inputs and at least 71 even inputs.
The actual positive integer `2^101-1` refutes this premise at every
clock through 200. The map there is the unaccelerated `3n+1` map;
it is deliberately not confused with the shortcut clock above.

The coordinator compiled the independent Std-only Lean certificate
locally with Lean 4.34.1 and warnings as errors. The two finite roots
have no axioms, and the logical refutation uses only `propext` and
`Quot.sound`. Kernel `decide`, rather than `native_decide`, checks
the finite arithmetic. The full receipt records source hashes and
compiler output. The independent integer replay checks 201 clocks.

There are now sixteen displayed locally compiled roots in this
pass: thirteen earlier roots and these three. The new formal result
refutes the outside bounded-clock axiom; it does not refute Collatz
or formalize the new infinite ladder and optimizer arguments. The
outside bundle's compilation claim was not replayed locally.

## Continuation

The three Astra 6.2 Ultra agents continue global work. The present
common target is a positive ordinary mechanism for the moving
ladder law, with the normalized optimizer repayment supplying a
separate direct arithmetic route. No fixed-root probability limit
is treated as uniform at moving roots, and no finite residue model
is substituted for a positive ordinary trajectory.
