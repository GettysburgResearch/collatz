# Positive pair sums at two scales and a finite limit for all failures

**Proposed theorem with research inputs.** At date t give each starting positive integer x mass $1/x$. Sort the mass by its endpoint and its number of odd departures. Keep all endpoints above two. For two copies ask for the **same endpoint** with a prescribed difference in odd counts. The unshifted sum detects every failure of Collatz. There is also a finite square-difference limit with separate terms for escapes and extra cycles. Two choices of the separation recover the two coefficients, even with infinitely many components of both kinds. We do not know that either coefficient vanishes.

Use $T(2x)=x,\ T(2x+1)=3x+2$, let $Q_t(x)$ count the odd departures, and put $\nu=\log 2-\frac12\log 3$ in natural logs. Define
$$
 R_t(y,k)=\sum_{\substack{T^t x=y\\Q_t(x)=k}}\frac1x,\qquad
 C_t(h)=\sum_{y\ge3}\sum_{k\in\mathbb Z} R_t(y,k)R_t(y,k+h).
$$
Here $R_t$ vanishes off $0\le k\le t$, and h can be any integer. There is no test for a future return, no window in size, no restriction to nonperiodic endpoints, and no filter on the intervening trajectory. One may use all ordered pairs of **distinct** starts in $C_t$ at a cost $O(1)$, since the whole diagonal costs at most $\sum_x x^{-2}$.

## 1. Formulas

A component consists of trajectories meeting, possibly at different dates. Write $d_A$ for the natural density of component A. Denote the escaping components by $\mathcal E$ and the cycles other than $\{1,2\}$, together with their basins, by $\mathcal P$. For $A\in\mathcal P$ let L be its least period, q the number of odd departures in that period and
$$
                    D=q-L/2,\qquad r=D/L .
$$
Use those quantities for the indicated component inside each sum. Under our inputs $r>22/35-1/2>0$. Put
$$
 B=\sum_{A\in\mathcal E}(\nu d_A)^2,\qquad
 P=\sum_{A\in\mathcal P}\frac{L}{D^2}(\nu d_A)^2 .
$$

On the first scale, for $h/t\to z$,
$$
       \lim_{t\to\infty}\frac{C_t(h)}{t}
       =\sum_{A\in\mathcal P}\frac{(\nu d_A)^2}{D}
                                (1-|z|/r)_+.                      \tag{1}
$$
On the second scale, for $|h|/\sqrt t\to a\in[0,\infty)$, **if there are no extra cycles**,
$$
       \lim_{t\to\infty}\frac{C_t(h)}{\sqrt t}
         =\frac B{\sqrt\pi}\int_0^1 v^{-1/2}e^{-a^2/v}\,dv .      \tag{2}
$$
If there is an extra cycle the left side of (2) goes to infinity by (1). In particular $\liminf C_t(0)/\sqrt t=0$ would suffice for full convergence. On the right of (2) the variable v is a fraction of a time interval. Nothing is assumed about the speed of an escaping trajectory.

**Both types of failure on the same scale.** Without any hypothesis on cycles let
$$
 I(a)=\int_0^a \operatorname{erf}(s)\,ds
     =a\operatorname{erf}(a)-(1-e^{-a^2})/\sqrt\pi.
$$
Then with $|h|/\sqrt t\to a$,
$$
 \boxed{\displaystyle
 \lim_{t\to\infty}
 \frac{1}{2\sqrt t}\sum_{y\ge3}\sum_{k\in\mathbb Z}
              \big(R_t(y,k+h)-R_t(y,k)\big)^2
   =2B(a-I(a))+\frac P2(a+I(a)).}                                \tag{3}
$$
These distinct functions of a separate the two unknowns since $I(a)/a$ strictly increases on $(0,\infty)$. For every single fixed $a>0$ both coefficients have strictly positive multipliers. In particular a zero lower limit at $h=\lfloor\sqrt t\rfloor$ is **equivalent** to the full Collatz conjecture under the inputs below. The square sum is $2(C_t(0)-C_t(h))$.

