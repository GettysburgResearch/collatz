# The upper trace and what survives on one frequency interval

**PROPOSED research. Collatz remains open.** Use $T(2u)=u$ and $T(2u+1)=3u+2$. Write E for the set of positive integers whose trajectory never reaches 1. This includes both escape and any other cycle. The [route comparison](ROUTES.md) explains why I chose the one-sided real and ternary test in PR 238 and which parts I changed.

A length-n parity word gives the affine map $x\mapsto(Px+D)/2^n$, with P a power of three. Look at the offset $V=D/P$ in two ways. Over the reals it gives a cut $3^nD^2<4^nP^2$. Modulo a power of two, $-V$ gives the ordinary starting residue. Keep the two observations on **the same word**.

## What the calculation gives

1. [Trace (1)–(5)](TRACE.md) evaluates a density just above integer targets. A finite rational sum tends to $\sum_{x\in E}1/x^2$. Its error from the full trace is at most $1/(2^n-1)$, which says nothing by itself about the distance to the limit. [Poles](POLES.md) obtains a uniform contracting approximation at the critical scale and isolates the possible atom at zero.
2. [Window (3)–(12)](WINDOW.md) fixes m low bits and averages over the remaining $L=n-m$ parities. The effect of a fixed miss vanishes below $m\asymp\sqrt L$ and has a positive lower bound at that scale. Above it the limiting proportion is 1 for a miss and $1/2$ for a hit. The proof requires neither a conjectured rate of escape nor an ordinary density theorem.
3. [Local (1)–(4)](LOCAL.md) turns that half-unit separation into an oscillation test on **any** open frequency interval inside $(0,1)$. Choose one fixed filter as specified there. For each integer j first take the limit in word length of the filtered sum with phase $e^{-2\pi i jh/2^m}$. If every positive start hits 1 the resulting values tend to zero as j tends to positive infinity. Any failure forces the real parts to have limiting oscillation at least **$7/16$**. The filter norm can grow with the interval choice.
4. [Energy (1)–(7)](ENERGY.md) studies a possible proof by square estimates. For $m=k^2$, $L=k^3$ the squared magnitudes on each fixed interior interval sum to order $1/k^2$. This uses a named pair absorption bound. An optional more precise limit uses the gap law of PR 237. These imports are confined to Energy.

**First missing step.** Bound the oscillation in Local (3) strictly below $7/16$ on one interval for the indicated filter. The sign of the phases, the order of limits and the positive direction of j matter. A small mean square over the entire period allows large values at every prescribed fixed modulation. Even if Collatz holds, the response at zero for this filter has modulus at least $7/8$.

## Replay from this directory

~~~sh
python3 -B check_trace.py
lean -DwarningAsError=true Trace.lean
~~~

* [Trace.lean](Trace.lean) uses Std only, checked with Lean 4.24.0. The theorem UpperTrace.criterion proves the discrete minimum equivalence in Trace §3 by integer arithmetic. The condition on those minima remains unproved. The printed axioms are propext, Classical.choice and Quot.sound. The analytic arguments are written proofs.
* [check_trace.py](check_trace.py) uses the Python standard library. It checks every word of lengths 1 through 13, five signed lifts per word, all 91 prefix splits and the two-step contraction through pair entry for $1\le x\le4096$. It uses integer or rational arithmetic apart from the indicated cosecant and Fourier diagnostics. The finite rational trace output is a sum of separately rounded-down terms in units of $2^{-80}$. The DFT comparisons stop at $m=8$.
* The $3x+5$ controls use odd update $(3x+5)/2$ only in the checker. The cycle from 19 has 3 odd departures in 5 steps and passes the bounded-displacement check. The cycle from 1 has 1 in 3 and fails that check, as does the reference pair from 5. A change of map would need its own separation proof. The negative control uses the fixed point $-1$ of the original map.

The enumerations and Lean check have different scopes. No finite enumeration establishes any all-depth estimate.
