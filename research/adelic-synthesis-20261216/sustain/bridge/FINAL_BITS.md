# Exact integer counts and a final segment of parity bits

**PROPOSED, conditional only on the two binary estimates of [Two groups §1](../dual/TWOGROUP.md), via [Replica law](REPLICA_LAW.md).** The result concerns total variation, including on a growing alphabet. To make this stronger comparison we allow a positive proportional margin in the precision of the lower observations. No trit mixing assumption is used. For a different single-coordinate interval result with a rate and congruence restrictions see [Lean Assurance Lab 355, C1355](https://rstation.ai/problems/collatz/papers/355), discussed in [Ordinary §3](ORDINARY.md).

## 1. The joint observation

Keep the notation of Replica law. Thus $X=B2^R$, $B\ge1$, $d=2-\log_2 3$, $\lambda=d/2$, $N=R/\lambda$, real x is uniform on a fixed-factor interval of size X, and a fixed number of comparable launches have the form
$$
     Y_i=\lfloor 3^{M_i}2^{-\nu_i}(x+D_i)\rfloor,\quad
     |M_i|+|\nu_i|=O(\sqrt N),\quad |\nu_i-M_i\log_2 3|=O(1).
$$
The calendar at date v on arm i has state $Z_i(v)=T^{v-\nu_i}Y_i$ and grade $P_i(v)=M_i+p_i(v-\nu_i)$.

Fix $0<r<1$, an integer date n with $n/N\to r$, and positive $\kappa,\delta$ such that
$$
      2\kappa<r,\qquad
      3\kappa<\lambda(1-r),\qquad
      3\kappa<\delta .
$$
Observe the integer array $\mathcal D$ consisting of all of the following data.

* For every integer $n-\lfloor\kappa N\rfloor\le v\le n$, all exact grades $P_i(v)$, equivalently the grades at the beginning and all subsequent departure bits.
* At each such date and for each pair, order the two arms by their current grades and record the integer
$$
                 Z_H(v)-3^{P_H(v)-P_L(v)}Z_L(v),
$$
  using a fixed index order in a tie.
* For every arm the residue $Z_i(n)\bmod 2^{\lfloor\kappa N\rfloor}$. This also specifies another $\lfloor\kappa N\rfloor$ future parities.

Write $\mathcal B_{\rm end}$ for its full binary-period law. In the coordinate $y=3^{M_*}2^{-\nu_*}x$ of Replica law it suffices to use a period of length $2^{n+\lfloor\kappa N\rfloor-\nu_*}$. In fact the shift by this period preserves all the parities through the specified time. At any common date v it translates the endpoints by $3^{P_i(v)-M_*}2^{n+\lfloor\kappa N\rfloor-v}$, preserving every recorded relative intercept.

Observe also any fixed finite list $\mathcal A$ of floors $\lfloor b_jx+c_j\rfloor$ with
$$
                    |b_j|\le 2^{-\lambda n-\delta N} .
$$
Then
$$
 \boxed{\qquad
     \left\|\mathcal L_x(\mathcal D,\mathcal A)
          -\mathcal B_{\rm end}\otimes\mathcal L_x(\mathcal A)
                         \right\|_{\rm TV}=o(1).
       \qquad}                                                    \tag{1}
$$
This includes the empty list, in which case the $\delta$ constraint can be dropped. It also holds for uniform integer x on the indicated source interval. In particular each individual count has the fair binomial law up to total variation $o(1)$, jointly with a final parity segment, with the exact dependence between this count and the included parities. The count of all k arms is compared to **one shared** binary source.

## 2. The last complete period

Choose the last internal cut q even, $q=n-2\kappa N+O(1)$. At this cut insert the finite lower grid of [Replica law §6](REPLICA_LAW.md). For any fixed choice of its indices l, arm i has new launch
$$
           \lfloor 2^{-\lambda q+[l]_d}(x+D_i)\rfloor,\qquad
           [l]_d=l-d\lfloor l/d\rfloor ,
$$
and absolute initial grade $q/2+\lfloor l/d\rfloor$ and date $q+2\lfloor l/d\rfloor-l$. On the rebased variable $x'=2^{-\lambda q}x$ write $X'=2^{-\lambda q}X$. The remaining grades and dates are rebased by subtracting $q/2,q$. The requested array formed from these new launches is periodic in $x'$ with period of size
$$
               2^{n-q+\lfloor\kappa N\rfloor+O_K(\sqrt N)}
                           =2^{3\kappa N+o(N)} ,                \tag{2}
$$
where K bounds the normalized mesh positions. Add the known starting grade shift back to the recorded grades. The period fits in the new source interval with exponential margin by $3\kappa<\lambda(1-r)$. Each floor of $\mathcal A$ now has slope at most $2^{-\lambda(n-q)-\delta N}$. For **any** test of the array and $\mathcal A$ bounded by one, partition the interval at all discontinuities of those floors. On each part integrate whole periods plus at most two end pieces. The relative error in replacing the array law by one independent full period therefore costs at most a constant times
$$
       2^{3\kappa N+o(N)}
           \left((X')^{-1}+2^{-\lambda(n-q)-\delta N}\right)=o(1). \tag{3}
$$
The test can inspect the unscaled count values and all recorded bits without any continuity requirement.

## 3. The preceding cuts

We justify that the replacement in §2 gives exactly the law claimed in (1). Subdivide $[0,q]$ into a fixed number of pieces with even endpoints, each of positive limiting length in N units and shorter than one quarter of the remaining log height above B at its start. Use [Replica law §6](REPLICA_LAW.md) successively on the original shell and on each selected lower shell, as follows.

At the first cut, select the finite mesh of lower starts by the normalized grades at that cut, with mesh width $\eta$ and bound K. Keep a positive proportion of N further dates, ending strictly before the next cut, to obtain actual counted mergers between all original and selected arms. At the last cut q, require this allowance to be less than $\kappa N/2$. Every test in $\mathcal D$ begins later. The bound of Replica law (11) is $O(\eta)+\epsilon_K+o_{K,\eta}(1)$ for failure, with $\epsilon_K\to0$ by the marginal tails. Thus the entire observed array is unchanged by the successful replacements. For a fixed choice of mesh indices, a test of the resulting array and $\mathcal A$ depends only on the floors giving the lower starts and the entries of $\mathcal A$. These floors meet the slope requirement of Replica law (1) at that cut. Use that result with the rectangle determining the selection, approximating its indicator as in Replica law §5. This factors out a deterministic selection probability without conditioning the trajectory on the selected rectangle. The error is uniform in the test of the array and $\mathcal A$ since only the rectangle needs approximation.

Iterating gives a finite mixture of final lower tests with deterministic weights. At each cut the displacements in the rebased coordinate are just multiplied by the accumulated common factor. All earlier date and grade shifts are known. The error can be made arbitrarily small by first fixing the grids so the tail and merger errors summed over cuts are small, then sending N to infinity. One may choose the grids in order from earlier to later, with finitely many possible earlier choices at each stage. The normalized initial grades on each later shell remain bounded for fixed earlier grids. The selection probabilities sum to one at each stage, and for each fixed grid only a finite number of factorization errors is used. All periods in the last step therefore satisfy (2).

After applying (3), the resulting approximation to the joint law is a deterministic mixture of the final full-period laws, times the marginal law of $\mathcal A$. To identify the mixture, use the same frozen grids and start instead on the shell of height $2^{10N}X$, increasing B by the same factor and leaving the original $D_i$ and coefficients unchanged. Use no lower observations on that shell. Every selection weight is identical since each is computed on a full binary period, with the same rebased displacements. The final full periods are likewise identical. On this enlarged initial shell the law of $\mathcal D$ is already $\mathcal B_{\rm end}$ up to exponentially small total variation. The comparison on this shell therefore identifies the mixture with $\mathcal B_{\rm end}$ to within the same arbitrarily small error for every test. This proves (1).

Finally replacing real x by its floor changes each launch by one of boundedly many integers. As in Replica law §1 all these changes give counted mergers with probability $1-o(1)$ well before the first observed date, using the single-pair estimate on the initial complete periods. The observed floors $\mathcal A$ change with probability $o(1)$ as well. This proves the integer version.

### Two consequences

The error in (1) equals the mean total variation distance of the conditional array law given $\mathcal A$ from its full-period law. For example one can condition on the source cell of width $2^{\lambda n+\delta N}$, with any fixed displacement of the grid. This is an average over cells.

The event that two trajectories have achieved agreement of **grades and values at a common calendar date** by n is detected by the terminal grades and the recorded intercept. Such agreement persists after the common date. Thus even for displacements comparable with X, this synchronized event has its full-period probability up to $o(1)$ throughout the subcritical range $n/N\to r<1$. This event differs from a meeting before a height cutoff, for which [Landing levels](LANDING_LEVELS.md) uses the two free arrival dates.

