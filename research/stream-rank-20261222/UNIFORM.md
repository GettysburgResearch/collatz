# Parity prediction on uniformly random ordinary inputs

**PROPOSED.** The input here is exactly uniform among all positive $n$-bit integers. There are no selected congruence classes, hidden input factors or chosen laws on the digits. The bound is weaker in order than [BLOCKS](BLOCKS.md), which uses a specially chosen distribution. This proof uses the elementary pair estimate in [PROBES §3](historywork/PROBES.md) but neither the compiler nor the proposed convergence inputs.

Use $T(2u)=u,\ T(2u+1)=3u+2$, $Q_s$ for the count of odd departures at dates $0,\ldots,s-1$, and $F_n(X)=T^n(X)\bmod2$. Give the bottom $k$ bits to one player and the remaining $n-k$ to the other. Suppose, for any fixed $\epsilon>0$,
$$
 (1-\tfrac12\log_2 3+\epsilon)n\le k\le (1-\epsilon)n.
$$
This includes the balanced split for sufficiently small fixed $\epsilon$. The two blocks are independent, with the high bit fixed to 1. All norms below use the corresponding probability measures.

* For $S=(-1)^{F_n}$, the absolute correlation with any product of two bounded functions of the respective blocks, each of modulus at most one, is $O_\epsilon(n^{-1/6})$.
* For any fixed advantage $\eta>0$ over a fair guess, a Boolean predictor on the two blocks needs real matrix rank $\Omega_{\epsilon,\eta}(\sqrt n)$, for either its sign or its zero-one matrix. More generally the rank bound holds for a real table of mean square at most one having absolute correlation at least $2\eta$ with $S$.
* A randomized two-party protocol with success at least $1/2+\eta$ under this uniform input law needs at least $\tfrac12\log_2 n-O_{\epsilon,\eta}(1)$ communicated bits in the worst case. Its external information cost in bits is at least $(\eta-o(1))\log_2 n$. In particular after a transcript of $o(\log n)$ external information the bit is still asymptotically fair, even given either one block, in mean absolute posterior deviation.

The leading one and the **extra** observation at date $n$ matter. A proof treating all $n+1$ low launch digits as random would address a different problem. On this uniform law the first-descent decision has a trivial asymptotically correct constant guess, as explained at the end.

## 1. A Fourier estimate for the remaining steps

On $\mathbb Z/2^{m+1}$ put $f_m(y)=(-1)^{T^m(y)\bmod 2}$. The lift formula makes this well defined. It changes sign on adding $2^m$, hence its normalized Fourier coefficients vanish at even frequencies. We claim
$$
                        \|\widehat f_m\|_\infty\ll m^{-1/4}.                 \tag{1}
$$
This is a complete-period version of the frequency argument in [JOINT §3](JOINT.md). Take $l=\lfloor m/2\rfloor$ and decompose the variable as $u+2^l v$ with $0\le u<2^l$. For each fixed $u$ the remaining variable after $l$ steps is $c+3^qv$, where $q=Q_l(u)$ and $c=T^l(u)$. Thus
$$
 |\widehat f_m(j)|\le\mathbb E_u
    |\widehat f_{m-l}(3^{-q}j\bmod 2^{m-l+1})|.
$$
For odd $j$ these indices are distinct as $q$ runs from zero to $l$ for sufficiently large $m$, by the order $2^{m-l-1}$ of three at this modulus. The law of $q$ is binomial with largest atom $O(m^{-1/2})$ by the bijection of residue words with parity words. Cauchy–Schwarz and Parseval give (1).

Consequently for independent uniform $x,y$ on the full period, odd $d$, and arbitrary complex tests $g,h$,
$$
 |\mathbb E f_m(x+dy)g(x)h(y)|\ll
                m^{-1/4}\|g\|_2\|h\|_2 .                                   \tag{2}
$$
Expand in characters and apply Cauchy–Schwarz to the two test spectra. Multiplying frequencies by $d$ is a permutation.

## 2. A later cut and a rounded count

