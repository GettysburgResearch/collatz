# Sparse divided coefficients over the field of integral ordinary series

**Explore · PROPOSED, unconditional.** This supplies a last step for
[PrimePositions](../PrimePositions.md) after the reduction to boundedly
many periodic pieces per octave. It uses the simultaneous-denominator
argument of [Joint §1](../Joint.md). No shift-disagreement lower bound
or tensor curve hypothesis is needed here.

Put $\mathcal O=\overline{\mathbb Z}$, the ring of all algebraic integers,
and $K_{\mathbb C}=\mathbb C(\operatorname{Frac}(\mathcal O[[t]]))$.
Use $D=d/dt$ and $[n]Y=n![t^n]Y$.

## 1. Sparse exponential series

Fix a finite list $Y_1,\ldots,Y_l$ of series with divided coefficients
in the ring of integers of one number field. Assume that the absolute
values of all conjugates of $[n]Y_i$ are at most $\exp(O(n+1))$ and
that the combined support has $O(1)$ positions in $[N,2N]$ uniformly
for integer $N\ge1$.

**L3.** If these series satisfy a nonzero algebraic differential
relation over $K_{\mathbb C}$, then there exist polynomials
$P_{i,a}(t)\in\mathcal O[t]$, finitely many and not all zero, with
$$
                     \sum_{i,a}P_{i,a}(t)D^aY_i
                                      \in\overline{\mathbb Q}[t].       \tag{1}
$$
Thus any such dependence implies a linear differential relation with
polynomial right-hand side.

Indeed a finite list of the jets involved in the equation has ordinary
coefficients in one number field. Differentiation only shifts their
divided entries, so their combined support still has $O(1)$ entries
per octave. For each prime $p$, at any place over it all their ordinary
coefficients before degree $p$ are integral. Beyond that degree the
nonintegral positions split into groups of bounded cardinality separated
by at least $\lfloor\sqrt p\rfloor$. In fact join successive positions
at smaller distances. If $K$ bounds the number per octave, the first
$K+1$ positions of one group starting at $n\ge p$ would all lie in
$[n,n+K\sqrt p]\subset[n,2n]$ for large $p$.

Apply [Joint §1](../Joint.md) contrapositively to this finite list of
jets. There is a nonzero polynomial row over $\overline{\mathbb Q}$
whose value $B$ has ordinary coefficients integral at every place
outside a finite set of rational primes $S$. Clear the fixed algebraic
denominators of the row. The divided entries $[n]B$ are now algebraic
integers in one number field. They have the same exponential bound on
all conjugates, since multiplication by $t^j$ introduces only a fixed
shift and the factor $n^{\underline j}$. But
$$
              \frac{[n]B}{L_n}\in\mathcal O,\qquad
              L_n=\frac{n!}{\prod_{p\in S}p^{v_p(n!)}}.
$$
At places over $S$ this uses integrality of the divided entries, and
elsewhere integrality of the ordinary entries. We have
$\log L_n=n\log n+O_S(n)$ by the factorial valuation formula.
For all large $n$, every conjugate of the displayed quotient has
absolute value less than one, so the quotient is zero by the norm.
This proves (1).

## 2. A bound from the first state of a periodic piece

Write $T(2u)=u,\ T(2u+1)=3u+2$, $X_i=T^i(x)$ on positive integers,
$e_i=X_i\bmod 2$. Suppose throughout that the orbit escapes and that
for one constant $C$ the parities on every sufficiently late $[N,2N]$
are covered by at most $C$ consecutive pieces, each of period at most
$C$. Under these two assumptions, **$X_i$ exceeds every fixed power
of $i$ eventually**.

