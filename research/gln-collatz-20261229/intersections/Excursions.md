# Charging for excursions at the dates where they occur

**Proposed quantitative refinement.** Take $k$ distinct consecutive positive odd states $y_i\ge M$ as $M\to\infty$. Use binary logs and $2^{g_i}y_{i+1}=3y_i+1$. For either row, suppose that the upper limit of the fraction of dates with $y_i>FM$ is at most $\lambda$.

| $F$ | $\lambda$ | upper bound for $\limsup \log k/\log M$ |
|---:|---:|---:|
| $45/8=5.625$ | $69/10^6$ | $0.499999$ |
| $141/25=5.64$ | $67/10^7$ | $0.499999$ |

There is no upper bound assumption on the exceptional heights. The count uses the finite-place Subspace Theorem through [Cubes §§1–2][cubes] and [Boxes §1][boxes]. For primitive cycles with odd period tending to infinity, put $M$ equal to the odd minimum. **Conditional on** $\mu(\log_2 3)=2$ as discussed in [Cubes §5][cubes], the lower limit of each high-date fraction is **strictly greater** than the corresponding $\lambda$. Indeed the irrationality input implies $k\ge M^{1/2-o(1)}$. The inputs cited there for irrationality have not been independently verified here. The numbers above are asymptotic and give no computable threshold by this argument.

The issue with the ordinary pigeonhole method is that fixing every excursion over $LN$ departures costs a factor $L$ in the exponent normalized by $N$. Here $L$ must be very large before using the Subspace Theorem argument. Instead bound the **box costs of a union of translates** on each block separately. The extra cost enters the same average over dates as the main term. Long excursions use a rounded path with bounded integral digits, even if some actual heights grow exponentially in $LN$.

## 1. A family of rounded paths

Write $\gamma=\log 3$, $N=\lceil\log_3 M\rceil$, $H=LN$, $K=\lceil\sqrt N\rceil$. Fix a large integer $L$ and $\eta>0$. We need only consider subsequences where $k$ grows as a positive power of $M$ or faster. There are $\gg_\eta k/H$ starts for windows of $H$ departures and an endpoint such that the initial state is low ($y_0\le FM$ in window coordinates) and there are at most $(\lambda+\eta)H$ high departures. To see this, scan the original segment left to right. Skip single high dates and take whole windows starting at low dates, advancing by $H$. A tail of at most $H$ dates can be discarded. Except for this tail and the qualifying windows, the high density is at least $\lambda+\eta$. This proves the claim by the global density bound.

For each path write
$$
 \log(y_i/M)=h_i+\theta_i,\quad h_i\ge0\text{ integral},\quad 0\le\theta_i<1,
 \qquad \epsilon_i=\log(1+1/(3y_i)).
$$
Use the exact exponents and normalized coordinates
$$
 a_i=\lfloor\theta_i+\gamma+\epsilon_i\rfloor\in\{1,2\},\quad
 Y_i=2^{2-h_i}y_i\in[4M,8M),\quad
 2^{a_i}Y_{i+1}=3Y_i+2^{2-h_i}.
$$
Here $g_i=a_i+h_i-h_{i+1}$, $\theta_{i+1}=\{\theta_i+\gamma+\epsilon_i\}$. Hence $|A_{s:t}-\gamma(t-s)|\le 2$ on every subinterval for $A_{s:t}=\sum_{i=s}^{t-1}a_i$. As in [Calendar §1](Calendar.md), bin the initial phase into $H$ equal arcs and use the nominal rotation. The error on the circle is at most $1/H+O(H/M)$. Fix the actual $a_i$ and phase caps
$$
   C_i=\begin{cases}2&\theta_i\le v=\log(F/4),\\1&\theta_i>v.\end{cases}
$$
This costs $o(N)$ bits, since there are $o(N)$ ambiguous dates by uniform equidistribution and all other choices follow from the phase bin. We always retain a largest class when recording parameters. The statement $h_i>C_i$ is equivalent to $y_i>FM$.

