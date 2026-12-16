# One pair statistic detects the entire contact time

**PROPOSED, conditional on [Full shift](FULLSHIFT.md), [Replica law](../bridge/REPLICA_LAW.md), and their stated inputs.** A single pair of positions can spend a positive amount of time at equal grade. We give an exact weighted formula for the resulting increase of the meeting probability. Its positivity allows one statistic for each pair to test conditional independence of all the labels on a moving window.

## 1. The pair formula

Retain the notation of Full shift, writing
$$
  d=2-\log_2 3,\qquad N=2R/d,\qquad b=\lim\log_2 J/R\in(0,1),
  \quad n=2q=2\lfloor(\log_2 J)/d\rfloor,
  \quad s_i=\lim(2M_i-\nu_i)/\sqrt N .
$$
As there $y_i(x)=a_i(x+D_i)$, $a_i=3^{M_i}2^{-\nu_i}$. Assume the displayed limits exist and $\max_i\log_2(2+|D_i|)\le\log_2 J+o(R)$. Define for $s\in\mathbb R$ and a standard normal Z,
$$
       K_b(w)=\operatorname{erfc}\!\left(\frac{|w|}{2\sqrt{1-b}}\right),
     \qquad Q_s(b)=\mathbb E K_b(s+\sqrt{2b}\,Z).
$$
When $B\to\infty$, let $p_{ij}$ denote the probability of a common state of the lists from $y_i(x),y_j(x)$ before either first reaches B, with uniform ordinary integer x on the fixed-factor shell. The same results hold for equality of first arrivals, requiring both to exist. For $B=1$ one can instead let $p_{ij}$ be the normalized correlation
$$
       V^{-1}\mathbb E_x[(f(y_i(x))-p)(f(y_j(x))-p)]
$$
for any one fixed bounded real invariant label f with mean p and variance $V>0$ under the mean and diffusive inputs of [Arcsine](ARCSINE.md). Floors are used at real arguments.

On the **full binary period** take the joint paths through n with grades $P_i(v)$ as in Replica law. Write $v_0=\max_i\nu_i$. Let $L_{ij}(v)$ indicate a step on $[v_0,n)$ belonging to a run of at least $\lceil N^{1/10}\rceil$ successive shared parities at equal grade for i and j. Clip the runs to this interval. Define the random measure
$$
       \Gamma_{ij}^{(N)}=N^{-1}\sum_{v=v_0}^{n-1}
                                   L_{ij}(v)\,\delta_{(v-v_0)b/(n-v_0)}.
$$
The choice of the latest entry over the whole finite tuple changes the pairwise limiting results by zero, since the difference from using the two entries alone is $O(\sqrt N)$ steps plus at most one threshold length.

Along any subsequence on which the mean measures converge weakly to $\gamma_{ij}$ we have $0\le d\gamma_{ij}\le dt$ on $[0,b]$ and
$$
    \boxed{\quad
       p_{ij}-Q_{s_i-s_j}(b)\ \longrightarrow           \int_0^b \frac{\sqrt{1-b}}{\pi(1-t)\sqrt{b-t}}\,d\gamma_{ij}(t).
           \quad}                                                            \tag{1}
$$
In particular attaining the independent value for this pair **at one cutoff scale** is equivalent to $\mathbb E\Gamma_{ij}^{(N)}([0,b])\to0$. The same criterion is obtained from any fixed invariant real label of positive variance as above.

## 2. Proof of the weight

The measures are tight and their limits have density at most one by the observation mesh. Along a further subsequence, take the joint continuous martingale limit of [Replica law §3](../bridge/REPLICA_LAW.md) for a single copy, with time linearly rescaled to $[0,b]$. It consists of positions $Z_i$ from $s_i$, with individual bracket rate one. The cumulative marked times converge jointly to their cross brackets $\Gamma_{ij}$ by the block estimate there, with $\mathbb E d\Gamma_{ij}=d\gamma_{ij}$. These brackets are supported on $Z_i=Z_j$ and in fact $d\Gamma_{ij}=\mathbf1_{Z_i=Z_j}\,dt$ by the occupation argument of [Superlinear (5)](SUPERLINEAR.md).

Put $Y=Z_i-Z_j$. Then $d\langle Y\rangle=2(dt-d\Gamma_{ij})$. By [Full shift (7)–(8)](FULLSHIFT.md) the limit of the pair statistic is $\mathbb E K_b(Y(b))$. For $0\le t<b$ use the heat extension
$$
            H(t,y)=\mathbb E K_b(y+\sqrt{2(b-t)}\,Z).
$$
It satisfies $H_t=-H_{yy}$. By Itô's formula up to $b-\epsilon$,
$$
      \mathbb E H(b-\epsilon,Y(b-\epsilon))-H(0,s_i-s_j)
           =-\mathbb E\int_0^{b-\epsilon} H_{yy}(t,0)\,d\Gamma_{ij}(t).
