# Binary and ternary kernels without a density assumption

**Proposed written theorem.** This replaces the input on the
distribution of components in [LABELS §6](LABELS.md) for the
purpose of proving transcendence. It uses the classical
[Cobham theorem](https://doi.org/10.1017/CBO9780511546563.012)
on simultaneous automaticity in multiplicatively independent
bases. No analytic Collatz estimate is needed.

Let f be a binary label on the positive integers with
$f(Tx)=f(x)$ for all $x>B$, where $T(2n)=n,\ T(2n+1)=3n+2$.
Assign any value at zero. Let F and Z be the generating series
over $\mathbb F_2$ of $f(n)$ and $f(3n)$ respectively.
The following are equivalent.

1. F is algebraic over $\overline{\mathbb F}_2(X)$.
2. Z is algebraic over this field.
3. There is a constant c such that f differs from c only on a
   finite set together with finitely many rays
   $\{2^i u:i\ge0\}$ with u odd and divisible by three.

When $B=0$, each condition implies **constancy on all positive
integers**. So the transcendence requirements on both F and Z
in the application to a proper nonempty union of components
are unconditional. There is no requirement that the number
of components be finite.

## 1. Legal inverse paths in two kernels

The base-b kernel of a sequence v consists of
$n\mapsto v(b^j n+r)$ for $j\ge0,\ 0\le r<b^j$. Finiteness
is the kernel criterion for b-automaticity. By the elementary
section argument of [LABELS §6](LABELS.md), algebraicity in
either of the first two conditions implies finiteness of the
corresponding binary kernel.

For every $l\ge1$ and $1\le c<3^l$ coprime to three, the
sequence
$$
                          f(3^l n+c)                              \tag{1}
$$
agrees for **every $n>B$** with a member of the binary kernel
of f. To see this, start at the positive integer c. Before each
reverse odd step choose $e\in\{1,\ldots,6\}$ with
$2^e c\equiv4\bmod9$, using the current value in place of c.
This is possible since 2 generates the units. Take $e-1$
reverse doublings and the reverse odd step to $(2^e c-1)/3$.
This is positive, odd, and again a ternary unit. Use l such
gaps, of total length t. Apply the same inverse path to
$3^l n+c$. At each stage the coefficient of n is an integer
$2^i3^{l-j}$ with $j\le l$ odd inversions, and the constant
term is the same positive integer as for the path from c.
Thus every step is legal and all intermediate inputs exceed
B for $n>B$. The final address is $2^t n+r$, where
$0<r<2^t$ since each reverse odd step strictly decreases the
result compared with multiplication by $2/3$ and $c<3^l$.
This proves the assertion.

Even if only Z is algebraic, f has finite binary kernel.
Here are details. Call $z(n)=f(3n)$. For $x=9n+a$,
$0\le a<9$ and $3\nmid a$, choose $e\in\{1,\dots,6\}$ with
$2^e a\equiv1\bmod9$. Then by the inverse path through a
multiple of three,
$$
           f(9n+a)=z(2^e n+(2^e a-1)/9)
$$
for all sufficiently large n. For $a=0,3,6$ the answer is
$z(3n+a/3)$ directly.

A fixed affine subsequence $z(A n+b)$ with $A,b\ge0$ has finite
binary kernel if z does: on a binary class divide $A r+b$
by $2^j$ and use one of the kernel sequences of z on input
$A n+\lfloor(A r+b)/2^j\rfloor$, with bounded added term.
Also interlacing nine such sequences preserves finiteness:
on input $2^j(9n+a)+r$, divide $2^j a+r$ by nine to find
the selected sequence and a binary kernel index below $2^j$.
Thus a binary section of the interlacing is an interlacing of
nine elements of a fixed finite list. Finite initial exceptions
preserve this conclusion.

## 2. Constancy of the odd sequence

Suppose now f has finite binary kernel. Then $v(n)=f(2n+1)$
has finite binary kernel. It agrees for large n with $f(3n+2)$.
The ternary kernel of the latter consists entirely of sequences
(1), hence is finite by §1: the possible exceptions in their
inputs are confined to $0\le n\le B$. Thus v has finite ternary
kernel too. Cobham's theorem gives an eventual period M for v.

The two identities
$$
                         v(4n+2)=v(n),\qquad v(4n)=v(3n)           \tag{2}
$$
hold for all sufficiently large n. Indeed $8n+5$ reaches
$3n+2$ through two further halvings after its odd step,
and $8n+1$ reaches $6n+1$ after one further halving.
Choose M to be the least positive eventual period. If M is
even, the first identity gives $M/2$ as an eventual period.
If M is divisible by three, the second gives
$v(4n+4M/3)=v(4n)$ eventually, since the right argument changes
by M. As M is odd, $4n$ covers every residue, so this gives
a period $M/3$ as well.

The eventual coloring on $\mathbb Z/M$ is therefore invariant
under the permutations $n\mapsto4n+2$ and $n\mapsto4n/3$.
Composing them in opposite orders gives two maps with the
same slope whose intercepts differ by $2/3$ up to sign.
Their quotient by composition is a translation generating
the entire group. This proves eventual constancy of v.

All sufficiently large integers in residue 2 modulo three
then have this same color, and those in residue 1 do too by
doubling. Every sufficiently large odd integer already has
that color. Factoring powers of two from a large multiple
of three now gives the asserted condition 3: outside a bounded
set the only exceptions can lie on rays from bounded odd
multiples of three. Under exact invariance (2) holds at every
n, so iterating the first identity makes v constant everywhere.
All positive integers reduce to their odd parts.

## 3. Converse

On each exceptional ray, the color is eventually constant by
the even rule. A tail on a single ray has generating series H
satisfying $H+H^2=X^d$ for the first exponent d of that tail.
The analogous sequence at multiples of three uses the ray
with exponents divided by three. Thus both F and Z are sums of
a rational series and finitely many algebraic series, proving
the converse. The restriction to multiples of three matters:
a ray from three alone has a binary indicator invariant away
from a finite set, but is neither empty nor eventually constant
on all positive inputs.
