# A local limit on moving intervals and an off-centre series

**PROPOSED.** We sharpen the trichotomy of [Cycles](CYCLES.md). The normalized middle count there has a limit in $[0,\infty]$. Its finiteness is equivalent to convergence of a series involving a **different, linearly displaced** count. In particular a power saving over $1/m$ for that probability, however small the exponent saving, would imply finiteness of all positive cycles.

We use the positive shortcut $T(2a)=a,\ T(2a+1)=3a+2$, $Q_t$ its first t odd count, and $\gamma=\log_2 3$. For the general local limit we use the translated class comparison [Renewal (14)](../flip_audit/RENEWAL.md). For one of the summability directions we also use the maximal bound [Uniform (1)](../response/UNIFORM.md). Both rest on Renewal's written one-block estimate. The application to cycles additionally uses the separate inputs of Cycles. No estimate on the growth of an escape is assumed.

## 1. A series with three cases

Let $D=[2.1,2.3)$, and let $\#D'$ count the positive integers of a real interval $D'$. Consider the nonnegative series
$$
 S=\sum_{m\ge1}\left(\frac{27}{32}\right)^m
         \#\left\{x\in (32/27)^m D: Q_{5m}(x)=3m\right\}.          \tag{1}
$$
Write
$$
 C_m=\sqrt{\pi m}\left(\frac34\right)^m
         \#\left\{x\in (4/3)^m D: Q_{2m}(x)=m\right\}.
$$
The interval lengths in (1) are one fifth of $(32/27)^m$, so convergence is equivalent to summability of the corresponding probabilities on the nonempty intervals. Initial empty intervals contribute zero. Under the stated inputs,
$$
   C_m\to C\in[0,\infty],\qquad
   \begin{array}{c|c|c}
   \text{nontrivial positive cycles} & C & S\\ \hline
   \text{none} & 0 & 0\\
   \text{nonempty finite family} & (0,\infty)& (0,\infty)\\
   \text{infinite family} & \infty & \infty .
   \end{array}                                                     \tag{2}
$$
The cycle of 1 is excluded throughout. Escaping components are immaterial for both tests. The open estimate is a bound on (1) for the actual map. We give no such bound.

The zero test on (1) already has a direct proof without the local limit. Its finite soundness follows from [Cycles §2](CYCLES.md) since $x3^{3m}2^{-5m}\in D$ on a counted event. For the converse take an index $i=3m$ among the consecutive indices of [Padding §1](PADDING.md). There are more than 400 choices of i before imposing divisibility. The same construction has
$$
       2^{5m-t_i}=b_i(32/27)^m/z_i>1,
$$
since $m\ge M\log(Y/2.25)$, $Y\ge M>4096$ and $(32/27)^m>Y$, in the notation of Padding. Thus $x=2^{5m-t_i}z_i$ contributes. This also shows why testing a finite number of small exponents could miss a cycle.

## 2. The general coefficient

In this section let D be **any fixed bounded interval of positive length in $(0,\infty)$**, and $f$ any fixed function on positive integers taking values in $[0,1]$. Define
$$
 \begin{aligned}
       R_{t,j}&=2^t3^{-j},\\
       a_{t,j}&=\frac{1}{R_{t,j}}\sum_{x\in R_{t,j}D}
                         1_{\{Q_t(x)=j\}}f(T^t x).
 \end{aligned}
$$
Set entries outside $0\le j\le t$ to zero. There is a number $C(D,f)\in[0,\infty]$ such that for any integers $j=j(t)$ with $(j-t/2)/\sqrt t\to z\in\mathbb R$,
$$
       \sqrt{\pi t/2}\ a_{t,j}\ \longrightarrow\ e^{-2z^2} C(D,f).
 \tag{3}
$$
The same holds on subsequences of times. Moreover
$$
          C(D,f)<\infty\quad\Longleftrightarrow\quad
                       \sum_{m\ge1}a_{5m,3m}<\infty.              \tag{4}
$$
For $f=1$ and D as in §1, the estimates of Cycles give exactly the three possible values in (2). We do not claim that $C(D,f)$ is always finite.

## 3. A recurrence with a rapidly decaying error

For $j/t$ in any fixed closed subinterval of $(0,1/\gamma)$,
$$
     a_{t,j}=\tfrac12(a_{t-1,j}+a_{t-1,j-1})+e_{t,j},
          \qquad |e_{t,j}|\ll_{D,B} (1+t)^{-B}                   \tag{5}
$$
for every fixed B, with constants also depending on the subinterval. Indeed the even launches give the first term exactly. The odd launches land at the class 2 modulo 3 in $(3/2)R_{t,j}D+1/2$. Dropping the half-unit shift costs $O(1/R_{t,j})$. The test there depends on the count and endpoint after $t-1$ more steps. By Renewal (14) we can replace the class indicator by $1/3$ at the stated cost, because the interval has log length comparable to t and $t-1$ exceeds one eighth its base-two log length for large t. This gives the second term with multiplier $(3/2)/3$. In particular the estimate uses an **absolute** error per entry. It is not a relative large-deviation estimate.

## 4. Keep the central strip and record entries from outside

Let $I_t=[\lceil2t/5\rceil,\lfloor3t/5\rfloor]\cap\mathbb Z$, and start at $t_0=20$. On these sites let $u_{t,j}=a_{t,j}$. At the initial time use $u_{t_0,j}$ as nonnegative sources. At each later site the source is
$$
    s_{t,j}=\tfrac12\sum_{r\in\{j-1,j\}\setminus I_{t-1}}a_{t-1,r}
                     \ \ \ge0 .
