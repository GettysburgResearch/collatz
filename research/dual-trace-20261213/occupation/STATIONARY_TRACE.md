# The stationary trace outside late visits, and larger power cutoffs

**PROPOSED written theorem, conditional on the cited analytic inputs.** The finite return argument is checked in [LateVisits.lean](LateVisits.lean). Neither a bound on the full, untruncated first moment nor a proof of Collatz is claimed.

Take
$$
 T(2v)=v,\quad T(2v+1)=3v+2,\qquad
 U(x)=(3x+1)/2^{v_2(3x+1)}\quad(x\text{ positive odd}).
$$
Dates for $T$ are called ticks. Dates for $U$ are called odd steps. Put
$$
 \alpha=\log_3 2,\qquad
 H_2(p)=-p\log_2p-(1-p)\log_2(1-p),\qquad
 g=1-H_2(\alpha)+1/351=0.05289347\ldots,\qquad
 a=\frac{g}{1+g}=0.05023630\ldots .
$$
Other logarithms are natural. Fix $\lambda>1$ and let $I_Y$ be the odd integers in $[Y,\lambda Y]$.

## Results

**Late sites.** For every large integer $Q$, let $L=2\,000\,000\lfloor\log_2 Q\rfloor+1$. Then
$$
 \mathcal D_Q=\{y\le Q:\ \exists\,1\le x\le Q,\ \exists\, t\ge L,\ T^tx=y\}
 \qquad\text{satisfies}\qquad
 |\mathcal D_Q|\ll Q^{1-g}(1+\log Q)^2.                          \tag{1}
$$
All sets of integers in this note are positive. The count is over the **union over all clocks and all starting points** through $Q$, allowing excursions arbitrarily far above $Q$. In particular, every periodic site through $Q$ is included. No hitting time from an exceptional starting point needs to be bounded.

**Ordinary trace.** Write $h(y)$ for the canonical all-visit stationary Syracuse trace at the actual integer $y$, normalized as in [the earlier power-cap theorem](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/mass/POWER_CAPPED_ORDINARY_TRACE.md). Write $E$ for the lower semicontinuous stationary density on the ternary integers and $\nu$ for additive Haar probability. For every $0<q<2$ and positive function $w(y)\to\infty$ with
$$
                    w(y)^q(1+\log y)^2=o(y^g),
$$
one has
$$
 \boxed{\quad
 \lim_{Y\to\infty}\sum_{y\in I_Y}
       \frac{\min(h(y),w(y))^q}{y}
        = \frac{\log\lambda}{2}\int E^q\,d\nu .\quad}             \tag{2}
$$
This permits $w(y)=y^s$ whenever $sq<g$. Without **any** cap the same conclusion holds for $0<q<a$, and for $0<q<g$ if periodic sites are omitted. One may include a continuous test of $(y/Y,y\text{ in }\mathbb Z_3)$, replacing the right side by the integral against $dv/(2v)\otimes E^q\,d\nu$ on $[1,\lambda]\times\mathbb Z_3$. Thus natural instead of harmonic sampling is also covered.

With $Q=\lceil 2\lambda Y\rceil$, $M=\lfloor Y^{1-g}\rfloor$, define
$$
 V_M=\{T^t x:1\le x\le M,\ t\ge0\},\qquad
 G_Y= I_Y\setminus(\mathcal D_Q\cup V_M).
$$
The complement in $I_Y$ has size $O_\lambda(Y^{1-g}(1+\log Y)^2)$. For $q=1$ the **uncapped** sum on $G_Y$ tends to $(\log\lambda)/2$. A simultaneous bound for every $S\subseteq G_Y$ and every $1<p<2$ is
$$
                 \sum_{y\in S}\frac{h(y)}{y}
     \ll_{\lambda,p} (|S|/Y)^{1-1/p}+Y^{-27/1000}.                \tag{3}
$$
The exponent $27/1000>g/2$ lets (2) cover orders arbitrarily close to two.