For a piece of length $L$ starting at $i$, repeat its period of
length $a\le C$ starting in the specified phase. Its affine period map
is $(3^qZ+b)/2^a$, with $q$ ones. This has a rational fixed point
$z=c/d$ with odd positive denominator since $2^a-3^q$ is odd.
Following the period from $z$ gives rational states integral at two
at all steps. Indeed if a negative 2-valuation occurs, either branch
decreases it by one thereafter, contradicting the return. Following
the same first $L$ letters from $X_i$ gives ordinary integers. After
$L$ steps the difference is $3^{q'}2^{-L}(X_i-z)$ with $q'$ the
number of ones in the piece. Therefore $2^L\mid dX_i-c$. This
integer is nonzero. Equality would make $X_i=z$ a positive integer
with a periodic continuation integral at two, and at each step
there is a unique branch staying integral at two. It would follow
the genuine orbit, contradicting escape. There are only finitely
many $c,d$ for the allowed periods, hence
$$
                         L\le \log_2(X_i+1)+O_C(1).
$$
Now $X_{i+L}+1\le(3/2)^L(X_i+1)$. Iterating the length estimate and
this growth bound over the at most $C$ pieces starting from $i=N$
gives $N\ll_C \log(X_N+1)$. This proves even an exponential lower
bound under the two assumptions.

## 3. Applying the sparse argument to powers and bits

Under the assumptions of §2 put $F_k=\sum X_n^kt^n/n!$ for $k\ge1$
and $F_0=\sum e_nt^n/n!$. We show that these series are jointly
differentially independent over $K_{\mathbb C}$.

If a finite list were dependent, choose $d$ at least the largest
used power. Apply a single nonzero operator $M(D)$ to each series,
where $M$ is a nonzero integer multiple clearing the denominators of
$$
                \prod_{a=1}^C\prod_{q=0}^a\prod_{j=0}^d
                           (Z^a-(3^q2^{-a})^j).
$$
The transformed series are still differentially dependent. Indeed
for $m$ dependent series, their jets through order $h$ have
transcendence degree at most $(m-1)h+O(1)$ over the differential base
field. Choose one participating series in a minimal dependent subset,
then a differential equation over the differential field of the others
of least order and least degree in its top derivative. Its evaluated
partial in that derivative is nonzero by minimality. Repeated
differentiation therefore expresses higher jets using boundedly many
initial jets of the selected series and jets through order $h+O(1)$
of the other $m-1$ series. The bound persists after a fixed shift of
orders and rules out independence of the transformed list.

Each transformed series has integral divided entries of exponential
size and bounded support per octave. Indeed, on a window inside one
periodic piece, the states at fixed phase are affine in successive
powers of $3^q2^{-a}$, and the bits are periodic. Thus $M$ kills
the window whenever its whole stencil stays in the piece. Only a
bounded margin at each cut or endpoint remains. Apply L3 to get (1).
After composition with $M(D)$ the row of differential operators
on the original series is still nonzero, by its highest derivative
in any used input. Equating large divided entries gives exactly
an eventual **zero** in the form [PrimePositions §4](../PrimePositions.md),
$$
                \sum_j A_j(n,X_{n+j})+\sum_j B_j(n)e_{n+j}=0,
$$
with a formally nonzero row. Indeed at a fixed shift the falling
factorials of different degrees are linearly independent.

Choose a starting offset $-u$ earlier than the terms by at least
two, and express the left side as $R_w(n,X_{n-u})$ by the branch
word $w$, ending with the last bit used or the last branch needed
to compute a state. By §2 and the polynomial root bound, for all
large $n$ the actual word must have $R_w(U,Z)$ identically zero.
In detail, each of the finitely many nonzero polynomials in $Z$ has
coefficients polynomial in $U$, so at $U=n$ its leading coefficient
is nonzero for large $n$ and all roots have magnitude $O((n+1)^B)$
for a fixed $B$. This contradicts the lower bound in §2.

As in PrimePositions §4 at most one last bit for a given prefix can
give an identically zero polynomial. Switching it adds the difference
of the last state polynomial evaluated at $(3z+1)/2$ and $z/2$, plus
the last bit coefficient, for the state $z$ before that step. This
is nonzero by its highest power or its bit coefficient. Thus the
parities eventually follow a deterministic rule with a fixed finite
memory, and are eventually periodic. Two ordinary states with the
same infinite parity sequence coincide by divisibility of their
difference by every power of two. This contradicts escape.

This proves the required conditional implication from the periodic
piece bound to independence. It supplies no upper bound on the
number of pieces for a general launch.
