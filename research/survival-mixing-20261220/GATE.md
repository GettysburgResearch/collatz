# A single crossing splits the arrival window three ways

**PROPOSED, SOURCE-QUALIFIED.** Use [Corridors](CORRIDORS.md), [Killed](KILLED.md) and their written inputs, in particular the real-coordinate argument of [PR 251, Octaves §§1–2][oct] and the terminal law of [Flux][flux]. The threshold test uses just one walk on an unmodified integer.

## 1. The observable

Take $X$ uniform on $[2^n,2^{n+1})$, positive shortcut $T$, $b_i=2Q_i-i$ as in Corridors, $\gamma=\log_2 3$, $\rho=1-\gamma/2$, $L_n=n/\rho$. Write
$$
 \sigma=\inf\{i:b_i=1\},\qquad l=\lfloor L_n\rfloor,\qquad
                  l_\pm=\lfloor L_n\pm n^\beta\rfloor
$$
for any fixed $1/2<\beta<1$. Write $p,p_E,p_C$ for natural densities reaching 1, escaping, and reaching some other cycle respectively. The limit **conditional on $\sigma>n$** is

| Observable | Limiting probability |
|---|---|
| $n<\sigma\le l_-$ | $1-\sqrt\rho$ |
| $l_-<\sigma\le l$ | $\sqrt\rho\,p_E$ |
| $l<\sigma\le l_+$ | $\sqrt\rho\,p_C$ |
| $\sigma>l_+$ | $\sqrt\rho\,p$ |

The final row also holds with $\sigma=\infty$. In the last three rows the stated classification is correct up to vanishing conditional error on the **same starts**. More precisely, conditional on $\sigma>l_-$ the three tests recover the three eventual outcomes with probability tending to one and the outcomes have their ordinary proportions. Replacing $l$ by $l+O(1)$ makes no difference. Thus it suffices for Collatz to show, even on one subsequence,
$$
 \Pr(l_-<\sigma\le l_+\mid\sigma>n)\to0.
$$
A uniform fixed-date comparison with fair first passage up to $l_-$ is proved in Corridors. Extending it through $l_+$ for just this test to error $o(1)$ after conditioning is open. No uniform error for arbitrary full parity strings is implied.

## 2. The law up to the last record with a barrier

Use the last strict score record above 2 with terminal state $Y$, date $J$. Set $K=1-b_J$ and put $c=\rho\log 2$. For each fixed terminal $y$, in the sense of finite measures on $u\ge0$,
$$
 \sqrt n\Pr(\sigma>J,\ Y=y,\ K/\sqrt{L_n}\in du)
       \ \longrightarrow\
       \sqrt{2\rho/\pi}\ {H(y)\over c}\,u e^{-u^2/2}\,du .          \tag{1}
$$
The convergence permits summation over any collection of terminals. In particular conditioning on the rare barrier event preserves the ordinary weights of **all** the components.

Here are the details needed for an ordinary, unweighted octave. In the killed row of [Killed §2](KILLED.md) carry the extra real coordinate
$$
             r=\log_2(x/(R_J y)),\qquad R_J=2^J/3^{Q_J}.
$$
It is in a fixed compact interval by Flux (6). Give each term mass $y/x$. In distribution-function norm $\sup_a|\mu((-\infty,a])|$ the bound (1) of Killed still holds for the error row (with the $y$ already included). Indeed prefixing the even predecessor preserves $r$, and for the odd predecessor testing $r\le a$ changes the old launch threshold by $1/2$. At each fixed grade this affects at most one integer of weight $O(1/R_J)$ on the old scale. All interval estimates in Killed hold on the truncated interval. This is the real-coordinate extension used in Octaves (2) with the additional barrier. Applying the proof of Killed (4), the mass $yH(y)$ there becomes the limiting unrestricted real measure $\nu_y$ of Octaves, of that total mass. In particular the error $o(1/J)$ is uniform on the central range in this norm and also after integrating any uniformly bounded test of uniformly bounded variation.

At distance $k$ and grade $j$, $J=k-1+2j$ and $\log_2 R_J=k-1+2\rho j$. Set $N=n-\log_2 y$. Multiply the real measure by $1/y$ and integrate
$$
              g(k-1+2\rho j-N+r),\qquad
                   g(a)=2^a1_{[0,1)}(a).
