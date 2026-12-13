# Comparing several ordinary trajectories with no reference heights

**PROPOSED written theorem.** Use the positive integer shortcut
map $T(2z)=z,\ T(2z+1)=3z+2$. For the whole binary trace
function $b_k(x)$ of [Short](../lichtman-traces/Short.md), set
$$
           B_k(x)=(b_k(x+1),b_k(x+2),b_k(x+3)).
$$
The three consecutive shifts play a role in the proof.
[A single trace with a fixed quadratic factor](Packed.md) also
suffices on odd degrees divisible by 31. None
of the comparisons below specifies a target integer. Instead
we compare dates on the same or on different ordinary paths,
with **no launch or observation heights** in the bounds.

## 1. Two consequences

Use the constants $P,C$ of [Systems](Systems.md) with nine
variables and degree three. For any integer $M\ge2$ choose the
least odd $d\ge C\log_2(3M)$. Give $1\le m\le M$ prime to P
probability proportional to $\varphi(m)$, and set $k=dm$.

**Returns on one path.** Let x be odd and positive, and
$0=t_0<t_1<\cdots<t_l=h$ with $l\ge1$. Put
$g=\gcd(t_1,\ldots,t_l)$. Unless the first h actual parity bits
on x are repetitions of a single word of length g,
$$
 \Pr\{ B_k(x)=B_k(T^{t_1}x)=\cdots=B_k(T^{t_l}x)\}
                   \ll M^{-2}(1+h/d).                            \tag{1}
$$
In particular, at the three dates $0,s,s+t$ the two successive
parity blocks must be powers of the same word if (1) fails
with the constant in the proof. The basic two-date case by
itself has no restriction.

**Two arbitrary launches.** Let $x,y$ be any positive integers.
If their parity words on $0,\ldots,h-1$ disagree at two or
more dates, then
$$
        \Pr\{B_k(T^i x)=B_k(T^i y)\ \ (0\le i\le h)\}
                   \ll M^{-2}(1+h/d).                            \tag{2}
$$
It suffices to test two disagreement dates and their immediate
successors. Allowing a single disagreement is necessary, as
shown in §5.

The constants in (1) and (2) are absolute. The number of
observations does not multiply the error. We prove a more
general statement for a graph of observations below.

## 2. Three translated ratios

Here is a rigidity fact for **rational exponents**, needed
since the degrees k are odd. Suppose $X,Y\in\mathbb C$ and
$$
          Y+c=P_c(X+c)\quad(c=1,2,3),\qquad
             P_c=2^{h_c},\quad h_c\in\mathbb Q .
$$
Then $Y=X$.

Indeed, if $X\ne Y$, the three $P_c$ are distinct and none
equals one. Put $a=P_1,b=P_2,c=P_3,e=1$. The three numbers
$1/(P_i-1)=(X+i)/(Y-X)$ form an arithmetic progression.
Equivalently their associated cross ratio satisfies
$$
                      (a-c)(b-e)=2(a-e)(b-c).                    \tag{3}
$$
Among the four distinct positive powers, the two smallest
cannot both belong to the pair $\{a,c\}$ or both to
$\{b,e\}$. In either case $(a-b)(c-e)>0$ but
$(a-e)(b-c)<0$, whereas subtracting $(a-e)(b-c)$ from (3)
gives equality of those two products.

Expand each side of (3) in signed powers of two, including the
factor two on the right in each exponent. The unique smallest
exponent on the left is the sum of the two smallest exponents,
by their separation between pairs. Every exponent on the
right is at least one higher. A signed sum of powers of two
with rational exponents cannot vanish if the smallest exponent
occurs only once. Divide by that term and use the basis
$1,2^{1/w},\ldots,2^{(w-1)/w}$ for a common denominator w,
by Eisenstein. The coefficient at 1 is odd. This contradiction
proves the fact, without any assumption of integrality of X
or Y.

## 3. A graph of comparisons

Fix r actual positive launches $x_i$. Along each given path
consider the formal maps on a *variable* launch Z obtained by
retaining its observed bits:
$$
          L_{i,t}(Z)=2^{-t}\big(3^{q_{i,t}} Z+C_{i,t}\big),
          \qquad 0\le t\le h .
$$
Here q counts odd departures, and $C_{i,t}$ is the integer
word intercept before division by $2^t$, so
$0\le C_{i,t}\le4^t$, as in
[Contacts](../lichtman-traces/Contacts.md).
The formal map need not follow the parities of an arbitrary
substituted Z. It is the true iterate on $x_i$.

Take any connected graph on the r launches, allowing loops
and multiple edges. A directed edge from i to j compares
a date s on i to a date t on j. Give it weight
$q_{j,t}-q_{i,s}$, negated when traversing it backwards. Require

* some closed walk has nonzero weight, and
* there is no simultaneous rational solution $(Z_i)$ to
  $L_{i,s}(Z_i)=L_{j,t}(Z_j)$ on all the edges.

With the constants in Systems for $3(r+1)$ variables and
degree $r+1$, the conclusion is
$$
 \Pr\{ B_k(T^s x_i)=B_k(T^t x_j)\ \text{on every edge}\}
                     \ll_r M^{-2}(1+h/d).                        \tag{4}
$$
For $r\le2$ both cases use the constants in §1 by padding
with unused variables.

Choose a spanning tree and one further edge giving a fundamental
cycle of nonzero weight. Such an edge exists, since if all
fundamental cycles had weight zero, the path weights on the tree
would express every edge weight as a difference of vertex
potentials. The r unshifted affine equalities on these edges
have a unique rational solution. Indeed in the homogeneous
system the slopes around the cycle have product
$3^a2^b$ with $a\ne0$ and $a,b\in\mathbb Z$. It cannot be one.
All variables thus vanish in the homogeneous system by
connectedness. Choose **one** additional edge violated by the
unique rational solution. It suffices to test these $r+1$
edges.

