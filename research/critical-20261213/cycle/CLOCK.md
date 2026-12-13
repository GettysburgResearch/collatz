# The square-root period lower bound

**Proposed deduction from the December 11 OpenAI result.** We use
one specific external theorem. The application below is a written
argument. We inspected the statement, definition and short proof
at the link, without rebuilding the external Lean development.

## Which theorem?

At [openai/math, revision 0a7d702](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md)
see the actual [field definition and theorem, lines 15–64](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L15-L64)
in the CurvePeriods namespace. The theorem
**irrationality_exponent** gives exponent two for each irrational
real number whose complex image belongs to the indicated field.
The field operation matters for a ratio of logarithms.

Take the affine curve with ring $\overline{\mathbb Q}[t,t^{-1}]$,
a localization of the affine line, smooth with free differential module
of rank one. For $m=2,3$ use evaluation at $t=m^s$ for real $s$.
The restrictions of every Laurent polynomial are continuously
differentiable and have algebraic values at $s=0,1$. The one-letter
integral with the single pair $(t^{-1},t)$ is
$\int_0^1 m^{-s}(m^s)'ds=\ln m$. This checks both generators in
the definition. Thus the field contains
$\gamma=(\ln 3)/(\ln 2)$, which is irrational by unique factorization.

The supremum in the cited statement ranges over exponents attained
for arbitrarily large denominators. Consequently, for **every**
$\epsilon>0$, for all sufficiently large positive integers $q$ and
every integer $a$,
$$
                   |\gamma-a/q|\ge q^{-2-\epsilon}.                \tag{1}
$$
There is no coprimality restriction or effective threshold used here.

## What this says on a cycle

For a primitive odd cycle $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$,
write $p$ for its length, $s=\min x_i$, $X=p/\sum_i 1/x_i$
for its harmonic mean, $A=\sum_i a_i$, and $q=p/\gcd(A,p)$.
Multiplying the equations gives
$$
 0< A/p-\gamma
    =\frac1p\sum_i\log_2(1+1/(3x_i))
    <1/(2X).
$$
Thus as $X\to\infty$ the reduced denominator tends to infinity.
From (1) we get
$$
          p\ge q>(2X)^{1/(2+\epsilon)},\qquad X\ge s.              \tag{2}
$$
In particular the square-root exponent holds even after reducing
the two clocks, and with the harmonic mean in place of the minimum.
Since each positive odd state lies on at most one primitive cycle,
bounds for all sufficiently large $s$ omit at most finitely many
cycles. These exceptions are unlocated.

For comparison the exponent three used in earlier packets gave
only the cube root. The upper bound in [BANDS](BANDS.md) lies
strictly between those two powers. No claim about an explicit last
exception or the whole Collatz conjecture follows from (1).
