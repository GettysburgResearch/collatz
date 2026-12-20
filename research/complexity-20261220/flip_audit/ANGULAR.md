# Checking the angular input for a first visit

**PROPOSED proof reconstruction.** This audits the rotation-average estimate [Single (3)](SINGLE.md). The method and the scale comparison are due to [PR 230, PAIRS][P], [ANGLES][A] and [SPECTRUM][S]. We rederive the required estimates using only the scalar [Pair](../logspace_audit/PAIR.md), the incidence calculation of [Haar §2](HAAR.md), and the translated trit estimate and fixed irrationality bound of [Renewal §§5,7](RENEWAL.md) as nonstandard inputs. In particular, this part does not depend on the geometric exponent theorem, the short-interval count-path comparison, or any result about ordinary two-arm limits. No full-orbit conclusion is inferred from a fair departure count on a short period.

Put $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $Rv=\{v+\gamma\}$ on the circle and $R^kG=G\circ R^k$. Let $|f|\le1$ and $f(Tx)=f(x)$ above a fixed bound for $T(2r)=r$, $T(2r+1)=3r+2$. Put $F(w)=f(\lfloor2^w\rfloor)$ at positive heights, and $F_n(v)=F(n+v)$ for $0\le v<1$. The goal for fixed $A\ge1$ is
$$
     \limsup_{n\to\infty}
       \sum_{0<|\ell|,\ \|\ell\gamma\|\le1/(A\sqrt n)}
                      |\widehat F_n(\ell)|^2\ll A^{-1}.            \tag{1}
$$
Here the norm in the sum is distance to the nearest integer. All constants in the proof of (1) are independent of $A$. The reliance on an almost-invariant mark across scales is essential.

## 1. Two local pairs with unequal clocks

Write $\delta>0$ for a sufficiently small fixed constant below $1/100$, $m$ for a large integer, and
$$
    b=\lceil10m^\delta\rceil,\quad S=2^b,\quad h=\lceil C_0 b\rceil,
    \quad m^{1/8}\le k\le2m^{3/4},\quad
    j=\lfloor\gamma k\rfloor+p,\quad p=0,1,\quad \lambda=3^k2^{-j}.
$$
Absolute constant factors in the bounds on $k$ are allowed. Take a binary Haar variable $v$, $w=\lfloor\lambda v\rfloor$, $\theta=\{\lambda v\}$. This means that $2^j\theta=[3^kv]_{2^j}$ and $2^jw=3^k v-2^j\theta$, with the least nonnegative representative in brackets. All calculations can use sufficiently long finite binary periods.

In the families $Sv+i$ and $Sw+i$ for $|i|\le10S$, take the first $b$ steps. Each remaining arm at $v$ has the form $3^g v+c$, $0\le g\le b,\ |c|\le e^{O(b)}$, and likewise at $w$. Called its grade, $g$ increases by one at an odd departure. After any number of steps with common unread source $z$, a join within one family means equality of the affine expressions in $z$, including equality of grades. Equal labels remain equal. For true sufficiently large physical inputs through the chosen horizon a join forces equality of marks.

Record
$$
             v\bmod 2^h,\quad w\bmod 2^h,\quad
                         \lfloor2^{4b}\theta\rfloor .             \tag{2}
$$
These records are independent uniform variables. In fact the first may be extended to $j-4b$ bits, since $3^k$ multiplies residues bijectively and the other two records constitute the next $h+4b$ digits of its product. After the initial $b$ dates and the recorded $h$ dates the two lists of affine labels, and the classes of $i$ giving each label, depend only on their own first or second record. Each list has expected size $O(b)$.

For that last assertion attach to $3^g z+c$ a residual $E=c-3^g\beta$ with a chosen common real center $\beta$, initially zero. Upon reading bit $d$ of $z$, the center becomes $(d+\beta)/2$ and the residual becomes $(3^e E+e)/2$ for the arm's fair parity $e$. Thus the conditional mean of its square root in absolute value is at most $\chi\sqrt{|E|}+1$ with $\chi=(1+\sqrt3)/(2\sqrt2)<1$. Among distinct labels at fixed grade the residuals are at least one apart. For $W=\sum(1+\sqrt{|E|})$ over distinct labels, the contribution of large residuals therefore contracts by a fixed factor $\rho<1$ and the other contribution is $O(1+\text{grade range})$. The range at $u$ dates after the initial $b$ is at most $b+u$. Starting from weight $e^{O(b)}$, this proves the assertion at $h$ for large fixed $C_0$.

