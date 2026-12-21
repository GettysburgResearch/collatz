# Excess even departures, records and a one-bit change

**PROPOSED research, 20 December 2026.** The map is the positive shortcut $T(2v)=v,\ T(2v+1)=3v+2$. Use $S_t=t-2Q_t$, where $Q_t$ counts odd departures before date t. The octave is $[2^n,2^{n+1})$ with $k=\lfloor n/\mu\rfloor,\ \mu=1-\tfrac12\log_2 3$. No conclusion here resolves Collatz.

## One integer and the balanced-word question

1. [Record](RECORD.md) proves $\sup_{t\ge0} S_t=\max_{t\le k+3} S_t$ for **every** integer in the octave. The +3 is sharp. Every new strict maximum from date k onward is a first positive excess at state 1. The proof uses an exact 497-node inverse bound and elementary algebra.
2. [Barrier](BARRIER.md) extends the written renewal calculation to products of prefix-count tests. For example, the probability that **all** prefixes have at least as many odd as even departures is $\sqrt{2/(\pi k)}+O_\epsilon(n^{-3/2+\epsilon})$. Every fixed invariant label has its usual mean even on this rare population.
3. [Restricted bridge](BRIDGE.md) retains the [weighted central congruence](../signed/BRIDGE.md) limit after discarding all balanced words that violate that prefix test before the last r letters. Here $r\to\infty$ may be arbitrarily slow and $r=o(t)$. The weight needs only the last r letters. The congruence still needs the full word.

## The time window for a middle-third toggle

* [Window](WINDOW.md) and its [normal integral appendix](NORMAL.md) bound the raw normalized sensitivity of $(S_t)_+$ from $j=k-\lfloor n^{2/3}\rfloor$ up to 1.2 arrival standard deviations before k. Under the stated analytic inputs, any failure forces sensitivity to fall strictly below its value at j and then rise strictly above it near k. Excluding this change of sign is open.
* [Late](LATE.md) handles every later horizon simultaneously. The limiting sensitivities alone determine the mass at each cycle frequency and the remaining escape mass.
* [Corner](CUSP.md) tests for arbitrarily slow growth on an escape using two nearby dates and the central date. One version needs only one input and one-arm comparisons.

## Replay

Run each linked script with Python 3.10+ and assertions enabled. [Records](check_records.py) closes the inverse enumeration. [Window](check_window.py) encloses the continuous kernel inequalities by directed integer arithmetic. [Barrier](check_barrier.py) and [bridge](check_bridge.py) check finite counting and reflection identities, including the first central witness at date 36 from 159. [Late](check_late.py) checks moment algebra on an artificial paired law. None verifies the analytic transfer from ordinary octaves.