$$
This gives the exact ordinary probability for this row, since $g$ supplies $x/2^n$ on the octave. Only boundedly many $j$ contribute for each $k$. If $N$ is large then $J\asymp N$ on contributing rows, by the strict record grade bound, and
$$
               \rho J=N-\gamma(k-1)/2+O(1).                      \tag{2}
$$
For $y\le2^{n/2}$, Killed (3) bounds the sum over $k$ by $O(1/(y\sqrt n))$ and allows restriction to $\delta\sqrt{L_n}\le k\le B\sqrt{L_n}$ with arbitrarily small scaled loss as $\delta\downarrow0$, $B\uparrow\infty$. For larger $y$ the unrestricted octave bound $O(1/y)$ from Octaves and the power tail of Flux (3) give exponentially small total cost. This proves the required domination.

For fixed $y$ in the central range, $J=L_n+O_{B,y}(\sqrt n)$. Replace the scalar kernel by $4k L_n^{-3/2}\varphi(k/\sqrt{L_n})$, incurring $o(1/n)$ per contributing row. Now sum in $j$. The periodic sum of translates of $g$ by $2\rho$ has mean $1/(2\rho\log 2)=1/(2c)$ and bounded variation over a period. The phases $k-1-N+r$ advance by one, irrational relative to $2\rho$. Their averages over growing intervals approach this mean uniformly in the starting phase. This follows by geometric summation on characters and upper and lower continuous approximation of a function having finitely many jumps on a period. It also holds in Riemann sums with continuous weights in $k/\sqrt{L_n}$ by fixed interval approximation. All contributing indices $j$ are then valid since the central grade is $J/2+O(\sqrt J)$. Integrate against $\nu_y$, then remove the cutoffs. The resulting coefficient $4\sqrt\rho/(2c\sqrt{2\pi})$ gives (1).

## 3. Crossing at a terminal

The fair reflection formula gives $\Pr(\sigma>n)\sim\sqrt{2/(\pi n)}$ by the exact parity bijection. By Corridors, $\Pr(\sigma>l_-)\sim\sqrt{2\rho/(\pi n)}$. The latter equals the leading mass in (1) summed over $y$. Also by (2) and the truncations used in (1), $J\ge l_-$ except with $o(n^{-1/2})$ probability on $\sigma>J$. Thus $\{\sigma>J\}$ and $\{\sigma>l_-\}$ have symmetric difference of probability $o(n^{-1/2})$.

On $\sigma>J$ use a fixed terminal $y$ and take $k$ in the central range. The first crossing is exactly $J+s_k(y)$, allowing infinity. For success $k$ eventually exceeds the bounded maximum and no crossing occurs. On escape write $z_y(k)=T^{s_k(y)}y$. The product of logarithmic corrections is bounded on this path by summability of the reciprocal states as in [One grade §5](ONEGRADE.md). Hence
$$
 \rho s_k(y)=\log_2 y+\gamma k/2-\log_2 z_y(k)+O_y(1),\qquad
       \rho(\sigma-L_n)=-\log_2 z_y(k)+O_y(1).
$$
This tends to minus infinity even without a lower speed. Its absolute value is $O_y(k+1)$ by the elementary bound $s_k\le10k+2$ for terminals. On a failed cycle of period $P$ and gain $d=2Q_P-P>0$, we have $s_k=(P/d)k+O_y(1)$. Since $3^{Q_P}<2^P$ by the positive intercept of a lap,
$$
       P/d>\gamma/(2\rho),\qquad
       \sigma-L_n=(P/d-\gamma/(2\rho))k+O_y(1).
$$
This tends to plus infinity on the central range and is $O_y(\sqrt n)$. None of these comparisons is needed uniformly in the terminal. Truncate the collection by (1) and then remove the truncations. This proves the table and the claim about the same starts.

## 4. An exact finite decision for never crossing

The unbounded predicate $\sigma=\infty$ in this note has a simple deterministic finite test. For $x<2^{n+1}$, $x>0$, it is equivalent to $\sigma>10(n+1)+2$. Indeed as long as states stay above 2, on $b_i\le0$ we have
$$
       1\le T^i x\le x(10/3)^{i/2}/2^i=x(5/6)^{i/2}.
$$
At $i=10(n+1)$ this is impossible since $2(5/6)^5<1$. After entry to 1 or 2 the maximum is attained within two more steps. This exact guard certifies only the never-crossing subset of successes. There are many successes with $\sigma<\infty$, including 3.

[oct]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/OCTAVES.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FLUX.md
