# What the prediction circuit rules out for a circuit-value reduction

**PROPOSED, conditional on [Skip](SKIP.md).** The circuit is not a proof against worst-case P-hardness. It does identify a distributional constraint and a finite diagnostic on a plausible kind of compiler.

## 1. Concentration required of a randomized reduction

Let $\mathcal D_n$ be the uniform distribution on n-bit integers surviving through $n-1$ shortcuts. We may restrict it to the minimum count, including the balanced subsequence of [Decoder §6](DECODER.md). The target decision is strict first descent by n. More generally use the endpoint and count through $n-1$ followed by any fixed polylogarithmic number of true steps, and a specified NC test on that information.

For **any** constant $B>0$ there is a logspace-uniform NC predictor whose error on $\mathcal D_n$ is at most
$$
                          \exp(-(\log n)^B)
$$
for sufficiently large n. In Skip replace b by $\lceil\log_2(n+2)\rceil^k$ with fixed $k>B+2$. In the comparison proof the weakest exponential tails are $\exp(-\Omega(b^2))$, including the tail for a zero visit from a large gap. The polynomial losses, endpoint cutoff, occupancy bound and small-start correction fit the displayed error. All parameter powers are still polylogarithmic. Conditional first descent after the promised time is decided by direct iteration from the recovered endpoint.

Consider a randomized logspace-uniform NC many-one reduction for circuit value with polynomially bounded output length $n=n(m)$ tending to infinity with instance length m. Assume it succeeds with probability at least $2/3$ on each input and, for **each instance**, its output law P is supported on the indicated promise with
$$
                       P(x)\le \exp((\log n)^{B_0})\mathcal D_n(x)
$$
for some fixed $B_0$. Then **circuit value has randomized NC algorithms** and nonuniform deterministic NC circuits. Indeed choose $B>B_0+1$, control the mass of every predictor error set by the displayed domination and compose. This loses $o(1)$ success on every instance. Standard independent repetitions and majority to error below $2^{-m-1}$ take polynomial size and polylogarithmic depth, and a union bound fixes the random tapes simultaneously for length m. One may also allow exceptional mass $o(1)$ outside the domination estimate. This argument does not evaluate the density of P and does not assume uniform sampling from the promise is easy.

Ordinary deterministic reductions, including a single specially prepared orbit per instance, evade this restriction. Even a reduction that outputs a very spread-out distribution can evade it if the pointwise density is too large. There is no asserted separation between P and NC. A restriction on the population **after** a reduction need not be preserved by a different encoding.

## 2. A diagnostic without asymptotics

The deterministic correctness proof of Skip identifies failures on a single proposed compilation. For a positive score path, with the actual Skip parameters and round cap, any wrong output requires at least one of the following:

1. The final score is at least $H/2$, or a length-L true segment has a prefix of absolute relative score above $L^{2/3}$.
2. There are more than $b^{25}$ dates with score in $[0,U]$.
3. At some date j, there is an integer alternative v with $T^jX=3^g v+c$, $g=Q_j-a\ge0$, $|c|\le2n3^g$, and $H-1<\lambda a-j\le H$, which passes the L-step score test without an affine meeting by L.

This follows by first failure in the induction in Skip. The list can deliberately include extra alternatives. Examining these obstructions on a proposed family of compiler outputs identifies which part of the shortcut computation it exploits. The third event is especially informative: a second path remains plausible under a biased test despite seeing a different initial count or intercept. This is the place to search for a way to keep computed data alive while passing the local score checks.

## 3. Limit for the convergence question

Uniform control of the exceptions on $\mathcal D_n$ does not imply anything decisive for a **fixed** start. Even exponentially rare exceptional families may include every prefix of a single infinite trajectory. The finite comparison argument gives a prediction of large endpoints on many inputs, without forcing a descent there. A resolution route would need a new deterministic restriction on the comparison or on the possible itineraries of one ordinary orbit across changing horizons.
