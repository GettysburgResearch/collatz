# A second moment for pairs indexed by the stopped count

**PROPOSED, conditional on the pair and stopped mixed-clock bounds of [Two groups §1](../dual/TWOGROUP.md), using its conditional stage estimate.** The inputs are credited there to [Weaver 124](https://rstation.ai/problems/collatz/papers/124/v1) and [Weaver 13](https://rstation.ai/problems/collatz/papers/13/v1), via [Lean Assurance Lab 372](https://rstation.ai/problems/collatz/papers/372). We use the same initial separated stage as [Cross §2](../dual/CROSS.md). The new point is to count surviving tests by the unordered pair of classes they occupy at an intermediate date. Only a *repeated* pair of classes needs the estimate from a first grade contact. [Exact](../dual/EXACT.md) applies the resulting bound to middle frequency bands.

## 1. A list of pairs

Let N increase to infinity and $1\le w\le N^{1/20}$ be an integer. Take indices $q=0,\ldots,L$, $0\le L\le\lfloor\sqrt N\rfloor$, with
$$
        \lambda_q=3^q2^{-h_q}\in[1/2,2],
        \qquad 0=h_0\le h_1\le\cdots\le h_L
$$
for integer dates $h_q$. Use uniform real y on $[Y,2Y]$, $Y\ge2^{3N}$. The two starts of pair q are
$$
      \lfloor\lambda_q y\rfloor+b_{q,j}(\lambda_q y),\qquad j=1,2,
$$
where the shifts are arbitrary measurable integer functions of period $3\cdot 2^w$ with absolute value at most $2^w$. Let K count the indices q whose pair has failed to merge in **both value and cumulative odd count at the same date** through N shortcut steps from each of the two starts. Then for absolute constants
$$
                        \boxed{\qquad \mathbb E K^2\ll(1+w)^C .\qquad}          \tag{1}
$$
In particular the bound is constant at any fixed w. Periods dividing the indicated one are allowed. Nonnegativity also bounds the integral on subintervals with the original normalization. No variation bound on the shift functions is required.

We work on one full period $3\cdot 2^{N+h_L+w}$ of y with the parity rule extended to signed integers. Indeed translating y by this period preserves every internal counted merger test, and the normalized nonnegative integral on the original interval is at most twice the full-period mean. Sample the fractional part, the initial integer modulo three, and the low binary digits independently on this complete period. For arguments about later times, extend the binary digits by an independent Haar tail. All events used for (1) itself are decided within the original available prefix. In the filtration the fractional part and trit are known throughout and at date t we also know t binary digits.

Pair q enters at date $h_q$ with grade q on each arm. The shifts may use w further low digits, so we first regard the arms as observed at date $h_q+w$. By then the shifts and the first w parities are known. This follows from their period since the integer part of y is known modulo $3\cdot2^{h_q+w}$. At any later date t the grade is
$$
                   P(t)=q+p_{t-h_q},
$$
where p is the count on that arm. Its current endpoint is an integer affine function of the unused quotient with slope $3^{P(t)}$. Each step thus reads a predictable permutation of a fresh bit on each arm, sharing the underlying bit among all the arms. A class consists of all arms with equal grade and equal endpoint at that date. Once joined, a class stays together. Equality of endpoints at equal grade is measurable, since their slopes in the unused quotient agree.

For the ordinary absolute value estimates write each endpoint as
$$
                           2^{-t}3^{P(t)}y+B(t).
$$
The correction B is determined by the exposed data, even when using only a binary prefix. At first observation its magnitude is at most $\exp(O(1+w))$ by the branch formulas. With $u\in\{0,1\}$ the next parity it updates to $(3^u B+u)/2$, so
$$
    \mathbb E(\sqrt{|B(t+1)|}\mid\mathcal F_t)
               \le \theta\sqrt{|B(t)|}+1,\qquad
                  \theta=(1+\sqrt3)/(2\sqrt2)<1 .                              \tag{2}
$$
For two arms with grade difference g, the higher endpoint is $3^g$ times the lower plus an integer intercept c. The quantity $|c|/3^g$ is bounded by the sum of their absolute corrections. Conditional on the prefix, the lower input is Haar. Thus [Two groups (2)](../dual/TWOGROUP.md) applies to their further survival in different classes.

Use the common dates $T=\lfloor N/2\rfloor$, $s=\lfloor T/2\rfloor$. Let $K_*$ count pairs in distinct classes at T. Then $K\le K_*$, since T is after entry of all pairs and before their individual deadlines. We first bound the number of different classes at s, then the multiplicities with which the surviving pairs occupy these classes.

## 2. Bounded moments for the number of classes

Let $A_t$ be the number of classes at date t when all arms are observed. Put
$$
        H_t=1+N^{-1/2}\max_{\rm arms}|P(t)-t/2|,\qquad
        a_t=\|A_t\|_k,\qquad z_t=\|H_t\|_k
$$
for a fixed integer $k\ge8$. We claim
$$
                                 a_s\ll_k1.                                    \tag{3}
$$
Start at $t_0=\lceil N^{3/5}\rceil$. Then $a_{t_0}\ll\sqrt N$ and $z_{t_0}\ll_k1$. Indeed every first observation differs in grade from half its date by $O(\sqrt N+w)$ and the subsequent centered increments on each arm have the binomial maximal tails. A union bound over $O(\sqrt N)$ arms gives $L^k$ norm $O_k(\sqrt{t_0\log(2+N)})$ for the largest subsequent fluctuation up to $t_0$. By (2), at each $t\ge t_0$ the maximum of the absolute corrections is at most $N^{C_k}$ except on a set of probability at most $N^{-10k}$ for a sufficiently large $C_k$.

Take $t\ge t_0$ with $2t\le s$. Order the classes at t by grade, breaking ties arbitrarily. The number of classes at $2t$ is at most one plus the number of **adjacent** pairs in this list still distinct then. Indeed after replacing each class by its descendant, the number of distinct entries is at most one plus the number of changes along the list. On a history satisfying the correction bound, the conditional pair estimate therefore gives
$$
     \mathbb E(A_{2t}\mid\mathcal F_t)
          \ll_k \sqrt{N/t}\,H_t+\sqrt{\log(2+N)/t}\,A_t .
$$
The sum of the adjacent grade gaps is at most $2\sqrt N H_t$. As $A_{2t}\le A_t$, multiply this inequality by $A_t^{k-1}$, take expectations and apply Hölder. The bad histories contribute a negligible amount using $A_t\ll\sqrt N$. This yields
$$
   a_{2t}^k\ll_k \sqrt{N/t}\,a_t^{k-1} z_t+
                  \sqrt{\log(2+N)/t}\, a_t^k+N^{-k}.                          \tag{4}
$$
There is also
$$
                   z_{2t}\le z_t+C_k\sqrt{t/N}\,a_t^{1/k}.                    \tag{5}
$$
Only one representative of each class at t is needed for the next t steps. The conditional k-th moment of the maximum absolute centered increment is at most the sum of the individual k-th moments, bounded by $C_k t^{k/2}A_t$. Average and use $\mathbb E A_t\le a_t$.

For the iteration put $b_t=(t/N)^2a_t$. Then $b_{t_0}=O(1)$. From (4), for large N,
$$
                b_{2t}\le\tfrac34 b_t+C'_k z_t .
$$
Indeed the first term on the right in (4), after scaling and taking k-th roots, is at most $C_k b_t^{1-1/k}z_t^{1/k}$ since $(t/N)^2\sqrt{N/t}\le1$. Use Young's inequality and absorb the second term since $t\ge t_0$. Thus on the doubling sequence $b_t$ is bounded by a constant times the running maximum of $z_t$. By (5) that maximum increases by a factor at most
$$
                           1+C''_k(t/N)^{1/2-2/k}
$$
at a doubling, since it is at least one. The product is bounded by the geometric sum of the positive powers of $t/N$. At the last doubled time in $(s/2,s]$ we have $a_t=O_k(1)$, proving (3) by monotonicity. We will use $k=12$.

## 3. Two indices reaching the same pair of classes

For $i<j$ let $m=j-i$ and let $E_{ij}$ be the event that both specified pairs are still distinct internally at T, and at s they occupy the **same unordered pair of classes**. We prove
$$
              \Pr(E_{ij})\ll \frac{(1+w)^C}{\sqrt N(1+m)^{7/4}}.              \tag{6}
$$
The internal single-pair bound through T is $O((1+w)/\sqrt N)$ after conditioning on the first w bits used by the shifts. Indeed at that observation the gap is at most w and the log-intercept parameter is $O(1+w)$. This handles $m\le C_0(1+w)^4$, for any fixed large $C_0$, by increasing the polynomial exponent in (6). It also handles a single index in the final summation.

For the remaining m we can register just these two pairs in the variable $y'=\lambda_i y$ with relative grades 0 and m and relative dates 0 and $h=h_j-h_i=(\log_2 3)m+O(1)$. All grade comparisons and equalities at a common date are unchanged. The desired common dates in the new coordinates are $s'=s-h_i$ and $T'=T-h_i$. The original full period maps to an integral number of the required periods in $y'$, since its new length is $3^{i+1}2^{N+h_L+w-h_i}$. Thus we may again use the binary experiment of §1. Use $B_a(t)$ for the corrections in this new registration.

Put
$$
             M=2+m,\quad b=\lfloor m^2/\log^4 M\rfloor,\qquad t_b=h+b.
$$
Here $t_b<s'$ for all sufficiently large m, since $m\le\sqrt N$. At $t_b$ the probability that the grades of the first group are not all strictly below those of the second is $O_A(m^{-A})$ for every fixed A. Indeed the expected separation apart from the first w observed bits is $m-h/2+O(w)\gg m$. Marginal binomial tails apply after those bits. Even on the exceptional histories every grade gap is $O(m^2)$ and every log-intercept is $O(m^2)$ by the deterministic recurrence. The conditional probability of survival of the first internal pair to $T'$ is then $O(m^2/\sqrt N)$. The contribution of these exceptional histories fits (6).

We record the early joint cost. For any fixed $\delta>0$,
$$
          \Pr(\text{both pairs survive internally to }t_b)
                   \ll_\delta (1+w)^2 m^{-2+\delta}.                           \tag{7}
$$
Here the power loss in m is permitted. It is important that no loss involves N. We give the details of the reduction to [Two groups §3](../dual/TWOGROUP.md).

* For the first pair, survival to h after the initial w bits costs $O((1+w)/\sqrt m)$. Conditional on the prefix through h, the second input has the form $3^m U+c_0$ with U Haar. Its trit is already fixed, and revealing w more bits determines both shifts. Thus the conditional survival of that pair through m of its own steps costs $O((1+w)/\sqrt m)$ as well. This proves the initial product bound through common date $h+m$.
* Take common times u after h, from $u_0=\lceil m\log^2 M\rceil$ to b. Except on sets of probability smaller than every inverse power of m, at all these dates the groups have grade separation at least $c_0 m$ for some absolute $c_0>0$, all grades are $O(m^2)$, and both internal gaps at $u_0$ are $O(\sqrt{u_0}\log M)$. These follow by marginal binomial tails and a union bound as at $t_b$. The log-intercepts are $O(m)$ throughout by (2) and Markov. Here $w\le m^{1/4}$, so the initial observations do not alter the estimates.
* At stages $u,A^2u,\ldots$ with fixed large integer A and $A^2u\le b$, use [Two groups (4)](../dual/TWOGROUP.md) with weight $\prod_{l=1}^2(1+(g_l/\sqrt u)^4)$ for the two internal gaps $g_l$. The proof there applies exactly as in [Cross §2](../dual/CROSS.md) at ambient scale $m^2$. In detail, $m/\sqrt u\ge\log^2 M$ keeps the groups apart over each stage with conditional error tending to zero, $\log(m^2)=O(\log u)$ suffices for the stopped mixed clock, and the log-intercept bound is $o(u)$. At these dates all shifts were already fixed and the future parities are fresh in each coordinate. The conditional chance weighted at the next scale is bounded by $C_* A^{-2}$ times the current weight with $C_*$ absolute. Restrict to histories passing the current tests only, charging failures by the unconditional exceptional bounds. This argument uses no new independence of the groups.
* At $u_0$ the weight on the retained histories is at most a fixed power of $\log M$. Iterating to the last stage before b gives a factor at most $O_\eta((b/u_0)^{-1+\eta})$ for any fixed $\eta>0$ by choosing A large enough. Since $b/u_0\asymp m/\log^6 M$, the initial product bound times this factor and the log powers gives (7).

We next show why a repeated pair of classes needs a grade contact that still fails to merge through $T'$. Sort the four arms by grade at $t_b$. On the good ordering event the two arms of the first group come first and the two of the second group last. If $E_{ij}$ holds, mark each arm by its class at $s'$. The two different marks occur once in each group. The sequence of four marks can therefore be neither strictly separated in one order nor strictly separated in the other. If every pair of arms with different marks had avoided grade equality throughout $[t_b,s']$, each such pair would retain strict initial order since a gap changes by at most one. This is impossible because there are occurrences of each mark before the other and the two occurrences of one mark have equal grades at $s'$. Thus some two arms with different marks have a first equal grade in this interval. They must stay in different classes to $T'$, because after $s'$ their classes are the two classes still distinct internally at $T'$.

## 4. The log-intercept cost at contact

For any of the six fixed pairs of arms let $\tau$ be their first equal grade at or after $t_b$. This is an ordinary stopping time with no conditioning on later class marks. Put $V_\tau$ equal to their absolute intercept at that tie. We have, for every fixed finite $p\ge1$,
$$
          \left\|1+\sqrt{\log(2+V_\tau)}\right\|_p
                                  \ll_p \sqrt{\log M}.                         \tag{8}
$$
Indeed the deterministic bounds at $t_b$ and the conditional pair estimate there give
$$
                \Pr(\tau>t_b+u)\ll m^2/\sqrt{1+u}.
$$
In particular the tie is finite almost surely. This also bounds the $L^p$ norm of $\sqrt{\log(2+\tau)}$ by $O_p(\sqrt{\log M})$, by summing over dyadic multiples of $M^4$ and bounding smaller times directly. For every $t\ge t_b$ and each of the four arms, $\mathbb E\sqrt{|B_a(t)|}\ll1$ by (2), since $b\gg w$ with a diverging ratio. Consequently
$$
         D_* =\sup_{t\ge t_b}
                    \frac{2+\sum_a |B_a(t)|}{(2+t)^4}
              \quad\text{satisfies}\quad \mathbb E\sqrt{D_*}\ll1
$$
by summing the square roots. Since $V_\tau\le(2+\tau)^4 D_*$, this proves (8).

Let E be the event in (7), measurable at $t_b$. For a fixed pair to have $\tau\le s'$ yet stay distinct to $T'$, the conditional bound at $\tau$ is at most
$$
              C N^{-1/2}\big(1+\sqrt{\log(2+V_\tau)}\big)
$$
on $\tau\le s'$, since the remaining time is at least $T-s\gg N$. Multiply by $\mathbf1_E$, take expectation and use (8) with $p=32$. The resulting unconditional probability is at most
$$
           C N^{-1/2}\Pr(E)^{31/32}\sqrt{\log M}.
$$
With $\delta=1/16$ in (7) this is $O((1+w)^2 N^{-1/2}m^{-7/4})$. The union over six pairs and the earlier ordering exception prove (6). This argument charges the contact of a fixed pair without summing a survival bound separately over possible contact dates.

## 5. Counting multiplicities

For every unordered pair e of different classes present at s let $M_e$ denote the number of indices q occupying exactly those classes at s and still distinct internally at T. Zero multiplicities are allowed. Then $K_*=\sum_e M_e$. For any list of n different integer indices,
$$
           n^{5/2}\ll\sum_{i,j\text{ in the list}}(1+|i-j|)^{1/2}
$$
since a fixed positive proportion of its ordered pairs have separation at least $n/4$ for $n\ge4$. Thus (6) and the diagonal estimate in §3 give
$$
  \mathbb E\sum_e M_e^{5/2}
       \ll (1+w)^C\frac{L+1}{\sqrt N}
                   \sum_{m\ge0}(1+m)^{1/2-7/4}\ll(1+w)^C.                     \tag{9}
$$
There are at most $A_s^2$ possible e. Hölder first on this list and then in probability gives
$$
      \mathbb E K_*^2
          \le \mathbb E\left[A_s^{12/5}
                               \left(\sum_e M_e^{5/2}\right)^{4/5}\right]
          \le (\mathbb E A_s^{12})^{1/5}
                         \left(\mathbb E\sum_e M_e^{5/2}\right)^{4/5}.
$$
Use (3) and (9) to obtain (1). The intermediate class count handles all pairs of indices that reach different class pairs, without a separate power loss on the ambient time.
