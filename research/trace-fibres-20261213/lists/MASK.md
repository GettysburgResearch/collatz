# A deterministic mask estimate at a long stretch of critical heights

**PROPOSED written lemma for [DENSITY](DENSITY.md).**
Write $p=\log_3 2$, $\gamma=\log_2 3$ and
$s_i=\gamma Q_i-i$, where $Q_i$ counts ones before i.
The real inverse correction uses the terms $e_i 2^i/3^{Q_{i+1}}$.
The weights here use the original forward positions i.

Let $m$ grow, $B\asymp m^{1/10}$, $K\asymp m^{8/5}$,
with K a multiple of B. Take K consecutive dates in blocks
of B. Prescribe a count q in each block, allowed to vary
from block to block, with $B/3\le q\le 5B/6$. Suppose each
block begins at height $m/8\le s_j\le m/2$. Given this data
choose independently uniform orderings in each block.
Let W sum the correction terms in these K dates. Uniformly,
$$
     \boxed{\displaystyle
        \sup_{2^m\le|\xi|\le 2^{2m}}
             |\mathbb E\exp(2\pi i\xi W)|
                        \le \exp(-c m^{2/5}).}                     \tag{1}
$$
This relies on the fixed counts and deterministic height
bounds. It requires no Fourier theorem or randomness of
the counts. It is a rounding argument of Erdős–Kahane type.

## 1. All adjacent interchanges inside one block

For a block starting at j put $u=\xi 2^{-s_j}$.
For $0\le i\le B-2$ take $l_i=\lfloor i(q-1)/(B-2)\rfloor$.
Switching 01 and 10 at local positions $i,i+1$ after exactly
$l_i$ ones in the previous i positions changes the phase,
in turns, by
$$
                 v_i=u\,2^i/3^{l_i+1}
$$
up to sign. No terms after this pair are affected.

The chance of the indicated prefix count and a mixed pair
is $\gg1/B$. Indeed the mixed pair itself has probability
$2q(B-q)/(B(B-1))\gg1$, and the prefix count then has the
hypergeometric law of i draws from $B-2$ items with $q-1$
successes. To check the lower bound, put $N=B-2,\ a=(q-1)/N$.
The probability is
$$
   \frac{\binom{i}{l_i}\binom{N-i}{q-1-l_i}}
        {\binom{N}{q-1}}.
$$
Multiplying numerator and denominator by
$a^{q-1}(1-a)^{N-q+1}$, the denominator is at most one.
Both numerator factors are binomial probabilities within one
of their means and are bounded below by $c/\sqrt{B}$ by
Stirling, uniformly since a stays in a compact subset of
$(0,1)$. This includes bounded sample sizes by changing c.

If any $v_i$ has distance at least $1/100$ to an integer,
the block mask has modulus at most $1-c/B$, by averaging
the two orientations on this event and bounding the
complement by one. Call the other blocks quiet.

## 2. Quiet stretches are short

In a quiet block take nearest integers $z_i$ to $v_i$. Then
$$
                  3^{l_{i+1}-l_i}z_{i+1}=2z_i .
$$
Indeed the corresponding real identity holds, and rounding
costs at most $5/100$ on an integer. The nearest integer at
the input u is $3z_0$ and at the next input $u2^B/3^q$ is
$4z_{B-2}$, by the same reasoning. Hence the two rounded
inputs A and A' satisfy
$$
                            3^q A'=2^B A .
$$
Along consecutive quiet blocks this consumes the sum of all
their grades in ternary valuation of the first A. But
$1\le|A|\le 2^{2m+1}$ by the height and frequency hypotheses.
Thus every such stretch has at most $O(m/B)$ blocks.
Among $K/B$ blocks at least $\gg K/m$ are not quiet. Multiply
their bounds to get $\exp(-cK/(mB))$, which even gives an
exponent $1/2$ and proves (1).
[Mask.lean](Mask.lean) verifies the rounding link, the finite
block identity and the ternary valuation cost of consecutive
blocks, with general variable grades. The mask probabilities
and final estimate are written arguments.
