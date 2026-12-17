# The ordinary partition and the colors on its classes

**Proposed theorem with research inputs.** We transfer the limit of [Mergers](MERGERS.md) to positive integer trajectories. We obtain both the partition by first visits below a growing cutoff and the joint law of permanent labels. The same partitions appear in the two results. This permits several successive losses and recoveries of dependence, with nontrivial probabilities even when all physical multipliers are one. In particular, for prescribed pure powers of three we obtain mutual independence at comparable launch and shift sizes, in mean over the exponents. The proof does not settle which permanent colors exist.

We use [Mergers](MERGERS.md), [Full shift (3)–(4)][f], [Arcsine (1), §§1–2][a], [Additive (4) and §2][u], and their stated inputs. For natural means we use [Weyl][w] and, for a countable list of colors, [Record cones][rc]. See [Lean Assurance Lab 355, C1356–C1357][lab] on the earlier coalescing-flow limit and two-point color calculation for nearby multiplicative scales, and [Contact][c] on the role of contact time when translating ordinary launches. The new arithmetic application uses one common exponent average for the entire list of starts. The final smoothing argument below handles a whole partition with that same average.

## 1. Statement

Keep [Mergers §1](MERGERS.md#1-statement) throughout, including $d=2-\log_2 3$, $w=d/2$, $N=R/w$ and the averaging convention. Let $B\ge1$, $X=B2^R$, and take a uniform **integer** x in $[c_1 X,c_2 X)$, $0<c_1<c_2$ fixed. Consider the launches
$$
            n_i=\lfloor a_i(x+D_i)\rfloor,\qquad
    D_i=2^H3^J\sum_\ell c_{i\ell}2^{h_\ell}3^{k_\ell}.
$$
Assume each $a_i(x+D_i)$ stays between fixed positive multiples of X on the whole source interval. One may perturb each unrounded launch by any **fixed for that sample** real displacement $e_i$ satisfying $\log_2(2+|e_i|)=o(R)$, possibly depending on the parameters but independent of x. In particular, rounding a shift is harmless.

Let $\mathcal P$ be the partition of the arms by equality of their positions at time one in the limiting Brownian process of Mergers. At time zero use the prescribed $z_i$, and on each interval group by equality in the active columns $\beta_\ell<t<\alpha_\ell$. Coalescence takes place within these groups. Equal positions in different groups start moving independently as soon as the groups separate.

### First visits

Suppose $B\to\infty$. Write $L_B(n)$ for the first integer at most B visited by n under T, or $\bot$ for nonarrival. The probability of any nonarrival tends to zero. Form $\mathcal P_B$ by equality of the $L_B(n_i)$. Then
$$
 \boxed{\displaystyle
     \mathbb E_\omega d_{\rm TV}
          \big(\mathcal L_x(\mathcal P_B),\,\mathcal L(\mathcal P)\big)
                                             \longrightarrow0 .} \tag{1}
$$
The same law describes **all** joint meetings. For each nonempty subset of arms ask whether their trajectories, each cut off immediately before first entry into $[1,B]$, have a common integer. The dates can differ. The limiting answers are the indicators that the subsets are each contained in a class of $\mathcal P$. The convergence again holds in mean total variation for the vector of answers.

### Permanent colors

Alternatively take B fixed. Let F be a fixed countable-valued label on positive integers, satisfying $F(Tn)=F(n)$ for $n>B$. Its limiting natural distribution $\pi$ exists by §2. Give each class of $\mathcal P$ an independent draw from $\pi$, independently of the partition, and let $C_i$ be the resulting color of arm i. Then
$$
 \boxed{\displaystyle
   \mathbb E_\omega d_{\rm TV}
    \big(\mathcal L_x((F(n_i))_i),\mathcal L((C_i)_i)\big)
                                             \longrightarrow0 .} \tag{2}
$$
This includes the whole meeting component as color, with two ordinary positive integers called equivalent when their trajectories ever intersect. Several labels can be combined into a single countable-valued one.

Both conclusions take the distance before averaging over the auxiliary exponent. With all $D_i=0$ they hold without an exponent average, and without the arithmetic hypothesis in Mergers. The first-visit and permanent-color conclusions concern different cutoffs. No assertion of total variation for the actual values of all the first visits when B grows is implicit in (1).

## 2. Preparations

By linear change of variable, each real $x+D_i$ ranges over an interval of length comparable to X in a fixed-factor shell about X. All positive bounded multipliers under consideration preserve these comparisons. The bounded-offset pair estimate in [Full shift §1][f] applies integrated over each such shell. For shifts of absolute value at most $2^L$, $L=o(R)$, the cost of changing an argument by a fixed shift is $O(\sqrt{(1+L)/R})+o(1)$. Indeed use [Two groups (2)][g] through $\lfloor R/4\rfloor$ steps at initial grade gap zero, with whole binary periods and negligible end error. Every integer path up to this deadline stays above B. A real shift and floors use at most two integer shifts. This proves the claimed perturbation allowance and lets us work with real x on the shell. For passage from integer x to real x the change takes one of a bounded list of integer shifts depending on the fractional part. The original floors have mass $O(1/X)$ per integer, so the same bound applies by a union bound. The nonarrival estimate follows by [Additive §2][u] for each launch.

For fixed B the indicators of colors, or unions of colors, have natural means by [Weyl (1)][w]. For completeness these means are tight on the alphabet. Every path visiting $[1,B]$ has one of the finitely many colors there. Every other path is in a failing component, and the color of each path avoiding the cutoff is constant within that component among such paths, by following them to their first common state. According to [Record cones §6][rc] all failing starts lie in countably many pieces each contained in one component. The counts on the pieces up to Z are bounded by $C Z/y$ with summable $1/y$ over the indexing targets. Thus a finite list of components leaves arbitrarily small upper density. Together with the cutoff colors this proves tightness. The ordinary one-arm estimates on fixed-factor shells retain that tightness by domination. It will suffice to treat a finite alphabet by sending all omitted colors to a single symbol.

## 3. Transferring a location near the end of the binary period

First consider a sequence of parameters on which the binary laws in (5) of Mergers converge to their prescribed limit without averaging. In the application we will return to the mean over $\omega$.

Fix $0<\delta<1$ and put
$$
       b=1-\delta,\qquad q=\lfloor bR/d\rfloor,\quad
       r=R-dq,\qquad A_l=2^{[l]_d},\qquad
       [l]_d=l-d\lfloor l/d\rfloor .
$$
Use as label either F or the first-visit symbol $L_B$ including nonarrival. Both are invariant above B. The zero-translation conclusion of [Full shift (2)–(3)][f] replaces the joint ordinary labels, with $o(1)$ error in total variation, by their values at
$$
                 \lfloor 2^{-dq} A_{l_i}(x+D_i)\rfloor,
            \qquad l_i=2P_i(2q)-2q,                              \tag{3}
$$
with the whole vector of indices drawn on the full binary period independently of the ordinary x. Indeed the translation length in that result is $2^{bR}$, with $b<1$ fixed. Its slope and offset hypotheses are exactly the shell comparisons here and (3) of Mergers. The use of real x inside (3) is important.

We may replace $l_i$ in (3) by
$$
                       \operatorname{nint}(\sqrt N\, Z_i(b))      \tag{4}
$$
with the Brownian coordinates of Mergers. To see this, couple the two index lists divided by $\sqrt N$ to have differences tending to zero in probability by weak convergence, or truncate to a compact box and use a finite rectangular mesh of arbitrarily small width avoiding atoms on its boundaries. In (3) we are at rank $r\sim\delta R$ above B. Thus [Full shift (4)][f], integrated separately on the appropriate shell for each coordinate, makes a change of at most $\epsilon\sqrt N+2$ in a bounded scaled range cost $O_\delta(\epsilon)+o(1)$ in probability. This holds for any alphabet. First make the tails small and then let $\epsilon\downarrow0$. All these draws remain independent of x.


## 4. Smoothing separately for the classes

Choose $\epsilon>0$ sufficiently small that $(1-2\epsilon,1)$ contains no boundary time. Take $0<\delta<\epsilon/2$, and let $a=1-\epsilon$. Write $\mathcal Q$ for equality of the Brownian positions at a. Almost surely this only joins arms in the same current group. To see this, between distinct groups the increments over the last positive-length interval are independent, conditionally on its initial positions. In each group any first meeting has no atom at the deterministic terminal time one, by the Brownian hitting law for the difference before contact. Thus
$$
             p_\epsilon=\Pr(\mathcal Q\ne\mathcal P)
                                           \longrightarrow0
                               \quad(\epsilon\downarrow0).         \tag{5}
$$
In fact $\mathcal Q$ only coarsens from a to one. In (4), given the paths up to a, we can continue **independently for each class of $\mathcal Q$**, using a single normal increment of variance $\epsilon-\delta$ for that class. This changes the joint law by at most $p_\epsilon$, by coupling up to the first new meeting within a group. Crossings in distinct groups impose no condition.

Within each class, use a single representative in (3). The common coordinates have identical indices. Their displacement differences contain only columns with $\alpha_\ell\le 1-2\epsilon$, since $\beta_\ell\le w<1-2\epsilon$ for sufficiently small $\epsilon$. After rescaling by $2^{-dq}A_l$ the differences therefore tend to zero. The integrated probability of changing a floor tends to zero, uniformly in l, by the real shell change of variable and $B2^r\to\infty$.

Here are the required one-class estimates. For a representative i and an entering Brownian position z, draw
$$
         l=\operatorname{nint}\big(\sqrt N(z+\sqrt{\epsilon-\delta}\,G)\big),
               \qquad G\sim N(0,1).
$$
Let $\mu_{x,i}$ be its conditional label law in (3) with x fixed. For F of fixed finite alphabet we have
$$
   \lim_{\delta\downarrow0}\limsup_{R\to\infty}
             \mathbb E_x d_{\rm TV}(\mu_{x,i},\pi)=0,              \tag{6}
$$
while for $L_B$ we have
$$
   \lim_{\delta\downarrow0}\limsup_{R\to\infty}
             \mathbb E_x \sum_y\mu_{x,i}(y)^2=0.                  \tag{7}
$$
These statements hold at each fixed $\epsilon$, uniformly for z in compact sets.

For (6) take any centered indicator $f$ of a color of natural probability p. Square the conditional mean and draw two independent indices $l,l'$ as above. By [Arcsine (1) and §2][a], their integrated correlation is
$$
          p(1-p)\operatorname{erfc}
                   \left(|l-l'|\sqrt{d/(8r)}\right)+o(1).         \tag{8}
$$
For (7) the corresponding two-draw collision probability is given by [Additive (4)][u] with the same formula without the factor $p(1-p)$. We give the details of these uses. At fixed $\delta$, first keep $|l|,|l'|\le K\sqrt N$, a fixed multiple of $\sqrt r$. After the first multiplication the second-to-first ratio is $A_{l'}/A_l=3^m2^{-v}$ with $2m-v=l'-l$ and bounded log ratio. The source variable after the first multiplication is uniform on an interval in a fixed-factor shell at rank $r+O(1)$ above B, of comparable length. In the label case convert to the fixed compactly supported log density in Arcsine §2, whose wrap cancellation applies to the product with this index shift. Replacing $\log_2(B2^r)$ by r in the denominator there costs $o(1)$ for fixed B. The bounded shift in shell endpoints presents no uniformity problem. The log densities form a precompact set in $L^1$ by the shell bounds, so one may use a fixed finite approximation. In the first-visit case the nonarrival error is $o(1)$ also with both symbols allowed to equal $\bot$. The same compactness or endpoint approximation gives uniformity in the shells. Remove K by the Gaussian tails. The difference of the two indices divided by $\sqrt N$ tends to $N(0,2(\epsilon-\delta))$. Because $dN/(8r)\to1/(4\delta)$, the averaged complementary error function tends to zero as $\delta\downarrow0$. This proves (7) and the squared-mean assertion giving (6) by Cauchy–Schwarz and the finite alphabet.

Conditionally on the Brownian history to a and on x the representatives now have independent draws. In the color case, the sum of the errors (6) bounds the error for the product law. For first visits the conditional probability that any two different classes give equal symbols is bounded by summing
$\|\mu_{x,i}\|_2\|\mu_{x,j}\|_2$ over their representatives. This tends to zero on integration by (7). The entering positions may be truncated by their Gaussian marginals before either argument. Thus, using (5), the two errors in (1) and (2) on the chosen sequence have upper limits at most $2p_\epsilon$. Indeed we first let R increase and then let $\delta$ decrease at fixed $\epsilon$. Now let $\epsilon\downarrow0$. This proves the partition and color conclusions. Convergence in mean follows from (5) of Mergers by the subsequence criterion, since any subsequence has a further selection on which the binary distances tend to zero except with vanishing probability. Equivalently, a positive fraction of parameters with a large final error would permit choosing a sequence with that error and vanishing binary distance. The finite truncation in §2 proves the countable version.

To obtain the common-state assertions apply (1) also at $2B$, keeping X fixed. The rank decreases by one, leaving all limiting parameters and the averaging hypotheses unchanged, increasing the exponent a in (2) of Mergers slightly if necessary. Up to negligible nonarrival probabilities, the partition at $2B$ refines that at B by determinism. Their limiting laws coincide, so the probability that they differ is $o(1)$ in the mean over $\omega$, for example by using their bounded numbers of classes. At the first entrance to $[1,2B]$ from above $2B$ the state exceeds B. Thus equality of the $2B$ symbols gives a common integer in the cut lists. Conversely a common integer gives equality at B. This proves the joint assertion by simultaneous inclusion for the finitely many subsets.

## 5. Concrete shifts

Take $H=0$, choose J uniformly in $0,\ldots,\lceil W\rceil-1$ with $W=R/(\log R)^{1/7}$, and take all slopes one. For
$$
            D_i=c_i3^{k+J},\qquad
            k=\lfloor R/\gamma-2W\rfloor,
$$
with distinct fixed integers $c_i$, the active interval is $(0,1)$. Thus for ordinary starts around $X=2^R$ all the permanent colors become independent in (2). Here the shift has the full limiting log size but $|D_i|/X\to0$. For comparable shift and shell sizes one can instead take $R_j=\gamma(k+j)$ at exponent $k+j$, $0\le j<\lceil 2\gamma k/(\log k)^{1/7}\rceil$, and a shell chosen to satisfy the positivity requirements. The same assertion holds. Indeed in Mergers use the nominal rank $R=\gamma k$. The actual $R_j$ is uniformly $R+o(R)$, so the geometric proof is unchanged, and the binary terminal times and normalizations differ by $o(N)$ and a factor $1+o(1)$ respectively. The marginal fair walks have $o_{\Pr}(\sqrt N)$ increments over that change of date by the maximal inequality. Then use the transfer at the actual $R_j$. This observation applies to any uniform $o(R)$ change of the ranks. In particular one may average consecutive exponent windows throughout a larger range.

For a single distinguishing column with $\alpha\in(0,1]$, $\beta\in[0,w\alpha]$, take two arms with all slopes one. They stay together until $\beta$, move independently until $\alpha$, then may meet and remain together. The probability of a common final class is
$$
            \boxed{\qquad \frac2\pi
                \arcsin\sqrt{\frac{1-\alpha}{1-\beta}}\ .\qquad} \tag{9}
$$
Indeed the difference at $\alpha$ is centered normal of variance $2(\alpha-\beta)$ and the remaining free difference has variance rate two. Apply reflection and the uniform angle of two independent standard normals. For pure powers of three, $\beta=0$. For pure powers of two, take J zero and H uniform as above, giving $\beta=w\alpha$. The laws differ at each $\alpha\in(0,1)$. In (2) the meeting probability in (9) multiplies the one-color variance to give the two-arm covariance.

For example choose two distinguishing columns, one with $\alpha=1/10$ and one with $\alpha=3/4$, both pure powers of two before the multiplier. Their active intervals are disjoint since $(3/4)w>1/10$. Positions can meet in the intervening interval and separate again at its right end. For more arms one may use any partition at each column by assigning equal coefficients precisely on its classes. Distinct $\alpha_\ell$ automatically ensure the separation in (1) of Mergers. To prescribe repeated $\alpha_\ell$ one can space the corresponding real log sizes apart by diverging $o(R)$ shifts of the exponents. To ensure shell positivity in all these examples one may use a slightly decreased nominal rank $R-o(R)$ in the exponents, leaving room for the common multiplier.

Finally use the first example with $F(n)=\mathbf1_{\{n\text{ ever visits }1\}}$. Its natural mean p is positive and is one exactly under positive Collatz, by [Record cones][rc] and the fixed-target positivity there. For any fixed number of arms, every prescribed Boolean pattern with j ones has averaged probability tending to
$p^j(1-p)^{k'-j}$, where $k'$ is the number of arms. Thus one missing mixed pattern, even along a subsequence of such exponent averages with probability tending to zero, would suffice for universal convergence. Neither such a vanishing nor a proof that all the patterns persist is supplied.

[f]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/FULLSHIFT.md
[a]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/ARCSINE.md
[u]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/ADDITIVE.md
[w]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/WEYL.md
[rc]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[c]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/renewal/CONTACT.md
[lab]: https://rstation.ai/problems/collatz/papers/355
[g]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/TWOGROUP.md
