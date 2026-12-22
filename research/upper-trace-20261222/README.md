# The upper trace and what survives on one frequency interval

**PROPOSED research. Collatz remains open.** Use $T(2u)=u$ and $T(2u+1)=3u+2$. Write E for the set of positive integers whose trajectory never reaches 1. This includes both escape and any other cycle. The [route comparison](ROUTES.md) explains why I chose the one-sided real and ternary test in PR 238 and which parts I changed.

**Start with [Single (2)–(3)](SINGLE.md).** For each positive v congruent to 7 modulo 8 or 21 modulo 32, compare the two counts of odd departures in $7s$ steps starting at $3v$ and $3v+1$. The adverse case is
$$
             Q_{7s}(3v+1)<4s\le Q_{7s}(3v).
$$
Every positive start reaches 1 if and only if, for each such fixed v, this adverse case is absent for arbitrarily large s. [Diagonal.lean](Diagonal.lean) verifies this equivalence. Whether those good scales always exist is **open**. The same comparison is a single integer-valued sum on a fixed interior interval of frequencies. That equality is a written finite Fourier argument.

A length-n parity word gives the affine map $x\mapsto(Px+D)/2^n$, with P a power of three. Look at the offset $V=D/P$ in two ways. Over the reals it gives a cut $3^nD^2<4^nP^2$. Modulo a power of two, $-V$ gives the ordinary starting residue. Keep the two observations on **the same word**.

## What the calculation gives

1. [Trace (1)–(5)](TRACE.md) evaluates a density just above integer targets. A finite rational sum tends to $\sum_{x\in E}1/x^2$. Its error from the full trace is at most $1/(2^n-1)$, which says nothing by itself about the distance to the limit. [Poles](POLES.md) obtains a uniform contracting approximation at the critical scale and isolates the possible atom at zero.
2. [Window (3)–(12)](WINDOW.md) fixes m low bits and averages over the remaining $L=n-m$ parities. The effect of a fixed miss vanishes below $m\asymp\sqrt L$ and has a positive lower bound at that scale. Above it the limiting proportion is 1 for a miss and $1/2$ for a hit. The proof requires neither a conjectured rate of escape nor an ordinary density theorem.
3. [Local (1)–(4)](LOCAL.md) turns that half-unit separation into an oscillation test on **any** open frequency interval inside $(0,1)$. Choose one fixed filter as specified there. For each integer j first take the limit in word length of the filtered sum with phase $e^{-2\pi i jh/2^m}$. If every positive start hits 1 the resulting values tend to zero as j tends to positive infinity. Any failure forces the real parts to have limiting oscillation at least **$7/16$**. The filter norm can grow with the interval choice.
4. [Energy (1)–(7)](ENERGY.md) studies a possible proof by square estimates. For $m=k^2$, $L=k^3$ the squared magnitudes on each fixed interior interval sum to order $1/k^2$. This uses a named pair absorption bound. An optional more precise limit uses the gap law of PR 237. These imports are confined to Energy and the optional arbitrary-interval extension in Diagonal §6.
5. [Diagonal](DIAGONAL.md) gives exact cancellation at adjacent lengths and the link to the tripling descent of PR 146. [Single](SINGLE.md) removes the second length and needs only the forward implication on the two classes displayed above. Its filter has modulus at most four. This last reduction is independent of the Energy inputs.
6. [Sparse (3)–(5)](SPARSE.md) retains a subset of the frequencies at any growing binary precision. After rescaling, universal convergence gives exponential decay in that precision at every fixed allowed input. A single miss would force divergence to minus infinity at one fixed allowed input. The sign of a whole residue-class average can be negative at every finite scale.

**First missing step.** Exclude an eventually negative response at a fixed allowed v in Single (3). The sign of the phase and the fixed input matter. Input 21 exhibits eleven consecutive adverse scales before the sign disappears. A different sufficient estimate would bound the oscillation in Local (3) strictly below $7/16$ on one interval. Even if Collatz holds, the response at zero for the Local filter has modulus at least $7/8$.

## Replay from this directory

~~~sh
python3 -B check_trace.py
python3 -B check_diagonal.py
lean -DwarningAsError=true Trace.lean
lean -DwarningAsError=true Diagonal.lean
~~~

* [Diagonal.lean](Diagonal.lean) checks cancellation, eventual stabilization, the symmetric criterion and the two-class directed criterion in Std. Its final theorem is UpperDiagonal.single_criterion. Neither Lean file formalizes the Fourier sums.
* [check_diagonal.py](check_diagonal.py) checks the cell multipliers by exact reduction modulo the cyclotomic polynomial through 1,024 frequencies. It separately tests the two transforms with floating point through length 14, exact signed totals for all 5,150 allowed classes across the tested precisions at scales 1 and 2, and 8,192 direct comparisons of the cancellation identity.
* [Trace.lean](Trace.lean) uses Std only, checked with Lean 4.24.0. The theorem UpperTrace.criterion proves the discrete minimum equivalence in Trace §3 by integer arithmetic. The condition on those minima remains unproved. The printed axioms are propext, Classical.choice and Quot.sound. The analytic arguments are written proofs.
* [check_trace.py](check_trace.py) uses the Python standard library. It checks every word of lengths 1 through 13, five signed lifts per word, all 91 prefix splits and the two-step contraction through pair entry for $1\le x\le4096$. It uses integer or rational arithmetic apart from the indicated cosecant and Fourier diagnostics. The finite rational trace output is a sum of separately rounded-down terms in units of $2^{-80}$. The DFT comparisons stop at $m=8$.
* The $3x+5$ controls use odd update $(3x+5)/2$ only in the checker. The cycle from 19 has 3 odd departures in 5 steps and passes the bounded-displacement check. The cycle from 1 has 1 in 3 and fails that check, as does the reference pair from 5. A change of map would need its own separation proof. The negative control uses the fixed point $-1$ of the original map.

The enumerations and Lean check have different scopes. No finite enumeration establishes any all-depth estimate.
