# A bounded number of exceptional slopes and lags on one path

**Proposed written deduction.** The only analytic input here is the
small-frequency cancellation (2) of [PR 236, Endpoint][E] and its
stated dependencies, including [PR 234, Quantitative counting][Q].
We do not assume the recent exponent-two result. The inputs are
proposed results, not independently certified here. All bounds on the
number of exceptions below are uniform but ineffective.

Let $x_0,\ldots,x_{N-1}$ be **distinct** positive odd states with
$2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. A primitive cycle read for one lap
is allowed. Fix $\eta>0$, $0<c<C$, $0<d<D$, $B\ge0$, $\delta>0$.
Use any real $X\to\infty$ with
$$
             N\ge X^\eta,\qquad N^{-1}\sum_{i<N}1/x_i\le1/X.       \tag{1}
$$
The states in $[cX,CX]$ will be called selected. Other states may
be arbitrarily high. No density assumption on the selected states is
needed, though conclusions are vacuous if their proportion tends to zero.

**Slopes.** Call $\lambda\in[d,D]$ exceptional if, for some real $b$,
at least $\delta N$ selected indices $i$ admit *some* selected partner
$j$ such that
$$
                    |x_j-\lambda x_i-b|\le B.                       \tag{2}
$$
Partners need not have a common lag. The intercept can be chosen afresh
for each slope. There is a constant $K$ depending only on the fixed
parameters such that **all exceptional slopes are covered by at most
$K$ intervals of length $1/X$**.

**Lags.** Use lags $0\le h<N$, with $i+h<N$ on a segment, and read
indices modulo $N$ on a cycle. At most $O(1)$ lags can admit a
$\lambda_h\in[d,D]$ with
$$
              |x_{i+h}-\lambda_h x_i|\le B                          \tag{3}
$$
at $\delta N$ or more selected pairs $(i,i+h)$. In particular at most
$O(1)$ lags admit any center $t_h\in\mathbb R$ with
$$
 \left|X\sum_{i\le r<i+h}\log(1+1/(3x_r))-t_h\right|\le B           \tag{4}
$$
at $\delta N$ or more selected pairs. Here log is natural. The bound
for (4) uses no supplied d or D.

This gives a finite-path, moving-lag conclusion with unbounded
excursions. In contrast, [PR 236, Every length][L] first takes a
process limit and then allows the lag to increase in the limiting
system. It allows a stronger kind of center, measurable in a zero
entropy factor. The two conclusions are different.

## 1. A dyadic set seen from a single trajectory

Write $T(z)=(3^e z+e)/2$, $e=z\bmod 2$. Choose $1/2<\beta<1/\log_2 3$
and $\epsilon>0$ so that $\beta\log_2 3<1-2\epsilon$.
Fix a sufficiently large integer $k$ before taking X large, and
put $M=2^k$. With at most
$$
                    k+(k+1)2^{-\epsilon k}N                        \tag{5}
$$
exceptions, every selected $j$ has $x_j\bmod M$ in the **same** set
$R_k$ of size at most $2^{kH_2(\beta)}$, where $H_2$ is binary entropy
in bits.

Indeed discard the last k dates and any date having
$x_{j+r}<2^{-\epsilon k}X$ for some $0\le r\le k$. This costs (5)
by (1). After k shortcut steps from $x_j$ the next odd state is some
$x_{j+r}$ with $r\le k$, counting the current state if odd. Hence
$T^k(x_j)\ge 2^{-\epsilon k}X$. If q is the number of odd departures
in these k steps, expanding the affine recursion gives
$$
            2^{-\epsilon k}X\le 3^q 2^{-k} CX+O_k(1).
$$
Thus $q>\beta k$ for k large and then X large. Each parity word
fixes the launch modulo $2^k$, since a common word cancels all
additive terms and 3 is odd. Take all words of weight $>\beta k$.
The binomial tail bound gives the claimed size. This is a
future constraint, avoiding assumptions on the heights of past visits.

## 2. A fixed Fourier test is forced

