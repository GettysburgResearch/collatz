# How many fresh coins, and in which metric?

[Late](LATE.md) now gives a two-sided adaptive estimate for the whole word. This earlier argument gives a sequential construction and the finite conditional diagnostic.

**PROPOSED.** This is the direct stochastic interpretation of [Log](LOG.md) and [Long](LONG.md). On a sublinear stretch past the bit horizon we can couple the shortcut parities to independent fair coins with a vanishing fraction of errors. We can also give the sharp exponential rate for a predictor who tries to guess the entire stretch, or to get any specified fraction correct. On logarithmic stretches the coupling can avoid **all** errors with overwhelming probability.

## 1. Information given away

Sample $X$ uniformly from $G_n$ or $A_n$ as in [the first note](Collatz-Mixing-After-Survival.md), strict growth through step $n$ below $2^n$, optionally with the unlimited least-ancestor test. Write
$$
       W=(T^{n+i}X\bmod2)_{0\le i<s}.
$$
Start the predictor with the record $Z$ of Log. It knows the first $n$ shortcut symbols **except** that the interval $[\lfloor n/3\rfloor,\lfloor n/2\rfloor)$ is paired and only the pair sums are given there. An unpaired last symbol is retained. It may additionally know $X\bmod3^K$ and the top $b$ binary digits of $X$ (pad to length $n$), for $b,K=O(\log n)$. Write $R$ for this whole record. Before each guess the predictor gets every actual earlier symbol of $W$. There is no computation bound. Knowing the full integer would trivialize the task.

