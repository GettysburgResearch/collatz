# Pure powers of three and a boundary in the slicing argument

**PROPOSED audit and repair.** The only displacement input for [Haar](HAAR.md) is (2) there, [PR 232, TOWERS (6)][T] at $g=1$. In this case the board is always the array of powers of three, and we can isolate one geometric assertion on horizontal sections. This note reconstructs the implication from that assertion and checks the main supporting arguments of [PR 230, SLICES][S]. It points out a boundary problem with the last conversion to digits in §6 of that source and supplies a replacement. The arithmetic thresholds from the Subspace Theorem are ineffective.

Write $T(2x)=x,\ T(2x+1)=3x+2$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $\beta=1/32$. On a board of $100M$ rows, mark $(p,j)$ when bits $p$ and $p-1$ differ in $3^j$ with its leading zero padding. Use coordinates $u=p/\gamma,\ w=j-p/2$ up to bounded errors. In the continuous board write $v=w-\mu u$, so the row coordinate is $u+v=w+(1-\mu)u$. Work in the open triangle $u,v>0,\ u+v<100M$.

## 1. The slice used here and its boundary convention

For a fixed small $\theta>0$ put $H=\lfloor\theta M\rfloor$. Take a rectangle $I\times J$ of width $H$ and height $\beta H$ in $(u,w)$, lying in the board with $\inf I\ge 2H$. For fixed $\delta>0$ and all sufficiently large $M$, the assertion used below is as follows.