For a pair with gap $a$ in grade, and residuals bounded by $B$ at a common center, [Pair (P)](../logspace_audit/PAIR.md) gives the following probability of no join in $u$ fresh dates,
$$
                   \ll (1+a+\sqrt{\log(2+B)})/\sqrt u.            \tag{3}
$$
Indeed when the lower arm is taken as input the displacement has absolute value at most $(1+3^a)B$. The two pairs may use different centers.

**Claim.** Given (2), choose two representatives in each family after $h$. For any $\epsilon>0$, the conditional probability that neither pair has joined by $\lfloor m/3\rfloor$ dates after the initial $b$ is at most
$$
                 C_\epsilon b^2m^\epsilon/
                               (\sqrt m\min(k,\sqrt m)).          \tag{4}
$$
It is important here that the bound is conditional on **all three** finite records. Marginal survival separately in the two families would be insufficient.

### 1.1. A comparison over one range of dates

Suppose both pairs are now driven by a common fresh binary input. All grades are $O(m)$, all cross-pair grade separations at least $c_0 k$ with $c_0>0$ fixed, and all residuals at most $m^{C_1}$ in absolute value for fixed $C_1$. Let $c_1 m^{1/8}\le u\le\min(m,k^2/(\log m)^4)$ be integral with $c_1>0$ fixed. Set $D_i=1+a_i/\sqrt u$ for the two within-pair grade gaps $a_i$. Advance $(L-1)u$ dates, using $D'_i$ for the corresponding expressions at the end with scale $Lu$. If $J$ means joint survival in this block, for any $\xi>0$ and a sufficiently large fixed integer $L$ we have
$$
         \mathbb E[1_J D'_1D'_2]\le L^{-1+\xi}D_1D_2              \tag{5}
$$
for all sufficiently large $m$.

First, uniformly at fixed $L\ge4$, with the onset allowed to depend on $L$,
$$
            \Pr(J)\le C\prod_{i=1}^2\min(1,D_i/\sqrt L)            \tag{6}
$$
for an absolute $C$. If one $D_i\ge\sqrt L$, apply (3) to the other pair, observing $\log m=o(u)$. Otherwise take subsequences with $a_i/\sqrt u\to z_i\in[0,\sqrt L]$, ordered within each pair. Continue all four centered parity increments by independent centered fair bits starting at the first grade equality between any two arms. After division by $\sqrt u$ at time scale $u$, this continued array tends to four independent Brownian motions of variance rate $1/4$.

Here are details of this last step. For each two arms the estimate [Haar (3)](HAAR.md) holds with $D$ there replaced by the **full** signed grade gap, including initial grades of polynomial size in $u$. In its proof the absolute drift sum at zero is bounded by $\mathbb E|D_N|-|D_0|\le\sqrt N$. The visit-length and line-intersection arguments use only the odd slopes and their ratio $3^{D_t}$. For (4) there use the same weight estimate on the translated range $|d-D_0|\le2N$ with $|d|\le N^{C_2}$, since the largest two-order allowed is still $O_{C_2}(\log N)$. Here $N$ is proportional to $u$. Before the first equality, every parity pair has known product of signs given the prefix. By Haar (3), uniformly in prefixes through this stopping date, the sum of each such product is $o_{\Pr}(u)$ since every intervening gap is nonzero. Hence the predictable covariation matrix of the continued array at scaled time $t$ tends to $(t/4)I$ uniformly on bounded intervals. After continuation the off-diagonal conditional means of sign products vanish.

For a direct verification of the Gaussian conclusion, take any fixed piecewise constant vector of test coefficients on the scaled time interval. Denote by $Z_l$ the scalar weighted increment at date $l$, already scaled by $1/\sqrt u$, and by $V_l$ its conditional second moment given the past. The increments are centered, $|Z_l|\ll u^{-1/2}$, and $\sum V_l$ tends in probability to the deterministic variance supplied by the matrix above. By Taylor expansion the conditional mean of $\exp(i Z_l+V_l/2)$ is $1+O(u^{-3/2})$. The cumulative exponentials have bounded modulus. Telescoping their expectations therefore gives the Gaussian characteristic function for the sum. This proves joint convergence at finitely many times. Tightness follows coordinatewise from the fair random walk, unchanged marginally by the continuation.

