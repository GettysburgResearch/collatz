# What the MIT statements change for Collatz

**Research status.** The positive Collatz conjecture is open in this work.
The most direct arithmetic application concerns integers attached to
one actual orbit. The argument for it needs neither randomness of the
parities nor an upper bound on the orbit. The more ambitious results
below include long written proofs that still need independent review.

## A first deduction using only rational abc

Start at any positive odd $X=x_0$. For $i\ge0$, let $a_i$ be the exact
power of two removed from $3x_i+1$, so $2^{a_i}x_{i+1}=3x_i+1$.
Write $A_n=\sum_{i<n} a_i$ and
$$
       2^{A_n}x_n=3^n X+C_n,\qquad
       C_n=\sum_{j<n} 2^{A_j}3^{n-1-j}.
$$
For $n>0$, $C_n$ is coprime to six. It records the additive contribution
of the ones in the iteration. For example, starting at 7 gives
$x_1=11,\ x_2=17,\ x_3=13$, with $C_1=1,\ C_2=5,\ C_3=19$.

The [classical rational abc statement][abc] on the [further page][further]
says that, for coprime $a+b=c$ with $a,b$ positive,
$c\le K_\epsilon\,\operatorname{rad}(abc)^{1+\epsilon}$.
Apply it to the displayed identity after dividing by
$G=\gcd(3^n X,C_n)$. We have $G\mid X$ and $G\mid x_n$.
Writing logs to base two gives
$$
 A_n+\log(x_n/G)
 \le\log K_\epsilon
    +(1+\epsilon)\big(\log(6X)+\log(x_n/G)
                           +\log\operatorname{rad} C_n\big).
$$
All log sizes on the right apart from the fixed constants are
$O_X(n)$. Let n grow and then let $\epsilon$ decrease to zero.
Two useful bounds are
$$
    \log\operatorname{rad} C_n\ge A_n-o_X(n),\qquad
    \log(C_n/\operatorname{rad} C_n)\le\log x_n+o_X(n).
$$
The second uses $C_n<2^{A_n}x_n$. A prime of order $v\ge2$
costs at most $2(v-1)$ copies of its log. Since
$C_n\ge3^{n-1}$ and $x_n+1\le(3/2)^n(X+1)$, this gives
$$
    \sum_{q\nmid 6X,\ v_q(C_n)=1}\log_2 q
               \ge(2-\log_2 3)n-o_X(n).
$$

The issue is sharing these primes across dates. The short proof in
[Window Set](words/WINDOWSET.md) chooses a single infinite set D
with at least $\sqrt T/6400$ dates through every sufficiently large T.
For each $n\in D$ the primes occurring once at n and dividing **none**
of the preceding selected offsets have product at least $2^{n/4}$.
This applies to arbitrarily many selected dates at once.

For another first application see [Classes](offsets/CLASSES.md).
[Conclusion.lean](offsets/Conclusion.lean) derives the eventual
nonrepetition of power classes for exponents at least three and
multiplicity at most two for squares **with rational abc as an
explicit hypothesis**. This is a good place to start a formal review.

## What is proved on paper about arbitrary dates?

The following claims also use the rational-point specialization of
[truncated Vojta][vojta] and, where specified in the proofs, the
[effective Subspace Theorem][es] from the [parent project][parent].
These inputs include exceptional loci and height normalizations.
The local Lean files do not verify the geometric translations.

Take finitely many positive dates, the last N. For a modulus $k\ge2$
choose any integer exponents $B_i$ with $k\nmid B_N$. A prime outside
$6X$ detects the test if $k\nmid\sum_i B_i v_q(C_i)$. For the
unweighted square test, the product of the detecting primes is
the squarefree part of the product with the primes dividing $6X$
removed.

| Number of dates | Which launches | Lower bound on the product of detecting primes |
|---|---|---|
| [At most three](words/COEFFICIENTS.md) | Every fixed X | $2^{c_X N}$ for all sufficiently large N |
| [Four](words/FOURPOWER.md) | Every fixed X | Same bound except for [at most logarithmically many quadruples](words/LACUNARY.md) through T. Exceptions require an exact square and reduced modulus two |
| [At most five](words/SIXSQUARE.md) | Outside finitely many X | $2^{cN}$ for every sufficiently large N |
| [Six](offsets/SIXPOWER.md) | Outside finitely many X | Same bound except for [at most logarithmically many sextuples](words/SPARSE.md) through T. Exceptions require an exact power of the normalized product |

Here $c_X,c>0$, and the onset can depend on X throughout. The reduced
modulus is k divided by the common gcd of k and the exponents. See
[terminal deletions](words/SUBSEQUENCE.md) for the simultaneous
consequence. The six-date proof uses a dimension argument on a
fixed surface and a comparison of many nearby samples. The principal
review targets are [the differential estimates](offsets/SURFACE.md),
[the choice of subspaces over varying fields](offsets/ABSOLUTE.md)
and [the moving divisors](words/SPARSE.md).

## What an exact four-date square would mean dynamically

The proposed [future-drop estimate](states/GROWTH.md) goes in
the reverse direction. Fix X. If $C_i C_j C_l C_N$ is an
exact square, $0<i<j<l<N$, and N is sufficiently large, then
**some later odd state is strictly below $\sqrt{x_N}$**.
This uses the finite [degree calculation](states/BINARY.md)
and a separate [integer check](states/check_growth.py). The
idea is that the curve forces a lower bound for the remaining
real tail. If all future integers stay too large, the sum of
their reciprocals is too small for this tail.

## Why this has not decided convergence

Even at $X=1$ the offsets $4^n-3^n$ keep changing on a constant
odd trajectory. An orbit repeating a state need not repeat an
offset. Growth of the prime support alone supplies no reason
for a bad power relation to occur on an escape either.

A separate [test that would decide convergence](sieve/NINE.md) uses
the earlier progression and first-arrival estimates identified there.
Let T be the shortcut map, sample an integer uniformly from $[N,4N)$,
and stop after $\lfloor\log N/(\log2-\tfrac12\log3)\rfloor$ steps.
The proposed remaining estimate is that the lower limit of the
probability of residue 8 modulo 9 is at most $11/63$. The argument
identifies the contribution **before** the rescaled interval becomes
small. It has no upper bound ruling out additional mass after that
point. This is where the arithmetic tests would need a new connection
to ordinary trajectories.

The [inverse estimates](sieve/CROSSINGS.md) and
[additive estimates for four independent words](pressure/FOUR.md)
address other questions. Their hypotheses and populations differ from
those of this last test. For the scope of direct applications of the
projective dynamics results on the further page see
[the obstruction to a projective lift](states/LIFTS.md).

[abc]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/further/statements/AbcConjecture.lean
[further]: https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html
[parent]: https://math.mit.edu/~drew/alpoge-anon-claude/index.html
[vojta]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean
[es]: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean
