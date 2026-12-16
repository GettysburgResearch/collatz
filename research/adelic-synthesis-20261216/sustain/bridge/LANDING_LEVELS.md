# Counting ordinary displacements by their probability of a first meeting

**PROPOSED, conditional on [Full shift](../renewal/FULLSHIFT.md), [Additive](../renewal/ADDITIVE.md) and their stated inputs.** These use [Replica law](REPLICA_LAW.md), the binary pair estimates and the diffusive equal-arrival comparison. We count individual displacements over ordinary launches, including offsets as large as the starting height. The covering argument comes from [Levels §2](../dual/LEVELS.md) for binary Haar launches. The extra issue on the ordinary line is that the two remaining landing maps need not even be on a common base. A positive semidefinite correction to their independent normal comparison controls this case.

## 1. The exponent

Use the shortcut map, $B,R\to\infty$, $X=B2^R$, and write
$$
      \alpha=\log_2 3,\qquad d=2-\alpha,\qquad
      \lambda=d/2,\qquad N=R/\lambda .
$$
Draw x uniformly over the integers in $[c_1X,c_2X)$ with fixed $0<c_1<c_2$. Let
$$
      a=3^M2^{-\nu},\qquad |\log_2 a|=O(1),\qquad
                (2M-\nu)/\sqrt N\to s\in\mathbb R ,
$$
with $M,\nu$ integers. For an integer D let $p_B(D)$ be the probability that the trajectories of
$$
                          x,\qquad \lfloor ax\rfloor+D
$$
share an integer **before either first reaches a state at most B**. Dates may differ. One may instead take the probability of equal first states at most B, requiring both to exist. With Z standard normal put
$$
 K_r(w)=\operatorname{erfc}\!\left(\frac{|w|}{2\sqrt{1-r}}\right),
 \qquad
 Q_s(r)=\mathbb E K_r(s+\sqrt{2r}\,Z)\quad(0\le r<1),
 \qquad Q_s(1)=0 .
$$
In the notation of Additive this is $\Psi_{1-r}(s/\sqrt\lambda)$. It is the probability a variance-two Brownian motion from s has a zero in $[r,1]$, by reflection after time r. It decreases continuously and strictly from $\operatorname{erfc}(|s|/2)$ to zero. Strictness on the interior follows, for example, by conditioning on its nondegenerate normal position at an earlier positive time and using positive probability of a crossing followed by avoidance on the remaining interval. At $s=0$ the uniform angle of a pair of independent normals gives $Q_0(r)=(2/\pi)\arccos\sqrt r$.

