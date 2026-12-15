# Joint atoms on expanding shortcut tapes

**Proposed written theorem.** This gives an elementary construction on irrational binary inputs, complementing [FIBERS](FIBERS.md) on rational ones. The proof uses one comparison with a truncated binary state for each possible large incoming weight. It does not require trit entropy or a high moment estimate on incoming rows.

Use the shortcut $T$ on $\mathbb Z_2$ and its joint action $\mathcal T$ on $\mathbb Z_2\times\mathbb Z_3$ as in FIBERS. Put $\kappa=\log_3 2$. On continuous tests let $L_{t,d}$ sum over the two legal inverse branches with weights $3^{t(e-d)}$ for bit $e$, where legality of bit 1 requires that the trit target be $2\bmod3$. Write
$$
     \mathcal A_{t,d}=\{(x,z):L_{t,d}^*\mu=\mu
             \text{ for some probability }\mu\text{ with an atom at }(x,z)\}.
$$
The probabilities can depend on the sites. Our main case is $d=\kappa$, the unit eigenvalue in FIBERS. The tape of $x$ is $E_i=T^i x\bmod2$, starting at zero, with $Q_j=\sum_{i<j}E_i$. Prescribing a length-$j$ tape fixes a single binary cell of depth $j$ and conversely.

Let the tape have **any** law such that for a fixed $p_0>1/2$
$$
       \Pr(E_i=1\mid E_0,\ldots,E_{i-1})\ge p_0
                                       \quad\text{almost surely}.           \tag{1}
$$
Then at almost every tape, for almost every trit $z$ under Haar, we have
$$
        (x,z)\in\mathcal A_{t,d}\qquad
            (t>1,\quad \kappa\le d<\liminf_j Q_j/j).                         \tag{2}
$$
In particular a Bernoulli tape of **any** bias $p>\kappa$ works at the unit radius. One can also include the parameter ranges (1) of [MARGINS](MARGINS.md) below $\kappa$ whenever $\liminf Q_j/j>\kappa$, as explained in §4.

For fixed $t>1$ and $\kappa\le d<1$, the set of admissible binary coordinates has Hausdorff dimension exactly $H_2(d)$, with zero Hausdorff measure in that dimension. The same holds in the binary slice of **almost every** fixed trit. The joint set has dimension $1+H_2(d)$ in the maximum of the standard binary and trit metrics.

At the level of **iid geometric gaps**, the coalescence-class methods of [PR 232, DYNAMICS_BOUNDARY §§1–2][B] and [PR 237, SUPERCRITICAL][S] already give related almost-everywhere summability bounds. Here the bias may vary with the entire past. We also use the same tape estimate at many spectral parameters.

