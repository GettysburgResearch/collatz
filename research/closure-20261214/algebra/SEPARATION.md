# A strict gap between the time bands

**Proposed written theorem.** The distortion of a positive simple path above $2^{71}$ is strictly less than a factor $4/3$. This separates adjacent total durations in the graph of [ANCHORS](ANCHORS.md), even for arbitrarily long paths. On an escaping component the two clocks of [LAYERS](LAYERS.md) have minimizers in the usual integer order. The proof reuses the same trit cells at different odd counts.

Write $T(2x)=x$, $T(2x+1)=3x+2$ and $\phi(x)=\log(1+1/(3x))$ on odd departures, zero otherwise. The following numerical bounds use no computational information about ordinary Collatz dynamics.

* If $E\subset[2^{71},\infty)\cap\mathbf Z$ and $T^h$ is injective on E for every $h\ge1$, then
$$
                            \sum_{x\in E}1/x < 1.062.                  \tag{1}
$$
* On any finite path with distinct departures all at least $2^{71}$, or on an escaping ray above this cutoff, the sum of $\phi$ over the departures is less than $0.27<\log(4/3)$. This includes one lap of a cycle above this cutoff.

With [Bařina's external verification through the cutoff](https://doi.org/10.1007/s11227-025-07337-0), the aggregate in [LINEAR](../weights/LINEAR.md) satisfies
$$
                       \sum_C W_C+\sum_P\Delta_P < 0.266.             \tag{2}
$$
Here $W_C$ is the supremum of the forward toll on escaping component C and $\Delta_P$ is the toll around nontrivial cycle P. All positive paths feeding a failure have the required lower bound on their departures. The estimates leave the vanishing of (2) open.

## Overlapping the trit counts

For fixed h and $0\le j\le h$, let $E_j$ be the positive integers y for which some shortcut parity word of length h with j odd steps has intercept congruent to y modulo $3^j$. Intercepts are evaluated as in [ENVELOPE](../coordinator/ENVELOPE.md) and have dyadic denominator. Then
$$
                    E_0\supseteq E_1\supseteq\cdots\supseteq E_h .
$$
Indeed dropping everything through the first odd step leaves the intercept unchanged modulo $3^{j-1}$, and prepending even steps restores length h.

The number of classes in $E_j$ modulo $3^j$ is at most $F_j(h)$ from [LAYERS](LAYERS.md),
$$
 F_0(h)=1,\qquad F_j(h)=\min\left(2\cdot3^{j-1},\sum_{s=0}^{h-1}F_{j-1}(s)\right),
 \qquad N(h)=\sum_{j=0}^h F_j(h).
$$
The first bound holds since the final odd step leaves a unit modulo three. For the second, split immediately before the last odd step. A prefix of length s gives at most $F_{j-1}(s)$ classes modulo $3^{j-1}$, which determine the full intercept class after that odd step and the remaining even steps.

For integers $1\le a<b$ with $b\ge3$ put $H(a,b)=\sum_{a\le i<b}1/i$. On $[a2^h,b2^h)$ suppose that the starts x in a sample have distinct $T^h x$. Then
$$
 \begin{split}
 \sum_x \frac1x
  &\le \frac{2H(a,b)+H(\lfloor b/3\rfloor,b)}3\,\frac{N(h)}{2^h}\\
  &\quad+\left[3\left(\frac{H(a,b+1)}a+\frac1b\right)+\frac{H(a,b)}3\right](3/4)^h.
                                                                    \tag{3}
 \end{split}
$$

Indeed a start with j odd steps has
$$
 y=T^h x=\frac{3^j}{2^h}x+\beta,\qquad 0\le\beta\le(3/2)^j-1,\qquad y\in E_j .
$$
For the bound on $\beta$ delete all halving steps from the intercept calculation. The exact reciprocal decomposition is
$$
                     \frac1x=\frac{3^j}{2^h y}+\frac{\beta}{xy}.
$$
At fixed j all y are distinct in $[a3^j,(b+1)3^j)$. Thus the summed second term is at most $(3/2)^j H(a,b+1)/(a2^h)$, grouping y into consecutive blocks of length $3^j$. At most $(3/2)^j$ of these y are at least $b3^j$, and their first terms total at most $(3/2)^j/(b2^h)$. Sum over j using $\sum_{j=0}^h(3/2)^j\le3(3/2)^h$.

For every remaining y the first term has numerator bounded as follows.
$$
 3^j\le\frac{{\bf1}_{a\le y<b}}{3}+\sum_{\ell=0}^h 3^\ell\,{\bf1}_{y\in E_\ell}\,
 {\bf1}_{a3^\ell\le y<b3^\ell}
 \left(\frac23+\frac13{\bf1}_{y\ge(b/3)3^\ell}\right).                 \tag{4}
$$
In fact let m be the least nonnegative integer with $y<b3^m$. The levels from m to j all contribute by nesting. The m term gives at least $3^m$ including the separate correction when $m=0$. The remaining terms through j sum to at least $\sum_{\ell=m+1}^j (3^\ell-3^{\ell-1})$. This proves (4).

Now use that each y occurs only once, even across distinct j. Divide (4) by $2^h y$ and sum over all positive y on the right. In each block $[i3^\ell,(i+1)3^\ell)$ there are at most $F_\ell(h)$ members of $E_\ell$. Their summed contribution with the parenthesis omitted is at most $F_\ell(h)/(2^h i)$. This gives the first line of (3). The separate correction costs at most $H(a,b)/(3\cdot 2^h)$.

Take $a=4,b=1024,h=69+8k$ for all $k\ge0$. These blocks partition all integers from $2^{71}$ onward. [separation.py](separation.py) verifies the sum of (3) is below $1.061227$ with integer and rational arithmetic. It uses $N(h)/2^h\le2(99/100)^h$ from the binomial estimate of LAYERS for $h\ge1205$. This proves (1). For a finite simple path one may have to remove the last h departures in each test before applying injectivity. The total extra reciprocal weight is at most $\sum_{h=69+8k}h/(4\cdot2^h)<10^{-15}$.

## From shortcut reciprocals to odd toll

On a finite path from x to y put $U=\sum 1/z$ over the departures and O the odd part of this sum. Shifting one step gives
$$
               U-1/x+1/y=2(U-O)+\sum_{z\ {\rm odd}}\frac{2}{3z+1}
                          \le 2U-\frac43 O.
$$
Hence the toll is at most $O/3\le (U+1/x-1/y)/4$. This proves the second assertion since $0.27<2/7<\log(4/3)$. For (2) take a finite collection of escaping components and a ray from each, together with all the nontrivial cycles. All powers of T are injective on this union because different components are disjoint and the cycles are permuted. Extend the rays backwards with arbitrarily many even steps. They remain disjoint and simple, and their starting reciprocals tend to zero. The toll on the union is bounded by $1.062/4$ by (1). Taking suprema and then increasing the finite collection proves (2).

## Recovering the clock order

The following consequences about failures use the external cutoff verification.

**Two kinds of ordering.** Suppose a positive odd target y is reached along a path of n odd steps, total valuation t, with all shortcut departures distinct and at least $2^{71}$. Put $h=2n-t$. If x is the source then
$$
            \frac34 < \frac{x}{(4/3)^n 2^{-h}y}\le 1.                 \tag{5}
$$
This follows by telescoping the log toll. In [ANCHORS](ANCHORS.md) h counts edges when both endpoints are marked and the path is made of whole edges. Use odd coordinates $x=4w-1$ and $y=4w'-1$. For fixed y and h, increasing n by even one forces a larger x than **every** source of the smaller duration. In fact
$$
                   n=\left\lceil\log_{4/3}(2^h x/y)\right\rceil .
$$
For fixed n, increasing h forces a smaller x. The bound is for paths without repeated departures. Repeated laps of a cycle can accumulate a larger distortion.

**Integer minima in both directions.** Fix an escaping component and use the notation of [LAYERS](LAYERS.md), with reference u. Every x in the odd-date layer $L_i$ has a uniquely determined integer level $H(x)$ given by
$$
            V(x)=V(u)(3/4)^i2^{H(x)},\qquad
            H(Sx)=H(x)+2-a(x).
$$
This follows by comparing at a common later odd date. Only one x can minimize the ordinary integer in a nonempty set, although several can have equal V. At fixed i, the smaller H always gives a smaller x, because the ratio of the competing V's is at least two while $1\le V(x)/x<4/3$. Hence the integer minimum of $L_i$ is $q_i$ of LAYERS.

At fixed H, the later i always gives a smaller x, since the ratio of V's is at least $4/3$. Define $m_i=\min_{x\in L_i} H(x)$ and $r_i=\min_{j\ge i} m_j$. This is exactly the filling of LAYERS,
$$
       B_i=V(u)(3/4)^i 2^{m_i},\qquad C_i=V(u)(3/4)^i 2^{r_i},
          \qquad r_{i+1}-r_i=2-k_i\in\{0,1\}.
$$
The r sequence tends to $+\infty$ in the future since $C_i\ge1$. At each attained level $\ell$, put $i_\ell=\max\{i:r_i=\ell\}$. Then $m_{i_\ell}=\ell$ and $\ell$ occurs at no later odd date. Thus
$$
 \boxed{\quad q_{i_\ell}=\min\{x:H(x)=\ell\}=\min L_{i_\ell}.
               \quad}                                                   \tag{6}
$$
Every state at that last date and level is a true anchor. All its later levels are strictly larger. Conversely if $H(x)=\ell$ occurs anywhere then $r_i\le\ell$ there, so $\ell$ is attained by r.

In particular the starts in (6) are simultaneously permanent selected starts of [FRONT](FRONT.md), actual anchors, and ordinary integer minima in both orderings. For two successive levels, any inverse edge ending at $q_{i_{\ell+1}}$ has duration **at least** $i_{\ell+1}-i_\ell$, and the next true edge from $q_{i_\ell}$ has duration **at most** that difference. Equality would connect the two contact dates. There need not be an edge connecting their least representatives. Establishing rigidity at these dates remains open.
