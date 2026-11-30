# Exact infinite-history decoding for the stationary real/ternary law

**Priority correction.** Full stationary decoding by the joint real/ternary endpoint, including the same conditional-entropy identity and integer-part bound, was previously proved for iid geometric gaps, and subsequently for all mean-real-contracting geometric parameters. Expanding those gaps gives the iid raw bit version here. The decoded-source affine prefix comparison for powers of two and three was already developed for the critical and supercritical ternary source. We apply those mechanisms to the fair joint law and then pass through the solenoid quotient to identify its dyadic observation sigma fields and tripling cells. [Earlier exact stationary decoding](https://github.com/GettysburgResearch/collatz/blob/f3cf1afc06cc804ba3d3becee0d55902391cfd5e/research/native-pressure-20261118/BOUNDARY-CODING.md) · [Tilted extension](https://github.com/GettysburgResearch/collatz/blob/5845a208956bce43b80cf6b4adbadb849d35c15d/research/astra-nine-hour-20261128/machinery/phase8/TILTED_JOINT_FIBRES.md) · [Decoded ternary affine classification](https://github.com/GettysburgResearch/collatz/blob/dd69808eac0577f387d46cd6bc66af197bb6875e/research/astra-nine-hour-20261128/machinery/phase7/CRITICAL_AFFINE_OVERLAPS.md).

Write \(G=\mathbb R\times\mathbb Q_3\), with rational numbers embedded diagonally when translating both coordinates, and \(f_b(x)=(3^b x+b)/2\) for \(b=0,1\). The stationary joint law \(\nu\) is the distribution of the convergent real and ternary affine series obtained from iid fair **outer** symbols \(b_1,b_2,\ldots\). Write \(Y=f_{b_1}\cdots f_{b_n}(Y^{(n)})\), where \(Y^{(n)}\) is an independent copy of the stationary endpoint. The ternary coordinate lies in \(\mathbb Z_3\). For the real coordinate \(R\) one has \(\mathbb E R^\eta<\infty\) at each \(0<\eta<1\), by subadditivity and \(\mathbb E(3^b/2)^\eta<1\). Use the compact solenoid \(\mathcal S=G/\Delta\mathbb Z[1/3]\) and projection \(\pi\).

**Written theorem.** Both \(Y\) and \(\pi(Y)\) determine the entire iid symbol sequence almost surely. On one conull Borel set they also determine each other. The laws \(3^j_*\pi\nu\), \(j\in\mathbb Z\), are mutually singular, writing \(3^j_*\) for dilation pushforward. Observing \(2^n\pi(Y)\) is exactly equivalent, up to null sets, to observing the number of ones in the first \(n\) bits and the entire suffix after those bits. Its decreasing sigma fields have trivial intersection. Correspondingly the total variation distance between \(2^n_*\pi\nu\) and its \(3^j\) dilation equals the distance between a \({\rm Bin}(n,1/2)\) law and its translate by \(j\).

More generally, for **every** \(g(x)=2^u3^v x+d\), \(u,v\in\mathbb Z,\ d\in\mathbb Z[1/6]\), the Lebesgue decomposition of \(g_*\nu\) relative to \(\nu\) is given by a finite, exactly decidable prefix table below.

The stationary law, its critical singular geometry, same-count seed rectangles and the binomial identity after dyadic dilation on \(\mathcal S\) are Weaver's results. The finite-seed entropy there is \(\frac12\log n+O(1)\). The argument below addresses the **infinite stationary seed**, for which the full conditional word entropy is zero. It uses the previously established existence of scalar counted-fusion cylinders to prove the rational-affine singularity tests. The separately proved [ordinary integral-fibre theorem](REAL_BOUNDARY_DETERMINES_THE_RAY.md) is needed at each fixed integer root, a zero-mass ternary event of the joint law. [Weaver 19/v2, §§3, 7, 9–11](https://rstation.ai/problems/collatz/papers/19/v2) · [Weaver 81/v1, deterministic finite cylinders](https://rstation.ai/problems/collatz/papers/81/v1).

## An entropy identity at the exact stationary endpoint

For an outer-to-inner word \(w\) of length \(n\), let \(k(w)\) count ones and \(C_w\) be the nonnegative integer in \(f_w(x)=2^{-n}(3^{k(w)}x+C_w)\). At fixed \(n,k\), \(w\mapsto C_w\bmod 2^n\) is injective. In chronological order (the reverse of \(w\)), its legal integer inputs form the class \(-3^{-k}C_w\bmod2^n\). Indeed making the final numerator divisible by \(2^n\) makes every earlier numerator divisible by its corresponding power of two because later branch slopes are odd. Each input has exactly one parity word.

Fix the endpoint \(Y=(r,z)\), the count \(k=k(w)\) and \(J=\lfloor R^{(n)}\rfloor\), the real integer part of the inner stationary endpoint. If two different words could give these data, their constants would obey \(3^k\mid C_w-C_{w'}\) because both ternary inner values are integral. The real inner values lie in the same unit interval and differ by \((C_{w'}-C_w)/3^k\). This forces equality of the constants and then the words. The argument is Weaver's same-count unit-seed disjointness, also valid for a translated real seed interval.

