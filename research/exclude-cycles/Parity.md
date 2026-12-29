# A prescribed parity sequence for the odd-clock gaps

**Explore · PROPOSED, source-qualified.** Let
$2^{g_i}x_{i+1}=3x_i+1$ on the ordinary odd clock with
positive odd states and $g_i\ge1$. Write $\gamma=\log_2 3$,
$N=\lceil\log_3 M\rceil$, and use binary logs below.
The arithmetic count uses the finite-place Subspace Theorem
as in [Adjacent §2](Adjacent.md). The cycle consequence uses
the additional external input in [Cubes §5](../escape-dec29/Cubes.md).

## 1. Result

There is a fixed positive integer $L$ such that for
$H=LN$, prescribing **only** the parity of every
$g_i$ for $0\le i<H$ leaves at most
$$
                        M^{.4995}                              \tag{1}
$$
distinct odd starts with all $H+1$ states in
$[M,M^{1+o(1)}]$. This holds eventually as $M\to\infty$,
uniformly in the prescribed word. Any $o(H)$ errors in
the parity word are allowed. Equivalently one may prescribe
$x_{i+1}\bmod3$ since $2^{g_i}x_{i+1}\equiv1\bmod3$.

Consequently, along any sequence of primitive cycles with
odd periods $k\to\infty$, minima $M$ and maxima $M^{1+o(1)}$,
**the odd states modulo three have entropy rate at least
$.0004\gamma/L$ in every stationary limit** obtained from
a uniform cyclic starting date. In particular, neither
residue class of units can have vanishing frequency in
such cycles. These conclusions allow irregular sequences
of residues, and leave arbitrary larger excursions open.

## 2. Converting to the shortcut clock

Use the arithmetic estimate (5) of Adjacent with the same
block lengths, common totals and costs (3) there. The
arithmetic part of that proof applies verbatim. The trivial
per-block estimate $|A|\le 2^{O(l)}$ needed there, with
$l$ the regular block length and $A$ the set of offsets,
now comes from the binary address below. A final shorter
block costs $O(l)$ bits also, by the discrepancy bound.
Any exceptional parity positions can be frozen at cost
$o(N)$ by the binomial bound.

On a regular block write $G$ for its common total exponent,
so $G/l=\gamma+o(1)$. Its offset is
$$
 D=\sum_{0\le j<l}3^{l-1-j}2^{g_0+\cdots+g_{j-1}},
             \qquad 2^Gx_l=3^l x_0+D
$$
in local indices. The map $D\mapsto-3^{-l}D\bmod2^G$
sends offsets to initial state residues. Each residue
determines the first $G$ bits of the **shortcut parity word**,
the successive departure parities for
$T(x)=(3^{x\bmod2}x+(x\bmod2))/2$. This follows either from
$T^j(x)\bmod2$ depending only on $x\bmod2^{j+1}$, or by
successive substitution. On an allowed word those bits give
all $l$ odd positions and hence $D$. Thus the map is injective
and sends integer additive boxes to boxes modulo $2^G$.

Let $p_j\in\{1,2\}$ be the prescribed gap parities,
with 2 for even. Write $g_j=p_j+2d_j$. The word is tiled by

* one letter equal to $1$ if $p_j=1$, or the pair $10$
  if $p_j=2$,
* then $d_j$ copies of $00$.

In particular $d_j\ge0$ and
$\sum_jd_j\le(G-l)/2$. For the singleton term use
$u=2263/10000$ to obtain
$$
  \frac{\log|A|}{G}
   \le\frac{-\log(1-u)-\tfrac12(\gamma-1)\log u}{\gamma}+o(1)
   <.62914+o(1).                                                \tag{2}
$$
Indeed the sum of $u^{\sum d_j}$ over unrestricted nonnegative
$d_j$ is $(1-u)^{-l}$.

## 3. Weighted boxes on twelve consecutive shortcut steps

For $r$ directions and $s$ origins define $V=s2^r$.
Use the following parameters and bounds, with $c$ denoting
the upper cost per shortcut step.

| $r$ | $s$ | $a$ | $b$ | $c$ |
|---:|---:|---:|---:|---:|
|1|3|26|36|2.04296|
|2|2|26|33|1.78012|
|3|2|27|34|1.91221|
|4|2|28|35|2.02983|
|5|2|30|36|2.14396|
|6|2|30|36|2.25584|

A chunk has length $n=12$. The initial flag $f=1$
requires a forced zero finishing a tile from the previous
chunk. Otherwise $f=0$. With the initial forced bit
processed, parse the remaining parity word greedily.
At a new zero require tile $00$, and at a new one
consume the next label $p_j$ and require the tile of
length $p_j$ above. A tile extending beyond the chunk
sets the terminal flag $f'=1$, otherwise $f'=0$.
Give invalid words weight zero. Greedy parsing may accept
some words with extra leading zeros, which is harmless.

