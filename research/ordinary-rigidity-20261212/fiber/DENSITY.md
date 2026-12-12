# Unbounded upper density at the critical logarithmic gauge

**Proposed written theorem with named inputs.** Let \(T(2v)=v,\ T(2v+1)=3v+2\) on positive integers. Take any fixed nonperiodic odd a prime to three. For positive starts x ever visiting a, write s for the first such time, n for the number of odd departures to that time and
\[
 b_x=3^n 2^{-s}/a,\qquad R_x=1-b_x x.
\]
Let \(\mu_a\) be the limiting distribution of \(R_x\) on those starts. Equivalently it is the law of the limiting normalized correction on an ordinary inverse ray with the natural precursor probabilities. Use the gauge
\(g(r)=r\sqrt{\log(1/r)}\) at small radii. Then
\[
 \boxed{\qquad
  \limsup_{r\downarrow0}\frac{\mu_a(B(z,r))}{g(r)}=\infty
             \quad\text{for }\mu_a\text{-almost every }z .\qquad}   \tag{1}
\]
In particular \(\mu_a\) is carried by a set of **zero** Hausdorff g-measure. [The companion argument](COVER.md) obtains zero measure of the entire closed set of possible corrections, including the exceptional points. These results are compatible with the sharp order of the lengths of uniform neighborhoods. The fine covers use different scales at different points.