The entropy of \(J\) is finite, for example by comparison with an integer distribution proportional to \((1+j)^{-2}\) using the finite positive moment. The conditional entropy of the first \(n\) bits \(W_n\) consequently satisfies
\[
               H(W_n\mid Y)\le H(k(W_n))+H(J)=O(\log(n+2)).
\]
On the other hand, given a prefix, its invertible affine map identifies \(Y\) with the independent stationary suffix endpoint. The conditional-entropy chain rule therefore gives the exact identity
\[
                     H(W_n\mid Y)= n\,H(b_1\mid Y).
\]
It follows that \(b_1\) is a measurable function of \(Y\). Apply that function after each affine inversion to recover every symbol. In particular the measures \((f_w)_*\nu\) for the \(2^n\) distinct words of length \(n\) have disjoint Borel carriers up to null sets. They are the normalized restrictions of \(\nu\) to these prefix cells.

## Integral affine translations

For \(s\ge0,d\in\mathbb Z\), \(g(x)=3^s x+d\neq x\), there are distinct words \(v,w\) of a common finite length with
\[
                             f_v\circ g=f_w.                          \tag{1}
\]
For completeness, the scalar counted coupling of the ordinary family \(x,3^s x+d\) has a successful finite binary cylinder: both states and effective counts agree there on all integer lifts, with the second initial count \(s\). This follows from the scalar Haar upper tail tending to zero, or from Weaver 81's explicit finite steering word. Reverse the two chronological words on that cylinder to obtain our \(w,v\). The resulting affine identity on infinitely many integer lifts proves (1) on \(G\). Identical words would make \(g\) the identity. The disjoint prefix cells and invertibility of \(f_v\) give
\[
                           (3^sx+d)_*\nu\perp\nu.                      \tag{2}
\]
For \(s\ge0,d\in\mathbb Z[1/3]\setminus\mathbb Z\), the two supports already differ in the ternary coordinate modulo \(\mathbb Z_3\). For negative \(s\), apply these two cases to the inverse map. Thus (2) holds for all nonidentity grade powers with any \(d\in\mathbb Z[1/3]\).

A failure of injectivity of the lift under \(\pi\) can only come from diagonal translations by \(\mathbb Z[1/3]\); two integral ternary coordinates require an ordinary integer translation. By (2) the countably many nonzero translations have null overlap with \(\nu\). Intersect the full-measure Borel separating sets, also removing their countably many relevant translates, to obtain a conull set meeting each quotient fibre at most once. The inverse on its image is Borel. Similarly, nonzero common mass of \(3^s_*\pi\nu\) and \(\pi\nu\) would lift by disintegration to two absolutely continuous marginals related with positive probability by \(3^s\) and one fixed diagonal \(\mathbb Z[1/3]\) translation. This contradicts (2) for \(s\ne0\). Removing a further countable union yields a full \(\pi\nu\)-measure Borel set disjoint from every one of its nontrivial tripling translates.

