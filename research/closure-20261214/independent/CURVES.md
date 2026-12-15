# Arbitrary curves on a Cartesian product of ordinary trajectories

**Proposed written results.** Use the positive shortcut $T(n)=(3^e n+e)/2$ with $e=n\bmod2$. Write $x_i=T^i x$, $y_t=T^t y$. All counts below are of distinct points. The coefficients of the curve are **arbitrary real numbers** and may change with the observation length, as may the second launch $y$.

## Results

1. Without growth or frequency assumptions, a real irreducible polynomial $F$ of degree $2\le d\le D$ has
   $$
       \#\{(x_i,y_i):0\le i<N,\ F(x_i,y_i)=0\}
                              \ll_D N/\log(2N).                    \tag{1}
   $$
   In particular this applies to any simultaneous shift on a cycle without a restriction on the spread or the period. This is one equation at a time. Compare the bounds with coefficient heights and unions of equations in [PR 237, RETURN_HEIGHTS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/cycles/RETURN_HEIGHTS.md).

2. Suppose $x_i\to\infty$ and its parity sequence has limiting frequencies given by a nonatomic stationary ergodic law $P$ of mean $p>\log_3 2$. Then for every fixed $C>0$,
   $$
        \sup_{F,y}\#\{(x_i,y_t):0\le i<N,\ 0\le t<CN,
                         \ F(x_i,y_t)=0\}=o_{x,C,D}(N).             \tag{2}
   $$
   Here $F$ ranges over the same real irreducible polynomials of degrees $2$ through $D$. This time **all pairs of dates** are allowed. No ordering of matched points is required. Neither disjointness nor a frequency hypothesis on $y$ is needed.

3. For a real line $Y=aX+b$ with $a\ne0$, any positive-density incidence in (2) forces $(a,b)$ to lie in a **fixed finite list of rational pairs** with positive slope, once $N$ is large. The list depends only on $x,C$ and the specified lower density. For $C=1$ and $y$ disjoint from $x$, write $\delta$ for the limsup of the maximum number of such incidences divided by $N$, over the lines and the disjoint second launches. Then
   $$
               h(P)\le H_2(p)+\delta\log_2(1-(1-p)(2p-1)).          \tag{3}
   $$
   Moreover $\delta=0$ whenever $P(\xi_0=1\mid\xi_{<0})\ge1/2$ almost surely for the input process $\xi$. The supremum over an empty family is taken to be zero.

No existence of a launch satisfying the hypotheses of (2) is claimed. The nonlinear conclusion allows $y=x$ and thus applies to all pairs inside one expanding orbit with the stated limiting law.

## 1. Short gaps and diagonal affine symmetries

By choosing at most one pair per value of each coordinate, one retains at least $1/(2D)$ of the distinct points on a nonlinear irreducible curve. Indeed a coordinate line contains at most $D$ such points and one can choose greedily. Polynomials in only one variable are irrelevant since a nonlinear irreducible real univariate polynomial has no real root. In the simultaneous setting with identical points possibly repeated at different dates also keep just one date per chosen point.

Compare two chosen points at dates $(i,t)$ and $(i+k,t+h)$ with $h>0$, $k\ne0$. Their relation is a diagonal affine map
$$
           S(X,Y)=(A X+U,B Y+V),\qquad
           v_2(A)=-k,\quad v_2(B)=-h.                            \tag{4}
$$
For $k<0$ use the inverse of the forward shortcut word. For given $h,k$ there are at most $2^{h+|k|}$ maps. Unless $F\circ S$ is proportional to $F$, there are at most $2D^2$ possible first coordinates of starting points. Indeed the distinct irreducibles have nonzero resultant in $Y$. Equivalently, over $\mathbb R(X)$ the shifted multiples of the two coprime polynomials in the Sylvester matrix are linearly independent by divisibility, using primitivity over $\mathbb R[X]$. Its determinant is nonzero and of degree at most $2D^2$ in $X$. Each common point forces the determinant to vanish by evaluation at its second coordinate. For a line the same alternative follows directly with at most one exceptional point.