A cross equality during the block has probability $o(1)$ by the marginal fair maximal bounds and $k/\sqrt u\to\infty$. A within-pair tie by the middle of the block costs $o(1)$ on $J$. Indeed all residuals remain polynomial with probability $1-o(1)$ by square-root contraction and a union bound over the block. At the first such tie with observed polynomial residuals, use (3) on the unread source with $a=0$ and at least half a block remaining. We did not condition its future on the residual bounds. Thus in limsup the probability in (6) is at most the probability that both independent limiting ordered gaps remain nonnegative through $(L-1)/2$. This is a closed condition, including the case of initial zero gap. Reflection gives at most $C\prod_i\min(1,z_i/\sqrt L)$. Since the right hand side of (6) without $C$ is at least $1/L$, the subsequence argument proves (6) uniformly with a larger absolute constant.

For the original arms let $Z$ be twice the largest absolute centered increment of any grade over this block divided by $\sqrt{Lu}$. Then $\Pr(Z>z)\ll e^{-c z^2}$ and $D'_i\le1+D_i/\sqrt L+Z$. On $Z\le L^{\xi/8}$, use (6) and $(1+x)\min(1,x)\le2x$ to bound the expectation by $C L^{-1+\xi/4}D_1D_2$. On the complement use the tail and $D_i\ge1$. This proves (5) by increasing $L$.

### 1.2. Aligning the clocks and summing

Use dates counted after $b$. Immediately after the $h$-bit records the gaps are $O(b)$ and residuals bounded by $e^{O(b)}$. Conditional on (2), survival of the first pair to $\lfloor j/3\rfloor$ costs $O(b/\sqrt j)$ by (3) and the extended independence in (2). Now reveal all $j+h$ digits of $v$. The second pair has used only $h$ dates. Its unread variable is $3^k z+d$ where $z$ is the unread part of $v$ and $d$ an integer determined by the prefix. Add $k$ to both its grades and replace its center $\beta$ by $(d+\beta)/3^k$, leaving its residuals unchanged. The common unread $z$ is fresh. Conditional on the prefix, survival of the second pair for $j$ more dates costs $O(b/\sqrt j)$ by (3). Thus the two necessary tests cost $O(b^2/j)$ in total. The two clocks now read $2j+h$ and $j+h$.

We check the bounds needed for the next stage **without conditioning on survival**. All exceptions in this paragraph cost $O(m^{-10})$ given (2), with constants chosen large. At the alignment the first-pair centered grade errors are $O(\sqrt j\log m)$, since through $j-4b$ the marginal walk given the first record is unconditioned, and the remaining $h+4b=O(b)$ dates have bounded increments. Its residuals are then $e^{O(b)}$ by contraction starting from the first record, paying a factor $2^{h+4b}$ to impose the other records. After the $j$ common dates every residual has become polynomial in $m$ and stays so through $m/4$ additional dates by contraction and a union bound, as $j\gg b$. During $j+t$ common dates from alignment the new centered grade changes are $O(\sqrt{j+t}\log m)$ simultaneously for $0\le t\le m/4$. The cross-pair separations thus stay at least $c_0k$ through $t\le k^2/(\log m)^4$ since $k-j/2=\mu k+O(1)$. At scale $u=j$ after those initial $j$ common dates $D_1D_2=O(\log^2m)$.

Use scales $u=j,Lj,L^2j,\ldots$ through the largest $u_*\le d_*=\min(m/20,k^2/(\log m)^4)$, so $u_*>d_*/L$. At each start retain just the bounds available at that prefix, charging the probability of any discarded paths once outside the calculation. By (5) the final expectation of joint survival times $D_1D_2$ on the retained paths is at most
$$
                    O\big((b^2/j)\log^2m\,(j/u_*)^{1-\xi}\big).
$$
There remain at least $m/6$ dates before either deadline for large $m$. Require just first-pair survival there at cost $O(D_1\sqrt{u_*/m})$ from (3) on the current prefix. Using $D_2\ge1$ and $\xi<\epsilon/2$ proves (4).

