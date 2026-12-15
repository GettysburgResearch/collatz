# A signed first response that separates cycles, escape and convergence

**Proposed written results with [PR 237, JETS §2][j] and [TAO §4][t] as inputs.** In [TRACE](TRACE.md), the rate at one prescribed trit detects the worst growth of the finite delays to that point. Now take uncorrected reciprocal weights and a moving target. A single maximum of signed first derivatives tests full ordinary convergence. Moreover the growth at every higher order, in the convergence case, is governed by the fixed address 4.

For $T x=(3^e x+e)/2$, $e=x\bmod2$, write $Q_n(x)$ for the odd count through n steps. Define
$$
  P_n(y;z)=\sum_{x\ge1:T^n x=y}
        \frac{(1+z)^{Q_n(x)}(1-z)^{n-Q_n(x)}}x,\qquad
  A_k(n)=\max_{3\le y\le4^n}\big(\partial_z^k P_n(y;0)\big)_+.
$$
All sums are finite. For every integer $k\ge1$,
$$
 \boxed{\displaystyle
 A_k(n)=
 \begin{cases}
   \Theta(n^{k+1})&\text{if an extra positive cycle exists},\\
   \Theta(n^k)&\text{if there is escape but no extra cycle},\\
   o(n^k)&\text{if every positive start reaches one}.
 \end{cases}}                                                       \tag{1}
$$
In particular full Collatz is equivalent to
$$
 \liminf_{n\to\infty}\ \frac1n
  \max_{3\le y\le4^n}\sum_{T^n x=y}\frac{2Q_n(x)-n}{x}=0 .           \tag{2}
$$
A multiple of three at y gives just the even inverse chain, so removing the positive part here cannot decrease the maximum by more than $n2^{-n}/3$.

The fourth-order test has a one-way implication without either analytic input. In this case the summand numerator, putting $b=2Q_n(x)-n$, is
$$
                 b^4-(6n-8)b^2+3n(n-2).
$$
It is at least $-O(n^2)$ by completing the square. At most $2^n$ different x occur per y, so the total reciprocal mass is at most $1+n\ln 2$. Thus the negative terms cost $O(n^3)$. If a fixed x never reaches one, then $T^n x\ge3$ and $T^n x\le(3/2)^n(x+1)$, and
$$
                   Q_n(x)\ge\frac{n\ln2-\ln x}{\ln(10/3)}
$$
since every odd departure has input at least three. Hence $b\gg n$ for large n and its summand gives $A_4(n)\gg_x n^4$. This already proves sufficiency of $\liminf A_4(n)/n^4=0$.

[PEAKS](../coordinator/PEAKS.md) gives a different trichotomy by looking at a single central grade. Here there is no grade restriction, and signed cancellation is crucial at first order. The estimates in (1) are asymptotic and do not prove any of the required upper bounds tending to zero.

## 1. Quantitative result within the third case

Let $M_r(4)$ be the root moment of TRACE, so its convergence for $r>0$ is equivalent to
$$
               \sum_{j\ge0}(1+j)^r |W_{j+1}(4)-W_j(4)|<\infty
$$
in the ordinary geometric-gap martingale of fair bits. Put $\Delta=\sup\{r\ge0:M_r(4)<\infty\}$, possibly infinite. If every positive integer reaches one, then
$$
 \boxed{\begin{split}
   \sup_n A_k(n)<\infty &\iff M_k(4)<\infty,\\
   \limsup_{n\to\infty}\frac{\ln(1+A_k(n))}{\ln n}
                              &=\max(0,k-\Delta).
 \end{split}}                                                       \tag{3}
$$
Thus boundedness of all these sequences is equivalent, **without a convergence assumption**, to full Collatz together with a uniform $O_\epsilon(x^\epsilon)$ bound on the time to one for every $\epsilon>0$. This follows from (1), (3) and TRACE since every start reaching one other than 1 and 2 passes 4. More generally, boundedness at just order k implies $o(x^{1/k})$ time to one. Indeed in the final argument of TRACE §4 one may use the vanishing tail of the convergent root k-sum when the remaining length tends to infinity.

## 2. Uniform reduction to a positive truncated moment

Keep $\beta=11/20$. A root from u of length j satisfies $Q_i(u)\ge\beta i$ for all $1\le i\le j$. A strict word has odd fraction below $\beta$ on every nonempty suffix. Cutting at the first maximum of $11i-20Q_i$ gives the same strict-then-root factorization as in TRACE. Put
$$
   B_k(y,n)=\sum_{\substack{0\le j\le n,\ T^j u=y\\
                            (u,j)\ {\rm root}}}\frac{(1+j)^k}{u}.
$$
Recall that all inputs on a path to $y\ge3$ are at least three. Every cycle on such a path has odd fraction at least $\ln2/\ln(10/3)>\beta$, by the same growth bound as for the fourth-order test. Thus strict paths to these targets are simple, since a repetition would leave a cycle as a terminal suffix.

For $u\ge3$ let $C_h(u;z)$ be the strict part of $u P_h(u;z)$. Its derivatives of every fixed order at zero are uniformly bounded in h and u. Indeed on each strict cell write $L=2^h3^{-Q_h}$. The normalized weight $1/L$ in [JETS §2][j] becomes $u/x$ by multiplication by $u/(u-b)$ with $b=u-x/L$. On these paths $x/L\asymp u$ by the simple-path product bound in [SPECTRUM §3](SPECTRUM.md). Hence the multiplier is a bounded monotone function of b on the support, extended by constants outside. The interval derivative bounds apply by integrating its level sets. For the change of variable in JETS take $w=(1+z)/(1-z)$, so $(2/(1+w))^h=(1-z)^h$. Also $C_h(u;0)\gg1$ on units modulo three, by the strict lower bound of [TAO §4][t] and $x\le Lu$. On nonunits $C_h(u;z)=((1-z)/2)^h$.

