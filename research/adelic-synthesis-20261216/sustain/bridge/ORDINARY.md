# The ordinary label pattern seen from a disagreement

**PROPOSED, conditional on the binary pair bound (P) and [lean_assurance_lab, paper 355, C1355 and C1357](https://rstation.ai/problems/collatz/papers/355).** We take those inputs as stated without independent certification. The comparison below adapts that paper's C1358 proof for a fixed pair. Its small initial time, lower grid and count of changes are essential here. We use **one** rare prefix event for a whole pattern, even for distant shifts. This permits uniformity in growing shifts and in tests of the low binary digits. The result applies to a stopping label such as visiting 5 and gives no exclusion of escape or nontrivial cycles.

## 1. A cut of the odd counts

Let $f$ be a Boolean function on positive integers with natural density $\rho$ of ones, invariant under the shortcut $T$ at all sufficiently large integers. Put
$$
       \alpha=\log_2 3,\qquad d=2-\alpha,\qquad
       \lambda=d/2,\qquad L=\log_2 Y,\qquad
       c_f=\sqrt{2d/\pi}\,\rho(1-\rho).
$$
Fix an integer $b\ge2$ and shifts $h_0=0,h_1=1,h_2,\dots,h_{b-1}$, which may vary with $Y$. Let $X$ be binary Haar and $p_n$ count odd departures in the first $n$ steps. For a pattern $\omega\in\{0,1\}^b$ with $\omega_0\ne\omega_1$ and real positions $z_i$ put
$$
      D_\omega(z)=
          \big(\min_{\omega_i=1}z_i-\max_{\omega_i=0}z_i\big)_+,
      \qquad C_\omega=D_\omega+D_{1-\omega}.
$$
Thus $C_\omega$ is the length of the set of thresholds which cut the positions into the prescribed two classes in either order. For a test $\psi$ of $X\bmod 2^k$, $|\psi|\le1$, put
$$
   \mathcal Q_\omega(\psi;h)=
       \lim_{n\to\infty}\mathbb E\,
       \psi(X) C_\omega\big((p_n(X+h_i))_{i<b}\big).             \tag{1}
$$
The limit is taken for each given finite list and test. It exists by §2. Write the same test on ordinary integers as $\psi(x)$.

For $k=o(L)$ and $\log(2+\max_i|h_i|)=o(L)$, uniformly in the test and shifts subject to these bounds,
$$
 \boxed{\quad
   \frac{\sqrt L}{Y}
    \sum_{Y\le x<2Y}\psi(x)
      \mathbf1_{(f(x+h_i))_{i<b}=\omega}
        = c_f\,\mathcal Q_\omega(\psi;h)+o(1) .
 \quad}                                                        \tag{2}
$$
One may even take the $h_i$ for $i\ge2$ to be functions of the low $v=o(\sqrt L)$ bits of the **unshifted** input, with the same size bound on all their values. In (1) use $X$ to choose them, and in (2) use $x$. Uniformity means that for any prescribed bounds of the indicated orders the supremum of the error tends to zero. There is no rate uniform in $f$.

For $0<\rho<1$ this describes in total variation the joint law of the low $k$ bits and the labels conditional on $f(x)\ne f(x+1)$. Divide the right side without $c_f$ by $2A(1)$, where $A(1)=\lim_n\mathbb E|p_n(X+1)-p_n(X)|$ as in [Gradient](GRADIENT.md). Indeed the sum of the $C_\omega$ over the tested patterns is twice the absolute first gap. One can sample the limiting law by biasing finite Haar prefixes by this gap, choosing a threshold uniformly in the gap, and choosing either orientation with probability $1/2$, then taking the limit on the observations. The low bits themselves have the corresponding biased law.

## 2. Stability of the cut after a long prefix

Write $P_n=(p_n(X+h_i))_{i<b}$. Let $S_n$ mean failure of counted merger by date $n$ for $X,X+1$. Counted merger means that the odd counts and states agree, so both continue to agree. Recall $\Pr(S_n)\ll n^{-1/2}$ by (P) of Gradient. For $k\le n$, $v\le\sqrt n$ and $\max_i|h_i|\le2^{\lambda n/2}$ we claim
$$
     \sup_{j\ge n}\left|
       \mathbb E\,\psi(X)[C_\omega(P_j)-C_\omega(P_n)]\right|
                    \ll_b n^{-1/4}\sqrt{\log(2+n)}.             \tag{3}
$$
Constants can be enlarged at small $n$.

First, for a difference $G_u$ of any two coordinates at date $u$,
$$
   0\le\mathbb E\mathbf1_{S_n}(|G_j|-|G_n|)
                    \ll\sqrt{\Pr(S_n)\log(2+n)} .               \tag{4}
$$
For fixed shifts this is [Gradient (6)](GRADIENT.md), translating the Haar variable to either start. We give details for the adaptive case. After the first $v$ bits all offsets are known and each arm's subsequent parity bits separately are fresh and fair. Write $T^u Z=M_u Z+R_u$ at each of the two starts $Z$, with $M_u=3^{p_u(Z)}2^{-u}$. For $u\ge n$,
$$
   \mathbb E\sqrt{R_u}\ll1,\qquad
   \mathbb E\log(1+2^{1+\lambda n/2}M_u)\ll e^{-c u}.
$$
For the first bound the initial offset $\exp(O(v))$ is multiplied in expected square root by $\beta^{u-v}$, with $\beta=(1+\sqrt3)/(2\sqrt2)<1$, and the subsequent affine offset has bounded half moment. For the second, outside an exponentially small binomial tail the logarithm's second term inside the parentheses is exponentially small, while the logarithm is always $O(u)$.

Let $J$ be the first $u\ge n$ with $G_u=0$. The grade gap at $v$ is at most $v$, and the relative affine intercept in (P) has log size $O(n)$ from the shift bound and the first $v$ steps. Hence by (P) from $v$,
$\Pr(J>u)\ll\sqrt{n/u}$ for $u\ge n$. At $J$ the two multipliers agree and the integer state difference $c_J$ is the initial difference times this common gain plus the difference of the offsets. Consequently $\mathbb E\log(2+|c_J|)\ll\log(2+n)$. For the offsets use the bounded half moment of their supremum divided at each date $u\ge n$ by $(1+u)^4$ and the bound on $\mathbb E\log(1+J)$. For the gain sum the preceding exponential estimate. Until this first tie the stopped absolute gap is a martingale. At the tie the expected later absolute gap is at most $A(c_J)\ll\sqrt{\log(2+|c_J|)}$ by Gradient §2. Cauchy–Schwarz on $S_n$ proves (4).

Now sort the positions at $n$, breaking ties by index. For each pair in that order its expected reversed distance at $j$, on $S_n$, is half the left side of (4), by the signed martingale identity. When the order is preserved, $D_\omega$ is either identically zero or the difference across a particular adjacent edge in this order. Use that same linear function of the positions at $j$, even when they change order. Its error is bounded by four times the sum of the reversed distances. Indeed replacing each position in the prescribed order by the maximum up to that place makes the list ordered, and changes every coordinate by at most that sum. Both functions are $2$-Lipschitz in the maximum norm. The linear function has unchanged conditional mean, and outside $S_n$ the tested cuts vanish at both dates. Applying (4) and the same argument for $1-\omega$ proves (3), hence existence in (1). This step uses the small probability of $S_n$ also on pairs with a large direct separation.

## 3. The low bits and the later positions

We describe the transfer to ordinary integers, keeping the normalizations of C1358 explicit. Fix $0<s<1/100$ and set
$$
       N=\lfloor L/d\rfloor,\quad Q=\lfloor sN\rfloor,\quad
       r=\lfloor sN/10^6\rfloor,\quad l=N-Q.
$$
Take $T_0$ uniform real on $[Y,2Y)$, $x=\lfloor T_0\rfloor$, $U=2^{-dN}T_0$. Rounding the two ends costs $O(1/Y)$ in probability. Use $P_j$ also for the vector of counts on ordinary starts $x+h_i$. Set
$$
 V=\frac{P_{2r}-r}{\sqrt N},\qquad
 Z=\frac{P_{2Q}-Q}{\sqrt N},\qquad
 d\Lambda_N=\sqrt N\,\mathbf1_{S_{2r}}\,d\Pr ,
$$
subtracting the scalar in every coordinate. All paths are large through $2r$ since $Tz\ge z/2$ on positive integers. Thus the target event in (2) requires $S_{2r}$. Observations on the low $2Q$ bits are Haar up to exponentially small error by counting full periods, since $2Q<dN$ by a linear margin. For fixed $s$ and large $N$,
$$
   \|\Lambda_N\|\ll s^{-1/2},\qquad
   \int(\|V\|^2+\|Z\|^2)\,d\Lambda_N\ll_b\sqrt s,\qquad
   \int\psi(x) C_\omega(V)\,d\Lambda_N
            =\mathcal Q_\omega(\psi;h)+o(1).                    \tag{5}
$$
For the middle estimate, in the binary experiment start the centered count martingale of any one arm at date $v$ with value zero, and stop it at the first pair's merger or $2r$, keeping the process zero if already merged at $v$. Its variance is bounded by $\sum_{u<2r}\Pr(S_u)\ll\sqrt r$. The initial $v$ bits cost $O(v^2\Pr(S_{2r}))=o_s(\sqrt N)$ in the second moment on $S_{2r}$. From $2r$ to $2Q$ the centered increment costs $O(Q\Pr(S_{2r}))$. The last estimate in (5) follows by homogeneity from (3), since for fixed $s$ the hypotheses there hold eventually.

Pass to a subsequential limit of the finite measures on the prefix data $V,\psi(x)$, the order of $V$ with ties broken by index, the later positions $Z$, and any fixed finite list of bounded lower observations defined below. We can take real tests by separating real and imaginary parts. Tightness follows from (5). Write $\Lambda$ for the limit, passing also to limits for the unweighted lower observations. We need the following three properties.

* Prefix data and lower observations have joint measure equal to the finite prefix measure times the unweighted lower law.
* Given both these lists of data, each $Z_i$ has law $\mathcal N(V_i,(s-s/10^6)/2)$.
* The $Z_i$ respect the prefix order, allowing ties.

Here lower observations may be read from $U$ down to its first $\lfloor dl+l^{4/5}\rfloor$ fractional binary digits, including its integer part. On one complete cell of these digits, $T_0$ traverses an interval of log width $dQ-l^{4/5}+O(1)$. Its first $2r$ low integer bits are uniform with exponentially small error. Partial end cells cost exponentially little. This proves the product property, since the survival weight and all prefix data are functions of these bits.

To prove the marginal law, fix the cell and the prefix. After $2r$ steps, each chosen arm ranges over one progression of stride $3^{a_i}$, where $a_i=p_{2r}(x+h_i)$. End rounding has exponentially small cost. Its enclosing interval has log width
$$
                        dQ-l^{4/5}-2r+\alpha a_i+O(1).
$$
Here an adaptive shift is fixed on the prefix and affects only the location. The count $a_i$ differs from $r$ by at most $N^{2/3}$ outside a set of negligible weighted mass by the marginal tail after the first $v$ bits. We use C1355, which compares the count for $n'$ shortcuts on a uniform residue modulo $3^a$ in any interval of length at least $2^{\lambda n'+(n')^{3/4}}$ with the fair binomial in total variation to arbitrary inverse powers, for $a\le n'/10000$. Take $n'=2(Q-r-\lceil N^{9/10}\rceil)$. Both requirements hold, since the log width is $d(Q-r)-l^{4/5}+O(N^{2/3})$. The remaining centered count divided by $\sqrt N$ goes to zero in $\Lambda_N$-measure by the exponential binomial tail on the full unconditioned periods. This proves the marginal assertion by the binomial central limit theorem and testing against the prefix and lower observations. There is no assertion of conditional independence among the $Z_i$.

For order, from $2r$ to $2Q$ at any first equality of positions the two state values differ by at most a power of $N$ except on a set of negligible weighted mass. Indeed write each as $M_jT_0$ plus its offset and propagated initial rounding and shift. The coefficients $M_j$ coincide at equality, the offsets have the half moment from §2, and $(1+\max|h_i|)M_j$ is exponentially small outside an exponentially small set for $j\ge2r$ by the same calculation. Choose the bounding power large and sum the exceptions over the dates. At equality the integer difference is known then, because the unread binary coefficients agree. Applying (P) on these current bounds gives counted merger in another $\lceil N^{1/4}\rceil$ dates except at weighted cost $O_s(N^{-1/8}\sqrt{\log N})$ per pair. This estimate uses that $S_{2r}$ is known at the tie. A reversal before merger can have size at most $\lceil N^{1/4}\rceil$ on the good event. These errors vanish on the scaled positions and give the third property.

## 4. Reading a label from the lower level

Fix $0<w\le1$. Divide $[-w,w]$ into equal intervals of length $\delta$. For a node $z$ put
$$
    j=\lfloor z\sqrt N\rfloor,\quad r_j=\lfloor\alpha j/d\rfloor,
    \qquad X_l(j)=\lfloor 2^{dl}U\,3^j(4/3)^{-r_j}\rfloor .
$$
Record the node's label $f(X_l(j))$. For each edge record whether its two paths fuse, with equal position and state on a common calendar, by $\lfloor l/16\rfloor$ steps after both have entered. These are permitted lower observations up to exponentially small error. Indeed each real starting value has slope in $U$ between $2^{dl}$ and $(4/3)2^{dl}$, so cells meeting a floor change have total probability $O(2^{-l^{4/5}})$. Once the integers are known the observations are deterministic.

For clarity the common calendar starts at $T_0$ and runs forward. Node $j$ enters at date $u_j=2(Q+r_j)$ with unrounded input
$$
                         2^{-u_j}3^{Q+r_j+j}T_0 .
$$
Its entering grade is $Q+r_j+j$. The original arms enter at zero with grade zero. Each active grade increases by its parity, and its position is the grade minus half the current date. At entry the node position is $j$. On every fixed grid the entries are after date $2r$, with nonnegative grades. The low bits to date $u_j$ and the real fractional part of $T_0$ determine the node input as an affine function of the unread quotient of slope $3^{Q+r_j+j}$. At each later common date the slope is three to the current grade for each active arm. All comparisons through the node deadlines with a further $\lceil N^{1/4}\rceil$ steps use fewer than $dN$ bits by a linear margin. Thus the same period comparison applies even with the fractional part exposed. The state values stay large by the elementary lower bound on $T$. At a tie after both entries the order argument in §3 still applies. The node's propagated rounding has bounded half moment on each date by the fresh bits from entry. Over the $O_w(\sqrt N)$ dates between the entries and $2Q$ each active centered count changes by $o(\sqrt N)$ outside a set of negligible weighted mass, by the walk maximum bound. Thus comparisons can be made together just after the last entry, at scaled positions $Z_i+o(1)$ and $z+o(1)$.

On the unweighted law each edge fails the indicated fusion with limiting upper probability $O(\delta/\sqrt{1-s})$. Indeed when both endpoints have entered their grade gap is $O(\delta\sqrt N+1)$ even by the deterministic bound on the date difference. The relative intercept has log size $O(\delta\sqrt N+1)$ from the rounding and affine offset bounds over those dates. Apply (P) at the later entry for the stated duration.

Use the label at the left node for a position in a mesh interval, extending the two extreme node labels on the corresponding exterior ranges. For fixed $s,w$ and after taking $N$ to infinity, the error in $\Lambda_N$ mass of this substitution for the $b$ true labels is
$$
                         O_b(\sqrt s/w^2)+o_{s,w,b}(1)
                        \quad(\delta\downarrow0).               \tag{6}
$$
The tails follow from (5). For an interior position, first omit arbitrarily thin strips about the fixed nodes, at vanishing limiting cost by the continuous conditional marginal law. Within a selected edge, strict bracketing holds at the common comparison date. If the endpoints fuse, the intervening path must have met one in position by then, because changes of a position difference are integers of absolute value at most one. The first equality argument of §3 gives fusion within the extra allowance at negligible weighted cost for this fixed list. If the endpoints fail to fuse, the conditional normal probability of the selected interval given prefix and lower data is at most $C_s\delta$. Multiply by the edge's unweighted failure probability by the product property and sum over the mesh, using the finite prefix mass from (5). This gives the vanishing term of (6).

## 5. Counting the thresholds

C1357 gives for either orientation of a change between limiting node labels at distance $u$ the probability
$$
         a(u)=\rho(1-\rho)\,[2\Phi(u/\sqrt{1-s})-1],
$$
where $\Phi$ is the standard normal distribution function. This is its two-point limit since the difference of indices divided by $\sqrt l$ tends to $u/\sqrt{1-s}$, and $U$ is uniform on a compactly controlled interval. Write $C$ for the number of changes along the grid. In the limiting unweighted law,
$$
        \mathbb E[C-\mathbf1_{\text{extreme labels differ}}]
                      =2[(2w/\delta)a(\delta)-a(2w)]\ll w^3 .   \tag{7}
$$
This follows by the Taylor expansion at zero. When there is at most one change, the target pattern occurs precisely if there is a change whose threshold and orientation give the pattern. The threshold for an edge is its right node, by the rule in §4. Count all such edges. The discrepancy from the pattern indicator is zero for $C\le1$ and bounded by $C+1$ otherwise. This is at most three times the excess in (7) pointwise. Thus replacing the indicator by the count costs $O(w^3/\sqrt s)$ in weighted expectation, also with the test $\psi$, by the product property.

For an increasing change and fixed prefix order, its threshold gives pattern $\omega$ only when the zero indices precede the one indices. In that case the threshold must separate the last zero position from the first one position. Conditional on prefix and lower data its probability is the difference of the two normal distribution functions at that threshold, by the order property. It depends only on the prefix and the threshold, so the lower change probability factors as $a(\delta)$. The decreasing changes give the same calculation with $1-\omega$. Ties in the limiting prefix cause no ambiguity since ordered exit variables with equal normal marginals coincide almost surely.

As $\delta\downarrow0$ the Riemann sums for the two orientations therefore give
$$
       \frac{\sqrt{2/\pi}\,\rho(1-\rho)}{\sqrt{1-s}}\,
             \int\psi\, C_\omega(\operatorname{clip}_w Z)\,d\Lambda ,
$$
where each coordinate is clipped to $[-w,w]$. Only ordered normal marginals enter this expression, so taking further subsequences for different lower grids does not affect its evaluation from the prefix law. Removing the clips costs $O_b(\sqrt s/w)$ by (5). The unclipped integral equals $\int\psi C_\omega(V)\,d\Lambda$ since each cut is linear on the prescribed order and the exit coordinates have conditional means $V_i$. This last integral is the subsequential limit of $\mathcal Q_\omega(\psi;h)$ by uniform integrability in (5). In particular it is bounded by $A(1)$ in absolute value.

Take $w=s^{1/5}$. The total error after the grid limit is
$$
       O_b\big(\sqrt s/w^2+w^3/\sqrt s+\sqrt s/w\big),
$$
which vanishes as $s\downarrow0$. For each fixed $s$ the argument applies on every subsequence by further extraction. Replacing $1/\sqrt{1-s}$ by one costs $O(s)$, and $\sqrt L/\sqrt N\to\sqrt d$. This proves (2).

## 6. Signed correlations on increasing frequency ranges

Put $b_x=f(x+1)-f(x)$, $e(t)=\exp(2\pi i t)$, and let $\mu$ have coefficients $K(h)$ as in [Gradient (1)](GRADIENT.md). Take the shifts $0,1,h,h+1$ with $h$ fixed for each $Y$ and the constant test in (2). Multiplying the pattern probabilities by the two signed differences and summing gives
$$
    \sup_{|h|\le H(Y)}
      \left|\frac{\sqrt L}{Y}\sum_{Y\le x<2Y} b_x b_{x+h}
                   -2c_f K(h)\right|\longrightarrow0
                \qquad\big(\log(2+H(Y))=o(L)\big).             \tag{8}
$$
Indeed the signed product is the same in both threshold orientations. Its integral over the thresholds is the signed overlap of the two grade intervals, defining $K(h)$ after expectation and passage to the limit.

Write $d\nu_Y=(\sqrt L/Y)|\sum_{Y\le x<2Y} b_x e(xt)|^2dt$ on the circle. The Fourier coefficients satisfy (8) as well, since cutting off the translated sum costs $O(\sqrt L H/Y)$. Thus under the additional hypotheses of [Arcsine](ARCSINE.md), for **any** integers $r=r(Y)\to\infty$, $r=o(L)$, and fixed $D>0$,
$$
  \boxed{\qquad
   \mathbf1_{\{\|2^r t\|\le2^{-Dr}\}}\,d\nu_Y(t)
       \ \longrightarrow\
      2c_f\,\frac2\pi\arcsin\sqrt{\frac{\lambda}{1+D}}\ d\mu(t)
                 \quad\text{weakly}.
  \qquad}                                                      \tag{9}
$$
Here $\|u\|$ denotes distance to the nearest integer. Indeed test first against any nonnegative trigonometric polynomial. Inserting $F_Q(2^r t)=|Q^{-1}\sum_{0\le j<Q}e(j2^rt)|^2$ with $Q=\lfloor2^{(D\pm\epsilon)r}\rfloor$ for $0<\epsilon<D$ costs $o(1)$ in replacing $\nu_Y$ by $2c_f\mu$ in the resulting integrals, by (8) and the unit sum of the nonnegative kernel coefficients. For the smaller exponent the kernel is $1-o(1)$ on the tube. For the larger it is $o(1)$ outside. Use the kernel limits of Arcsine §6, then let $\epsilon\downarrow0$ and approximate continuous tests uniformly. Both measures have bounded mass by (8).

The limit (9) is a simultaneous ordinary-height and frequency result. It still concerns frequencies below every fixed power of the height. Neither the prefix law nor this comparison gives a rate for convergence of the ordinary label density.
