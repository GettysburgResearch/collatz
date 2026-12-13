# Which periods contribute to the trace?

**PROPOSED written theorem, source-qualified.** The key new step
is to take a limit of the **iterable return map**. A finite set of
starting points converging to a coalescing system would not by
itself suffice. We prove that no additional images persist between
a dense set of sample points. The limiting map is monotone, has
locally finite image, has barriers in both directions and sends
no point onto a jump. Each starting window therefore reaches a
finite set of fixed points under iteration. We transfer that last
statement back to the actual rational dynamics, including equality
of the states.

We use [PR 212, common-base coalescing grade paths][C], including
its fusion statement, [PR 231, PAIR (1)][P], and their indicated
inputs. The only analytic estimate on high states is
[GRID (2)](GRID.md). The normalization of the trace is [TOWER](TOWER.md).
None of the asymptotic assertions in this note is a Lean theorem.

## 1. Statements

Write $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on nonnegative rational
numbers of odd denominator. Denote the number of odd departures
in n steps by $Q_n(x)$. Take
$$
   k=n/2+b_n\sqrt n,\quad b_n\to b\in\mathbb R,\quad
   D=2^n-3^k,\quad d\mid D,\quad D/n^A\le d\le D                   \tag{1}
$$
with n and k integers and A any fixed positive constant. For the
counts use either **all** fractions of denominator dividing d,
or just fractions of **exact** denominator d. Let $G$ be the
corresponding set in $[0,1)$ and $m=|G|=d$ or $\varphi(d)$,
respectively. Set
$$
     \nu=\log 2-\tfrac12\log 3,\qquad
     \psi(b)=\sqrt{2/\pi}\exp(-2b^2).
$$
A primary state means $T^n x=x,\ Q_n(x)=k$. In cycle counts we
use only least period n for the primary part.

1. Take u uniform on G. For every fixed $B>0$, with probability
   tending to one, **all** $u+r$ for integers $0\le r\le n^B$
   reach one and the same primary state at a common multiple
   of n. The multiple can be taken tight in probability. The
   reached state has least period n with probability tending to one.
2. The number of primary states of least period n, at all heights,
   is
   $$
                   (\psi(b)+o(1))\,m/\sqrt n .                      \tag{2}
   $$
   In particular, among length-n words of grade k, the proportion
   with **exact** reduced denominator d is
   $(1+o(1))\varphi(d)/D$. The proportion with denominator dividing
   d is $(1+o(1))d/D$. The error here is relative, including
   when the proportions tend to zero.
3. In the corresponding denominator family, sum over **all**
   positive cycles of every period. Then
   $$
     \boxed{\displaystyle
       \sum_C (|C|\log 2-Q_{|C|}(C)\log 3)
                    =(\nu\psi(b)+o(1))\,m/\sqrt n .}                \tag{3}
   $$
   The whole leading term comes from least period n and grade k.
   Here $Q_{|C|}(C)$ counts once around the cycle. In particular
   (3) evaluates both $B(d)$ and $A(d)$ of TOWER by the respective
   choices of G. For any fixed power B, at most $o(m/\sqrt n)$
   points below $n^B$ belong to the other cycles or to any disjoint
   union of simple escaping rays on which T is injective.

By taking subsequences the errors are uniform for bounded $b_n$,
with $\psi(b_n)$ in the formulas. In contrast with TOWER (3),
no primality or multiplicative order assumption on the exponents
is needed. [EXCHANGE](../swap/EXCHANGE.md) shows that at $d=D$
the total of the other periods in the divisor family can still
be as large as $2^n n^{-1+o(1)}$ from period $2n$ alone.

## 2. An integer coordinate for the return map

Let $u_i$ for $i\in\mathbb Z$ be the orbit of u under multiplication
by three modulo one, with $u_0=u$. This is a permutation of G.
For any integer $r\ge0$ put $x=u_i+r$, and use
$$
         F_n(i,r)=\big(i+Q_n(x)-k,\ \lfloor T^n x\rfloor\big).      \tag{4}
$$
This is an exact lift of $T^n$. Indeed $2^n T^n x\equiv3^{Q_n(x)}x$
modulo one and $2^n\equiv 3^k\bmod d$. Accordingly a pair $(j,s)$
on the right represents $u_j+s$. There is no reduction modulo
the order of three in the first coordinate. In particular an
actual fixed point of (4) is exactly a primary state in that row.
A duplicate representation of a physical state at another i is
harmless.