Let $\gamma=(\log_2 3)/2$. Choose $m=\lfloor\epsilon n/4\rfloor$ and $s=n-m$. Decompose the input
$$
  X=Z+2^s U,\qquad Z=V+2^k W ,
$$
with $V$ the low player’s full block, and $(W,U)$ the high player’s block. These three variables are independent and uniform in their ranges. $Z$ is uniform modulo $2^s$ and $2^{m-1}\le U<2^m$. The middle digits $W$ let us put the **analytic cut later than the communication cut**. In particular
$$
       \gamma s-(s-k)-m=\gamma s-(n-k)\ge c_\epsilon n
$$
for some $c_\epsilon>0$.

Set $q=Q_s(Z)$ and $b=T^s(Z)$. The exact state is $b+3^qU$. Put $D=b-3^qZ/2^s\ge0$. Under the uniform marginal on $Z$ we have $\mathbb E\sqrt D=O(1)$. Indeed the correction starts at zero and updates to $(3^eD+e)/2$ with a fresh fair parity $e$, giving a square-root contraction $(1+\sqrt3)/(2\sqrt2)<1$ plus a bounded term.

Choose an integer grid width $1\le L\le\sqrt n$. Round $q$ down to $a=L\lfloor q/L\rfloor$. Define the replacement state
$$
       c_a(Z)+3^aU,\qquad c_a(Z)=\lfloor 3^a Z/2^s\rfloor .
$$
The count gap is $g=q-a<L$. In the relation between the true state and $3^g$ times the replacement the displacement is the integer $b-3^g c_a(Z)$, and
$$
     0\le (b-3^g c_a(Z))/3^g\le D+1.
$$
Condition on $Z$. The first $m-1$ bits of $U$ are still fair. The conditional pair bound [PROBES §3, (6)–(8)](historywork/PROBES.md) applied with corrections $D$ and $c_a(Z)-3^a Z/2^s\in(-1,0]$ gives nonmerger probability by date $m-1$ at most $C(1+L+\sqrt D)/\sqrt{m-1}$. Indeed one can regard the two records as having the same common prefix $Z$ at date $s$, and arbitrary entering counts $q,a$. The second record need not be reachable by the original low input. Merger means equality of both values and exponents for **all** remaining high digits, including the fixed leading one. Averaging,
$$
       \Pr\{S\ne f_m(c_a(Z)+3^aU)\}\ll_\epsilon L/\sqrt n.                  \tag{3}
$$

## 3. A bounded number of convolution matrices

Keep only bins with $|q-s/2|\le A\sqrt n$, writing $S_0$ for the replacement sign on this event and zero elsewhere. For fixed $A$ or even $A=o(\sqrt n)$ the discarded mass is $O(e^{-2A^2})$ by Hoeffding. Each retained grid value satisfies
$$
         2^{m+1}\ll 3^a/2^{s-k},\qquad 3^a<2^s .
$$
For **fixed** $W=w$ and candidate $a$, before checking whether its bin applies, the distribution of $c_a(V+2^kw)$ modulo $M=2^{m+1}$ has density at most a constant relative to uniform. Indeed as $V$ increases the underlying real progression has step $\Delta=3^a/2^s<1$ and total length $2^k\Delta\gg M$. Any one residue occurs at most $(2^k\Delta/M+2)(1+1/\Delta)$ times. The high variable $3^aU$ has density bounded by four on the same group.

Take a test $G(V)H(W,U)$. For fixed $w$ split $G$ by the bins applying to $(V,w)$, including the cutoff, to give disjoint pieces $G_{a,w}$. Pushing each piece to $c_a$ with its probability weight gives a function on the uniform group of norm at most $C\|G_{a,w}\|_2$ by the density estimate and conditional Jensen. The same applies to $H(w,U)$. By (2), then Cauchy–Schwarz over bins and over $w$,
$$
 |\mathbb E S_0 G H|
   \ll_\epsilon n^{-1/4}(1+A\sqrt n/L)^{1/2}\|G\|_2\|H\|_2 .              \tag{4}
