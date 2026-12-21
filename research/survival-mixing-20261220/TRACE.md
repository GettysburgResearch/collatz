# Certifying an arbitrary endpoint and count from ordinary first descent

**PROPOSED · 21 December 2026.** Use the exact positive shortcut language $G$ and the deterministic single-query conversion of [Margin](MARGIN.md). No average-case premise or convergence assumption enters. This test concerns one endpoint at **any** polynomial horizon, even when earlier dips hide its grade in every running minimum of the original word.

## 1. The reduction

Given positive binary $x,y$, unary $t\ge1$ and $0\le c\le t$, consider
$$
               [T^t x=y\quad\text{and}\quad Q_t(x)=c].
$$
There is a deterministic logspace-uniform $\mathrm{TC}^0$ truth-table reduction to $G$ with one positive and $O(t+\ell(x)+\ell(y))$ negated queries, combined by AND. Every query is made in parallel. The comparison in [PR 249, Equivalence][prior] recovers unknown values using randomized uniform or nonuniform queries. Here a proposed pair is part of the input. Verification does not itself find the pair, or give a single-query hardness proof.

Set $K=t+\ell(x)+\ell(y)+10$, $L=16K^2$, $R=6K$, $\gamma=\log_2 3$, $S=\gamma c-t$. Reject immediately if $c>0$ and $3\mid y$. Indeed the first odd departure lands at a unit modulo three and the property then persists.

For target $w$ set
$$
 X_w=x+2^t [(w-y)3^{-c}]_{2^L}.
$$
It is a positive integer. Use the compiler of Margin to ask if the score $\gamma Q_i(X_w)-i$ drops strictly below the indicated level during $1\le i\le t+L$. Both levels are negative.

* For $w=0$ require a **yes** at level $S-L+\gamma-1$. The signed parameters of Margin are $A=-c-1,\ B=-t-L-1$.
* For every $w=2^j$, $0\le j<R$, require a **no** at level $S-L$. Use $A=-c,\ B=-t-L$.

The copied prefix of $t$ steps cannot cross either threshold since all its scores are at least $-t$. If the proposed pair is true, the continuation has exactly the low $L$ bits of $w$. The first query therefore has $L$ even steps, and the second group cannot cross since a suffix of length at most $L$ has score at least $-L$.

## 2. Why every wrong pair fails

Write $q=Q_t(x)$ and $z=T^t x$ for the actual pair. If the positive query succeeds at $t+s$, with $f$ odd steps in the suffix, then
$$
                 L-s+\gamma(q+f-c)<\gamma-1 .
$$
Consequently $e=c-q\ge0$, $f\le e$ and $s>L-2t-1$. The lift identity shows the suffix starts at a number congruent modulo $2^L$ to
$$
                  Z_w=z+(w-y)/3^e .
$$
This auxiliary rational always has odd denominator. Take parity by reduction modulo two and use the same affine rules on it. Each step loses one bit of agreement, so this is an exact computation of the required parities of the positive integer. No decision oracle on rational numbers is assumed.

For $w=0$, at most $e$ odd steps over that many dates force the rational trajectory to reach zero by the queried time. Indeed while at most $e$ odd steps have occurred, the numerator with fixed denominator $3^e$ has absolute value at most
$$
                 (|3^e z-y|+3^e)\,(3/2)^t<2^{6K}.
$$
Use $z+1\le (3/2)^t(x+1)$ for the last inequality. A nonzero numerator can sustain at most $6K$ successive even steps. There are at most $t+1$ such runs, separated by at most $t$ odd steps, and $s>R$.

If $e=0$, a nonzero integer cannot reach zero under the rule, even for negative integers. Hence $z=y$ and the answer is true. Otherwise $c>0$ and $3\nmid y$, so $Z_0$ in lowest terms has denominator $3^e$. Exactly $e$ odd steps are needed to reach zero. To check this, while a factor three remains in the denominator each odd step lowers its exponent by exactly one and each even step preserves it. With a remaining factor the numerator cannot be zero, and after the denominator is exhausted a nonzero integer can never hit zero.

Let $r$ be the first date at zero, $1\le r\le R$. Its last departure was odd from $-1/3$. The bound on $r$ follows directly by unrolling the $e$ odds up to this zero. The integer $y-3^e z$ is their positive affine numerator, at least $2^{r-1}$ from the final odd term and strictly below $2^{6K}$ by the preceding bound. Hence the list of probes is linear even though the simulation horizon is quadratic. Take the **predetermined** test $w=2^{r-1}$ in the list. The rational starts differ by $2^{r-1}/3^e$, so they have the same first $r-1$ departures, of grade $e-1$. At that date their difference has become
$$
             (3^{e-1}/2^{r-1})\,2^{r-1}/3^e=1/3 .
$$
Thus the perturbed path is already zero one step earlier. Its suffix grade through $L$ is $e-1$. The score at $t+L$ is $S-L-\gamma$, so the required no fails. The sign argument alone would be unsafe. A negative rational can become positive. It is the exact predecessor of zero that supplies the rejecting probe.

## 3. A search consequence and limits

For a horizon $t$, suppose the ratio of the final multiplicative slope to its smallest prefix slope, including the empty prefix, is at most a specified positive integer $B$ polynomial in the input length. The trajectory can have arbitrarily large intervening peaks. A deterministic uniform batch then **recovers the actual pair**, without being given a candidate. Indeed each odd addition is multiplied by the slope of the remaining suffix, a ratio at most $B$. Thus
$$
      0\le T^t x-3^{Q_t(x)}2^{-t}x\le t B/2 .
$$
Try each $q\in[0,t]$ and each positive $y=\lfloor3^q 2^{-t}x\rfloor+j$ for $0\le j\le tB+1$. Exactly one pair passes and threshold circuits can select it. In particular the endpoint at the **first strict drop** can be recovered whenever that drop occurs within a polynomial horizon. At the first drop the multiplicative slope is strictly smaller than at each earlier date, because the ratio of the actual value to the multiplicative prediction is nondecreasing. Try all dates with $B=1$, then take the first passing pair below $x$. This application has no promise on the intermediate rises.

More generally a single batch recovers **all successive strict lower records of the actual integers**, including their dates and values, through any prescribed polynomial horizon. Use the $B=1$ lists at every date. Every strict new minimum of the states is necessarily a strict new minimum of the multiplicative slopes by the same monotone correction. Among all verified values retain just those below $x$ and all earlier verified values, by parallel comparisons. This cannot introduce a false record since any earlier smaller or equal value has an earlier record at most that small. In particular the unary-horizon test of ever reaching 1, including launches much shorter than the horizon, has a deterministic truth-table reduction to $G$.

In the **unrestricted** endpoint problem a positive result for one candidate does not give a short deterministic list. The preceding enumeration can cost exponentially many calls. Even the deterministic many-one result for $M$ still needs a logspace construction sending a P-hard computation into its prefix inequality. Neither verification nor adding a polynomial batch of independent queries supplies such a construction.

[verify_trace.py](verify_trace.py) checks the exact arithmetic of the zero obstruction and its correcting probe on finite candidate lists. [reduce_margin.py](reduce_margin.py) separately checks the ordinary compiler. These programs are reference tests, outside Lean.

[prior]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md
