# Hankel disagreement and the first return of exceptional starts

**21 December 2026 · PROPOSED · Collatz remains open.** All maps here use the positive shortcut $T(2u)=u$, $T(2u+1)=3u+2$. The bit in the Hankel matrix records eventual arrival at 1. We do not assert the quarter-power improvement. The results outside the two Lean files are paper arguments for review.

## What to read first

* [COPY](COPY.md) computes the exact leading coefficient for the full overlapping width-16 construction from the repository's draft fixed-shift law. It excludes cancellation by any fixed-width real zero-sum filter. The constant is proportional to $p(1-p)$, where $p$ is the natural density reaching 1.
* [QUADRATIC](QUADRATIC.md) localizes exact affine rank over every field to blocks of length $O(d^2)$ for order $d$, using one low adjacent disagreement. [DECIMATE](DECIMATE.md) gives the shorter proof with cubic cost and explains the count of blocks from the disagreement asymptotic. Both work with arbitrarily changing fields and taps. The binary decoder in the external work has better scaling in its own field.
* [TRACE](TRACE.md) corrects the periodic inverse row at each depth. The harmonic mass on one period grows with an elementary explicit slope in units of its mean. With the stated manuscript inputs, its split at the two cycle entries recovers exactly the variance in COPY. This keeps both divergence and additional cycles in the calculation.
* [ORIGINS](ORIGINS.md) isolates a sparse set $K$ of positive starts having at least 63.09% odd departures in **every** prefix. Its clipped trit trace has an elementary power bound on the contribution of large starts. The comparison of reciprocal mass with failure density in §4 is source-qualified. The equivalence of trace extinction to convergence does not need that comparison.
* [LADDER §4](LADDER.md#4-amplifying-the-separation-without-a-fresh-input-assumption) is the outstanding attack. A failure forces a fixed finite nonnegative trit test to have expectation above $0.996$ on $K$ weighted by $1/x$, despite uniform trit mean below $4.5\cdot10^{-12}$. The proof iterates a return identity on the actual weights. It does **not** give a bound on their correlation with the test.
* [PRESSURE](PRESSURE.md) records a simpler one-trit approach, its finite enclosure, and the reason deleting all small starts can give a misleading answer.

### Specific open estimate

For the operator $P_N$ in LADDER let $G_N=P_N^{100}1$. Write $K_t$ for the first $t$ prefix tests. A sufficient target, using no density hypothesis, is
$$
    \liminf_{t\to\infty}
      \sum_{\substack{1\le x<2^t\\x\in K_t}}\frac{G_N(x)-1/2}{x}\le0
               \quad\text{for arbitrarily large fixed }N .
$$
By [LADDER §5](LADDER.md#5-one-explicit-finite-test), a **single** choice $N=64,000,000$ suffices. The smaller test cutting off the total length at that same number works as well. The cutoff is explicit and impractically large.

No bound on the length of the transient of an arbitrary start is assumed. The exponent in the large-start bound pays for removing the upper tail at a fixed cutoff. It gives no decay for a single fixed origin. The trit test is a function of $x$ whose values can exceed one. Substituting its uniform average into the displayed sum would be the missing argument.

## Dependency and verification boundaries

External rigidity and related comparisons are pinned to [antoshashakov/collatz-atg at 8754722b83eb2c9cbaa24c2035f3af4174859690](https://github.com/antoshashakov/collatz-atg/tree/8754722b83eb2c9cbaa24c2035f3af4174859690). No source files from that project are vendored here. COPY and the individual notes link to frozen source paths and claim numbers, in particular PR 251 at cf9f7e5d031bddf0421be739c2875e351c571cb2, PR 237 at efcae98dabea40e84f4e789d51dfd77a0c828f80, PR 250 at a3f79072713e6dcb5db169632efe0a3376f75fdb and PR 248 at b352f7e78bb61331ebe6f831968a3d899f47403c. We do not certify those drafts or their imported analytic inputs.

[Pressure.lean](Pressure.lean) checks the finite weighted inequality and reduction with a cofinal recurrence hypothesis. [Origins.lean](Origins.lean) checks the all-prefix reduction, including its finite descent and numerical threshold certificates. Both use Lean 4.24.0 with Std alone. The reductions use only propext, Classical.choice and Quot.sound. Neither supplies its remaining hypothesis. Neither checks the asymptotics, rank proof, trit transfer or the C++ calculation.

## Reproduction

In this directory with Python 3.12, Lean 4.24.0 and GCC 14, run

~~~sh
python -B check.py
python -B trace.py
python -B origins.py
python -B quadratic.py
python -B ladder.py
lean Pressure.lean
lean Origins.lean
g++ -std=c++17 -Wall -Wextra -Wconversion -O3 pressure.cpp -o /tmp/collatz-pressure
/tmp/collatz-pressure 20 512 > /tmp/collatz-quick.csv
~~~

The larger run used for PRESSURE §4 and ORIGINS (5) needs a little over 2 GiB of memory. The small run does not verify these bounds.

~~~sh
/tmp/collatz-pressure 30 1024 > /tmp/collatz-full.csv
sha256sum /tmp/collatz-full.csv
~~~

Expected full CSV SHA-256 is f4b6fdb4869ebe1a0dcf0c3e3597eeef7839292ca39ccfddf565c5f131180b88. A zero lower mass at date 615 certifies clearance through $2^{30}$ because each retained integer weight there is positive. The first 137 dates pass the relative pressure test including the upper estimate on the omitted infinite tail. The horizon is finite. All replays and their individual coverage are described in the corresponding notes.
