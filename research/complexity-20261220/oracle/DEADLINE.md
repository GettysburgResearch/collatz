# Replacing an arbitrary coefficient deadline by the input length

**PROPOSED.** Use the shortcut $T(2y)=y$, $T(2y+1)=3y+2$. Write $Q_j$ for the number of odd departures before time $j$, and
$$
 L_j(x)=3^{Q_j(x)}/2^j,\qquad
 G(X)=[\exists\,1\le i\le\ell(X):T^iX<X].
$$
Here $X$ is a positive integer of bit length $\ell(X)$. All descent queries below use this exact bit length. The coefficient time $\sigma(x)$ is the first positive $j$ with $L_j(x)<1$, or infinity if absent. The ordinary first strict drop $\tau(x)$ can be later.

There are two reductions for $[\sigma(x)\le t]$.

* For all sufficiently large $t$, take the low $t$ bits $u=x\bmod 2^t$ and ask just **three** questions. The answer is the AND
$$
 G(u+2^t)\ \wedge\ G(u+4\cdot 2^t)\ \wedge\ G(u+6\cdot 2^t).
$$
This uses projections and constants. An elementary variant works at every $t\ge1$ with $O(t)$ such queries. There is no randomness.
* A **single** deterministic query works, preserving the actual date up to a fixed shift. The generation algorithm uses uniform constant-depth polynomial-size threshold circuits for unary $t$, with polynomial output length. This version uses a classical theorem on linear forms in logarithms.

