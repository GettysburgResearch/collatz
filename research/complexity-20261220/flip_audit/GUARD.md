# Two short checks for a certificate based on counts

**PROPOSED.** These are elementary alternatives for the finite part of [Two counts](../response/TWO_COUNTS.md). The first supplies its exact distinct-input hypothesis using only integer products and geometric sums. The second allows a little extra time and dispenses with that hypothesis and the small-state table altogether. The limiting probabilities still use the separate analytic estimates. [TwoCounts.lean](../lean/TwoCounts.lean) now verifies §2 as later_certificate, with arbitrary parameters satisfying the integer budget inequalities. The rational argument in §1 is outside that formalization.

Use $T(y)=(3^e y+e)/2$ with $e=y\bmod2$, $y>0$, and let $Q_t$ count the first $t$ odd departures.

## 1. A rational proof of the input called SmallLoss

Let $y_i=T^i y$ for $0\le i\le d$. Suppose the **inputs** $y_i$, $0\le i<d$, are distinct and exceed $4096$. There is no condition on $y_d$. We claim
$$
                 2^d y_d\le 2^{64}3^{Q_d(y)}y .                   \tag{1}
$$
This gives exactly the estimate needed by [TwoCounts.lean](../lean/TwoCounts.lean). Its degenerate case $y=0$, $d=0$ is immediate before taking any ratios, and $y=0$ is excluded by the assumptions for $d>0$. No logarithm, real exponential, concentration theorem or estimate for cycles is needed.

Group the input indices in octaves $[2^r,2^{r+1})$ for $r\ge12$. Write $r=5t+a$, $0\le a\le4$, so $t\ge2$. Charge at most $5t$ indices in this octave for which $i+5t\ge d$. For each remaining index consider the $5t$ departures starting there, of count $q$.

* On the whole octave every word of $5t$ departures occurs $2^a$ times by binary parity lifting. The number with $q\ge3t$ is bounded by weighting these words by $(3/2)^q/(3/2)^{3t}$. Its fraction of the octave is at most
$$
             \left(\frac{(5/4)^5}{(3/2)^3}\right)^t
                          =\left(\frac{3125}{3456}\right)^t
                          \le(10/11)^t.
$$
This bounds the number of distinct inputs selected from that octave, regardless of the trajectory's selection rule.
* For $q<3t$, using the lower bound on all intervening inputs gives
$$
             y_{i+5t}
              < 2^{a+1}(3+1/4096)^{3t}\le 2^{a+1}28^t .
$$
All these later inputs are distinct since $i+5t<d$. Their number divided by $2^r$ is at most $2(7/8)^t$.

Consequently
$$
 \begin{aligned}
    \sum_{i<d}\frac1{y_i}
      &\le \sum_{r\ge12}\frac r{2^r}
           +5\sum_{t\ge2}\big((10/11)^t+2(7/8)^t\big)\\
      &<1+5\left(\frac{100}{11}+\frac{49}4\right)<108.
 \end{aligned}
$$
These sums may be truncated at the largest occupied octave and bounded by the displayed geometric majorants, using $r2^{-r}=(r+1)2^{1-r}-(r+2)2^{-r}$.

Put $x_i=(y_i\bmod 2)/(3y_i)$, so $\sum x_i<36$. For nonnegative $u_i$ of sum less than one, $\prod(1+u_i)\le1/(1-\sum u_i)$ by induction. Bernoulli's inequality now gives
$$
       \frac{2^d y_d}{3^{Q_d(y)}y}
           =\prod_{i<d}(1+x_i)
           \le\left(\prod_{i<d}(1+x_i/128)\right)^{128}
           <(32/23)^{128}\le2^{64},
$$
the last comparison using $32^2<2\cdot23^2$. This proves (1).

## 2. A second count taken a little later

Set $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $k=\lfloor n/\mu\rfloor$, $s=\lfloor\sqrt k\rfloor$. Equivalently $k$ is the largest integer with $4^k\le4^n3^k$. Set
$$
  \ell=\lceil\log_2(k+1)\rceil,\qquad
  R=\lfloor s/(2\ell)\rfloor,\qquad
  P=\lceil k/R\rceil,\qquad L=16P.
$$
Take $s\ge7$ and $R\ge1$. We propose the two-count test
$$
             2Q_k(x)+s\le k,\qquad
           100(Q_{k+L}(x)-Q_k(x))\le51L .                          \tag{2}
$$
For **every** $0<x<2^{n+1}$, acceptance implies a visit to 1 by date $k$ itself. This uses monotonicity of the branch products, a telescoping product and $O(\sqrt k\log k)$ extra dates in the test. The readout is still before $5n$ for all sufficiently large $n$.

Suppose otherwise. All inputs through $k-1$ exceed two. A repeat among them of period $D\le P$ makes the future periodic, forever avoiding 1 and 2. Any whole period must have odd count at least $4D/7$, since the odd multiplier is at most $5/3$ and $(10/3)^4<2^7$. Thus the last $L$ dates contain at least $(4/7)(L-P)=(15/28)L$ odd steps, contradicting the second comparison.

Partition the first $k$ dates into at most $R$ blocks of length at most $P$. In each block the $m$ inputs are distinct. Sorting these positive integers shows
$$
                  \prod_{\rm block}(1+x_i)
                      \le\prod_{u=1}^m(1+1/u)=m+1
$$
with the $x_i$ of §1. The full correction is at most $(k+1)^R\le2^{s/2}$. By maximality of k we have $2^{2n}3^k<4^{k+1}$. Squaring the formula for the final state and using the first comparison,
$$
          1\le(T^k x)^2
               < 4^{n+1} 3^{k-s}4^{-k}2^s
               < 16(2/3)^s<1
$$
for $s\ge7$. The contradiction proves the assertion. This proof has no dependence on the distinct-segment estimate (1).

## 3. Population comparison

For $X$ uniform on $[2^n,2^{n+1})$, (2) and the original [Two counts (1)](../response/TWO_COUNTS.md) differ with probability $o(1)$ under the one-arm inputs of [Window §§2–3](WINDOW.md). Both are zero on failures by their finite soundness. For a successful trajectory first reaching 1 at $\tau$ the centered count over the extra interval is bounded in absolute value by $(\tau-k)_+/2+1$. This is $O_{\Pr}(\sqrt n)$ on successes in the unconditional exceptional-probability sense by [Renewal (1)](RENEWAL.md), and $\sqrt n=o(L)$. Thus the later guard rejects only $o(1)$ mass of successes. The analogous estimate for the original preceding guard is [Two counts §3](../response/TWO_COUNTS.md). Both use exactly the same first comparison. The other limiting claims there, including the single-toggle probability with its additional inputs, therefore transfer by the uniform marginal laws.

[Finite checks](check_probes.py) verify the rational majorants, correction bound on short distinct segments, and both launch and calendar inequalities on sample inputs. They do not establish the asymptotic claims.