## 2. A bound for one angular band

Fix a real smooth compactly supported $\psi$ of integral zero with $|\widehat\psi|\gg1$ on $1\le|\xi|\le2$, for example a derivative of a sufficiently narrow smooth bump of mass one. Define
$$
 \begin{aligned}
           B_m(w)&=\int\psi(u) F(w+2^{-m}u)\,du,\\
           s&=m+m^\delta,\qquad G_m(v)=a(v)B_m(s-1+v),\\
           c_k&=\langle G_m,R^kG_m\rangle .
 \end{aligned}
$$
The weight $a$ may be any function with supremum and total variation bounded by a fixed constant. For some $\eta>0$ and suitably small $\delta>0$,
$$
       |c_k|\le c_0\ll m^{-1/2+\delta},\qquad
       \frac1K\sum_{K\le k<2K}|c_k|
            \ll\frac{m^{-\eta}}{\sqrt m\min(K,\sqrt m)}
        \quad(m^{1/8}\le K\le m^{3/4}).                           \tag{7}
$$
For this display $K$ is integral, again allowing fixed factors in its range.

### 2.1. Averaging a real translation and slope

Write $P_e A(t)=\int\psi(u)A(t+eu)\,du$ for $0<e<1/10$. Suppose $\mathcal L$ is a positive measure of mass at most one on $[1/2,2]$ with $\mathcal L(I)\ll |I|+D$ for all intervals $I$. For $|A|,|B|\le1$ supported in $[-10,10]$ we have
$$
   \int\int_0^1\left|\int_0^1 P_e A(t)
                \overline{P_{\lambda e}B(z+\lambda t)}\,dt\right|
                              dz\,d\mathcal L(\lambda)
                      \ll(e^{1/2}+D)^{1/2}.                       \tag{8}
$$
Square by Cauchy–Schwarz and extend the $z$ integral of the square to the real line. With $U=1_{[0,1]}P_e A$, Plancherel gives the bound
$$
      \int |\widehat B(\xi)|^2
          \int|\widehat\psi(-\lambda e\xi)|^2|\widehat U(\lambda\xi)|^2
                                \,d\mathcal L(\lambda)\,d\xi .
$$
At $|\xi|\le e^{-1/2}$ the zero integral of $\psi$ makes its Fourier transform $O(e^{1/2})$ at the displayed arguments. Otherwise the measure on $\lambda\xi$ gives any unit interval mass $O(e^{1/2}+D)$. The sum of the suprema of $|\widehat U|^2$ over consecutive unit intervals is $O(1)$ by the one-dimensional Sobolev inequality there and $\|U\|_2+\|tU(t)\|_2=O(1)$. This proves (8).

For fixed $p=0,1$ take $\mathcal L$ to be the empirical law of $3^k 2^{-\lfloor\gamma k\rfloor-p}$ on $K\le k<2K$. Then $D=O(K^{-\sigma})$ for some fixed $\sigma>0$. Indeed [Renewal §5](RENEWAL.md) gives $\|h\gamma\|\gg h^{-C}$, and a reduced approximating fraction of denominator $q\le\sqrt K$, $q\gg K^{1/(2C)}$, within $O(1/(q\sqrt K))$ of $\gamma$. On each block of $q$ consecutive indices use the translated rational grid with angular error $O(1/\sqrt K)$, allowing one final incomplete block. The map $u\mapsto2^{u-p}$ has bounded inverse derivative on its range. This proves the stated occupancy bound.

### 2.2. Passing to actual physical blocks

Use $X=2^{s-1}$ and the variable $x=X2^v$ for the integral defining $c_k$. The point for its rotated factor is $y=\lambda x$ with $\lambda=3^k2^{-\lfloor\gamma k\rfloor-p}$ and $p=0,1$ chosen to give $X\le y<2X$. Partition $[X,2X)$ independently of $k$ into $N=2^{2b}$ equal intervals, with $b,S$ from §1. Drop intervals meeting a branch boundary. In each remaining interval starting at $x_*$, take full blocks $[Sv,S(v+1))$ with $v$ now denoting an integer index. The normalized loss is $O(1/N+NS/X)$. Freeze the two bounded-variation factors and the logarithmic Jacobian at $x_*$ with integrated error $O(1/N)$, since each branch has bounded total variation after normalizing the Jacobian by $X$. Hence each interval has weight $O(1/N)$ in an upper bound by absolute block integrals.

