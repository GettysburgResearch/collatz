# A three-orbit upper bound for rare marks on sparse progressions

Let $T(n)=n/2$ on evens and $(3n+1)/2$ on odds. A binary mark $f$ can be any function on positive integers invariant along edges above a fixed $R$. Write
\[
 d^+(f)=\limsup_{Z\to\infty} Z^{-1}\sum_{Z\le n<2Z} f(n).
\]
In particular $f(n)=1_{\min_{j\ge0}T^j(n)>B}$ is allowed with $R=B$. There are absolute constants $C,\epsilon_0>0$ such that for $0<\epsilon<\epsilon_0$,
\[
 \limsup_{U\to\infty}\ \sup_{q\le U^\epsilon\ \mathrm{odd},\ 0\le r<q}
 \frac1U\sum_{U\le u<2U} f(qu+r)
 \ \le\ 2d^+(f)+C\bigl(\epsilon\log(1/\epsilon)\bigr)^{3/2}.                 \tag{1}
\]
The order of limits matters. The error improves on the square-root modulus loss for a sufficiently rare mark. The coefficient of the unrestricted density is two. Finite changes of either cofactor interval endpoint by $O(1)$ leave the result valid. The proof uses a prior repository path-valued convergence theorem at a finite number of arms. No effective rate in $U$ is asserted.