**Rounding.** At every date take $X_i=\lfloor Y_i\rfloor$. Thus $2^{a_i} X_{i+1}-3X_i$ is an integer of bounded size (at most 8 in absolute value). At date zero $Y_0=X_0$ is integral. The starts give distinct $X_0$ by taking odd parts. The exact recurrence implies
$$
             X_t=3^t 2^{-A_{0:t}} X_0 + O(H+1)
$$
uniformly, since the digits are bounded and the discrepancy applies on all intervals. The leading factor is at least $1/4$. Keep a subset with the $X_0$ spaced more than a sufficiently large constant times $H+1$. A greedy selection costs $O(\log N)$ bits and gives distinct $X_t$ at **every** date. These integer states satisfy all path hypotheses in [Cubes (4)][cubes].

Starting at zero, if the current boundary $s$ is low, choose the farthest low date in $(s,\min(s+K,H)]$ as next cut if possible. Call this a good block. If impossible, take the gap to the next low date or to $H$ if none, and subdivide into blocks of length $K$ and a possible shorter last block. Call these bad blocks. Then:

* Both boundaries of each good block are low.
* The total length of bad blocks, written $\beta H$, counts only high departures apart from at most one low departure per gap.
* There are $O(H/K+1)$ blocks. Each nonterminal gap has length above $K$. Consecutive good blocks have combined length above $K$ by maximality.

Record the partition, good/bad marks, and the number $m_B$ of high departures in each good block. These require $o(N)$ bits. Consequently
$$
      \sum_{B\text{ good}}m_B\le (\lambda+\eta-\beta)H+o(N).             \tag{1}
$$

## 2. Translates on a good block

Clip $h_i$ to $\bar h_i=\min(h_i,C_i)$ and put $r_i=h_i-\bar h_i$. Then $\bar h_{i+1}\le\bar h_i+a_i-1$, since both $h$ and $C$ satisfy this inequality. In fact
$$
     D_i=a_i-1+C_i-C_{i+1}\in\{0,1\},
     \qquad r_{i+1}\le r_i+D_i .
$$
If $a_i=1$, then $\theta_i<2-\gamma<v$ and $C_i=2$. If $a_i=2$, the phase decreases and $C_{i+1}\ge C_i$. This proves the assertion about $D_i$ and the residual inequality follows by taking positive parts. In any interval of length $l$ there are $(\gamma-1)l+O(1)$ dates with $D_i=1$.

Write $R_B$ for the number of possible residual words on $B=[s,t)$, with $r_s=r_t=0$. Each positive run starts at 1, immediately after some $D_i=1$. A run of length $j\ge1$ has at most $4^{j-1}$ internal words. Indeed the $j-1$ nonnegative integers $1+r_i-r_{i+1}$ within the run sum to at most $j-1$ and determine it. Thus for every $0<z<1/4$,
$$
   R_B\le z^{-m_B}
          \left(1+\frac z{1-4z}\right)^{(\gamma-1)|B|+O(1)} .            \tag{2}
$$
This counts a possible run independently at each permitted start, allowing even overlaps in the upper bound. The actual run list determines the word.

For fixed residual word, the true block offset of $X$ equals
$$
  2^{A_{s:t}}X_t-3^{t-s}X_s
      =\sum_{i=s}^{t-1}3^{t-1-i} 2^{A_{s:i}}2^{2-\bar h_i} + b_B(r)
$$
since the boundaries need no rounding. Here $b_B(r)$ is fixed by the residual alone, because every changed digit has $\bar h_i=C_i$. The translation is integral for every realized residual as the other terms are integers.

Group the clipped dates by the four types of [Calendar §1](Calendar.md). At block ends and on types meeting ambiguous cuts freeze the **clipped** digits at $o(N)$ total cost. The surviving types over all good blocks have counts bounded above by the full nominal counts $f_T H+o(N)$ from Calendar, because bad blocks are simply omitted. For clarity one can group the whole nominal path first, then freeze any types cut at block boundaries. On a good block let $U_B$ be the alphabet of unshifted clipped offsets with those frozen digits, allowing all internal height words on surviving types. The actual offset set $A_B$ lies in a union of at most $R_B$ translates of $U_B$.