Put $u_i=\{\log_2(x_i/X)\}$ and $Y_i=X2^{u_i}$. For selected i,
$x_i=2^{g_i}Y_i$ with $g_i$ in a fixed finite set G of integers.
Each j in (2) can cover at most $1+\lfloor2B/d\rfloor$ different i
by distinctness and the lower slope bound. Choose k so large that,
for X sufficiently large, removing (5) from the available partners
loses fewer than $\delta N/2$ hits. Some single grade g then leaves
at least $\rho N$ hits, $\rho=\delta/(2|G|)$. On these hits
$$
    (\lambda 2^gY_i+b)/M\bmod 1
       \in \bigcup_{r\in R_k}\{z:\|z-r/M\|_{\mathbb R/\mathbb Z}
                                              \le B/M\}.          \tag{6}
$$
Increase k beforehand to ensure $2(B+1)|R_k|/M<\rho/4$.
A continuous majorant of (6), equal to one on the union and zero
outside the arcs enlarged by $1/M$, can be taken between zero and one.
Approximate it uniformly within $\rho/8$ by a fixed trigonometric
polynomial. Averaging over **all** N dates, the constant coefficient
cannot account for the hits. Consequently for some $1\le l\le L$
one has
$$
 \left|N^{-1}\sum_{i<N}e(l\lambda 2^gY_i/M)\right|\ge p>0,          \tag{7}
$$
where $e(v)=\exp(2\pi i v)$. Here $L,p$ are fixed, independent
of X, the path, $\lambda$ and b. The intercept affects only phases.
No assertion of independence from a grade or residue mask is needed.

## 3. From one frequency to a packing bound

Define $F(t)=N^{-1}\sum_i e(tY_i)$. From [Endpoint (2)][E],
$$
    |t|\to0,\quad X|t|\to\infty \quad\Longrightarrow\quad F(t)=o(1).
                                                                    \tag{8}
$$
Indeed take scale $X|t|$ there. The sum of absolute angular errors is
at most $N/(3X\log 2)$ by (1), and $N\ge(X|t|)^\eta$ eventually.
Thus for some fixed $A>1$ and all sufficiently large X,
$|F(t)|\le p^2/2$ on $A/X\le |t|\le1/A$.
Failure would give a sequence contradicting (8) by taking $A\to\infty$.

For each g and l, partition the bounded range of
$v=l\lambda 2^g/M$ into finitely many intervals of length $1/A$.
In one interval take a maximal $A/X$-separated list of v satisfying
$|F(v)|\ge p$. In normalized Euclidean space on the N indices, the
unit vectors $(e(vY_i))_i$ have pairwise inner product of modulus
at most $p^2/2$. Orient each to have inner product at least p with
the constant unit vector. If the list has m terms, the sum then has
squared norm between $m^2p^2$ and $m+m(m-1)p^2/2$. Hence $m\le2/p^2$.
By maximality this covers all the v in question by a bounded number
of intervals of length $2A/X$. Rescale and subdivide into intervals
of length $1/X$. Together with (7) this proves the slopes assertion.

## 4. Counting genuine lags

In (3) take one slope per lag. Within each covering interval choose a
representative $\lambda_*$ and enlarge B by C. For each i there are
at most $1+\lfloor2(B+C)\rfloor$ possible terminal integers in the
resulting interval centered at $\lambda_*x_i$. Distinctness gives at
most that many lags at this i. Count incidences and divide by
$\delta N$. This proves the lag assertion for (3).

On a hit in (4), write $A_{i,h}=\sum_{i\le r<i+h}a_r$. Telescoping
the actual products gives
$$
        x_{i+h}=3^h2^{-A_{i,h}}e^{t_h/X}x_i\exp(O(B/X)).
$$
The slope $3^h2^{-A_{i,h}}e^{t_h/X}$ lies in
$[c/(2C),2C/c]$ eventually. Only a bounded number of integer values
of $A_{i,h}$ are possible for fixed h and $t_h$ on this range.
One of them gives a fixed positive fraction of hits with the same
slope and $O_{B,C}(1)$ error. Apply (3) with the adjusted constants.

**Limit.** The bounded exceptional list cannot be removed wholesale.
For example h zero always works if there are enough selected visits,
and a fixed lag with bounded valuations can yield bounded corrections.
The proof does not show that every exceptional lag must be close to
zero or the end of a primitive period. Nor does it force a positive
proportion of visits on a common scale on a general escape.

[E]: https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor/ENDPOINT.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/waves/QUANTITATIVE.md
[L]: https://github.com/GettysburgResearch/collatz/blob/1714962ba4514f7578516fae401dfb30091fc14f/research/dec12_integral_orbits/tensor/EVERY_LENGTH.md
