# An incoming height and a backwards characterization of the late forward spine

**Source-qualified written theorem.** Work on the ordinary odd positive integers prime to three. For an actual \(k\)-edge path from \(x\) to \(y\), with total division \(S\), put \(A(x,y)=3^k/2^S\), retaining the path if \(y\) is periodic. Define
\[
 a(y)=\inf_{x\longrightarrow y} A(x,y)x,\qquad
 b(y)=1-a(y)/y.                                                     \tag{1}
\]
Include the path of length zero. These quantities use predecessors of \(y\) only. The analytic input is uniform simple-trajectory reciprocal packing: the sum of \(1/n\) over the sites above \(M\) on any finite simple positive odd path is \(O(M^{-\sigma})\), for an absolute \(\sigma>0\). We also use the underlying uniform bound \(O(X^{1-\delta})\), \(\delta>0\), for distinct sites of one forward orbit in \([X,2X]\). Both hold for finite initial portions and for one copy of a cycle. [Uniform simple-segment packing and the reciprocal consequence](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/arithmetic/CRITICAL_GRADE_TAIL.md)

**Priority.** PR222 already proved (1)–(3) below, including the same Bellman infimum, attainment on an infinite ordinary ray, unique late native minimizer, sibling separation and bi-infinite calibrated path. Those statements and their reconstruction appear here for the global ordinary moment estimate (4). [Existing ancestral extremum and two-sided path, PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/INFINITE_ANCESTRAL_EXTREMUM.md)

1. At a periodic \(y\), \(a(y)=0\). For every nonperiodic \(y\), including preperiodic \(y\), \(c_0y\le a(y)<y\) for an absolute \(c_0>0\). The minimum in the one-step equation
\[
              a(y)=\min_{e:u=(2^ey-1)/3\ {\rm odd\ unit}}
                                    (3/2^e)a(u)                     \tag{2}
\]
is attained. There is an actual infinite backwards path realizing these equalities at every step, along which the finite-word values \(A(x,y)x\) tend to \(a(y)\).
2. Fix one escaping component \(C\) and its outgoing corrected height \(H\); put \(F(x)=x/H(x)\) and \(\rho_*=\inf_{x\in C,\ \gcd(x,6)=1}F(x)\in(0,1)\). On **every fixed actual forward ray**, all sufficiently late vertices satisfy
\[
             a(y)=\rho_* H(y).                                     \tag{3}
\]
Eventually the unique minimizing predecessor in (2) is its actual previous ray vertex. Uniformly across every other eligible predecessor \(u\) of that late vertex, \(a(u)/H(u)\to1\).
3. Consequently there is a **single bi-infinite ordinary positive odd path** in the component on which (3) holds at every date. It contains the entire prescribed late forward tail. Along its negative end \(a(x)/x\to1,\ F(x)\to\rho_*\); along its positive end \(H(x)/x\to1,\ a(x)/x\to\rho_*\). The two real heights are homogeneous along this same path.
4. For every \(t>0\) there is \(\eta_t>0\) such that
\[
       \sum_{\substack{X<y\le2X\\ y\ {\rm odd\ unit,\ nonperiodic}}}
                      b(y)^t\ll_t X^{\,1-\eta_t},\qquad
       \sum_{y\ {\rm odd\ unit,\ nonperiodic}}\frac{b(y)^t}{y}<\infty.    \tag{4}
\]
The positive limiting incoming loss \(1-\rho_*\) on each escaping tail in (3) coexists with this global ordinary-source estimate.

## Proof of the incoming statements

For a positive path \(y/(A(x,y)x)\) equals the product of \(1+1/(3v)\) over departed odd sites \(v\). If the endpoint is nonperiodic then no ancestor path repeats. Reciprocal packing above a fixed low floor gives a uniform upper bound on the logarithm of this product, and gives \(O(M^{-\sigma})\) if all departed states are above \(M\). At a periodic endpoint the product around one lap is strictly larger than one; repeating the lap sends \(A(x,y)x\) to zero. At every unit there is a positive unit predecessor, and its immediate positive toll proves \(a(y)<y\).