Within a block put $x=Sv+St$, $0\le t<1$, so $y=Sw+S(\theta+\lambda t)$ with $w,\theta$ as in §1. Set
$$
     e=(\log 2)x_*2^{-m}/S,\qquad z=2^{-4b}\lfloor2^{4b}\theta\rfloor.
$$
Here $\log$ is natural and $2^{-2b}\ll e\ll2^{-b/2}$. On $[-10,10]$ use $A_v(r)=f(Sv+\lfloor Sr\rfloor)$ and $B_w(r)=f(Sw+\lfloor Sr\rfloor)$, extended by zero outside the interval. The two band integrals are
$$
                 P_e A_v(t),\qquad P_{\lambda e}B_w(z+\lambda t)
$$
up to $O(1/N+2^{-m}+2^{-4b}/e)$ uniformly. Indeed the shift $x(2^{2^{-m}u}-1)/(Se)$ is within $O(1/N+2^{-m})$ of $u$ in value and derivative on the kernel support. Changing variables in the smooth kernel gives the same bound in total variation on the integral against any bounded function. The shift at $y$ has the same property with denominator $S\lambda e$. Rounding $\theta$ to $z$ then costs $O(2^{-4b}/e)$ by translating the kernel.

For the first estimate in (7), all inputs in the first window join by the horizon of §1 except with probability $O(b/\sqrt m)$ on Haar periods. To check this, after $h$ dates the expected total residual weight is $O(b)$ and all grades lie between zero and $b+h$. Order labels by grade and test adjacent pairs using [Pair (2)](../logspace_audit/PAIR.md). For gap $a$ and residuals $E,E'$ the normalized displacement is bounded by $|E|+|E'|$. Hence the sum of failure costs is bounded by a constant times the weight plus grade range, divided by $\sqrt m$. A counted join forces equality of all actual labels here since even $\lfloor m/3\rfloor+b$ worst halvings keep the states above the fixed cutoff. The measure calculation on long intervals agrees up to exponentially small error with Haar periods, because $X/(NS)=2^{m-o(m)}$ and at most $\lfloor m/3\rfloor$ bits of the block index are needed. On agreement the band vanishes. This proves the first estimate.

For the second estimate use the classes $C,D$ of the first and second windows after the $h$ dates in §1. Within each class the physical marks have a common value $f_C$ or $f_D$. Use the functions $A_C(r)=1_{\{\lfloor Sr\rfloor\in C\}}$ on $[-10,10]$, zero outside it, and similarly $B_D$. Subtract the mark of the class containing zero on each side, without affecting the convolutions because the kernel has mean zero and all its shifts remain inside the interval. With $C_0,D_0$ denoting these two classes, the absolute block integral is bounded by
$$
       4\sum_{C,D}1_{J(C,D)}
       \left|\int_0^1 P_e A_C(t)
                     \overline{P_{\lambda e} B_D(z+\lambda t)}\,dt\right|.
                                                                    \tag{9}
$$
Here $J(C,D)$ requires survival of both $C,C_0$ and $D,D_0$ through the horizon of §1. This is an absolute value **after** integrating in $t$. In particular the marks themselves have disappeared without assuming any probabilistic law for them.

All discrete tests in (9) depend only on at most $j+h+\lfloor m/3\rfloor+4b$ low digits of $v$. Therefore their averages on a long interval can again be taken over Haar periods at exponentially small cost, since even the trivial bound for (9) is $O(S^2)$. Given the records (2), the integral and class functions are deterministic. Apply (4) to each term. Average the remaining integrals over the independent $z$ grid, replacing it by continuous $z$ at cost $O(2^{-4b}/e)$ per term. The first two records have identical joint law for every $k$, and $e$ on each long interval was fixed independently of $k$. Thus we can take the $k$ average inside these records for each $p$, allowing all intervals by nonnegativity. For each pair of classes the integral average costs $O(2^{-b/8}+K^{-\sigma/2})$ by (8). The expected product of the list sizes is $O(b^2)$ by independence. Combining with (4), the total bound is
$$
            \ll\frac{b^4 m^\epsilon(2^{-b/8}+K^{-\sigma/2})}
                              {\sqrt m\min(K,\sqrt m)}
                       + O(2^{-c b}).
