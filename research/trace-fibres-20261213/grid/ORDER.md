# A multiplicative order selects the leading least period

**PROPOSED written theorem, source-qualified.** We can realize
arbitrarily high multiples of the input time as the dominant
least period. More generally, small extra factors of the allowed
denominator give an explicit formula for the **entire** trace.
This uses [DOMINANCE](DOMINANCE.md), [TWISTS](TWISTS.md) and their
inputs. A point needing care is that two columns can have precisely
the same slope but a nonintegral rational offset. A high power of
two in that offset could make them agree for a long time. We
control all such occurrences together before taking limits.

Use the positive rational shortcut $T(x)=(3^e x+e)/2$ with
$e=x\bmod 2$. Let $D=2^n-3^k$, $b_n=(k-n/2)/\sqrt n$ bounded,
and take $d$ prime to six with
$$
       d\ge 2^n/n^A,\qquad q=d/\gcd(d,D),\qquad \log q=o(n) .       \tag{1}
$$
The constant A is fixed. In particular $\log_2 d\sim n$.
On fractions modulo one of denominator dividing d let
$R=2^{-n}3^k$ act by multiplication. Let $r(u)$ be the orbit
length of u under R. For the exact-denominator grid this is
the single order $r_d=\operatorname{ord}_d(2^{-n}3^k)$.

Choose G, m and Z as in TWISTS: either all fractions in
$[0,1)$ of denominator dividing d, $m=d$, $Z=B(d)$, or just
fractions of denominator d, $m=\varphi(d)$, $Z=A(d)$.
Write $\nu=\frac12\log(4/3)$ and
$\psi(z)=\sqrt{2/\pi}\exp(-2z^2)$.

**Theorem.** Uniform u on G gives
$$
 \boxed{\displaystyle
  \frac{\sqrt n}{m}\, Z(d)=
         \nu\,\mathbb E_{u\in G}
            \frac{\psi(\sqrt{r(u)}\,b_n)}{\sqrt{r(u)}}+o(1).}       \tag{2}
$$
For each fixed positive integer r, the number of *states* on
cycles of least period rn and grade rk in this family is
$$
 \boxed{\displaystyle
   \frac{m}{\sqrt n}\left(
      \Pr(r(u)=r)\frac{\psi(\sqrt r\,b_n)}{\sqrt r}+o(1)\right).}    \tag{3}
$$
The same formula with the factor $\nu$ in front gives their
contribution to Z. Whenever $\Pr(r(u)=r)$ stays bounded below,
conditional on this value of r, with probability tending to
one all $u+j$ for $0\le j\le n^K$ integral reach a common
point of such a cycle at a common multiple of rn. Here K
is any fixed constant. For the divisor grid the probabilities
are elementary, since
$$
                  \Pr(r(u)\mid l)=\gcd(d,2^{ln}-3^{lk})/d
$$
with the event on the left understood as divisibility by $r(u)$.

### Every multiple occurs

Fix an arbitrary positive integer r prime to six. Choose
$n=2k$ with k tending to infinity through multiples of
$\varphi(r)$ and put $d=r(4^k-3^k)=rD$. Then $r\mid D$.
On this grid $R=1-D2^{-n}$ and $D^2\equiv0\bmod d$, so
$R^j\equiv1-jD2^{-n}\bmod d$. It follows that $r_d=r$
and the exact-denominator trace has leading period rn.
For the full divisor family $r(a/d)=r/\gcd(r,a)$. Thus each
divisor s of r contributes a share $\varphi(s)/r$ inside
the expectation, at least period sn. This produces examples
at unbounded fixed multiples, with a positive leading term
in the normalization for each individual example.

## 1. Layers on a common tape

Use TWISTS with p equal to k, but the fractional columns
in layer j are now
$$
                  \{3^i R^j u\}.
$$
This gives the exact same lifted output rule (3) of SPARSE
with p replaced by k. As $(R-1)u$ has denominator dividing q,
$R^j u-u$ does also. Work first in any fixed finite number
of layers. Take a common left column index $i_0=O(\sqrt n)$,
and $z=\{3^{i_0}u\}$, uniform on G. The class of the numerator
$dz\bmod q$ determines all the shifts $R^jz-z$ modulo one,
and determines the order $r(z)=r(u)$: the condition
$(R^j-1)z=0$ modulo one depends only on this class for each j.