**Genuine real intercept.** Let $\mu_y$ be the full canonical law at $y$ of the real intercept, with zero contribution assigned at odd multiples of three. Put
$$
 (R_*,Z_*)=\left(\sum_{i\ge1}3^{i-1}2^{-(G_1+\cdots+G_i)}\right)_
                    {\mathbb R,\,\mathbb Z_3},
 \qquad \Pr(G_i=e)=2^{-e}\quad(e\ge1)
$$
using independent gaps and the same series in both completions. For every $0<s<a$ and $w(y)\to\infty$ with $w(y)\le y^s$ eventually,
$$
        \sum_{y\in I_Y}\frac{h(y)}y
          \big(\mu_y|_{[0,w(y)]}\big)\otimes\delta_y
         \ \Longrightarrow\
                  \frac{\log\lambda}{2}\mathcal L(R_*,Z_*).         \tag{4}
$$
Here $\delta_y$ is at the integer $y$ in $\mathbb Z_3$. This uses the **full trace amplitude**, including all weighted visits on cycles. The symbol $\Longrightarrow$ denotes weak convergence of finite measures. Testing on proportional subintervals gives the corresponding physical-coordinate statement.

### Earlier results and scope

The [earlier power-cap theorem](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/mass/POWER_CAPPED_ORDINARY_TRACE.md) gives the first moment in (2) for $s<1/64$ and raw moments of orders below $1/128$. [Sparse-set estimates and the intercept window](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/mass/TRACE_POWER_SETS_AND_OFFSET_WINDOW.md) give (4) for $s<1/64$, a version of (3) with an arbitrary inverse-logarithmic error, and higher moments in (2) for polylogarithmic caps. We retain their local occupation argument. The changes are the union bound (1) by returns from failed stages, a second comparison tuned to the size of a test, and the use of certified passage clocks at the growing lower threshold. No result on nonconstant component labels is presumed.

## 1. From failed stages to late sites

Use the bad-stage count of [Wren, Paper 67](https://rstation.ai/problems/collatz/papers/67) with the parameters in [Weaver, Paper 102, equations (5)–(7)](https://rstation.ai/problems/collatz/papers/102). At binary rank $m=\lfloor\log_2 x\rfloor\ge1$, declare $x$ a marker if it does not reach a value at most $2^{\lfloor rm\rfloor}$ by $m+\lfloor m/14\rfloor$ ticks, $r=999999/1000000$. Also mark $1$. The imported count is at most $C(m+1)2^{(1-g)m}$ markers at rank $m$. The exponent is specified, while the constant and onset can inherit ineffectivity.

Starting at any $x\le Q$, the trajectory hits a marker $b\le Q$ in fewer than $L$ ticks. Indeed, from a nonmarker take the first successful passage in the definition. Its endpoint has rank $m'\le rm$ and still lies through $Q$. The decrease of the potential $2\,000\,000m$ pays for every tick taken, since $2\,000\,000(m-m')\ge 2m$. The finite process stops at a marker. No restriction was imposed on the intermediate heights.

For each marker $b\le Q$ record its first **positive-time** return to $[1,Q]$, if any. Include that return and its next $L-1$ iterates in a list. Every late site belongs to this list. To check this, follow a path of $t\ge L$ ticks between two points through $Q$. The marker just found occurs strictly before the terminal point. Its positive-time return exists by the terminal visit. If fewer than $L$ ticks remain from the return, the terminal point is listed. Otherwise apply the same argument from the return. The remaining time strictly decreases. This proves (1), by summing the marker counts through rank $\lfloor\log_2 Q\rfloor$ and multiplying by $L$.

For $V_M\cap I_Y$ either the path from $x\le M$ has $t\ge L$ and was just counted, or there are at most $ML$ choices. This gives the asserted count off $G_Y$. In particular, on any complete path from an arbitrarily high source, every visit to $G_Y$ is in the first $L$ ticks from its first landing through $Q$ and precedes every visit at or below $M$. No point of $G_Y$ is periodic.