All formulas work as stated with just the finite range $1\le x\le 2^{3t}$ in each row. Indeed each endpoint has at most $2^t$ starts and the supports over distinct endpoint and grade pairs are disjoint. The squared $\ell^2$ cost of all larger inputs is at most $2^t\sum_{x>2^{3t}}1/x^2\ll 2^{-2t}$. The full squared norm is at most $O(2^t)$ by the same estimate. Thus even before the normalizations the truncation errors tend to zero.

## 2. Inputs and comparison

Our inputs are [PR 231, RECORD_CONES][R] including its dependencies and [PR 237, TAILS][T] for a small error in the proof of (3). For context, [PEAKS](../coordinator/PEAKS.md) uses a single balanced grade at a moving endpoint. [PR 237, SQUARE][S] has a square-difference criterion for escape, using weights that include the multiplicative correction along each trajectory. Here the undamped reciprocal mass allows all laps to contribute, and the cycle part of (3) comes from two distinct edges of their distribution. [PR 237, MEET][M] concerns agreement of independent, uniformly sampled starts. [PR 237, LAST][L] obtains the sum of squared escaping densities from last visits. These notes and the present argument concern proposed results in the research branches.

For clarity, the following are the exact estimates we use. Set $D_i(x)=22i-35Q_i(x)$, separate from the lap quantity D above. A strict record at s means $D_s>D_i$ for all $0\le i<s$, allowing $s=0$. A duration j from u is admissible if $D_i(u)\le0$ for all $1\le i\le j$. Write E for the integers $u\ge3$ admitting every j. Let $K_s(k)=2^{-s}\binom sk$ extended by zero. For $u\ge3$ set
$$
 V_u(s,k)=\sum_{\substack{T^s x=u,\ Q_s(x)=k\\s\ \text{a strict record}}}
                 u/x=\lambda_u K_s(k)+e_{u,s}(k).
$$
By [RECORD_CONES (1),(2),(5)][R],
$$
 \lambda_u\asymp\mathbf1_{3\nmid u},\quad
 \|e_{u,s}\|_\infty\ll(1+s)^{-1},\quad
 \|e_{u,s}\|_1\ll(1+s)^{-1/2},\qquad
           \sum_{u\in E\cap A}\lambda_u/u=\nu d_A                \tag{4}
$$
for each component A disjoint from the standard basin. Every such component has positive density. On every extra cycle $q/L>22/35$ by the negative total score in [RECORD_CONES §1][R]. The same section gives $x\gg u2^s3^{-k}$ for strict records at $u\ge3$. Therefore [TAILS (1)][T] at $\beta=22/35$ gives
$$
             V_u(s,k)\ll(1+s)^{-1/2}
                   e^{-c(k-s/2)^2/(1+s)} .                       \tag{5}
$$

Cut at the **first** maximum of $D_i$ from date zero through t. The initial path ends at a strict record, and the remainder is admissible. Conversely any such concatenation has this cut. At an endpoint $y\ge3$ every state traversed is at least three, as the standard cycle cannot be left. Thus
$$
 R_t(y,k)=\sum_{u\ge3}\frac1u
     \sum_{\substack{0\le j\le t,\ j\ \text{admissible from }u\\
                             T^j u=y}}
               V_u(t-j,k-Q_j(u)).                                 \tag{6}
$$
We work in the counting $\ell^2$ norm over $(y,k)$, using $\Delta_h f(y,k)=f(y,k+h)-f(y,k)$. The expansions and estimates that follow justify all these sums in that norm.


## 3. Controlling the sum over roots

For the proof only, split rows into the nonperiodic endpoints and the periodic endpoints. We shall use respectively the following norm scales.
$$
 \begin{array}{c|cc}
            &R_t&\Delta_h R_t,\quad |h|\le H\sqrt t\\ \hline
 \text{nonperiodic} &(1+t)^{1/4}&(1+t)^{1/4}\\
 \text{periodic} &(1+t)^{1/2}&(1+t)^{1/4}
 \end{array}                                                       \tag{7}
$$
Here and below H can be any fixed finite constant. At these scales the contribution of $u>B_0$ to (6) tends uniformly to zero as $B_0\to\infty$.

