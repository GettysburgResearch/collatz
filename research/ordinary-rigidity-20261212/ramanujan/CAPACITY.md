# Sharp order for displacement capacity from distributed changes

**Proposed written theorem.** Write \(Q_j\) for the number of odd departures in j shortcuts, with
\(T(2x)=x,\ T(2x+1)=3x+2\). For Haar binary x and positive integer h define
\[
                  H(h)=\lim_{j\to\infty}\mathbb E|Q_j(x+h)-Q_j(x)|.
\]
As in [DISPLACEMENT](../iris/DISPLACEMENT.md), the limit exists, is at most \(C\sqrt{1+\log h}\), and measures the leading coefficient in the nearest-neighbor discontinuity law at displacement h for every nonconstant binary orbit label above a fixed cutoff.

First, for any \(0<\delta<1/2\) we have
\[
   \#\{1\le h<2^m:H(h)\le\tfrac12\delta\sqrt m\}
            \ \le\ 2^{m H_2(\delta)},                           \tag{1}
\]
where \(H_2\) is binary entropy. In particular the sharp order holds off at most \(2^{\eta m}\) exceptions for every \(\eta>0\), with a lower constant depending on \(\eta\). This uses only finite parity words.

We also give a sufficient geometric condition for the sharp order, at a given displacement, using [QUADRATIC](../altitude/QUADRATIC.md). Let
\[
 m=\lfloor\log_2 h\rfloor,\quad X=2^{-m}h,\quad B=\sqrt m,\quad
 \gamma=\log_2 3,\quad \mu=1-\gamma/2 .
\]
Take the tiles of QUADRATIC §1 for X on \(u,v>0,\ u+v<10m\). A tile is given by \(u<h_i,\ v<a_i,\ u+v>b_i\) with side \(s_i=h_i+a_i-b_i\). Its right edge corresponds to a bit position near \(t_i=m+\gamma h_i\). Take fixed \(c>0, C>0\). Call the edge eligible if
\[
 s_i\ge B,\quad (1+c)m\le t_i\le(1/\mu-c)m,\qquad
 \operatorname{dist}(m/2-\mu h_i,[b_i-h_i,a_i])\le CB .
\]
Suppose the eligible edges support nonnegative weights \(w_i\) of total one satisfying
\[
             \sum_{|t_i-z|\le R}w_i\le C(R/m)^\alpha
             \qquad(z\in\mathbb R,\ B\le R\le m).              \tag{2}
\]
Then for all sufficiently large m, with constants allowed to depend on the fixed parameters,
\[
 \boxed{\qquad
   H(h)\gg\sqrt m\quad(\alpha>1/2),\qquad
   H(h)\gg_{\epsilon}m^{1/2-\epsilon}\quad(\alpha=1/2).
       \qquad}                                                 \tag{3}
\]
For example it suffices for the first conclusion to have \(N\gg m^{1/4+\epsilon}\) eligible edges spaced by at least \(c' m/N\). Take equal weights and any \(1/2<\alpha<\min(1,1/2+2\epsilon)\). Proving the hypothesis for general h remains open here.

## 1. Mixed departures and the count of exceptional displacements

Put \(D_t=Q_t(x+h)-Q_t(x)\). Let \(M_t\) indicate a mixed departure, meaning distinct parities at date t. Under the filtration revealing the low t bits, \(M_t\) is already determined. In fact the next bit flips both parities. Thus \(D\) is a martingale whose changes on mixed departures are fresh fair signs. In particular
\[
 \mathbb E D_m^2=\mathbb E\sum_{t<m}M_t,\qquad
 \mathbb E|D_m|=\sum_{t<m}\Pr(D_t=0,M_t=1).                      \tag{4}
\]
For the first quantity run the simple walk of the mixed departures on its own clock, completing with independent fair signs if necessary. Each excursion from zero starting before date m costs at most the first return time in that walk, truncated at m. The start on a given physical date is determined before using the corresponding fresh sign. The mean truncated cost is
\[
  \sum_{j=0}^{m-1}\Pr(\text{first return}>j)
    =\sum_{j=0}^{m-1}2^{-2\lfloor j/2\rfloor}
                          \binom{2\lfloor j/2\rfloor}{\lfloor j/2\rfloor}
    \le 2\sqrt m .
\]
The probabilities follow by reflection. For the inequality take \(m=2l\), when the sum equals \(4l\binom{2l}{l}/4^l\le 4l/\sqrt{2l+1}\), by induction on the central binomial ratio, and interpolate at odd m by the identical summands in pairs. Hence
\[
                       \mathbb E D_m^2\le2\sqrt m H(h).          \tag{5}
\]

By (5), each displacement in the set on the left has mean Hamming distance at most \(\delta m\) between the two m-letter parity words. For each fixed x, the second word is an injective function of h in the specified range, by the parity bijection modulo \(2^m\).
For \(z=\delta/(1-\delta)\) the sum of z to the power of that distance over all the indicated h is at most \((1+z)^m\), whereas its mean is at least the number of indicated h times \(z^{\delta m}\), by Jensen. This proves (1).

## 2. An upper bound on the joint activity and grade

Keep the date of a mixed departure from zero and also record the first arm's grade,
\[
 a(s,r)=\Pr(M_s=1,D_s=0,Q_s(x)=r),\qquad \sum_{s,r}a(s,r)=H(h).
\]
For all t and q, write \(z=q-t/2\). We claim, with absolute constants,
\[
 \Pr\{Q_t(x)=q,\ D_t\ne0\text{ or } M_t=1\}
   \ll\sum_{s\le t,r}\frac{a(s,r)}{1+t-s}
       \exp\!\left(-c_1\frac{(z-r+s/2)^2}{1+t-s}\right),          \tag{6}
\]
where the grade condition is imposed in both alternatives. The factor \((1+t-s)^{-1}\) pays for both the survival of an excursion and a local atom of the grade.

For a prefix with \(D_s=0,M_s=1\), let L be the physical time to the next zero of D. Its conditional tail is \(O((1+j)^{-1/2})\) at j, uniformly over prefixes. To see this, at any nonzero gap d the state pair has odd slopes \(3^{Q},3^{Q'}\) in the still unread tail. The conditional probability of r successive matching parities is at most \(2^{v(d)-r}\) by equality modulo \(2^r\), where \(v(d)=v_2(3^{|d|}-1)\le2+v_2(|d|)\). Thus the mean wait including a mixed step is at most \(v(d)+2\). The simple walk starting at absolute gap one, killed upon its return to zero, has at its k-th step absolute state \(l>0\) with probability at most
\[
      C\frac{l}{(1+k)^{3/2}}\exp(-c_2l^2/(1+k)).
\]
Indeed reflection gives the difference of the two binomial probabilities at \(l-1,l+1\) for a walk from zero, and their ratio gives this bound by the Gaussian estimate for the binomial mass. Since \(\sum_{1\le l\le R} l(1+v(l))\ll R^2\) by counting multiples of powers of two, the total expected physical time up to return or j mixed steps, whichever comes first, is \(O(\sqrt j)\). Markov at j, together with the simple return bound, proves the asserted tail of L.

To include a specified grade at lag \(d=t-s\), use that the first arm's departures are iid fair on every future segment, conditional on all preceding digits. For \(d\ge2\), require survival to the halfway mark, then use the maximal atom on the remaining segment. This gives \(O(1/d)\). To keep the exponential factor let the absolute centered total be \(u\sqrt d\) with \(u\ge1\). Partition the d dates into intervals with endpoints at \(\lfloor d/2^j\rfloor\), \(j\ge0\), stopping at zero. Some interval \([\lfloor d/2^{j+1}\rfloor,\lfloor d/2^j\rfloor)\) must have absolute centered count at least \(c_3 u\sqrt d\,2^{-j/4}\), for small enough absolute \(c_3>0\). Survival to its left endpoint costs \(O(2^{j/2}/\sqrt d)\). For \(j=0\) the local Gaussian atom on this interval completes the bound. For \(j>0\) use Hoeffding on the indicated interval, then the maximal atom \(O(1/\sqrt d)\) on the remaining suffix to enforce the total. Summing
\[
             O\!\left(d^{-1}2^{j/2}e^{-c_4u^2 2^{j/2}}\right)
\]
over j gives the desired bound. This argument has conditioned only on preceding digits at each use of the fair tape. Bounded lags follow directly. Every active event on the left of (6) starts a new excursion at t, or has survived from an earlier start, proving (6).

## 3. A bit change forces joint activity at a bounded distance

Write \(b_t(y)=\lfloor2^{-t}y\rfloor\bmod2\). A change at \((t,q)\) means
\[
                     b_t(h3^q)\ne b_{t-1}(h3^q).
\]
Suppose \(t\asymp m\), \(|q-t/2|\le C_0 B\) for fixed constants. At every such change we claim
\[
 \frac1B\ll
       \sum_{s,r}\frac{a(s,r)}{1+|t-s|}
       \exp\!\left(-c_5\frac{(q-t/2-r+s/2)^2}{1+|t-s|}\right).
                                                                    \tag{7}
\]
The claim uses (6) and a refinement of [DISPLACEMENT §2](../iris/DISPLACEMENT.md). A fixed window suffices because we pay the comparison error separately at each grade.

For the first arm write \(T^t x=3^{Q_t(x)}2^{-t}x+E_t\), and similarly for the second with primes. These formulas may use positive ordinary lifts since the intercepts are determined by the corresponding tapes. Each intercept is nonnegative and is at most half the sum of \(3^{Q_t-Q_{t-j}}2^{-j}\) over \(0\le j<t\). Conditional on \(Q_t=q\), a suffix of length j is a sample without replacement with success proportion \(p=q/t\). Its generating function at \(\sqrt3\) is at most \((1-p+p\sqrt3)^j\), by expanding the product of \(1+(\sqrt3-1)\mathbf1_{\mathrm{odd}}\) and bounding the probability that any k specified positions are odd by \(p^k\). Since \(p=1/2+O(m^{-1/2})\),
\[
    \mathbb E(\sqrt{E_t}\mid Q_t=q)\ll1
\]
by subadditivity and \((1-p+p\sqrt3)/\sqrt2<1\) with a fixed margin. The same holds conditional on \(Q'_t=q\) for the other arm. More particularly, each initial intercept through \(t-J\), *multiplied by the full slope on the last J steps*, has conditional expected square root \(O(\rho^J)\) for some absolute \(\rho<1\), by retaining just the summands with \(j\ge J\).

If \(D_t=0\) and \(Q_t=q\), both grades equal q. If all last J departures matched, those steps contribute equally to the two intercepts. Thus, except with probability \(O(\rho^J)\Pr(Q_t=q)\), their difference has absolute value less than \(1/4\), using both one-arm estimates and equality of the marginal grade masses. If in addition \(M_t=0\), the integer state gap is even, so \(h3^q2^{-t}\) is within \(1/4\) of an even integer. This contradicts the bit change. Take J a sufficiently large absolute constant. By the binomial lower bound, a probability \(\gg1/B\) must therefore be accounted for by \(D_t\ne0\) at grade q or by a mixed departure at \(t-j\), grade \(q-i\), with \(0\le i\le j\le J\). Apply (6) to this finite list, changing the constants to absorb bounded shifts. This gives (7).

## 4. Local measures near an eligible edge

Fix \(0<\eta<1\). At each eligible edge with date \(t_i\) there is a probability measure \(\nu_i\) on the bit changes of §3, supported where \(|t-t_i|+|q-t/2|\ll B\), with
\[
 \nu_i(\text{any square of side }R)\ll_\eta(R/B)^{2-\eta}
                          \qquad(1\le R\le B) .                   \tag{8}
\]
The coordinates for the square may be \((t,q)\) or \((t,q-t/2)\). The assertion follows by localizing the square argument of [QUADRATIC §§2–4](../altitude/QUADRATIC.md). We give the changes for the initial square next to a long edge.

Put \(T=B/16,\ h_*=h_i\), and choose \(v_*\) on that edge at distance at least \(2T\) from both endpoints and within \(CB+2T\) of the indicated central line. Use
\[
    Q=(h_*,h_*+T)\times(v_*-T/2,v_*+T/2) .
\]
All coordinates are in the board with margins \(\gg m\) by the date assumptions. Every tile meeting Q has leftmost u-coordinate at least \(h_*\), meaning \(b_j-a_j\ge h_*\). Otherwise it has a nonempty slice at \(h_*\), with top above \(v_*-T/2\) and bottom below \(v_*+3T/2\). This would overlap the original tile just to the left. In particular these are full triangles.

As in QUADRATIC §3 we need a fixed fraction of the square outside tiles with side \(\ge\zeta T\), for each fixed \(0<\zeta<1\) and all sufficiently large T depending on \(\zeta\), with the fraction independent of \(\zeta\). Use sections \(h_*<u<h_*+T/4\). First include all tiles of side at least T. Each has a slice of length at most \(T/4\), and any two slices are separated by at least \(3T/4\), since their tops persist and bottoms decrease by this amount on moving to the right. Thus these leave at least half the section uncovered.

For sides in \([\zeta T,T)\) use the same bins of right edges as in QUADRATIC §3. With bin width \(\zeta T/10000\), the sum of the bin maxima \(S_g\) is at most \(18T\) by the two applications of §2 there. At most \(19T\) is the integral of the number of active bins. Discard sections with more than 400 active bins or within \(2\theta S_g\) of any left bin endpoint, \(\theta=1/1000\). This leaves a set of u of length at least \(T/8\), by \(19/400+72\theta<1/8\). In an active bin the distance \(d_g\) of the left endpoint to the right of u is at least \(\theta S_g\). Include these bins in decreasing \(d_g\). At a new bin all intervals included to date persist for at least \(3d_g/4\), since \(d_g\le T\) and the longer sides were included first. If n intervals are present, the remaining uncovered length U is therefore at least \((n-1)3d_g/4\). With \(n\ge2\) this is at least \((3\theta/8)\) times the newly covered length, since that length is at most \(nS_g\). With just one interval at least half the section is free if it is long, and otherwise its length is at most \(s_j-d_g\le (1-\theta)T\). The free fraction stays bounded below by an absolute positive constant after the bounded number of bins. This gives the required gap.

The first square subdivision in QUADRATIC §4 also works. Sides up to \(2T\) meeting Q have sum of squares \(O(T^2)\) by disjointness. At most a bounded number of larger sides meet Q, since their slices all persist to \(u=h_*+T\), where they still meet the vertical range of Q and have gaps at least T. For such a polygon only the boundary inside Q matters, of length \(O(T)\), so the excess cost at child size t is \(O(tT)\), summable to \(O(T^2)\). This proves the same averaged boundary estimate. The retained children are subsequent squares in the sense of QUADRATIC, and their \((2-\eta)\)-powers of side lengths sum to at least \(T^{2-\eta}\), on taking the subdivision factors large enough as there.

Repeat the construction of QUADRATIC to side below a fixed large threshold \(T_0(\eta)\), chosen also large enough that all terminal sides are at least one. Give the children of each square weights proportional to their \((2-\eta)\)-powers. Every square in the construction has mass at most its side to that power divided by \(T^{2-\eta}\). Child-to-parent ratios are bounded below by a positive constant depending only on \(\eta\). At scales \(R\ge T_0\), the first squares of side at most R along each branch thus have disjoint interiors and comparable sizes, so a square of side R meets only a bounded number.

Each terminal square supplies a nearby bit change. To see this, take any interior point \((u,v)\) and row \(q=\lfloor u+v\rfloor\). It is not in a tile of side greater than \(T_0\). In the run construction of [TRIANGLES §2](../iris/TRIANGLES.md), the interval of a run discards at most \(2/\gamma\) at its upper end and \(1/\gamma\) at its lower end in u, then its bottom increases by at most one before row \(q+1\). If u were farther than \(T_0+5\) from all run boundaries in row q, the corresponding tile would cover the point with side greater than \(T_0\). The outer ends of the row are far away. A change at a run boundary r of \(\lfloor X3^q\rfloor\) is exactly a change at \(t=m+r\) for \(h3^q\). Put the mass of each terminal square at one such change. This map is the fixed nonsingular affine change \((u,v)\mapsto(m+\gamma u,u+v)\) up to bounded error. The square estimate above therefore gives (8), enlarging constants for scales below \(T_0\).

## 5. Summing the kernel

Use \(\nu=\sum_i w_i\nu_i\) in (7), in coordinates \((t,z=q-t/2)\). For fixed \((s,z_0)\) split \(1+|t-s|\) into dyadic ranges \([d,2d)\). The integral of the kernel in (7) on one range is bounded by a constant times \(1/d\) times the maximal mass of a rectangle with \(|t-s|\le2d\) and z-width \(\sqrt d\). Indeed divide the z-axis into strips of this width about \(z_0\) and sum Gaussian tails.

For \(1\le d\le B\), the weights of eligible edges contributing have sum \(O((B/m)^\alpha)\) by (2). A rectangle uses \(O(\sqrt d)\) squares of side \(\sqrt d\). By (8), summing these ranges costs
\[
    \ll (B/m)^\alpha B^{-2+\eta}
             \sum_{d\le B} d^{(1-\eta)/2}
    \ll m^{-3/4-\alpha/2+\eta/4}.
\]
For \(B\le d\le m\) use \(O((d/m)^\alpha)\) for the weights. Each individual edge measure meets only a piece of horizontal size \(O(B)\), using \(O(B/\sqrt d)\) squares per edge. This costs in total
\[
              \ll m^{-1}\sum_{B\le d\le m}
                           (d/m)^{\alpha-(1+\eta)/2}.
\]
All sums here are dyadic. Larger d cost \(O(1/m)\). When \(\alpha>1/2\), take \(0<\eta<\min(1,2\alpha-1)\) to bound the entire potential by \(O(1/m)\). At equality it is \(O_\eta(m^{-1+\eta/4})\). Integrating (7) now gives (3), by total mass \(H(h)\) on the right and \(1/B\) on the left.

The kernel estimate and (1) are independent of the Subspace Theorem. Its use in (3) is confined to the local measures in §4 through QUADRATIC. No claim is made about a positive lower bound for the fraction of changed bits on the whole board.
