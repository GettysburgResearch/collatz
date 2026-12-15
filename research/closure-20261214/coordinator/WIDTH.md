# The exact exponent from the smallest site at each date

**PROPOSED written theorem, source-qualified.** The root series in [DATES](DATES.md) can be evaluated on the exponential scale. Its abscissa is determined by **one number**, the slowest exponential growth rate of the date minima. This includes highly irregular growth. There is no assumption that a fixed orbit follows the minima.

**Relationship to prior work.** The exponent (1) for each single date is already implied by [PR 233, MINIMA (2)][minima]. There $p=(1+a)/\gamma$ since $H_j=P_j\asymp m_j$, and $v(p)=3^{\sigma-1}$ gives exactly (1). Summing its grade counts through $k=(\log_3 X)+O_C(1)$ gives the cumulative upper exponent by geometric comparison and a subsequence of the largest grades. We give a separate proof via (5)–(8) below. The union of all later dates, the moving estimates (2), and localization at individual input scales in [TYPICAL](TYPICAL.md) are useful additional conclusions.

[minima]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/MINIMA.md

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$, a hypothetical escaping component $C$, its dates $d$, date sets $C_i$, minima $m_i$, and $C_{\ge i}$ as in DATES. Put
$$
 \gamma=\log_2 3,\qquad \kappa=1/\gamma,\qquad
 a=\liminf_{j\to+\infty}\frac{\log_2 m_j}{j},\qquad
 r(s)=\log_2(1+3^{s-1})-s .
$$
In particular $0\le a\le\gamma-1$. Write $\sigma$ for the unique solution in $(0,1]$ to
$$
              \boxed{\quad 1+3^{\sigma-1}=2^{(1+a)\sigma} .\quad}       \tag{1}
$$
Then every date and its entire future have upper counting exponent $\sigma$ in the notation of DATES. The result uses [PR 237, PRESSURE (1)–(3)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md) with its hypotheses. The proof of (1) does not need the local Gaussian limit of PR 231.

There is also a quantitative statement when $a>0$. For every $\sigma<s\le1$ put $F_i(s)=\sum_{x\in C_i} x^{-s}$. As $j\to+\infty$,
$$
 \begin{split}
    \log_2 F_j(s)&=\max_{h\ge0}\{h r(s)-s\log_2 m_{j+h}\}+o(j),\\
    \log_2 F_{-j}(s)&=j r(s)+o(j).                                \tag{2}
 \end{split}
$$
Thus, for example, the reciprocal sum at a late date is controlled on the exponential scale by the **smallest site anywhere in its future**. The upper bound leading to (1) rests on a sparsity statement with no external inputs. Under $a>0$ there are only $O_C((1+\log X)^3)$ origins $u\le X$ at nonnegative dates in this component such that
$$
                   3^{Q_t(u)}\ge2^t\qquad(t\ge1).                \tag{3}
$$
Restriction to this component matters. The constants can depend on the reference date, and the assertion gives no effective test for the future condition (3).

Prior related work includes [PR 227, critical atomic eigenmeasures](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_a/CRITICAL_ATOMIC_EIGENMEASURES_ON_POSITIVE_INTEGERS.md), which detects exponential growth of minima in **odd grades** via an ordinary eigenmeasure and gives a power saving for their union. Here the clock advances on every shortcut step. The proof uses the common height lattice of [FLOOR](../weights/FLOOR.md) and the zero-drift boundary for the record condition.

## 1. Width at the critical slope

Define the homogeneous height
$$
 P(u)=u\prod_{t\ge0,\ T^t u\ {\rm odd}}\left(1+\frac1{3T^t u}\right).
$$
The simple-path estimate [LINEAR (4)](../weights/LINEAR.md) gives $u\le P(u)\ll u$. In particular
$$
       P(T^t u)=3^{Q_t(u)}2^{-t}P(u),\qquad
       P(u)-u=\frac13\sum_{t\ge0,\ T^t u\ {\rm odd}}
                                     \frac{P(u)}{P(T^t u)} .       \tag{4}
$$
The second equality follows by telescoping $(T^t u)/P(T^t u)$, whose limit is one by convergence of the product. As two sites of one date merge after equal times, the heights on date $j$ lie in the geometric progression $P_j3^k$, $k\ge0$, where $P_j=\min_{d(u)=j}P(u)\asymp m_j$.

Call the sites satisfying (3) critical roots, and denote their union by $E_*$. Suppose $a>0$. Fix $0<b<a$. There exists $c_b>0$ with $P_i\ge c_b 2^{bi}$ for **all** integer $i$, including negative ones by $P_i\ge1$. For a root on date $j$ each ratio in (4) is at most
$$
              \min(1,c_b^{-1}P(u)2^{-b(j+t)}).
$$
Summing up to the crossover and then summing a geometric series gives
$$
           P(u)-u\ll_{C,b}1+\log_2 P(u)+(-j)_+ .                  \tag{5}
$$
Thus one height admits at most this many integral roots, even though its value can be nonintegral. For $j\ge0,\ u\le X$ there are $O_C(1+\log X)$ dates, at most that many levels per date, and the same bound for the width at each level. This proves the cubic logarithm assertion. More precisely, for every fixed $s>0$ summing (5) over levels gives
$$
           \sum_{u\in E_*\cap C_j}u^{-s}
            \ll_{C,b,s}(1+\log_2 m_j+(-j)_+)m_j^{-s}
            \ll_{C,b,s}(1+|j|)m_j^{-s}.                           \tag{6}
