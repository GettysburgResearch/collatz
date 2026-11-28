# The joint binary and ternary fibres of a scattered ordinary rank

The real Cantor–Bendixson classification on the unit vertices is an
earlier repository result. The pointed spectrum packet also gives
the two fixed-delay real Hausdorff limits and a trit refinement, and
the graded correction packet states the real classification for any
signed grade. The contribution below is the full joint binary and
ternary fibre over every real stratum, with the nonunit leaves included
at the bottom grade. The real proof is supplied to identify those
strata and to keep the dependence of the local classification explicit.
[Pointed spectrum](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4/research/astra-unconventional-20261126/adelic/POINTED_SPECTRUM.md)
· [Graded correction sets](https://github.com/GettysburgResearch/collatz/blob/100ba857239a180840930765047d65ede92abeec/research/astra-six-hour-20261127/escape/GRADED_CORRECTION_SETS.md)

Fix a hypothetical escaping component and use its coordinates
\(H(x)=\alpha 2^{a(x)}3^{b(x)}\) from [the rank packet](RANKWISE_MINIMA.md).
Put \(z(x)=x/H(x)\), and let \(A_b\) be the set of these real numbers
for odd ordinary sources of rank \(b\). Write \(A_b^*\) for its subset
from units modulo three. Each point lies strictly below one. Uniformly
over ranks at least \(B\), these points tend to one as \(B\to+\infty\).

For every signed rank \(b\) the real closure is the disjoint union
\[
 S_b=\overline{A_b}=A_b\ \sqcup\ \bigsqcup_{k\ge1} A_{b+k}^*
                 \ \sqcup\ \{1\}.                                      \tag{1}
\]
The points from the displayed layers have Cantor–Bendixson ranks
\(0,k,\omega\), respectively. Here a derived set removes the isolated
points, and at a limit ordinal one intersects the previous derived
sets. Thus \(S_b^{(\omega)}=\{1\}\) and
\(S_b^{(\omega+1)}=\varnothing\).

There is an exact joint version. Take the closure of the triples
\((z(x),x,x)\) for these same rank-\(b\) ordinary integers in
\([0,1]\times\mathbb Z_2^\times\times\mathbb Z_3\), using the binary
and ternary topologies in the last two coordinates. For \(j\ge1\) let
\(D_j\) consist of the odd binary integers whose shortcut orbit hits
zero after exactly \(j\) odd departures before first reaching zero.
Write \(D_{\le k}=\bigcup_{j=1}^kD_j\). Each element is a negative
rational with reduced denominator \(3^j\): its last odd state is
\(-1/3\), and the preceding odd states are obtained by the usual
inverse branches \(v\mapsto(2^e v-1)/3\), \(e\ge1\).

| Real coordinate | Entire binary and ternary fibre |
| --- | --- |
| \(z(x)\in A_b\) | \(\{(x,x)\}\) |
| \(z(y)\in A_{b+k}^*\), \(k\ge1\) | \(D_{\le k}\times\mathbb Z_3\) |
| \(1\) | \(\mathbb Z_2^\times\times\mathbb Z_3\) |

In particular every prescribed binary and ternary cylinder of odd
sources occurs at a fixed rank arbitrarily close to real coordinate one.
If a sequence of distinct sources at that rank converges in the binary
topology to an ordinary positive integer, its real coordinate must tend
to one. The latter also holds for any binary limit outside
\(\bigcup_jD_j\).

## Real accumulation and its finite rank

An odd edge \(x\to y=U(x)\) of valuation \(e\) satisfies exactly
\[
 b(y)=b(x)+1,\qquad H(y)=3H(x)/2^e,\qquad
 z(y)-z(x)=1/(3H(x)).                                           \tag{2}
\]
At a fixed rank two odd sources with equal \(z\) coincide, since odd
integers differing by a power of two coincide. If an odd \(x\) at rank
\(d\) and a unit \(y\) at a strictly higher rank \(d+j\) had equal
\(z\), the same argument would give \(y=3^jx\), impossible for a unit.

Let distinct \(x_i\) of rank \(b\) have real limit \(t<1\). For some
fixed \(k\ge1\), after taking a subsequence, \(U^kx_i=y\) is constant
and \(U^j x_i\to\infty\) for \(0\le j<k\). Indeed, take a finite \(K\)
at which every rank-\((b+K)\) point is strictly above \((1+t)/2\).
If every stage through \(K\) escaped on this sequence, (2) would give
\(z(U^Kx_i)\to t\), a contradiction. Take the first stage with a
bounded subsequence and then a constant subsequence. Every image of
an odd step is a unit. Applying (2) up to that stage gives \(t=z(y)\).
The disjointness above determines \(k\) and \(y\) uniquely.

Conversely a unit \(y\) at rank \(d\) has arbitrarily large unit
predecessors \(x_e=(2^e y-1)/3\) of rank \(d-1\). For example,
choose \(e\) in a suitable class modulo six to achieve
\(2^ey\equiv4\pmod9\). Their real points approach \(z(y)\) by (2).
Iterating closure supplies every higher unit point. Taking the higher
unit points along an actual forward ray supplies one. This proves (1).
For each \(k\ge1\), the closed \(k\)-th derived set is precisely
\(\{1\}\cup\bigcup_{j\ge k} A_{b+j}^*\). The inclusion from above
follows from (1) applied to this tail at rank \(b+k\) and isolation of
its ordinary points. For the reverse inclusion, every point in the
next layer has the infinitely many unit predecessors just constructed,
and one is approached on the forward ray. This gives the claimed
derived ranks by induction and intersection.

## Local coordinates over each real point

For the upper inclusion at \(t=z(y)\) of rank offset \(k\), take the
constant endpoint subsequence from the preceding argument. Write its
\(k\) forward valuations in order. On a further subsequence each is
constant or tends to infinity. The last valuation tends to infinity,
because its source tends to infinity while its target is fixed. Let
\(j\le k\) index the first divergent valuation. At its source \(u_i\),
the integers \(3u_i+1\) tend to zero in \(\mathbb Z_2\). Inverting the
preceding fixed valuations proves that the binary limit belongs to
\(D_j\). At an isolated real point, injectivity gives the singleton
joint fibre.

For the opposite inclusion fix \(\xi\in D_j\) with \(j\le k\), a trit
target \(\eta\), and a precision \(h\) tending to infinity. Let
\(e_1,\ldots,e_{j-1}\) be the finite valuations of \(\xi\) preceding
the odd state \(-1/3\). Starting backwards from \(y\), take \(k-j\)
unit predecessors with exponents at least \(h\). Denote the resulting
unit by \(v\), allowing \(v=y\) when there were no such steps. Their
real coordinates all tend to \(z(y)\), by (2).

Choose the next predecessor \(w=(2^e v-1)/3\), with \(e\ge h\), so
that the final \(j-1\) inverses of the specified fixed word give an
ordinary source \(x\equiv\eta\pmod{3^h}\). In detail the full fixed
inverse expression is \((2^S w-c)/3^{j-1}\) with integral \(c\).
One residue \(w\equiv R\pmod{3^{j-1+h}}\) suffices. The congruence
\(2^e v\equiv1+3R\pmod{3^{j+h}}\) has arbitrarily large solutions,
since two generates the units modulo every power of three. Divisibility
of the full numerator gives each intermediate inverse divisibility by
reducing the numerator modulo the successive powers of three, starting
at the target end. All intermediate sources are positive odd integers
for large \(h\). They tend to infinity, so (2) gives \(z(x)\to z(y)\).
In the binary topology \(w\to-1/3\), hence \(x\to\xi\). This proves
the complete product fibre at every finite positive rank offset.

The union of the \(D_j\) is dense in the odd binary integers. For a
binary source that never reaches zero, keep a finite initial sequence
of odd exponents whose sum exceeds the requested precision and replace
its endpoint by \(-1/3\). The inverse word gives the same initial
binary residue. A source that reaches zero already belongs to the
union. Applying the finite-fibre result to units at sufficiently high
ranks proves the last row of the table by a diagonal sequence.

The nonatomic terminal corrections constructed using inverse paths of
unbounded negative grade concern a different limit. The countable
fixed-rank closures above allow such weak limits as \(b\to-\infty\).
Proving that a positive ordinary mechanism forced a perfect subset at
one fixed rank would exclude escape. The description here does not
provide that mechanism.
