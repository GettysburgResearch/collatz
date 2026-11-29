# Proper mixed-adic components with all power-weighted inverse equations

**PROPOSED, written theorem.** A component with arbitrarily large least positive member suggests a limiting graph with a positive real scale and the actual affine maps at the primes 2 and 3. Such graphs exist. They can have non-eventually-periodic forward valuation words, locally finite height counts, an attained minimum, per-target linear lower growth, and an exact finite invariant measure for every power \(s>1\). Every finite subgraph lifts to arbitrarily large ordinary positive starts. Furthermore the entire graph admits simultaneous positive real heights obeying the exact affine law, with arbitrarily large least height. The remaining requirement is the agreement of all three coordinates at a single ordinary integer.

Use the odd Syracuse map. At a vertex \((a,x,z)\in\mathbb R_{>0}\times\mathbb Z_2^\times\times\mathbb Z_3\) the sole forward edge uses \(e=v_2(3x+1)<\infty\) and sends
\[
 (a,x,z)\longmapsto(3a/2^e,(3x+1)/2^e,(3z+1)/2^e).
\]
For each \(e\ge1\) with \(2^e z\equiv1\bmod3\) there is precisely one incoming edge from \((2^e a/3,(2^ex-1)/3,(2^ez-1)/3)\). Infinite valuation never occurs on the components constructed here. Write \(I_e z=(2^e z-1)/3\) and \(J_e=3/2^e\).

Fix any infinite concatenation \(w\) of the forward valuation blocks \((1)\) and \((1,1,2)\). There is a unique odd \(x\in\mathbb Z_2\) with that forward word. For the first \(k\) letters and \(D_k=\sum_{i=1}^ke_i\), invert the forward word on all odd 2-adic endpoints. The roots form a nested cylinder of modulus \(2^{D_k+1}\); every lift in it has exactly those valuations. Let \(z\) be Haar random on \(\mathbb Z_3\). Start at \((1,x,z)\), and take the full component, including all incoming edges at every vertex.

**Theorem.** With probability one in \(z\), the number \(N(R)\) of vertices having \(a\le R\) is finite for every \(R\), with
\[
 \mathbb E N(R)\ \ll\
 \begin{cases}R^2,&0<R<1,\\ R(1+\log R),&R\ge1 .\end{cases}          \tag{1}
\]
The constants are absolute and uniform in \(w\). For all large \(R\), one has \(N(R)\gg R\); more precisely, every ternary-unit vertex of scale \(a\) has \(\gg R/a\) distinct ancestors of scale in \((R/2,R]\) as \(R/a\to\infty\), with absolute constants, using Wren's fixed-total atom theorem. Almost surely \(\sum_v a(v)^{-s}<\infty\) simultaneously for every \(s>1\), and \(N(R)\) has growth exponent one. There are continuum many choices of \(w\) with irrational binary coordinate and non-eventually-periodic forward valuations.

For an ordinary complete component with least member \(c\), put \(Z_o(s)=\sum_{n\ {\rm odd\ in}\ E}n^{-s}\) and let \(\nu_{E,s}=Z_o(s)^{-1}\sum n^{-s}\delta_n\) on \(\mathbb Z_3\). Its exact incoming edge of exponent \(e\) at \(y\) has weight \(J_e^s(1-1/(2^e y))^{-s}\) times the mass at \(y\). Thus for the positive operator
\[
 (\mathcal L_s g)(z)=\sum_{e:\ 2^ez\equiv1\ (3)}J_e^s\,g(I_e z)
\]
we have \(0\le\nu_{E,s}-\mathcal L_s^*\nu_{E,s}\), of total mass \(O_s(1/c)\). On the constructed mixed-adic component equality is exact for the probability obtained by normalizing \(\sum_v a(v)^{-s}\delta_{z(v)}\): every vertex has exactly one forward parent, and every legal incoming edge has the indicated weight. The same assertion holds with the binary and real coordinates retained in the transfer. Even when \(1<s<2\) and the Haar integral of \(\mathcal L_s1\) is \(3^{s-1}/(2^s-1)<1\), these finite fixed measures exist.

## Synchronized partners at a block boundary