[B]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_BOUNDARY.md
[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/SUPERCRITICAL.md

## 1. Overtaking after a binary truncation

Let $\tau_b$ be the first date with $Q_{\tau_b}=b$, including $\tau_0=0$, and $X_b=T^{\tau_b}x$. These dates are finite almost surely by (1). Fix $b,k\ge0$ and an integer $m$. Put
$$
       w=\frac{X_b-[X_b]_{2^k}}{2^k}+m ,
$$
using the least nonnegative residue. Consider the event that, for some $l\ge0$, the first $l$ bits of $w$ have as many ones as the first $k+l$ bits of $X_b$. We claim the probability is at most
$$
                            (2-2p_0)^k .                                    \tag{3}
$$

Expose the tape through $\tau_b+k$, with $r$ ones in the last $k$ places. At that time $Y=T^kX_b$ has the form $3^r w+B$ for an ordinary integer $B$ determined by the exposed information. At comparison step $i$, the corresponding states have the form
$$
                  T^i Y=3^{D_i} T^i w+B_i,
$$
where $D_i$ is the current odd count difference including the initial $r$. The intercept is determined by the exposed bits and is binary integral, also when written with an odd denominator. Thus the bit at $T^i w$ is either the next bit of $Y$ or its complement, with this choice predictable from the past. If they differ, the probability that $D_i$ increases by 1 is at least $p_0$. If they agree it stays fixed. With $\lambda=(1-p_0)/p_0$ the process $\lambda^{D_i}$ stopped on first reaching zero is a nonnegative supermartingale. We may assume $p_0<1$ by decreasing it. The hitting probability is at most $\lambda^r$ by bounded-time stopping and passage to the limit. Iterating (1) on the $k$ exposed bits gives $\mathbb E\lambda^r\le(1-p_0+p_0\lambda)^k$, including after the stopping time $\tau_b$. This proves (3).

Consequently almost surely, **for every fixed bound on $|m|$ and every fixed $\epsilon>0$**, there are only finitely many such triples $(b,k,m)$ with $k\ge\epsilon b$. This follows by summation and a countable choice of integer bounds and positive rational $\epsilon$.

## 2. A largest weight in a finite incoming tree

For a word $W$ of length $l$ with $q$ ones write its forward formula as
$$
                  F_W(u)=\frac{3^q u+C_W}{2^l},
           \qquad H_W=C_W/3^q
                     =\frac13\sum_{i:\,W_i=1}2^i3^{-Q_i(W)} .                \tag{4}
$$
Products in real absolute value will only be taken on explicit rational coefficients. Neither $x$ nor $w$ needs to be a real number.

At a date $J$, take every inverse word $W$ legal into $\mathcal T^J(x,z)$ with $q\le Q_J$. Include the empty word. Write
$$
       b=Q_J-q,\qquad k=J-\tau_b-l,\qquad
       c=2^{J-l}3^{-b}=R_b\,2^k,\qquad R_b=2^{\tau_b}3^{-b}.
$$
Here $k$ can be negative. Let $U$ be the actual tape from $\tau_b$ to $J$, so it has $q$ ones and length $k+l$. Legality is just the congruence $2^{-k}C_U\equiv C_W\bmod 3^q$ by the affine formula, independently of $z$. The binary inverse state is
$$
                      w=2^{-k}X_b+2^{-k}H_U-H_W.                             \tag{5}
$$
The rational intercept belongs to $\mathbb Z[1/2]$ by legality. Since $w$ is binary integral, at fixed $(b,k)$ the possible intercepts differ by integers. In particular for $k\ge0$ the state has the form of §1 for an integer $m$.

Fix a tape satisfying the conclusion of §1 and let $h=\liminf Q_j/j>\kappa$. For any
$$
                       0<\delta<(1-\kappa/h)\ln3
$$
we claim the uniform bound
$$
                         c\le C_\delta(x)e^{-\delta b}.                       \tag{6}
$$
At each $J$ maximize $e^{\delta b}c$ over this incoming family. A maximum exists since there are finitely many $b$ and $c$ decreases geometrically in $l$ at fixed $b$. Follow the maximizing state $w$ forward until date $J$ along $W$. At each position with $i$ preceding ones the weight of the remaining path to $J$ is at most $ce^{-\delta i}$ by maximality, since the new deficit is $b+i$. The same applies on the actual path $U$. By summing these inequalities just at the odd positions, (4) gives
$$
              H_W\le C,\qquad 2^{-k}H_U\le C,
               \qquad C=\frac1{3(1-e^{-\delta})}.
$$
Indeed the starting weights on $W,U$ are $c,R_b$ respectively, and each subsequent weight is its starting weight times $2^i3^{-Q_i}$ with $i$ now the raw position. Thus $|m|\le1+2C$ if $k\ge0$.

If the maxima were unbounded, take a sequence tending to infinity. Since $R_b e^{\delta b}\ll_x e^{-\eta b}$ for some $\eta>0$ by the choice of $\delta$, the corresponding $k$ tend to positive infinity and eventually satisfy $k\ge\epsilon b$ for some fixed $\epsilon>0$. But the tapes $W,U$ already witness the equal odd counts of §1 for bounded $m$. This contradicts (3) and proves (6).

## 3. Counting all the competitors

As $J$ increases, extend each word by the actual new bit on the right. This preserves $b,k,c$ and the inverse point, and embeds each family in the next one. For Haar-almost every $z$ the forward joint path has no repetitions, since different dates give different rational slopes on $z$. We work at such $z$.

Apply (6) to every position on $W,U$ as in §2. At a general vertex this gives
$$
                  H_W,\ 2^{-k}H_U\ll_{x,\delta}e^{-\delta b}/c .
$$
At fixed $b,k$ each distinct vertex has a different intercept in (5). Indeed extend to a common date $J$ where the lengths agree, and equal binary states would prescribe the same word. Hence in the union over all $J$ the number of vertices with given $b,k$ is
$$
                       \ll_{x,\delta} 1+e^{-\delta b}/c .                     \tag{7}
$$
Since $c$ ranges over a dyadic progression bounded above by (6), for all $v>1$
$$
                \sum_{\text{vertices at deficit } b} c^v
                                   \ll_{x,\delta,v} e^{-v\delta b}.          \tag{8}
$$
This counts even the vertices reached after initial even inversions beyond the first equal-odd-count cut in FIBERS.

## 4. From the count to atoms

At parameter $d$ the base weight of the same vertex is
$$
                c_d=3^{d(J-l)-b}
                    =c^{d/\kappa}3^{(d/\kappa-1)b}.
$$
For any $0<d<h$ and $v>\kappa/d$, (8) shows $\sum c_d^v<\infty$ by taking $\delta$ sufficiently close to $(1-\kappa/h)\ln3$. Indeed the exponent per $b$ before multiplication by $v$ tends to $-(1-d/h)\ln3$.

If $\kappa\le d<h$ and $t>1$, choose $1<v<\min(t,2)$. The unrestricted incoming Green sum at a trit $y$,
$$
           G_{t,d}(y)=\sum_{W\ \mathrm{legal\ into}\ y}3^{t(q-dl)},
$$
has finite $v/t$ moment under Haar by [FIBERS (2)](FIBERS.md), decreasing the summands if $d>\kappa$. All deficit-zero endpoints have Haar trit under random $z$ by (5) and the trit-unit slope. Every vertex of the full component outside the union of §3 is reached by further inversions from some deficit-zero endpoint. Thus the total mass with weights $c_d^t$ is at most
$$
          \sum_{b\ge0}\sum_{\text{deficit }b} c_d^t
           +\sum_{\text{deficit }0} c_d^t G_{t,d}(z_{\text{vertex}}).
$$
The last sum has finite $v/t$ moment by subadditivity, without any independence. Normalizing the masses gives the desired probability by the single-site equation in FIBERS. For $d<\kappa$ in the ranges of MARGINS (1), use instead the moment $v/t$ established there, with $vd>\kappa$. This part requires $h>\kappa$ in the present argument.

For simultaneity in (2), the full component is independent of $t,d$, and each weight to power $t$ is exponential in $(t,td)$. Finiteness persists on convex combinations by Hölder. Take a countable dense set of rational parameters including a dense family along $d=\kappa$, then use finite convex combinations in these coordinates. The same argument works on the open range of MARGINS and separately on its straight boundary $d=\theta,\ t>t_*$.

## 5. Dimension

A binary site with an atom in the marginal has its mass bounded above by $3^{t(Q_j-dj)}$ times the marginal mass of $T^j x$. For a nonrepeating orbit the latter tends to zero, so $Q_j-dj\to+\infty$. The eventually periodic exceptions are countable by the tape dictionary. Set $s=H_2(d)>0$. For $d>1/2$ the Bernoulli-$d$ probability of a binary tape cell of length $j$ is exactly
$$
                      2^{-sj}\left(\frac{d}{1-d}\right)^{Q_j-dj}.
$$
Cover nonrepeating sites at the first $j\ge N$ with $Q_j-dj>A$. The resulting disjoint cells have total $s$-cost at most $((1-d)/d)^A$. Letting $N,A$ go to infinity gives zero $s$-measure. Covering the trit factor at comparable scales gives zero joint $(1+s)$-measure as well.

For the lower bound take a countable sequence of Bernoulli biases $p>d$ tending to $d$. The construction gives full product measure for each such bias times Haar, and by Fubini full binary measure at almost every trit for all these biases. The full-measure sets here can be taken measurable by using the explicit countable summability tests. By the law of large numbers the binary cylinder masses at typical points are $2^{-j(H_2(p)+o(1))}$. This yields dimension at least $H_2(p)$ on every full-measure set. Indeed for each smaller exponent restrict to a positive-measure set where the corresponding upper bound on cylinder mass holds uniformly at all sufficiently fine scales, then sum over any cover. Trit cells add one to the same exponent on the product. Sending $p\downarrow d$ finishes the assertions.

**Scope.** The construction covers highly nonuniform parity sources but still concerns almost every sampled tape. Positive ordinary integers are a countable set, and none of these dimension or probability estimates decides an individual positive orbit.