For every $s\to\infty,\ s=o(n)$ and every fixed $0\le d<1/2$, the optimal probability of at most $\lfloor ds\rfloor$ mistakes satisfies
$$
 \boxed{\quad
  \max_{\rm predictors}\Pr(\#\mathrm{mistakes}\le ds)
                =2^{-(1-h_2(d)+o(1))s} .
 \quad}                                                         \tag{1}
$$
In particular at $d=0$ the optimal exact success probability is $2^{-s+o(s)}$. The exponent is sharp even with feedback. This is **average conditional min-entropy**, as success is averaged over the given records. There is also a joint construction of $R,W$ with a fair iid word $U$ independent of $R$ such that
$$
         \mathbf E\,d_{\rm Ham}(W,U)=o(s).
                                                                    \tag{2}
$$
For each fixed $\eta>0$, the probability of more than $\eta s$ errors in that construction is at most $e^{-c_\eta s}$ for sufficiently large $n$. If $s=O(\log n)$, the probability of even one error can be made $O_A(n^{-A})$ for every fixed $A$.

For $A_n$ use the same dependencies as Log. In the range $\log n=o(s)$ only the order lower bound on the population from that dependency is needed. For plain growth the estimates use the Subspace Theorem and elementary arguments as in those notes.

## 2. A bound against all guess functions at once

Define
$$
    M=2^s\sum_z \max_w \Pr(R=z,W=w)\ \ge 1 .
$$
For $s=O(\log n)$, Log (1) and projection give $M=1+O_A(n^{-A})$ for every fixed $A$, by increasing the accuracy exponent to pay for $2^s$. We claim in general that, for fixed $J\ge1$, $J(s+10)\le n/C_0$ and sufficiently large $n$,
$$
      M\le n^{O(1)}\exp(C s e^{-cJ})                              \tag{3}
$$
with absolute $C,c>0$, allowing the polynomial degree to depend on the extra information bounds. Enlarge $C_0$ by an absolute factor if necessary.

Here is why one can take the maximum **inside** the sum. First use independent Bernoulli-$p$ input parities, $p=\log_3 2$, and the unique ordinary launch for those $n$ symbols. Prescribe an arbitrary output word as a function of $Z$. Apply Long §§2–5 at binary output length $s$, with its other parameters $b=K=0$. Put its two bands inside the pairing interval, each of length $\lceil n/32\rceil$ pairs, consecutive and aligned to those pairs. All the required size and starting count inequalities remain true with $C_0$ enlarged. The prefix of length at least $n/3-O(1)$ supplies its count except at exponentially small cost. When the pair sums and remaining letters are exposed in Long §5, the location of the prescribed interval is known. Its trigonometric majorant has the same coefficient bounds irrespective of this location. Long (7) is then applied to the nonnegative upper estimate independent of the prescription. No union over the values of $Z$ is needed. Thus the probability of success is at most $C(n+1)2^{-s}\exp(C s e^{-cJ})$.

The $2^b3^K$ additional inputs cost only a polynomial by a union bound on the associated guess functions of $Z$. For $X\ge n$ that survive, the terminal score is bounded below by a negative constant. Changing from the tilted experiment to uniform survivor counting costs $O(n^{3/2})$ as in Flip §7. The $X<n$ starts are exponentially negligible even after multiplying by $2^s$. Taking the best guess function gives (3).

First take $J$ arbitrarily large but fixed. Combining with the logarithmic case by subsequences gives $\log M=o(s)$ whenever $s\to\infty,\ s=o(n)$. For a deterministic predictor and a fixed record, the binary string of mistakes is a bijective encoding of the true word by sequential reconstruction. Thus at most $\sum_{j\le ds}\binom{s}{j}$ words succeed. The probability of success is bounded above by
$$
         M\,2^{-s}\sum_{j\le ds}\binom{s}{j}.
$$
The same bound holds after randomization. Independent fair guesses achieve the expression without $M$, and some fixed guess string does at least as well. This proves (1).

## 3. A sequential coupling

Let $q_i=\Pr(W_i=1\mid R,W_{<i})$. Draw $R$ with its actual law and use independent uniforms $V_i$ on $[0,1]$, independent also of $R$. Recursively set $W_i=1_{\{V_i\le q_i\}}$ and $U_i=1_{\{V_i\le1/2\}}$. Put $\Delta_i=|q_i-1/2|$, the conditional mismatch probability. Use natural logarithms below. The log likelihood ratio against fair coins given the record is $L=\log(2^s\Pr(W\mid R))$. We have
$$
       \mathbf E e^L\le M,\qquad
       \mathbf E\exp\left(-L/2+\tfrac12\sum_i\Delta_i^2\right)\le1 .
$$
The first follows by summing squared probabilities. For the second, the expected inverse square root of the one-step likelihood ratio is
$$
     (\sqrt{q_i}+\sqrt{1-q_i})/\sqrt2
                    \le e^{-\Delta_i^2/2}.
$$
Square and use $\sqrt{1-4\Delta_i^2}\le1-2\Delta_i^2$. The estimate also applies to conditional point masses by summing only over possible outcomes. Iterated conditioning proves the inequality. Hölder now gives
$$
    \mathbf E\exp(\tfrac13\sum_i\Delta_i^2)\le M^{1/3},
    \qquad
    \mathbf E\,d_{\rm Ham}(W,U)\le\sqrt{s\log M}.                 \tag{4}
$$
For the second bound apply Jensen and Cauchy–Schwarz. For the tail, the event $\sum_i\Delta_i>\eta s/2$ costs at most $M^{1/3}\exp(-\eta^2s/12)$. Otherwise an excess of $\eta s$ mismatches requires a martingale deviation of at least $\eta s/2$, with probability at most $\exp(-\eta^2 s/8)$ by Azuma. This proves (2) and the two stated error guarantees using (3) and its logarithmic improvement.

For example (4) allows $s=\lfloor\sqrt n\rfloor$, or $s=\lfloor n/\log n\rfloor$. The construction is a coupling of laws. It does not require the observer to compute the conditional probabilities efficiently. The fair tape may be compared to the actual tape by Hamming distance at these lengths. A small exact-word TV distance on that whole range would be stronger, and is open here. The upper bound on a rare prescribed word supplies no matching lower bound for that particular word, even when the best guess has the sharp exponent.

## 4. Finite warning about conditioning

The standalone [census](survivor.cpp) adds a diagnostic on standard error to the original note's standard output. At $n=25$ there are 155,250 least ancestors. The **marginal** six-bit TV distance is 0.006136. But the record $Z$ at this length hides only two pair orientations, so each possible record has at most four completions. The mean **conditional** six-bit TV distance is
$$
              9718072/9936000=0.9780668\ldots .
$$
Indeed sort the two pairs at positions 8 and 10 to identify records. For each of the 126,457 records count the distinct residues $d_z$ modulo 64 of the terminal state and the largest bin. Each occupied bin has conditional mass at least $1/4$, so TV is $1-d_z/64$. The sum of $d_z$ weighted by class sizes is 217,928. The largest bins sum to 126,457, giving an optimal whole-word guessing probability of about 81.45 percent. No extra leading or ternary bits were given here.

The difference is large for a structural reason and underlines the order of limits. The full conditional conclusion cannot be inferred from these excellent marginal frequencies.
