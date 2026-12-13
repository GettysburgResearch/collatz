# Fractional parts of powers of three halves

**Proposed corollary.** Write $\|\cdot\|$ for distance to the nearest
integer. Uniformly for $1\le \xi\le2$ and large $N$,
$$
     \#\{0\le i\le N:\|\xi(3/2)^i\|\ge1/5\}\gg(\log N)^2.          \tag{1}
$$
The count is along every such finite segment even with $\xi$ chosen
as a function of $N$. For comparison, see Gao and Yip
[Theorem 1.2](https://arxiv.org/abs/2408.02972) on logarithmic counts
for rational multipliers. No general priority claim is intended.

Take $Y_i$ to be a nearest integer to $\xi(3/2)^i$ and
$b_i=Y_i-(3/2)Y_{i-1}$. All $Y_i$ are positive,
$|b_i|\le5/4$, and $2b_i$ is integral. Hence (1) of [GRID](GRID.md)
holds for $p=q=1$ on every sufficiently long prefix. Apply its
conclusion for $M=\lfloor N/2000^k\rfloor\ge\sqrt N$, $k\ge0$.
The disjoint intervals $[M/1000,M]$ contribute $\gg(\log N)^2$
nonzero increments. At each of these, at least one of $i-1,i$
contributes to (1), since otherwise $|2b_i|<1$.
Every date is counted at most twice.

For instance let $\mu$ be the law of
$\sum_{j\ge0}\pm(2/3)^j$ with independent fair signs. Then
$$
       |\widehat\mu(t)|\le\exp(-c(\log\log |t|)^2)
$$
for sufficiently large $|t|$ and an absolute $c>0$. Indeed put
$N=\lfloor\log(2|t|)/\log(3/2)\rfloor$ and
$\xi=2|t|(3/2)^{-N}$. In the product
$\prod_{j\ge0}|\cos(2\pi t(2/3)^j)|$, the first $N+1$ factors in
reverse order are $|\cos(\pi \xi(3/2)^i)|$. Each date in (1)
supplies a factor at most $\cos(\pi/5)$.
This is weaker than power decay and asserts no absolute continuity.
