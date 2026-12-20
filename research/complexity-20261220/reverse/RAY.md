# A summable upper bound for the displaced count and the middle count

**PROPOSED.** This applies to the actual positive shortcut $T(2u)=u$, $T(2u+1)=3u+2$. The inputs are the distinct-path correction in [Balance, first row](../residue/BALANCE.md), the small verification through 4096, [Renewal (14)](../flip_audit/RENEWAL.md) as used in [Averaging (1)](../signed/AVERAGE.md) and [Cycles (2)](../signed/CYCLES.md), and the strip argument in [Heat](../signed/HEAT.md) for the second conclusion. These are written inputs with the review status of those notes. This argument needs no estimate on an escaping trajectory's speed and no S-adic separation theorem.

## 1. The two bounds

Write $Q_t$ for the count of odd departures in $t$ shortcuts, $D=[2.1,2.3)$ and

$$
  R_{t,j}=2^t3^{-j},\qquad
  a_{t,j}=R_{t,j}^{-1}\#\{x\in R_{t,j}D: Q_t(x)=j\}
$$

on integer starts, setting $a_{t,j}=0$ outside $0\le j\le t$. For every fixed $B\ge0$ we obtain

$$
 \boxed{\displaystyle
    \sum_{m\ge1}\frac{\log(2m)}m
       \max_{|j-3m|\le B\sqrt m}a_{5m,j}<\infty .}                    \tag{1}
$$

For $B=0$ the count is the displaced ray in Heat. The moving scale in the maximum matters. The different $j$ need different source intervals. For the middle of the count table we have

$$
 \boxed{\displaystyle
  \sum_{d\ge1}d\
      \max_{\substack{2^d\le t<2^{d+1}\\ |j-t/2|\le B\sqrt t}}
                     a_{t,j}<\infty ,}                              \tag{2}
$$

using zero on an empty maximum. In particular $a_{2m,m}=o(1/\log m)$, even allowing infinitely many nontrivial cycles. These are statements about probabilities up to a fixed factor and an exponentially small normalization error.

The distinction from the open question in Heat is substantial. Finiteness of the cycles follows there from the **unweighted** sum of the displaced probabilities or from a bounded subsequence of $\sqrt m\,a_{2m,m}$. Neither is obtained here.

## 2. A summable bound uniform in the size of the source

Index the nontrivial cycles by $C$, use $\mathcal B_C$ for the basin of $C$, and define