$$
These occur only at the edges. Use $e_{t_0,j}=0$. Define $G_{i,r}(t,j)$ as the probability that a walk at count r and date i with subsequent independent fair increments 0 and 1 stays in the sets $I_l$ at all dates through t and has final count j. At equal dates the kernel is the identity. Iterating (5) **only inside the strip** gives
$$
    a_{t,j}=\sum_{i=t_0}^t\ \sum_{r\in I_i}
                 (s_{i,r}+e_{i,r})G_{i,r}(t,j),\quad j\in I_t , \tag{6}
$$
with $s_{t_0,r}=u_{t_0,r}$.

Write $h_{i,r}$ for the probability of never leaving the strip from that site. It is bounded below by an absolute constant. To see this, prescribe the first L increments toward the centre, choosing either nearer point in a tie. The absolute distance from the centre stays at most $\max(i/10,1/2)=i/10$. Afterwards an exit k dates later needs a centred fluctuation of at least $(L+k)/10$. Hoeffding and a union bound cost at most
$2\sum_{k\ge1}\exp(-(L+k)^2/(50k))<1/2$
for a sufficiently large absolute L. The prescribed part costs $2^{-L}$.

For every **fixed** starting site and the central sequences of (3),
$$
       \sqrt{\pi t/2}\ G_{i,r}(t,j)\longrightarrow e^{-2z^2}h_{i,r}. \tag{7}
$$
Subtract from the unrestricted binomial kernel the paths at their first exit and continue them unrestricted after that exit. For each fixed exit date and count, Stirling gives the same normalized Gaussian limit. Up to date $t/2$ the normalized continuation kernel is bounded absolutely. The total probability of exits after $t/2$ but by t is exponentially small for fixed $(i,r)$, by applying Hoeffding to the unrestricted walk at each of those dates. This justifies the subtraction and proves (7).

There is also a uniform upper bound on $\sqrt{t}\,G_{i,r}(t,j)$ **at all source sites** for such a sequence. For $i\le t/2$ use the maximal binomial probability. For $i>t/2$ an edge source is at distance at least $i/10-1$ from its centre. To reach the prescribed j it needs a deviation of order t in at most t increments, of exponentially small probability, with the equal-date case immediate. A finite number of small t contributes a finite bound.

Consequently, if $\sum s_{i,r}<\infty$, dominated convergence applies to the sources in (6). If the sum diverges, finite subsums and (7) give divergence to infinity since $\inf h_{i,r}>0$. The signed errors contribute a convergent finite limit in either case. Indeed for $i\le t/2$ use the absolute binomial bound and $\sum |e|<\infty$, and for later i use the trivial bound $\sqrt t$ times the rapidly decreasing total error. This proves (3), with
$$
             C(D,f)=\sum_{i,r}h_{i,r}s_{i,r}
                          +\sum_{i,r}h_{i,r}e_{i,r} .              \tag{8}
$$
In particular finiteness depends only on the total nonnegative input from the edges. Equation (8) is not a positivity criterion based on the edge terms alone, since the second sum is signed.

## 5. Reduce the source sum to one ray

A source at the lower edge can come only from $r=\lceil2u/5\rceil-1$ at the preceding date u. Here $\log_2 R_{u,r}=(1-.4\gamma)u+O(1)>\mu u+c u$ with $\mu=1-\gamma/2$ and an absolute $c>0$. Enclose $R_{u,r}D$ in an interval of $2^l$ consecutive integers with $l=\log_2 R_{u,r}+O_D(1)$. By [Uniform (1)](../response/UNIFORM.md) the absolute moments of $Q_u-u/2$ there are $O_{p,D}(u^{p/2})$ for every fixed $p\ge1$, since $u\le\lfloor l/\mu\rfloor$. Thus the lower-edge contribution is summable by Markov's inequality.

At the upper edge the only possible preceding site is
$$
          r=\lfloor3u/5\rfloor+1,\qquad
          \lfloor3(u+1)/5\rfloor>\lfloor3u/5\rfloor .
$$
It contributes exactly $a_{u,r}/2$. Finiteness of the edge sum is equivalent to summability of the ray in (4). Here are both comparisons.

* From $(5m,3m)$ take one odd increment, ending at $(5m+1,3m+1)$, one of the listed preceding sites. Positivity and (5) give $a_{5m+1,3m+1}\ge a_{5m,3m}/2-O_B(m^{-B})$.
* Conversely, from any listed $(u,r)$ advance to the first multiple of five $5m\ge u+5$, with final count $3m$. This requires between zero and $5m-u$ extra ones since $3u/5< r\le3u/5+1$ and $5\le5m-u\le9$. Each selected path costs at worst $2^{-9}$ by (5) up to $O_B(u^{-B})$. There are at most five predecessors assigned to each such m.

The boundedly many steps in either comparison stay in a fixed closed subinterval of $(0,1/\gamma)$ for large indices. This proves (4).

## 6. Scope

The moving factor $2^t3^{-j}$ in the launch interval is essential. Varying j within a Gaussian window in (3) changes the launch scale by an exponential in $\sqrt t$. The conclusion does not give a Gaussian histogram in a fixed octave at its arrival date. The series criterion isolates a genuine large-deviation obligation. A typical-input central limit or a tail tending to zero without a summable rate is insufficient.

[Replay](check_heat.py) checks the exact recurrence, nonnegative entrance terms and bounded paths used in §5. It tests the algebra of the linear system with both actual count tables and artificial sources.
