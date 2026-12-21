# Invariance and the critical rational landing

**Exploratory, conditional on the inputs specified in each note.** The rational experiment has two terminal populations. On one side a large ordinary integer remains once the displayed denominator has cleared. On the other side the landing is typically small. For a Boolean global invariant the respective means are the ordinary mean p and stationary odd landing mean $\beta$. Invariance is used through the integer landing, including any visit to 1.

## A finite test

Choose $n=2d$ and uniform $2^n\le m<2^{n+1}$. Start the shortcut trajectory at $m/3^d$, taking parity at two. Let W indicate that d odd departures have occurred by step n. Let Y be the odd integer reached immediately after those d odd departures and any following halvings, however long that takes. Let L indicate both $W=0$ and no visit to 1 in the first n shortcuts from Y, counting the start. Write $\ell=\Pr(L=1)$ and $D(G)$ for the disagreement of G when the numerator is increased by $3^d$ cyclically within its octave.

[ENTROPY (6)](ENTROPY.md) proposes
$$
       \frac{D(L)}{D(W)}-2\sqrt2\,\ell(1-\ell)
                  \longrightarrow (1-1/\sqrt2)\beta^2,
$$
where $\beta$ is the stationary mass of eventual failures. The ratio uses only finite computations. The proof conditions on pairs that have survived without merging, whose conditional count law weights a pair of normal variables by their absolute difference. Under the stated asymptotic and positivity inputs the right side is positive if any counterexample exists. We do not prove a nonpositive liminf on the left. A finite value of zero cannot establish that bound.

## Other conclusions

| Note | Proposed conclusion |
|---|---|
| [TRANSITION](TRANSITION.md) | At a fixed critical denominator, the entire Walsh energy strictly below half the native word comes from the change of mean at the crossing. At exact centering the nonconstant energy through quarter degree tends to $(p-\beta)^2/12$. |
| [SHIFTS](SHIFTS.md) | Varying the powers of two and three in a numerator displacement separates the probabilities of staying distinct and of reaching different sides of the crossing. |
| [RECODING](RECODING.md) | Changing to an arithmetic base-four digit system permits recovery of the full landing and count after erasing $o(d^{1/4})$ random digits. In native digits even W has asymptotic success at most $1/2$ with sublinear extra probes to a diverging number of random holes. |
| [FREQUENCIES](FREQUENCIES.md) | A common list of $2^{O_\epsilon(\sqrt n)}$ cyclic frequencies gives squared error at most $\epsilon$ for every bounded table of the entire landing and count. |
| [DIFFUSE](DIFFUSE.md) | For centered invariant labels, W and certain products, every list of $\exp(n^{1/2-\rho})$ frequencies carries vanishing energy, for fixed $\rho>0$. A simple mantissa test of the terminal integer can keep a nonzero coefficient at frequency 1. |
| [ENTROPY](ENTROPY.md) | The sign of each of these tests with nondegenerate limiting mean has cyclic Fourier entropy of order $\sqrt n$. The rare comparison for W uses only the translated count theorem for its lower bound. |

The cost of supplying transformed digits is excluded from the query model. Neither the digit comparison nor the cyclic list upper bound transfers by restriction to the exponentially sparse set of numerators divisible by $3^d$. The ordinary middle-bit disagreement has a different kernel in [BINARY](../landing/BINARY.md). The present results do not lower its leading constant.

Run the four Python files whose names start with `check_` in this directory. They need only the standard library. The finite replays cover identities, indexing and arithmetic. The asymptotic estimates require separate review.
