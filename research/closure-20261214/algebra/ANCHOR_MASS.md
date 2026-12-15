# The reciprocal mass at one anchor level

**Proposed written theorem.** We give two descriptions of horizontal sections of the ordinary shortcut graph, at fixed net excess of odd over even departures. All quantities use positive integers and exact first passages. The inverse limits in [HEIGHT_TRACE](HEIGHT_TRACE.md) give the finite height profiles and their variations. The clocks on those profiles follow a one-sided first-passage law. We also use [PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md) and [PR 230, FOUR](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/FOUR.md), with the analytic inputs of those notes.

Write $T(x)=(3^e x+e)/2$ with $e=x\bmod2$, $q_t(x)$ for the number of odd departures, $R_t=2q_t-t$, $D_t=22t-35q_t$, and $\nu=\log2-\tfrac12\log3$. Use the true anchors
$$
              \mathcal A=\{x\ge1:R_t(x)>0\text{ for every }t\ge1\}.
$$
Membership in $\mathcal A$ can be tested through $O(1+\log x)$ steps by [DENSITY](DENSITY.md).

## 1. Two terminal profiles

For $h\ge1$ define
$$
        a_h=\sum_{x\in\mathcal A:\ T^n x=1,\ R_n(x)=h
                         \text{ for some }n\ge0}\frac1x .
$$
The surplus at a visit to one is independent of which visit is used. Each sum is finite, even though the source set may be infinite. With $d_1$ the ordinary density of the basin of one, we have
$$
 \boxed{\quad
          \sum_{h\ge1}|a_{h+1}-a_h|<\infty,\qquad
                  a_h\longrightarrow\nu d_1 .
      \quad}                                                             \tag{1}
$$
In particular the lower bound $\limsup a_h\ge\nu$ would suffice for full Collatz.

Now suppose C is an escaping component. Normalize an integer k at one reference state and on the component use
$$
                 k(Tx)=k(x)+2(x\bmod2)-1 .
$$
This is well defined since each path in C meets the reference orbit and no state recurs. Write $d_C$ for its ordinary density. Define
$$
     E_C=\{u\in C:D_t(u)\le0\ \forall t\ge1\},\qquad
     b_j=\sum_{x\in C\cap\mathcal A:\ k(x)=j}\frac1x
                       \qquad(j\in\mathbb Z).
$$
Use $\lambda_u$ of RECORD_CONES (1), zero at nonunits. There is the estimate
$$
 \boxed{\quad
   \sum_{j\in\mathbb Z}\left|b_j-
         \sum_{\substack{u\in E_C\\ k(u)\ge j}}\lambda_u/u\right|
                     \ll \sum_{u\in E_C}1/u\ll d_C .
       \quad}                                                            \tag{2}
$$
In particular all these sums at individual j are finite. The positive sequence $b_j$ has bounded variation and limits $\nu d_C>0$ at $-\infty$ and zero at $+\infty$. All constants in (2) are absolute. The profiles concern permanent positive surplus only. Allowing all forward prefixes would remove the absorbing boundary used in the proof.

With x sampled proportionally to $1/x$ from the defining sets of $a_h$ and $b_{-h}$, respectively, there is the common limit for every $v>0$,
$$
         \lim_{h\to\infty}\Pr\{\log x\le\nu v h^2\}
                       =2\big(1-\Phi(1/\sqrt v)\big),                     \tag{3}
$$
where $\Phi$ is the standard Gaussian cumulative distribution. For $a_h$ the time to the first visit to one divided by $h^2$ has this limit too. No uniformity in C is asserted for (3).

## 2. The clock of a strict first passage

Retain the inverse notation of HEIGHT_TRACE. Let $J_{h,t}(z)$ be the part of its strict measure $J_h(z)$ at length t. For the simple symmetric walk put
$$
 f_h(t)=\frac h t\,2^{-t}\binom{t}{(t+h)/2}\qquad(t\ge1,\ h\ge1),
