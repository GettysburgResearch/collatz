# Many active swaps even after choosing which to inspect

**PROPOSED.** We strengthen the bound for a *single* frequency from [Fourier](FOURIER.md). For any fixed polynomial frequency range we can then control **all** the frequencies together. This result is directed at [predictors](PREDICTORS.md) that inspect some hidden orientations or compute a low-degree real polynomial in all of them. We will also use a different argument for Boolean polynomials over the field of two elements.

The combinatorial idea adapts the adaptive splitting in [PR 248, Power §3][P] to the moving binary and ternary exponents in [Trace](TRACE.md). Here carries can cancel in whole loops. We use distinct retained centers to select the splits, count **all** changes in the induction, and vary the incoming **ternary** exponent upward. A large retained gap gives the same intermediate center even if it contains an erased loop. The argument works at any fixed bias strictly between zero and one.

## 1. A deterministic family with a moving exponent

Fix $a_i=a_0-2i\ge0$, $b_i=b_0+\sum_{j<i}B_j$ for $0\le i\le L$, where $B_j\in\{0,1,2\}$, $b_0\ge1$. Assume for some $0<\kappa\le1$ and $R\ge1$ that
$$
           b_y-b_x\ge\kappa(y-x)\quad\text{if } y-x\ge R .       \tag{1}
$$
For a fixed integer h and offset q varying in a consecutive interval of H nonnegative integers put
$$
       U_i(q)=2^{a_i}[h 2^{-a_i}]^{\rm centered}_{3^{b_i+q}} .
$$
For a date interval $I=[i,j]$ let $N_I(q)$ count all nonzero changes of the center along its edges. There exist $C,\gamma>0$ depending only on $\kappa$ such that for **any two distinct integers** P and Q,
$$
    \sum_{\substack{q \text{ in the interval}\\ U_i(q)=P,\ U_j(q)=Q}}
             \frac{1}{N_I(q)}
                       \le C R^\gamma H^{1-\gamma}.               \tag{2}
$$
An empty sum is zero. We can use the same constants for all such I, h and count paths. No separation theorem is used in this estimate.

### Two facts about a qualifying offset q

Erase loops on I as in Trace §1, retaining the departures $t_1,\ldots,t_m$, $m\ge1$. Set $w=t_m-t_1$, $D=Q-P$.

1. **Narrow spans are confined to one interval of offsets.** There exists a number $q_*$ depending on $D,I,a,b$ alone such that
$$
                           |q-q_*|\le 20(w+1).                    \tag{3}
$$
Indeed, $2^{a_{t_m+1}}3^{b_{t_1}+q}$ divides D and $|D|$ is at most that factor times $36^{w+1}$ as in Trace §2. Hence $v_2(D)$ differs from $a_{t_m+1}$ by at most $6(w+1)$ and $v_3(D)$ differs from $b_{t_1}+q$ by at most $4(w+1)$. Let u be the nearest date in I to $(a_0-v_2(D))/2$. Since $t_m+1$ is in I we have $|u-t_1|\le 5(w+1)$. Take $q_*=v_3(D)-b_u$ and use $|b_u-b_{t_1}|\le2|u-t_1|$.
2. **A surviving gap gives a stable cut.** Fix $x=t_l+1$, $y=t_{l+1}$ for $l<m$. Then $U_x(q)=U_y(q)$ by erasure. The center at x satisfies the same size bound with any larger offset. Its congruence at y gives
$$
                   U_x(q+v)=U_x(q)\quad(0\le v\le b_y-b_x).      \tag{4}
$$
In particular we can cut I at any number of those x and use them as fixed endpoints for a whole interval of future offsets, whether or not the same list is retained for those offsets. The original two endpoints only have to be correct on the offsets counted in (2).

## 2. An adaptive partition of the offset axis

We prove (2) by strong induction on H. In addition to a trivial bound H for $H\le H_0 R$, with $H_0$ a sufficiently large constant, use the following choices. Write $c=10^{-5}$. We choose $\gamma>0$ small enough that
$$
 \begin{gathered}
      \sum_{r\ge1}(1.5/(r+1))^{1/\gamma}<1,\qquad
              1.5(\kappa c/4)^\gamma>1.35,\\
          2(1/32)^{1-\gamma}+1/1.35<1 .
 \end{gathered}                                                   \tag{5}
$$
These are all possible as $\gamma\downarrow0$. Enlarge $H_0$ so $cH\ge 2$ and $20(cH+1)<H/128$ in the inductive case.

Set aside the offsets within $H/128$ of $q_*$ as a single consecutive interval and the last $\lceil H/64\rceil$ offsets as another. If they intersect, remove the overlap from the first. Each has length at most $H/32$. Apply induction there. On the rest proceed in increasing order, skipping nonqualifying q one at a time. When an offset qualifies, $w\ge cH$ by (3). Sort the gaps $t_{l+1}-t_l$, each capped at $cH$, in decreasing order $g_1,\ldots,g_{m-1}$. Their sum is at least $cH$. By (5) some r satisfies
$$
                 (r+1)g_r^\gamma\ge 1.5(cH)^\gamma.
$$
Use the $r$ corresponding gaps to cut at the dates in (4) into $J=r+1$ pieces. Each piece has **distinct** bounding centers at q since the loop-erased centers were distinct.

Use a forward interval of offsets from q of length
$$
 l=\begin{cases}
     \lceil\kappa g_r/4\rceil & g_r\ge 2R+2,\\
     1 & \text{otherwise}.
    \end{cases}
