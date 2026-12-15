# A scalar test at one fixed ternary address

**Proposed theorem with research inputs.** Fix a positive ordinary integer y prime to three. Write $\rho_j(y)$ for the density on the first j trits of y in the stationary Syracuse law, H for its pointwise limit. This is the **fair** law throughout. The rate of convergence at y detects how long first arrival at y can take among its own ancestors. For example at just $y=1$,
$$
 \boxed{\quad\sum_{j\ge1}|\rho_j(1)-H(1)|<\infty
  \quad\Longleftrightarrow\quad
       \sup_t\{\mu t-\mathsf H_1^Z(Y_t)\}<\infty.\quad}           \tag{1}
$$
Moreover convergence faster than all inverse powers is equivalent to subpower time to reach one **on the basin of one**. This last qualification is essential. We also obtain a uniform test over all positive addresses in §4.

We use [WINDOWS](WINDOWS.md), especially the last-minimum decomposition. For the scalar comparison only, the research input is [PR 231, TERNARY_TRACE (4)–(8)][r] with its dependencies. Compare [PR 237, CRITICAL][c] for a positive series over all odd targets at a different bias and the obstruction from trajectories that never arrive at the chosen address.

[r]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[c]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/CRITICAL.md

## 1. Every power, with the sign determined

Use $P_y^Z$ from TRIT_FIBRES. Write W for its initial inverse word through the last weak minimum of $D_i=22i-35Q_i$, $L=|W|$, $K=Q_L$. The weight of W is $A_W\Lambda(y_W)/H(y)$. Thus $22L/35\le K\le L$. For every real $r>0$ the following are equivalent.
$$
 \begin{split}
 &\sum_{j\ge1} j^{r-1}|\rho_j(y)-H(y)|<\infty,\\
 &\sup_N\sum_{j=1}^N j^{r-1}\{H(y)-\rho_j(y)\}<\infty,\\
 &\mathbb E_y L^r<\infty .
 \end{split}                                                     \tag{2}
$$
If the moment is infinite the signed partial sums in (2) tend to **positive** infinity. For $r=1$ the stronger formula is
$$
       \sum_{0\le j<N}(H(y)-\rho_j(y))
          =H(y)\mathbb E_y\min(K,N)+O(1+H(y)).                    \tag{3}
$$
This and WINDOWS (2) imply (1). The bounded variation of successive $\rho_j$ from TERNARY_TRACE alone does not imply summability to the limit.

Indeed let $G_i(y)$ be the total $A_w$ over all legal weak minima at grade i, including those whose inverse site is divisible by three. Write $B_i(y)=H(y)\Pr_y(K=i)$. Then by (4) and (8) of TERNARY_TRACE for every B,
$$
 H(y)-\rho_j(y)=\sum_{i>j} B_i(y)+e_j,\qquad
 |e_j|\ll_B\sum_{i=0}^j G_i(y)(1+j-i)^{-B}.                       \tag{4}
$$
One has $\sum G_i\ll1+H(y)$, proving (3). For the weighted assertion, remove from any nonempty weak minimum the block after the preceding weak minimum. This block ends with a one, all proper nonempty prefixes being strict. The remaining earlier word ends at a unit, since the next block has a one. Uniformly over that unit, the total weight of the possible removed blocks with a given grade k is $O(e^{-ck})$. Indeed on removing their last bit the earlier strict word has score in $[0,13]$. Apply the strict small-score bound in the proof of [TERNARY_TRACE (6)][r], summing lengths at least $k-1$. Hence
$$
             G_i(y)\ll\sum_{h=0}^i e^{-c(i-h)} B_h(y)
$$
by the lower bound for $\Lambda$ on units. Consequently
$$
 \sum_{1\le j\le N} j^{r-1}|e_j|
         \ll_r\sum_{i\le N}(1+i)^{\max(0,r-1)}B_i(y).             \tag{5}
$$
The main term of the signed partial sum is comparable to $\sum_i\min(N,(i-1)_+)^rB_i$. If this diverges, (5) is little-oh of it by separating bounded i. Otherwise the absolute series converges. This proves (2).

## 2. How large can first arrival times be?

Write $\tau_y(x)$ for the first index with $T^{\tau_y(x)}x=y$. Quantify only over x with finite $\tau_y(x)$. Then
$$
 \boxed{\quad
   |\rho_j(y)-H(y)|=O_{y,A}((1+j)^{-A})\ \text{for all A}
       \quad\Longleftrightarrow\quad
   \tau_y(x)\ll_{y,\epsilon} x^\epsilon\ \text{for all }\epsilon>0.
 \quad}                                                         \tag{6}
$$
The analogous exponential moment test is that $\mathbb E_y e^{cL}<\infty$ for **some** $c>0$ exactly when $\tau_y(x)\ll_y\log(2x)$. We claim no exponential rate for the strict approximation in (4).

To see necessity on the right of (6), consider a first-arrival path of length t from x. It is simple through first arrival. The uniform reciprocal packing argument in [LINEAR §1](../weights/LINEAR.md) gives an absolute lower bound $c_*>0$ on the multiplicative correction
$$
        U_i=\frac{x3^{Q_i(x)}}{2^i T^i x}
                 =\prod_{j<i:\ T^j x\ {\rm odd}}
                            \frac{3T^j x}{3T^j x+1}.
$$
In particular
$$
        D_i(x)\le -(35/\gamma-22)i+(35/\gamma)\log_2(x/c_*).