At a degree giving the trace equalities, each retained edge
f and each $c=1,2,3$ give the congruence
$$
      L_{j,t}(x_j)+c\equiv Y_{f,c}\big(L_{i,s}(x_i)+c\big)
                              \pmod{2^k-1}                         \tag{5}
$$
with some $Y_{f,c}$ a nonnegative integral power of two,
since k is odd. Multiply each equation by $2^{s+t}$. Form
the matrix of these affine equations in the r variables
$Z_i$, keeping the constant column. Its entries are integer
polynomials affine linear in the variables $Y_{f,c}$. All
$(r+1)$-rowed minors vanish modulo $2^k-1$ at those powers.
Indeed the vector with entries $x_i$ and final entry 1 is
in the kernel over this ring, so one can use the adjugate.
The minors have degrees at most $r+1$ and coefficients of
bit length $O_r(1+h)$.

Unless (4) holds, Systems now gives a simultaneous zero of
all the minors with every $Y_{f,c}$ a positive rational power
of two. The first r columns still have rank r. To verify
this, take one c per edge and run the same homogeneous
argument. A product around the chosen cycle now differs
from $3^a2^b$ by a power of two of rational exponent. It
still cannot equal one, by clearing denominators in the
exponents and using unique factorization. Thus the augmented
rank bound produces a solution over $\mathbb C$ with constant
coordinate one. The three-ratio fact of §2 gives
$L_{j,t}(Z_j)=L_{i,s}(Z_i)$ on every selected edge.
The first r unshifted equations have their unique rational
solution even over $\mathbb C$, and it violates the extra
edge. This contradiction proves (4).

## 4. Applying the graph

For (1) use one vertex and compare time zero with each $t_j$.
Every positive-time loop has positive weight as x is odd.
If the affine equalities have a common solution z, then
$z=C_{1,h}/(2^h-3^{q_{1,h}})$ has odd denominator.
Use parity on rationals with odd denominator, reducing
numerator and denominator modulo two. The prescribed h bits
are the true bits for this rational z. In fact
$2^h z=3^{q_{1,h}}z+C_{1,h}$, and the first parity is forced
by reducing modulo two since all remaining slope numerators
are odd. Remove that step, which leaves another rational of
odd denominator, and repeat. The rational path returns to z
at every listed date. Its least positive period divides all
those dates, hence divides g. This forces the actual h bits
on x to repeat with block length g. No identification of
the ordinary launch with that rational point is needed.

For (2) take two disagreement dates, restart at the first,
and let the second now have index $j>0$. Compare corresponding
dates $0,1,j,j+1$ on the two paths. The first two edges give
a closed walk of nonzero weight. Simultaneous affine equalities
at 0 and 1 force the common launch to be $-1/2$, by equating
the two different branch formulas. At $j,j+1$ the same
calculation forces the common value at j to be $-1/2$.
But a formal iterate of $-1/2$ at date j has the form
$$
             \frac{-3^q+2C}{2^{j+1}},
$$
with odd numerator, which is impossible. This also covers
$j=1$, with the overlapping date tested once. Now (4) applies.

## 5. Sharp obstructions at finite heights

For a single mismatch, prescribe different first bits and
identical subsequent bits through date $h-1$ for two launches.
Each finite word is realized by one residue class modulo
$2^h$, by the parity bijection. Each extra bit selects one of the two
lifts of a prefix residue, since the slope numerator is odd.
In addition require both
launches to be congruent to $-1/2$ modulo the lcm of every
$2^k-1$ in the test. The Chinese remainder theorem gives
arbitrarily large positive integer launches. The first
formal branch values at $-1/2$ agree, and subsequent
branches are identical. Thus corresponding states are
congruent modulo every tested modulus through h, giving
agreement of every translated trace despite the mismatch.

For (1) the word consisting of repetitions of 10 has rational
fixed point 1 at the even dates. Choose an arbitrarily large
positive launch congruent to 1 modulo $2^h$ and all the
tested odd moduli. It has those bits on the first h dates
and the same readings at all even dates, though its actual
even-date states strictly decrease while above 1. These
examples use changing finite witnesses. The estimates neither
force a periodic word on any given ordinary path nor turn a
repeated finite word into an all-time return.

## 6. Finite checks

[ThreeShifts.lean](ThreeShifts.lean) verifies the ordered and
valuation argument in §2 given a scale on powers. For rational
exponents with denominator w, on the field generated by
$2^{1/w}$ one may give a nonzero
$\sum_{i=0}^{w-1}a_i 2^{i/w}$ the integer value
$\min_{a_i\ne0}(w v_2(a_i)+i)$. It is additive on products
since the unique minimizing terms multiply, with any carry
modulo w contributing a factor of two. On a difference of
distinct powers the smaller exponent gives its value after
multiplication by w. The formal lemma restricts the
scale properties to a specified carrier, here that real field.
The written proof of §2 also covers complex X and Y. For the
formal real version this suffices in §3 as the full-rank
system yielding those inputs has real coefficients.
The file also proves the arithmetic contradiction at two
mismatches, for a positive formal length and odd slope numerator.

[check_coincidences.py](check_coincidences.py) compares the
formal fixed points for 36,868 prefix pairs and verifies 254
one-mismatch constructions through odd degrees 3, 5, 7, 9, 11
plus the repeated 10 example. Run from this folder with
Mathlib available and Python assertions enabled.

~~~sh
lean ThreeShifts.lean
python3 -B check_coincidences.py
~~~

The algebraic lifting and the uniform estimates are written,
outside these finite checks.