For every fixed polynomial bound on $t$ in the input length, $\sigma$ and $\tau$ agree through that deadline on **all sufficiently long inputs**. Thus both reductions also apply to actual descent with those horizons, up to finitely many small instances. [Finding all records](RECORDS.md) treats arbitrary inputs and deadlines by a separate elementary argument. Compare [PR 249, Equivalence](https://github.com/GettysburgResearch/collatz/blob/17b1d1406c5bc5d11a7b30b5a43cdf77fa536007/research/circuit-memory-20261220/EQUIVALENCE.md), which gets every state with nonuniform advice via suffix sampling. Our goals here are narrower. Our query locations are explicit and the sharper length statements concern stopping.

## 1. Three lifts

For a parity word $w$ of length $i$ with $q$ ones at zero-based positions $a_0<\cdots<a_{q-1}$, write
$$
 C(w)=\sum_{j=0}^{q-1}2^{a_j}3^{q-1-j}.
$$
Then $2^i T^i x=3^q x+C(w)$. The single divisibility condition suffices for this exact word. Inverting modulo $2^i$ gives one input residue, and the actual parity map is bijective by the odd coefficient on the next unread bit. In particular adding $J2^t$ to $x$ preserves all departures through the first $t$ steps and adds $J3^{Q_t}$ to the endpoint.

For $t\ge1$ put
$$
 g_t=\min_{1\le i\le t,\ 0\le q\le i,\ 3^q<2^i}(1-3^q/2^i).
$$
If the first coefficient loss is at $i\le t$, on any copy $X$ the additive term at that date is
$$
 \frac12\sum_{j<i}(T^j X\bmod2) L_i/L_{j+1}\le i/2.
$$
Consequently every copy with $Xg_t>t/2$ first descends at $i$. The elementary $g_t\ge 2^{-t}$ suffices with $X\ge(t+1)2^t$. Also $g_t\ge (t+2)^{-C}$ for some absolute $C$, by [Beukers, Corollary 5.2.4](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf) applied to the fixed bases 3 and 2. This proves the long-input assertion and suffices with $X\ge2^t$ for large $t$.

Conversely suppose no coefficient is below one through $t$. If $T^t u$ is even, the first lift has odd endpoint at $t$ and its only extra step goes up. If $T^t u$ is odd, the other two endpoints are odd and differ by $2\bmod 4$. One is 3 modulo 4, hence has two odd steps in succession. Even if its last step halves it, the three-step multiplier is at least $9/8$. One query therefore rejects. This direction is exact for every $t$.

To dispense with the logarithm theorem take $k=\max(2,\lceil\log_2(t+1)\rceil)$ and AND the queries with $2^k\le J<2^{k+1}$ for $X=u+J2^t$. One endpoint is $-1\bmod2^k$, giving $k$ odd steps before the last, and $(3/2)^k/2>1$.

## 2. A prefix with exact length and an independently specified suffix residue

The following lemma is also useful outside this reduction. Fix integers
$$
 s\ge13,\quad r\ge 20+(s-13),\quad 3^s>2^r,\quad
 t\ge1,\quad l\ge0,\quad n=r+t+l\ge40.
$$
For any positive $x$ and any $j_0$ there is an $n$-bit positive $X$ with a prefix of length $r$ and count $s$ such that
$$
 T^r X=x+2^t J,\qquad J\equiv j_0\pmod {2^l}.
$$
Each multiplier measured from the launch through date $j$, $1\le j\le r$, exceeds one. The lift $J$ may be signed. The state and all its forward images are positive.

**A finite circular cover.** Let $m=3^{13}$. Use the 8,045 words $v$ of length 20 with 13 odd departures whose nonempty prefix multipliers all exceed one. For every integer $e\ge0$ the residues $2^{-e}C(v)\bmod m$ on the circle of circumference $m$ have largest gap at most $(m-1)/2$.

[check_deadline.py](check_deadline.py) verifies this by a small exact enumeration. At depth $d$ take word length $r_d=\lfloor\log_2 3^d\rfloor$. An earlier good cover stays good at the next depth. Append one odd and then enough evens to reach $r_{d+1}$. This preserves the prefix condition, and the new constants are $3C+2^{r_d}$, a translated enlargement by three. The period of the multiplier divides $2\cdot3^{d-1}$ by Euler's theorem. Thus we need test only the three lifts of each previously uncovered exponent. Start with both possible residues at $d=1$ untested.

| $d$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Uncovered | 6 | 18 | 44 | 26 | 10 | 6 | 2 | 2 | 2 | 2 | 2 | 0 |

**Lifting.** Append $s-13$ ones then enough zeros to each $v$ to reach length $r$. Since the final multiplier exceeds one, the whole prefix is safe. Write $M=3^s$, $a=3^{s-13}$, so the constants are $C=aC(v)+D$ with $D=2^{20}(a-2^{s-13})$. Set $J=j_0+2^l k$ and $W=2^r(x+2^t j_0)$. We need
$$
 X=(W+2^n k-C)/M,\qquad k\equiv 2^{-n}(C-W)\pmod M.
$$
As $v$ varies, possible $k$ form a periodic set with maximum gap at most $(M-a)/2$. The condition on length is
$$
 M/2+(C-W)2^{-n}\le k<M+(C-W)2^{-n}.
$$
The common intersection of these intervals has length greater than $(M-a)/2$, since $0\le C(v)<3^{20}<2^{39}$ and $n\ge40$. Therefore a suitable pair exists. For each column try the smallest integer in its residue class at or above its own left endpoint. All calculations are parallel integer arithmetic, including $2^{-n}\bmod M$ by powering $(M+1)/2$.

## 3. One query preserving the whole first descent clock

Choose $s\ge13$, $r=\lfloor s\log_2 3\rfloor$, $r+t\ge40$, $r\ge s+7$ satisfying
$$
 1< A=3^s/2^r\le1+g_t/4,\qquad
         4(r+t)<g_t2^{r+t-1}.
$$
Such parameters have polynomial size in unary $t$. To see this, put $\alpha=\log_2 3$. By the pigeonhole principle find $1\le b\le N$ with $0<\|b\alpha\|\le1/N$ for $N$ a sufficiently large polynomial in $t+2$. The same logarithm bound gives $\|b\alpha\|\ge (N+2)^{-C'}$. If the fractional part is small use $s=b$. If $b\alpha$ is just below an integer by $\eta$, take $s=b\lfloor1/\eta\rfloor$. The positive fractional part is then at most $1/N$ and $s$ is polynomially bounded. Increasing $N$ makes $s$ at least a positive power of $t+2$ by the lower bound just used, which handles the second inequality as well as the fixed size restrictions. The algorithm simply tests all pairs within polynomial bounds using integer comparisons.

Apply §2 with $l=0$. At every copied date $i\le t$ the multiplier from launch is $A L_i(x)$. Until coefficient stopping there is no actual descent. At the first loss the product is at most $(1+g_t/4)(1-g_t)\le1-3g_t/4$. This is the first multiplier loss of the combined word, so the additive correction is at most $(r+t)/2$. The size condition forces actual descent. Thus $G(X)$ is the required bit and the first positive drop, if in the window, is at $r+\sigma(x)$.

The uniform arithmetic input is [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9), for iterated multiplication and division. Variable output lengths can use a polynomial-size field with the actual length indicated. The oracle always tests the length of the represented integer. For a length-dependent polynomial horizon the selected lengths depend only on input length. The estimates prove existence of polynomial bounds, without claiming practical circuit sizes.

## 4. Fixed positive sources

For each fixed positive $x$, as $t$ tends to infinity the three-query AND is eventually constant and equals $[\sigma(x)<\infty]$. By the [coefficient-stopping result](../../integrated/coefficient-stopping/README.md), failure of this test forever on one source would force divergence. This identifies a restricted infinite family on which to seek an eventual lower bound for $G$. Neither the finite reduction nor hardness for variable inputs proves eventual acceptance on each fixed source. Nontrivial cycles also require attention.

The replay checks every low word through $t=15$ for the three projections (65,534 words), the prefix cover at every depth, and the actual single-query clocks on 3,840 words at $8\le t\le11$. These are finite checks, separate from the two cited theorems.
