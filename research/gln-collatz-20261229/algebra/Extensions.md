# Every sufficiently large translate can extend a pattern either way

**Explore · PROPOSED.** Use the shortcut $T(2u)=u,T(2u+1)=3u+2$.
Write F for the indicator of reaching one. The following strengthening
of [Language](Language.md) uses only the binary estimates, ordinary
inverse estimates and sparse disagreement proofs in this directory.
No ordinary angular or fixed-shift limit law is assumed here.

## 1. Consequences of any failure

Suppose an ordinary positive integer fails to reach one. Let
$$
                  F(3^{a_i}X+b_i)=d_i,\qquad 1\le i\le r
$$
be any pattern realized **once**, where X is integral, all inputs
are positive, the $a_i$ are nonnegative integers, the $b_i$ are
integers and the $d_i$ are bits. For any fixed integer $a\ge0$,
for **every sufficiently large** integer b, both extensions
$$
                       F(3^a X+b)=0,\qquad F(3^a X+b)=1
$$
are realized separately for arbitrarily large positive X.
The threshold can depend on the original list and a.
The complement of every realized pattern is also realized for
arbitrarily large X.

For every resulting nonconstant pattern there is even a constant
$A>0$ such that writing $P_n$ for its probability at uniform
integer X on $[2^n,2^{n+1})$, we have
$$
                 \limsup_n \sqrt n\,(\log n)^A P_n=\infty .        \tag{1}
$$
The pattern and its complement can use the same subsequence here.
A source-qualified asymptotic is given in [Cuts](Cuts.md).

In particular **every unbounded set of positive shifts** contains
an increasing sequence $b_1,b_2,\ldots$ such that under failure
every assignment on every finite sublist of $F(X+b_j)$ occurs.
Choose recursively, using the finitely many patterns already
possible. One may start with any positive shift. In fact the
sequence can be constructed by finite searches independently of
failure, as §4 explains. The same conclusion holds for prescribed
initial grades $a_1,a_2,\ldots$. Equivalently every multilinear
monomial on every finite such list is independent of the others
on tails over every field, by evaluation on the Boolean cube.

This gives an obstruction to any proposed exact prediction rule.
Under failure, no function of a **fixed** finite word of F can
predict even a single sufficiently distant bit for all sufficiently
large translations of that word. A rule with an increasing amount
of input information need not satisfy these hypotheses.

## 2. Two distinct charts can be brought to an unfused grade tie

Use the charts $(g,c)$ of [Ties](Ties.md), representing
$3^g U+c$ in a common unread binary input U. At a tie only
their grades agree. Fused charts are identical.

Suppose two charts are distinct with different grades. Some
finite prefix gives a tie by Ties §1. If it gives fusion at
the first tie, look one bit earlier. The smaller-grade state
is x and the other is $3x+D$. To tie requires x odd and
$3x+D$ even. Fusion then requires $D=1$.

Reroute starting one bit before that tie. At general gap h
and displacement D, the states are $x,3^h x+D$ in a fixed
order until the next tie. At $(h,D)=(1,1)$ take x even.
Then take x even once more and odd twice, where x denotes
the current first arm. The successive pairs are
$$
            (1,1),\ (2,2),\ (2,1),\ (1,-1),\ (0,-1).
$$
Each choice is possible since the first arm has odd slope
in the unread input. Hence a tie at distinct intercepts can
always be reached. Starting with a tie of distinct charts
requires no steps.

## 3. Extending every binary split by one late translate

A two-part split of a list has a certificate if a finite
prefix fuses all charts within each part and keeps the
two resulting charts distinct, as in Language. Include the
one-part case by requiring all charts to fuse. Every list
has a one-part certificate by [Ties (2)](Ties.md) and the
union bound over pairs.

Take any certified split, with one or two parts. Mark one
old part L. We seek the split with L unchanged, placing
the new chart on the opposite side. For two old parts,
continue the prefix to a tie of the two distinct charts by §2.
Let the fixed prefix so far be $X=2^l U+z$. All old charts
now have grade g. The part L has intercept c. On the other
old part, if present, the intercept is $c'\ne c$.

For a new chart $3^a X+b$ let its grade and intercept after
that same prefix be $h,d$. For every sufficiently large b,
$$
           \beta=d-3^{h-g}c>0.                                    \tag{2}
$$
Indeed $h\le a+l$ and $d=T^l(3^a z+b)\ge(3^a z+b)/2^l$.
The old prefix and the threshold in (2) do not depend on
the future tape. There are just finitely many splits and
choices of L for this list.

Append t bits to make the L state divisible by $2^t$.
Thus $U=2^t V+u$, $0\le u<2^t$ with $3^g u+c\equiv0\bmod 2^t$.
The grade of L stays g. The other old part follows the
parities of the nonzero integer $c'-c$ through t dates.
The new chart follows the parities of the positive rational
$\beta$ in (2), whose denominator is a power of three.
Here parity means reduction modulo two, and T uses its
same formulas. This follows by divisibility of the
difference from each residual by $2^t$ in $\mathbb Z[1/3]$,
losing at most one binary digit at each step.