$$
       W_C=\sup_{X\ge1}\frac{\#\{1\le v\le X:v\in\mathcal B_C\}}X .
$$

Then $\sum_C W_C<\infty$. The supremum inside the sum is useful since the source size will change with the cycle and the time scale.

Here are details requiring only the fixed slope in Cycles. Put $D_i(v)=11i-20Q_i(v)$. If $v\in\mathcal B_C$ then $D_i(v)\to-\infty$. Indeed a cycle of period $P$ and odd count $q$ has

$$
    \theta=P\log 2-q\log 3
         =\sum_{z\in C,\ z\ {\rm odd}}\log(1+1/(3z))>0 ,
$$

using natural logs. Since its minimum $M>4096$, $\theta/P\le1/(3M)$, giving $q/P>11/20$. At the first global maximum of $D_i(v)$ the vertex $y$ has $Q_l(y)\ge 11l/20$ for every $l$. The incoming segment has strictly positive score on every nonempty suffix.

For each $y$ the number of starts at most $X$ admitting such a strict incoming segment is $O(X/y)$. For $y\le20$ use the trivial bound. Otherwise, in the notation of [Cycles §3](../signed/CYCLES.md), a nonempty cell at time $t$, count $j$, contains at most

$$
     O\left(R_{t,j}\left[2^{-t}\binom tj+1/t\right]\right)
$$

starts. Here the first factor in the leading term of Cycles (2) is uniformly bounded by the summable row errors there. Multiples of three admit only all-even histories and also obey the desired bound by counting the powers of two. For the other $y$, $x\ge R_{t,j}(y-10)$ gives $R_{t,j}\le2X/y$ on contributing cells. In $u\le\log_2 R_{t,j}<u+1$, $u\ge0$, there is at most one $j$ per $t$, and $u\le t\le(u+1)/(1-.55\log_2 3)$ by strictness. The $1/t$ errors sum to $O(1)$ in this strip. The binomial terms sum to $O(1)$ too. For $u\ge1$ use the standard bound $O(t^{-1/2}\exp(-c(j-t/2)^2/t))$ and $j-t/2=(\mu t-u+O(1))/\log_2 3$, with $\mu=1-(\log_2 3)/2$. Summing the resulting $O(2^u)$ geometrically and including the empty path proves the assertion.

Therefore $W_C\ll\sum_y 1/y$ over the above possible $y\in\mathcal B_C$. The sets of $y$ are disjoint across cycles. In each octave $[2^l,2^{l+1})$ their union has size $O(2^l e^{-cl})$ by the parity bijection and the single test $Q_l(y)\ge11l/20$. This proves the claimed summability. Equivalently one can use the strict cone bound in [Floor §2](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md).

## 3. How many eligible dates can one phase have?

For a fixed positive integer $v$, call $l\ge1$ eligible if

$$
                   v3^{Q_l(v)}2^{-l}\in D .                       \tag{3}
$$

Every such date ends on a nontrivial cycle by [Cycles §2](../signed/CYCLES.md). The same proof works with arbitrary time and count. A zero odd count would put an integer in $D$, and with a positive count a multiple of three is impossible at the endpoint. A simple path would give an integer strictly between 2 and 4 by the factor $1.7$.

If a date ends at $y\in C$, subsequent visits there are exactly $P$ apart. The quantity in (3) decreases by a factor $e^{-\theta}$ per lap, so that phase accounts for at most $1+\log(2.3/2.1)/\theta$ eligible dates. The factor bound on a full lap gives $\theta\le\log 1.7$. Further, the minimum $M$ is odd, so $\theta\ge1/(3M+1)$.

Remove all complete laps from the path to $y$, leaving the preperiod and fewer than $P$ cycle steps. The remaining inputs are distinct, and none is 1 or 2. Their correction factor is at most $1.7$. Thus

$$
 y\le2.3\cdot1.7\exp(l\theta/P),\qquad
            l\ge\frac{P}{2\theta}\log y                           \tag{4}
$$

since $y>4096$. In particular, for $l\le10N$ the number of eligible dates is bounded by

$$
                \frac{C_0}{\theta}
                  \sum_{y\in C}1_{\{N\ge(P/(20\theta))\log y\}}, \tag{5}
$$

with an absolute constant $C_0$ and with zero if $v$ belongs to no such basin. The lower cutoff on $N$ is essential.

## 4. Averaging many source intervals

For each $m$ choose a maximizing $j_m$ in (1). Write $J_m=R_{5m,j_m}D$ and $n_m=\lfloor\log_2\inf J_m\rfloor=(5-3\log_2 3)m+O_B(\sqrt m+1)$. For large dyadic $N$ take $N\le m<2N$. All $n_m$ are comparable to $N$.

Apply [Averaging (1)](../signed/AVERAGE.md) to the test of $Q_{5m}=j_m$ on $J_m$ and average over integers $n_m/8\le s\le n_m/4$. This is valid because the remaining test is a function of the count and state at the end of the comparison block, with at least that many steps available. Write $K_s(q)=2^{-s}\binom sq$. Up to an absolute factor and $O_{A,B}(N^{-A})$ error for each fixed $A$, the resulting upper bound for $a_{5m,j_m}$ is

$$
 \frac{1}{N}\sum_{s,q} K_s(q)
     \sum_{v\in 3^q2^{-s}J_m}
                    \frac1v\,1_{\{Q_{5m-s}(v)=j_m-q\}} .          \tag{6}
$$

Indeed the length normalization from $a_{5m,j_m}$ stays bounded, the averaging over $s$ costs $O(1/N)$ and each conditional mass at $v$ is $O(1/v)$ by the fixed aspect ratio of the interval. All possible $v$ lie in $[2^{cN},2^{C_1N}]$ for positive absolute $c,C_1$ once $N$ is sufficiently large in terms of $B$.

Sum (6) over this block of $m$. At fixed $v$ put $l=5m-s$. The two conditions on $v$ become exactly (3) and $q=j_m-Q_l(v)$. At fixed $v,l,m$ there is at most one pair $s,q$. Most importantly,

$$
       q-s/2=\tfrac12(m-(2Q_l(v)-l))+O_B(\sqrt N).
$$

The binomial bound of §2 now gives $\sum_m K_s(q)\ll_B1$ at fixed $v,l$, summing only the allowed pairs. This saves the width $\sqrt N$ of an individual Gaussian window when the time intervals are compared together. Thus the sum of the counts in (6) is at most a constant times

$$
        \frac1N
         \sum_{2^{cN}\le v\le2^{C_1N}}\frac1v
                         \#\{l\le10N:\text{(3) holds}\} .
$$

In each basin the sum of $1/v$ over this range is $O(NW_C)$ by splitting into octaves. Use (5), including its restriction on $N$. We have proved

$$
 \sum_{N\le m<2N} a_{5m,j_m}
   \ll_B N^{-2}+
   \sum_C\frac{W_C}{\theta_C}
          \sum_{y\in C}
             1_{\{N\ge(P_C/(20\theta_C))\log y\}} .              \tag{7}
$$

## 5. The logarithmic weight

Multiply (7) by $\log(2N)/N$ and sum over dyadic $N$. At $U_y=(P/(20\theta))\log y$ the dyadic tail of that weight is $O(\log(2+U_y)/U_y)$, also for $U_y<1$. With $1/\theta\le3M+1$ and $y\ge M$, the contribution of one cycle is at most

$$
    O_B\left(\frac{W_C}{P}
         \sum_{y\in C}\frac{\log(2+U_y)}{\log y}\right)
      \ll_B W_C\left(1+
              \frac{\log(2P)}P\sum_{y\in C}\frac1{\log y}\right)
      \ll_B W_C .
$$

For the last bound, at most $\sqrt P$ distinct vertices are below $\sqrt P$, and the others have $\log y\ge\frac12\log P$. Bounded $P$ is immediate. Summation over $C$ by §2 proves (1).

## 6. Returning to the middle

Use the killed-walk representation in [Heat §§4–5](../signed/HEAT.md) for this $D$ and terminal weight one. Write $b_i$ for the total of the nonnegative sources at date $i$, including the initial row, plus the sum of absolute recurrence errors at that date. We have

$$
                     \sum_i\frac{\log(2i)}i b_i<\infty.            \tag{8}
$$

Indeed the errors decrease faster than every inverse power. The lower edge is summable by Heat §5, using the additional input [Uniform (1)](../response/UNIFORM.md). At the upper edge the bounded path to the ray in Heat §5 compares each source to at most a constant times $a_{5m,3m}+O(i^{-3})$ with $|5m-i|\le10$, and each $m$ occurs a bounded number of times. Apply (1).

For all large $t$ and $|j-t/2|\le B\sqrt t$ the site lies in the strip. The absolute contribution at this site of a unit source from an edge at date $i\le t$ is at most

$$
             O_B\big(t^{-1/2}\exp(-c_B i^2/t)\big).               \tag{9}
$$

For $i\le t/2$ use the unrestricted binomial bound, since the change required from the earlier centred count has absolute value at least $i/10-1-B\sqrt t$. For $i>t/2$ use Hoeffding with this same displacement for sufficiently large $t$, absorbing the polynomial factor into the exponential. Equal dates are immediate. For errors away from the edges use the unconditional $O(t^{-1/2})$ kernel bound through date $t/2$ and the rapid tail of errors after it. The initial row has the same $O(t^{-1/2})$ cost.

For $2^d\le t<2^{d+1}$ bound (9) by $O_B(2^{-d/2}\exp(-c'_B i^2/2^d))$. Summing this last quantity times $d$ over $d\ge1$ gives $O_B(\log(2i)/i)$ by splitting at $2^d=i^2$. Therefore (8) gives (2), with a convergent separate contribution from the errors and the initial row.

[check_ray.py](check_ray.py) tests the change of summation in (6), including the moving count, the real interval endpoints and the binomial factors. No finite check here supplies a tail bound for the unweighted series.


## 7. Where a cycle phase contributes

There is a converse estimate localized to the same scale appearing in (7). For $y$ on a nontrivial cycle $C$ put

$$
         A_y=\frac{P_C}{\theta_C}\log y,\qquad
         a_{t,j}(y)=\frac{\#\{x\in R_{t,j}D:Q_t(x)=j,\ T^t x=y\}}{R_{t,j}} .
$$

With absolute constants, for all $A_y$ sufficiently large,

$$
 \boxed{\displaystyle
    \sum_{A_y/8\le m\le A_y/3} a_{5m,3m}(y)\gg1,\qquad
               \sqrt m\, a_{2m,m}(y)\gg1\quad(m\ge A_y^2).}       \tag{10}
$$

In the middle count this gives a simultaneous lower bound by a constant times the number of phases with $A_0\le A_y\le\sqrt m$, with one absolute cutoff $A_0$. On the displaced ray it bounds below the total contribution of a phase in one specified range of scales.

Use the external predecessors in [Cycles §4](../signed/CYCLES.md). In the notation there $v_i=3z_i+1$ is the even input replacing an odd predecessor $z_i$ on the cycle. The suffix from $v_i$ ends at $y$ after $\ell_i$ steps of count $a_i$. The lengths are distinct. On $J_y$ we have

$$
             b_i=3^{a_i}2^{-\ell_i}v_i\in[2.15,2.25],
                    \qquad\sum_{i\in J_y}1/v_i\ge1/30.
$$

The log correction $\log(y/b_i)$ is the cost of the last $\ell_i-1$ steps on the cycle, since the replacement step is even. Each full lap costs $\theta_C$ and any partial one at most $\theta_C$, so

$$
          \left|\log(y/b_i)-\ell_i\theta_C/P_C\right|\le\theta_C .
$$

This gives $A_y/2\le\ell_i\le A_y$ by $y>4096$ and $\theta_C\le\log 1.7$. Discard $v_i>\ell_i^2$. Their entire reciprocal sum is at most $\sum_{l\ge A_y/2}l^{-2}=O(1/A_y)$, leaving a positive absolute lower bound for the retained sum.

Write $m_i=2a_i-\ell_i$. On this retained set

$$
 \frac{m_i}{\ell_i}=\frac{2}{\log_2 3}-1+
                     O\left(\frac{\log \ell_i}{\ell_i}\right).
$$

The limiting ratio is strictly between $1/4$ and $1/3$. For every integer $|m-m_i|\le\sqrt{\ell_i}$ we therefore have $\ell_i/4\le m\le\ell_i/3$ at sufficiently large $A_y$. Take the incoming strict row to $v_i$ of length $t'=5m-\ell_i$ and count $j'=3m-a_i$. Then $t'\asymp\ell_i$ and

$$
                 j'-t'/2=(m-m_i)/2 .
$$

By [Cycles (2)](../signed/CYCLES.md) and the central binomial estimate, the row has at least $c R_{t',j'}/\sqrt{t'}$ starts, uniformly in $v_i\equiv1\bmod3$. Since $R_{t',j'}/R_{5m,3m}=b_i/v_i$, each satisfies

$$
          b_i(1-10/v_i)\le x/R_{5m,3m}\le b_i ,
$$

a subinterval of $D$. Thus each such $m$ contributes at least $c'/(v_i\sqrt{\ell_i})$ to the normalized count. Summing over the $\gg\sqrt{\ell_i}$ choices gives $\gg1/v_i$.

For the middle count use $t'=2m-\ell_i$, $j'=m-a_i$. At $m\ge A_y^2$ the row is again central, with $j'-t'/2=-m_i/2$ and $t'\asymp m$. The same ratio of scales $b_i/v_i$ gives a contribution $\gg1/(v_i\sqrt m)$ for each retained $i$.

In either calculation different $i$ at the same $m$ cannot use the same start. The earlier external vertex enters the cycle on its next step and no external vertex belongs to it. Hence the contributions sum, proving (10). The uniform threshold here depends on the constants in the incoming row estimate. No effective cutoff is inferred.