If $k=h$, no such symmetry is possible for a nonlinear irreducible with a nontrivial real locus. Translate both variables by the fixed point of $S$, which exists since $A,B\ne1$. Proportionality says all occurring monomials $X^jY^l$ have the same multiplier $A^j B^l$. Taking 2-adic valuations forces $j+l$ constant. A homogeneous binary form with a nonzero real zero has a real linear factor. If the only zero is the fixed point we can discard that curve immediately.

This proves (1). Order the retained points by date. At most $N/K$ consecutive gaps exceed $K$, and at most $2D^2\sum_{h\le K}4^h$ shorter gaps are possible. Use $K=\max(1,\lfloor(\log_2 N)/4\rfloor)$ and restore the discarded points.

For (2) we will use another fact. **All symmetries (4) of one nonlinear irreducible with a real point have the same fixed point.** Otherwise the commutator is a nonzero translation. For a single coordinate the two maps commute exactly when they have the same center, since neither multiplier is one. The translation multiplies $F$ by one, either from the commutator of scalar factors or from the leading form. A polynomial invariant under a nonzero translation is constant along that direction, by restriction to parallel lines. Irreducibility and a real point then force it to be linear.

## 2. Bounded changes in size on the first trajectory

Write $l_i=\log x_i$, $c=p\log3-\log2>0$. We have $l_i=ci+o(i)$ since the odd correction tends to zero. Thus for any fixed width, an interval in log size contains $o(N)$ of the first $N$ indices uniformly over the interval. We need a local version. For each fixed $H$,
$$
 \lim_{L\to\infty}\limsup_{N\to\infty}\frac1N
 \#\{i<N:\ \exists j<N,\ |j-i|>L,\ |l_j-l_i|\le H\}=0.         \tag{5}
$$

Indeed $l_{i+1}-l_i\ge v_i=\xi_i\log3-\log2$. By ergodicity choose a length $m$ such that the frequency of starting positions with $m$-step average of $v$ below $c/2$ is less than any prescribed $\epsilon>0$ for all sufficiently large $N$. Each interval between indices in (5) has sum of $v$ at most $H$. For lengths greater than sufficiently large $L=L(m,H,c)$ the mean of its internal length-$m$ averages is at most $c/4$, by a boundary loss $O(m/L)$. A fixed positive fraction, depending only on $c$, of the starts therein must be bad since $v_i\ge-\log2$. Select disjoint intervals greedily longest first. The triples of these intervals cover all the competing intervals, so their total union has size $O_c(\epsilon N)$. Let $\epsilon$ decrease to zero. This proves (5).

## 3. Comparing the scales on an arbitrary curve

Suppose a positive proportion of points remains, with distinct coordinates and distinct dates in each trajectory. We can keep a positive proportion on which
$$
               |r\log x_i+s\log y_t-b_N|\le M,\qquad r\ne0,       \tag{6}
$$
with fixed integers $r,s$ of absolute value at most $D$, a fixed $M$, and an arbitrary $b_N$. Here and below we may take a subsequence.

First, visits by **distinct** output values to $[(1-\epsilon)B,(1+\epsilon)B]$ have arbitrarily small upper density uniformly in $B,y$ if $\epsilon$ is small enough. For any fixed $J$, none of the finitely many branch maps of lengths one through $J$ has slope one. Choose $\epsilon$ so small that for large $B$ no such map can take a point of this interval back to it. Then visits are separated by more than $J$. For bounded $B$ the number of distinct integer values is bounded.

Write $F=\sum_j X^j P_j(Y)$. Exclude narrow relative intervals as above about the moduli of all nonzero roots of nonzero $P_j$, at most $D(D+1)$ intervals. At least half the selected points can be retained. For the remaining $Y=y_t$ and each such polynomial we have
$$
                  |P_j(Y)|\ge c_{D,\epsilon}
                            \sum_l |[Y^l]P_j|Y^l.
$$
Indeed for every root $u$ we have $|Y-u|\gg_\epsilon Y+|u|$. Multiply these bounds and expand the majorant. Thus the monomial term of largest absolute value at a remaining point must be comparable to a term of **different $X$ exponent**, since all the groups $X^jP_j(Y)$ sum to zero. Take one pair of monomials accounting for a fixed positive fraction of the points and compare logarithms. This gives (6).

