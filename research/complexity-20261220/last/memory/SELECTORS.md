# Three layers of programmable gates and the degree of a reusable code

**Proposed proof.** There is a P-complete prediction problem with one reversible instruction of depth three repeated a unary number of times. This note allows an arbitrary nonlinear encoding of the work data. It shows that an efficient reusable implementation by the ordinary shortcut $T(2x)=x$, $T(2x+1)=3x+2$ cannot have bounded degree in the static gate selectors, even on a family that only permutes wires. The key observation is that sparse selector settings have short periods. Interpolating their state codes constrains the periods of all settings.

This addresses a possible route to hardness of first descent. The reduction from the source problem to ordinary Collatz remains open.

## 1. The source problem

A layer consists of disjoint NOT, controlled NOT, doubly controlled NOT and SWAP gates. Each gate has one separate selector bit. A zero selector skips the gate. The selectors $u$ are stored unchanged, and three successive layers act on the data $x$ by a permutation $G_u$. Put $F(u,x)=(u,G_u x)$. The input specifies the layers, initial state, unary $n$ and an output coordinate. The question asks for that coordinate of $F^n$.

This is P-complete under deterministic logspace many-one reductions. Membership follows by iteration. Take circuit value as in [Pulse §1](PULSE.md#1-source-problem), converting to AND and NOT by the elementary Boolean identities. Write a sequence of $n$ reversible gates computing it with fresh zero wires. To write an AND use a doubly controlled flip into a fresh zero, or a controlled flip for repeated sources. For negation copy and flip. These wire and gate lists need only logarithmic-space counters.

Prepare $n$ slots each as wide as this reversible register. Put the data in slot 0. The first layer applies gate $i$ to slot $i$ in parallel for $0\le i<n$. Rotate the slots by one with two layers of pairwise swaps, using the involutions $i\mapsto-i$ and $i\mapsto1-i$ modulo $n$ in this order. Each slot swap uses disjoint bit swaps. Set every selector to one. After $n$ applications the data have returned to slot 0 with the circuit output. The construction is polynomial size and generated in logarithmic space.

## 2. A quantitative obstruction

For a fixed list with $s$ selectors assume the following. Write $y=(u,x)$. For some $K\ge1$, $0\le q\le K$, common offsets $r,t$ and code $h(y)\bmod 2^P$, there is a positive launch for every state with

$$
 X_y\equiv r+h(y)\pmod{2^P},\qquad T^K X_y\equiv t+h(Fy)\pmod{2^{P-K}},
 \qquad Q_K(X_y)=q .
$$

Require injectivity of $h$ in $x$ for each fixed $u$. There is **no** requirement that it distinguish different settings. For every fixed $x$ the function $h(u,x)$ is a multilinear polynomial in the selector bits of degree at most $d$ modulo $2^P$. Its coefficients may be arbitrary functions of $x$.

Suppose all settings of weight at most $d$ have $G_u^m=1$. Put
$$
 D_s=\sum_{j=0}^{\min(s,d)} 2^j\binom{s}{j},\qquad
                       2^P>(2D_s+1)3^{(m+1)K}.                   \tag{1}
$$

**Then every orbit length of every $G_u$ is at most $m(K+1)^{O(1)}$**, with absolute implied constants. For bounded $d$, one may take $m=(2^{3d})!$ since at most $3d$ work bits are touched. Thus the precision required for fixed $d$ is $O_d(K+\log(s+1))$.

## 3. Interpolate rational orbit points

Write $B=2^K$, $M=3^q$. Let $C_y$ be the actual numerator with $B T^K X_y=M X_y+C_y$, so $0\le C_y<3^K$. Then
$$
                   B h(Fy)-M h(y)-C_y
$$
is constant modulo $2^P$. For any state at a sparse setting, concatenate its successive $m$ departure words along the logical orbit, writing $C_y^{(m)}$ for the resulting numerator. Iterating the identity after subtracting two states makes the constants cancel. Since both states return after $m$ updates,
$$
 h(y)-h(y')\equiv Z_y-Z_{y'}\pmod{2^P},\qquad
       Z_y=\frac{C_y^{(m)}}{B^m-M^m}
$$
for any two sparse states. These fractions have common odd denominator up to sign. Fix a reference state $y_0$ with all selectors zero. In particular $F y_0=y_0$ and $(B-M) Z_{y_0}=C_{y_0}$ by summing the repeated word.

Extend $Z$ to all $u$ with support $U$ by the integer formula
$$
 Z_{u,x}=
 \sum_{\substack{J\subseteq U\\ |J|\le d}}
        \sum_{I\subseteq J} (-1)^{|J|-|I|} Z_{\mathbf1_I,x}.
$$
This agrees at the sparse states by inclusion-exclusion. The same formula holds for $h$ modulo $2^P$ by the degree condition and its coefficients sum to one. Thus $h(y)-h(y_0)\equiv Z_y-Z_{y_0}$ holds everywhere. With $\Delta=B^m-M^m$ we have $|\Delta Z_y|\le D_s 3^{mK}$.

Consequently $B Z_{Fy}-M Z_y-C_y$ is zero modulo $2^P$. After multiplication by $\Delta$ its absolute value is at most $(2D_s+1)3^{(m+1)K}$. By (1) it is zero over the rationals. The odd-denominator test in [Reuse §2](REUSE.md#2-periodic-rational-representatives) shows that $T^K Z_y=Z_{Fy}$ along the specified word. The $Z$ values on one orbit are distinct by injectivity.

Finally
$$
 B^m(Z_{F^m y}-Z_y)=C_y^{(m)}-\Delta Z_y
$$
is an integer even at dense settings. Since all denominators are odd, $Z_{F^m y}-Z_y$ itself is integral. The orbit therefore uses at most $m$ fractional parts. Apply [Pulse §4](PULSE.md#4-packing-even-if-the-logical-period-is-enormous) to this finite orbit. Its packing argument only needs the common count $q$ and distinct rational values at block boundaries. In the final grouping include also the fractional part at the preceding block boundary, at cost at most $m$. This proves the bound.

## 4. Two matching layers already force high degree

Use disjoint wire cycles of lengths $2,\ldots,r$, each implemented by the two swap matchings of §1. The third layer may be empty. There are $s=\sum_{i=2}^r(i-1)=r(r-1)/2$ selectors. With all of them on and a single one in each cycle, the orbit has length
$$
                          L_r=\operatorname{lcm}(1,\ldots,r).
$$
At weight at most $d$ there are at most $2d$ touched wires. Now $m=L_{2d}$ suffices, with $L_0=1$. Elementary estimates give $2^{r-1}/r\le L_r$ and $L_{2d}\le2^{8d}$. For the lower bound each binomial coefficient in row $r-1$ divides $L_r$ by the factorial valuation formula, since each power of a prime contributes at most one. Use the largest entry. For the upper bound $L_{2a}/L_a$ divides $\binom{2a}{a}$ by counting the prime powers in $(a,2a]$. Iterate at powers of two and round $2d$ up.

Thus whenever (1) holds for this choice of $m$,
$$
                 r-1-\log_2 r\le8d+O(\log(K+1)).
$$

For polynomial $K$ and any fixed degree this fails for large $r$. If the code works at arbitrarily high precision, the selector degree must be $\Omega(r)=\Omega(\sqrt{s})$. The growing-degree inference needs the corresponding growing precision in (1). In particular it does not apply automatically to a code promised for only a short finite computation.

This obstruction leaves several exits. The launch may compute a high-degree selector function even by simple preprocessing. The simulation could use different representations on successive rounds, or need no uniform behavior across selector settings at all. A direct many-one reduction to the single first-descent bit would also need a readout and proof of the score inequalities. The source hardness does not provide any of these steps.

[Replay](check_memory.py) tests the two matching layers, their sparse order bound, and selector interpolation at small parameters.
