# Compressing all positive excursions at the clock threshold two

**Proposed written theorem.** This graph has one vertex per integer $w\ge1$ and only two kinds of increasing edges. Those edges form an injection and every remaining edge moves strictly down. The lengths and almost all the hidden data of an arbitrarily high excursion disappear from its endpoint formula. The graph has at most one infinite path from each vertex, and the number of finite paths of length h at a fixed vertex grows at most linearly in h.

The ordinary Collatz conjecture holds exactly if there is **no infinite path** in this graph. The growth estimates here leave that issue open. This is a different use of the binary clock principle in [LAYERS](LAYERS.md), applied directly to the integer trajectory. There is no external verification or probability assumption in this reduction.

## One graph

For a positive integer $n=L+1$, take the words $v=(a_1,\ldots,a_L)$ of positive gaps for which
$$
                A_j=\sum_{i=1}^j a_i\le2j,\qquad A_L=2L .
$$
This includes the empty word at $L=0$. In the notation of [FRONT](FRONT.md) let
$$
          R_L=4^L-3^L,\quad C(v)=\sum_{j=0}^{L-1}3^{L-1-j}2^{A_j},
                 \qquad D(v)=\frac{R_L+C(v)}{2} .
$$
Draw the edge, of duration n,
$$
                  \boxed{\qquad w\longrightarrow
                    w'=\frac{3^n w+D(v)}{2\cdot4^L}\qquad}             \tag{1}
$$
whenever the right side is integral. Durations count odd steps. The following are exact properties.

* There are $\operatorname{Cat}_L=\binom{2L}{L}/(L+1)$ possible numerators D, all distinct. For fixed duration each vertex admits at most one word. Testing at w only needs $n<\log_{4/3}(4w-1)$.
* The next vertex, when defined, is the nearest integer to $\lambda_n w$, where $\lambda_n=2(3/4)^n$. More precisely, with $c_n=(1-(3/4)^{n-1})/4$ the rounding error is in $[c_n,2c_n]$.
* All increasing edges are exactly
$$
                w\longmapsto 3w/2 \quad(w\text{ even}),\qquad
                w\longmapsto (9w+1)/8\quad (w\equiv7\bmod8).             \tag{2}
$$
  Their images are respectively the positive multiples of three and the positive integers congruent to eight modulo nine. In particular they form disjoint increasing chains, with no infinite backward chain.
* Counting edges by duration, a given target has at most $\lceil((4/3)^{n-1}-1)/6\rceil$ predecessors of each duration $n\ge2$. In particular every individual duration up to seven acts injectively.
* At any w the mean number of outgoing edges in the following precise sense is critical. Sum the natural densities of the allowed source classes over all durations. This gives exactly one, by
$$
                \sum_{L\ge0}\frac{\operatorname{Cat}_L}{2\cdot4^L}=1.
$$
  For $1<s<2$ the analogous series of target densities weighted by the s-th power of the slope is **strictly less than one**:
$$
              R(s)=\sum_{n\ge1}\frac{\operatorname{Cat}_{n-1}}{3^n}
                                    \lambda_n^s<1 .                    \tag{3}
$$
  This last estimate is averaged over the target residue classes.

## Why this graph

Write $Sx=(3x+1)/2^{a(x)}$ on positive odd integers. For an odd orbit $x_i=S^i x_0$ set
$$
                    H_i=2i-\sum_{0\le j<i}a(x_j).
$$
The increments of H are integers at most one. A date i is an anchor when $H_j>H_i$ for **all** $j>i$. At such a date $a(x_i)=1$, so $x_i=4w-1$. On an orbit missing 1 all $x_i\ge3$, and
$$
                 H_i\ge \big(2-\log_2(10/3)\big)i-\log_2 x_0,           \tag{4}
$$
by multiplying $2^{a(x)} Sx\le(10/3)x$. Thus $H_i\to\infty$. The last visits to successive nonnegative integer levels give consecutive anchors. A trajectory reaching 1 has no anchors sufficiently late, since H then stays constant.

Between two consecutive anchors at distance n, H increases by one and its intermediate values are all above the starting value. The first gap is one and the remaining $L=n-1$ form precisely an allowed word v. Starting from $4w-1$ the first odd step reaches $6w-1$. Thus
$$
                     4^L(4w'-1)=3^L(6w-1)+C(v),
$$
which is (1). Conversely an integer edge in (1) gives this exact path, by positive odd inversion as in FRONT. Within it all H values after the starting one are strictly above that initial value.

Therefore any infinite path gives a genuine ordinary trajectory, and all its marked dates are anchors. No other anchor can lie strictly between adjacent marked dates because those have consecutive H values. This proves uniqueness. Conversely any trajectory missing one gives an infinite path starting from its first anchor. With $a(x)$ arbitrary, there is no cutoff on the spread between the true odd states.

Here is a density refinement. On every orbit missing one, if $x_i\ge m$ throughout, the lower proportion of odd dates that are anchors is at least
$$
                             2-\log_2(3+1/m).
$$
Indeed (4) holds with $3+1/m$ in place of $10/3$, so by time N all levels between zero and $(2-\log_2(3+1/m))N-\log_2 x_0-1$ have had their last visit. On a cycle with odd period p and total valuation A there are exactly $2p-A$ anchors in a period since $H_{i+p}=H_i+2p-A$. In a sequence of cycles with growing minimum, the anchor proportion therefore tends to $2-\log_2 3>0.415$.

## Finite paths and their clocks

A path of h edges starting at w and of total duration t gives a positive H prefix from $4w-1$ with $H_t=h$. It is the only such graph path with these parameters. Indeed its edge boundaries are the last visits through t to levels $0,\ldots,h$. Conversely a prefix with $H_j>0$ for $0<j\le t$, $H_t=h$ and $x_t\equiv3\bmod4$ has that unique decomposition.

The trajectory cannot touch 1 before its endpoint $4w'-1\ge3$. By (4) the possible integer t are between h and
$$
                      \frac{h+\log_2(4w-1)}{2-\log_2(10/3)}.
$$
This gives the linear bound on path counts despite possible branching at every date. For a single edge an even shorter test follows from
$$
               0\le C(v)\le\sum_{j=0}^{L-1}3^{L-1-j}4^j=R_L.
$$
Indeed $4w'-1=2(3/4)^n(4w-1)+\beta$ with
$$
             \tfrac12(3/4)^L\le \beta\le1-\tfrac12(3/4)^L.
$$
The target is at least three, giving the strict bound on n. More exactly,
$$
                     4w'-1=\big\lceil 2(3/4)^n(4w-1)\big\rceil .          \tag{5}
$$
For implementation one may simply scan the actual odd steps up to this cutoff and retain the times with the stated prefix property. No Catalan lists are needed at the source.
## Counts and weights

The words v are in bijection with binary walks of L positive and L negative unit increments staying nonnegative. Read $a_i$ as a positive increment followed by $a_i-1$ negative increments. The number of such walks is $\binom{2L}{L}-\binom{2L}{L-1}$ by reflection at the first negative height. Distinct words give distinct C, since the terms have strictly increasing 2-adic valuations. Subtract the known first term, take the valuation to recover $A_1$, and continue. The last letter is fixed by $A_L=2L$.

For $L\ge1$, D is integral and lies in $(R_L/2,R_L]$. Thus (1) has rounding error within the stated range, strictly less than one half. A source and a duration determine at most one D, since all D are distinct modulo $2\cdot4^L$. At the target, all possible D are in one class modulo $3^n$, so the half-open interval for D gives exactly the claimed upper bound. The case $L=0$ gives the first edge of (2), and $L=1$ gives the second. For $n=3$ the possible D are 6 and 7, making $w'<w$ at $w\ge2$ with no edge at $w=1$. For $n\ge4$,
$$
             w'/w\le\lambda_n+2c_n=\tfrac12+\tfrac43(3/4)^n<1.
$$

Each word gives exactly one source residue modulo $2\cdot4^L$ and one target residue modulo $3^n$, by coprimality. With multiplicity on edges, the Catalan identity $\sum_{L\ge0}\operatorname{Cat}_L z^L=2/(1+\sqrt{1-4z})$ gives
$$
                 R(s)=\frac{(3/2)^s}{3}
                      \frac{2}{1+\sqrt{1-4\cdot 3^{s-1}/4^s}} .
$$
In particular $R(1)=R(2)=1$, and strict log convexity by Hölder gives (3). The Catalan identity follows by splitting a nonempty walk at its first return to zero and then letting z increase to $1/4$.

For each fixed target, the series of incoming $\lambda_n^s$ is uniformly convergent for $s>1$ by the multiplicity bound, with tail $O_s((3/4)^{(s-1)N})$ past duration N. Thus (3) is also the natural mean over all positive targets of this series. It cannot be used as a pointwise contraction. A single incoming edge of duration one has weight $(3/2)^s>1$.

## Positive weights on the countable graph

Write $Jf(w)=\sum_{w\to w'} f(w')$, retaining edge multiplicities. This is a row-finite integer operator. The indicator of vertices that support an infinite path is a fixed vector, by path uniqueness. Conversely any nonzero fixed vector over any field forces an infinite path from a nonzero coordinate by repeatedly choosing a nonzero child.

For any proposed weight $\mu(w)>0$ with $\sum_w\mu(w)<\infty$, the inequalities
$$
                   \sum_{w\to y}\mu(w)\le\mu(y)
$$
with a strict inequality at some y along every infinite path would prove convergence. Indeed use the fixed indicator and sum the inequalities on its support. Conversely if every path terminates, a summable weight with strict inequalities everywhere can be obtained by assigning a positive summable budget to each vertex, splitting its budget equally among **all** finite paths starting there, including the empty path, and putting each share at its endpoint. Every finite path has finitely many continuations by local finiteness and the absence of an infinite path. Each nonempty path has a unique preceding path. In particular its share exactly matches the share propagated from that preceding path, leaving a positive excess from empty paths. Proving the required inequalities directly remains open.

## Reproduction

[anchors.py](anchors.py) constructs the Catalan families, checks the exact first edges against a direct trajectory scan and compares path counts with the single-prefix description. Use Python 3.11 or later.
