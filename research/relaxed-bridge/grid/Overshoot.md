# How far must a controlled path climb?

**Explore · PROPOSED.** These two lower bounds require no large table
or assumption on ordinary trajectories. Use slots of at most three
multiplications followed by a division. The peak counts every raw
intermediate value, including the endpoints. No cost is charged for
time or edits.

## Statement

* For $x>1$ with $2^B\mid x+1$, every path to 1 has peak
  at least $(1.89739-o(1))xB$ as $B\to\infty$.
* For $y>1$ with $3^A\mid4y-1$, every path from 1 to $y$ has peak
  at least $(4/\log 2-o(1))y A$ as $A\to\infty$, with natural logarithm.
  Here the path is required to end in a division, as in
  [Three](Three.md). The second bound needs no cap on runs
  of multiplications.

One may take $x=2^B-1$ or $y=(1+3^A)/4$ for odd $A$. In particular
a universal linear bound on peak is impossible in either direction,
even with unlimited edits and time. These are exceptional families.
They are compatible with the almost-everywhere conclusions in
[Typical](../strict/Typical.md).

## Forward

Let $Q_i=3^{a_i}/2^i$ denote the multiplier through slot $i$.
On the signed start $s_0=-1$ the first $B$ slots, if present, are
legal and remain negative integers, by congruence. For each such
prefix the identity
$$
  2s_i+1=Q_i\left(-1+\sum_{j=1}^i\frac1{2Q_j}\right)
$$
follows by substitution in the slot formula. Consequently the sum
is at most $1-1/Q_i$. Hence $Q_i>1$ and the corresponding positive
endpoint exceeds $x$. In particular a path to 1 must have more
than $B$ slots.

For a fixed $l$ a lower bound $L_l$ on the initial sum through
$l$ is obtained by following the larger legal digit at each
slot on $-1$. Indeed, the sum has the recursion
$L=(1+2L')/3^k$ from a first digit $k$ and tail sum $L'$.
The greedy tail has sum at most $1/7$ by the same recursion,
since each greedy digit is at least two. At a first mismatch
the smaller digit therefore has a larger sum even if its tail
is discarded. The common prefix preserves the comparison.
For example $2/(1-L_{32})=2.08450176016836\ldots$.
Here is a short rational check.

~~~python
from fractions import Fraction
s, Q, L = -1, Fraction(1), 0
for _ in range(32):
    k = 2 + s % 2
    Q *= Fraction(3**k, 2)
    L += 1/(2*Q)
    s = (3**k*(2*s+1)-1)//4
assert 2/(1-L) > Fraction(20845017, 10**7)
~~~

Put $M=\max_{1\le i\le B}Q_i$. For $i>32$,
$$
   M/Q_i\ge 3^{\{\log_3 M+i\log_3 2\}}.
$$
The mean of this lower bound is $2/\log 3+o(1)$ by
equidistribution of an irrational rotation, uniformly in the
initial translate. Indeed interval discrepancy tends to zero
by first testing a fixed fine partition, and one may then
approximate the exponential by step functions on that partition.
Combining with the budget at $B$ gives
$M\ge (1/((1-L_{32})\log 3)-o(1))B$.
The value immediately before the division at a maximizing
index is at least $2Mx$, proving the first assertion.

## Reverse

Start at $y$ and follow the path backwards. Through $A$ inverse
multiplications $z\mapsto(z-1)/3$, the same steps are legal on
the dyadic $1/4$ by ternary congruence. Since there is a doubling
first and $1/4\equiv1\pmod3$, there must be at least two
doublings before the first inverse multiplication. From that
point on the dyadic path consists of nonnegative integers.
Immediately after the $i$th inverse multiplication let
$R_i=2^{b_i}/3^i$, counting all doublings so far. The value on
$1/4$ equals
$$
           R_i\left(\frac14-\sum_{j=1}^i\frac1{3R_j}\right).
$$
Thus $R_i\ge4/3$ and the actual endpoint is at least
$R_i(y-1/4)>1$. Extra doublings cannot give 1, so the path uses
more than $A$ inverse multiplications.

With $M=\max_{1\le i\le A}R_i$, now
$M/R_i\ge2^{\{\log_2 M+i\log_2 3\}}$. The mean on the right
is $1/\log 2+o(1)$ uniformly as above. The sum budget gives
$M\ge(4/(3\log 2)-o(1))A$. Immediately before the maximizing
inverse multiplication the actual state is at least
$3M(y-1/4)+1$. This gives the second assertion.
