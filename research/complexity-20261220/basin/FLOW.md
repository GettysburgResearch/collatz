# The derivative of an entrance law and the one-bit disagreement

**PROPOSED.** This uses the density, floor and moment inputs in [Entrance](ENTRANCE.md). The sections involving bit changes additionally assume [Flips (2)](../landing/FLIPS.md). The strictly decreasing record process below uses actual integer heights. [PR 246, Minima](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/MINIMA.md) studies a related inverse recursion on corrected heights. The distinction matters for the exact derivative.

For each threshold $r\ge1$, let $e_r$ be the limiting law of the **first** shortcut state at most $r$, including an outcome $\infty$ if none occurs. Use
$$
      w_r=e_r(r),\qquad g_r=e_r(\infty),\qquad
      S(r)=\text{first state strictly below }r\text{ from }r,
$$
where $S(r)=\infty$ if that state does not exist. Thus $S(r)$ is a state, not a date. Put $\mathcal N=\{r:S(r)=\infty\}$. All limits below use natural sampling, or equivalently the same densities on growing dyadic octaves. No upper bound on a finite descent date is assumed.

## 1. A single change of threshold

Pointwise, to compute the first entrance at threshold $r-1$ from the answer at $r$, leave all answers alone except $r$ itself, which is replaced by $S(r)$. Thus for $r\ge2$,
$$
     e_{r-1}(y)-e_r(y)=w_r\mathbf1_{S(r)=y}
                  \qquad(y<r\text{ or }y=\infty).              \tag{1}
$$
In particular
$$
       w_y=\sum_{y<r\le2y:\ S(r)=y}w_r.                         \tag{2}
$$
Indeed $e_{2y}(y)=0$ since all positive-density landings at threshold $2y$ are strictly above $y$. A first drop can lose at most half the height. Formula (2) balances incoming mass without any infinite sum at a fixed vertex.