Except for a set of $w\in J$ of length $\le\delta|J|$, there is a probability distribution on marked bits with
$$
         p/\gamma\in I+[-C,C],\qquad |j-p/2-w|\le C,\qquad
         \Pr(p\in I')\le C_\delta (|I'|/H)^{3/4}
                                  \quad(|I'|\ge1).               \tag{1}
$$
Here $C$ is absolute and $C_\delta$ independent of $\theta$ and the location. A measurable choice suffices and is available. This is the conditional form used in TOWERS §2, stronger than merely bounding the density of the vertical marginal from above. The geometric dependencies are discussed in §§4–6.

**Boundary repair.** For a continuous point outside the open tiles of [QUADRATIC §1][Q], [SLICES §6][S] takes row $\lfloor u+v\rfloor$. At the birth of a tile the strict inequality $u+v>b$ for its birth date $b$ is not met. A point precisely on that line need not have any nearby changed bit on the indicated row. The proof selects uncovered points on individual sections and need not avoid such lines.

Here is an example for the literal pointwise implication. Take an even integer $P$ large, $j=2^{P-2}$ and $u=P/(2\gamma),\ v=j-u$. By repeated squaring, $v_2(3^j-1)=P$. Thus the bits in positions $1,\ldots,P-1$ of $3^j$ are all zero, with changes at 1 and $P$, both far from $\gamma u$. On row $j-1$ the low $P$ bits equal $1/3\bmod2^P$, alternating away from the lowest few digits. For example $(1+2^{P+1})/3$ is the representative for even $P$. No open tile carried from that row includes the point on the next row, since an alternating neighborhood cannot carry a nonempty interval there. The new long run at row $j$ has only just been born. On a board extending past $j$ the point is uncovered by the **open** tiles.

[check_renewal.py](check_renewal.py) verifies these congruences for 89 even choices of $P$. Use instead
$$
                             j=\lceil u+v\rceil-1 .               \tag{2}
$$
This alters a row by at most one. Now the point is strictly later than that row and at most one time unit later. If its bit coordinate were farther than, say, eight bits from all changes on row $j$, it would lie strictly inside the interval of a run at row $j$ with more than one unit of lower margin in $u$. Indeed [TRIANGLES §2][R] removes at most $1/\gamma$ at each end for powers of three, and the top of the binary word is a change. The bottom cannot intervene since $u\ge2H$ with $H$ large. The lower endpoint advances by at most one through the next time unit, the upper endpoint stays fixed and the strict birth inequality holds. This contradicts being uncovered. Equation (2) therefore gives a changed bit within the same absolute coordinate allowances required by (1).

## 2. A fresh-shift calculation

We recall the probability calculation behind [TOWERS (2)–(3)][T] and [CAPACITY §§2–3][C]. Use fresh Haar $y$ and any positive integer shift $d$. Write $D_l=Q_l(y+d)-Q_l(y)$, $M_l$ for indicator of different departures, and
$$
            a(s,r)=\Pr(D_s=0,\ M_s=1,\ Q_s(y)=r).
$$
Then $\mathbb E|D_L|=\sum_{s<L,r}a(s,r)$ by conditional drift. Suppose there is a probability on integer pairs $(l,q)$ supported on
$$
    H<l<5H,\quad |q-l/2|\le C\sqrt H,\quad
       \operatorname{dist}(3^q d/2^l,2\mathbb Z)\ge1/4 ,
$$
such that for intervals $I',J'$ of lengths at least one
$$
  \Pr(l\in I',\ q-l/2\in J')\le
    C'\min(1,|I'|/H)^{3/4}\min(1,|J'|/\sqrt H).                   \tag{3}
$$
Then
$$
                         \mathbb E|D_{6H}|\gg_{C,C'}\sqrt H.      \tag{4}
$$
No dependence on the size of $d$ is allowed.

For detail, a mixed departure from zero starts a gap excursion. From the next date its absolute gap starts at one, and the conditional probability of still avoiding zero at lag $j$ is $O((1+j)^{-1/2})$ by the positive-gap argument of [Pair](../logspace_audit/PAIR.md). This bound is uniform over the observed displacement. For a lag $m=l-s$, survival and the specified final first grade together cost
$$
       O\left(\frac{1}{1+m}
             \exp\left[-c\frac{(q-r-m/2)^2}{1+m}\right]\right).   \tag{5}
$$
To verify the factor, for $m\ge2$ require survival to halfway and then use the maximal binomial atom of the suffix. For a deviation $u\sqrt m$ with $u\ge1$, some interval with endpoints $\lfloor m/2^{j+1}\rfloor,\lfloor m/2^j\rfloor$ after $s$ has centered displacement at least $c_1u\sqrt m\,2^{-j/4}$ in absolute value. This follows by summing the thresholds with small $c_1$. Survival to its beginning costs $O(2^{j/2}/\sqrt m)$. For $j=0$ use the pointwise Gaussian binomial bound on that interval. Otherwise use Hoeffding on the interval and the maximal atom on the remaining suffix of length at least $m/2$. Costs sum to $O(m^{-1}e^{-c_2u^2})$. All these tests use fair future increments only after conditioning on the preceding prefix. Small lags are immediate. Thus the probability of grade $q$ and either $D_l\ne0$ or $M_l=1$ is at most the sum of (5) against $a(s,r)$ for $s\le l$, allowing an excursion starting at the very last date.

At each pair in the support of (3) one has
$$
 \frac{1}{\sqrt H}\ll_C
         \sum_{s\le l,r}\frac{a(s,r)}{1+l-s}
            \exp\left[-c_3\frac{(q-l/2-r+s/2)^2}{1+l-s}\right].  \tag{6}
$$
Indeed $Q_l(y)=q$ has probability $\gg_C H^{-1/2}$. On this count class the square-root moment of the part of the affine correction from dates before $l-J_0$, propagated to $l$, is $O(\rho^{J_0})$ for some $\rho<1$. Each contribution at lag $h\ge J_0$ has square-root mean bounded by a constant times $((1-p+p\sqrt3)/\sqrt2)^h$, $p=q/l$, by sampling the last $h$ letters without replacement. Expand the product of $1+(\sqrt3-1)1_{\rm odd}$ and use that any $k$ specified letters are all odd with probability at most $p^k$. Here $p=1/2+O_C(H^{-1/2})$. Use the same bound for the second arm **on its own count class**, which has the same probability. If the counts agree at $q$, the last $J_0$ steps all match and the next departure matches too, the state difference is even and the recent correction terms cancel. Except for an arbitrarily small fraction of the grade mass by choosing a large fixed $J_0$, this would put $3^q d/2^l$ strictly within $1/4$ of an even integer. Thus (5) applied either at $l$ or at one of the preceding $J_0$ dates with a correspondingly adjusted grade proves (6), adjusting constants for the bounded changes.

Average (6) using (3). For fixed $(s,r)$ and $1+l-s\asymp R$, divide the vertical direction into strips of width $\sqrt R$ and sum the Gaussian tail. The integrated kernel costs $O_{C'}(R^{-1}(R/H)^{3/4}\sqrt{R/H})$. Summation over dyadic $1\le R\ll H$ costs $O_{C'}(H^{-1})$. All the $s$ used are below $6H$. The conditional drift identity now gives (4).

## 3. Restart at every retained tie

Use one Haar $x$ for all $M/4\le k\le2M$ and pair it with $x+3^k$. Put $N_k=\lceil\gamma k/\mu\rceil$, and let $D_r(k)$ be the count difference. We need
$$
                 \sum_k\sum_{r<N_k}\Pr(D_r(k)=0)=o(M^2).          \tag{7}
$$
Omit $r<\eta M$ and $r>N_k-\eta M$ first, with fixed small $\eta>0$. Choose $\theta$ sufficiently small in comparison with $\eta$. At the other dates keep $q_0=Q_r(x)$ within $M^{2/3}$ of $r/2$ and both intercepts below $M^4$, losing $o(1)$ probability uniformly by the binomial tails and square-root moment. All are prefix tests. At a retained tie the displacement is the positive integer
$$
                  d=3^{k+q_0}2^{-r}+O(M^4)
$$
since $\gamma(k+q_0)-r\ge\mu\eta M-O(M^{2/3}+1)$. Conditional on the prefix the first new state is Haar.

Use the same horizontal interval $I=((r+2H)/\gamma,(r+2H)/\gamma+H)$ for all $k$ at this date. Center a band of length $\sqrt H$ at
$$
                              w_k=k+q_0-r/2.
$$
These bands have $u>2H$, $v=w-\mu u\gg_\eta M$ and $u+v<100M$, with room for a spare rectangle on each side, by the displayed margin and small $\theta$. Fit a stack of $O(M/H)$ consecutive rectangles of height $\beta H$ and width $H$ around their union. For each fixed $q_0$, the centers have spacing one even before any conditioning on a tie. The number whose bands cross cuts in the stack is $O((M/H)\sqrt H)=o(M)$. At most $O(\delta M)$ further bands have more than half their length outside the good lines from (1), since the total bad length is $O(\delta M)$ and each point belongs to $O(\sqrt H)$ bands. This count of discarded $k$ can be averaged over $x$ directly.

On a remaining band sample a uniform good line and then a bit $(p,j)$ from (1). Take $l=p-r,\ q=j-k-q_0$. Then $H<l<5H$, $q-l/2=j-p/2-w_k=O(\sqrt H)$, and (3) holds by conditioning on the line and enlarging the vertical test interval by a bounded amount. A change between bits $p,p-1$ gives
$$
             \operatorname{dist}(3^j 2^{-p},2\mathbb Z)\ge1/2 .
$$
The difference between $3^q d/2^l$ and $3^j 2^{-p}$ is $O(M^4 2^{-\mu l+O(\sqrt H)})=o(1)$. Thus (4) gives conditional expected increase $\gg_\delta\sqrt H$ in the absolute count gap during the next $6H$ dates. Other prefixes have nonnegative conditional drift. This comparison is made only on available prefix tests. It does not require conditioning the future on typical behavior.

For each $k$, summing the unconditional increases over $r$ counts each one-step drift at most $6H$ times. The final expected absolute gap is $O(\sqrt M)$ by the fair marginal counts. Hence the left side of (7) divided by $M^2$ is at most
$$
                    O(\eta+\delta)+O_\delta(\sqrt\theta)+o(1).
$$
Take $M\to\infty$, then $\theta\downarrow0$, and finally $\delta,\eta\downarrow0$. This proves (7) from (1). No claim is needed for each individual $k$.

## 4. Arithmetic and area in the slicing input

We detail our checks of the geometric input at the level needed for (1). Source pointers are [TRIANGLES §2][R], [QUADRATIC §§1–3][Q] and [SLICES §§1–6][S]. In the pure case there is no waiting time. For a run of equal digits on row $j$ in positions $[l,p)$ write $3^j=C+d$ with $C$ the odd multiple of $2^p$ given by the upper digit change. Then $2^{l-1}\le |d|\le2^l$ when $l>0$ and $|d|=1$ if $l=0$. In $u$ use the interval
$$
                  (\log_2(2|d|)/\gamma,\ (p-1)/\gamma).
$$
Omit empty intervals. As long as it persists the lower endpoint moves at speed one per row and the upper at speed zero, since the new difference is $3d$ and the corresponding center triples. At the first row $b$ of a new interval write $h$ for its upper end and $a$ for $b$ minus its lower end. The associated open triangle is
$$
                   u<h,\quad v<a,\quad u+v>b,\quad s=h+a-b .
$$
Together these triangles are disjoint even when completed above the last row. The intervals on each row are disjoint and can only shrink between births. On birth $h\le b$, and with $Z=C/3^b$ at that row,
$$
                |Z-1|\le3^{-a},\qquad
                |Z|_2=2^{-1}3^{-h},\qquad |Z|_3\le3^b .           \tag{8}
$$

Two applications of the rational [Subspace Theorem][E] are relevant.

* Every triangle has side $o(M)$. Indeed use the integer vector $U=3^b,\ V=C$ with the forms $U,U-V$ at infinity and coordinates at two and three. Their product is at most $3^{b-a-h}=3^{-s}$. A side bounded below by a positive fraction of $M$ would force a fixed rational line along a subsequence since the height is $2^{O(M)}$. But $V/U\to1$ with $V\ne U$ by parity. In particular all initial rectangles used in §3 are normal for fixed $\theta$.
* In a square of side $R$ in $(u,v)$ take triangles meeting it of side at most $2R$ whose $h$ values are pairwise separated by $\rho R$, for fixed $\rho>0$. For all sufficiently large $R$ one has $\sum s_i\le 9R$, uniformly even far from the origin. Indeed $h$ and $a$ are within $3R$ above the respective lower edges, and $b$ within $2R$ of their sum. A violating subsequence has a fixed bounded number of centers. Apply the Subspace Theorem to the $Z_i-Z_1$ for $i>1$, using at each place the independent differences from a single anchor. The anchors have largest $a$ at infinity, largest $h$ at two, and smallest $b$ at three. By (8) the product is $O_\rho(3^{-\sum s_i+a_{\max}+h_{\max}-b_{\min}})=O_\rho(3^{-R})$. The common multiplier $3^{b_{\max}}2^{-\min(\gamma h_i+1)}$ gives integers without changing the product, at height $O(3^{2R})$. A fixed relation among the centers is impossible since all the relevant two-orders are separated by growing gaps. This verifies the local packing claim of QUADRATIC §2, including the dependence on the relative separation.

Here are the points of the area and section argument in SLICES that matter to the use of these two facts. Let $Q=(u_0,u_1)\times(w_0,w_1)$ have width $T$ and height $\beta T$, $u_0\ge2T$. Rectangles in the recursive argument may have a triangle of side $>T$ meeting them. The admissibility alternatives are that all meeting triangles have $s\le T$, or all satisfy one common supporting inequality
$$
       b-a\ge u_0,\qquad b-h\ge w_0-\mu u_1,\qquad
                               h+a\le w_1+(1-\mu)u_1
$$
respectively. Use $\sigma_i=\min(s_i,T)$. Then $\sum\sigma_i^2\ll T^2$ by packing a triangle of side $\sigma_i/4$ near each contact. At fixed $w$ the uncut horizontal interval of a tile is
$$
                \left(\max((w-a)/\mu,(b-w)/(1-\mu)),\,h\right).
$$
Its length is a piecewise linear tent of maximum $s$. In the normal and first supporting cases, covering more than $(1-e)T$ forces the moving endpoint within $eT$ of its minimum. In the second and third supporting cases the maximum covered fractions are at most $(\mu+\beta)/(1-\mu)$ and $1-\mu+\beta$, both less than $.9$. Thus the set of lines with any one triangle covering more than $(1-e)T$ has length $O(eT)$ for $0<e<.1$, since only a bounded number of triangles can qualify.

For completeness, a rectangle of small width $R$ placed immediately outside a long edge, with its vertical interval $J'$ well inside that edge, has one of those protections. At the right edge use left endpoint $h$. At $v=a$ use right endpoint $(\inf J'-a)/\mu$. At $u+v=b$ use right endpoint $(b-\sup J')/(1-\mu)$. The claimed inequality follows by disjointness. At the fixed supporting coordinate a violating triangle would have a nonempty slice, moving by at most $2R$ from a contact point in the small rectangle. This can be seen in each of the three coordinate slices, which have one fixed endpoint and one endpoint of speed one. A margin of $100R$ from the ends of the protecting edge suffices.

Use any floor $L>0$ and retain triangles of side at least $L$. The inherited local packing condition of SLICES (2) follows for $L=\zeta T$ with $\zeta>0$ fixed and large $T$ from the second arithmetic fact applied in squares of side $10R$: within any box of widths at most $4R$ on this board, $L\le R\le T$, the sides in $[L,R]$ of a subcollection separated in $h$ by at least $\rho L$ sum to at most $100R$. The transformed square fits because $v=w-\mu u$. The relative separation used is at least $\rho\zeta/10$. This condition on **all** subboxes is essential in the next step.

Under just this packing hypothesis the retained tiles leave at least $c T^2$ uncovered in every admissible rectangle, for absolute $c>0$ independent of $L$. We recapitulate the proof to clarify that uniformity.

1. The boundedly many meeting tiles of side $\ge\beta T/10$ miss a fixed fraction of the area. If not, translate and normalize by $T$ and pass to limiting offsets of their three fixed supporting directions. The interiors are disjoint by stability of strict inequalities. The resulting polygons would cover the rectangle up to null sets. A positive-area proper polygon would have an edge in its interior across which another polygon must supply an opposite normal. None is available. A single covering polygon is ruled out by the uniform near-full line bound above.
2. Therefore a set of $u$ of length $\gg T$ has an uncovered vertical section of length $\gg T$. Remove small fixed multiples of $T$ around the large tiles' $h$ values. For the smaller retained tiles bin $h$ at width $\rho L$, using the largest side $S_g$ per occupied bin and left endpoint $H_g$. Applying the local bound to representatives of alternate bins gives $\sum S_g\le200T$. A bin is active only on $[H_g-S_g,H_g+\rho L]$. Delete points covered by more than a large fixed number of these intervals and points within $2\theta_1 S_g$ of $H_g$, with $\theta_1$ sufficiently small and $\rho<\theta_1/10$. The measure bounds follow from the sum of $S_g$, without dependence on the floor. A set of length $\gg T$ remains.
3. On each remaining $u$ insert bins in decreasing order of $H_g-u$. For the current bin all $h-u\ge\theta_1 S_g$ and this much persistence in $u$ holds for the earlier small bins. Large ones persist through a fixed multiple of $T$. Moving a little to the right at fixed $v$ keeps the interval tops fixed and moves the bottoms down at speed one. Hence if $m\ge2$ intervals are present in the section the remaining vertical gap is at least $(m-1)$ times a fixed multiple of $S_g$ by disjointness. This is at least a fixed multiple of the newly covered length, which is at most $m S_g$. If just one interval is present following a nonempty small-bin insertion its length is at most $\beta T/10$. Thus each of boundedly many insertions preserves a fixed fraction of the remaining gap. Integration proves the area assertion.

## 5. Checking the passage to most horizontal lines

This step cannot be replaced by an area lower bound alone. The density argument of SLICES §3 concerns **all finite configurations under the packing condition**, not just sequences coming from one integer board. For every fixed $\epsilon>0$ it gives a positive $c_\epsilon$ such that all but an $\epsilon$ fraction of horizontal lines have uncovered length $\ge c_\epsilon T$, uniformly in $L$. Here is the argument.

Let $d$ be the supremum of limiting relative lengths of sets $W$ of vertical positions for which the uncovered area on $W$ is $o(T^2)$ along such sequences. A failure gives $d>0$, attainable along a diagonal sequence. By the area estimate the integral of $1_W(w)-d$ over the retained intersections with $Q$ is at least $cdT^2-o(T^2)$. Since $\sum_i\sigma_i^2\ll T^2$, some fixed $\lambda>0$ gives a family with $\sum_i\sigma_i^2\gg T^2$ for which the individual integrals are at least $\lambda\sigma_i^2$.

For each of these tiles write $\sigma=\sigma_i$. Its clipped horizontal length is bounded by $\sigma$, supported on an interval of length at most $\sigma$ and has bounded slopes. Discard lines close to the ends and peak of the uncut tent within $10e\sigma$, and lines with clipped length below $10e\sigma$. If $h>u_1-e\sigma$, discard lines with moving endpoint below $u_0+e\sigma$ too, using the near-full bound. Total loss in the integral is $O(e\sigma^2)$. On each of boundedly many remaining intervals either the right edge or a fixed moving edge is inside the rectangle with horizontal margin at least $e\sigma$. Divide each into subintervals of length $\kappa\sigma$, with fixed $\kappa$ sufficiently small compared with $e\beta$. By the length and slope bounds some subinterval has $W$ density at least $d+\lambda'$ for fixed $\lambda'>0$. Otherwise the individual integral is $O((e+\kappa+\lambda')\sigma^2)$, less than $\lambda\sigma^2$ by choosing constants in order. There is room there for the protected exterior rectangle of width $\kappa\sigma/\beta$ with exactly this vertical interval. These placements are inside the original rectangle by the horizontal margins.

The new rectangles need not be disjoint. Cover each by a box of size $O(\sigma_i)$ also containing the disjoint small triangle used at the original contact. The multiplicity $N$ of these boxes has $\int N^2\ll T^2$. For any box the sum of the areas of meeting boxes of no larger scale is $O(\sigma_i^2)$ by packing those small triangles in a fixed enlargement. Sum over boxes. Thus the total uncovered $W$ area in the new rectangles is $o(T^2)$ by Cauchy–Schwarz. Their own areas sum to $\gg T^2$, so one has relatively vanishing uncovered $W$ area along a subsequence. Its density exceeds $d$ by $\lambda'$ and it inherits the packing bound with the **same floor**, vacuously if the new width is below $L$. This contradicts the definition of $d$.

## 6. Subdivision and the conditional estimate

For clarity we check the estimates that must remain independent of the initial width. We use the recursive selection of SLICES §§4–5 on the actual board.

* Fix a small loss $\epsilon$ and a large minimum depth $k_0$. At some dyadic depth $k\in[k_0,k_1]$, with $k_1$ fixed in terms of $\epsilon,k_0$, all but an $\epsilon$ fraction of the vertical bands have at least $c'_\epsilon2^k$ normal horizontal children of width $t=T2^{-k}$. Discard grid rectangles meeting tiles of side $\ge t$. The excess area lost beyond the actual coverage is $O(t\sum_{s_i\ge t}\sigma_i)$ by perimeter, summing only meeting triangles. Its sum over depths is $O(T^2)$ by the square-sum estimate. Choose $k_1$ large so the excess at some depth is below $\epsilon\beta c_{\epsilon/2}T^2/8$. Use §5 at floor $t$ and integrate bad lines to obtain the conclusion. The arithmetic packing threshold at the smallest tested floor is fixed before the recursion.
* On exceptional bands refine in the vertical coordinate until there is a single allowable child, or terminate at fixed bounded width. The excess depth over $k$ has tails $O(2^{-j})$ at $j$ extra levels, measured over the full vertical interval. The local packing check is as follows. On a line without a tile covering more than $(1-e)T$, $e\le1/20$ dyadic, put $R=eT/8$ and test the horizontal strip $[u_0+R,u_0+2R]$. At $t_l=R2^{-l}$ let $n_l$ count tiles of side at least $t_l$ meeting the strip within vertical distance $t_l$ of this line in $Q$. For fixed $K$ and sufficiently large $R$, $\sum_{l=1}^K t_l n_l\ll R$ with absolute constant independent of $K$. Sides above $R$ are handled by local packing of triangles of size comparable with $R$. For smaller sides group right edges at spacing $\rho R2^{-K}$ as above, using the local arithmetic bound on a box of scale $R$. For a single bin, all contributing triangles of comparable side $s$ are within $O(s)$ of that bin and line, so their number is bounded by disjointness. Summing dyadic sides in the bin costs at most a constant times the largest side. Summing bins proves the bound because a triangle contributes at most twice its side.
* Take $K$ sufficiently large to get a level $10\le l\le K$ with $t_l n_l<10^{-5}R$. A horizontal interval of length at least $1000t_l$ meeting the strip on this line gives a protected right-edge child over the vertical band of height $\beta t_l$. Indeed its right edge must lie at least $R$ from each horizontal boundary of $Q$, or the near-full exclusion fails. The distances along that edge from its endpoints exceed $100t_l$ by the tent slopes. Otherwise every obstructing tile costs at most $1010t_l$ of the strip horizontally throughout the band, by the moving endpoint speed at most $1/\mu<5$. Enlarging by $t_l$ on both sides still leaves a full width-$t_l$ opening for a normal child. The depth is at most $\log_2(1/e)+3+K$. For $j\ge K$ take $e=2^{-k-j+3+K}$ when small enough. The tested depths then lie between $k$ and $k+j$. Bounded-width termination handles small $R$. Thus not having selected or stopped by $k+j$ costs $O(2^{-j})$ by the near-full line bound. Finitely many smaller $j$ only alter the absolute constant.
* Draw $w$ uniformly once and at each step choose uniformly among the designated horizontal children for its vertical band. All choices are constant in law on their bands. Thus conditional on the past, $w$ is uniform within the current vertical interval. For the number of choices $N$ and depth $g$ of this step, put $Z=\log_2 N-3g/4$. The ordinary bands have $Z\ge k/4+\log_2 c'_\epsilon$. The exceptional bands have $Z=-3g/4$ with bounded exponential tails on $g-k$. Choose $\epsilon<1/16$ and then $k_0$ large. The conditional expectation of $Z$ is at least one and the exponential moments at some positive argument are uniformly bounded since $k\le k_1$. Hence $\mathbb E(2^{-\lambda Z}\mid\text{past})\le1$ for fixed sufficiently small $\lambda>0$ by Taylor's inequality. Keeping only paths with cumulative surplus at least $-A$ on every prefix loses joint mass at most $2^{-\lambda A}$ by stopping the product supermartingale. Take this below $\delta/2$. **Except on a $\delta$ fraction of vertical lines the retained conditional mass at that fixed $w$ is at least $1/2$.**
* For each such $w$ the original probability of a retained horizontal prefix down to width $r$ is at most $2^A(r/T)^{3/4}$. At fixed $w$, for a test interval of length $d$ above the termination threshold, consider the first crossings of width $d$ along the paths. Their parents are pairwise incomparable when distinct because all children for a parent at a given $w$ have the same width. The parent intervals have disjoint interiors and widths larger than $d$, so at most three can meet the test. The number of crossing children per parent is at most $2^{k_1}$, including the single-choice case. Use the prefix bound and normalize the retained mass. For shorter test intervals enlarge to the fixed threshold. In bounded-width termination without a child use the formal final width in the surplus, and choose an uncovered point on the parent's line. Such points exist on almost every line because disjoint open intervals covering a connected open segment would require one to cover all of it, excluded up to a null set by the near-full line estimate. Endpoints or midpoints make the choices measurable.

Finally map the resulting points to changed bits by the repaired rule (2). The constant horizontal and vertical enlargements preserve (1). This completes the route to (7) with absolute coordinate allowances and loss constants depending only on $\delta$. The proof follows named prior arguments and the correction is local. No quantitative exceptional-set rate, formal verification of the geometry or statement at an arbitrary fixed sequence of positions is claimed.

[T]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TOWERS.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md
[R]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/TRIANGLES.md
[C]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/CAPACITY.md
[E]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2