[PR222, dimension of the fibre](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md) gives absolute continuity for the larger gauge \(g(r)(\log\log(1/r))^3\), and [Weaver, Paper 175](https://rstation.ai/problems/collatz/papers/175) gives null carriers below the square-root power. [PR229, SHARP](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md) gives finite measure at the exact power by the uniform cover. The argument for (1) goes in a different direction. For each fixed A, a positive fraction of the integers at a large scale have **all** of a family of order \(A\sqrt{\log x}\) different grade levels coming to the same state with offsetting odd counts. This fraction can be extremely small. Conditional on any fixed ancestor, the chance of seeing such a configuration arbitrarily far along the inverse ray has a positive lower bound independent of that ancestor. A tail argument then allows A to be arbitrarily large.

## 1. The inverse law, including a uniform lower bound near zero

Write \(\mathcal P(v)\) for all starts hitting v, \(d(v)\) for their natural density. We use existence of these densities, positivity for v prime to three, and the natural inverse law on the odd tree over each nonperiodic odd unit v, as in [Weaver, Paper 12, §10.1](https://rstation.ai/problems/collatz/papers/12) and [PR222, inverse shells](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/ORDINARY_INVERSE_SHELLS.md). Write this probability as \(Q_v\). The inverse states \(X_0=v,X_1,\ldots\) are positive odd integers satisfying
\[
    3X_i+1=2^{e_i}X_{i-1},\quad e_i\ge1 .
\]
A specified initial segment ending at w has probability \(d(w)/d(v)\), and the conditional continuation has law \(Q_w\). Almost surely each w is a unit, since a multiple of three has only dyadic multiples as predecessors. For nonperiodic v, a positive integer with a path to v cannot be periodic. There is just one such path to its first hit.

Let \(A_i=3^i2^{-e_1-\cdots-e_i}\). The **unnormalized** correction
\[
       Z_i=v-A_i X_i=\tfrac13\sum_{j=1}^i A_j
\]
increases to a finite \(Z_\infty\le v\). The law of \(Z_\infty/v\) under \(Q_v\) is \(\mu_v\). To verify the limiting-population description, at any fixed depth the cylinder frequencies converge by the density ratios. A countable probability distribution is approximated from below by finite parts, so these finite-depth comparisons hold in total variation. Truncation at large depth costs uniformly little in the correction. Indeed [the simple-path reciprocal bound](../altitude/SIMPLE.md) gives
\[
           \sum_{x>H\text{ on one simple path}}1/x\ll H^{-\sigma}     \tag{2}
\]
for some absolute \(\sigma>0\), by summing octaves. For fixed H the states at most H with a path to v have a finite maximum odd depth. All more remote states exceed H and \(A_i/v\le 1/X_i\). Thus the correction tails are uniformly small by (2). Initial halvings do not change the correction. In particular the same weak limit holds on any sequence of intervals \([B,cB)\), \(B\to\infty\), c in a compact subinterval of \((1,\infty)\), by subtraction and the fixed-depth argument. The product formula also gives
\[
                  c_*/x\le b_x\le1/x                               \tag{3}
\]
for an absolute \(c_*>0\), by summing reciprocals on the full simple path.

The following absolute bound, in *unnormalized* units, is essential. Fix \(\eta=1/32\). For every nonperiodic odd unit v,
\[
                  d(v)Q_v(Z_\infty\le\eta)\ \ge c/v                 \tag{4}
\]
for a single absolute \(c>0\). Indeed take B tending to infinity and \(\gg\sqrt{\log B}\) integers n within \(\sqrt{\log B}\) of \(\log B/\log(4/3)\). For each choose s with \(Y=2^s/3^n\in[B,2B)\). These are central clocks with a fixed constant. By the unrestricted capped arrival bound [FLOOR, first input](../arrival/FLOOR.md#1-the-problem-with-applying-a-qualitative-comparison-directly), each has \(\gg B/\sqrt{\log B}\) odd starts between \(Y(v-\eta)\) and \(Yv\), with those first-hit clocks. They are disjoint because the first hit fixes n. The choices give \(\gg B\) starts below \(2Bv\) whose unnormalized correction is less than \(\eta\). Apply the upper bound for a closed set in weak convergence to get (4).

One consequence is useful when many possible states are to be counted on one ray. For any odd ancestor x of v, the event of passing x and having **subsequent inverse tail correction at x** at most \(\eta\) has \(Q_v\)-probability at least \(c/(xd(v))\), by the cylinder formula and (4) for x. If two such x are in \([X,2X)\), their events are disjoint. In fact any strictly later odd state w on the ray from x has \(A_jw\ge x-\eta\) and \(A_j/3\le\eta\), so \(w\ge(x-\eta)/(3\eta)>2X\).

## 2. Prescribing low bits of an ancestor

We record the short binary conditioning argument also needed in [the cover proof](COVER.md). For \(X=2^j\), choose a sufficiently small absolute \(\lambda>0\) and put \(m=\lfloor\lambda j\rfloor\). For each fixed nonperiodic odd unit v, on any one binary class modulo \(2^m\) in \([X,2X)\), **uniformly in that class**, we have
\[
 \begin{split}
  \Pr(x\in\mathcal P(v))&=d(v)+o(1),\\
  \limsup\ \Pr(x\in\mathcal P(v),\,R_x\in F)&\le d(v)\mu_v(F)
                         \qquad(F\text{ fixed closed}).            \tag{5}
 \end{split}
\]
One may additionally prescribe x modulo three, or use \([cX,CX)\) for fixed \(0<c<C<\infty\). Probabilities are for the uniform integers with the prescribed residues. Here \(R_x\) refers to the fixed target v.

Indeed the binary class has one length-m parity word, say with q odd bits. Its image through m is a complete progression of spacing \(3^q\), or \(3^{q+1}\) with the extra residue. It is in the interval obtained by the affine image of the given interval, with rounding at the ends. Write U for that new length. Then \(U\asymp 3^q2^{-m}X\), and both endpoints are comparable with U because the additive correction is at most \((3/2)^m\). Apply [PR225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) at time \(\lfloor(\log_2 U)/4\rfloor\). Choose \(\lambda\) small enough for \(3^{m+1}\le U^{c_2}\) with that result's constant for precision two. The state and grade at that date have law within \(o(1)\) of those for unrestricted integers on the image interval. All states through these two runs tend uniformly to infinity, since each step retains at least half its input. Thus hitting v is read on the final state alone. For \(R_x\) the error of removing both runs is uniformly \(o(1)\), by the product formula and the same lower bounds on the states. On the unrestricted image population we can restore its short run at identical accuracy. Section 1 and closed enlargements of F prove (5). In particular the errors there are uniform also for shifts of the interval endpoints by \(o(X)\), or we can majorize by a fixed larger interval at a bounded cost for an upper bound.

## 3. Configurations that recur with a uniform positive chance

Fix \(A\ge1\). Call x at scale \(X=2^j\) successful if all arms
\[
        w=3^u x+c,\qquad 0\le u\le D=\lfloor A\sqrt j\rfloor,
                              \quad 0\le c\le3^u                     \tag{6}
\]
have agreed in state and in *effective grade* by m. For each arm this means \(T^m w=T^m x,\ u+Q_m(w)=Q_m(x)\). Success is a property of \(x\bmod 2^m\), by the affine lift in [Cells.lean](../arrival/Cells.lean). [PR225, positive supply (3)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md) gives a fixed positive lower bound \(p_A\) for its probability under Haar binary x, for this fixed m to j ratio. That result uses the earlier coalescing Brownian limit. We invoke the simultaneous agreement estimate only. To require x odd, first give the family twice the offset range in (6), still within the cited result on enlarging its constant. Success of this larger family based at b implies success at \(x=b\) when b is odd, and at \(x=b+1\) otherwise. This map has at most two preimages modulo \(2^m\).

By (5), for every fixed nonperiodic odd unit v and all sufficiently large j, there are therefore
\[
                  \gg p_A\, d(v) X
\]
successful odd unit x in \([X,2X)\) visiting v. The implicit constant is absolute, the onset may depend on v and A. For these x combine the disjoint small-tail events of Section 1. We obtain
\[
 Q_v(\text{a successful }X_i\in[2^j,2^{j+1})\text{ occurs with }
                         Z_\infty^{(i)}\le\eta)\ge c' p_A ,          \tag{7}
\]
where \(Z_\infty^{(i)}\) is the unnormalized tail at \(X_i\), with **no dependence on v** in \(c'p_A>0\).

Let \(E_A\) be the event in (7) for infinitely many j. The limsup inequality gives \(Q_v(E_A)\ge c'p_A\) at every such v. Removing a finite prefix of the inverse ray does not change \(E_A\), which refers only to integers on the ray and to their subsequent tails. Conditional on any positive-probability prefix over a, the remaining root v is again a nonperiodic odd unit. Thus the conditional probability of \(E_A\) is bounded below by \(c'p_A\) at every depth, almost surely. Martingale convergence gives \(Q_a(E_A)=1\).

## 4. Measuring the mass near such a correction

Take any successful x in (7) for root a on a ray under \(Q_a\), at a sufficiently large scale j. Write z for the limiting normalized correction of this ray. We have \(0\le z-R_x\le b_x\eta\). Each arm w of (6) lies in \(\mathcal P(a)\) and has the **same first-hit time** as x. All arms exceed a through m, so this follows from agreement. For its odd count \(n_w=n_x-u\),
\[
             b_w=3^{-u}b_x,\qquad R_w=R_x-3^{-u}c b_x .
\]
The odd unit arms are pairwise incomparable as vertices of the inverse tree. If one visited another in positive time, their first-hit times would differ. Distinct u give disjoint intervals of arms for \(x\ge2\). Thus their cylinders are disjoint. From each odd unit arm w the continuation with unnormalized correction at most \(\eta\) contributes at least \(c_1/(w d(a))\) in probability by (4), all projecting into \(B(z,2b_x)\). For each \(1\le u\le D\) there are \(\gg3^u\) such odd units among the \(3^u+1\) consecutive candidates, with \(w\le3^u(x+1)\). Consequently
\[
            \mu_a(B(z,2b_x))\gg \frac{A\sqrt j}{x d(a)} .
\]
The constant here is independent of A. By (3), \(g(2b_x)\asymp\sqrt j/x\). Intersect the probability-one events for all positive integer A to prove (1).

Finally the **set of infinite upper g-density** of a finite Borel measure has zero Hausdorff g-measure, even when its probability is one. Indeed, at every fine scale select disjoint balls of ratio above M whose fivefold dilates cover that set. By doubling of g, their total dilated cost is \(O(1/M)\). Let the mesh tend to zero and then \(M\to\infty\). This proves the null-carrier assertion. By equivalence of the inverse laws cited in Section 1 the same carrier works for the canonical law, with the usual countable mixture after exiting a cycle at a periodic unit.

The proof uses genuine precursor frequencies and limiting measures, without asserting that the forward trajectory of any given positive source visits a specified small target.

## Formal checks for the synchronized family

[Rectangle.lean](Rectangle.lean) imports the ordinary shortcut functions used in the first-arrival proof. For natural-number inputs Lean checks preservation of the first-hit time under the stated agreement and scale conditions, and incomparability at equal first-hit time for a nonperiodic target. It verifies a distinct subfamily of odd units \(3^{i+2}x+6j+2\) for odd x and \(0\le j<3^i\), the bound on the shift of the centers, and total reciprocal weight at least \(D/(9(x+1))\) on the first D such levels. The estimates on the inverse law, recurrence of the family and the Hausdorff argument are written.