$$
All cuts remain valid by (1) and (4). This block fits in the original offset interval, since we already set aside the last offsets. If the block reaches into a set-aside region, bound it using the **full** block for this application, then skip the offsets through its end when continuing the scan. This can double count set-aside offsets in upper bounds, which is harmless. The new blocks are disjoint from one another and their lengths sum to at most H.

For $g_r\ge 2R+2$ we have $l<H$ and $J l^\gamma\ge1.35 H^\gamma$. For each qualifying offset in this block, the total number of actual changes is the sum of the numbers $N_1,\ldots,N_J$ on these fixed pieces. They are positive. Use
$$
                  \frac1{\sum N_j}\le\frac1{J^2}\sum\frac1{N_j}.
$$
Apply the induction hypothesis to each piece with its prescribed bounding centers on this offset interval, enlarging the qualifying set for each piece separately. We get an upper bound $C R^\gamma l^{1-\gamma}/J\le (C/1.35)R^\gamma l H^{-\gamma}$. For $g_r<2R+2$, use $N_I(q)\ge J$ at the one offset, giving at most $(4R/(cH))^\gamma/1.5$, within the same bound for large enough C. Summing the new blocks and the two set-aside intervals proves (2) by (5).

## 3. Recovering fixed endpoints on sparse paths

Suppose now that $U_x(q)\ne U_y(q)$ for all offsets in the interval whenever $y-x\ge L/5$. Take $H\asymp\sqrt L$, $R=\lceil(\log L)^2\rceil$ and any $0<\alpha<\min(\gamma/4,1/4)$. Then
$$
     \frac{\#\{q:N_{[0,L]}(q)\le L^\alpha\}}H
                           \ll L^{-\sigma}                       \tag{6}
$$
for some $\sigma>0$ depending only on $\kappa,\alpha$ and uniformly as $L\to\infty$.

Indeed, for a sparse q there are $\gg L^2$ choices of two dates i in the first quarter, j in $[2L/3,3L/4]$, each followed by $\lceil H/\kappa\rceil+R$ unchanged transitions. Excluding a neighborhood of this length before each change costs only $O(L^\alpha(H/\kappa+R))=o(L)$ dates. By the direct congruence argument of (4) the centers on both chosen dates are the same as at the **largest offset of the interval**. For each fixed choice of dates these give fixed distinct P and Q. Apply (2) with $N_{[i,j]}\le L^\alpha$ and double count the date pairs. The fraction is $O(L^\alpha R^\gamma H^{-\gamma})$ as required.

## 4. Random counts and damping

In the interior band of [Fourier §1](FOURIER.md) take independent Bernoulli-p letters, with p in any fixed compact subinterval of $(0,1)$. For each $A>0$ use sufficiently small $\delta>0$. For every frequency $0<|h|\le2^{\delta n}$, uniformly in h,
$$
   \Pr\{\text{fewer than } n^\beta
                  \text{ active mixed pairs in the band}\}\ll_A n^{-A}
                                                                    \tag{7}
$$
for a **fixed** $\beta>0$ independent of A. This is a per-frequency assertion, with no union over an exponential range.

First discard an exponentially small exception so the incoming count is at least $c_0n$ for a fixed $c_0>0$. Divide the band into J consecutive blocks of comparable proportional lengths. In each block take L pairs in its second half and L in its first, discarding a possible leftover pair. Require (1) in the second half with $\kappa$ a fixed positive lower bound on p and $R=\lceil(\log L)^2\rceil$. A union of binomial tail estimates gives a superpolynomially small failure probability. Given the count before this block, and after fixing the second-half pair sums, the first-half sum q is still binomial with $2L$ trials. Choose the frequency range in [Fourier (3)](FOURIER.md) for the shortest second-half separation $L/5$. This gives the separation hypothesis of §3 for **all** first-half totals, including improbable ones. Apply (6) on consecutive offset intervals of length $\lfloor\sqrt L\rfloor$ covering $[0,2L]$, extending the last interval to the right by at most $\sqrt L$ (the same arithmetic separation still holds). The sum of the maximum binomial atom on each of the intervals is $O(1/\sqrt L)$ by unimodality, using the sum of the interval averages plus the total variation. Thus the probability of at most $L^\alpha$ center changes is $O(L^{-\sigma})$, uniformly conditional on the past.

If there are more than $L^\alpha$ changes then there are at least $(L^\alpha-1)/2$ active dates among the second-half pair starts, by Trace (1). Activity is predictable before drawing each pair. A constant fraction are mixed apart from an $O(\exp(-c' L^\alpha))$ exception, by using the independent queue of draws at active dates and a binomial tail bound on its first $\lfloor(L^\alpha-1)/2\rfloor$ draws. This probability estimate is made with the original independent pair law, without imposing (1). Take e.g. $\beta=\alpha/2$. To have at most $n^\beta$ active mixed pairs in total, every block must fail this test. Iterate the conditional bound $O(L^{-\sigma})$ and choose J large enough in terms of A, then decrease $\delta$. This proves (7).

The same proof works for independent pairs with varying probabilities as long as the count lower-tail and block atom estimates hold uniformly, with conditional mixed probabilities bounded below. For the applications below it suffices to use a constant bias.

[P]: https://github.com/GettysburgResearch/collatz/blob/d70b95d7dfbcf349e0141cc47b4d5bbe22d4c36b/research/complexity-20261220/feedback/POWER.md
