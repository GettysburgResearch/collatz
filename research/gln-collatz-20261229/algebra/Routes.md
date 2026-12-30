# Additional tests and missing implications

**Explore · EMPIRICAL where computation is used, OPEN for the
proposed upper bounds.** The shortcut is $T(2u)=u$,
$T(2u+1)=3u+2$. For exact Boolean labels $f(Tx)=f(x)$, the main
result of this directory gives a strong obstruction under a second
component. Obtaining an extra identity, rather than excluding it
under failure, remains the principal issue.

## 1. Finite congruence closure of a proposed extra rule

A vertex $(q,r)$ stands for the sequence $n\mapsto f(3^q n+r)$
on a tail, where $q\ge1$, $1\le r<3^q$ and $3\nmid r$. Its
two binary children, obtained by $n\mapsto2n+e$, are
$$
        (q+(x\bmod 2), T(x)),\qquad x=r+3^q e,\quad e=0,1.
$$
Its three trit children are $(q+1,r+3^q j)$ for $j=0,1,2$.
Each family preserves equality. Conversely equality of all
corresponding children in either family implies equality of the
parents, since the input progressions cover a tail. An undefined
child beyond a depth cap can be filled from a different representative
of the same class when available.

The even-step child alone rotates the unit residues at one depth
by multiplication by $1/2$. The odd-step child acts by
$x\mapsto(3x+1)/2$ into the next depth. If q is the smallest
depth of a vertex identified with any other vertex, then every
vertex at q is identified with another one. Indeed follow the
even-step child of the first vertex. A partner of higher depth stays
higher, and a distinct partner at the same depth stays distinct
either by bijectivity of halving or by moving up a depth. Iterate
and use the order of two modulo $3^q$. This by itself does not
show that all vertices become equivalent.

Run `python -B check_congruence.py` for
[congruence_replay.txt](congruence_replay.txt). The script inserts
one hypothetical extra rule and closes the finite table by
union-find. It reports the number of classes represented at each
depth, counting a class at every depth where it occurs. The seed
$(4,1)\sim(4,2)$ leaves 53 classes at depth four even with
both directions through depth seven. Extending to depth eight
brings that number to one with the reverse rules. The seed
$(5,10)\sim(6,14)$ still leaves separate first-depth classes
through depth nine. No asymptotic closure claim is made.

For context, equality of the first-depth pair is already sufficient
for constancy of any exactly invariant label. Set $g(n)=f(2n+1)$.
Then $f(3n+1)=f(4n+1)$ and $f(3n+2)=f(2n+1)$ imply
$g(2n)=g(n)$ on a tail. Also $g(4n+2)=g(n)$ by the shortcut
identities, so $g(2n+1)=g(n)$ there. The identity $g(3n)=g(4n)$
now gives $g(3n)=g(n)$ on a tail. For any two sufficiently large
integers u,v there are nonnegative a,b with
$2^a v\le3^b u<2^a(v+1)$ by irrationality of $\log_2 3$ and density
of its rotation. Hence $g(u)=g(3^b u)=g(v)$ by the binary rule.
All sufficiently large units therefore have the same f value by
the formulas for $3n+1,3n+2$. Every positive orbit reaches a unit,
and arbitrarily large doublings of a unit retain its label.

The seed itself is never deduced by this procedure. A long list of
matching small entries is insufficient to identify two vertices.

## 2. Adaptive choice of a new arm

In the drift proof, if two labels differ, a third Boolean label
always agrees with one side. Replacing the matching side by a
third arm of intermediate grade would close part of the gap. This
choice depends on the unread integer. The two children in the
identity
$$
     f(A)-f(B)=(f(A)-f(C))+(f(C)-f(B))
$$
both have to be allowed before those future bits are known. A
simple union bound over the choices can lose the drift gain.
Even for the abstract gap-length cost, the two new lengths add
to the old one. The same reasoning would apply to the indicator
of visiting 5, where [Drift](Drift.md) rules out the desired
sparse error bound. A useful estimate would have to exploit global
invariance at the low sites where the visiting-5 indicator has a
defect.

## 3. The sign of the grade gap near a small visit

An arm that never visits 1 stays at least three. Along such an arm,
since each odd multiplier before division by two is at most $10/3$,
the grade after t steps is at least
$(t-\log_2 x)/\log_2(10/3)$ for a start x. On an arm that visits 1
the eventual frequency is $1/2$. Consequently the later sign of the
gap of two opposite labels is determined by the labels. A tempting
argument would identify it with the sign on the early common
binary tape. A surviving regular pair can have the failing arm
reach a different small state first. During the remaining time
before the other arm reaches 1 the gap can turn over. The estimate
in [Ties](Ties.md) concerns only a common sequence of fresh low bits.
It supplies no bound for such a turn after the available binary
digits have been read.

## 4. An exact mass recursion and a transverse continuation issue

For an escaping component, assign to each start the relative class
$(a,b)$ with respect to a fixed escaping reference z as follows.
For large j require
$$
       T^{j+a}x=T^j z,\qquad Q_j(z)-Q_{j+a}(x)=b .