Condition jointly on this class and real intervals fixing the
integer floors of the affine expressions for our starting
columns. There are at most $q\exp(O(\sqrt n))=\exp(o(n))$
pieces on bounded scaled windows. Each column has slope
$3^{i-i_0}$ and rational offset with denominator dividing q.
As before, the initial t binary digits of z for $t=n-o(n)$
are asymptotically uniform in sum norm on average over the
pieces, with the error smaller than every inverse power of n.
Indeed for a fixed real interval and numerator class the
additional divisibility by any $e\mid d$ in inclusion-exclusion
is either incompatible or selects a class modulo
$\operatorname{lcm}(q,e)$. That modulus is odd, so each
binary residue receives its proportion up to $O(1)$ per
divisor, and the proof of TWISTS §1 applies. This argument
also works after restriction to any event in these classes
of probability bounded below.

All individual columns are marginally uniform on G before
such conditioning. Thus the tail of the tape is harmless
for any fixed samples, even conditioned on an event of
probability bounded below, as in TWISTS §1. The one-layer
marginal count (6) of DOMINANCE and its uniform integrability
hold without conditioning on order. They also hold on events
of asymptotically positive probability defined by the order.
Indeed the dyadic sample convergence, including exact equalities,
holds there by the conditional tape comparison. The nonnegative
excess over a finite mesh has expectation bounded by its
unconditional expectation divided by the event probability.
Refining the mesh proves the same exact-coverage conclusion.

## 2. Two distinct layers and the equal-grade holding time

Fix two distinct layers j and l before the first repetition
and a fixed pair of sampled columns, with indices i and h
respectively. Use base row zero. In the common tape model all
fractional translations are kept as actual rationals, with
their floor terms fixed on each piece. Start the two grades
at $i-i_0,h-i_0$. At any date t of equal augmented grade g
the difference of current states is a constant offset V
determined by the prefix. It satisfies
$$
             V\bmod1 = 2^{-t}3^g(R^j-R^l) z\bmod1 .               \tag{4}
$$
Indeed multiply by $2^t$ in the affine formulas. Since the
augmented grades agree, the common input cancels, and the
word constants and integer floors contribute integers. The
offset is a binary integer, so its rational denominator divides
q and (4) follows by inversion. It is nonintegral because
the layers are distinct.

In the tape model, follow the real affine iterates from any
representative of the selected real piece and numerator class,
with the same observed parities. They start in $[0,1)$, though
we do not require the real representative to give those bits.
At an equal grade their difference is exactly V. The individual
fair-bit square-root moments give $|V|\le n^{C_1}$ at all ties
except with probability tending to zero, for some fixed large
$C_1$. This bound is uniform over the pieces.

We claim that with probability tending to one **every** tie
has $v_2(V)=O(\log n)$. To see this, first sample the piece
according to its actual mass, then the independent tape.
For any fixed $t,g$ the rational class on the right of (4)
is uniform on the cyclic subgroup of order
$$
           Q=d/\gcd(d,R^j-R^l)
$$
in the full-grid case, and uniform on its points of exact
order Q in the exact-grid case. Use any integer representatives
for the modular multipliers in the gcd. The unit assertion
follows by surjectivity of reduction on the unit groups.
This is an **unconditional** count, before testing the tape
or order event. There are at most $2n^{C_1}Q2^{-L}$ nonzero
integers w with $|w|\le n^{C_1}Q$ and $2^L\mid w$.
A nonintegral V in the indicated range with valuation at
least L must be one of $w/Q$. Thus the probability is at
most $2n^{C_1}2^{-L}Q/\varphi(Q)$, irrespective of which
grade the path actually chooses. Take $L=\lceil(C_1+8)\log_2 n\rceil$
and sum over $O(n^2)$ dates and grades. This proves the claim
since $Q/\varphi(Q)\ll\log n$. The same bound tending to zero
survives restriction to any order event of probability bounded
below. The case $Q=1$ cannot give a distinct-layer tie.

