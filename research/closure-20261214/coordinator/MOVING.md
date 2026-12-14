# Exact total length when every possible landing site is kept separate

**Proposed written theorem, dependent on the estimates below.** Let $T$ be the positive shortcut map, $Q_t$ its odd count, $\gamma=\log_2 3$, $\mu=1-\gamma/2$, and put
$$
              c=\mu^{3/2},\qquad C_*=\frac{2c}{\sqrt\pi}.
$$
Take integers $h\to\infty$. For every $x\ge2^h$ which eventually falls below $2^h$, let $l$ be the first such date, $q=Q_l(x)$ and $y=T^l x$. Put
$$
 z(x)=\log_2 x+\gamma q-l-\log_2 y=\log_2\!\left(\frac{3^q x}{2^l y}\right).
$$
Then $2^{h-1}\le y<2^h$. For each possible y separately take the closure $K_{h,y}$ of these marks. Use open neighborhoods $V_r$ on the real line. For any $r=2^{-n}$ with $n-h\to\infty$,
$$
 \boxed{\displaystyle
   \sqrt{n-h}\sum_{2^{h-1}\le y<2^h}|V_r(K_{h,y})|
                             \longrightarrow C_* .}                \tag{1}
$$
There is no relation required between the two divergent quantities $h$ and $n-h$. In particular the expression uses the **remaining** precision $n-h$, even when $h/n$ tends to one. Every integer y in the sum is attainable by the single step from $2y$. Empty arrivals inside the floor would change the sum by at most $2^{h+1}r$, which is negligible.

The fixed-target asymptotic and its link to the standard basin are already in [CONTENT](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CONTENT.md). We use its method and the following inputs, with their cited hypotheses and dependencies.

