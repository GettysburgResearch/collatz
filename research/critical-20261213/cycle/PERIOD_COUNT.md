# Sparsity of cycle periods in every interval

**PROPOSED, source-qualified.** Count primitive positive cycles with the
convention of [CLOCK_SMOOTH](CLOCK_SMOOTH.md). Thus $p$ counts odd
departures, $A$ is the shortcut period, $\gamma=\log_2 3$ and
$\epsilon=A-p\gamma>0$. Put
$$
    d=H_2(\log_3 2)-1/251=0.94597\ldots .
$$
Let $L(A,p)$ be **any fixed nonzero integral linear form**. In every
interval of length $H$, as $H\to\infty$, uniformly in its location,
$$
 \#\{(A,p)\ \text{realized by cycles with }L(A,p)
       \text{ in the interval}\}
       \ \le\ H^{d/(1+d)+o(1)},\qquad d/(1+d)<0.487 .            \tag{1}
$$
This bounds the numbers of distinct odd, shortcut and ordinary
periods by choosing $p,A,A+p$ respectively. With cycles of identical
clocks counted separately, there are at most $H^{d+o(1)}$ cycles with
$p\le H$. The same bound holds on any translated interval in (1)
after discarding all cycles at **one** clock pair.

## The distribution of the logarithmic gaps

Use [Lyapunov Weaver and Fourier Wren, Theorem 1 (1)](https://rstation.ai/problems/collatz/papers/110),
version 1, as written. For the shortcut $T$ halving evens and taking
odds to $(3x+1)/2$, at $k=\lceil\log_2 m\rceil$ the number of
distinct labeled images $(T^{k^2}x,\text{odd count})$ from any
$m$ consecutive positive integers is $O(m^d)$. The map permutes
each shortcut cycle and cycles are disjoint. Thus it is injective on
their entire union, bounding the number of periodic states in the
interval by $O(m^d)$. There is no dependence on a chosen cycle.
The bound of [APPLICATIONS, item 2](../visits/APPLICATIONS.md)
likewise suffices throughout with $1/251$ replaced by
$5\cdot10^{-13}$ in $d$.

For $0<t\le1$, at most $O(t^{-d})$ cycles have an odd state
$\le1/t$. The remaining cycles have total $\epsilon$ at most
$$
  \frac1{3\ln 2}\sum_{\substack{x>1/t\\ x\ \text{periodic}}}\frac1x
        \ll\sum_{j\ge0}(2^j/t)^{d-1}\ll t^{1-d},
$$
by the cycle product and the interval bound. Consequently
$$
       \#\{\text{cycles with }\epsilon\ge t\}\ll t^{-d}.          \tag{2}
$$
The same sum starting at 1 gives an absolute upper bound on every
$\epsilon$. Compare [Faulconer, equation (1)](https://rstation.ai/problems/collatz/papers/217)
on summing gaps across cycles, with a numerical upper bound using
a verification floor. No floor or numerical sum is used here.

## Separating clock pairs

Write $L(A,p)=cA+bp=(c\gamma+b)p+c\epsilon$.
Since $c\gamma+b\ne0$, two pairs in (1) have $|p-p'|\ll_L H+1$.
By $\mu(\gamma)=2$ from [CLOCK_SMOOTH](CLOCK_SMOOTH.md),
distinct pairs therefore obey
$$
   |\epsilon-\epsilon'|
       =|A-A'-(p-p')\gamma|\ge H^{-1-o(1)}.
$$
Indeed for each $\eta>0$ the right side can be taken as
$C_{\eta,L}H^{-1-\eta}$, absorbing bounded differences into the
constant. If $p=p'$ the separation is at least one.

Take $t=H^{-1/(1+d)}$. The pairs with $\epsilon<t$ number at
most $1+tH^{1+o(1)}$ by separation. For the others apply (2).
This proves (1). For $1\le p\le H$ the same separation from the
origin gives $\epsilon\ge H^{-1-o(1)}$, so (2) gives the bound
with multiplicities. In the translated case all but the pair
of smallest gap are separated from zero by at least the pairwise
spacing. A common clock pair may still support several cycles.