At a tie with nonzero V, the length of the run of equal
departures starting there is precisely $v_2(V)$ by the
finite parity bijection. Thus the total number of dates spent
tied is $o_{\Pr}(n)$. In detail, at mismatches the signed gap
walk has fresh fair steps, as the mismatch is predictable and
either base parity is fair. Complete this walk independently
if needed. Through n jumps its expected number of visits to
zero is $O(\sqrt n)$ by the binomial bound, even from an
arbitrary initial gap. Multiply by $1+L$ on the good event.

## 3. Independence through the first return

We detail how the preceding estimate enters the common-base
argument of [PR 212, coalescing grades][C]. Without this step
nonintegral shifts could incorrectly be treated as integer
offsets and fused. At a nonzero signed grade gap d' the
conditional mean number of physical dates through the next
mismatch is at most $2+v_2(3^{|d'|}-1)$, by counting matches
on the line with this slope. At zero use §2 instead.
For any fixed binary depth b, slope residues are indexed by
the signed gap modulo $2^{b-2}$ for $b\ge3$. In the time
average their maximal cell mass is at most
$O((b+1)2^{-b})+o_{\Pr}(1)$, with the constant independent
of b. Here is an elementary version of the occupancy argument.

For the first n jumps of the completed fair walk, truncate the
holding bound $2+v_2(3^{|d'|}-1)$ at a fixed large depth M,
placing the capped value also at zero. This function is periodic
at fixed depth, as is each cell indicator. The finite walk
modulo the common period spends asymptotically the uniform
fraction of jumps in each residue by the ergodic theorem, also
for varying initial residues by finiteness. The average truncated
bound in a single direction cell is $O((b+1)2^{-b})$ by summing
the successive layers of the valuation. The contribution of
the excess of the untruncated conditional bound away from zero
has expected average $O(2^{-M}+(\log n)/\sqrt n)$ up to absolute
factors (moving the cutoff by an absolute constant is harmless).
Indeed within $O(n)$ of zero the levels with valuation at least
j are multiples of $2^{j-2}$, excluding zero. At jump index i
a residue modulo $2^{j-2}$ has probability at most
$O(2^{-j}+(1+i)^{-1/2})$ by unimodality of the binomial on
its spacing-two lattice. Sum over $j\le O(\log n)$ and i.
For the actual holding times away from zero use centered
martingale differences, of second moment $O(\log^2 n)$ by
the geometric tail after the valuation. The unfinished visit
is bounded by charging its full length. Visits after the
physical horizon need not be observed: one may continue
the common Haar model for this estimate, or use predictable
indicators for the visits begun within the horizon, charging
conditional means to the completed walk. Finally let M tend
to infinity. This proves the stated occupation bound.

For completeness, the last step of the entropy argument in
[C][C] is as follows. On a fixed positive fraction of the n dates,
the empirical distribution of paired depth-B states differs
by $o_{\Pr}(1)$ from the average of the conditional binary-line
laws. For each residue cell split the bounded martingale
differences into B progressions, so that the B lookahead bits
in each test are known before the next one. For two such line
laws sampled independently from the average, their collision
probability is at most $4^{-B}2^{\min(B,v_2(a-a'))}$ with
slopes a and $a'$, by solving the two congruences. Summing
over slope cells yields a collision bound
$O((B+1)^2 4^{-B})$ for the mixture, with constants allowed
to depend on the positive fraction. Thus its entropy in bits
is at least $2B-O(\log(B+1))$. The paired B-bit parity words
have the same entropy by the binary bijection. By subadditivity
and shifting the empirical window, the empirical one-bit pair
has entropy at least $2-O(\log(B+1)/B)-o_{\Pr}(1)$. Send B to
infinity. This gives product pair frequencies and zero limiting
cross bracket for centered grades between distinct layers,
since parity agreement is predictable. Apply on rational
initial time segments and use Lipschitz bounds for the bracket
sums. As in TWISTS §2 this proves independence between layers
in the Brownian limit, including under the indicated order
conditioning. Within each layer actual integer-offset
coalescence still applies.

## 4. Counting and removing imprimitive periods

Pass to a subsequence on which $b_n\to b$ and the probabilities
of each fixed order converge. First restrict to an order r with
positive limiting probability. The number $r(u)$ does not change
under multiplication of the fraction by a power of two or three,
so column counting and forward iteration respect this restriction.
After r layers the exact chart repeats. As in TWISTS §3, the
r-fold composition converges on windows, with the exact output
coverage, to the time-r coalescing map with drift $-rb$. Iteration
of this single map traps the window and its expected fixed count
per unit scaled interval is $\psi(\sqrt r\,b)/\sqrt r$. This gives
the claimed expectation for states satisfying
$T^{rn}x=x,\ Q_{rn}(x)=rk$ below H, where H is a sufficiently
large fixed power of n. The expectation of all other periodic
states there, on this order event, tends to zero by the
uniform-integrability argument of DOMINANCE. Here and below
expectations per window of width one convert to physical counts
by a factor $(1+o(1))m/\sqrt n$ before conditioning.

A proper period $l\mid rn$ of a state fixed as above has grade
$lk/n$ integral and reduced denominator f dividing
$2^l-3^{lk/n}$. The following argument applies for every fixed r,
including when the order of the column is not r. Put
$g=\gcd(n,l)$. Since the image of $2^n3^{-k}$ modulo $\gcd(f,D)$
is one, as is the image of $2^l3^{-lk/n}$, Bézout gives
$$
                   \gcd(f,D)\mid 2^g-3^{gk/n}.
$$
If $n\nmid l$ then $g\le n/2$ and $f\le q2^{n/2}$ because
$f\mid d$. All such columns combined have exponentially small
probability, bounded by $q2^{n/2}\tau(d)/m$. This remains
negligible even after multiplying by H and by the number of
columns in a window. If $l=jn$, the reduced denominator forces
$R^j u=u$. On a column of order r this requires $r\mid j$,
excluding a proper period. This also proves the claimed least
period for the common destination, since the reduced denominator
is preserved by T.

Conversely a point of least period rn and grade rk can lie
only on a column of order dividing r. A smaller fixed order
of positive limiting probability contributes a negligible
number below H, by trapping at that smaller order as above:
a periodic point reaching that earlier fixed cycle belongs
to it. An order event of vanishing probability contributes
$o(1)$ in expected pairs per window, by the unconditional
uniform integrability of the first output count, which
dominates the number of periodic input pairs. The high
excursion argument in TWISTS §3 works for every fixed r,
since only the first n steps of each climb are tested and
the multiplicity allowance rn is still $O_r(n)$. Thus all
phases above H in the specified family are negligible, proving
(3) and the destination assertion.

To bound the unaccounted trace take a fixed J and restrict
to $r(u)>J$. If this event has positive limiting probability,
the first J maps are independent in the limit by §§1–3.
The same block-count argument as in SPARSE §5 gives a
conditional upper bound $1/L+2/\sqrt{\pi J}$ on the normalized
count below H on a window of width L after division by L.
For a vanishing-probability event use uniform integrability
again. The even weights are bounded, and the contribution
above H is negligible by GRID (2). Let L and J tend to
infinity after the scale limit. The tail of the expectation
in (2) is itself $O(1/\sqrt J)$. This proves (2) on every
subsequence, hence in the stated form.

The theorem controls sets with a growing denominator and
an averaging parameter. It does not imply that a single
positive integer joins the standard cycle. The integer
column has order one and probability at most $1/d$ in the
full grid.

[C]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md

## Reproduction

[Order.lean](Order.lean) proves the expansion and return criterion
for a multiplier represented by $1+cD$, with $r\mid D$ and
$\gcd(c,r)=1$. For the example use $c\equiv-2^{-n}\bmod r$.
The asymptotic estimates use the written inputs.

[check_order.py](check_order.py) checks 1,200 finite order identities.
It also tests the example with $n=120$, on 100 seeded samples from
the exact grid per r. It follows each of the first three rows for
ten returns at stride rn, looking for a common output of grade rk
that fixes the current first row. It checks each observed period by
direct single stepping. This found 41, 49, 60 and 61 successes for
$r=1,5,7,11$ respectively. This is a bounded experiment. Neither
the frequency at these fixed parameters nor the fate of any
remaining sample follows from the asymptotic result.