Let $B_{j,s'}$ count boxes with $j$ directions and $s'$ origins as in [Boxes][boxes]. Write $B_{0,1}(U)=|U|$. Then
$$
 B_{j,s'}(A_B)
   \le R_B^{2^j s'} B_{j,s'}(U_B)
   \le R_B^{2^j s'} \prod_{T\subset B} B_{j,s'}(U_T),                 \tag{3}
$$
where $U_T$ is the cyclic alphabet of Calendar (4) and the product runs over surviving types. For the first inequality choose a translate for each vertex. Reduce to a sufficiently large cyclic group so that all integer box equations and those for $U_B$ are equivalent to their reductions. The box inequality of [Boxes §3][boxes] bounds each translated count by the common untranslated count. For the second inequality use the moving cuts of [Calendar §2](Calendar.md), now directly for the integral normalized digits. The gap between successive powers of two for types $[p,q)$ and $[q,w)$ is $A_{p:q}+c_q-c_p$. An intervening frozen date adds at least one bit, enough even if the nominal next cap had $c_q=1$. Thus later terms disappear in the prescribed reductions. No shift by a raw boundary height is needed.

## 3. Averaging

Use $d$ insertions in [Boxes (1)][boxes], $d-1$ with two origins and the last with three. Write $s_0=1,s_1=3,s_j=2$ for $j\ge2$, and $c_j$ for the coefficients in [Pressure (1)](Pressure.md). The cost and translation factor are
$$
 P(A)=\sum_{j=0}^d c_j\log B_{j,s_j}(A),\qquad
 \Omega=\sum_{j=0}^d 2^j s_j c_j,\qquad
 p_F=\frac1\gamma\sum_T f_T P(U_T).
$$
The sum in $p_F$ runs over the four types with frequencies per odd date. Since $\sum_j(j+s_j)c_j=1$ by the recursion, on a bad block $P(A_B)\le\log|A_B|\le\gamma|B|+O(\log N)$. The second bound follows by bounding the absolute integer offset by $O(|B|3^{|B|})$ using discrepancy and the bounded rounded digits.

All selection losses total $o(N)$ bits. Apply [Cubes (5)][cubes] with the box recursion to these paths, use (1)–(3) on good blocks and the full cost on bad blocks. For any prescribed tolerance the argument holds at all sufficiently large fixed $L$. Taking the upper limit and letting the tolerances and $\eta$ tend to zero gives, whenever $1+(\Omega/\gamma)\log z\le0$,
$$
 \boxed{\displaystyle
 \limsup\frac{\log k}{\log M}
  \le p_F + \frac{\Omega}{\gamma}
       \left[(\gamma-1)\log\left(1+\frac z{1-4z}\right)
                             -\lambda\log z\right].}                \tag{4}
$$
Indeed before discarding it the coefficient on $\beta$ is $1+(\Omega/\gamma)\log z$. The main term $p_F$ already uses the entire calendar, an upper bound.

Run `PYTHONDONTWRITEBYTECODE=1 python3 verify_excursions.py` here, with [calendar.txt](calendar.txt) regenerated as in [Calendar §4](Calendar.md) if desired. The first row uses $d=6,\Omega=35/12,z=1/8192$. The second uses $d=8,\Omega=43/12,z=1/90000$. Both give strict margins below $0.499999$ using outward rational bounds. This verifies the scalar arithmetic.

The method also works directly with shorter lists of allowed residuals in (3) when available. The full-cost blocks in §1 are essential in this argument if a path spends arbitrarily long consecutive intervals high. This bound leaves escape and the existence of primitive cycles with more frequent excursions unresolved.

[cubes]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Cubes.md
[boxes]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Boxes.md