$$
If x is divisible by three first pass to the unit after its first odd step, losing $O(\log(2x))$ steps with starting height at most $2x$ (or reaching y already). Now cut at the first maximum of D through t. The cut is at $h\ll\log(2x)$, and $u=T^h x\ll x$ by $D_h\ge0$ and the correction bound. The remaining path read backward is a weak minimum at y of length $l=t-h$ with weight
$$
            A_w\Lambda(u)/H(y)\gg_y 1/x
$$
by the same correction lower bound and unit status. Thus a finite r-th moment forces $\tau_y(x)\ll_{y,r}x^{1/r}+\log(2x)$. An exponential moment similarly suffices for the logarithmic claim.

Conversely, the possible starts u of W in the octave $[2^l,2^{l+1})$ number $O_y(2^{l H_2(22/35)})$ as in WINDOWS (6). Each contributes at most $O_y(2^{-l})$ before repeated laps, and repeated laps at y cost a geometric factor with ratio strictly less than one. The length is precisely $\tau_y(u)$ plus those laps. Subpower arrival therefore bounds every moment. Logarithmic arrival bounds an exponential moment for sufficiently small c. Finally (2) for all powers is equivalent to the rapid pointwise estimates, by taking individual terms and conversely summing.

## 3. Consequences for the entropy deficit

Even when $\mathbb E_y L$ is infinite, WINDOWS gives
$$
 \frac{\mu t-\mathsf H_y^Z(Y_t)}{\mu}
          =\sum_{0\le i<t}\Pr_y(L>i)+O_y(1).
$$
For instance a path taking time t much larger than $\log x$ forces a deficit at least $c_y t/x-O_y(1)$ at that horizon. Conversely a proof of bounded deficit at every fixed address would give a linear first-arrival bound for each fixed basin separately. Such a bound requires control of the delay itself, beyond the fair asymptotic laws of fixed-block marks.


## 4. A finite test uniform over all addresses

Compare [PR 237, INCREMENTS](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/INCREMENTS.md) for the earlier equivalence between mere vanishing at odd sites and absence of escape. Here the rate sees finite delays as well.

Define
$$
        D_j=\max_{1\le y\le3^{j+1}}
                  \frac{|\rho_{j+1}(y)-\rho_j(y)|}{y}.
$$
Only in this section $D_j$ denotes the displayed maximum. As a function of y the numerator is periodic with period $3^{j+1}$. The same maximum therefore works over the entire positive axis. The finite densities are rational and obtainable recursively by summing a geometric series over each gap class, as in [delay_check.py](delay_check.py).

The following are **equivalent**.

1. $D_j\ll_A(1+j)^{-A}$ for every A.
2. $\sup_{y\in U}y^{-1}H(y)\mathbb E_y (1+L)^r<\infty$ for every $r>0$, with U the positive ordinary units.
3. There are finitely many positive cycles and every x enters one within $O_\epsilon(x^\epsilon)$ shortcut steps, for each $\epsilon>0$.

This test leaves open the exclusion of finitely many extra cycles. Its input would have to concern the cylinder table itself, with a weight at the **least positive representative**. Ordinary averaged trit regularity does not supply that estimate.

To prove equivalence of the first two conditions, telescope in j and apply (4)–(5) after division by y. In detail, the first implies rapid normalized errors to H, and $H(y)/y$ is uniformly bounded by including the initial differences. For a fixed r the contribution of $i>M$ in (5) is at most half the corresponding main term on the left for a sufficiently large M independent of y and N. Absorb it and let N tend to infinity. Conversely (4) and the moments bound the normalized errors to all powers and hence also successive differences.

Assume condition 2. On any simple segment of length t from x cut at the first maximum as in §2, passing to the first unit if necessary. If t exceeds a large absolute multiple of $\log(2x)$ there is a weak minimum of length at least $t/2$ at the endpoint y with $A_w\Lambda(u)/y\gg1/x$. Thus the length of every simple segment is $O_r(x^{1/r})$. There is no escape. If cycles had arbitrarily large minima m, take the path of $k\ell$ steps from m back to m, where $\ell$ is its period and $k=\lceil m/\ell\rceil$. The simple segment bound gives $\ell\le m$ for large m, so this path has length between m and $2m$. Every correction through its end is bounded below by $e^{-2/3}$, since every visit is at least m. Therefore the same first-maximum proof applies, giving $m\ll_r m^{1/r}$, a contradiction. This proves condition 3 without an irrationality estimate.

Conversely group the terms of $H(y)\mathbb E_y (1+L)^r/y$ by length t and launch u. Each contributes at most $C(1+t)^r/u$ and at a fixed t each u occurs once. For uniformity in y split into octaves $2^l\le u<2^{l+1}$. At $t< l/2$ the number is at most $2^t$ by inverse branching, giving a summable bound even after summing these t. At $t\ge l/2$ the first $\lfloor l/2\rfloor$ parities must have at least a fraction $22/35$ ones. Therefore only $O(2^{(1-\delta)l})$ possible u remain over all such t, for some absolute $\delta>0$. For each u the first visit to y takes $O_\epsilon(2^{\epsilon l})$ steps by condition 3, allowing an extra lap of bounded length. Further visits cost a geometric factor from one of finitely many cycles. Summing for each u gives at most $O_{r,\epsilon}(2^{(r\epsilon-1)l})$. Take $r\epsilon<\delta$ and sum.

Thus an estimate on a single uniform sequence of finite **differences**, even with no regularity assumed at the limiting row, would bound the number of exceptional cycles as well as the time to the entire periodic set. We have not obtained that estimate.