For a line $Y=aX+b$, with $a\ne0$, the following stronger version retains all but $o(N)$ points. The number with $|a|x_i\le2|b|$ is $o(N)$, uniformly. The band $\epsilon|b|\le |a|x_i\le2|b|$ costs $o(N)$ for fixed $\epsilon$ by §2 when $b\ne0$. Smaller values force $b>0$ and the narrow output interval about $b$. Let $\epsilon\to0$. The remaining points have $a>0$ and $y_t/(a x_i)\in[1/2,3/2]$, giving (6).

## 4. One rational center would force repetitions

Order the remaining points by output time. For fixed $K$, consider consecutive gaps $h\le K$. Their log output ratio is bounded by $K\log2$ since $1/2\le T(n)/n\le2$. Thus (6) bounds the log input ratio uniformly. By (5), all but an arbitrarily small fraction of these gaps have $|k|\le L$ if $L$ is large. For fixed $K,L$, the finitely many possibilities in (4) then show that all but a bounded number of these bounded gaps must be symmetries of $F$. Consequently for each fixed $K$, only $o(N)$ gaps with $h\le K$ fail to be symmetries. This conclusion is uniform in the coefficients.

For nonlinear $F$ every such symmetry fixes the same first coordinate $z$. It is the fixed point of a nonempty shortcut word of length $|k|$, reversing the map if needed. Thus $z$ is a rational of odd denominator. The entire input word on the intervening dates, read forward over $x$, is a period of the parity tape from $z$. Indeed clearing the equation $2^{|k|}z=3^qz+C$ forces the first bit by reduction modulo two. Peel off that step and repeat.

Break into groups at the gaps $h>K$ and the exceptions just counted. There are at most $1+CN/K+o(N)$ groups. Within any one group, even if input indices change direction, the intervals between successive indices cover the whole interval from the least to the greatest. All vertices have the same phase modulo the least period of the tape of $z$, because every edge length is a return time. Thus except for at most $m$ vertices per group, all the chosen input indices start the same length-$m$ parity word.

Let the retained proportion be at least $\rho>0$. Since $P$ is nonatomic and ergodic, its one-sided marginal has no atoms, as explained in [INCIDENCE §4](INCIDENCE.md). Therefore the maximum mass of a length-$m$ word goes to zero by compactness. Choose $m$ so this maximum is below $\rho/4$ and then $K$ with $mC/K<\rho/4$. The forced occurrences contradict the limiting word frequencies, uniformly even if the common word changes with $N$. This proves (2).

## 5. The linear alternative

The same group argument shows that a positive-density line must have two short symmetry gaps with **different** input fixed points, and we can also insist on bounded input gaps. Indeed, after choosing $m,K$ with slack, choose a fixed $L$ in (5) large enough that the additional group cuts from $|k|>L$ cost fewer than $\rho N/(8m)$ groups. Each symmetry of the line $Y=aX+b$ gives $A=B$, hence $k=h$, and maps its input fixed point $z$ to the corresponding output fixed point $w=az+b$. Two distinct such $z$ determine $(a,b)$ from four words of bounded lengths. This proves the finite-list assertion.

For (3), pass to a subsequence with one pair from that list, choosing a single matched output time per distinct point. Normalize the slope without loss as in [OCCUPATION](OCCUPATION.md). Apply the empirical marked-tape construction in [INCIDENCE §2](INCIDENCE.md) with the second trajectory allowed to change with $N$. Here the matched input indices are already distinct and below $N+O(1)$. For fixed gaps the affine comparison is uniform in the second launch, since it uses only a bounded output branch, the fixed line and the growing first trajectory. Finitely many small matched input indices cost $o(N)$ observations. Thus the same stationary process with input marginal $P$ and a nonidentity label of probability at least $\delta$ is obtained. The entropy estimate of [OCCUPATION](OCCUPATION.md) gives (3). Under the conditional bias assumption, [INCIDENCE §§3–4](INCIDENCE.md) instead forces the identity, impossible since the two paths are disjoint throughout each sample.

The timing-free conclusion (2) uses positive drift in (5). For a critical trajectory it still applies **to matchings of bounded total variation** $\sum|k|=O(N)$ when ordered by the output times, provided the first parity frequencies are nonatomic and ergodic. In this case discard input gaps greater than $L$ at a cost $O(N/L)$, and use §§1 and 4 directly with no scale comparison. Completely unrestricted critical matchings remain open here.