$$
The pair is unique since no positive iterate on an escape repeats.
Write $m(a,b)=\sum 1/x$ on each class whenever finite. This
coordinate convention is the opposite of the shift/grade convention
in [PR 243, Adjacent][A]. Splitting even and odd predecessors gives
$$
     m(a,b)=\tfrac12 m(a-1,b)+\tfrac12 m(a-1,b+1)+E(a,b),
$$
where E sums $3\mathbf1_{y\equiv2\ (3)}/(2y-1)-1/(2y)$ over
states y in the class $(a-1,b+1)$. This identity also holds at
finite truncation when each preimage condition is imposed before
taking its contribution. The two-dimensional generating function
would have factor $1-z(1+w^{-1})/2$. An attempted cancellation on
its zero locus runs into a convergence issue. Writing $w=1/t$,
$z=2/(1+t)$ gives, with $s=\log_3|t|$,
$$
 |z^a w^b|=(2^a3^b)^{-s}
                    \left(\frac{2^{1+s}}{|1+t|}\right)^a.
$$
Near real $1<t<3$ the last factor grows exponentially in positive
a, by strict concavity of $t^{\log_3 2}$. A bound on the size
$2^a3^b$ alone does not control this factor. Even if one splits
positive and negative a before continuing, the recursion telescopes
on each side and leaves a boundary flux. The value of that flux
has not been shown to vanish.

[A]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/algebra/ADJACENT.md

## 5. A positive-weight attempt and its uniform obstruction

Write $(Lw)(y)=\sum_{Tx=y}w(x)$ on positive integers. A strictly
positive summable weight with $Lw<w$ off $\{1,2\}$ would settle
the problem by summing over any other component. A simple approach
tries $w(y)=y^{-s}r(y)$ for $s>1$ and a bounded correction depending
on low trits. Such a weight cannot even satisfy $Lw\le w$ on a
tail if $0<c\le r(y)\le C$. Indeed the first k steps of
$2^{k+1}-1$ are odd and end at $2\cdot3^k-1$. The weight cannot
decrease on any of those steps, contradicting the bounds on r.
Allowing corrections with large values near the trit string of
$-1$ leaves a summability problem on the positive integers.

We also tried a positive kernel $p_u(y)$ from real scales $u>0$,
with
$$
           L p_u\le (p_{u/2}+p_{3u/2})/2
                        \quad\text{for }y\notin\{1,2\}.
$$
If $w(y)=\int_0^\infty p_u(y) u^{-1-s}du$ is positive and summable
for $0<s<1$, it gives the same sufficient test since
$(2^{-s}+(3/2)^s)/2<1$. A bounded correction to a power weight
thus cannot give these properties either. No kernel with the
needed tail behavior was obtained.

## 6. Multiplicity at the inverse entropy threshold

We looked for a zero exponent in [Bridge envelope][B] at the
slope $a_*$ of trit entropy balance. By [Ergodic §2][E] positive
multiplicity requires an empirical mixture with some components
of entropy above $\log3$. Since their mean costs exceed $a_*$,
other components must have lower costs. Total cost alone cannot
exclude such a mixture. The decomposition counts the positive part
of the componentwise entropy excess. There is no negative payment
for a cheap component. A possible further test would quantify the
entropy of the carries from the costly components when feeding
the cheaper ones.

An attempted improvement to the random split of [Omission §3][O]
was to select more than half the pieces while using a smaller
channel divergence coefficient. At a split $A=J\sqcup K$ the
charge with coefficient b is
$$
 I(W_J;W_K)+bD(W_J\Vert Q_J)
    =D(W_A\Vert Q_A)+(b-1)D(W_J\Vert Q_J)-D(W_K\Vert Q_K)
$$
for product Q. Selecting each piece of J with probability $1/b$
makes the extra term have mean zero under independent pieces.
It can be positive when $1<b<2$ under dependence. For example
two identical fair bits in W against the independent fair
reference give mean excess
$((b-1)-(b-1)^2)/b^2$ in bits. The symmetric split avoids this.
Even a zero count exponent in this problem would still allow
one exceptional word.

## 7. Bounds left by the conditional trit argument

The estimate in [Sparse](Sparse.md) is too weak at the exceptional
dates for a direct absolute continuity proof. In an attempted
alternative we applied the Fourier packing argument of [Blocks][Bl]
and [Packing][Pa] after fixing all b-gap totals. The constraint
for the Fourier paths has the form
$3^b z_{i+1}=2^{u_i} z_i\bmod1$ with the successive totals
$u_i$ in reverse order. Adding independently shifted paths only
preserves the constraint when the corresponding multipliers match.
Using several paths with the same totals removes the freedom to
shift them independently. Their high-probability error locations
could then coincide.

Another attempt is to separate independent additive noise after
conditioning, while keeping strict entropy surplus in the other
part. Even comparison with a measure having exactly uniform
conditional trits outside m deleted positions allows a factor
$3^m$ in normalized squared density through the finite level.
For a polynomial number of deletions this charge need not be
absorbed by decay faster than every inverse power. A new argument
would need to use the location of the deletions or stronger
smoothing, and the marked estimate of [Colours](Colours.md)
itself is for the full fair law.

[B]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/supply/BridgeEnvelope.md
[E]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Ergodic.md
[O]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/tilted-compression/Omission.md
[Bl]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Blocks.md
[Pa]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Packing.md