The old residual stays nonzero since zero has no nonzero
integer preimage. The new residual stays positive.
Each odd step of a rational with reduced denominator
$3^j$, $j>0$, lowers j by one. There must be infinitely
many odd departures since repeated halving of a fixed
nonzero rational cannot stay even forever. Thus after
a fixed time the new residual is also a nonzero integer.
For either, through t steps the number of odd departures
is at least $t/2-O(1)$ by the growth estimate in
[Isolation §2](Isolation.md). The constants may now depend
on b, which is fixed before t grows.

Consequently L is separated below every other grade by
$t/2-O(1)$. All final intercepts have log magnitude $O(t+1)$
by the binary recurrence. Now [Language §2](Language.md)
applies verbatim to this gap. The expected extreme grade
distance exceeds the sum of the distances internal to the
two parts, uniformly in the remaining date for t sufficiently
large. Contributions with three or more classes vanish at
late dates. Thus a finite continuation gives the required
certificate. For the other extension of a two-part split,
mark the other old part L. For the constant extension of
a one-part split, use its automatic one-part certificate
on the enlarged list.

## 4. Both orientations from a tied pair

Let f be any Boolean label invariant on a tail, with both
values attained on arbitrarily large units modulo three.
This includes F under failure by [Drift](Drift.md). For
a fixed grade g, fixed integer offsets $u,v$ and uniform
integer Y on $[2^n,2^{n+1})$, we first check that
$$
   |\mathbb E f(3^gY+u)-\mathbb E f(3^gY+v)|\ll_{A,g,u,v} n^{-A}
                           \quad\text{for every }A>0.              \tag{3}
$$
For $g=0$ this follows by translation, so take $g\ge1$.

Here are the details for the extra **fixed** trits in (3).
[Colours (1)](Colours.md) holds at modulus $3^{m+j}$ for
m gaps and any fixed $1\le j\le g$. In its proof start the
first interval at $M=m+j$. The successive intervals in
Colours §4 leave a number of depths tending to infinity
so every tested pair still consists of actual gaps. The
split identity and the bounds on white indices are unchanged.
Consequently [Predecessors (2)](Predecessors.md) holds
with $Q=3^{m+g}$, averaging over all $3^g$ lifts modulo
$3^m$. The characters retained have conductors $3^{m+j}$
with $1\le j\le g$. For the independent tail after k gaps
these become $3^{m-k+j}$, so the same stopping and
Plancherel proof works.

In Predecessors (3), use any fixed mean-zero residue
weight w modulo $3^g$. At fixed s,y the signed weight is
$$
            2^s\sum_{r\bmod 3^g}w(r)p_s(y-3^m 2^{-s}r).
$$
The lift averages cancel and the same sum-norm bound
applies with a fixed loss. The passage from odds to
all inputs in Predecessors §5 is unchanged since
multiplication by two permutes the residues. Use it
on $[3^g 2^n,3^g 2^{n+1})$ with the difference of the
two residue indicators. Take the time $5m$ there.
All states through this date stay above the exceptional
height, so f is read off the final state. Bounded changes
at the interval ends prove (3).

For a certified two-part split append a fixed prefix to
reach the tie in §2. The two final charts are now
$3^gY+u,3^gY+v$ with $u\ne v$. Apply [Scales (1)](Scales.md)
to their difference. It gives (1) for their **unsigned**
disagreement on octaves. Indeed an eventual upper bound
$O(1/(\sqrt n(\log n)^A))$ on octaves would give the
corresponding initial-interval upper bound by geometric
summation, contradicting that result with its choice of A.
By (3) the two orientations differ in probability by less
than any inverse power. Both therefore satisfy (1)
simultaneously. Conditioning on the fixed low bits of X
costs a fixed positive factor, with Y in an octave whose
index is lower by that fixed prefix length. Invariance on
the finite prefix holds for all sufficiently large inputs.

A one-part pattern can be handled by adding an auxiliary
translate on its own opposite part by §3, then dropping
that translate. This proves sufficiency for all certified
patterns. Necessity for F is [Language §2](Language.md).
It follows that under failure the ordinary language of F
is exactly the language of the certificates, with either
orientation. This proves §1. Given an unbounded enumerable
set of shifts, dovetail finite searches over candidate b
and certificates for all the enlarged patterns. By §3 the
search succeeds at each stage of the sequence construction,
without needing to test ordinary failure.

The necessity argument uses the specific success orbit.
Sufficiency alone also works for the nonconstant indicator
of visiting five. Extending this proof to a contradiction
for F requires an upper restriction on its genuine patterns
that can distinguish the two settings.