**Primary inputs and priority.** Paper 13 already proves uniform individual-residue normalization, with error $O(\sqrt{\log(2q)/\log U})$ for odd moduli in this range. Its Corollary 2 also gives qualitative convergence for every integer modulus $U^{o(1)}$. Its proof for even moduli already maps each prescribed parity word onto its actual ternary progression. We use these statements as precedents. The improvement in (1) comes from two unrestricted comparison sources and the first collision among three ordered Brownian paths. [Conditional clocks and source couplings, Proposition 1 and Corollary 2](https://rstation.ai/problems/collatz/papers/13)

The path-valued input is the theorem of [Coalescing grade paths, commit 36c64bd](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md). On one Haar $z\in\mathbb Z_2$, start finitely many $3^{e_i}z+c_i$, with $e_i/\sqrt L\to u_i$ and $\max_i\log(2+|c_i|)=o(L)$. In units $2(e_i+g_i(j)-j/2)/\sqrt L$ at $j/L$, their physical grades converge jointly to standard coalescing Brownian motions from $2u_i$. Its proof includes **joint first slope resonance times**, the $o_{\Pr}(L)$ delay to actual equal-state and equal-slope fusion on each resonant pair, and the joint identification of the Brownian collision times. This is stronger than convergence of the paths alone. The cited proof controls physical contacts on the common unread bit source. The result below is a written deduction from that input, not a new proof of its stopping estimates or a Lean verification.

## The three starting integers

Take integer $U$, $L=\lfloor(\log_2 U)/4\rfloor$, $b=\lceil C_0\epsilon L\rceil$, $D=C_1\sqrt{\log(1/\epsilon)}$ and $k=\lceil D\sqrt b\rceil$. The absolute constants will be chosen below. Shrink $\epsilon_0$ so $b<L$ eventually. Split $u=3^kv+l$, $0\le l<3^k$. Conditional on each occupied residue, $v$ is uniform in an interval of length $M=U/3^k+O(1)$, with left endpoint $U/3^k+O(1)$. Take $J_-$ and $J_+$ uniformly on the integer ranges $[0,q)$ and $[0,q3^{2k})$, independently of $v$ and each other. Use the true starting points
\[
 X_-=qv+J_-,\qquad X_0=q3^kv+ql+r,\qquad X_+=q3^{2k}v+J_+.                 \tag{2}
\]
The middle has the required original law. Conditional on $l$, each outside point is uniform on a full consecutive interval with endpoint ratio tending to two. Its left endpoint tends to infinity, uniformly in the parameters, and its interval differs from the corresponding octave by relative length $O(1/M)$. Thus each outside mark has expectation at most $d^+(f)+o_f(1)$, uniformly. We only require this *before* conditioning on the binary history. Both facts continue to hold for a fixed $f$ with arbitrarily high invariance boundary $R$.

## Conditioning and the physical intercepts

Fix $l,J_-,J_+$. Temporarily use Haar $v$. Write the three arms as $q3^{e_i}v+c_i$ with $e_i=0,k,2k$ and $0\le c_i<q3^{2k}$. Each arm has fair independent individual parity bits since its coefficient is odd and the shortcut parity coding permutes binary cylinders. Let $g_i$ be its number of odds through $b$ dates. Uniformly in all the fixed offsets,
\[
 \Pr\bigl(\max_i |g_i-b/2|>k/4\bigr)\le 6\exp(-k^2/(8b)).                 \tag{3}
\]
Take $C_1$ large enough to make this $O(\epsilon^3)$. On the complementary event the total grades $K_i=e_i+g_i$ are in strict order, with successive gaps between $k/2$ and $3k/2$.

On each binary prefix through $b$, the physical affine identity reads
\[
 T^b(X_i)=q3^{K_i}v/2^b+E_i,\qquad E_i=2^{-b}3^{g_i}c_i+D_i.
\]
Here $D_i$ is the intercept accumulated from the parity digits alone. Its distribution has a bounded fixed fractional moment, uniformly in $b$. Indeed, at step $j$ the multiplier is $A_j=3^{\xi_j}/2$ and the additive term is $\xi_j/2$, where the individual $\xi_j$ are iid fair. For some $0<h<1$, $\rho=\mathbb E A_j^h<1$, since $\mathbb E\log A_j=\tfrac12\log3-\log2<0$. Expanding the affine recursion from zero, using subadditivity of the $h$ power, and independence of subsequent multipliers gives $\mathbb E D_i^h\le 2^{-h}/(1-\rho)$. Also $\mathbb E(2^{-b}3^{g_i}c_i)^h\le(q3^{2k})^h\rho^b$. Since $\log q\le\epsilon\log U$, $b\ge C_0\epsilon L$ and $k=o(b)$ for fixed $\epsilon$ as $U\to\infty$, choose $C_0$ large enough so that this last bound tends to zero. Therefore $\max_i E_i\le L^2$ off a set of probability $o(1)$, uniformly for fixed $\epsilon$. Replacing the power 2 by any fixed positive power also suffices.

On each retained **individual** prefix $v=v_0+2^b w$, the low state $V=T^b(X_-)$ is $q3^{K_-}w$ plus an integer. This coefficient is odd, so $V$ is exactly Haar on the fresh bits under the prefix-conditioned Haar law. The other two physical states equal
\[
 3^{K_i-K_-}V+d_i,\qquad d_i=E_i-3^{K_i-K_-}E_-\in\mathbb Z.
\]
The displayed $d_i$ is integral by evaluating at any ordinary integer lift. Its log magnitude is $O(k+\log L)=o(L)$, uniformly on these prefixes, since $K_+-K_-\le3k$. Rebasing removes the large common term that would remain if one used the individual intercepts in the unread cofactor $w$ directly. A condition on the first $b$ dates leaves all later Haar bits unconditioned.

For ordinary $v$ in any of the above intervals, the total variation error for *all* binary tests through $b+L$ dates is $O(2^{b+L}/M)=o(1)$, since $b<L$, $L\le(\log_2 U)/4$ and $3^k=U^{o(1)}$. We use a counted equal-state and formal-grade fusion certificate. On its complete cylinder the two physical states coincide for every ordinary lift by the affine identity. Possible accidental numerical meetings only increase the chance of a common future. Consequently the Haar argument transfers once for the entire event. It does not condition an ordinary input on an exceptionally rare sequence of later bits.

## Probability that the middle misses both arms

After the burn, the two scaled gaps in the Brownian input are at most $3k/\sqrt L$. For fixed $\epsilon$ this is at most $w=C_2D\sqrt\epsilon$ for large $U$. The path-and-stopping theorem gives the following uniform limsup over the retained prefixes, applied from the fresh low state. The chance that the middle has achieved neither certified fusion by the next $L$ dates is bounded by the supremum of the three-particle Brownian noncollision probability through time one, with ordered initial gaps at most $w$. To justify uniformity, any putative violating sequence has a subsequence on which both scaled gaps converge in the compact stated range. The uniform $o(L)$ intercept logarithm verifies the theorem on this subsequence. Brownian first collision has no atom at time one. In the limiting ordered system the first collision involves the middle: the outside particles cannot meet each other first while avoiding it. This argument uses joint collision times; it does not infer a successful contact from visually intersecting discrete interpolations.

For independent standard Brownian particles before their first collision, increasing either initial gap only enlarges the strict-order event under common driving increments. Thus the largest survival probability is at most that from $(-w,0,w)$. By scaling this is the survival probability from $(-1,0,1)$ through time $w^{-2}$. The three-particle determinant or Grabiner's Theorem 1 bounds it by $Cw^3$ for $w\le1$. For the latter formulation the fixed-start time exponent is $3(3-1)/4=3/2$. [David Grabiner, *Brownian motion in a Weyl chamber*, Theorem 1](https://arxiv.org/abs/math/9708207)

Combining this bound, (3), and the negligible intercept and finite-window exceptions bounds the chance of missing both arms by $C(\epsilon\log(1/\epsilon))^{3/2}+o_\epsilon(1)$. Every starting point in (2) is at least $U^{1-o(1)}$, and each shortcut step loses at most a factor of two. All three true paths through $b+L$ therefore stay above any fixed $R$, for sufficiently large $U$, uniformly over the construction. On certified fusion the middle mark agrees with the corresponding outer mark. Its indicator is bounded by the sum of the two outer indicators and the failure event. Averaging over all initial choices proves (1).

## Rare tests determined by nested initial parity information

Let $n$ be uniform on the integer octave $[Y,2Y)$. Let $H_Y$ be an arbitrary ordinary event. Suppose that, for every sufficiently small fixed $\eta>0$, $H_Y$ is contained in a union $W_s$ of binary source classes modulo $2^s$, where $s=\lfloor\eta\log_2 Y\rfloor$, and the binary Haar mass of $W_s$ is at most $K/\sqrt{s}$ with $K$ independent of $Y,\eta$. Then for every fixed binary mark as above,
\[
 \limsup_{Y\to\infty}\sqrt{\log Y}\,\Pr(H_Y,\ f(n)=1)
 \ \ll K\left[\frac{d^+(f)}{\sqrt\eta}+\eta(\log(1/\eta))^{3/2}\right].       \tag{4}
\]
Hence the limsup is $O(Kd^{2/3}\sqrt{\log(e/d)})$ for $d=d^+(f)$ small and is zero for $d=0$. Constants are absolute. For $d>0$ take $\eta$ a constant multiple of $d^{2/3}/\log(e/d)$ when this is sufficiently small. When $d=0$ let $\eta$ tend to zero after the large-source limit. In the case of an assumption only for $\eta$ below a fixed smaller cutoff, the optimized statement applies for all sufficiently small $d$.

For each retained binary class put $n=2^s u+j$, $0\le j<2^s$. Conditional on that class $u$ is uniform in the octave beginning at $U=Y/2^s$, up to $O(1)$ shifts of its endpoints. The physical image is $T^s(n)=3^g u+T^s(j)$ with $0\le g\le s$. Its offset is $<2\cdot3^g$: the normalized carry $C/3^g=\sum_{i=1}^g2^{t_i}/3^i$ obeys $t_i\le s-g+i-1$ and thus $C/3^g\le2^{s-g}$. At $g=0$ the unique prefix has $j=0$. Absorb the resulting at-most-unit quotient shift into the cofactor interval. The odd modulus $q=3^g$ satisfies $q\le U^{c\eta}$ for an absolute $c$ when $\eta$ is small. All first $s$ paths are above $R$ because $Y/2^s\to\infty$. Applying (1) uniformly to every selected class bounds its mark probability by $2d+C(\eta\log(1/\eta))^{3/2}+o_{f,\eta}(1)$. The total ordinary mass of $W_s$ is at most $(1+O(2^s/Y))K/\sqrt{s}$ by full-period counting. Multiplication gives (4). Finite suffix paths after the tested clock may be completely arbitrary.

For a fixed ordinary pair $(n,3n+j)$, $j\in\{0,1,2\}$, the event of no physical equal-state fusion by a clock at least $c_0\log Y$ satisfies this hypothesis: failure through the long clock implies no counted fusion at $s$, which is a union of binary classes of Haar mass $O(s^{-1/2})$ for the fixed affine pair. This is the fixed-pair square-root tail, not an assertion of independent futures for its two members. The identical conclusion holds for a fixed pair of translated starts or any other event satisfying the stated necessary-prefix bound. [Leen, *Exact rates in Collatz synchronization*](https://doi.org/10.5281/zenodo.23268751) · [Affine counted-tail formulation, equation (23)](https://rstation.ai/problems/collatz/papers/21/v2)

For $f_B=1_{\min T^i n>B}$ the unrestricted density tends to zero by an external ordinary minimum bound. Therefore
\[
 \lim_{B\to\infty}\limsup_{Y\to\infty}\sqrt{\log Y}\,
 \Pr(H_Y,\min_{j\ge0}T^j(n)>B)=0.                                        \tag{5}
\]
If the event mass also has a lower bound of order $1/\sqrt{\log Y}$, its actual conditioned minimum laws are tight. No such lower bound is required for the upper estimate. Fixed-barrier quantities retain the order of limits shown. A bound for an adaptive number of tested interfaces requires controlling their number or their selection probabilities separately.

The externally reported Nashida power gives $d^+(f_B)\ll B^{-c'}$ for the ordinary Collatz map, equivalently for its shortcut minimum. This supplies (5) and an upper bound $O(B^{-2c'/3}\sqrt{\log(2B)})$ on its inner limsup. The ordinary unweighted power was previously used in the repository. These applications do not require rebuilding the external proof or its precise exponent. [Nashida, fixed barrier source, commit 976fffb](https://github.com/harappa/collatz-fixed-barrier-power-saving/tree/976fffb160744c56f1f26912f7bd23d195fe02d2) · [Earlier project treatment of minimum power estimates, commit 5ac2b4a](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/mass/PREDECESSOR_MINIMUM_POWER.md)