$$
In particular for every fixed $\delta>0$ one can make $\|S-S_0\|_2\le\delta$ by first taking $A$ a sufficiently large constant and then $L=\lfloor c\sqrt n\rfloor$ for a sufficiently small constant $c>0$, by (3). Now the operator bound in (4) is $O_{\epsilon,\delta}(n^{-1/4})$.

For the stated discrepancy rate take $L=\lfloor n^{1/3}\rfloor$ and keep $|q-s/2|\le c_\epsilon' n$ for a sufficiently small constant so the density bounds still hold. For bounded tests sum the individual bin estimates instead of counting bins in (4). The cost beyond $O_\epsilon(n^{-1/4})$ is at most
$$
   \sum_a \mathbb E_w\|G_{a,w}\|_2
      \le \sum_a \sqrt{\Pr\{L\lfloor q/L\rfloor=a\}}
      \ll (1+\sqrt n/L)^{1/2}.
$$
Group bins by the distance of their left endpoint from $s/2$ in units of $\sqrt n$. Shell $j\ge0$ has $O(1+\sqrt n/L)$ bins and total probability $O(e^{-c j^2})$ by Hoeffding. Sum Cauchy–Schwarz over shells. Thus the operator contribution for bounded tests is $O_\epsilon(n^{-1/6})$, as is the $L^1$ error by (3).

## 4. Rank and external information

For a real test table $B$ of rank $r$ and $\|B\|_2\le1$, take a singular value decomposition in the two probability spaces. The sum of its singular values is at most $\sqrt r$. Hence (4) gives
$$
       |\mathbb E SB|\le\delta+C_{\epsilon,\delta}n^{-1/4}\sqrt r .
$$
Take $\delta=\eta$ for the rank conclusion. Converting a zero-one table to signs increases rank by at most one. For a worst-case communication bound fix coins to preserve the advantage. A deterministic protocol with $b$ bits has at most $2^b$ leaves, each a rectangle on which the answer sign is constant, or a function of the player who announces the answer. Its rank is at most $2^b$.

For information use the public transcript model of [INFORMATION §2](rankwork/INFORMATION.md). Let $I$ be external information in nats conditional on the public coins, and $\ell$ the transcript likelihood ratio at fixed coins and transcript. By independence of the input blocks and the private coins, $\ell$ factors as $g(V)h(W,U)$ with each factor nonnegative of mean one. For an arbitrary signed transcript test of modulus at most one, possibly also seeing either block, cap the likelihood by
$$
              \min(\ell,e^K)=e^{K/2}\sqrt\ell\,e^{-|\ln\ell-K|/2}
$$
with value zero at zero. The lost mass is at most $(I+1/e)/K$ by the same argument as INFORMATION (3). Fourier inversion of $e^{-|x|/2}$ is an average of characters with probability density $(1/2)/(\pi(1/4+\xi^2))$. Thus each capped term is $e^{K/2}$ times an average, up to phase, of products $g^{1/2+i\xi}h^{1/2+i\xi}$. Both factors have norm one. Absorb any extra one-block test into its own factor. Using (4) on $S_0$, and charging $S-S_0$ against the original bounded test first, proves
$$
 |\mathbb E S\,{\rm test}|\le
     \delta+(I+1/e)/K+C_{\epsilon,\delta} e^{K/2} n^{-1/4}.
$$
For fixed advantage take $K=(1/2-\delta)\ln n$ and let $\delta\downarrow0$ after taking limits, giving the claimed information bound. Taking the sign of a posterior mean gives the posterior assertion.

## Scope and checks

For $G$, the multiplier through $n-1$ steps is $3^{Q_{n-1}}/2^{n-1}$ with a fair binomial count. It tends to zero in probability and the additive correction relative to $X$ is bounded by $(3/2)^{n-1}/2^{n-1}$. Thus the uniform raw input gives $G=1$ with probability tending to one. [JOINT](JOINT.md) uses a different law to retain both decisions.

[uniform.py](uniform.py) checks the complex Fourier recursion numerically and exhausts the indicated lifts with $k=2m$ for $m=2,\ldots,7$. It uses a larger grid relative to the available digits than would give a good finite approximation at these sizes. The proof of the limit uses the pair tail and asymptotic estimates, not the observed fraction of mergers.