$$
Choose $4\delta+\epsilon<\sigma/32$. This proves (7), for instance with $\eta=\sigma/32$ after adjusting constants.

## 3. Transporting a band through larger scales

Let $\Delta_m F_n(v)=\int\psi(u)F_n(\{v+2^{-m}u\})\,du$. It agrees with $B_m(n+v)$ outside a seam of measure $O(2^{-m})$. Parseval and the bounds $|\widehat\psi(\xi)|\ll \min(|\xi|,|\xi|^{-1})$ give
$$
                     \sum_{m\ge1}\|\Delta_m F_n\|_2^2\ll1
$$
on every octave. Each summand controls the annulus $2^m\le|\ell|\le2^{m+1}$ with a multiplier bounded below in modulus.

For $w\ge m+2$, $m$ large, the translated trit bound [Renewal (14)](RENEWAL.md) yields
$$
    B_m(w)=\tfrac12B_m(w-1)+\tfrac12B_m(w+\gamma-1)
                        +O_P((1+w-m)^{-P})                        \tag{10}
$$
for any fixed $P$. To verify this precisely, change the integral to physical variable $x=2^{w+2^{-m}u}$. Its smooth weight $W$ is supported on a length $O(U)$ interval with supremum $O(1/U)$ and derivative $O(1/U^2)$ where $U=2^{w-m}$. Replacing cell integrals by left-endpoint values costs $O(1/U)$, also after either fixed rescaling. Even inputs give $\sum_y W(2y)f(y)$ by invariance. Odd inputs give $\sum_{y=2\bmod 3} W((2y-1)/3)f(y)$, and replacing the weight by $W(2y/3)$ costs $O(1/U)$. Remove the trit condition with density $1/3$ by partial summation, applying Renewal (14) on subintervals of length $H\ge\sqrt U$ and using trivial bounds on shorter ones. Indeed for $t=\lfloor(\log_2 H)/8\rfloor$ we have $f(y)=f(T^t y)$ throughout by worst-case halving. The resulting two sums are the integrals in (10) with their displayed factors up to rounding errors.

Start an **auxiliary** walk at $n+v$ with iid drops $1,1-\gamma$ of equal probability. For $D=n-s\ge2$ stop on first falling strictly below $s=m+m^\delta$. The expected number of visits to any unit strip is bounded uniformly, since after first entrance a return $t$ dates later requires a total drop at most one and so has exponentially small probability for large $t$. The mean drop is $\mu>0$. Thus summing (10) by strips through stopping costs $O_P(m^{-P})$ for any $P$ by increasing its input exponent. This follows first for capped stopping and then by bounded convergence.

At stopping let $q$ be the count of drops $1-\gamma$. Necessarily the clock and final height are
$$
        t=\lfloor D+v+\gamma q\rfloor+1,\qquad
        s-1+z,\quad z=\{D+v+\gamma q\}.
$$
The reversed word of drops then has every nonempty initial sum at least $1-z$. This is equivalent to no earlier strict crossing, including the equality convention. Write $a(z)$ for the probability that an infinite iid walk of drops satisfies this condition. It is nondecreasing, so is an allowed weight in (7).

Put $T_D=D/\mu$ and
$$
     p_D(q)=\sqrt{2/(\pi T_D)}
            \exp\!\left(-\frac{((2-\gamma)q-D)^2}{2T_D}\right),
                       \quad q\in\mathbb Z .