For every fixed $0<q<1$, uniformly for integers $1\le H\le CX$ with fixed C,
$$
 \boxed{\qquad
 \log_2\!\left(1+\#\{1\le D\le H:p_B(D)\ge Q_s(q)\}\right)
       =\min(\log_2 H,qR)+o(R).
 \qquad}                                                       \tag{1}
$$
In particular, for $a=1$ and every fixed $0<v<1$,
$$
    \#\{1\le D\le \lfloor X\rfloor:p_B(D)\ge v\}
                 = 2^{(\cos^2(\pi v/2)+o(1))R}.                \tag{2}
$$
Thus probability at least one half gives exponent $1/2$ in $X/B$. The upper estimates hold on every subset of the allowed displacements. The lower estimates use smaller displacements and do not assert the same exponents on a prescribed top octave.

Section 6 also gives an individual comparison to the binary merger probability whenever $\log_2(2+|D|)\le(1-\epsilon)R$, for fixed $\epsilon>0$. Section 7 gives the version of (1) for a nonconstant label with positive variance under the additional label hypotheses there.

## 2. Large displacements cannot give the first meeting

For every fixed $\epsilon>0$,
$$
              \sup_{2^{(1+\epsilon)R}\le D\le CX}p_B(D)=o(1)
                                                                  \tag{3}
$$
with the empty supremum taken as zero. Indeed on a nonempty range $B\ge 2^{\epsilon R}/C$. Use [Replica law (1)](REPLICA_LAW.md) on the individual arms with enlarged available rank $R'=(1+\epsilon/2)R$, lowering the cutoff parameter to $B'=X2^{-R'}\ge1$. This is a test of counts at deterministic times. Through $L=\lfloor(1+\epsilon/4)N\rfloor$ ordinary steps on either arm, the maximum difference of the count from half its elapsed time is $o_{\Pr}(R)$. For each positive fixed fraction of L the claim follows from that comparison and tightness on the square-root scale. Take a fixed finite mesh, use the deterministic bound one on the change per step between mesh dates, and then decrease the mesh. The second arm can use its own registration, or the one-arm law after rescaling the shell. Integer x is permitted by Replica law §1.

On the same event each intrinsic affine offset through L is $2^{o_{\Pr}(R)}$ in upper bound, since it is a sum of $O(R)$ suffix multipliers times bounded terms and every suffix count has the same $o_{\Pr}(R)$ discrepancy. The log multiplier at elapsed time j is $-\lambda j+o_{\Pr}(R)$ uniformly. Both launches are between fixed positive multiples of X. Since $B\ge 2^{\epsilon R}/C$, both first arrivals thus occur at elapsed times $N+o_{\Pr}(R)$. To see this compare the affine formulas first through $(1-\eta)N$ and then at $(1+\eta)N$ for any fixed $0<\eta<\epsilon/4$.

If both arrive and either meeting test succeeds, the first arrival states agree. Put $G_i=3^{p_i}2^{-t_i}$ at the two individual arrival times $t_i$ and counts $p_i$. Including the floor error, outside a set of probability $o(1)$ we have
$$
    G_i=2^{-R+o(R)},\qquad
                  |(G_1-aG_2)x-G_2D|\le 2^{o(R)} .
$$
Here deterministic $o(R)$ tolerances may be chosen by convergence in probability. The constant term $G_2D\ge 2^{\epsilon R-o(R)}$ forces $|G_1-aG_2|\gg G_2D/X$. For each fixed choice of times and counts the interval of x satisfying this inequality of approximation has relative length at most $2^{-\epsilon R+o(R)}$. Allow one extra integer for rounding. Summing over $O(R^4)$ choices proves (3), uniformly by the same argument on every sequence. In particular, large displacements which share many initial parity bits still have to pass an ordinary real endpoint test.

## 3. Comparing two different lower maps

Fix $0<r<1$, set $m=\lfloor rN/2\rfloor$ and $n=2m$. In the full binary-period experiment of Replica law take initial grades $0,M$, dates $0,\nu$ and displacements $0,D/a$ **inside** the multipliers. Write $P_i$ for the grades and
$$
                 l_i=2P_i(n)-n,\qquad U_i=l_i/\sqrt N .
$$
We claim that for every $1\le D\le CX$,
$$
     p_B(D)\le \mathbb E_{\rm bin} K_r(U_2-U_1)
                       + Q_0(r)-Q_s(r)+o(1) .                   \tag{4}
$$
The error is uniform at fixed r. When $\log_2(2+|D|)\le rR+o(R)$, [Full shift (7)](../renewal/FULLSHIFT.md) already gives equality to the first term up to $o(1)$. We need (4) on the remaining range.

Let $\Phi(y)$ be the unit vector of the first state at most B from $\lfloor y\rfloor$, including a separate symbol for failure. For real x in the same shell and real w, use the profiles
$$
   H_i(x,w)=
         \Phi\!\left(2^{-dm+[j]_d}(x+D_i)\right),\qquad
   j=\operatorname{nint}(w\sqrt N),\qquad
   D_1=0,\quad D_2=D/a ,
$$
where $[j]_d=j-d\lfloor j/d\rfloor$. Define
$$
            C_{ij}^{(N)}(w,w')
              =\mathbb E_x\langle H_i(x,w),H_j(x,w')\rangle .
$$
These kernels together form a Gram matrix on any finite list of indices $(i,w)$. Either meeting test is bounded by equality of first-arrival symbols, including failure. The unconditional consequence of [Full shift (3)](../renewal/FULLSHIFT.md), at width $2^{dm}$, gives
$$
          p_B(D)\le\mathbb E_{\rm bin} C_{12}^{(N)}(U_1,U_2)+o(1).
                                                                  \tag{5}
$$
That transfer allows arbitrary D in the present shell comparison.

By [Additive (4)](../renewal/ADDITIVE.md), uniformly on compact sets,
$$
                       C_{ii}^{(N)}(w,w')=K_r(w-w')+o(1).         \tag{6}
$$
The remaining rank is $(1-r)R+O(1)$, the difference of circle indices is $j-j'$, and $N=2R/d$. For translated shells take subsequences on which $D_i/X$ converges, then change the fixed-factor endpoints at vanishing normalized cost. By Cauchy–Schwarz the modulus of continuity of any kernel in its i argument is bounded by $\sqrt{2-2C_{ii}^{(N)}(w,w')}$ for a change from w to $w'$. Consequently we may take compact limits $C_{ij}$ on a further subsequence by finite nets. They are continuous, bounded and still form a Gram kernel.

Take also a joint limit $\mu$ of $(U_1,U_2)$, with marginal laws $\gamma_0,\gamma_s$ normal of variance r and indicated means. The signed measure
$$
                       \beta=\mu-\gamma_0\otimes\gamma_s
$$
is symmetric under interchange and positive semidefinite, meaning that $\int f(w)f(w')\,d\beta\ge0$ for all bounded real continuous f. For proof use the single-copy path limit of [Replica law §3](REPLICA_LAW.md). The limiting positions $Z_1,Z_2$ are continuous martingales from $0,s$, with unit bracket rates. Their cross bracket $\Gamma$ is nondecreasing and supported on equal positions. If $P_u$ denotes convolution with a centered normal of variance u, bounded smooth f,g with bounded derivatives satisfy
$$
    \int f(w)g(w')\,d\beta
      =\mathbb E\int_0^r
             (P_{r-t}f)'(Z_1(t))(P_{r-t}g)'(Z_1(t))\,d\Gamma(t).
                                                                  \tag{7}
$$
Indeed multiply the two backward heat martingales and integrate their cross variation, using equality at the charged positions. This proves both properties by approximation. The argument on the full period does not require $n<\log_2 X$. One can always perform the binary experiment on a larger shell.

Symmetry and positivity give
$$
    \int C_{12}\,d\beta
        \le \tfrac12\int(C_{11}+C_{22})\,d\beta .
$$
For instance, discretize on a compact grid. The difference kernel $C_{11}+C_{22}-C_{12}-C_{21}$ there is a Gram matrix of differences, so diagonalization and positivity give the claim. Grid masses are valid tests by approximating intervals since the marginals of $|\beta|$ have no atoms. Increase the compact set and decrease the mesh, using boundedness and continuity. For the independent term, Cauchy–Schwarz for the Gram kernel gives
$$
     \int C_{12}\,d(\gamma_0\otimes\gamma_s)
       \le
       \left(\int C_{11}\,d\gamma_0^{\otimes2}
             \int C_{22}\,d\gamma_s^{\otimes2}\right)^{1/2}
       =Q_0(r).
$$
By (6) the common diagonal kernel integrated against the independent **cross** law has value $Q_s(r)$. Adding the two estimates and passing through (5) proves (4). The correction in (4) vanishes identically at $s=0$ and tends to zero for all fixed s as $r\uparrow1$.

## 4. How many choices allow a long loss of mixed time?

Fix $\epsilon>0$ and $0<u<r<1$. Restrict for the moment to $1\le D\le 2^{(1+\epsilon)R}$. In the full-period experiment of §3 let $M_n^*$ be the number of mixed steps from $v_0=\max(0,\nu)$ to date n. Outside a deterministic set of at most
$$
                        2^{(1+\epsilon-r+u)R+o(R)}              \tag{8}
$$
displacements,
$$
          (u-o_{\Pr}(1))N/2\le M_n^*\le(r+o_{\Pr}(1))N/2        \tag{9}
$$
uniformly. We give the adjustments to [Levels §2](../dual/LEVELS.md).

Mark each maximal run of at least $b=\lceil N^{1/10}\rceil$ shared steps beginning at equal grade, including any such steps after a merger. Let L be the total length on $[v_0,n)$. The binary block estimate [Replica law (7)](REPLICA_LAW.md) gives
$$
                  2M_n^*=n-v_0-L+o_{\Pr}(N) .
$$
On the first arm write $\ell_j=j-\alpha P_1(j)$ and $r_j=\lfloor\max_{0\le i\le j}\ell_i\rfloor$. With probability $1-o(1)$ all its increments on stretches of length $h\ge b$ satisfy $\ell_{j+h}-\ell_j=(\lambda+O(N^{-1/40}))h$, and $|r_j-\ell_j|\ll\log N$ at every date. These follow from binomial tails and the positive drift on all intervals longer than a sufficiently large constant times $\log N$. The two affine corrections about their own real inputs as in Replica law (2) are at most $N^5$ in absolute value on all dates with the same probability bound. Every estimate here is uniform in the displacement.

A marked interval $[j,j+h)$ then gives
$$
                  |2^{-\ell_j}D/a-2^h k|\le2N^5
                               \quad\text{for some integer }k , \tag{10}
$$
since the slopes in x agree at equal grade and the shared word forces divisibility of the integer difference by $2^h$. At scale $2^{r_{j+h}}$ every dyadic parent interval in the D variable therefore has at most polynomially many possible children of length $2^{r_j}$. Indeed the centers have spacing $a2^{\ell_j+h}$, the allowed radii are $2aN^5 2^{\ell_j}$, $r_{j+h}\le r_j+h$ and a is bounded above and below by positive constants. The charged scale ranges $[r_j,r_{j+h})$ are disjoint and have total length at least $\lambda L-o(N)$. All scales fit in a dyadic interval covering the displacement range with logarithmic length $(1+\epsilon)R+O(1)$, since $r_n=rR+o(R)$.

When $L\ge(r-u)N$, subdivide this interval down to unit length, replacing unrestricted binary subdivision on those ranges by the polynomial child bound. There are at most $O(N/b)$ marked intervals. Recording all interval endpoints, corresponding grades and values of $r_j,r_{j+h}$ costs only $O((N/b)\log N)=o(N)$ bits. Thus even the union over **all** choices on regular paths fits (8), since the saving is at least $(r-u)R-o(R)$. On the complement of this deterministic set only the regularity exceptions remain. This proves (9).

In mixed time the signed gap $P_2-P_1$ is a simple symmetric walk from its entry value, with an independent sign stream available for shared moves. At entry twice this gap divided by $\sqrt N$ tends to s in probability by the marginal binomial law over the $O(\sqrt N)$ registration dates. The number $M_n^*$ is a bounded stopping time for the mixed signs, including the shared stream and initial data at time zero. Indeed simulation through the need for the next mixed bit decides whether a given number of mixed signs sufficed. Thus the probability of a zero of the embedded walk in
$$
              [M_n^*,\,M_n^*+\lfloor(1-r)N/2\rfloor]
$$
is $\mathbb E_{\rm bin} K_r(U_2-U_1)+o(1)$ by reflection and the binomial limit. The continuation uses fresh mixed signs. This comparison is uniform for bounded normalized starting gaps at continuation, including zero, and the tails cost arbitrarily little by the marginal bounds.

By (9) this event is contained up to probability $o(1)$ in a zero in $[(u-\eta)N/2,(1+\eta)N/2]$ for any small fixed $\eta>0$. For that deterministic interval apply the binomial limit at its first endpoint and reflection thereafter. Send $\eta$ down to zero, obtaining
$$
                 \mathbb E_{\rm bin} K_r(U_2-U_1)
                          \le Q_s(u)+o(1)                       \tag{11}
$$
outside (8). There is no requirement that the observed number of mixed signs be independent of those signs.

## 5. Proof of the count

Choose any $u\in(q,1)$. We have $Q_s(u)<Q_s(q)$. Choose $r\in(u,1)$ arbitrarily close to one so that
$$
                Q_s(u)+Q_0(r)-Q_s(r)< Q_s(q).
$$
Then (3), (4) and (11) restrict every qualifying displacement to the set in (8) for large R. The trivial bound H also holds. Let $r\uparrow1$, $\epsilon\downarrow0$ and $u\downarrow q$ to get the upper bound in (1).

For the lower bound pass to a subsequence on which $\log_2 H/R$ tends to $h\in[0,\infty]$. If $h=0$ the assertion with $1+\#$ is immediate. Otherwise use all displacements through $\lfloor2^{vR}\rfloor$ at any fixed $0<v<\min(q,h)$. Their mean meeting or equal-arrival probability tends to $Q_s(v)>Q_s(q)$ by [Additive (1)](../renewal/ADDITIVE.md), since moving an endpoint of this displacement interval by one costs $o(1)$. A positive fraction thus qualify. Increase v to $\min(q,h)$ to obtain (1).

## 6. Comparison with an actual binary merger for each displacement

In the full binary-period experiment, define $\sigma$ to be the first common date, after both arms have entered, at which both their grades and values coincide. This event through date j can always be tested by a period through j, since at equal grades the unread quotient cancels in the difference. The events are consistent as the horizon grows. Uniformly for $\log_2(2+|D|)\le(1-\epsilon)R$ with fixed $\epsilon>0$, one has
$$
                 \boxed{\qquad p_B(D)=
                      \Pr_{\rm bin}(\sigma\le\lfloor N\rfloor)+o(1).
                       \qquad}                                  \tag{12}
$$
In particular with $a=1$ this is the counted merger of [Haar offset](../renewal/HAAROFFSET.md) from binary Haar inputs $U,U+D$. The two ordinary arrival dates in the left side of (12) are free to differ.

Indeed take fixed $1-\epsilon<r<1$ with $r>0$. By Full shift (7) either ordinary probability equals $\mathbb E_{\rm bin} K_r(U_2-U_1)+o(1)$. In the binary experiment start at date n of §3 and wait for the first grade tie, allowing an immediate tie. Until the tie there are no long holds at equal grade. Estimate (7) of Replica law applies uniformly to partial intervals through $\lfloor N\rfloor$ and gives half as many mixed steps as elapsed dates up to $o_{\Pr}(N)$ before this tie. More explicitly, on no tie by a deterministic later date the mixed clock has reached half the elapsed time up to this error. On a tie by that date it has reached at most half that duration up to the same error at the tie. Thus reflection on the independent continuation stream of mixed signs, with the available number enlarged or decreased by $\eta N$ and then $\eta\downarrow0$, gives probability
$\mathbb E_{\rm bin} K_r(U_2-U_1)+o(1)$ of a tie by $\lfloor N\rfloor$. The same holds with the deadline shortened by $\lceil N^{1/3}\rceil$.

At such a first tie the state difference has absolute value at most $2N^5+1$ outside an event of probability $o(1)$. In fact the displacement contribution $3^{P_1(j)}2^{-j}D/a$ has magnitude $o(1)$ uniformly at $n\le j\le N$ by the binomial maximal bound and $r>1-\epsilon$, and the correction bounds in (2) of Replica law apply. Use the binary pair bound at the tie on this current difference, with $\lceil N^{1/3}\rceil$ more dates. Failure to merge in that allowance costs $o(1)$. Conversely a merger by $\lfloor N\rfloor$ implies a tie in the tested interval, since an earlier merger persists. The two deadlines give (12).

## 7. A label version

Use $B=1$, $X=2^R$. Let f be a fixed bounded real shortcut-invariant label with mean p and positive variance V under the natural mean assumptions of [Arcsine](../renewal/ARCSINE.md). Assume its diffusive input (1) there for this pair and the single-coordinate mean law. Put
$$
       c(D)=V^{-1}\mathbb E_x[(f(x)-p)(f(\lfloor ax\rfloor+D)-p)] .
$$
Then (1) holds with $c(D)$ in place of $p_B(D)$. The same proof permits a fixed threshold of invariance under the corresponding mean and diffusion assumptions, adjusting the height parameter by a bounded amount.

To check it, use the scalar profile $(f-p)/\sqrt V$ instead of the unit vector in §3. Then (5) is an equality up to $o(1)$ by Full shift (3). Equation (6) follows from Arcsine (1) with the wrap and fixed-density comparisons there. For the modulus of continuity use Cauchy–Schwarz with the actual second moments $C_{ii}^{(N)}(w,w)$, which tend uniformly to one on compact sets. The Gram and signed-measure arguments therefore give (4) for c. No estimate (3) is needed since $H\le CX$. The same (8)–(11) prove the upper bound. For the reverse, at $v<\min(q,h)$ every displacement through $\lfloor2^{vR}\rfloor$ has $c(D)\ge Q_s(v)-o(1)$ by [Full shift §§6–7](../renewal/FULLSHIFT.md) applied to the signed centered label after bounded rescaling. Thus the lower exponent holds too.

These statements quantify the size of a set of displacements selected by an ordinary probability or correlation test. Neither the binary law nor the exceptional-set count controls a prescribed initial integer.