The exact expansion is
$$
 P_n(y;z)=\sum_{\substack{0\le j\le n,\ T^j u=y\\(u,j)\ {\rm root}}}
       \frac{(1+z)^{Q_j(u)}(1-z)^{j-Q_j(u)}}{u}
                    C_{n-j}(u;z).
$$
The derivative argument of TRACE §3 gives, for $k\ge1$,
$$
 c_k B_k^*(y,n)-O_k(B_0(y,n))\le\partial_z^k P_n(y;0)
                              \le O_k(B_k(y,n)),                  \tag{4}
$$
where the star restricts to units u. In particular the leading root derivative is $(2Q_j-j)^k+O_k((1+j)^{k-1})$, with $2Q_j-j\ge j/10$. On nonunits the same lower sign holds if $n-j\le j/20$ and j is large, and otherwise the negative contribution before dividing by u is uniformly bounded.

For a nonperiodic target y the moment $B_0(y,n)$ is uniformly bounded. Each u occurs at most once. If $j\ge\lfloor\log_2 u\rfloor$ its contribution is from a power-sparse set as in [CLOCKS §2](CLOCKS.md), with $Y=1$. For the remaining u, at fixed j the number of possible words is $O(2^{H_2(\beta)j})$ and $1/u\le 2^{-j}$. Here $H_2$ is entropy in bits. The resulting series is geometric. For arbitrary y the same counting gives $B_0(y,n)\ll1+n$, allowing up to $n+1$ occurrences in the sparse part.

On nonperiodic targets the star can be removed from (4) after changing constants. Indeed the two inputs u and $I_v y$ in TRACE give the same unit test on a root word v, and $a_v\asymp y/u$ since all these paths are simple. The proof of TRACE (5) works with the hard cutoff $l(v)\le n$ on both sides, since the retained unit root is shorter and the empty root costs at most one. We obtain
$$
    1+\big(\partial_z^k P_n(y;0)\big)_+
                            \asymp_k 1+B_k(y,n)
          \qquad(y\ge3\text{ nonperiodic}).                       \tag{5}
$$

## 3. The two failure cases

The upper estimates in (1) follow at once from (4) and the bounds on $B_0$. For an extra cycle choose a point u on it with every forward prefix satisfying the root condition. For example take its least member, using $T^i u\ge u$ and the growth bound above. Every cycle site is a unit modulo three by the occurrence of an odd step. With $y=u$, every multiple j of the cycle length counts in $B_k^*(y,n)$, giving $\gg_u n^{k+1}$. The subtracted error in (4) is $O_k(n)$.

For an escaping component take a point u on its orbit after cutting at the first global maximum of $11i-20Q_i$. Such a maximum exists by the growth bound through n steps from any fixed launch avoiding one. Then u satisfies the root condition forever. Take $y=T^n u\le4^n$ for all sufficiently large n. Its nonperiodic test (5) gives the lower bound $\gg_u n^k$.

## 4. Reduction to the fixed terminal address

Suppose all starts reach one. Then every $y\ge3$ is nonperiodic and reaches 4. A root $(u,j)$ contributing to $B_k(y,n)$ extends to the full path from u to 4 of some length t. If this is still a root, charge u once to the fixed-target sum with weight $(1+\min(t,n))^k/u$.

Otherwise the first maximum of the score on this path occurs at length $h>j$. The strict initial path ends at $v\ge3$ and satisfies $v\ll u2^{-(1-\beta\gamma)h}$, $\gamma=\log_2 3$, by the simple-path product bound. Thus $u\gg 2^{(1-\beta\gamma)j}$. These discarded terms have **bounded** total cost uniformly in y and n. Indeed if $j\ge\lfloor\log_2 u\rfloor$, sum $(1+\log u)^k/u$ over the same sparse set as before, using $j\ll1+\log u$. Otherwise sum $(1+j)^k2^{-(1-H_2(\beta))j}$.

Write $b_t$ for the sum of $1/u$ on all length-t roots to 4. By comparability $M_r(4)\asymp\sum_t (1+t)^r b_t$. We have proved
$$
   1+\sum_{t\le n}(1+t)^k b_t
      \ll_k 1+A_k(n)
      \ll_k 1+\sum_{t\ge0}(1+\min(t,n))^k b_t .                    \tag{6}
$$
The lower bound uses (5) at $y=4$. Since $\sum b_t<\infty$, dominated convergence after division by $n^k$ gives the final branch of (1). The boundedness claim of (3) is immediate. For $r<\min(k,\Delta)$ the right side is $O_{k,r}((1+n)^{k-r})$, also valid at $r=0$. Conversely a bound $O(n^a)$ with $0\le a<k$ on the left implies $M_r(4)<\infty$ whenever $0\le r<k-a$ by dyadic summation. This proves the exponent formula.

[j]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/JETS.md
[t]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md

[response.py](response.py) checks the uncorrected and trit factorizations with exact derivatives through order four on 15,872 ordinary paths. It tests finite identities only.
