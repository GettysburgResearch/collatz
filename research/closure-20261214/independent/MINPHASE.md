# One circle observation retains the entire minimum law

**Proposed written theorem with research inputs.** Sample a positive integer $x$ uniformly through $X$. Write $T(2u)=u,\ T(2u+1)=3u+2$. Run through time $\lceil6\log_2 X\rceil$, let $r$ be the **first time of the minimum** on this segment, and keep only
$$
           s=\alpha r-\log_3 x\bmod 1,\qquad \alpha=\log_3 2.             \tag{1}
$$
Discard the minimum itself and all other states. The resulting laws on the circle have a weak limit $P$. It decomposes as $\sum_{a\ge1}P_a$, where $P_a$ is the limit with minimum $a$ imposed, without dividing by the probability of the event. The constants $P_a(\mathbb T)$ give the natural distribution of the all-time minimum. We have the following separation, for **all** real phases $u$.

$$
    \boxed{\quad
      P_a\perp (\tau_u)_*P_b
        \quad\text{unless }a=b\text{ and }u=0\bmod1 ,
                 \qquad \tau_u(s)=s+u.
           \quad}                                                       \tag{2}
$$

In fact there are fixed Borel carriers $E_a$ of $P_a$ such that every translate on the right in the singular case assigns **zero** mass to $E_a$. Thus even an arbitrary distribution of shifts having no atom at zero sends all the mass off the observation sets. For independently shifted data with known nonzero probability of no shift, the masses are recovered exactly, as described below.

For the test at one there is an explicit carrier. Let
$$
 z_j=(4^j-1)/3,\qquad j\ge2,\qquad 3\nmid j .
$$
For such a z let $K_z$ be the **closed** set obtained by taking all finite arrivals $T^t w=z$ from positive integers, putting
$$
                L=3^{Q_t(w)}2^{-t}w,
$$
and taking the closure of these values in $\mathbb R$. Here $Q_t$ counts odd departures. Use
$$
          E_1=\bigcup_{\substack{j\ge2\\3\nmid j}}
                         \{2j\alpha-\log_3 L\bmod1:L\in K_{z_j}\}.        \tag{3}
$$
This countable union of compact null sets can be specified from the elementary predecessor trees at $5,85,341,\ldots$. Then
$$
      \boxed{\quad
            \Pr_{\rm density}\{x\text{ never reaches }1\}=P(E_1^c).
             \quad}                                                      \tag{4}
$$
In particular the support test $P(E_1)=1$ suffices for universal convergence. The limit mass on the displayed set is **not** evaluated here. The order of limits matters. Weak convergence alone does not pass probabilities of a null carrier to the limit.

## Inputs

The substance of the separation at **fixed nonperiodic odd roots** comes from the earlier residual results. We use the following research arguments with their indicated dependencies.

* [PR 230, DENSITY][D] and [EXACT][E] give the natural inverse-ray laws and the exact Hausdorff gauge. [NONRESONANCE][N] and [IRRATIONAL][I], including their calibrated decoder input, give rigidity of every positive dilation. We spell out precisely what we need in §1.
* [PR 237, TARGET §§1,3][T] gives a continuous-test limit for the correction at any fixed positive unit target and tight centered first-visit clocks on the square-root scale. [MOMENTS (4), §2][M] gives a bounded strict row and the record-cut method. These two notes use Tao's Proposition 7.3. Our tightness argument will apply the bounded row also to a **sparse family** of possible final off-cycle states.
* The positivity needed after (4) follows already from the earlier positive hitting densities.