First handle an octave $U\le u<2U$ with U a power of two. For a fixed $j<\lfloor(\log_2 U)/2\rfloor$ at most $2^j$ of these u give the same y. By (4), $\|V_u(s,\cdot)\|_2\ll(1+s)^{-1/4}$. Cauchy–Schwarz at each y bounds the norm of the fixed-j contribution by $O(2^{j/2}U^{-1/2})$, and summing gives $O(U^{-1/4})$. Differencing costs at most a factor two. For the remaining dates, admissibility requires at least a $22/35$ fraction of odd departures on the first $\lfloor(\log_2 U)/2\rfloor$ dates. By the parity bijection and binomial tail bound there are $O(U^{1-\delta})$ such u for a fixed $\delta>0$. The reciprocal sum over them is therefore summable across octaves. It suffices to prove the uniform bounds (7) for the inner sum in (6) at **one** u, also for any terminal or initial truncation of its j interval.

For nonperiodic y the endpoints at different dates from u are distinct. Squaring and summing gives the desired $O(\sqrt{1+t})$ by $\sum_{s\le t}(1+s)^{-1/2}\ll\sqrt{1+t}$. Differencing again costs at most a factor two. The errors $e_{u,s}$ alone have squared norm $O(1)$ here, by (4) and $\sum_s(1+s)^{-3/2}<\infty$.