In each fixed bounded window of $i/\sqrt n$ we use all rows
$0\le r<H$ with $H=\lceil n^K\rceil$, for a sufficiently large fixed
K, e.g. $K>2A+2B+300$. We establish the following local limit:

* At finitely many columns $i=\lfloor s\sqrt n\rfloor$ and row zero,
  the first output coordinates divided by $\sqrt n$ converge
  jointly to
  $$
                   F(s)=B_1(s)-b,                                 \tag{5}
  $$
  where $B_t(s)$ are coalescing Brownian motions started at s of
  variance rate $1/4$. The indicators of **exact equality of the
  full outputs** converge jointly to those of equality in (5).
  The output rows are below H with probability tending to one.
* For a fixed interval $I=[l,r']$, use all integer columns from
  $\lfloor l\sqrt n\rfloor$ through $\lfloor r'\sqrt n\rfloor$.
  Write $N_n(I)$ for the number of distinct output pairs for all
  rows of this rectangle. Then
  $$
        \mathbb E N_n(I)\ \longrightarrow\
                  1+2|I|/\sqrt\pi .                                 \tag{6}
  $$
  The variables are uniformly integrable. This includes a
  singleton interval, with *all* its rows.

## 3. The common binary input and the last few digits

For a fixed window begin with its leftmost column, whose fractional
coordinate z is uniform on G. Relative to it, column j has starts
$3^j z-\lfloor3^j z\rfloor+r$ for $0\le j\le J=O(\sqrt n)$.
Condition on the ternary partition of $[0,1)$ into
$3^J$ equal half-open intervals, so all the floor terms are known.
On each such piece the binary residue of z through
$$
                 t=n-\lceil C_0 n/\log n\rceil
$$
digits is within $\exp(-c n/\log n)$ in sum norm of uniform, for
$C_0$ sufficiently large. Indeed the count for each residue
equals $m/(3^J2^t)$ with absolute error $O(2^{\omega(d)})$ by
inclusion-exclusion on the numerator (or error one on the full
grid). Here $\omega(d)$ counts distinct primes. We have
$\omega(d)=O(n/\log n)$ by the factorial bound, and
$d/\varphi(d)\ll\log n$ by the classical Mertens product estimate,
splitting at n and bounding the remaining prime factors trivially.
The claimed error follows, also after normalizing the piece.

On this binary prefix use [C][C] with base multiplier one and
the integral shifts just described. Their log sizes are $O(\sqrt n+
\log H)=o(n)$. The limit for the grades at time t, centered by
$t/2$, is the coalescing system before subtracting b. The probability
of counted fusion by t for two sampled columns at scaled distance a
tends to $\operatorname{erfc}(a)$. These statements are uniform
over the pieces by taking sequences. In the Haar model a state
equality without equal grade at a fixed date has probability zero
because the remaining slopes are distinct. Counted fusion itself
is a prefix event by affine cancellation. It persists to time n.

For a fixed sampled column the extra $n-t$ bits change the
**centered** count by $o_{\Pr}(\sqrt n)$. To see this first stop at
$t'=n-\lceil(A+4)\log_2 n\rceil$. Without conditioning on the
real piece, the full $t'$-word probabilities are at most
$O(\log n)2^{-t'}$ by counting all grid points and dividing by m.
A binomial tail from t to $t'$ gives, at threshold
$\epsilon\sqrt n$, $O((\log n)\exp(-c_\epsilon\log n))=o(1)$.
The remaining $O_A(\log n)$ bits do not matter. This argument
applies simultaneously to each fixed finite sample by a union
bound. The output of row zero is below H except with probability
$O(2^n/(m\sqrt H))=o(1)$: each n-word occurs at most once on the
unit interval of this grid and under fair bits the real recursion
from one has bounded square-root moment, as in OCCUPATION §1.

Thus the first coordinates have (5). In any subsequential joint
limit including equality indicators, exact equality forces the
same scaled coordinate. Conversely the probability lower bound
from fusion through t is already the limiting Brownian equality
probability. This proves the first part of the local limit.

## 4. An upper bound with the exact coalescence constant

Count distinct pairs (augmented grade, actual state) on the Haar
model through t. Use starting grades j, adding each odd departure.
At a prefix $z=l+2^a Z$, each class has the form $(q,3^q Z+c)$
with c integral. The centered offset
$$
                 R=c+3^q(z_*-l)/2^a
$$
is the real value obtained by applying the same affine branches
to the input with $z=z_*$. Take $z_*$ in the chosen real piece.
At date zero every R is in $[0,H+1]$. At later dates all R are
nonnegative, satisfy $R'=(3^e R+e)/2$, and are spaced by at least
one within each grade. For two classes at ordered grades with
difference h the offset in the chart of [EXCHANGE](../swap/EXCHANGE.md)
is $R_2-3^h R_1\in\mathbb Z$. Put
$$
       V_a=\sum_{\rm classes}(1+\sqrt R),\quad
       N_a=\#\{\text{classes}\},\quad
       G_a=\text{grade range}.
$$
Here the date subscript does not refer to the rectangle notation
in (6). We give the short packing argument, cf.
[PR 233, POPULATION §2][B]. Conditional fairness and deletion of
duplicates give
$\mathbb E(V_{a+1}\mid\mathcal F_a)\le\rho V_a+C N_a$ with
$\rho=(1+\sqrt3)/(2\sqrt2)<1$. For every $\epsilon>0$ the spacing
gives $N_a\le\epsilon V_a+C_\epsilon(1+G_a)$ by splitting at
$R=\epsilon^{-2}$. As $G_a\le J+a$, after $a_0=C_1\log n$
dates, rounded up with $C_1$ sufficiently large depending on K,
we have
$$
                     \mathbb E V_{a_0}\ll\sqrt n .
$$
At this date order the classes by grade, arbitrarily within ties.
The number of later classes minus one is bounded by the number
of adjacent pairs that have not fused. For a pair with gap h and
normalized offset $U\le R_1+R_2$, [P, (1)][P] gives survival for
s further dates at most $C(1+h+\sqrt U)/\sqrt{s+1}$. Summing
the gaps just once yields, for $a_1=\lfloor\sqrt n\rfloor$,
$$
                    \mathbb E N_{a_1}\ll 1+n^{1/4}.                \tag{7}
$$

Order the remaining classes afresh at $a_1$. Fix $0<\epsilon<1/2$.
During the next $p=\lfloor(1-\epsilon)(t-a_1)\rfloor$ dates
use only the first augmented-grade meeting of each adjacent pair.
For those with initial gap h the probability of no meeting is at
most
$$
                  (2/\sqrt\pi+o(1))h/\sqrt p.                      \tag{8}
$$
For $h=0$ it is zero. For $1\le h\le J+a_1$ this follows from
[PR 237, REFLECTION (1)][R] after summing the killed kernel:
the probability for independent binomials is bounded by $2h$
times the largest atom $4^{-p}\binom{2p}p$ of their difference.
The error is $O(p^{-\delta} h/\sqrt p)$ uniformly in the offset.
This is where the **relative** estimate is used.

If desired one can deduce (8) using just [C][C] and the holding
calculation of [P §1][P], on the good offset prefixes used below.
For gaps comparable with $\sqrt p$ use the coalescence theorem
and $\operatorname{erf}(x)\le2x/\sqrt\pi$ (a meeting is necessary
for fusion). For $h=o(\sqrt p)$ stop at zero or
$M=\lceil a\sqrt p\rceil$, a small fixed $a>0$. The embedded
mismatch walk is simple symmetric, so the upper exit probability
is $h/M$. The expected physical exit time is $O(hM)$ by the
visit bound $2h$ at each level and the sum of holding bounds in P.
Exiting later than $\sqrt a\,p$ costs $O(\sqrt a\,h/\sqrt p)$.
After an early upper exit use [C][C] with the remaining
$(1-\sqrt a)p$ dates, obtaining failure at most
$\operatorname{erf}(a/\sqrt{1-\sqrt a})+o(1)$ there. Apply this
only at exit prefixes with polynomially bounded R, so the
integer offset at gap M has log size $O(\sqrt p+\log n)=o(p)$.
Charge exceptional prefixes separately as in the next paragraph.
Multiply by $h/M$ and send a to zero. This gives the same
constant in the summed bound without a quantitative reflection
rate.

With probability $1-O(n^{-C_2})$ all original arms have
$R\le n^{C_3}$ at every date through t, by the square-root
moment and a union bound. Take $C_2>K+10$ and then choose $C_3$.
For a pair meeting in time and with offsets this small at its
first meeting, survival through t costs
$O_\epsilon(\sqrt{\log n/n})$ by [GRID (5)](GRID.md) with
initial count gap zero, using exactly the same contraction
proof as for gap one. Restart conditional on that prefix, without
conditioning on any future offset bound. By (7) these costs sum
to $o(1)$ in expectation. The exceptional event also costs $o(1)$
even charging the entire initial number of arms.

Finally $\mathbb E G_{a_1}\le J+O(\sqrt{a_1\log n})$ by the
individual binomial tails over the polynomial population. Sum (8)
and take $\epsilon$ down to zero. As classes cannot split through
the unused final dates, the resulting upper bound for (6) is
$1+2|I|/\sqrt\pi$. The exponentially small error of the binary
prefix comparison in §3 is harmless even for this expectation.

For the lower bound sample finitely many columns at row zero,
including the endpoints of I. In the limit the expected number
of different values is $1+\sum_j\operatorname{erf}(s_{j+1}-s_j)$
by ordering and (5). Refine the mesh to zero to obtain the
matching lower bound. Moreover, the expected excess of the
whole count over the count of this finite sample has arbitrarily
small limsup. Since the sample count is bounded at each fixed
mesh, this proves uniform integrability and completes (6).

## 5. A single random map, iterated without fresh randomness

Use all dyadic s simultaneously in (5). Their Brownian paths
can be coupled consistently by the finite coalescing construction.
They remain ordered. At each positive fixed time the set of
values on every compact interval is almost surely finite, by
the same expectation calculation as for (6) with time scaling.
Extend the time-one map F to the line by right continuity.
Almost surely every dyadic input is in an open interval of
constancy, by the pair meeting probability with its neighbors.
In particular this extension includes the actual sampled values.
It has just finitely many jumps on compact sets.

Two useful facts keep iteration away from ambiguity.

* No output value belongs to the jump set. Indeed the boundaries
  of the constant intervals at time $1/2$ are a countable set
  determined by the paths through that time. All jumps at time
  one are among them by coalescence. For each dyadic s the
  conditional law of $B_1(s)-b$ given that past is Gaussian
  with variance $1/8$. This follows first for any finite family
  by the Brownian construction, then for the countable family.
  No such output can hit that set, or any prescribed dyadic.
  Every output is one of these countably many values.
* There are arbitrarily large positive dyadics s with $F(s)<s$
  and arbitrarily negative ones with $F(s)>s$. For example use
  the integer sites $j^2$ on the right. On any finite part of
  the tail $j\ge J_0$ compare with independent motions until the
  first collision. The chance of a collision by time one is at
  most $\sum_{j\ge J_0}\operatorname{erfc}(2j+1)=o_{J_0}(1)$,
  by the adjacent-pair bound. Under independence each site is
  a barrier with fixed positive probability. Let the length
  tend to infinity, then $J_0$ tend to infinity. Use $-j^2$
  on the left.

By order, each iterate sequence is monotone after its first
comparison, and trapped between such barriers. Since the image
there is finite it reaches a fixed point. This is an assertion
about one map sampled once, not independent resampling at each
iteration.

Here are details of the transfer to the discrete maps. Along any
subsequence take a further subsequence and couple the following
countable data to converge almost surely:

1. the scaled first outputs at row zero of all dyadic samples,
   all pairwise equality indicators for their full outputs, and
   the indicators of rows below H for those outputs,
2. the integer counts $N_n(I)$ for every compact interval with
   dyadic endpoints, including the singleton intervals.

This uses tightness from §§3–4 in a countable product, followed by
the Skorokhod representation theorem. One may sample the finite
data u conditionally on these arrays to recover the discrete maps.
In each I the limiting count is at least the total number of
distinct sampled limiting values there. Their expectations agree
by (6), uniform integrability and increasing finite dyadic meshes.
Hence equality holds almost surely, simultaneously for all I.
Choose one sampled representative for each limiting value in I.
Eventually the discrete outputs at these representatives are
distinct, and their number equals the entire rectangle count
because that count is integer. Thus **every discrete output in I
is represented exactly**, including its row.

On a closed dyadic interval inside an open interval of constancy,
the discrete map is therefore eventually constant throughout
the rectangle, with its output row below H. Its output column
divided by $\sqrt n$ tends to the given limiting value. For each
of the finitely many outputs in a given starting window choose
a closed dyadic neighborhood of its value with that value in
the interior and F constant there. This is possible by the first
fact above. Do the same through its finitely many iterates ending
at a fixed point. For all sufficiently large n every corresponding
transition lands in the next such rectangle. The last rectangle
maps constantly into itself, so its output is an **exact fixed
pair**. All these conclusions hold on the coupled event of
probability one. In particular the number of iterations needed
for the entire starting window is tight, since along any such
coupling the limsup is almost surely finite.

For the singleton at zero the common image assertion proves
statement 1 apart from the least period. It also proves that, on
any fixed window, with probability tending to one no state of a
nonprimary cycle or a simple escaping ray occurs in the rectangle.
For a set of these states on which T is injective, their count
as pairs in that rectangle is at most $N_n(I)$. Indeed distinct
states have distinct images under $T^n$, and duplicate
representations of one state have different columns, hence also
different output columns. Uniform integrability gives an expected
count $o(1)$. Each column is uniform on G. On a window of length
one, summing over its columns proves the $o(m/\sqrt n)$ assertion
of statement 3 for heights below H.

## 6. The number of fixed pairs and the all-period asymptotic

In a window $I=[0,1]$ the number of discrete fixed pairs converges
in the coupling to the number of fixed points of F there. Indeed
there are only finitely many possible outputs on I. No limiting
output is at an endpoint, and each output in I lies in an open
interval of constancy. If its value is itself fixed, the output of
its constant neighborhood in the discrete map agrees with the
corresponding discrete output from I, by exact equality of sampled
representatives. This gives exactly one fixed pair. If the limiting
value is not fixed, its next image stays apart. No other output can
be fixed there. Uniform integrability permits taking expectations.

The expected number of limiting fixed points in I equals $\psi(b)$.
Partition it into $2^j$ equal cells and count cells whose left
endpoint maps into that very cell. This count converges almost
surely to the fixed count by the same finite-range and nonboundary
properties. It is bounded by the integrable image count. Its mean is
$2^j\Pr(0\le Z-b<2^{-j})$ for $Z\sim N(0,1/4)$, giving the claim.
By uniformity of each discrete column the count of primary states
below H is therefore $(\psi(b)+o(1))m/\sqrt n$.

For a primary fixed point x of word w, the real intercept of w
is $(1-3^k/2^n)x$. By the real square-root moment from zero, at most
$O(2^n/\sqrt H)=o(m/\sqrt n)$ words have $x\ge H$. Each primary
state determines a unique word. As in TOWER, every word at this
grade gives exactly one primary state with its physical itinerary.
There are at most $O(2^{n/2})$ states from proper word powers.
This proves (2) and the proportions after Stirling. To finish
statement 1, note that a short cycle of length $\ell\le n/2$
has reduced denominator at most $2^\ell$ by its own determinant.
All points reaching it have the same reduced denominator, since
we use denominators prime to six. Among G the fraction with
denominator at most $2^{n/2}$ is at most
$2^{n/2}\tau(d)/m=o(1)$ by the elementary divisor bound
$\tau(d)=d^{o(1)}$.

Finally, the sum of the log gaps of the primary cycles of least
period n is (2) times $\log 2-(k/n)\log 3$. The other cycles
contribute only $o(m/\sqrt n)$ below H using the bounded even
weights in GRID (3), including any short word powers at negligible
cost. Above H the entire weighted sum is
$O(d H^{h-1}/\sqrt n)$ by GRID (2), summed on dyadic intervals
with $h=0.99>H_2(\log_3 2)$. This is $o(m/\sqrt n)$. This proves (3).

## 7. Arithmetic and ordinary scope

In particular, almost every point of a tall polynomial box over
these large grids reaches the primary family, even when the
fractional numerator is conditioned to be a unit. The discarded
numerators can include any **particular** input. On taking
$d=1$ the binary comparison in §3 disappears. Even for $d=D$
it gives no control of the special column $u=0$, which consists
of all the ordinary integers. The result therefore neither rules
out an extra integer cycle nor proves convergence. The period-kernel
method here uses no claim about the truth of a new abc, prime pair
or tensor conjecture.

[C]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[R]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/probe/REFLECTION.md
[B]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/POPULATION.md

[Lift.lean](Lift.lean) proves (4) on numerator coordinates and
the fixed-pair equivalence, importing [Grid.lean](Grid.lean).
[check_lift.py](check_lift.py) enumerates all positive k with
positive D for $2\le n\le9$, and all divisors d of D. It checks
the full fixed sets independently by affine words and iteration,
then tests three successive passes through (4) on five starting
columns and four rows per fractional input.
