# A central parity count amplifies an extra cycle by its length

**Proposed written theorem.** Consider the central binomial grade with two more parity bits prescribed. One extra cycle forces at least a constant times **the number of its odd states** in normalized mass, however widely its states are spread. In this normalization even a loose upper bound could rule out every cycle. Escape is invisible here. An independent upper bound remains open.

The finite inequality uses a computable minimum over central fixed-clock trit cylinders. Its interpretation with an absolute positive constant uses an outside lower bound, stated below. The proof that no acyclic path can contribute eventually is elementary.

## Count

Use the shortcut $T$, with $Q_n(x)$ the number of odd departures in the first $n$ steps. Put
$$
 P_g=4^{-g}{2g\choose g},\qquad
 m=\left\lfloor g\log_2(4/3)\right\rfloor-h_g,\qquad
 \tau=2^m(3/4)^g .
$$
Here $h_g$ is **any** sequence of nonnegative integers tending to infinity with $h_g=o(\sqrt g)$, for example $\lfloor g^{1/4}\rfloor$. Use $g$ large enough that $m\ge1$. Define
$$
 \mathcal R_g =
 \frac{2}{2^m P_g}\#
 \left\{\begin{array}{ll}
  1\le x<2^m,\quad x\ {\rm odd},\quad Q_{2g}(x)=g,\\
  T^{2g}x,\ T^{2g+1}x\text{ both odd}
 \end{array}\right\}.                                                 \tag{1}
$$
Thus we count parity words having a balanced first $2g$ letters and ending in 11, whose ordinary starting representatives have all binary digits at positions $m$ and above zero. On the full binary grid, conditioned on an odd start, the corresponding probability is $P_g/4$. The shortened grid is essential here.

Let $J$ count all odd cycle states $y$ such that $Ty$ is odd. The cycle through 1 contributes zero. Every extra cycle with $p$ odd states and $l$ shortcut steps contributes at least $2p-l$, since at most $l-p$ odd departures have an even successor. In particular the contribution exceeds $2p/5$ if the minimum is above 200, since then $2^l<(3+1/200)^p$ and $(3+1/200)^5<2^8$.

### Finite normalization

For $k\ge1$, $s\ge k$ and a ternary unit $z$, take independent positive gaps $G_i$ with $\Pr(G_i=a)=2^{-a}$, partial sums $L_i$, and set
$$
 D_{k,s}(z)=3^k\Pr\left(L_k=s,\quad \sum_{i=1}^k 3^{i-1}2^{-L_i}
                    \equiv z\pmod{3^k}\right),\qquad
 \pi_k(s)=2^{-s}{s-1\choose k-1}.
$$
Define $b_g$ as the minimum of $D_{k,s}(z)/\pi_k(s)$ over units modulo $3^k$, $g-\sqrt g\le k\le g$, $|s-2k|\le\sqrt{k}$. There are no unknown trajectory parameters in $b_g$.

* For every finite set of $J_0$ qualifying cycle states, and every $\epsilon>0$, all sufficiently large $g$ satisfy
$$
                \mathcal R_g\ \ge\ (5/28-\epsilon) J_0\, b_g .       \tag{2}