[D]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/DENSITY.md
[E]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/EXACT.md
[N]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/NONRESONANCE.md
[I]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/IRRATIONAL.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TARGET.md
[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MOMENTS.md

## 1. Fixed roots and their residuals

For $z$ odd, positive, prime to three and nonperiodic, use the natural density $d(z)>0$ of the set $H_z$ of starts visiting z. Under the natural conditional distribution the limit of the residual L in (3) is the inverse-ray residual $L_z$. An odd ancestor w occurs on the inverse ray with probability $d(w)/d(z)$. Its occurrence is a cylinder event when the path from w to z is prescribed. If that path uses time t and grade q, on the cylinder the law is the image of the residual at w under multiplication by $3^q2^{-t}$. This is the same factor that relates the two residuals on finite paths. The statement for ordinary nonperiodic odd ancestors divisible by three has zero mass, since all their precursors are pure doublings.

By EXACT, the residual law has exactly the null sets of the restriction to $K_z$ of Hausdorff measure with gauge
$$
                 h(\delta)=\delta
                 \sqrt{\log(1/\delta)\log\log\log(1/\delta)}
$$
at small scales, with positive finite total measure there. The normalization of EXACT differs by a fixed affine change. Also $K_z\subset[c_* z,z]$ for an absolute $c_*>0$ by the reciprocal estimate for simple paths. Thus the map $L\mapsto-\log_3 L\bmod1$ preserves the gauge-null comparison on the image by a finite subdivision into bi-Lipschitz pieces.

For two such roots $z,w$ take an arbitrary coupling with marginals absolutely continuous relative to the inverse-ray laws. If $L_w=vL_z$ on this coupling for a **fixed** $v>0$, then almost surely the rays are literally aligned. This is the classification in NONRESONANCE and IRRATIONAL. In particular, either w is on the z-ray and the remainder of the ray from w coincides, or conversely. In the first case, writing $t,q$ on the segment from w to z,
$$
                         L_z=3^q2^{-t}L_w .                          \tag{5}
$$
The assertion permits arbitrary absolutely continuous marginals. Equivalently one can restrict the rays by any positive-probability events first. These facts will let us keep the **first** minimum, including on a cycle.

## 2. No mass lost at large minima or large final side branches

A strict segment of m steps has
$$
           D_m>D_i\quad(0\le i<m),\qquad D_i=\beta i-Q_i ,
$$
using the fixed $1/2<\beta<\log_3 2$ of MOMENTS. The row bound from that paper is
$$
        \sum_{x:\ T^m x=u,\ \text{strict}}3^{Q_m(x)}2^{-m}\ll 1       \tag{6}
$$
uniform in $m,u$. We include $m=0$. On a simple segment $x\to u$ the summand is comparable to $u/x$ by the simple-path product bound. On a strict simple segment from $x\le X$, we have $m\ll\log(2X)$ since $x\ge c_* u (2/3^\beta)^m$.

We record two applications, initially with logarithmic weights $1/(x\log X)$.

**Large minima.** If the minimum is above a sufficiently large B then $D_i\to-\infty$. In fact
$$
           B\le T^i x\le x (3+1/B)^{Q_i} 2^{-i},
$$
and choose B so $(3+1/B)^\beta<2$. Cut at the first maximum m of D. Up to that point there is no repetition because every lap above B has strictly negative increment of D. The cut state $u>B$ satisfies $Q_i(u)\ge\beta i$ for all i. In each octave $[U,2U)$ such u number $O(U^{1-\eta})$ for some $\eta>0$. Indeed the first $\lfloor\log_2 U\rfloor$ parity bits are uniform up to bounded multiplicity before the test, so a binomial tail applies. Summing (6) over m and u shows that the upper logarithmic density of minima above B is $O(B^{-\eta})$.

**Large last states before a fixed cycle.** Use the next-odd map $S$ on odd states. Let $\mathcal Z$ be the odd points z outside a specified cycle with $S(z)$ on it. These z have the form $(2^g c-1)/3$ with $c$ among finitely many odd cycle members and $g\ge1$. Any path to this cycle, except pure doublings of odd cycle points, visits exactly one such z. Consider those paths with $z>B'$ and stop at z. For every fixed B the prefix through z lies entirely above B once $B'$ is large enough. Indeed there are only finitely many possible final states z on the futures of the finite set $[1,B]$.

Cut this simple prefix at its first maximum of D, calling the cut state u. The suffix from u to z has $Q_i(u)\ge\beta i$ up to its length. Such possible u in $[U,2U)$ again number $O(U^{1-\eta'})$ for some $\eta'>0$ depending at most on the fixed data. For a suffix length at least $\lfloor(\log_2 U)/2\rfloor$ apply the same binomial tail to this shorter test. Otherwise $z\ll U^2$ because each step increases the integer by at most a factor two. There are $O(1+\log U)$ choices of z, and all inverse words of the allowed lengths give $O(\sqrt U)$ choices per z. Summing (6) proves an upper logarithmic density $O(B^{-\eta'})$ for large enough $B'$. It tends to zero as the cutoff $B'$ tends to infinity.

Both tail statements hold for **natural** density. For each fixed cutoff the relevant events have natural densities. A finite union of hitting events does, since the intersection of any finite list is either empty or the hitting set of a member of the list, according to which member is visited first on a common path. If more than one can be first, the resulting hitting sets coincide. The first tail is the complement of such a union. The second is the hitting set of one cycle point minus finitely many disjoint hitting sets and a zero-density exception. Use TARGET for unit targets and the pure-doubling observation for multiples of three. Existence of natural density implies equality with logarithmic density by partial summation.

In particular the all-time minimum is attained by the horizon in (1) with probability tending to one. First bound it by a fixed cutoff with arbitrarily small tail cost. At each fixed unit target through that cutoff, conditional first-visit time divided by $\log_2 X$ tends to $1/(1-\tfrac12\log_2 3)<6$ by TARGET (4).

## 3. A disjoint decomposition into rays

An all-time minimum a is odd, and either is nonperiodic or is the smallest point on a cycle. Multiples of three contribute zero limiting mass at any fixed a. Use these two types of packet.

* For nonperiodic a take $z=a$, provided the future never goes lower. Take the inverse rays at z which omit all odd ancestors below a. Set $l=0$.
* For a cycle minimum a, take each odd unit $z\in\mathcal Z$ from §2 in that component with $z>a$. Again omit all odd ancestors below a. Let l be the first time from z to a.

In both cases give the packet the image of $d(z)$ times the restricted inverse-ray probability under
$$
                     L_z\longmapsto\alpha l-\log_3 L_z\bmod1 .       \tag{7}
$$
The odd unit condition is understood throughout, with zero-density exceptions dropped. For the second type, the intervening even points from z down to the next odd are all above that next odd, hence above or equal to a.

For a fixed packet, (7) is exactly the weak limit of the corresponding observation in (1) at the all-time minimum. Indeed the phase on each path visiting z differs from $-\log_3 L$ by $\alpha l$ modulo one. The omission of the finitely many smaller odd ancestors is imposed by inclusion-exclusion. Each nonempty intersection is one earlier hitting cylinder with residual scaled by the corresponding factor in (5), so the ordinary restriction and the inverse-ray restriction give the same limiting measure. Summing packets uses precisely the two tightness statements of §2. This proves the asserted weak limits $P_a,P$ with their masses, including $\sum_a P_a(\mathbb T)=1$.

## 4. Separation, carriers and diffuse shifts

If two packets with the shift u in (2) share a nonzero submeasure, couple their rays over that submeasure using conditional laws at the shared phase. Marginals of the coupling are absolutely continuous relative to the original rays. Equality of the phases up to u in (7) forces a fixed positive dilation of residuals after restricting to one of countably many integer lifts of the phase equation. By §1 the rays are aligned. Append the deterministic futures at the roots. The resulting common path has the same minimum a on both representations, and the **first** occurrence is the same point in the path. The roots are nonperiodic and the inverse path has no earlier occurrence of this minimum in the cycle case. In the nonperiodic case the minimum itself is the root. Formula (5) now makes the two phases identical modulo one. This forces $u=0$ and proves (2) by countability of packets.

Each $P_a$ is absolutely continuous in the null-set sense with respect to Hausdorff h-measure and is carried by a countable union of finite-h-measure compact sets by §1. On this union take the set $E_a$ where its Radon–Nikodym derivative is strictly positive. An $h$-null subset has zero mass for every translated packet. Therefore (2) gives
$$
                    ((\tau_u)_*P_b)(E_a)=0
                    \qquad\text{unless } b=a,\ u=0.                 \tag{8}
$$
Indeed a $P_a$-null subset of $E_a$ is h-null, and the singular measure on the left is concentrated on a $P_a$-null set.

For $a=1$ no ancestors are omitted. The last off-cycle odd z goes in one odd step to 1, so $z=(4^j-1)/3$ with $j\ge2$. The condition $3\nmid j$ excludes exactly the nonunits, since $4^j\equiv1+3j\bmod9$. Here $l=2j$, so the entire set (3) qualifies as $E_1$ by EXACT. Equation (8) proves (4). If there is any failure y, some future odd point prime to three in its component is also a failure. Its hitting density is strictly positive. Thus a zero right side in (4) implies universal convergence.

Finally take **any** finite measure $\lambda$ of phase shifts, and use ordinary convolution on the circle. Integrating (8) gives the exact identity
$$
                   (\lambda*P)(E_a+u)=\lambda(\{u\})\,P_a(\mathbb T).
$$
It also holds for signed shifts of finite total variation. For example, independently add an error drawn from a mixture of an atom at zero of weight $r>0$ and an arbitrary atomless law. The observed limiting mass on (3) is exactly $r$ times the ordinary success density. The fixed carriers are essential here because pairwise singularity alone would not control an uncountable mixture.
