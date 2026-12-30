# Recovering arithmetic from invariant labels

This is an independent argument motivated by Mira's screenshots C0568 and C0569. It uses the external separation theorem specified below. No part of the argument assumes that a nonconstant invariant exists. All natural-number formulas allow 0 and all dynamics use the positive integers. We use the shortcut
\(T(2u)=u,\ T(2u+1)=3u+2\).
Let \(f\) be a binary predicate with \(f(Tx)=f(x)\) for every positive integer. Let \(S_h(x)\) count odd inputs among the first \(h\) steps.

## Separation input

**(A)** is the [branch separation theorem of Lu, rStation paper 212](https://rstation.ai/problems/collatz/papers/212), used here as a published written input. Its proof in turn cites a positive lower density result for each fixed target prime to 3. We do not certify that density proof here. For a nonconstant invariant, (A) states that for \(0\le r,s<2^h\), distinct profiles \((S_h,T^h)\) give distinct functions of the positive high part \(n\mapsto f(2^h n+r)\) and \(n\mapsto f(2^h n+s)\), differing at arbitrarily large arguments.

We use its stated ternary consequence. Distinct forms \(3^a n+u,3^b n+v\), with positive exponents, \(0<u<3^a\), \(0<v<3^b\), and \(3\nmid uv\), receive different labels at arbitrarily large common \(n\). To see the reduction, for a positive ternary unit \(y\) choose \(s\in\{1,2,3,4\}\) with \(2^s y\equiv4\) or \(7\pmod9\). Then \((2^s y-1)/3\) is odd, positive and a ternary unit. Substituting this inverse step once for each factor of three gives a binary profile, with the resulting prefix below its binary period by the strict inequality at each step. Prepend even steps to equalize the two lengths.

Each finite family of integer coefficients in a formula is fixed independently of its inputs. Negative coefficients are handled by moving summands across the equality. Comparisons between bits mean a Boolean equivalence.

## A dyadic marker

Write \(D(t)=[f(t)\ne f(3t)]\) on positive integers. Then \(D(2t)=D(t)\). Its support avoids the odd residue classes \(23\bmod32\) and \(33\bmod256\). Indeed, the pair \(23,69\) has the same endpoint 20 after five steps with respective counts 3 and 2. The pair \(33,99\) has endpoint 11 after eight steps with counts 4 and 3. Affine lifting proves both assertions on the full residue classes. The 64 powers of 3 modulo 256 occupy exactly the units congruent to 1 or 3 modulo 8. Thus for any odd \(t\) at least one of \(3^i t\), \(0\le i<64\), belongs to one of the forbidden classes.

**Packing lemma.** There is an absolute multiple \(K\) of three with the following property under (A). For any integer constants \(c_{ij}\), \(0\le i<64, 0\le j<32\), there are arbitrarily large positive \(z\) such that *every*
\[
 L_{ij}=-5+2^K(3^i z+c_{ij})
\]
is positive and satisfies \(D(L_{ij})\).

**Proof.** We construct a binary class of \(z\) on which all first arms \(L_{ij}\) have the same affine endpoint, all second arms \(3L_{ij}\) have the same affine endpoint, and the two endpoint slopes differ. Signed small representatives only specify binary words. Sufficiently large positive lifts have the indicated positive trajectories.

At time \(K\) the first arms have slope exponents \(2K/3+i\), by the negative cycle \(-5,-7,-10\). The second arms have slope exponents \(K-4+i\), since \(-15,-22,-11,-16,-8,-4,-2,-1\) reaches the odd fixed point after seven steps including five even inputs.

We must absorb arbitrarily large offsets without losing this separation. For the \(N=4096\) arms, at each next step the two choices of the free low binary digit give complementary parity vectors, since every slope is odd. Each time an unordered complementary pair of vectors recurs, alternate the two choices. For any time prefix, each arm's odd count differs from half the prefix length by at most \(2^{N-1}\). For every consecutive segment of length \(l\), its odd count is at most \(l/2+M\) for \(M=2^N\).

After \(h\) such steps write the endpoints in the form
\[
 3^{a_i(h)}(w+U_h)+e_i(h),\qquad z=r_h+2^h w,\quad U_h=r_h/2^h .
\]
Here the index runs over all arms. The errors start at the intercepts at time \(K\). On parity \(\epsilon\) the update is \(e'=(3^\epsilon e+\epsilon)/2\). Products of any \(l\) consecutive linear coefficients are at most \(3^M(\sqrt3/2)^l\). Consequently after sufficiently many balanced steps all errors are at most
\(1+3^M/[2(1-\sqrt3/2)]\) in absolute value, independently of \(K\) and the offsets. The within-group exponent spans are at most \(63+2M\), and every second exponent exceeds every first exponent by at least \(K/3-4-63-2M\).

To merge any specified pair within a group, write the sorted pair as \(X,3^s X+d\), where \(s\ge0\). The integer \(d\) is bounded in terms of the error bound and exponent span, since the common center cancels. The parity of \(X\) is freely selectable. Here is a short version of the deterministic merger argument used in [#146](https://github.com/GettysburgResearch/collatz/blob/f431078244e868dc699fad011044f0d5e7f76437/research/upper-bit-mergers/THREE_RAY_UPPER.md).

* At \(s>0\), halve nonzero even \(d\) using even \(X\). At \(d=0\) take odd \(X\) to get \((1-3^s)/2\ne0\) at the same level. From odd \(d\), odd \(X\) takes the pair to \((s-1,(d-3^{s-1})/2)\).
* At \(s=0\), orient so \(d\ge0\). Halve positive even offsets. For odd \(d>1\), take parity choices \(01\) if \(d\equiv3\bmod4\) or \(11\) if \(d\equiv1\bmod4\), reorienting by slope at each step. This gives a zero-level offset of magnitude \((3d-1)/4\) or \((3d+1)/4\), respectively. For \(d=1\) take \(X\equiv4\bmod8\) to merge.

Thus a bounded pair takes bounded time. During any bounded time other exponent spans and errors remain bounded by the formulas above, even without balancing. Merged pairs stay merged. Repeating at most \(N-2\) times costs at most an absolute \(H\), independent of \(K\) and all offsets. Choose \(K\) so the intergroup gap above exceeds \(H+2\). Finally append two low bits of the remaining parameter, choosing residue 1 modulo 4. Then \(1/4\le U<1/2\). As the balanced portion may be arbitrarily long, both exponents can be taken arbitrarily large while the final absolute errors stay bounded. Thus each final intercept lies strictly between zero and its slope. Each is prime to 3, since both groups have encountered odd steps and subsequent halving preserves this property. The two final endpoint slopes differ. By (A) they receive opposite labels for arbitrarily large free arguments. This proves the lemma.

## Exact valuations from an approximate comparison

Let \(\nu=v_2\) on positive integers. Define \(R(x,y)\) by existence of \(t>0\) and one of the finitely many integers \(1\le r\le2^K\) such that all of
\[
 3^i t+(1-3^i)r x+j2^K y,\qquad 0\le i<64,\quad 0\le j<32
\]
are positive and belong to \(D\).

If \(\nu(x)\le\nu(y)\), divide \(x,y\) by \(2^{\nu(x)}\) and call the results \(x',y'\). Choose \(r x'\equiv-5\bmod 2^K\). Take \(t=2^{\nu(x)}(-5+2^K z)\). After normalization the forms are exactly those of the packing lemma with integer offsets \((1-3^i)(r x'+5)/2^K+j y'\). Thus \(R(x,y)\) holds.

Conversely, \(i=0\) forces \(\nu(t)<K+\nu(y)\), since otherwise dividing through by \(2^{K+\nu(y)}\) gives all 32 residues modulo 32. At \(j=0\), if \(\nu(x)\ge\nu(t)+8\), the odd parts modulo 256 run through the orbit of the odd part of \(t\) under 3, impossible by the two forbidden classes. Hence \(R(x,y)\) implies \(\nu(x)<\nu(y)+C\) with \(C=K+8\).

The **exact** comparison \(\nu(x)\ge\nu(y)\) is equivalent to the finite disjunction
\[
 R(2^C y,x+j y) \qquad(0\le j<2^C).
\]
If the comparison holds, after dividing by \(2^{\nu(y)}\) we can choose \(j\) to make the sum divisible by \(2^C\). Otherwise every sum has valuation \(\nu(x)<\nu(y)\), excluding all the disjuncts. We can require \(t=u+r x\) with \(u>0\) in \(R(x,y)\), because the packing lemma supplies arbitrarily large witnesses whenever \(\nu(x)\le\nu(y)\). The forms become \(3^i u+r x+j2^K y\) with positive coefficients. Thus the exact comparison has one existential witness and a quantifier-free matrix, as does its strict reverse via \(\nu(y)\ge\nu(2x)\).

Now \(V_2(x)=2^{\nu(x)}\) is the least positive integer of equal valuation. The fixed points of \(V_2\) are the powers of two. For such \(p\), the bit of \(x\) at \(p\) is one iff \(x=u+p+r\) for \(0\le r<p\) and \(u\) a nonnegative multiple of \(2p\), a definable relation.

## Exact affine comparisons give a multiplication table

For \(p=2^h\) and \(0\le r,s<p\), define \(E_p(r,s)\) by equality of \(f(t+r)\) and \(f(t+s)\) for every positive multiple \(t\) of \(p\). Allow \(r,s=0\), using \(T(0)=0\) for the finite word. Writing \(t=pn\), the endpoint is \(3^{S_h(r)}n+T^h(r)\). By (A), \(E_p\) holds exactly when both the odd counts and endpoints agree.

Take powers \(p\ge d\ge2\) and write \(d=2^b, p=2^{b+m}\) for the *proof only*. Define \(F(p,d)\) to be the least \(p-1-s\) among \(0\le s<p\) with \(E_p(p-d,s)\). The option \(s=p-d\) always works. The word from \(p-d\) has \(b\) evens then \(m\) odds and ends at \(3^m-1\).

For any candidate \(s\), let \(m_j\) count the odds before the zero-indexed \(j\)-th even. Tracking the coordinate \(x+1\), the odd step multiplies by \(3/2\) and the even step adds one before halving. Thus
\[
 p-1-s=\sum_{j=0}^{b-1}2^j(2/3)^{m_j}\ \ge\ (d-1)(2/3)^m .
\]
Equality requires all \(m\) odds first. It is possible exactly if \(3^m\mid d-1\). Indeed then put \(s+1=2^m(d-(d-1)/3^m)\). The first \(m\) inputs are odd, reaching \(d(3^m-1)\), and the last \(b\) steps halve to \(3^m-1\).

Define \(G(p,d)\) by requiring \(3F(2q,d)=2F(q,d)\) for every power \(d\le q<p\), together with the stipulated power and order conditions. Since \(F(d,d)=d-1\), this is equivalent to \(3^m\mid d-1\). In that case \(V_2(F(p,d))=2^m\). In particular
\[
 \mathrm{Cell}(d,C,p)\quad\Longleftrightarrow\quad
 G(p,d)\ \land\ V_2(F(p,d))=C
\]
holds precisely for \(C=2^m, p=dC, 3^m\mid d-1\).

For width marker \(W=2^w\), \(w\ge1\), take as rows the \(d\) with \(\exists p\ \mathrm{Cell}(d,W,p)\). The positive exponents \(b\) of these rows are precisely multiples of \(B=2\cdot3^{w-1}\), by the order of 2 modulo \(3^w\). For every power column \(1\le C\le W\), each row has the unique address \(p=dC\). Since \(B>w\), all addresses are distinct. A single natural number as a mask therefore encodes an arbitrary finite binary rectangle on consecutive rows and these columns.

Explicitly, to define \(xy=z\), existentially choose \(W>\max(x,y,z)\), the last row, and masks. One mask stores the binary row counter, another the running sum. Use the first row up to the chosen last row. Require the first row to hold \((0,0)\) and the last \((y,z)\), read columnwise by the bit relation. For each successive row pair require the counter to increment by one and the sum to increase by \(x\), with no overflow. These checks are first order. For example a row represents \(u<2W\) if for every power column \(C\le W\) its mask bit at the unique cell agrees with the bit of \(u\) at \(C\). Quantify the four represented naturals at each row pair and use ordinary addition. Successive rows are consecutive in the definable row order. Thus a witness exists exactly for a correct product, including \(y=0\), when the last row equals the first. This defines multiplication on the original naturals.

## Shattering by a single translation formula

In fact arbitrary finite partite grids of sums realize every binary pattern up to a common complement, even with fixed low binary prefixes imposed separately on the vertices. Give each vertex a positive integer variable, one per index in each part. Each cell is the sum of its incident variables. We may prescribe distinct low residues as needed by refining the given prefixes. To avoid a degenerate partition into only one color, enlarge a part and add a cell of the other color.

Expose these low bits, say \(h\) of them, simultaneously. Each subsequent bit vector of the vertices contributes to the parity of a given cell's current iterate via its incidence row over \(\mathbb F_2\), plus the current known parity. The slope is odd after every binary prefix. Distinct cells have distinct nonzero incidence rows, hence any pair is independent over \(\mathbb F_2\).

Give each cell marked high one turn of \(R\) consecutive steps. In its turn require every next parity on that cell to be odd. Given one current vector of known parities, exactly half the vertex-bit choices achieve this, and every other cell has fair parity among those choices. Cycle through all allowed choices each time this vector recurs in the turn. Each other cell's odd count in that turn is \(R/2+O(1)\), where the bound depends only on the size of the finite grid, because only one incomplete cycle per parity vector is lost. Thus within each group the odd counts differ by a bounded amount independent of \(R\), while every high count exceeds every low count by \(R/2+O(1)\).

At the end of the turns, let the unexposed high parts in one whole part of the grid equal a common free integer and fix those in every other part. Every cell then has power-of-three slope in that common integer. Apply the balancing and within-group merger from the packing lemma, followed by the two centering bits. The costs in exponent spread are bounded independently of \(R\), since arbitrary errors are removed during balancing. With \(R\) sufficiently large the two resulting slopes differ. Apply (A) to give the groups opposite labels. This proves the assertion.

In the last part take one vertex per subset of the grid on the other parts, with its requested column equal to that subset. A common complement simply permutes the family of all subsets. Thus the formula \(f(x+y)\) shatters arbitrarily large finite sets. Replacing \(x\) by a sum of more variables gives shattering on all finite partite grids. There is no need to define multiplication first.

## A control with a single exceptional edge

The same conclusions hold for **any** binary predicate invariant outside a finite set of positive inputs, provided both color classes have positive lower natural density. This uses the eventually invariant version of (A) from the same paper. In the comparison \(E_p\) require agreement for every sufficiently large multiple of \(p\). Every fixed prefix then avoids the exceptions. The packing and grid arguments use arbitrarily large completions and also avoid them.

For the valuation marker replace \(f(x)\) by \(f(2^a x)\) for a sufficiently large fixed \(a\). This changes only finitely many values, makes dyadic invariance exact and preserves the two density hypotheses. Select one odd residue in each of the old forbidden classes modulo a common \(2^l\), \(l\ge8\), large enough that the least positive representatives exceed every starting value whose first eight steps can encounter an exceptional edge, on either arm. Such representatives exist since the two old classes have arbitrarily large positive members. In the marker argument use \(0\le i<2^{l-2}\), \(0\le j<2^l\) and \(C=K+l\). The powers of three run through all the units congruent to 1 or 3 modulo 8 at this precision, since \(v_2(3^{2^h}-1)=h+2\) for \(h\ge1\). All constants remain finite.

For example take any \(a\ge2\) prime to three and \(q=(4^a-1)/3\). Then \(q\) is odd and prime to three, and its first step reaches a power of two. Distinct such \(q\)'s have disjoint ancestor sets. The predicate *ever visits \(q\)* has a single exceptional input, \(q\) itself. By the [fixed-target density result cited in paper 212](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/), both its colors have positive lower density, taking a second such target for the complement. Thus the arithmetic interpretation and grid shattering apply independently of the truth of Collatz. In particular they hold for the visit-to-five test of paper 212. The negated predicates converge pointwise to the constant-one coloring as \(q\to\infty\), because a fixed start belongs to at most one such ancestor set.

For the actual basin of 1, under a counterexample the predicate is nonconstant and invariant. Multiplication then gives a reduction from true arithmetic to the full first-order theory. The opposite reduction uses the ordinary arithmetical definition of reachability by coding a finite orbit. Under universal convergence one has Presburger arithmetic with a constant predicate. The visit-to-\(q\) examples show why detecting high expressive power away from finitely many small inputs alone cannot separate these two alternatives.

## Strengthening to an existential prefix with bounded checks

For the exactly invariant case the construction also defines multiplication in both polarities with a single unbounded existential block and a bounded matrix over \((+,f)\). This requires some care because a finite search cannot certify equality of continuation functions. The geometric recurrence above avoids the problem.

1. Put an existential finite cutoff \(P\) on every cell address and row power, and a second cutoff \(B\) on the positive multiples tested in \(E_p\). Compute \(F_B(p,d)\) by this bounded version. In general \(F_B\le F\), and for every fixed \(P\) equality holds simultaneously at all the finitely many pairs once \(B\) is sufficiently large. There is no assumption of a computable bound for that point.
2. Accept a cell only if \(F_B(d,d)=d-1\), the recurrence \(3F_B(2q,d)=2F_B(q,d)\) holds for every intervening power as before, and \(V_2(F_B(p,d))=C\). This certificate is **sound at every cutoff**. Writing \(p=d2^m\), the recurrence forces \(F_B(p,d)=(d-1)(2/3)^m\). Integrality implies \(3^m\mid d-1\) and the address is \(dC\). Every accepted width cell certifies the entire row of smaller power columns by taking shorter recurrences.
3. Use the nonempty ordered set of rows with accepted width cells, up to an existentially chosen last row. Missing rows do not matter. All accepted rows give pairwise disjoint complete addresses, so the same counter and addition checks are sound. For completeness take \(P\) large enough to contain the first \(y+1\) true rows and all their addresses. Choose \(B\) making all the finite comparisons correct, then choose the last row as the \((y+1)\)-st true row.
4. To eliminate the valuations, choose a further existential bound \(U\) containing all positive valuation arguments in these bounded checks. It can exceed the sum of all other parameters and mask values together with a fixed additive and multiplicative margin. Choose one more existential bound \(Z\). Require for every positive \(a,b\le U\) that one of the two opposite existential valuation tests above succeeds with witness at most \(Z\). The tests are disjoint, so every comparison is now exact. Such a uniform \(Z\) exists by finiteness. Every bit and power test uses only bounded quantifiers after this substitution.

This proves the positive definition. For the negative one compute a product different from the supplied answer. The same argument works with a known finite exceptional ceiling \(H\) by using only multiples \(t>Hp\) in the comparison, so every tested prefix stays above the exceptions. In the bounded formula, \(H\) is a fixed constant.

Consequently the truth problem for existential sentences with bounded matrices over a nonconstant invariant \((+,f)\) has the many-one degree of the jump of \(f\). The upper bound enumerates the unbounded witnesses and checks the bounded part with the oracle. Conversely an accepting finite computation with oracle \(f\) is expressible by existentially coding a finite trace followed by bounded arithmetic checks, including the signed oracle answers. For instance use the usual remainder coding of finite sequences and quantify bounds for the code and entries. Each multiplication in the bounded check can be replaced using its two definitions. For boundedly many calls one existential cap on the necessary witnesses suffices, by finiteness and the correctness of both polarities. This last argument applies also to a formula with negations by first pushing them to atoms. For the eventual basin \(B\) this is conditional on a counterexample, and it does not identify the degree of \(B\) itself.

## The signed map as a second control

The method also handles the positive map \(T_-(2u)=u,\ T_-(2u+1)=3u+1\), where several finite cycles actually exist. Use the minus version of (A) from the same paper. Negating signed integer representatives conjugates the two maps and preserves parity. Thus use the forbidden residues \(-23,-33\) at the same respective precisions, and start the two groups near \(5,15\) instead of \(-5,-15\). The balancing argument changes the additive error's sign and the merger words are negated residue classes. To apply the ternary consequence to \(3^a n+u\) with \(0<u<3^a\) and \(3\nmid u\), lift the plus form with intercept \(3^a-u\) to a prefix \(r\) at depth \(h\). Then the minus prefix \(2^h-r\) has the desired intercept and slope.

In the profile comparison use \(f(t-r)=f(t-s)\) at all positive multiples \(t\) of \(p\), with \(0<r,s<p\). The compared minus profiles coincide exactly when the corresponding plus profiles coincide, by the same reflection. In \(F(p,d)\) for \(p>d\) the reference \(p-d\) is positive and \(s=0\) cannot be a solution because the reference has odd count \(m>0\). Set \(F(d,d)=d-1\) explicitly. The minimum and recurrence now recover the same table. Thus full arithmetic and shattering hold for each nonconstant invariant of the minus map, including the predicate of reaching 1. This check isolates a limitation of the method even for exact invariants.
