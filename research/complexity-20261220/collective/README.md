# Nonlinear memory in a single Collatz trajectory

**20 December 2026. PROPOSED, pending independent review.** Use the shortcut $T(2n)=n$, $T(2n+1)=3n+2$. Every construction takes a new finite positive integer for each input. The question was whether overlapping access to many computed bits could support a polynomial simulation of circuit value. P-hardness remains open.

## A register you can run by hand

For any four bits $x,y,z,t$, set $X=11337+6063(x+y)-1536(z+t)$. After 12 steps there have been eight odd departures, and

$$
                 T^{12}(X)\equiv 2xy-zt\pmod4.
$$

All four output pairs are distinct in this two-bit residue. [The derivation](WRITES.md#a-twelve-step-example) shows how the first AND survives the second. [Gate.lean](Gate.lean) checks all 16 launches.

## What one gate can do

[Direct interpolation](WRITES.md) compiles any four desired $h$-bit continuations into a single seed affine in the two selecting bits. It sets the mixed difference in one operation. The parallel encoder uses at most $15h/4+38$ physical steps. A larger finite difference table gives an exponential serial circuit compiler with cost $O(\gamma^g)$ for $g$ binary gates, $\gamma<4.28$. [Gate.lean](Gate.lean) checks a slower version from the shortcut recurrence through a positive affine launch for all four target residues, at $8h+12$ steps. With more inputs and permission to preprocess arbitrary proper subsets, [§5](WRITES.md#5-an-analytic-limit-with-more-inputs) approaches the isolated-write growth limit analytically.

## What many gates would require

Suppose two independent parties supply arbitrary shares $U(x)+V(y)$ of the seed modulo the required power of two. At time $B$ the next $R$ parities should encode the $w$ independent products $x_i y_i$. Reading the next $R$ parities is equivalent to knowing the residue $T^B(X)\bmod2^R$. The following results have different hypotheses.

| Note | Assumptions and conclusion |
|---|---|
| [Terminal](TERMINAL.md) | No restrictions on earlier interactions, intermediate representations or odd counts. For an injective output code and subexponential $B$, the ending additive correction escapes every subexponential list of sums of separate predictors at radius $2^{(h(p^2)-\epsilon)w}$ on all but an exponentially small fraction of independent Bernoulli($p$) inputs. Here $h$ is binary entropy. At $p=1/\sqrt2$ this forces an upward multiplier of $2^{(1-o(1))w}$ ending at the cut, in probability. |
| [Terminal §5](TERMINAL.md#5-decoding-with-unrestricted-side-information-in-the-residue) | Even if the suffix depends arbitrarily on all raw bits, near-capacity decoding of the products with $o(w)$ expected bit errors still forces the same near-unit growth exponent at $p=1/\sqrt2$. |
| [Speed](SPEED.md) | For the exact output-only interface, entropy carried by the low digits of the shares gives $\liminf B/w\ge2.54$. The bound is 2.634 for injective affine codes. |
| [Interleaving](INTERLEAVING.md) | Unlimited repeated one-party reads can coexist with an exponential lower bound. With common counts at marked endpoints and only a fixed number of jointly interacting intervals per pair, at most $b$ marked simultaneously, the lower base for $B$ is $\log_2(3)/\log_2(3/2)$ per $w/b$, asymptotically. There is a version with variable counts and groups. The threshold uses the $p$-adic Subspace Theorem and is ineffective. |

The examples in [PR 249 at c47976b](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/README.md) motivated the gate problem. The new lower bounds do not assume that its local circuit model describes a whole computation. Nor do they apply to every route to a single final decision bit.

**First unsupported step.** A competitive positive architecture would have to sustain genuinely joint updates throughout long expanding portions of the orbit, or bypass the register interface. A useful next test is a polynomial construction for a near-capacity AND register from separate shares with unrestricted simultaneous interactions, followed by a second independent operation on its contents. We do not know such a construction. None of these finite questions resolves convergence.

## Reproduction

From this directory, with Python 3.10+ and the repository Lean 4.24 mathlib environment respectively,

~~~sh
python -B check_collective.py
lean Gate.lean
~~~

The Python checks use exact integer and rational operations. They exhaust the indicated difference covers and band tests, verify the tangent constants by rational bounds on logarithms, check the conditional-product identity on point-mass bases through three coordinates at two probabilities, and exhaust the four-label rectangle calculation for all permutations. Individual writer examples cover all three binary encoders and two higher-arity constructions. The three-gate layer exhausts 64 inputs. These tests do not verify an asymptotic theorem. The Lean file is standalone apart from its mathlib imports, and checks the two-output example and the four-step alphabet construction stated in [Writes §3](WRITES.md#3-a-parallel-choice-of-the-four-columns).
