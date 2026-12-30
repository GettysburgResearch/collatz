# A fixed odd count for arithmetic progressions and independence on every slice

**Proposed written theorem.** Let $Q\ge1$, $0\le c<Q$.
Use the labels of [Pair](Pair.md). Suppose the odd-index sequence
is not eventually constant. Then, subject to [All](All.md) and
its written inputs, every series
$$
                 V(z)=\sum_{n\ge0} f_{Qn+c} z^n
$$
has **all** its dyadic dilations algebraically independent over
$\overline{\mathbb F}_3(z)$, allowing one arbitrary dyadic
rotation at each index. In particular the condition would hold
on every progression for a nonconstant exact component indicator.
The statement for **transcendence of V alone** uses only
[Pair §1](Pair.md) and the elementary construction below.

For context, sufficiency of every arithmetic progression is a
theorem of [K. Monks](https://monks.scranton.edu/content/pubs/SufficiencyRev4.pdf).
Bounded inverse paths with a controlled number of odd steps appear
in [Monks, Monks, Monks and Monks, §4](https://www.mathematicalgemstones.com/maria/papers/mmmm.pdf).
[PR 215, Arithmetic progression floor](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)
gives much stronger logarithmic routing and multiplicity estimates
using analytic inputs. The following weaker elementary routing
argument gives an alternative without those inputs, and a convenient
way to pass from one series to an entire family of dilations.
The key point is **one common number of inverse odd steps**
for all starting units. The total number of steps is allowed to vary.

## 1. A finite inverse graph

Write $Q=2^s3^b M$ with $\gcd(M,6)=1$. The shortcut is T as in
[All](All.md). The class $c\bmod 2^s$ fixes a chronological
parity prefix of length s, say with w odd departures. Applying
this prefix to $c+2^s n$ gives $T^s c+3^w n$.
Consequently the desired class $c\bmod Q$ can be reached by
first reaching the class
$$
                         T^s c\bmod 3^{b+w}M                       \tag{1}
$$
in reverse and then undoing the s steps. Indeed the affine
formula inverts on exactly those integers and every reverse
step is legal. For $c=0$ use $T(0)=0$ when describing the class.
Positive inputs to the inverse steps give positive outputs.

Let $o=\operatorname{ord}_M2$ with $o=1$ for $M=1$. Choose
$$
    r=\max(1+v_3(o),\, b+w,\,1),\qquad
      D=2\cdot 3^{r-1},\qquad L=\operatorname{lcm}(D,o).
$$
In one block make $g-1$ reverse doublings and one inverse odd
step, sending $y\mapsto(2^g y-1)/3$.
At the current trit state $z=y\bmod 3^r$, always a unit before
this move, prescribe a target trit state u and a positive
exponent class g modulo L with
$$
                         2^g z\equiv 3u+1\pmod{3^r}.              \tag{2}
$$
Every u is possible since two generates the units modulo $3^r$
by $v_3(4^{3^j}-1)=j+1$. The class in (2) can be implemented
by an actual gap $1\le g'\le3L$, with $g'\equiv g\bmod L$.
Indeed $2^L$ has order three in the kernel reducing from
$3^{r+1}$ to $3^r$, since $v_3(L)=r-1$ and L is even.
Choose the representative giving
$2^{g'}y\equiv3u+1\pmod{3^{r+1}}$. This verifies integrality
and the full next state u.

The simultaneous action modulo M is the affine permutation
$$
                        Y\mapsto(2^g Y-1)/3 .
$$
Thus a prescribed path in this finite graph acts on the residue
modulo M independently of hidden higher trits. Use a first
block from any state to 1, then a number of loops at 1, then
one last block from 1 to the trit state required in (1).
The last target state need not be a unit. The two endpoint
blocks are permutations modulo M. It remains only to connect
any two residues modulo M by a fixed number of loop blocks.

## 2. A pair of moves that separates every frequency

Assume $M>1$, as otherwise no intermediate moves are needed.
One loop A has gap class 2. In coordinates $X=Y-1$ it is
multiplication by $v=4/3\bmod M$. Make a random two-block loop
B by choosing a uniform unit u modulo $3^r$, going from 1 to u
and back to 1, each time independently choosing a uniform
allowed exponent class modulo L conditional on u. In the X
coordinate write $B(X)=w_B X+\delta_B$.

For **every** prime divisor p of M,
$$
                         \Pr(p\nmid\delta_B)\ge1/2.                \tag{3}
$$
Let $d=\operatorname{ord}_p2$. If $d\nmid D$, the first
multiplier $2^g$ conditional on u is uniform over a coset
of a subgroup with at least two elements modulo p. The two-block
output from $Y=1$ cannot equal 1 with probability more than
one half, by conditioning also on the second multiplier.
If $d\mid D$, define a character on the trit unit group by
$\chi(2^g)=2^g\bmod p$. It factors through modulus $3^{e+1}$
where $e=v_3(d)$, and $e\ge1$ because $d\mid2$ is impossible
at $p\ge5$. On the three lifts from $3^e$ to $3^{e+1}$ its
values are distinct by order. The two multipliers in B
modulo p are now $\chi(3u+1)$ and $4/\chi(u)$.
Returning $Y=1$ to itself requires
$\chi(3u+1)=1+3\chi(u)$. Conditional on u modulo $3^e$,
the left side is fixed and the right side takes three distinct
values. This proves (3).

## 3. A direct Fourier bound

Put $N=1+\lceil\log_3 M\rceil$ and shuffle the B loop among
N copies of A. More precisely, independently of B choose j
uniform from zero through N and apply
$A^j\circ B\circ A^{N-j}$. The output is
$$
                        v^N w_B X+v^j\delta_B .
$$
For a nonzero frequency $l\bmod M$ choose any prime divisor
of $M/\gcd(l,M)$. By (3), $l\delta_B$ is nonzero modulo M
with probability at least one half. On that event put
$c=(v-1)l\delta_B$, also nonzero. Among $0\le j<N$ some
$v^j c$ has balanced representative of absolute value at least
$M/8$. Otherwise consecutive representatives $u_j$ would
satisfy $3u_{j+1}=4u_j$ over the integers by the bound
$7M/8<M$ on the difference. Then $3^{N-1}\mid u_0$, impossible
as $3^{N-1}\ge M$.

Thus on this event at least one adjacent pair among the phases
$\exp(2\pi i l v^j\delta_B/M)$ has difference of angles of
absolute value at least $\pi/4$ modulo a full turn, taking
the shorter angle. The modulus of their sum is at most
$2\cos(\pi/8)$. By conditioning on B and averaging, the
operator of one shuffle maps each nonconstant character into
a combination of nonconstant characters with sum of absolute
coefficients bounded by
$$
                 1-\frac{1-\cos(\pi/8)}{N+1}
                      \le 1-\frac1{16(N+1)}.
$$
There is no constant character since the slope is invertible.
Iterate
$$
                      t=\lceil16(N+1)\log(2M)\rceil
$$
independent shuffles. The modulus of every nontrivial character
expectation from any start is now at most $1/(2M)$. Fourier
inversion gives probability at least $1/(2M)$ at each endpoint.
This proves reachability with exactly $(N+2)t$ blocks.

In particular for **every positive ternary unit y** there is
a legal inverse path to the target class modulo Q with exactly
$$
                q=2+(N+2)t+w
$$
inverse odd steps and total length at most $3L(q-w)+s$.
Use $t=0$ when $M=1$. Thus the odd count is
$O(1+s+\log^3(2M))$. The total length estimate is much weaker
than the analytic result cited above. Every gap bound here
is explicit. The number of paths is finite when Q is fixed.

## 4. Transfer to one arithmetic slice

Let the sign multipliers on the even and odd rules be
$a_0,b_0\in\mathbb F_3^\times$, respectively. Partition odd
sequence indices n by
$$
                    n=Jn'+r',\qquad J=M3^{q+b-1},
                     \qquad 0\le r'<J .
$$
For each class choose the path from $y=3r'+2$ in §3.
Use it unchanged on $3n+2=y+3J n'$. If its total length
is k, the new final address is
$$
                    x+2^k 3^b M n'
                    =c+Q\big(u+2^{k-s}n'\big)                    \tag{4}
$$
with $x\equiv c\bmod Q$ the first output, $u=(x-c)/Q\ge0$.
Every inverse step remains legal since the initial increment
has at least q powers of three available. The intermediate
addresses all tend to infinity with $n'$.
Using the label rules gives
$$
  f_{2n+1}=b_0 \big(a_0^{k-q}b_0^q\big)^{-1}
                        f_{c+Q(u+2^{k-s}n')}
$$
off a finite set for each class. The right side reads a purely
binary subsequence of V. This is why q was made independent
of y.

Suppose a polynomial dependence at distinct rotated dyadic
indices of V exists. Then its unrotated dilations have finite
transcendence degree by [All §1](All.md). The same is true
including all dyadic rotations, by the backwards argument in
[Arcs §1](Arcs.md), also immediate in the algebraic case.
Every binary subsequence in (4) inherits finite transcendence
degree of its dyadic dilations. Indeed after a fixed binary
substitution the sequence series is a projection by rotations
times a monomial, up to a finite Laurent polynomial to allow
$u\ge2^{k-s}$. A common substitution preserves transcendence
degree since the base change is algebraic.

Substitute $z^J$ in these finitely many subsequence series,
multiply by the corresponding monomials and add. The resulting
odd sequence series has finite transcendence degree under the
dyadic dilations, contradicting [All](All.md) for G after
multiplication by z and one more doubling substitution.
If V itself were algebraic, the same construction would make G
algebraic, already contradicting [Pair §1](Pair.md).

**Boundary.** Direction matters. The path bound forces a
representative of any component in each progression, possibly
very far above its least representative. It supplies no short
path to a smaller integer. A theorem giving sufficiently low
algebraic complexity of even one progression of actual basin
labels remains missing.

## 5. Compact digit machines on only one progression

For an **exact** invariant binary label f, if the sequence
$n\mapsto f_{Qn+c}$ is automatic in any integer base $d\ge2$,
then f is constant on the positive integers. This version uses
no algebraic-independence theorem. It also means that the compact
digit machine in [CompactMachines](CompactMachines.md) would
suffice on just one arithmetic slice of an actual basin label,
with the same uniform boundedness and separation conventions.

Indeed the binary subsequences and the interlacing in §4 preserve
automaticity in base d. For a fixed affine subsequence one can
compute its argument from low digits to high digits with a
bounded multiplication carry and flush the carry at the end.
For interlacing, compute the remainder and the quotient by a
fixed J by long division from high digits to low digits. Run
the finitely many section automata in parallel and choose the
output at the end by the remainder. Either direction of reading
is available by reversal of regular languages, and initial
exceptions can be stored separately. Thus $v(n)=f_{2n+1}$
would be automatic in base d.

Here are details of the interval argument for the odd subsequence.
Every nonempty color has an odd representative $y\equiv1\bmod3$.
Take an odd shortcut step and remove powers of two to obtain a
unit, then use one inverse odd block $y'=(2^g y-1)/3$ with
$2^g y\equiv4\bmod9$ to achieve residue 1. All moves preserve
color. From this representative take j further such blocks with
arbitrarily large gaps. They have even gaps since each source is
1 modulo three. The logarithm to base four of the resulting odd
unit can thus be made arbitrarily close modulo one to
$\log_4 y-j\log_4 3$. Take a finite selection of j so that these
phases have gaps as small as desired, using the irrationality of
$\log_4 3$. From each resulting point u a final block with
arbitrary positive even gap $2k$ gives odd points
$(4^k u-1)/3$ of the same color. Their base-four logarithms
are $k+\log_4 u-\log_4 3+o(1)$. Consequently every color meets
every fixed relative interval $[aX,b'X]$, $0<a<b'$, among the
odd addresses for all sufficiently large X. The same holds on
passing to the odd sequence index.

The elementary merging argument cited in CompactMachines §4
gives arbitrarily long monochromatic intervals, hence also
arbitrarily long such intervals in the odd sequence. The same
aligned base-d blocks and repeated prefix state as there now
contradict the presence of another color. All positive inputs
have the color of their odd part. This proves the assertion.