$$
The stopping mass at $q$ differs from $p_D(q)a(z)$ by at most $e_D(q)$, independently of $v$, where $\sum_q e_D(q)\ll D^{-1/2}\log^C(2+D)$. The Gaussian has bounded total mass and is left unnormalized. For the estimate, outside $|q-D/(2-\gamma)|\le\sqrt D\log D$ both Gaussian and binomial masses have summable superpolynomial tails using $2q-t=(2-\gamma)q-D+O(1)$ and $t\asymp D+q$ for possible $q\ge0$. On the central range Stirling gives $2^{-t}\binom tq=p_D(q)(1+O(D^{-1/2}\log^C D))$ uniformly in the rounding. Conditional on that count the first $J=\lceil C_3\log D\rceil$ reversed letters differ from fair bits in TV by $O(J(\log D/\sqrt D+J/D))$, by sampling without replacement. A violation of the reversed condition after $J$ has **unconditional** probability $O(e^{-cJ})$ by positive drift, so we may pay this absolute error per central $q$ also for the joint event with the specified count. Increasing $C_3$ proves the estimate for large $D$ and bounded $D\ge2$ is harmless.

Let $P_D=\sum_q p_D(q)R^q$ and let $U_D$ translate by $D$ on the circle. With the above weight in $G_m$ we obtain
$$
       \Delta_m F_n=U_D P_D G_m+E_{n,m},\quad
       \|E_{n,m}\|_2\ll_P m^{-P}
              +m^{-1/4+\delta/2}D^{-1/2}\log^C(2+D).             \tag{11}
$$
The probability error here uses Minkowski with coefficients $e_D(q)$ independent of the phase and the first bound of (7) for the **unweighted** band. The seam cost is exponentially small. The squared errors summed over all $m\ge m_0$ with $D\ge2$ have limsup as $n\to\infty$ bounded by $O_P(m_0^{1-2P})$ for $P\ge2$. Split at $m=n/2$. Below it $D\gg n$, above it the consecutive $s$ differ by at least one so the second costs sum to $O(n^{-1/2+\delta}\log^{2C+1}(2+n))$ after squaring.

## 4. The scale comparison and sum

Use a dyadic block $r\le m<2r$ and the same octave $N=4r$ for the entire block. With $D_m=N-s\asymp r$ define $A_H=H^{-1}\sum_{j=0}^{H-1}R^j$ for integral $\sqrt r/20\le H\le r^{3/4}$. We claim
$$
               \sum_{r\le m<2r}\|A_HG_m\|_2^2
                                \ll\sqrt r/H+r^{-c}               \tag{12}
$$
for a fixed $c>0$. In fact the coefficients of $c_k$ from (7) in the two norms $\|A_HG_m\|_2^2$ and $\|P_{D_m}G_m\|_2^2$ are respectively
$$
          \alpha_k=H^{-1}(1-|k|/H)_+,\qquad
          \beta_k=\sum_q p_{D_m}(q)p_{D_m}(q+k).
$$
The explicit Gaussian gives $\beta_0\asymp r^{-1/2}$, $\beta_k\ll r^{-1/2}e^{-c' k^2/r}$ and $|\beta_k-\beta_0|\ll |k|/r$, the latter by its derivative bound. Compare $\alpha_k$ with $\alpha_0\beta_k/\beta_0$. For $|k|\le M=\lceil m^{1/8}\rceil$ their differences cost $O(M^2 r^{-1}m^{-1/2+\delta})=O(r^{-1-c})$ after multiplication by $|c_k|$ and summation. For larger $|k|\le r^{3/4}$ use dyadic blocks of length comparable to $K$ and (7). Up to $K\le\sqrt m$, each block costs $O(r^{-1-\eta})$ using the coefficient supremum $O(r^{-1/2})$. Above that scale the mean of $|c_k|$ is $O(r^{-1-\eta})$ and the coefficient maxima times lengths sum to $O(1)$ by $\sum_{K\le H} K/H\ll1$ and $\sum_{K\ge\sqrt m}(K/\sqrt r)e^{-c'K^2/r}\ll1$ over dyadic blocks. Negative indices give conjugates and the remaining Gaussian tail is negligible. Thus
$$
            \|A_HG_m\|_2^2=\frac{\|P_{D_m}G_m\|_2^2}{H\beta_0}
                                          +O(r^{-1-c})
$$
after reducing $c>0$. In particular the signed contribution of the short correlations is retained. At $N=4r$ the sum of the reference norms squared over $m$ is bounded by Parseval and (11), proving (12).