There is a useful version for arbitrary intervals. For any map $F$, set $A$ and integer $L\ge1$, let a finite list $B$ contain $F^L(A)$. If $y=F^t x\in A$, $x\in A$, $t\ge L$, take the last date $j\le t-L$ with $F^j x\in A$. From $z=F^{j+L}x\in B$ the first entrance to $A$, allowing time zero, occurs strictly after date $t-L$ on the original path. Consequently $y$ lies in the first $L$ positions from that entrance. This gives at most $L\,|B|$ distinct such sites. For the shortcut map and every interval of $N$ consecutive positive integers, [Weaver, Paper 28 v3, Theorem A](https://rstation.ai/problems/collatz/papers/28) with $L=\lceil\log_2 N\rceil^2$ gives $O(N^{H_2(\alpha)-\xi})$ distinct late sites for some $\xi>0$, after absorbing the squared logarithm. This application concerns $N\ge2$ and a union over arbitrarily many orbits.

## 2. Occupation and passage inputs

These are written external inputs. The proofs of the inputs have not been formalized in this note.

* Let $D=\log(4/3)$, $\kappa=D/2$, and let $d_y$ be the relative natural density among odd sources of the full predecessor basin of odd $y$. At a nonperiodic site $0\le h(y)/y\le\kappa d_y$. At a periodic site with primitive lap survival $\omega$, the upper bound becomes $\kappa d_y/(1-\omega)$, where survival through a set of successive odd departures multiplies $3x/(3x+1)$ at each such $x$. Odd multiples of three have zero trace. The functions $e_k$ given by the infima of the trace on ternary classes of depth $k$ are bounded and locally constant with $e_k\uparrow E$, $e_k(y)\le h(y)$ and $\int E\,d\nu=1$. We use these formulas as in the [earlier power-cap theorem](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/mass/POWER_CAPPED_ORDINARY_TRACE.md), which specifies the Valbuena and Weaver sources.
* For $j\ge0$, $\rho_j(y)=3^j\Pr(Z_*\equiv y\bmod 3^j)$ is periodic of period $3^j$. Its Haar $p$-moments are uniformly bounded for each fixed $1<p<2$ by [Weaver, Paper 9 v2](https://rstation.ai/problems/collatz/papers/9). Equivalently $\rho_j$ is the conditional mean of $E$ given the residue. In particular, for $3^j\le Y$, by full periods in the odd enumeration and Hölder,
$$
             \sum_{y\in S}\rho_j(y)/y\ll_{\lambda,p}
                  (|S|/Y)^{1-1/p}\qquad(S\subset I_Y).             \tag{5}
$$
* Write $\operatorname{Pass}_Q$ for the **first odd** landing at or below $Q$ under $U$, allowing time zero and a failure label. Use the smooth odd source $\mathbf U_X$ of [Weaver, Paper 102, (11)](https://rstation.ai/problems/collatz/papers/102), with mass proportional to a fixed nonnegative bump in $\log_2(n/X)$ supported in $(X/2,4X)$. Let $p_{X,Q}$ be its landing law and $p_{\infty,Q}$ the limiting law at this fixed $Q$. The latter exists by the first-landing input and partial summation. For $X\ge Q$ and sets $A$ of successful labels, equation (19) gives
$$
 p_{X,Q}(A)\ll(1+\log X)(1+\log Q)^2\big(|A|/Q+Q^{-g}\big).
                                                                    \tag{6}
$$
With $\gamma=1.001$, for $X>Q^\gamma$ and large $Q$, equation (20) and summation on $X,X^\gamma,X^{\gamma^2},\ldots$ give
$$
 \sup_A |p_{\infty,Q}(A)-p_{X,Q}(A)|
                         \ll e^{-c(\log\log X)^2}.                   \tag{7}
$$
Indeed the first input to (20) is $X^{1/\gamma}>Q$ and the subsequent log-log arguments increase by the constant $\log\gamma$. Reducing $c>0$ covers the sum. The error for a nonnegative test vanishing at failure is at most its maximum times this bound.

We use (7) at two different choices of $X$. At $X=Q^\xi$, $\gamma<\xi_1\le \xi\le \xi_2<\gamma^2$ with fixed $\xi_1<\xi_2$, it gives errors smaller than every inverse power of $\log Y$. For sparse tests put $\Delta=|A|/Q+Q^{-g}$. For every fixed $\epsilon>0$ one has
$$
 p_{\infty,Q}(A)\ll_\epsilon (1+\log Q)^3
                      \Delta^{1-\epsilon}\qquad(0<\epsilon<1).
                                                                    \tag{8}
$$
For $\Delta\ge1/2$ this is immediate. Otherwise choose
$\log X=2(\log Q)\exp(C\sqrt{\log(1/\Delta)})$. With $C$ large enough the error in (7) is $O(\Delta)$. Equation (6) then gives (8) since $\exp(C\sqrt u)\ll_\epsilon\exp(\epsilon u)$.

## 3. Work at the first landing

Let $\Phi_S(z)$ count all visits to $S\subseteq G_Y$ starting from the odd landing $z\le Q$, and put $\Phi_S(\infty)=0$. The definition of $G_Y$ makes this test at most $L$. All its visits occur before reaching $M$. They are distinct because no member is periodic. Any high starting odd source has all its visits to $S$ after or at the first odd landing through $Q$. Thus
$$
              \int\Phi_S\,dp_{\infty,Q}=\sum_{y\in S}d_y.           \tag{9}
$$
This identity uses only finitely many target densities at each $Y$.

We first record a local upper bound also used in the marked argument. Suppose $M'\ge c_1Y^{1-g}$, $M'<Y$, and a nonnegative landing test $\Phi$ vanishes on failure, is $O(\log Y)$, and counts at most all visits to $I_Y$ before the first odd passage through $M'$ from the landing. Then
$$
            \limsup_{Y\to\infty}\int\Phi\,dp_{\infty,Q}
                                      \le \frac{\log\lambda}D.       \tag{10}
$$
If its counted sites are confined to $S\subseteq I_Y$, one also has
$$
             \int\Phi\,dp_{\infty,Q}
       \ll_{p,\lambda} (|S|/Y)^{1-1/p}
                          +O_{B,\lambda}((\log Y)^{-B})             \tag{11}
$$
for every fixed $1<p<2$, $B>0$, with dependence on $c_1$ and the test bound understood.

Here are details retaining the physical source. By (7) one may average the local source $\mathbf U_X$ over uniform $\log X\in[\xi_1\log Q,\xi_2\log Q]$. Its starts exceed $Q$ for large $Y$. For $K=\lfloor(\log Y)/2\rfloor$, couple its first $K$ gaps to independent positive geometric gaps $G_i$ of mass $2^{-e}$, and its height to $Xv$ for a bounded $v$ bounded away from zero, independent of the gaps. Specifically choose $v$ with density proportional to the source bump in $\log_2 v$. Round $Xv$ to the nearest member of an independently uniform odd class modulo $2^{b+1}$, $b=\lfloor 0.9\log_2Y\rfloor$. Integrating on each rounding interval and using the bounded derivative of the scaled bump gives total variation $O(2^b/X)$ from the smooth discrete law. The relative error in height is also $O(2^b/X)$. Extend the class by independent upper bits. A prescribed list of positive odd gaps of total $s$ occupies one odd class modulo $2^{s+1}$, so the gaps agree until overflow. The probability of total exceeding $b$ is at most $(5/3)^K(4/5)^b$, a negative power of $Y$.

Write $V_j=(G_1+\cdots+G_j)\log2-j\log3$. If passage through $M'$ fails by $K$ on coupling success, the true orbit formula gives
$$
           V_K\le (g+\gamma^2-1)\log Y+O_\lambda(1)+K/(3M').
$$
Here every previous odd departure exceeds $M'$, so its logarithmic correction is at most $1/(3M')$. But $\mathbb E V_K=DK$ and $D/2>g+\gamma^2-1$. An exponential tilt bounds the failure probability by a negative power of $Y$, since the moment generating function exists near zero. Such failures and coupling errors cost $o((\log Y)^{-B})$ for every $B$ by the test bound.

For (10), all remaining counted visits occur at $j\le K$ where
$$
       \log X+\log v-V_j\in
       [\log Y-o(1),\,\log(\lambda Y)+o(1)].
$$
The error is uniform. Put $u_i=\xi_i\log Q-\log Y$. At given $j,v,V_j$ the fraction of the log-scale interval satisfying the display is at most $(\log\lambda+o(1))/(u_2-u_1)$ and it vanishes unless $V_j\in[u_1-C,u_2+C]$ for a fixed $C$. The sum of those probabilities over $0\le j\le K$ is at most $(u_2-u_1)/D+o(\log Y)$. In fact, outside indices with $Dj$ in that band widened by $\epsilon\log Y$, exponential tilting costs $O_\epsilon(Y^{-c_\epsilon})$ per index. Count the other indices, then send $\epsilon\downarrow0$. This proves (10).

For (11), the averaged smooth law gives each start $x$ mass $O(1/(x\log Y))$, since only a bounded length of the log-scale interval can contribute. For a retained visit to $y$ at odd step $j$ with actual total binary duration $S_j$,
$$
              1/x\le 2\cdot 3^j 2^{-S_j}/y .                       \tag{12}
$$
Indeed the correction product through that step is at most $\exp(K/(3M'))\le2$. For a fixed $y$ each gap list specifies at most one $x$. The reversed list must give $y$ modulo $3^j$ by the affine recurrence, so summing (12) over those lists gives at most $2\rho_j(y)/y$. As $3^K\le Y$, (5) and summation over $K+1$ dates prove (11). In particular (9)–(11) apply to $\Phi_S$ with $M'=M$.

## 4. A second bound for sparse sets

Fix $S\subseteq G_Y$ and put
$$
     A=\{z\le Q\text{ odd}:\Phi_S(z)>0\},\qquad \delta=|S|/Y .
$$
Take $z$ uniform among positive odd integers through $Q$ and $m=\lfloor\log_2Y\rfloor$. The shortcut parity words through tick $m$ have probabilities at most $O_\lambda(2^{-m})$ since each word specifies one class modulo $2^m$. We use the estimate
$$
     |A|/Q\ll_{\lambda,p}
           (1+\log Y)\delta^{1-1/p}+Y^{-b_0},
              \qquad b_0=0.0275,\qquad 1<p<2.                    \tag{13}
$$

Indeed, except for probability $O_\lambda(Y^{-b_0})$, the true first $m$ ticks visit $[1,M]$ by date $m$, and have at most $\alpha\log_2Y$ odd departures. To see the first assertion, on avoidance the actual trajectory satisfies
$$
         M<T^mz\le Q\,3^{J_m(z)}2^{-m}\exp(m/(3M)),
$$
where $J_m$ counts odd departures. Hence $J_m(z)\ge\alpha(1-g)m-O_\lambda(1)$. For the second failure the threshold is at least $\alpha m$. Both binomial upper tails have the claimed power bound, since
$$
             1-H_2(\alpha(1-g))>0.0276>b_0 .
$$
For checking the decimals, $0.63092975<\alpha<0.63092976$, $0.0528934<g<0.0528936$ and $0.5975575<\alpha(1-g)<0.5975579$. These inequalities and the entropy bound follow for instance by summing $\log x=2\sum_{j\ge0}t^{2j+1}/(2j+1)$ at $t=(x-1)/(x+1)$ through $j=60$, with a geometric remainder.

On the remaining starts, any visit of interest precedes the first raw passage through $M$. In fact after such a passage the next odd value is at most $M$ as well. Thus the visit has odd grade $0\le j\le\alpha\log_2Y$ and $3^j\le Y$. All preceding departures exceed $M$. Now use (12) with $x=z$ and the error bound $m/(3M)$ instead. Each atom of the uniform starting law is $O(1/z)$. Summing over $j$ and $y\in S$ by (5) proves (13).

By (8), (9), (13) and $\Phi_S\le L$,
$$
 \sum_{y\in S}d_y
   \ll_{\epsilon,p,\lambda}
   (1+\log Y)^5
   \left(\delta^{(1-1/p)(1-\epsilon)}
                +Y^{-b_0(1-\epsilon)}+Y^{-g(1-\epsilon)}\right).
$$
To obtain (3) for a prescribed $p<2$, first use a slightly larger exponent $p'<2$ here. Choose $\epsilon>0$ so that $(1-1/p')(1-\epsilon)>1-1/p$ and $b_0(1-\epsilon)>0.027$. For $\delta\le(\log Y)^{-B_1}$ with sufficiently large fixed $B_1$, absorb all logarithms into the strict gaps in the exponents. For larger $\delta$ use (11) with $B>B_1$. This yields (3), even with $d_y$ on the left instead of $h(y)/y$.

## 5. From set estimates to moments

Equations (9) and (10) imply
$$
          \limsup_{Y\to\infty}\sum_{y\in G_Y}h(y)/y
                 \le \kappa\log\lambda/D=(\log\lambda)/2 .
$$
The matching lower bound follows by using $e_k$ at fixed $k$. Its sum over the excluded sites is $o(1)$ by (1), and summing the remaining progressions gives $(\log\lambda)\int e_k\,d\nu/2+o(1)$. Now send $k\to\infty$. This also proves the joint weak law on the good sites under normalized harmonic sampling. Indeed
$$
 \lim_{Y\to\infty}\sum_{y\in G_Y}(h(y)-e_k(y))/y
     =(\log\lambda)(1-\textstyle\int e_k\,d\nu)/2\longrightarrow0
                           \quad(k\to\infty).
$$
Fixed ternary residue classes are equidistributed on every proportional subinterval. Thus testing against bounded Lipschitz functions, then approximating $E$ by $e_k$, identifies the joint limit of $(y/Y,y,h(y))$ with $(v,Z,E(Z))$ under the corresponding product law. Removing the good-set restriction or clipping $h$ at a diverging $w$ does not change this weak limit.

For $0<q<1$, the good first moment already gives uniform integrability of $h^q$ there. For $1\le q<2$ let $v_T$ be the fraction relative to $Y$ of good sites with $h(y)>T$, $T\ge1$. From (3),
$$
       T v_T\ll_{p,\lambda} v_T^{1-1/p}+Y^{-27/1000},
       \qquad
       v_T\ll_{p,\lambda} T^{-p}+Y^{-27/1000}/T .
$$
Choose $q<p<2$. The first term integrated against $qT^{q-1}$ past a large fixed cutoff goes to zero with that cutoff, uniformly in $Y$. The second term only needs to be integrated up to $O_\lambda(Y^{g/q})$ by the cap. It contributes
$$
             O_{q,\lambda}\big((1+\log Y)
                 Y^{-27/1000+g(q-1)/q}\big)=o(1)
$$
because $g(q-1)/q<g/2<27/1000$. The lower endpoint term in the tail integral has the same control. Off $G_Y$ the contribution of the capped $q$-moment is $o(1)$ by the little-oh assumption on $w^q$ and (1). This proves (2), also with continuous bounded tests as stated.

Without a cap, nonperiodic sites off $G_Y$ contribute $O_\lambda(Y^{q-g}(1+\log Y)^2)$ by $h(y)\le\kappa y$. On a cycle $C$ with $n_C$ odd sites in $I_Y$, the lap survival satisfies
$$
    1-\omega_C\ge 1-\exp\!\big(-n_C/(3\lambda Y+1)\big)
                              \gg_\lambda n_C/Y.
$$
All sites of that cycle have the same density $d_C$. Hence the sum of $h(y)$ over its sites in the interval is $O_\lambda(Y^2 d_C)$. The sum of these densities over the finitely many cycles meeting the interval is at most one by disjointness. With (1), concavity for $0<q<1$ gives
$$
 \sum_{y\in I_Y\ {\rm periodic}} h(y)^q/y
       \ll_\lambda Y^{-1}\big(Y^{1-g}(1+\log Y)^2\big)^{1-q} Y^{2q}
       =o(1)\qquad(q<g/(1+g)).
$$
This proves both raw moment claims.

## 6. Retaining the real intercept

Use [the full marked theorem, equations (1) and (4)](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/mass/REAL_OFFSET_ORDINARY_TRACE.md) as written inputs. The first is vague convergence to the right side of (4) before the restriction on $\mu_y$. The second identifies the marked trace at fixed $Y$ with $\kappa$ times the limiting expectation from a far smooth odd source of the full weighted occupation. More precisely each actual visit $y_j=U^j x$ contributes at mark
$$
           R_j=y_j(1-b_j),\qquad b_j=\prod_{i<j}
                       \frac{3y_i}{3y_i+1}
$$
with weight $b_j$. The identification applies to continuous compactly supported functions of the real mark, including at periodic sites with all lap weights.

It suffices to bound the total mass of the restricted measures from above by $(\log\lambda)/2+o(1)$. Vague convergence still holds after restriction since the cutoff diverges uniformly on $I_Y$. Choose $B=2(\lambda Y)^s$, dominate the restriction by a continuous function between zero and one equal to one through $B/2$ and zero above $B$, and use the weighted occupation identity. Drop the weights for the upper bound. From the first odd landing through $Q$, reset the running survival to one. This can only decrease the intercept on the remaining path, and all visits of interest occur from that landing onward.

On any actual path the number of visits with $y_j\in I_Y$, $R_j\le B$ is $O_\lambda(B+1)$. Indeed, at each such visit $b_j\ge1-B/Y$ and every previous interval visit cost a factor at most $1-1/(3\lambda Y+1)$. All counted visits precede the first odd passage through
$$
                         M'=\left\lfloor\frac{Y}{6(B+1)}\right\rfloor,
$$
because even one prior departure from $z\le M'$ forces $R_j\ge y_j/(3z+1)>B$ for large $Y$.

Call an odd landing $z\le Q$ bad if it fails to reach $M'$ within $C\log Q$ odd steps, for a sufficiently large fixed $C$. The certified-stage proof of [Weaver, Paper 102, Lemmas 3–4, (13)–(18)](https://rstation.ai/problems/collatz/papers/102) yields
$$
        \#\{\text{bad }z\}\ll Q(1+\log Q)^3 (M')^{-g}.            \tag{14}
$$
For clarity, in each rank $k$ meeting $(M',Q]$ the count of **uncertified** starts is bounded by $C'(k+1)2^k(1+\log M')^2(M')^{-g}$ by the initial bad count and (18). Every other source has a first shortcut passage by $O(k+1)$ ticks from Lemma 3. If this first passage ends at an even number, subsequent halvings reach an odd value through $M'$ without another odd departure. The odd-step passage time is therefore at most that tick bound. Sum over the ranks. Labels already through $M'$ do not fail.

Combining (8) and (14), all bad landings contribute to the limiting upper bound at most
$$
     O_{\epsilon,\lambda}\left((1+\log Y)^6
                 Y^{s-(1-s)g(1-\epsilon)}\right)=o(1)
$$
by choosing $\epsilon>0$ sufficiently small, since $s<g/(1+g)$. At fixed $Y$ the reset count is a bounded function of the landing label even if its actual orbit never reaches the floor, so the use of the limiting landing law is legitimate. On the other labels it is $O(\log Y)$ and $M'\gg_\lambda Y^{1-g}$ since $s<g$. Apply (10) to the test counting reset visits on these other labels, zero elsewhere. Multiplication by $\kappa$ proves the required upper bound. This proves (4).

## Lean scope and the remaining issue

From this directory run `lean -DwarningAsError=true LateVisits.lean` in Lean 4.36.0 with Std. `LateVisits.rank_hit` checks the rank potential, `marker_cover` checks the positive-time returns, and `marker_bound` counts the list of late sites. The separate `cover`, `bound` and `early` results cover the arbitrary-interval image argument. The six printed axiom lists were `[propext, Classical.choice, Quot.sound]`. The analytic inputs, asymptotic estimates, identification of the trace and occupation arguments are written mathematics.

For any fixed source $x$, every one of its visits to $I_Y$ lies in $V_M$ once $Y$ is sufficiently large. Thus all visits from $x$ at large heights could lie on the exceptional sites of the uncapped calculation. On a hypothetical escaping ray the untruncated $h(y)/y$ stays bounded away from zero, whereas the contribution of that ray to (2) for $q=1$ tends to zero by (1) and the cap. A bound untruncated both in amplitude and in the real intercept would have to address those visits. The estimates above do not exclude an escaping component or an additional cycle.
