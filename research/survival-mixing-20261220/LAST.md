# From one extra odd step to a sharp mixing window

**21 December 2026 · PROPOSED research, pending independent review.** These results use the ordinary shortcut. No universal convergence proof is claimed. The previous pass is frozen at [d9626f4](https://github.com/GettysburgResearch/collatz/tree/d9626f4940b1f039e2216886c75605fd52ccb198/research/survival-mixing-20261220). The new input from PR 251 is a countable distribution on last strict score records, with a translated trit comparison from PR 248. The individual notes give source pins and the steps they use.

## The two randomness questions

Take $X$ uniform on $[2^n,2^{n+1})$, write $Q_v$ for the number of odd departures and put $\gamma=\log_2 3,\ \rho=1-\gamma/2$.

* **A whole future bit string.** [Bit budget](BITBUDGET.md) gives a total variation cutoff for the next string after $v$ steps, $n\le v\le n/\rho-n^\beta$, $1/2<\beta<1$. With the count revealed, the available length is $n-v+\gamma Q_v$ up to rounding. Subtracting any diverging number of bits suffices for vanishing error. Bounded slack does not suffice. This also holds conditioning on $2Q_i\le i$ through $v$. The cutoff profiles for a predetermined length are different in the two experiments. At the ordinary date $\lfloor n/\rho\rfloor$, a block of $\lceil\log_2 n\rceil$ new bits has limiting total variation distance one half from fair even without the count, by §5.
* **One test at every step.** [Corridors](CORRIDORS.md) permits a prescribed allowed set of next moves at every time and count. The probability of passing all tests agrees with fair coins up to vanishing uniform error exactly when $(n/\rho-t)/\sqrt n\to+\infty$. In particular first crossing time can be coupled through $n/\rho-n^\beta$ to every inverse power of accuracy. The bound applies to the product tests in that note, not to an observer storing every bit.

These are written deductions. The key extra information in [Killed](KILLED.md) is that an orientation swap with a forbidden option keeps the cancellation bound on the surviving subprobability. Iteration of the resulting recurrence gives a short trit period on the incoming rows. Ordinary large intervals can average this period against the output bits.

## The remaining discrepancy

Write $\sigma$ for the first time odd departures outnumber even ones. Condition on $\sigma>n$. About $\sqrt\rho=0.45554\ldots$ of those starts still survive at $n/\rho-n^{2/3}$. Among the latter, [Gate](GATE.md) assigns crossings from there to $n/\rho$ to escape, crossings during the next $n^{2/3}$ steps to other cycles, and permanent noncrossing to success, with vanishing probability of a wrong classification. The three proportions are exactly the ordinary densities in the limit. A single exception would have positive component density under the stated inputs.

For a concrete arithmetic boundary, [Catalan](CATALAN.md) takes **all** Dyck words with an extra closing bit. The scaled harmonic sum of their least binary launches has a universal term $\log\sqrt3$ and an additional term $\log(4/3)$ times the total failure density. Only the first term is evaluated independently of the conjecture. [One grade](ONEGRADE.md) uses two growing-height ballot layers separated by a single odd count. It proves cancellation on every finite cycle and every fixed continuous test of one log phase. [Atoms](ATOMS.md) controls losses at individual trit addresses, with an exact collision limit for escaping components. The sign restriction there prevents a boundary term from a long transient entering a short cycle.

## Replaying finite checks

From this directory, with assertions on and Lean 4.24.0 on the path, run

~~~sh
lean Rows.lean
python3 -B check_onegrade.py
python3 -B check_budget.py
~~~

[Rows](Rows.lean) checks the deterministic finite guard for permanent noncrossing, including the small-state implication. The printed dependencies of the new theorems are contained in propext, Classical.choice and Quot.sound. It proves no asymptotic statement. [The first check](check_onegrade.py) compares 13,495 first-passage words through 16 steps with direct parity generation, checks loss collisions through 10 steps and exercises the finite Taylor identity on 676 formal positive-gain lap types. [The second check](check_budget.py) compares a block calculation with direct iteration on 131,070 launches and includes a [seeded sample](budget-sample.txt). The residue test uses a single event, hence gives a diagnostic for a lower bound on total variation. None of the sample sizes can certify a limiting density.

## First-descent complexity

The problem $G$ has an unpadded binary input $X$ and asks whether there is a strict drop below $X$ through its bit length. Membership in P follows by iteration. P-hardness remains open.

* [Margin](MARGIN.md) gives a deterministic logspace many-one equivalence with crossing an arbitrary nonnegative initial multiplicative margin during a unary horizon. It preserves the exact first crossing date up to a known offset. The twenty-step prefix permits the last copied bit to be the very last departure before the deadline.
* [Trace](TRACE.md) gives a deterministic uniform parallel batch of queries verifying any proposed state and odd count. False matches that reach an auxiliary zero are caught by probing powers of two. A short candidate list at each strict new minimum then recovers **all record lows** in one batch, even with arbitrarily large rises in between. No proposed reduction here simulates general circuit value in one trajectory.

Run the following additional finite checks in this directory.

~~~sh
python3 -B reduce_margin.py
python3 -B verify_trace.py
~~~

The first checks all 531,441 modular unit multipliers up to reflection for the fixed prefix certificate and 32,122 date comparisons on actual ordinary launches. The second exercises the arithmetic obstruction on 114,304 pairs including 3,253 false zero fits, with separate positive-lift replays. These tests do not assume a limiting probability law.