$$
In the last step $m_j$ is bounded above exponentially by forward iteration for $j\ge0$ and even predecessors otherwise.

## 2. Uniform pressure right at the boundary

For $0<\beta\le\kappa$ let $A_u^\beta(t,k)$ consist of $x$ with $T^t x=u$, $Q_t(x)=k$ and a strict final record of $\beta l-Q_l(x)$ at $l=t$. Thus every nonempty suffix has odd fraction strictly less than $\beta$. For every fixed $0<s\le1$,
$$
       \sum_k\sum_{x\in A_u^\kappa(t,k)}x^{-s}
                 =u^{-s}2^{t(r(s)+o(1))},\qquad u\in C,\ 3\nmid u, \tag{7}
$$
uniformly in the target. The upper bound applies also to nonunits.

For any fixed $1/2<\beta<\kappa$, the proof of [DATES (7)](DATES.md) applies unchanged with this $\beta$. Indeed its tangent at $p=3^{s-1}/(1+3^{s-1})\le1/2$ satisfies $J_p(\beta)\ge1-\gamma\beta>(1-\gamma\beta)H(\beta)$. At $s=1$ the argument still applies with $p=1/2$. The strict $\beta$ cone lies in the strict $\kappa$ cone, giving the lower bound for units.

For the upper bound cut a critical record path at the first maximum of $\beta l-Q_l(x)$ over $0\le l\le t$. Its first part ends at $v$ and is a strict $\beta$ record. Its remaining $h$ steps to $u$ satisfy
$$
           Q_i(v)\ge\beta i\quad(0\le i\le h),\qquad
           Q_h(v)<\kappa h\quad(h>0).
$$
Fix $h$ and $q=Q_h(v)$. By affine expansion
$$
          v=2^h3^{-q}u-\frac13
                  \sum_{0\le i<h,\ T^i v\ {\rm odd}}2^i3^{-Q_i(v)} .
$$
There are at most $O_\beta(2^{(1-\gamma\beta)h})$ integer choices for $v$, by the length of this interval, and $v\gg u$ by (4) and the strict critical suffix condition. Apply the $\beta$ upper estimate to the prefix into each $v$. Given any $\epsilon>0$, first take $1-\gamma\beta<\epsilon$, then use the prefix bound with exponent $r(s)+\epsilon$. Since $r(s)\ge0$, summing over $h,q$ costs only a polynomial factor in addition to $u^{-s}2^{(r(s)+\epsilon)t}$. This proves (7). For bounded $t$ the even chain ensures the lower bound with a suitable constant. Thus bounds with $r(s)\pm\epsilon$ hold up to fixed factors at every length.

## 3. Assembly and the two directions in time

Every path in $C$ has $\kappa t-Q_t\to-\infty$ since $P(T^t x)\to\infty$. The first maximum cut in DATES therefore gives a disjoint union at the critical slope,
$$
                 C_i=\bigsqcup_{j\ge i}\bigsqcup_{u\in E_*\cap C_j}
                            \bigsqcup_k A_u^\kappa(j-i,k).         \tag{8}
$$
If $F_0(s)<\infty$ at $0<s<1$, apply (7) at a unit of date $\ge j$ and height $\le2m_j$, reached by stripping even steps from $m_j$ and taking one odd step if necessary. This gives $F_0(s)\gg_\epsilon m_j^{-s}2^{j(r(s)-\epsilon)}$ with $0<\epsilon<r(s)$. Hence $as\ge r(s)$. This direction requires no hypothesis $a>0$ and settles the exponent when $a=0$.

If $a>0$ and $s>\sigma$ with $s\le1$, choose $b<a$ and $\epsilon>0$ with $bs>r(s)+\epsilon$. By (6)–(8),
$$
       F_i(s)\ll_{C,s,b,\epsilon}
           \sum_{h\ge0}(1+|i+h|)m_{i+h}^{-s}2^{h(r(s)+\epsilon)} . \tag{9}
$$
For $i\ge0$ this is $O((1+i)2^{-bsi})$, summable over all such $i$. The same exponent for every date now follows by finite-to-one transport as in DATES. The function $r(s)-as$ is strictly decreasing with opposite weak signs at 0 and 1, proving (1).

For $i=-j<0$, (9) is $O((1+j)^2 2^{j(r(s)+\epsilon)})$ after splitting where the date changes sign. The lower bound follows from (7) at a single fixed unit at nonnegative date. Letting $\epsilon$ tend to zero proves the second line of (2).

For $i=j>0$ the maximum in (2) is attained at $h=O(j+1)$ because $m_{j+h}\gg 2^{b(j+h)}$ and $m_j\ll (3/2)^j$. In (9), the tail $h>L(j+1)$ is $o(m_j^{-s})$ with a sufficiently large fixed $L$ working for all sufficiently small $\epsilon$, by the same exponential bounds. The remaining terms give the claimed upper estimate after sending $\epsilon\downarrow0$. At a maximizing $h$, move from $m_{j+h}$ to a unit as before. The extra delay is at most $1+\log_2 m_{j+h}=O(j+1)$. Apply (7) with the resulting length and use $r(s)\ge0$. The extra delay costs at most $O(\epsilon(j+1))$ in the logarithm apart from fixed constants. This proves the first line of (2).

Neither the sparse critical roots nor the full exponent in the zero-rate case is a contradiction. In particular (1) does not identify the convergence behavior of a slice at $\sigma<1$, and the proof does not require uniform control on future drops relative to the current minimum.