On periodic endpoints the errors together have norm $O((1+t)^{1/4})$ by the triangle inequality and $\sum_{s\le t}(1+s)^{-3/4}\ll(1+t)^{1/4}$. We record a small improvement to discard them also in (3). For $s=t-j$ in a dyadic range $S\le 1+s<2S$, interpolate the pointwise bound in (4) with (5) and the elementary Gaussian bound for $K_s$. The resulting pointwise bound, after shifting by $Q_j(u)$, is
$$
        C S^{-7/8}\exp(-c'(k-t/2-Q_j(u)+j/2)^2/S).
$$
At each fixed y the centers from successive visits are spaced by $D\ge1/2$, so the sum of these bounds has supremum $O(S^{-3/8})$. The sum norm across all y and k is $O(S^{1/2})$ by the **original** error bound in (4). The resulting $\ell^2$ norm is $O(S^{1/16})$ on this range. Summing over dyadic ranges costs $O((1+t)^{1/16})$, which is negligible even at the smaller scale in (7).

It remains to check (7) for the binomial part on periodic endpoints. The visits here form a consecutive piece of a single cycle because admissible dates form an initial interval. At fixed y successive j are L apart, and the shifted binomials have centers spaced by D. For two dates with remaining times $s\ge s'$ their inner product is at most
$$
          C(1+s)^{-1/2}
                    \exp(-c (s-s')^2/(1+s)).
$$
Indeed convolution of a reflected binomial and another is a translated binomial of order $s+s'$, and the center separation is $r(s-s')$ with $r\ge22/35-1/2$. Sum first over the smaller remaining time, costing $O(1)$ per s. Summing over s proves the first-column bound.

### A uniform estimate through all periods

For the second column one needs a bound independent of L. Drop the common bounded factor $\lambda_u$ and take Fourier transforms in k with angles $-\pi\le\theta\le\pi$. At each periodic endpoint read the summands in order of **increasing** remaining time, in steps of L. If the smallest such time is b, their transform is, up to a phase,
$$
  \cos^b(\theta/2)\sum_{l=0}^{N_y}
    \left[e^{-\mathrm iD\theta}\cos^L(\theta/2)\right]^l .
$$
The different b are distinct nonnegative integers, at most L of them. By Parseval and the geometric sum bound, the squared norm of the difference is therefore at most a constant times
$$
 \int_0^\pi
  \frac{\min(1,h^2\theta^2)\min(L,\theta^{-2})}
       {|1-e^{-\mathrm iD\theta}\cos^L(\theta/2)|^2}\,d\theta .    \tag{8}
$$
This is $O(|h|)$ uniformly. For $h=0$ it vanishes. On $\theta\ge L^{-1/2}$ the denominator is bounded below by a positive constant and the integral of $\min(1,h^2\theta^2)\theta^{-2}$ suffices. Below that cutoff the denominator is comparable to
$$
              L^2\theta^4+\operatorname{dist}(D\theta,2\pi\mathbb Z)^2 .
$$
In the nearest cell to zero use $D\asymp L$ and bound the integral by $O(|h|/L)$. In the cell nearest $2\pi l$, $l\ge1$, one has $\theta\asymp l/L$ and $d\theta=d(D\theta)/D$. The integral there is at most
$$
       C\min(1,h^2 l^2/L^2)\frac{L}{l^2}
$$
by integrating $(l^4/L^2+u^2)^{-1}$ on the real line. Sum, splitting at $l=L/|h|$, to get $O(|h|)$. This proves (7), including the tail assertion. It uses no bound on the number or lengths of extra cycles.

## 4. The nonperiodic part

By §3 we can work with finitely many u and then increase the cutoff. A fixed u outside E admits only finitely many dates, negligible at all scales in (7). On a bounded component only finitely many dates can give nonperiodic endpoints. For escaping $u,u'\in E$ there are common endpoints precisely when their components agree. In that case choose fixed $j_0,j'_0$ at a common point. Up to finitely many earlier dates, all common endpoints have dates $j_0+l,j'_0+l$ for integers $l\ge0$. The two grades at them differ by a fixed constant. The remaining times differ by a fixed constant as well. This statement allows arbitrarily slow escape.

Replace V by $\lambda K$ using §3. The inner product of the two shifted binomials at a shared endpoint, with one row also translated by h, equals a translated binomial value of order $2s+O(1)$ at displacement $h+O(1)$ from its center, where $s=t-j_0-l$. For $s/t\to v>0$, $|h|/\sqrt t\to a$, multiplication by $\sqrt t$ gives $(\pi v)^{-1/2}\exp(-a^2/v)$ in the limit by Stirling. The bound is $O((1+s)^{-1/2})$ before multiplication. Riemann summation, discarding $s\le\epsilon t$ at normalized cost $O(\sqrt\epsilon)$, gives exactly the integral factor in (2). Sum the weights $\lambda_u\lambda_{u'}/(uu')$ over ordered pairs in the same component using (4). This proves (2) for the nonperiodic part in all cases, and shows it has zero contribution in (1) even for arbitrary shifts by Cauchy–Schwarz.

For (3) subtract that integral from its value at zero. The coefficient of B becomes
$$
 \frac1{\sqrt\pi}\int_0^1 v^{-1/2}(1-e^{-a^2/v})\,dv
                  =2(a-I(a)).
$$
For example both sides vanish at zero and have derivative $2\operatorname{erfc}(a)$ at each $a>0$.


## 5. The two edges of each periodic row

Again truncate to finitely many roots and replace V by $\lambda K$. Fix $u\in E$ reaching a periodic y. The arrival dates at y are $j_0+iL$, $i\ge0$. At t large let J be the last date in this progression at most t, $b=t-J<L$, $N=(J-j_0)/L$ and $M=Q_J(u)$. The binomial row at y contributed by u, before the scalar $\lambda_u/u$, is exactly
$$
        \delta_M*K_b*\sum_{l=0}^N \sigma^{*l},
        \qquad \sigma=\mathcal L(\operatorname{Bin}(L,1/2)-q).
                                                                    \tag{9}
$$
The symbol $*$ means convolution on the integers. Indeed moving back by one lap adds L to the binomial length and subtracts q from the shift.

For this fixed cycle, the potential $U=\sum_{l\ge0}\sigma^{*l}$ satisfies
$$
                  U(k)=D^{-1}\mathbf1_{\{k\le0\}}+O(e^{-c|k|}).   \tag{10}
$$
To see this set $f(z)=z^{-q}((1+z)/2)^L$. Then $f(1)=1,\ f'(1)=-D<0$ and $|f(z)|<1$ elsewhere on the unit circle. The Laurent series of $1/(1-f)$ on an annulus $1<|z|<1+\epsilon$ has coefficients U by absolute convergence of the geometric series there, using $|f(z)|\le f(|z|)$. Subtract $D^{-1}z/(z-1)$. This removes the pole and the difference is analytic on an annulus across the circle. The exponential coefficient bound follows by taking one radius on each side. Constants here may depend on the fixed cycle.

Use $U-\sigma^{*(N+1)}*U$ in (9). The error from (10) is bounded in $\ell^1$ independently of t. The first step function is translated by $M=(q/L)t+O(1)$ and smoothed by at most L fair bits. The second is translated by $M-(N+1)q=Q_{j_0}(u)-q$ and smoothed by $b+(N+1)L=t-j_0+L$ fair bits. Thus (9), to bounded error in $\ell^1$, equals $D^{-1}G_t$, where
$$
            G_t(k)=\mathbf1_{\{k\le\lfloor(q/L)t\rfloor\}}
                        -\Pr\{\operatorname{Bin}(t,1/2)\ge k\}.   \tag{11}
$$
To justify the bounded cost, two integer step functions differ in sum norm by the distance between their thresholds. Couple two binomials of nearby lengths by using the same bits on the common part. The expected threshold difference is bounded for these shifts and length changes. Only finitely many roots are under consideration at this step.

In $\ell^2$, $G_t$ differs from the indicator of $(t/2,(q/L)t]$ by $O((1+t)^{1/4})$, by the same threshold bound in $\ell^1$ and the supremum bound one. Its correlation at shift h divided by t therefore tends to $(r-|z|)_+$ when $h/t\to z$. Every endpoint of the cycle has the same profile, with scalar the sum of $\lambda_u/u$ over retained roots in that component divided by D. There are L endpoints. Let the cutoff on u tend to infinity using (7) and (4), giving (1) since $Lr=D$.

At shifts $|h|/\sqrt t\to a$, both terms in (11) must be kept. Assume $h\ge0$ by symmetry. The squared norm of the shifted difference of the first step is h. That of the second equals
$$
       \mathbb E(h-|Z_t-Z'_t|)_+ ,
$$
for two independent $\operatorname{Bin}(t,1/2)$ variables, by intersecting two length-h intervals. After division by $\sqrt t$ it tends to $I(a)$ by the central limit theorem, since $(Z_t-Z'_t)/\sqrt t$ has limiting density $e^{-x^2}/\sqrt\pi$. The cross term is negligible because the intervals near $(q/L)t$ and near the mean of the binomial are separated by $rt+O(\sqrt t)$, so a binomial deviation of linear size is required. Summing the same scalar squares over endpoints and dividing by two gives exactly the periodic part of (3), with (7) again justifying removal of the root cutoff. This completes the proof.

## 6. An elementary observation about the test

The total mass in the pair sum can also be generated as trajectories first agree. Let $R_t(y,\cdot)$ denote the grade vector at y and $\langle\ ,\ \rangle$ the ordinary inner product. One step adds the row of $2y$ to the row of $(2y-1)/3$ shifted up one grade when the latter is integral. Thus at separation zero
$$
 C_{t+1}(0)-C_t(0)
 =2\sum_{\substack{y\ge3\\y\equiv2\bmod3}}
       \langle R_t(2y,\cdot),R_t((2y-1)/3,\cdot-1)\rangle
                -\|R_t(4,\cdot)\|_2^2 .                         \tag{12}
$$
The subtraction is the mass that has moved from 4 into the standard cycle. The two launch states of each cross term are in the ratio $3+1/((2y-1)/3)$. They form a prescribed affine pair at the preceding date, regardless of how large the inverse trees have grown. The same identity holds with each vector replaced by its grade difference $\Delta_h R_t$ for any fixed integer h, with the corresponding squared difference norm on the left. The pair sum at a given horizon is nonnegative. Individual increments in (12) need not have that property.

[Finite checks](pair_spectrum.py) cover the record partition, the pair recursion, the lap convolution and the binomial edge identity.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/TAILS.md
[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/SQUARE.md
[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/MEET.md
[L]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/addresses/LAST.md