For (1) take $W=A\sqrt n$ and on each dyadic block $H=\lfloor\min(W/8,r^{3/4})\rfloor$. For $m\le n$ the required range holds at large $r$. On the tested frequencies the multiplier of $A_H$ is bounded below in modulus by an absolute constant, since the summands span an arc of length at most one eighth of a circle. The multipliers of $P_D$ are bounded above. By (11), (12) and the annulus lower bound, the tested energy on a block of $m$ with $n-s\ge2$ is
$$
                 \ll \sqrt r/W+r^{-1/4}+r^{-c}
$$
apart from the squared errors in (11). This applies to a partial block by positivity. Summing over dyadic $r\ge m_0$ through $n$ and then sending $m_0$ to infinity gives $O(1/A)$. For every fixed $m_0$ the finitely many nonzero lower frequencies eventually leave the test by irrationality.

Lastly the annuli with $n-s<2$ have $|\ell|\ge 2^{n-O(n^\delta)}$, in fact $|\ell|\ge 2^{n-n^\delta-2}$. Average $F_n$ over a circle interval of width $2^{-n+3n^\delta}$. The average differs by $o(1)$ in $L^2$ from the original. Outside its seam each physical window fits inside the $[-10S,10S]$ offsets of the dyadic block containing its initial point, now using $b=\lceil10n^\delta\rceil$. The single-list joining estimate in §2.2 with $m=n$ applies to these blocks, by full binary periods and the bounded normalized Jacobian, giving disagreement on $O(n^{-1/2+\delta})$ of the circle. The averaging multiplier tends uniformly to zero on these annuli. Their total energy therefore vanishes. This proves (1) and, with the ordinary mean in [Renewal (2)](RENEWAL.md), gives [Single (3)](SINGLE.md).

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/PAIRS.md
[A]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md

## 5. The negative half-line

The identical estimate (1) holds when $f$ is a bounded mark on positive magnitudes invariant above a fixed cutoff for
$$
                    T_-(2r)=r,\qquad T_-(2r+1)=3r+1 .
$$
This includes $f(x)$ obtained by looking for a specified state on the ordinary signed trajectory started at $-x$. In particular it covers first visits to the fixed point $-1$ and the cycle containing $-5$. We check each sign-dependent use in this proof.

* Write $T_\sigma(y)=(3^e y+\sigma e)/2$, $\sigma=\pm1$, $e=y\bmod2$. Then $T_\sigma^t(y)=\sigma T^t(\sigma y)$ and the count is $Q_t(\sigma y)$. The parity bijection is unchanged. In §1 an affine pair with common source is negated by changing the source $z$ to $-z$ and the two intercepts to their negatives. The unread binary input after negation is still Haar, so [Pair (P) and (2)](../logspace_audit/PAIR.md) hold with displacement negated and absolute costs unchanged. A counted join for the conjugate states is exactly one for the original signed rule. The residual update is $(3^e E+\sigma e)/2$, with the same square-root contraction. The gap sign products, odd slopes, direction incidences, and alignment formula use no intercept sign. The physical integer comparison in §2 remains valid since $T_-(x)\ge x/2$ for $x\ge1$.
* To verify the translated trit input directly from the positive calculation, the complete-block comparison in [Renewal §7](RENEWAL.md) for $T$ works on **any signed interval** of consecutive integers. The aligned complete blocks begin at $m3^a2^l$ with $m$ now any integer. At fixed grade $q$ the shift of the endpoint from the nonnegative reference block is the same $m3^{a+q}$ irrespective of the initial residue class. This is a translation of the integer endpoint and preserves the TV comparisons of that proof. The bounds for partial ends are purely cardinality bounds. Reflecting a positive interval by $y\mapsto-y$ now gives the analog of Renewal (14) for $T_-$, with the trit weight $3\,1_{\{y=1\bmod 3\}}-1$ since $-1=2\bmod3$.
* Thus in (10) the odd contribution for this rule is $\sum_{y=1\bmod3}W((2y+1)/3)f(y)$, still replaced by $\tfrac13\sum_y W(2y/3) f(y)$ with the same error. No other trit condition is used. The real logarithmic walk, its reversed passage test, and the Fourier argument in §§3–4 depend only on the slopes $1/2,3/2$.

Consequently (1) and its deduction of [Single (3)](SINGLE.md) require only the corresponding ordinary mean for the negative rule. The argument here neither prescribes that mean nor equates the probabilities of the negative and positive basins.