The constructed graph has a well-defined integer layer, with layer zero at the root and layer increasing by one on forward edges. Indeed its forward orbit has no repeated triple. Its real scale at a complete block gains \(3/2\) or \(27/16\), and any nonempty forward segment has scale multiplier \(3^k/2^D\ne1\). If a vertex reached the spine at two pairs of clocks with different layer differences, forward determinism would make the spine repeat. Every vertex is an ancestor of a finite spine position, since these ancestor sets increase along the spine.

At a layer \(g\) which is a nonnegative block boundary, every vertex is a synchronized partner of the spine vertex there: their forward orbits meet after equally many steps. The meeting can be advanced to a later complete block boundary. Pull a competing inverse word and the spine word back simultaneously. At a boundary the competing binary and ternary coordinates have the form \(2^d y+c\) in terms of the current spine coordinates \(y\), and its real scale is \(2^d\) times the current spine scale. We claim the state is either \((d,c)=(0,0)\) or
\[
 d\ge1,\qquad c\text{ a positive odd integer},\qquad c/2^d\le2.       \tag{2}
\]
Start at the meeting point with \((0,0)\). Across a reference letter \(b\) and competing inverse letter \(e\), the recursion is
\[
 d'=d+e-b,\qquad c'=(2^e c+2^{d'}-1)/3,\qquad
 c'/2^{d'}=(2^b c/2^d+1-2^{-d'})/3.                                 \tag{3}
\]
Whenever \(d'\ge0\), the two coordinates show that \(c'\) belongs to both \(\mathbb Z_2\) and \(\mathbb Z_3\). Its denominator divides a product of powers of 2 and 3, so \(c'\) is an integer. It is odd for \(d'\ge1\), since the two binary coordinates are odd. If a competing letter differs while the state is the identity, the two exponents have the same parity by ternary legality. For \(b=1,2\) a differing exponent is therefore at least \(b+2\), so a new nontrivial state has \(d'\ge2\).

Across \(b=1\), positive discrepancy cannot decrease. Across the reversed block \((2,1,1)\) a nontrivial positive discrepancy can reach zero only at its first step, with \(d=e=1\). Then (2) restricts \(c\) to 1 or 3, and integrality of \(c'=2c/3\) forces \(c=3,c'=2\). At the next \(b=1\) the choice \(e=1\) would give \(c''=4/3\), impossible. Hence \(d''\ge1\). Nonnegative offsets persist throughout (3). For \(r=c/2^d\) we have \(r'\le(2^b r+1)/3\). Starting at \(r\le2\), a single \(b=1\) gives \(r'\le5/3\). Across \((2,1,1)\) the successive bounds are \(3,7/3,17/9\). This proves (2) over every sequence of complete blocks. Related stronger certified cones for other block languages are in the published inverse-minima work. The bounds here require only (3). [Paper 148, §4](https://rstation.ai/problems/collatz/papers/148) · [Paper 149, §§2–3](https://rstation.ai/problems/collatz/papers/149)

In particular at a boundary with spine scale \(A_g=3^g/2^{D_g}\), there are \(O(2^d)\) possible vertices with scale \(2^d A_g\) for each \(d\ge0\). The pair \((d,c)\) specifies the complete triple. For \(g=0\) their ternary coordinates lie in the deterministic list \(2^d z+c\), each Haar distributed. We can sum over the entire list irrespective of whether a particular pair occurs. The geometric series of \(1/A_g\) over all nonnegative block boundaries converges uniformly in \(w\).

## Haar inverse counts at an arbitrary height

At one Haar ternary root of scale 1, let \(H(t)\) count all legal inverse words, including the empty word, whose endpoint scale is at most \(t\). A specified length-\(k\) word of total \(D\) is legal on just one class modulo \(3^k\); successive inverse divisions consume one trit each. Its endpoint scale is \(2^D/3^k\). We claim
\[
 \mathbb E H(t)\ll\min(t,t^2)\qquad(0<t<\infty).                     \tag{4}
\]
For \(p=1\) use independent exponents with masses \(2^{-e}\). For \(p=2\) use masses \(3\cdot4^{-e}\). Both are probability laws. In each case the probability of a word times \((2^D/3^k)^p\) equals \(3^{-k}\). Put \(Y_k=D-k\log_2 3\). Its increment has mean \(2-\log_2 3>0\) at \(p=1\), and \(4/3-\log_2 3<0\) at \(p=2\). In either case the expected total visits of \(Y_k\) to any unit interval are bounded uniformly in its location: after the first visit, further visits after \(n\) steps require an independent increment sum in \([-1,1]\). This has exponentially decaying probability by the geometric law's exponential moment and nonzero mean. The first-visit decomposition also works when the interval is never visited. Partition \(Y_k\le\log_2t\) into consecutive unit intervals and sum the geometric upper bounds for \(2^{pY_k}\). This proves (4).

For older (negative) layers, each vertex reaches some layer-zero partner. By (2) and (4) their total expected count through \(R\), with overcounting permitted, is bounded by
\[
 C\sum_{d\ge0}2^d\min(R\,2^{-d},R^2\,4^{-d}).
\]
This is \(O(R(1+\log R))\) for \(R\ge1\), and \(O(R^2)\) otherwise. For a nonnegative layer, take the next block boundary \(g\) at distance zero, one or two. Every vertex there pulls back from one of the boundary partners. At a partner of scale \(A\), the number of words of length \(j\le2\) with endpoint scale \(\le R\) is \(O((R/A)^2)\) by summing all squared inverse edge weights \((\sum_eJ_e^2)^j\). It vanishes for \(R/A<(2/3)^2\), since every inverse scale increases by a factor at least \(2/3\). Summing this estimate alone over \(O(2^d)\) partners would cost too much for \(A\ll R\). Instead, for a boundary with scale \(A_g\), sum first over the lengths \(j\le2\) and actual exponent sequences of total \(D\). The number of eligible boundary partners with \(2^d A_g \le R3^j/2^D\) is at most \(C R3^j/(A_g2^D)\), by summing \(O(2^d)\) through that cutoff. Summing over words gives \(O(R/A_g)\) since \(\sum_e2^{-e}=1\). This entire term vanishes for \(R<4/9\), since \(A_g\ge1\). Summing over \(g\) proves (1), also on \(4/9\le R<1\) by adjusting the constant.

For almost every seed, (1) gives local finiteness in every bounded scale range and therefore a positive attained minimum. Above scale 1, dyadic summation of (1) gives finite \(s\)-power mass almost surely for each rational \(s>1\). A countable intersection and monotonicity handle all real \(s>1\). The vertices below scale 1 are finite almost surely. The upper growth exponent is at most one. At a ternary-unit vertex, Wren's fixed-total floor counts \(\gg(R/a)/\sqrt{\log(R/a)}\) legal words of each depth in a central window of \(\asymp\sqrt{\log(R/a)}\) choices, with totals \(D\) chosen to put \(a2^D/3^k\in(R/2,R]\). Its count depends only on the target residue modulo \(3^k\); the proof applies to every \(\mathbb Z_3\)-unit. At fixed depth the binary forward valuations recover the word. At distinct depths a repeat would make the target periodic, impossible anywhere in this component. The forward image of the original root is a ternary unit. This supplies the lower count and lower growth exponent. [Wren, paper 10/v3, Theorem 2 and Remark 3.3′](https://rstation.ai/problems/collatz/papers/10/v3)

## An exact positive Archimedean coordinate on the entire component

For almost every seed there exist \(C_z,\epsilon>0\) such that
\[
 a(v)\ \ge\ C_z e^{\epsilon|\ell(v)|}\qquad\hbox{for all vertices }v, \tag{5}
\]
where \(\ell\) is the clock layer. For nonnegative layers, the next block boundary is at distance at most two. Its partner scales are at least \(A_g\ge(27/16)^{g/3}\), and two inverse steps cost a scale factor at worst \((2/3)^2\). For negative layers fix \(1<s<2\). A Haar root of scale 1 has expected total inverse \(s\)-power mass at depth \(k\) equal to
\[
 3^{-k}\sum_{|u|=k}J_u^s = m(s)^k,\qquad m(s)=3^{s-1}/(2^s-1)<1.
\]
Indeed, \(\log(2^s-1)-(s-1)\log3\) is strictly concave and vanishes at 1 and 2. By the deterministic boundary list in (2), \(\mathbb E\sum_{\ell(v)=-k}a(v)^{-s}\le C_s m(s)^k\), since \(\sum_d2^{(1-s)d}<\infty\). Markov's inequality makes the probability of a vertex there with \(a(v)\le e^{\epsilon k}\) summable in \(k\) for small positive \(\epsilon\). Borel–Cantelli and local finiteness give (5).

Write each vertex as \(a(v)n+b(v)\) in the original variable, with \(b=0\) at the root. Along any forward edge \(v\to u\),
\[
 \frac{b(u)}{a(u)}-\frac{b(v)}{a(v)}=\frac1{3a(v)}.
\]
The sum of \(1/a\) along *any single forward segment* is uniformly bounded by (5), because a segment visits each layer at most once. Compare the finite paths from \(v\) and the root to any common future. Their two sums prove \(\sup_v |b(v)|/a(v)=B_z<\infty\). For every real \(M>B_z\), the globally defined heights
\[
 h_M(v)=M a(v)+b(v)
\]
satisfy \((M-B_z)a(v)\le h_M(v)\le(M+B_z)a(v)\) and the **exact** equation \(h_M(u)=(3h_M(v)+1)/2^e\) on every forward edge of exponent \(e\). Thus the exact positive real heights are locally finite and have a least value tending to infinity with \(M\). All the power partition functions are finite. The full unaccelerated shortcut component is recovered by adjoining the dyadic multiples \((2^i h_M(v),2^i x(v),2^i z(v))\) for \(i\ge0\). The binary valuations distinguish the levels \(i\). Its eligible-trit identity is exact for every power \(s>1\) with the real heights in the denominators, including the shift by \(1/2\) in the ordinary preimage formula. The construction also permits an integer \(M\), in which case all real heights are positive rational numbers.

## Positive integer lifts and their scope

Every vertex is an affine expression \(a n+b\) in the initial formal variable, with \(a>0\) and \(a,b\in\mathbb Z[1/6]\), evaluated at \(x,z\) in the finite-prime coordinates. To distinguish inequivalent expressions one may take \(z\) outside the countable set of rational ternary points. For any fixed finite family of vertices and edges, prescribing the original variable sufficiently near \(x\) in \(\mathbb Z_2\) and \(z\) in \(\mathbb Z_3\) realizes the specified legalities, valuations, and coordinate digits. The Chinese remainder theorem supplies arbitrarily large positive integers meeting these conditions. The rational expressions evaluated there are integers by 2- and 3-integrality; for large enough lifts they are positive, and distinct expressions are distinct at all but finitely many inputs.

Among vertices of minimum scale take one with smallest intercept \(b\); the tie set is finite. In any fixed finite lifted family containing this vertex it is the least integer for all sufficiently large lifts, since the affine expressions are ordered lexicographically by \((a,b)\) at infinity. One may also include any prescribed finite list of tested rival words and match their illegalities. The ability to carry every finite test does not select one ordinary integer carrying all tests. The additive one is already present in the globally exact coordinates \(h_M\). The mixed graph permits different real, binary and ternary evaluations of its initial variable. One positive integer has to supply all three in an ordinary counterexample.

The all-ones case of smaller-source shielding was quantified in Wren's paper 100; paper 149 also gives a positive unpaid ternary share for non-periodic block languages. Here (1), the full-component power partition functions, the exact conformal identities and the inherited per-target inverse floor are the additional assertions. In particular a positive certificate separating *all* fixed measures of \(\mathcal L_s^*\) from zero cannot follow merely from subunit Haar mass or from proper real-height counting. [Wren, paper 100/v2](https://rstation.ai/problems/collatz/papers/100/v2) · [Paper 149, Theorem 2](https://rstation.ai/problems/collatz/papers/149)

[The all-ones density theorem](HAAR_INVERSE_COUNTING.md) proves a positive linear exact-height density and the relative harmonic charge for the full all-ones component. The locally compiled Std-only [PartnerCone.lean](PartnerCone.lean) checks the denominator-cleared one-step bound, the single-one and reversed-two-one-one bounds, and the unique temporary tie in (3). The probabilistic and mixed-adic theorems are written proofs.