Put \(B(y)=y-a(y)=yb(y)\). Taking infima after the last edge gives
\[
               B(y)=\sup_e 2^{-e}\{1+3 B(u)\}.                     \tag{5}
\]
For a fixed nonperiodic \(y\) let \(e\to\infty\) through eligible exponents. For each fixed \(M\), only finitely many inverse child cones of \(y\) can contain a site at most \(M\): each such positive integer either misses \(y\) or reaches it at a unique date through a unique last child. Therefore every ancestor path of the remaining, sufficiently large children avoids that floor. Packing gives \(b(u)\ll M^{-\sigma}\) uniformly there, and hence \(b(u)\to0\). Since \(3u=2^e y-1\), the expression on the right of (5) tends to zero. Its supremum is positive and attained. Repeated choice of a maximizing child provides one actual infinite inverse ray. At inverse depth \(k\) that vertex's whole ancestor cone also eventually avoids each fixed floor: each of the finitely many possible small sites hitting the nonperiodic \(y\) has one finite hitting depth. Thus \(a(u_k)/u_k\to1\). Iterating equality in (2) proves the asserted limiting realization. At a cycle, a periodic predecessor attains zero directly.

For (4), if \(b(y)>C M^{-\sigma}\), some path to \(y\) departs from a site at most \(M\). The union of their forward orbits contributes \(O(M X^{1-\delta})\) distinct states to the octave by packing. The other states have \(b(y)^t\ll_t M^{-t\sigma}\). Choosing \(M\) of order \(X^{\delta/(1+t\sigma)}\) gives \(\eta_t=t\sigma\delta/(1+t\sigma)\). Dyadic summation gives the second conclusion.

## Selecting one actual past and the entire fixed future

On an escaping component, \(H(y)=A(x,y)H(x)\), so
\[
         \frac{a(y)}{H(y)}=\inf_{x\longrightarrow y}F(x).           \tag{6}
\]
The forward survival has a positive absolute lower bound by packing. Select \(\rho_*<\theta<1\). Every unit site with \(F(x)<\theta\) eventually visits a fixed finite set of positive integers, since otherwise its entire future toll would be \(O(M^{-\sigma})\) for an arbitrarily large chosen cutoff. All component members in that finite window reach a common vertex \(y_0\) of the prescribed ray. In particular the full sublevel \(F<\theta\) lies in its ancestor cone. Equation (6) gives (3) from then on.

At a later ray edge \(z\to y\), a competing predecessor \(u\ne z\) has no ancestor of survival below \(\theta\). Otherwise that ancestor also reaches \(y_0\), hence must follow \(z\to y\); its one path could not enter \(y\) through \(u\). In this argument an ancestor already beyond \(y_0\) cannot have a subsequent low-floor visit on the ray after the common vertex, since the ray does not repeat. Thus \(a(u)/H(u)\ge\theta\), whereas \(a(z)/H(z)=\rho_*\); multiplication by \(3/2^e\) rescales all these competitor values by the same \(H(y)\) after this normalization. This proves unique minimization and, by allowing every \(\theta<1\), uniform convergence across the losing children. Attach the maximizing past from (2) at \(y_0\); equality transports (3) backwards as well. Its negative end has \(a(x)/x\to1\) by the fixed-target argument, and the positive end has \(F(x)\to1\) by the outgoing simple-orbit tail. This proves the bi-infinite assertion. [Outgoing homogeneous height and actual survival spectra](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/ORDINARY_SURVIVAL_SPECTRUM.md)

**Remaining obstruction.** Equation (2) is a maximization of the entire incoming additive toll in (5). Its optimizer need not use the least available inverse exponent: a large predecessor can be preferable because of an earlier small ordinary ancestor in its cone. In particular (3) alone gives no uniform bound on the actual forward valuations on the selected tail. The global estimate (4) concerns unweighted ordinary heights; it gives no estimate of \(b(y)\) when conditioned on the forward ray of a prescribed source. No exclusion of escape or nontrivial cycles follows at this stage.