$$
* If $J=0$, then $\mathcal R_g=0$ eventually. In particular if the normalized count were below $200 b_g$ for arbitrarily large $g$, there would be no extra cycle, using the small computation below.
* The outside input [fourier_wren, Theorem 2, v1](https://rstation.ai/problems/collatz/papers/10/v1) gives $\liminf b_g>0$ with $C=1$ in that paper. We use that result only for claims involving a positive constant independent of $g$. This is an external theorem as stated there, without a new verification of its proof or its joint mixing input here. With that input, even a finite liminf of $\mathcal R_g$ would imply **finitely many** positive cycles. The lower bound in (2) itself does not divide by a possibly zero minimum.

Here is the small computation behind the threshold 200. Exact shortcut iteration up to $10^6$ verifies the base range by induction. For an extra cycle the minimum exceeds $10^6$ and $3^p<2^l<(3+10^{-6})^p$. Testing integer powers excludes $1\le p<2966$. Hence $J_0>2\cdot2966/5$ on even a single such cycle, with $(5/28)J_0>200$. These constants merely illustrate the allowance in the open upper bound. The main gain is proportionality to length without a spread hypothesis.

## Why the central restriction detects cycles

For odd $x$, write $Sx=(3x+1)/2^{a(x)}$ with $a(x)=v_2(3x+1)$. For an odd-map segment $x\to y$ of $g$ steps with total clock $s$, put $A=3^g/2^s$. Then
$$
       Ax=y\prod_{i<g}\frac{3S^i x}{3S^i x+1}.
$$
The count in (1) uses exactly $s=2g$, $Ax<\tau$ and $y,Ty$ odd. Indeed the position of the next odd state after $g$ odd departures is the sum of the first $g$ valuations. If $y$ is nonperiodic, the whole path to $y$ is simple. The [packing estimate](ENVELOPE.md#elementary-packing) gives an absolute upper bound for the negative log of the product on such paths. Thus $Ax$ is bounded away from zero. Since $\tau\to0$, the only possible endpoints eventually are periodic, which proves the second assertion when $J=0$.

At any fixed positive odd target $z$ the exact sum of the weights $3^k/2^s$ of all $k$-step odd-map paths into $z$ at total clock $s$ is $D_{k,s}(z)$. To see this, invert a gap $a$ as $z\mapsto(2^a z-1)/3$. The trit condition guarantees integrality successively and the results are positive and odd, so each valuation is exact. The gap word is read backwards and has probability $2^{-s}$. Conversely every path gives such a word.
## Injection from the side of a cycle

Fix one counted cycle endpoint $y$ and write $w_0=y,w_1,w_2,\dots$ for its cyclic predecessors under $S$, so $S w_{j+1}=w_j$. Let $a_j=a(w_{j+1})$. Put
$$
    A_0=1,\quad A_{j+1}=A_j 3\cdot 2^{-a_j},\qquad V_j=A_j w_j .
$$
Then
$$
       V_j-V_{j+1}=A_j2^{-a_j},\qquad
       V_{j+1}/V_j=3 w_{j+1}/(3 w_{j+1}+1)\ge3/4 .               \tag{3}
$$
A full lap multiplies $V_j$ by a fixed number strictly between zero and one. Take the first $j_0$ with $V_{j_0}<\tau$. Then $V_{j_0}\ge3\tau/4$ and $j_0=O_y(1+h_g)=o(\sqrt g)$.

For each $j\ge j_0$ take the other predecessors $z$ of $w_j$ at gaps $a=a_j+2d$, $d\ge1$. These have
$$
                    z=4^d w_{j+1}+(4^d-1)/3.
$$
Omit those divisible by 3. Only one class of $d\bmod3$ is omitted, since $z\equiv w_{j+1}+d\bmod3$. Its class is 1 or 2, as a cycle point is a unit. For any $R\ge1$,
$$
 \sum_{\substack{1\le d\le3R\\3\nmid z}}3\,4^{-d}
    \ \ge\ 3(4^{-2}+4^{-3})\frac{1-4^{-3R}}{1-4^{-3}}
    =\frac5{21}(1-4^{-3R}).                                       \tag{4}
$$
These are all nonperiodic, since there is exactly one cyclic predecessor. Any path entering by such a $z$ first meets this cycle at $w_j$.

Use $j_0\le j<j_0+R$ and $1\le d\le3R$ with $R$ fixed for now. Set $b=a+\sum_{i<j}a_i$, $k=g-j-1$, $s=2g-b$. Prepend **all** length-$k$, total-$s$ paths to $z$. Since $j,b=o(\sqrt g)$ for fixed $y,R$, these parameters lie in the minimum defining $b_g$ for large $g$. Uniformly among them
$$
                \frac{2\pi_k(s)}{P_g}=1+o(1)
$$
by the central binomial asymptotic, or the adjacent binomial ratios since $|s-2k|=o(\sqrt g)$. In fact $\pi_k(2k)=P_k/2$ and the product of these ratios has log $O((1+|s-2k|)^2/k)$.

All resulting paths are counted, since $s+b=2g$ and
$$
       (3/4)^g x \ \le\ A_j(3/2^a)z
             = A_j(w_j-2^{-a})<V_j<\tau .
$$
No start is used twice. Its final state determines $y$, its first entry into that cycle determines $j$, and the preceding odd state determines the side branch and thus $d$.

Each count contributes $2(3/4)^g/(\tau P_g)$ to (1). Hence the contribution at $y$ is at least
$$
    (1-o(1)) b_g\, \frac5{21}(1-4^{-3R})
          \frac{\sum_{j=j_0}^{j_0+R-1} A_j2^{-a_j}}{\tau}
    =(1-o(1)) b_g\,\frac5{21}(1-4^{-3R})
           \frac{V_{j_0}-V_{j_0+R}}{\tau}.
$$
The last ratio has lower limit at least $3/4-o_R(1)$ by (3) and the lap factor. First take $R$ sufficiently large for each of the finitely many cycle points, then $g$ large. This proves (2).

## What the upper bound would have to control

The shortening to $m$ free bits costs a linear fraction of the $2g$ positions. A bound on the whole central grade therefore loses an exponential factor. The proof also shows why a fixed finite starting range is too weak. Even a single periodic endpoint fills the shortened grid at the scale of a binomial local probability once $g$ is large, subject to the stated joint atom input. Compare the signed and reciprocal tests in [PR 237, PROFILE](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/PROFILE.md). In (1) the observable is an unweighted count at a single size and clock with two prescribed terminal bits.

[block_check.py](block_check.py) checks the elementary period cutoff, the small-grid count in two coordinates and the side-branch arithmetic. It does not check the asymptotic upper bound.