$$
interpreted as zero for invalid indices and nonpositive times. This is the first arrival law at level h, by reflection. We need the following estimate, uniform in h and z,
$$
          \sum_t\|J_{h,t}(z)-f_h(t)\mu_z\|_*\ll h^{-1}.                   \tag{4}
$$

For clarity, split the error (6) of HEIGHT_TRACE by new surplus r. More explicitly write $B_{t,r}$ for the surviving measure at time t and surplus r, extended by zero at $r\ge h$, with $B_{0,0}=\delta_0$. For $t>0$ and $r\le h$ use
$$
     E_{t,r}^{(h)}
        = B_{t,r}+{\bf1}_{r=h} J_{h,t}
            -\tfrac12\big(B_{t-1,r-1}+B_{t-1,r+1}\big).
$$
At time zero set $E_{0,0}^{(h)}=\delta_0$ with all other cells zero. A zero extension bit supplies exactly half its old cell, while the error in a one extension comes from the preceding surplus cell. The proof of (6), which sums the absolute errors over the separate odd counts, therefore gives
$$
               \sum_r\|E_{t,r}^{(h)}\|_*\ll_B(1+t)^{-B}
$$
for every B, uniformly. The same holds without the barrier, and for $t<h$ the errors are identical to those without a barrier. The sum of all the latter errors is $\mu_z$.

Iterate the killed walk. A signed injection at time u and surplus $r<h$ contributes $E_{u,r}^{(h)}f_{h-r}(t-u)$ to the first-passage measure. At $r=h$ use $f_0(0)=1$ and $f_0(s)=0$ for $s\ne0$. This is an exact finite identity at each t. Terms with $u>h/2$ can be discarded in the sum norm at cost $O_B(h^{-B})$ for any B, and likewise for the tail of the sum defining $\mu_z$.

For the remaining terms, $|r|\le u$ and $r\equiv u\bmod2$. We have
$$
          \sum_t |f_{h-r}(t-u)-f_h(t)|\ll u/h \qquad(u\le h/2).
$$
Indeed for an adjacent up step at level distance $m\ge2$, the ratio $f_{m-1}(t-1)/f_m(t)$ on the support of $f_m$ is
$$
                       \frac{m-1}{m}\frac{t+m}{t-1}.
$$
The absolute deviation from one is $O(1/m+m/t)$. The mean of $1/t$ is at most $1/m^2$, by integrating the generating function
$$
          \sum_t f_m(t)s^t=\left(\frac{1-\sqrt{1-s^2}}s\right)^m
$$
against $ds/s$ over $(0,1)$ and substituting $s=1/\cosh v$, giving $\int_0^\infty e^{-mv}\tanh v\,dv$. The generating function follows by conditioning on the first step at distance one and then concatenating successive arrivals. The adjacent down step has the same sum norm error by the walk recurrence. Concatenate u such steps, with each level distance before moving at least $h/2$, and use the trivial estimate for small h. Summing the errors with weights $O_B((1+u)^{-B})$ proves (4).

At any fixed finite-trace z the corresponding unrestricted measure $W_{h,t}$ satisfies
$$
          \lim_{h\to\infty}
          \sum_t\|W_{h,t}(z)-f_h(t)\mathcal F^z\|_*=0.                   \tag{5}
$$
Use HEIGHT_TRACE (8), with the first-passage time shifted by $|u|$ on a given last minimum prefix u. For fixed u use (4), the Lipschitz bound of the fixed affine map and the adjacent estimate just proved. Terms ending exactly at u disappear for all sufficiently large h. Domination follows from $O(A_u)$ for the sum over t for that u and summability over all prefixes in $\mathcal N$. The argument gives no rate uniform in a moving target.

## 3. Passage to integers

On every simple positive segment from x to u the real mark satisfies
$$
                  u-\beta=A x\ge c_0u