* [OCTAVE (1)](https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/OCTAVE.md) gives a second moment for reciprocal numbers of early partners. The elementary short pair bound of [PAIR](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md) suffices for comparing individual shifts.
* Use [COALESCENCE §§1–2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md) for the joint path before contraction and the landing-bin comparison, and [the short common-tape theorem](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md) when the cut is very high. The density calculation uses [MAXWELL §§2–3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md).
* Only the case $h=o(n)$ below uses the fixed-target grid law of MAXWELL and the ordinary distribution of the absolute minimum with total mass one, including the first-minimum cells in [the natural-law discussion](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/TWO_TERMINAL_CORRECTIONS_SMOOTH.md) and [Weaver 175 §§8–9](https://rstation.ai/problems/collatz/papers/175). The individual cell measures for the lower bound can also be obtained by subsequences, as described below.

We first prove (1) for $h/n$ tending to a limit in $(0,1]$. A comparison of the tagged sets at two different levels will settle the remaining case.

## 1. The available clock

Take integer $m>h$ and let $s=m-h\to\infty$ with $h/m$ tending to a limit in $(0,1]$. For v uniform in $[0,1)$ write
$$
  j_k=\lfloor v+\gamma k\rfloor,\quad v_k=\{v+\gamma k\},
       \quad x_k=\lfloor2^{m+v_k}\rfloor .
$$
A path from $x_k$ starts at absolute time $j_k$ with grade k. At its first drop below $2^h$ record
$$
                (y_k,\ j_k+l_k,\ k+q_k).                           \tag{2}
$$
Consider any fixed finite number of integers $k_i$ depending on s with $k_i/\sqrt s\to u_i$. With probability tending to one all these records exist. The centered grades $(k_i+q_{k_i}-s/(2\mu))/\sqrt s$ converge jointly to coalescing Brownian positions starting at $u_i$ with variance rate $1/(4\mu^3)$ at time one. Moreover the probability of **literal equality** of all triples (2) converges to
$$
          \operatorname{erfc}\big(c(\max_i u_i-\min_i u_i)\big).    \tag{3}
$$

Here are the adjustments to the cited results. Subtract the least k and rotate v, restoring the common deterministic grade afterward. Both absolute clocks change by common amounts by the floor addition rule. For $s/m$ tending to a positive number less than one, the raw process
$$
 \frac{G_k(t)-t/2}{\sqrt s},\qquad
     G_k(t)=k+Q_{t-j_k}(x_k),\qquad t=\lfloor s u\rfloor
$$
with constant continuation to the left and interpolation converges through a fixed $u_*>1/\mu$ to coalescing motions started at $\mu u_i$ with variance rate $1/4$. Indeed take $u_*\lim s/m<1/\mu$ and rescale §1 of COALESCENCE. Its simultaneous bound on the difference between the actual state and $2^{m+v-t}3^{G_k(t)}$ is polynomial in s with probability tending to one, as $m=O(s)$ here.

When $s/m\to0$ take the same horizon. All required bits fit on a single short tape. To see this write $2^{m+v}=2^J(w+\theta)$ for $J=\lceil\gamma\max_i k_i\rceil+2$. Split v at the finitely many possible changes of the $j_{k_i}$. On each piece one may replace the low $\lceil s u_*\rceil+2$ bits of w and $\theta$ by independent uniform data with total error $O_d(2^{J+\lceil s u_*\rceil+2-m})$, in integrated mass over the pieces. This follows by complete periods and the variation of $1/(x\log2)$ on the octave, with d the fixed number of arms. At J the arms are exactly $3^{G_k(J)}w+b_k$ with $b_k$ determined by $\theta$ and the fixed dates and of log size $O(1+J+\max k_i)$. The first $J-j_k$ parities are marginally fair as in (4) of COALESCENCE. Hence $(G_k(J)-J/2)/\sqrt s\to\mu u_i$ in probability, also controlling the short initial path by maximal concentration. Conditional on the fractional data, apply the short common-tape theorem by its sequence formulation. The same polynomial error bound follows directly by the square-root moment contraction of the offsets on each single tape, including an initial rounding error of size at most one, and a union bound over $O(s)$ dates. Alternatively each $v_k$ is uniform and hence each initial integer on the octave has weight $O(2^{-m})$.

Since $h\gg s$ (or $h/s\to\infty$), the polynomial error is negligible beside the floor. The first crossing time divided by s tends to $1/\mu$ by the path estimate and tightness. At that time the true state is in $[2^{h-1},2^h)$, so $t=s+\gamma G_k(t)+O(1)$. Substitution gives the asserted grade law. Exact equality has limiting upper bound (3) by the closed diagonal and the two-extreme reflection formula.

For the lower bound use an earlier auxiliary crossing of the **linear part** at height $2^{h+\lfloor\epsilon s\rfloor}$, with fixed small $\epsilon>0$. In the case $s/m\to0$ it suffices to use the short-tape probability of actual common fusion by absolute time $(1-2\epsilon)s/\mu$, which tends to the Brownian probability at $1-2\epsilon$ by the hitting-time assertion for the two outer arms and coalescing order in the limit. For clarity, for more than two arms one can instead use the bin argument below, or use joint pair equality: every pair in a fixed finite list has the Brownian limiting probability of actual meeting by that time and every such meeting implies equality of the limiting positions. A subsequential joint limit of positions and indicators must therefore identify every indicator with the corresponding equality almost surely. In this application the physical equality is also grade equality except on a negligible set, by distinct affine slopes in the unread quotient (or by the polynomial offset bound at these exponentially high states).

In the case $s/m$ tends to a positive number less than one, apply (5)–(6) of COALESCENCE to this higher floor. The auxiliary logarithmic height divided by m now tends to a constant in $(0,1)$, possibly larger than $1/4$. Here are details on using that argument for these parameters. The crossing time is inside the precritical range by a fixed margin. The grade-bin comparison uses conditioning on original cells of length $2^{m-N-\sqrt m}$ where $N=h+\lfloor\epsilon s\rfloor$. The comparison at the boundary is the mean conditional statement of COALESCENCE §1: truncate the process at any strictly earlier fixed time, use the uniform interval version there and then let the time loss tend to zero by unconditional tightness. This works for $N/m$ converging to any fixed number in $(0,1)$. Bins of centered grade width $\eta\sqrt{s}$ in a fixed large box have conditional probabilities converging in mean to the Brownian ones. Bring the candidate states in a bin to their latest common date. Their grade range and log offset bounds are $O(\eta\sqrt s+\log s)$ by the formula for $Y(g,v)$ there. In place of the $N/3$ further dates used in (6), allow only $\lfloor\epsilon s/4\rfloor$ dates. The needed bits fit since $N\ge\epsilon s$ and the anchor in that proof has size $2^{N-O(\eta\sqrt s+1)}$. The same mixed-family estimate costs $O(\eta/\sqrt\epsilon)+o(1)$ per selected bin, by the conditional bin calculation there. No candidate in that bin can have reached the true floor during the comparison, by the halving bound and the height room $\epsilon s-O(\eta\sqrt s+\log s)$. Before its auxiliary crossing the linear part already stays above the true floor, allowing the polynomial errors. Thus one successful bin containing all arms implies literal equality of (2). Let the box grow, the bin width tend to zero and then $\epsilon\downarrow0$. Brownian equality at time $1-\epsilon$ tends to the probability in (3). This proves the lower bound.
## 2. Multiplicity on the octave, including both clocks and the site

For each integer $|d|\le O(\log s)$ use the following map into the disjoint union of real lines indexed by $2^{h-1}\le y<2^h$. Take $x=\lfloor2^{m+v}\rfloor+d$. On a hit of the floor set
$$
     P_d(v)=(y,\ m+v+\gamma q(x)-l(x)-\log_2 y).
$$
Write $E_d$ for its image, $D_d$ for its multiplicity. Each piece is a translation, so the pushforward density is $D_d$ with respect to summed Lebesgue measure. Throughout we can discard finitely many endpoints at any fixed m.

At $d=0$, the preimages of $P_0(v)$ are exactly the $v_k$ whose records (2) agree with the one at $k=0$. Indeed equal real coordinates in the same copy imply
$v'-v=\gamma(q(x)-q(x'))+l(x')-l(x)$, giving precisely the test by taking fractional and integer parts. The k's are distinct in this enumeration by irrationality. Count just $|k|\le A\sqrt s$ and denote this number by $D^*_A(v)$, zero on a miss. For each fixed integer $p\ge1$, (3) and expansion of the p-th power give
$$
 \lim\mathbb E[(D^*_A/\sqrt s)^p]=
   \int_{[-A,A]^p}\operatorname{erfc}\big(
    c(\max(0,t_1,\ldots,t_p)-\min(0,t_1,\ldots,t_p))\big)\,dt .
$$
The sequence version in §1 makes the Riemann sum limit uniform on this fixed compact box. These moments give convergence in distribution by boundedness, with limit $M_A=\min(L,A)+\min(R,A)$ for nonnegative random variables having joint upper tail $\operatorname{erfc}(c(l+r))$. Indeed expansion of the power of the truncated length gives exactly that integral. As $A\to\infty$,
$$
   M_A\uparrow M=L+R,\qquad
    \mathcal L(M)(du)=\frac{4c^3}{\sqrt\pi}u^2 e^{-c^2u^2}\,du,\qquad
                \mathbb E M^{-1}=C_* .                            \tag{4}
$$

We need a bound for small multiplicities. Take $M_0=\lfloor s/2\rfloor$ and run the reciprocal-partner test OCTAVE (1) at parameter $M_0$, so $|k|\le\lceil\sqrt{M_0}\rceil$ and the time is $\lfloor M_0/3\rfloor$. Use precisely the same dates, k's and shift d but on our original octave m. Before the deadline all offered paths are above $2^h$ by the halving bound. Each counted partner gives a preimage, including for $d\ne0$.

Here is why the moment bound transfers even though the octave has changed. Split v at the $O(\sqrt{M_0}+1)$ breakpoints of the dates $j_k$. On each piece, view the test at octave b as a function of the real variable $X=2^{b+v}$. It is the same function for both b, and is periodic in X with period $2^{\lfloor M_0/3\rfloor+O(\sqrt{M_0})}$, taking a sufficiently large integer exponent. For negative k include also a factor $3^{\lceil\sqrt{M_0}\rceil}$ in that period to clear all denominators. Indeed each input is $\lfloor3^k 2^{-j_k}X\rfloor+d$ and one needs its low $\lfloor M_0/3\rfloor-j_k$ bits. Equality of states at equal effective grade is unchanged by the shifts, since the changes in the terminal states agree exactly. The expectation of the squared normalized reciprocal differs from the period mean on each piece, weighted by its v-length, by at most a fixed polynomial in $M_0$ times the period over $2^b$. This follows by integrating against $1/(X\log2)$ and using the trivial bound $O(M_0)$ on the squared reciprocal. The total error is exponentially small at $b=M_0$ and at $b=m$. Thus
$$
    \sup_{m,d}\int_{\rm hits}
        \left(\frac{\sqrt s}{D_d(P_d(v))}\right)^2dv<\infty .        \tag{5}
$$
At $d=0$ this also holds when the denominator is $D^*_A$ for $A\ge2$.

It follows that $\limsup\sqrt s\, |E_0|\le C_*$, by writing this area as the integral of the normalized reciprocal over the hit domain, comparing with $D^*_A$, using (5), then letting A grow in (4). For the matching lower bound restrict the input to hits with
$$
                    |q(x)-s/(2\mu)|\le A\sqrt s/2 .
$$
On this domain every preimage **in the domain** is counted by $D^*_A$. Its image length is therefore at least the integral of $1/D^*_A$ there. The discarded probability tends to zero in the iterated limit by §1, with its contribution to the normalized integral controlled by Cauchy–Schwarz and (5). Hence
$$
                       \sqrt s\,|E_0|\longrightarrow C_* .          \tag{6}
$$
No integrability or rate is needed for the remaining duration of a trajectory after reaching the floor.

For any fixed B we also have
$$
   \sqrt s\,\left|\bigcup_{|d|\le B\log s}E_d\ \setminus E_0\right|
                      \longrightarrow0 .                          \tag{7}
$$
If an input produces a point in $E_d\setminus E_0$, the unshifted and shifted paths did not join with equal counts by $\lfloor s/6\rfloor$. The initial low bits are sampled with bounded density relative to uniform. PAIR gives probability $O((1+\sqrt{|d|})/\sqrt s)$, since neither arm could have reached the floor. Integrate over the **full** preimage under $P_d$ of this difference and use (5). The resulting $O((1+\sqrt{|d|})^{1/2}s^{-1/4})$ bound on scaled length can be summed over the indicated shifts.

## 3. Covering all the actual marks

Let $D=n-h$ and take $m=\lceil n+4\log_2 D\rceil$ first. On this octave each point of $E_0$ is within $O(2^{-m})<r$ of the actual mark in the same copy. Since $s/D\to1$, (6) proves the lower bound in (1).

For the upper bound take $m=\lfloor n-4\log_2 D\rfloor$. The total neighborhood length for starts below $2^{m+1}$ is $O(2^m r)=o(1/\sqrt D)$. Use the high-source argument of CONTENT §3 with $j-h$ in place of j for all costs depending on the number of bits. In detail, at octave $j>m$ call u bad if it does not drop below $2^j$ within $\lceil B_0\log(j-h)\rceil$ steps, where $B_0$ is sufficiently large. The proportion is $O((j-h)^{-6})$ by the parity bijection and binomial tail. On a good block take all steps to the drop, of total log cost $O(2^{-j}\log(j-h))$. This uses the bound on each individual cost before the drop. One lands in octave $j-1$. On a bad site take just one step. Group each bad step with all immediately preceding consecutive good blocks, whose octave indices decrease strictly. The group cost at a bad site u in octave j is at most $C 2^{-j}\log(j-h)$. The final consecutive good blocks down to octave m cost at most $C2^{-m}\log s$.

Set $H=10 C2^{-m}\log s$. For any point z within r of a finite mark in copy y, take the corresponding path down to octave m. If this part costs more than H, the groups ending in bad sites through the first crossing of cumulative cost $H/2$ account for cost at least $2H/5$, and their bad-site marks are within $2H$ of z. Each site has just one continuation to the floor and occurs at most once on this path. Charging $C2^{-j}\log(j-h)$ on the interval of radius $2H$ at each such bad-site mark and integrating over **all copies** bounds the exceptional length by
$$
          O\!\left(\sum_{j>m}(j-h)^{-6}\log(j-h)\right)
                                  =o(D^{-1/2}).
$$
Otherwise a site w of octave m has the same y and $|z-z(w)|\le2H$. Set $v=z+\log_2 y-m-\gamma q(w)+l(w)$. If $0\le v<1$ this gives z exactly in some $E_d$ with $|d|=O(\log s)$. Outside that interval w is within $O(\log s)$ integers of an octave endpoint, costing $O(H\log s)$ in total since each such w uses just one copy. Now (6) and (7) give the upper bound. The open neighborhood of the closure is unchanged. This proves (1) for $h/n$ tending to any limit in $(0,1]$.
## 4. Slowly growing floors and arbitrary stopping rules

Write $W_h(r)$ for the sum in (1). If $h<b$ then
$$
                    W_h(r)\le W_b(r)+2^{b+1}r .                    \tag{8}
$$
Indeed, for starts at least $2^b$ the first drop below $2^b$ must precede or coincide with the first drop below $2^h$. Each copy at the larger level has a unique continuation, if any, so it supplies marks in only one copy at the lower level by a fixed translation. The remaining starts are charged individually. Finite unions allow taking closures.

If $h=o(n)$, take $b=\lfloor\epsilon n\rfloor$ with fixed $0<\epsilon<1$. Equation (8) and the case already proved give a limsup for $\sqrt{n-h}\,W_h(r)$ at most $C_*/\sqrt{1-\epsilon}$. Let $\epsilon\downarrow0$.

For a lower bound fix a finite list of absolute minima a. Let $F_a$ be the compact set of marks $\log_2 U$ up to the first visit to a by starts having that minimum. Its r-neighborhood has
$$
             \liminf\sqrt n\,|V_r(F_a)|\ge C_* p_a,              \tag{9}
$$
where $p_a$ is the ordinary density of this minimum. Indeed the unnormalized limiting first-visit measure at a, translated by $-\log_2 a$, assigns $F_a$ mass at least $p_a$ by the closed-set inequality, since every such start has its mark there. In the moving grid of mesh r retain just the cells meeting $F_a$ and use the integral of the normalized reciprocal **full** cell mass over $F_a$. This is bounded above by $\sqrt n$ times the total length of those cells, lying within $V_r(F_a)$ up to endpoints. The grid Maxwell limit at first visits, valid also after restricting the sampling measure to a fixed Borel set, gives (9) by truncation and (4). A minimum divisible by three has zero density, since only initial even halvings can lead there. 

Once $2^{h-1}$ exceeds the list, each tagged copy at the h-floor has just one possible absolute minimum for any start producing it. Its continuation to that minimum gives a fixed translation. Thus $\sum_a |V_r(F_a)|\le W_h(r)+2^{h+1}r$ for the list. Let the list exhaust the minima, using $\sum_a p_a=1$. This proves the remaining lower bound. Subsequences now give (1) without a ratio assumption.

For a further consequence let S range over **all** subsets of positive integers. Stop at the first visit to S, using the whole path on a miss if the path is simple and omitting other misses. Let $F(S)$ be the closure of the base-two log products, with the same convention as above. Then
$$
 \boxed{\displaystyle
       \lim_{r\downarrow0}\sqrt{\log_2(1/r)}
                             \ \sup_S|V_r(F(S))|= C_* .}          \tag{10}
$$
In fact a single set attains the limiting constant, namely S the set of possible absolute minima. For the upper bound take $h=\lfloor\sqrt n\rfloor$. Marks with every departure at least $2^h$ have magnitude $O(2^{-\delta h})$ by [elementary packing](ENVELOPE.md#elementary-packing). Starts below $2^h$ contribute at most $2^{h+1}r$. Every remaining mark is a translate of its h-floor mark, one translation for each copy in (1), since the continuation is fixed. This proves the upper bound uniformly in S, even if S changes with r.

For the lower bound at the first absolute minimum use the limiting measures restricted to each minimum cell, dominated by the corresponding translated first-visit measures. One can obtain these restrictions by a common subsequence of the finite ordinary cell measures on compact mark space. They have masses $p_a$ and support in $F_a$. They are pairwise mutually singular. Indeed for distinct odd ternary units $a,b$ the ratio $b/a$ lies outside $2^{\mathbf Z}3^{\mathbf Z}$, so this follows from [NONRESONANCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/NONRESONANCE.md) on the unnormalized residuals. For a periodic target the first-visit law decomposes over the first nonperiodic unit on the inverse path. Each resulting log residual is a translate by the logarithm of an element of $2^{\mathbf Z}3^{\mathbf Z}$ of a nonperiodic first-visit law or a restriction thereof. This follows also on ordinary integers by cutting at the last nonperiodic odd site before cycle entry. The cycle entry sites are countable and the first-hit inverse probability has full mass on these pieces, as in the cited first-minimum law. Concretely, for a periodic minimum a, inverse paths for the minimum cell make less than a full lap and must exit the cycle by then. To see directly that there is no lost mass in this decomposition, take any sequence of such last nonperiodic sites w tending to infinity. The minimum of the trajectory up to and including w also tends to infinity. Otherwise a fixed bounded integer, on its way to the given cycle, would have arbitrarily large values before entering it. By simple-path packing the log cost up through the departure from w tends to zero. The remaining simple cycle segment to the minimum has just finitely many possible costs. Lost mass would therefore be concentrated on finitely many points, impossible since the full first-visit law is nonatomic by MAXWELL. Sources with no nonperiodic odd site before entry have zero density. For each fixed w divisible by three there is also zero precursor density. For a fixed unit w, the contribution along any subsequence is dominated by the translated first-visit measure at w, by restricting ordinary inputs before passing to that subsequence. This gives the required countable domination.

For any finite list choose disjoint compact subsets of the $F_a$ carrying all but an arbitrarily small amount of each corresponding restricted mass. Apply the grid argument of (9) on these subsets, whose neighborhoods are disjoint for small r. Sum and exhaust the mass. This proves (10). The same proof gives weak convergence of the scaled neighborhood measures to $C_*$ times the minimum-mark law. In particular, (10) does not distinguish a single basin from many basins by the total size of this unlabelled set.

## Interpretation

A floor of height $2^h$ uses h bits of real precision merely to see typical corrections. The remaining $n-h$ enter both the variance of the aligned clocks and the multiplicity of the real image. The estimates concern all possible starts and actual first hits, even if some arrivals are delayed arbitrarily. They do not identify the fate of a particular tagged copy. Any use to prove Collatz still needs a restriction on how these copies can be joined by the subsequent ordinary dynamics.