For every unit $r$ modulo three, $w_r\gg1/r$. This follows for large $r$ from [Entrance (7)](ENTRANCE.md#5-entropy-and-limiting-laws). To cover smaller $r$, choose a large fixed $k$ and land at $2^k r$ at threshold $2^k r$, then halve all the way to $r$. At multiples of three, $w_r=0$ since the only possible entrances have entirely even histories. They are on a single geometric progression. More generally every $e_r(y)$ for a multiple of three vanishes.

Writing $m(x)=\min_{i\ge0}T^ix$, we have exactly
$$
        \Pr(m(x)=r)\ \longrightarrow\ m_r=w_r\mathbf1_{r\in\mathcal N}.
$$
Indeed the first entrance at level $r$ must be $r$ itself, and the future from $r$ must stay at least $r$. Conversely these conditions suffice. The bound $g_r\ll r^{-\eta}$ from Entrance gives tightness, so
$$
      \sum_r m_r=1,\qquad
      p:=\Pr(\text{eventual failure in the natural limit})
         =\sum_{r>1}m_r,\qquad g_M=\sum_{r>M}m_r .               \tag{3}
$$
If any positive integer fails, some failing state is prime to three, since after the first odd departure all future states are. Its trajectory attains a minimum which is itself a failing unit in $\mathcal N$. Thus $p>0$. The orbit of 1 gives $1-p=w_1>0$.

**A precision threshold for computation.** For a unit $r\ge2$ inspect only the finite coordinates in (1). Their largest increase is either zero or at least $c/r$, for an absolute $c>0$. In the latter case the unique increasing coordinate is $S(r)$. Consequently uniform additive approximations to all finite entries with error less than $c/(8r)$ at both thresholds would decide whether $r$ ever descends, and give the new record itself. Repeating at strictly smaller records would decide convergence. One may begin an arbitrary positive source by running to its first unit state. All subsequent records are units. The finite integer law can be sampled exactly at a specified finite source cutoff if all the required first entrances are known. Neither that cutoff nor sufficiently accurate probabilities are supplied by [Profile (2)](PROFILE.md). In particular a bound in sum norm that is only $o(1)$ cannot justify this decision.

## 2. Measuring an outgoing merge

Take two independent starts and track successive lower records, starting from the first landings at a high threshold. At a unit odd $r>1$ the mass transferred from $r$ by (1) meets already present mass at a **finite** site precisely when $S(r)<\infty$. Define
$$
       J_r=2\sum_{1\le y<r} e_r(y)\big(e_{r-1}(y)-e_r(y)\big)
           =2 w_r e_r(S(r))\mathbf1_{S(r)<\infty}.
$$
This is nonnegative. Even $r$ gives $J_r=0$ since $S(r)=r/2$ and $e_r(r/2)=0$. Multiples of three give zero too. For odd units $r>1$,
$$
             J_r=0\quad\text{or}\quad J_r\gg r^{-2},           \tag{4}
$$
with the zero case equivalent to no descent. Indeed if the descent exists then $S(r)>r/2$ and is a ternary unit. Its landing mass at cutoff $r$ is at least $c/r$ by Entrance. The same lower bound at small thresholds follows by landing first at a high power-of-two multiple of $S(r)$ and then halving, since $2S(r)>r$.

Let $C_r=\sum_{1\le y\le r} e_r(y)^2$. Comparing finite coordinates in (1) gives
$$
           C_{r-1}-C_r=J_r-m_r^2.
$$
Since $C_M+g_M^2\ll M^{-2\eta}$ by [Entrance (6)](ENTRANCE.md) at power two, summing yields
$$
 \boxed{\displaystyle
   \sum_{r\ge2} J_r=\sum_{r\ge1} m_r^2,\qquad
   \sum_{r>M} J_r=C_M+\sum_{r>M}m_r^2\ll M^{-2\eta}.}            \tag{5}
$$
Thus all the finite-site merger terms together have an absolutely convergent positive sum. Its limit is one exactly for convergence, since $m_1>0$ and any failure gives a second positive atom. The tail estimate is for **high thresholds**. It does not justify discarding trajectories of long duration at any of the retained thresholds.

## 3. Exact middle-bit comparison

Let $x$ be uniform in $[2^n,2^{n+1})$ and toggle one uniformly chosen bit with index in $[n/3,2n/3]$, counted from the low end. Call the result $x'$. Put $\mu=1-\tfrac12\log_2 3$ and
$$
 c=3\int_{1/3}^{2/3}
    \left(1-\frac2\pi\arcsin\sqrt{\frac{1-z}{1-\mu z}}\right)dz.
$$
Then $2c=0.927511604\ldots$. All probabilities in the following limits use this single shared source.

Every union of landing labels at a **fixed** threshold $r$ is invariant above $r$ and has natural density. Every fixed union of minimum labels in $[1,r]$ has the same properties. Applying Flips to the individual indicators and pairwise unions identifies the full joint law of either finite label and its toggled copy. Indeed the pair is exchangeable because a toggle is an involution preserving the octave. Polarization by unions therefore recovers each off-diagonal entry. For marginal vector $a$, the limit is
$$
              (1-c)\operatorname{diag}(a)+c\,a a^{\mathsf T}.    \tag{6}
$$
For the minimum one can pass to all positive values by (3), first grouping labels above $r$ into a single symbol. This gives convergence of the pair law in total variation by tightness. No claim about growing thresholds inside Flips is needed.

For the minimum itself and then its coarsening to the Boolean mark $f$ of failing to reach one, (5)–(6) give
$$
 \begin{aligned}
  \lim_n\Pr(m(x)\ne m(x'))&=c\left(1-\sum_{r\ge2}J_r\right),\\
  \lim_n\Pr(f(x)\ne f(x'))&=c\left(1-\sum_{r\ge2}J_r
         -2\sum_{1<r<s} m_r m_s\right)=2c\,p(1-p).               \tag{7}
 \end{aligned}
$$
The same last limit applies to testing for a miss of one through $5n$ by [Finite (3)](FINITE.md#2-finite-minima-retain-all-the-entropy), or by the separate tightness input of [Binary §5](../landing/BINARY.md#5-fixed-visits-eventual-failure-and-queries).

In the first line each $J_r$ is a finite-coordinate overlap, free of missing outcomes in its **definition**. The second line quantifies the remaining difference. The subtraction there concerns pairs whose minima differ but both fail. Its size is at most $p^2$, and one cannot use it to obtain a strict improvement over $2c\,p(1-p)$ from the displayed identities alone. In particular the estimate on the error in (5) does not yet exclude even a single missing merge at a fixed odd unit. Establishing the proposed strict disagreement deficit when $p(1-p)>0$ remains open.

[check_flow.py](check_flow.py) checks the one-step identities for finite source laws, including the accounting for the support of a finite source interval. The code separately checks the exchangeability calculation for bit flips. These finite tests do not certify the limiting analytic inputs.