$$
with absolute $c_0>0$. Indeed the distortion is the product of $1+1/(3y)$ over odd departures y, uniformly bounded by the simple-segment packing in RECORD_CONES §1. Thus the function $g_u(\beta)=u/(u-\beta)$ on these marks extends, by freezing beyond $(1-c_0)u$, to a test of bounded Lipschitz norm uniformly for $u\ge1$.

For an anchor reaching one, the first arrival necessarily goes through $4,2,1$. Hence the path to four has total surplus $h+2$ and every nonempty forward prefix has positive surplus. Conversely every such path gives an anchor reaching one with surplus h, since the two subsequent decreases still leave it positive and the later loop has zero total. Four is nonperiodic, so no start occurs twice. Thus
$$
                      a_h=\tfrac14 W_{h+2}(4)(g_4).
$$
HEIGHT_TRACE gives finite variation and limiting value $\mathcal F^4(g_4)/4$. To identify it, sum all inverse words at four of fixed length t, with no stopping condition. Their measure with weights A and marks $\beta$ converges to $\mathcal F^4$ by the same last-minimum decomposition as in HEIGHT_TRACE. For each fixed prefix u the strict remainder of length $t-|u|$ tends to $\mu_{4_u}$ by TERNARY_TRACE (4), with $4_u$ denoting the inverse endpoint of u started at four. The total masses are bounded by $O(A_u)$ at each u. Thus $\mathcal F^4(g_4)/4=\lim_t\sum_{T^t x=4}1/x=\nu d_1$ by FOUR. The ordinary density agrees with its logarithmic version by DENSITY. This proves (1), including positivity of the limit.

For C, the first maximum of the scores D on the forward path from x gives the unique cut at some $u\in E_C$ of RECORD_CONES. Every such u is in $\mathcal A$ since $2D_t=9t-35R_t$. The prefix to u has strictly positive D on every nonempty suffix, exactly the strict inverse condition. To make x a true anchor it is necessary and sufficient to have positive R on every nonempty prefix through this cut. For a nonempty prefix to u that condition is precisely inverse first passage to level $k(u)-k(x)>0$. For an empty prefix we use $J_0=\delta_0$. Hence
$$
                   b_j=\sum_{u\in E_C,\ k(u)\ge j}
                                \frac{J_{k(u)-j}(u)(g_u)}u .
$$
Now $\mu_u(g_u)=\lambda_u$ by the fixed-length strict trace limit and RECORD_CONES (2), summing the latter over all odd counts. The rapidly summable error of HEIGHT_TRACE (5) gives (2), using $\sum_{E_C}\lambda_u/u=\nu d_C$ and the two-sided comparison in RECORD_CONES (5). To see positivity at every level j, take a sufficiently late maximum on a tail of the reference path. Its state u is a unit and $k(u)>j$ since $D_t\to-\infty$ on this path. Apply HEIGHT_TRACE (7).

Finally along a contributing inverse word of length t and surplus l ending forward at u we have
$$
          \log x=\nu t-\tfrac12(\log3)l+\log u+O(1)
$$
by the bound on the mark. From reflection and the central limit theorem the law $f_l$ of the first arrival time divided by $l^2$ has the limit on the right in (3), since the event is a maximum of the walk up to time $\lfloor vl^2\rfloor$ reaching l. For $a_h$ use (5) at four with $l=h+2$. For $b_{-h}$ use (4) at each fixed u with $l=h+k(u)$, and pass to the sum by domination with $O(1/u)$ on $E_C$. This proves (3).

## 4. Open step and replay

Equation (1) is a common-target reformulation. It does not supply the lower bound $\nu$ or a way to rule out (2). In particular replacing the exact surplus-h terminal set by all walks positive through a long finite prefix would lose the specified terminal state. [anchor_mass.py](anchor_mass.py) checks the finite profile decompositions, the shifted first-arrival recurrence and the correspondence at four. The asymptotic laws use the written proofs.

