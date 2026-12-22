# Uniform inputs on almost every length, even in short intervals

**PROPOSED.** This is a consequence of [Rows](ROWS.md), [List](LIST.md) and [Parity §1](PARITY.md). It improves [Window](WINDOW.md) by trading an exceptional set of input lengths for more hidden bits, with no input from the earlier two-toggle or Brownian proposals.

Let $A,M$ be positive integers with $A\ge3M$, $M\to\infty$. For each $A\le n<A+M$, reveal all but the highest M free bits of a uniform positive n-bit input. Use $T(2z)=z$, $T(2z+1)=3z+2$. Fix $\eta>0$. Allow $d\le M^{1/4-\eta}$ and adaptive questions of degree at most d over the binary field, with expected budget $M^{1-\eta}/d^2$. Let $p_n$ be the best success probability at predicting $T^n x\bmod2$. Then uniformly in A,
$$
                \frac1M\sum_{n=A}^{A+M-1}(p_n-1/2)=o(1).
$$
Both predictors and degrees may vary arbitrarily with n. The bound also holds with the expected query constraint imposed just once across lengths on the cost weighted by $d^2$. The same conclusion holds with fixed-depth h circuits with AND, OR, NOT, XOR, and logarithm of size at most $M^{1/(4h)-\eta}$.

For example take $A=2^j$, subdivide $[A,2A)$ into four equal intervals and let M be their length. The average advantage on every such octave of lengths tends to zero. Consequently for a set of lengths of natural density one, uniform-input prediction with these gates and log size $n^{1/(4h)-\epsilon}$ has vanishing advantage, for every fixed $\epsilon>0$. One may take the same density-one set for all fixed depths and exponents by a slow diagonal choice. Indeed one can impose the first r integer-depth and positive rational-exponent conditions to tolerance $1/r$ on all sufficiently late octaves, excluding a fraction at most $1/r$ per octave. Increase r in successive stages.

## The averaged multiplier

Use the prefix argument of [Window](WINDOW.md) with $p=n-M-1$, and $Q=Q_p$ drawn from the binomial distribution with parameters $p,1/2$. Its distribution varies with p. For a uniform p among **any M successive nonnegative integers**, this law is a mixture of translates of a fixed law on $[0,M)$ with point masses at most $2/M$. Indeed expose the prefix of minimal length first, then independently choose $l$ uniform on $0,\ldots,M-1$ and continue by l more fair trials. The expected number of visits to any specified nonnegative count through the entire infinite continuation is two, counting the starting state. This is the geometric waiting time to the next success. The truncated average is bounded accordingly.

For each odd cyclic frequency k of the common residual sign $(-1)^{T^{M+1}y}$, multiplication by the first common power of three leaves the frequency odd. [Rows (1)](ROWS.md) now applies to the continuation law. Uniformly over the first count and k, the probability that the lowest M bits of $3^Q k$ have fewer than $M^{1-\eta/6}$ changes tends to zero. Thus summed against the common squared weights the mean bad spectral mass is $o(1)$, as required in the proof of Window. That proof including the two-bit indicator, list truncation, Markov truncation and unequal-angle bound applies without alteration. It bounds the mean of the **best** advantages since all estimates after deletion are uniform in the tree. The same argument with the dual test there yields vanishing mean XOR cube moments for each fixed cube order.

The count law must be averaged **before** deleting any frequency. A bound on the number of sparse exponents in a long interval need not hold on a prescribed subinterval of square-root length. For every fixed n the direct guarantee here still uses the square-root band in [Window](WINDOW.md).