Modulo the diagonal lattice, the exact prefix relation becomes
\[
                      2^n\pi(Y)=3^{k(W_n)}\pi(Y^{(n)}).
\]
The disjoint tripling cells decode the integer count; tripling is an automorphism on \(\mathcal S\), so the stationary tail endpoint and then its word are recovered. Conversely the count and word suffix give the displayed value. Every event in all the decreasing sigma fields is invariant modulo null sets under each finite permutation of the iid sequence, since beyond that permutation both the count and suffix are unchanged. The iid finite-permutation zero-one law gives triviality of the intersection. The binomial counts are independent of the tail and the dilation cells are disjoint, which proves the total variation identity. Weaver's established weak convergence of the dyadic distributions to solenoid Haar is compatible with this singular disjoint-cell decomposition at every finite date.

## Finite Lebesgue decomposition of every group rescaling

Choose nonnegative integers \(l,k\) with \(k=l+u\) and \(2^ld\in\mathbb Z[1/3]\). List all input words \(w\) of length \(k\) and all target words \(v'\) of length \(l\). Retain exactly the pairs satisfying the two equalities
\[
         v+k(w)=k(v'),\qquad 3^v C_w+2^l d=C_{v'}.                    \tag{3}
\]
The symbol \(v\) in the first equality is the fixed grade exponent of \(g\); \(v'\) denotes an entire word.

For each pair, \(f_{v'}^{-1}gf_w\) has slope \(3^{v+k(w)-k(v')}\) and translation in \(\mathbb Z[1/3]\). It is the identity exactly in (3); otherwise (2) applies. For every retained pair, the two normalized cylinder image laws are identical. Each word occurs in at most one retained pair by the distinctness of same-length word maps. If \(E\) is the union of the retained target cells, the absolutely continuous part of \(g_*\nu\) is exactly \(2^{l-k}\nu|_E\); the complement from the unmatched source cells is singular relative to the whole \(\nu\). In particular the maximum common submeasure has mass equal to the number of matching pairs times \(2^{-\max(k,l)}\). Every assertion is independent of the chosen permissible lengths. The finite equalities are rational arithmetic. This classification concerns the indicated countable affine group; no classification for arbitrary real slopes is used.

## Why exchangeability on the ordinary slice would need new information

For a genuine ordinary inverse ray, its \(n\)-th inner state in the ternary coordinate is an actual positive integer \(a_n\). Permute the first \(n\) bits preserving their count, keeping the tail fixed. The new ternary root is \(a+(C_{w'}-C_w)/2^n\). It is an ordinary integer exactly when \(w'=w\), by the injectivity modulo \(2^n\) above. In particular the set of integer-root codes is a measurable transversal for the finite-permutation relation in the following limited sense: its intersection with each orbit contains at most one distinct code. On an infinite word with infinitely many zeros and ones the orbit is infinite. Any finite measure invariant under all finite permutations and supported on the saturation of such integer-root codes must therefore give that saturation zero mass. For example, average the indicator of the integer-root set over permutations of the first \(n\) symbols. At a fixed path the average is at most \(1/\binom{n}{k(W_n)}\), tending to zero on this set of infinite orbits. Invariance and dominated convergence first give zero mass to the transversal, then to its countable saturation.

The deterministic forward continuation of a positive integer preserves integrality through its actual parity word. Permuting hypothetical earlier raw letters is a different operation and generally produces a dyadic rational target. Thus the stationary tail zero-one law alone does not impose a zero-one condition on actual integer component probabilities.

The [exact finite table audit](check_stationary_affine_cells.py) compared 3,150 rational affine maps at two consecutive cylinder precisions; 536 had a nontrivial partial intersection. The [counts](../../../reports/astra-unbounded-20261130/explorer_a/stationary-affine-cells.json) agree under optimized Python. These calculations check the algebra and refinement of (3). The stationary entropy and singularity conclusions are written proofs.