$$
The integral evaluates at zero because the cross bracket is carried there. By the Gaussian angle formula,
$$
 H(t,0)=\frac{2}{\pi}\arcsin\sqrt{\frac{1-b}{1-t}},
 \qquad
            -H_{yy}(t,0)=H_t(t,0)=
                 \frac{\sqrt{1-b}}{\pi(1-t)\sqrt{b-t}}.
$$
The weight is strictly positive and integrable, and $H(t,\cdot)$ tends uniformly to $K_b$ at b by its Lipschitz bound. Sending $\epsilon\downarrow0$ proves (1), which has the same answer on every further subsequence. The stated equivalence follows by compactness of the mean measures. For example the excess is at least $\sqrt{1-b}/(\pi\sqrt b)$ times the limiting total mass, whereas a mass tending to zero has uniformly vanishing weighted integral since every limiting density is bounded by one.

## 3. From all pairs to mutual independence

Assume the independent value is attained for **every pair** of a fixed k. Then for the actual joint law $\mu_x$ in [Full shift (1)](FULLSHIFT.md), for any choice of labels $f_i$ invariant above B, with marginal laws $\mu_{x,i}$,
$$
              \boxed{\qquad
              \mathbb E_x\|\mu_x-\bigotimes_i\mu_{x,i}\|_{\rm TV}=o(1).
                     \qquad}                                              \tag{2}
$$
For this implication the criterion $\mathbb E\Gamma_{ij}^{(N)}([0,b])\to0$ for all pairs suffices directly. There is then no requirement on the statistics $p_{ij}$, the labels' means, or the sizes of their alphabets. In fact this version of (2) requires only the shell comparisons of Full shift §1, with **no size bound on $D_i$** beyond those comparisons.

Indeed the cross brackets of every subsequential limit vanish by nonnegativity. The continuous martingale characterization gives independent Brownian motions from their respective initial positions. Thus the normalized terminal indices under the full-period draw converge jointly to independent normals, and their cell probabilities on any fixed finite rectangular mesh differ by $o(1)$ from those for the product of the marginals. Tails may first be cut at a large fixed K; all boundary hyperplanes have zero limiting mass. Apply [Full shift (3)](FULLSHIFT.md) to replace the actual joint law and its marginals. For the profiles there, round the normalized indices on this mesh of width $\delta$. On both the joint draw and the independent draws the integrated cost in total variation is at most $O_k(\delta)+o(1)$ plus the tails, by Full shift (4) and independence of the center in those draws. On the finite mesh the difference is at most the total variation between the two lists of cell probabilities, regardless of the profiles. Remove the mesh and tails to prove (2). If the initial positions have no limits but are bounded, the criterion on the mean marked times still implies (2) by subsequences.

The comparison concerns conditional independence under a random translation **within** a window. The marginal laws can fluctuate together as its center moves. In particular (2) does not assert unconditional independence at this width.

## 4. Recovering the time profile by varying the cutoff

Fix a sequence of configurations with $J\to\infty$ and $\max_i\log_2(2+|D_i|)\le\log_2 J+o(\log J)$. Keep $n=2\lfloor(\log_2 J)/d\rfloor$ fixed at each stage as the available rank varies. Suppose $(2M_i-\nu_i)/\sqrt n\to u_i$. Replace the normalization of the marked measure by $1/n$ and its time variable by $(v-v_0)/(n-v_0)\in[0,1]$, writing $\eta$ for a subsequential limit of its mean. Here one may choose threshold $\lceil n^{1/10}\rceil$ throughout. Changing the threshold by a bounded factor affects $o(1)$ mean normalized mass, since the expected number of visits to zero in mixed time is $O(\sqrt n)$.

For each fixed $0<b<1$ take $R=(\log_2 J)/b$ and $X=B2^R$ with any $B\to\infty$. Formula (1) gives, on that subsequence,
$$
       \frac{\pi\,[p_{ij}-Q_{\sqrt b(u_i-u_j)}(b)]}{\sqrt{b(1-b)}}
        \longrightarrow
             \int_0^1 \frac{d\eta(v)}{(1-bv)\sqrt{1-v}}.                    \tag{3}
$$
The binary law through n has remained unchanged. The scaling follows by substituting $t=bv$ and $d\gamma_{ij}=b\,d\eta$ under this change. The right side is analytic for $|b|<1$. Its Taylor coefficients are the moments of the finite measure $d\eta(v)/\sqrt{1-v}$, since $d\eta\le dv$. Consequently limiting meeting probabilities for a set of b having an accumulation point in $(0,1)$ determine the mean marked-time measure uniquely, by analytic uniqueness and polynomial approximation. If these probabilities converge on the full sequence at all those b, the mean marked-time measures converge as well. The rescaled comparison has nonnegative Taylor coefficients and imposes simultaneous restrictions across the cutoff family. It does not identify the individual path creating a long hold.