On $x\bmod 2^n$ let $w(x)$ be the weight for its $n$
shortcut parity bits under this parser, for a specified
initial flag and specified remaining list of labels. For
an accepted word with $J$ ones set
$$
             w(x)=2^{(aJ-b(f'-f))/(10V)} .
$$
Extend any exhausted list arbitrarily, since no allowed
word needs this extension. Define
$$
       B_{r,s}(w)=\sum_{h_1,\dots,h_r\bmod 2^n}
         \left(\sum_{x\bmod2^n}\prod_{\omega\in\{0,1\}^r}
                       w(x+\omega\cdot h)\right)^s .
$$
The finite check in §4 gives, for every choice of flag
and remaining labels, the estimate
$$
              n^{-1}\log B_{r,s}(w)-a/(10\gamma)<c .             \tag{3}
$$

We claim $\log B_{r,s}(A)/G\le c+o(1)$.
On each vertex of an allowed box of $G$-bit residues,
multiply the weights of consecutive full chunks.
Up to a factor bounded above and below by positive
constants the result is $2^{al/(10V)}$, since flags
telescope, and only the last partial chunk is omitted.
Thus one may count all residue boxes weighted this way
and multiply by $O(2^{-al/10})$.

Reveal chunks from the low bits upward in the origins and
directions. After revealing $j$ bits, each vertex's next
state modulo $2^n$ has the form
$$
             3^q(y_i+\omega\cdot h^*)+\beta\bmod 2^n,
$$
where $y_i,h^*$ are the new digits of the origin and
directions, $q$ is the vertex's previous odd count, and
$\beta$ includes carries. Both $q,\beta$ are fixed by the
earlier bits. This follows from the shortcut substitution
formula, since incrementing a start by $2^j t$ increments
its state at time $j$ by $3^q t$. Each vertex has its own
known flag and index in the label list. Thus each test is
an affine unit copy of some $w$ in (3). The box Hölder
inequality of [Boxes §3](../escape-dec29/Boxes.md) bounds
the sum of products for the new digits by the geometric
mean of the individual homogeneous counts. Unit affine
transformations preserve those counts. This works for
different functions and flags at every vertex. Iteration
over the chunks gives the claim by (3) since $l/G=1/\gamma+o(1)$.
The last incomplete chunk costs only $O(1)$ bits.

Combining (2) and the table with the coefficients of
Adjacent (3) gives $P(A)/G\le30684761/61440000+o(1)$,
strictly below $.49944$ in the limit. Thus
$P(A)/l\le.49944\gamma+o(1)$. Apply Adjacent (5) with
sufficiently small fixed error and sufficiently large fixed
$L$ to obtain (1). The cycle entropy assertion now follows
as in Adjacent §4. Namely $k\ge M^{1/2-o(1)}$ by the
irrationality estimate, so the largest probability of
any $H$-letter word is at most $M^{-.0005+o(1)}$.
Subadditivity passes this lower bound on block entropy
to every fixed block length and then to the entropy rate,
with the stated slack.

## 4. Exact numerical check

Run the following command in this directory with Python 3
and g++ supporting unsigned 128-bit integers.

~~~sh
python3 -B check_parity.py
~~~

The driver [check_parity.py](check_parity.py) compiles
[parity_boxes.cpp](parity_boxes.cpp) with assertions.
For $f=1$, all supported origins must be even and all
directions even. Strip the initial zero and divide by two,
so the homogeneous box count is exactly the count modulo
$2^{n-1}$ using the remaining steps and retaining the
initial flag contribution to the weight. For either flag
enumerate label lists until their total tile lengths reach
or exceed $n-f$. Longer lists cannot be read since the
zero tiles only consume more time. This gives 610 cases
in total. For each, enumerate shortcut starts on the
reduced modulus $q=2^{n-f}$, keeping the marks $(J,f'-f)$
on accepted starts.

After fixing $r$ directions, each possible origin is
marked by sums of the two marks over its $2^r$ vertices.
To add direction $d$, intersect with the translate by
$d$ and add marks in pairs. Using $x-d$ as the other
origin merely chooses the sign convention for directions.
Permuting directions and negating any subset preserve
the sum over origins, by translating origins in the
case of negation. Hence it suffices to enumerate
$0\le d_1\le\cdots\le d_r\le q/2$, multiplying by the
multinomial for permutations and by two per direction
different from $0,q/2$. The two orientations in an
antipodal pair give two different origins for the same
direction and are both included once.

Write $e$ for $a$ times the total of the first marks
minus $b$ times the total of the second marks at an origin.
For each $r$, round $2^{15+e/(10V)}$ upward by the driver's
table. The table bounds the fractional powers on $[1,2)$
using an upper dyadic approximation to $2^{1/(10V)}$
and repeated upward rounding at 40 bits. Sum over origins,
take the $s$th power and sum over directions with their
multiplicities. The maximum scaled upper counts over the
610 cases, in table order, are

~~~
711245232981852128919758854
2438349802695961660916
12363692313165072486746
55587415354605358135601
410271852987367369163960
1040441267592650890011625
~~~

The driver subtracts $15s$ from their log bounds. It
checks (2), (3) and the final weighted sum using integer
powers and rational arithmetic.
