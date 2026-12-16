# More classes from longer walks

**PC6, PROPOSED, source-qualified.** Assume the rational abc and truncated Vojta statements specified in [PC1](INCIDENCES.md) and [the higher abc lemma](HIGHER_ABC.md). Use PC1's distinct odd states, total clock $\le CN$, and arbitrary marked set $I$ of at least $\delta N$ dates. For every integer $r\ge2$,
$$
 \boxed{\quad
      k>r(2r-1)(2r-2)
      \quad\Longrightarrow\quad
      \#\{[x_i]_k:i\in I\}\gg_{C,\delta,r} N^{r/(r+1)} .
       \quad}                                                     \tag{1}
$$
In particular the exponent can approach one **as $k$ grows**. The implied constants are uniform in $k$ in the indicated range. For example $r=3$ gives an exponent $3/4$ at $k\ge61$. This does not supply an almost-linear conclusion for squares. [PC2](CODES.md) also applies with $\beta=r/(r+1)$ for any characteristic above the threshold, or characteristic zero. In characteristic zero use one fixed exponent above the threshold.

## 1. The arithmetic input to the graph argument

By [the higher abc lemma](HIGHER_ABC.md), there is a finite set $F_r\subset\mathbb Q_{>0}$ such that the following holds uniformly for the exponents in (1). Whenever
$$
            \sum_{\ell=1}^m \epsilon_\ell q_\ell^k=0,\qquad
            2\le m\le 2r,\quad \epsilon_\ell\in\{-1,1\},\quad
            q_\ell\in\mathbb Q_{>0},
$$
has no nonempty proper vanishing subsum, every ratio $q_i/q_j$ belongs to $F_r$. Include 1 in the set and close it under reciprocals. The argument below only uses this finite-ratios consequence.

## 2. The same affine coordinates on a whole ball

Run PC1 §§1–2 with $\sigma=1/(100r)$ in place of $1/20$. The bad dates still have density zero for this fixed choice. We obtain $\gg_{C,\delta,r}N$ disjoint marked pairs $x=D u^k$, $y=E v^k$ with $u^k\le x^\sigma$, $v^k\le y^\sigma$ and a common relation $cy=ax+b$, $a,b,c>0$ fixed and bounded in terms of $C,\delta$. Remove bounded values of the states as needed. Let $Q$ be the total number of classes observed in $I$. The bipartite graph with left labels $D$ and right labels $E$ has at most $2Q$ vertices. It is simple by PC1 §3. Attach to these two types of vertices the rational values
$$
                Z_D=aD/b,\qquad Z_E=cE/b.
$$
On a left-to-right edge we have $v^k Z_E-u^k Z_D=1$.

Take any subgraph, choose a root and write $Z$ for its value. We assign coordinates to all vertices at distance at most $r$. Along any walk of length $\le r$ from the root, endpoints on one edge have values bounded above by a fixed constant times the other's $1/(1-\sigma)$ power. This follows from $D\le x\le D^{1/(1-\sigma)}$, the analogous relation for $E,y$, and $x\asymp y$. Since $(1-\sigma)^{-r}<2$, all vertex values and underlying states encountered are at most $Z^2$ once the fixed cutoff is high enough. Put $H=Z^{2\sigma}$.

Transport the variable $Z$ along the walk by affine maps, using matrices
$$
                \begin{pmatrix}u^k&1\\0&v^k\end{pmatrix}
                \qquad\text{and}\qquad
                \begin{pmatrix}v^k&-1\\0&u^k\end{pmatrix}
$$
in the two directions. Each matrix entry is bounded in absolute value by $H$. All entries of a product along such a walk are bounded by $L=(2H)^r$. The resulting affine expression at a vertex $w$ is
$$
                         Z_w=R_w Z+S_w.
$$
The slope is a positive rational $k$th power of reduced denominator at most $L$, and $|S_w|\le L$. Two different slopes for the same vertex would force $Z\le2L^3$. This is impossible at our cutoff since $6r\sigma<1$. Thus all walks of length at most $r$ from this root give identical affine coordinates at their common endpoints. The argument includes the empty walk.

Set $z_w=S_w/R_w$. On every edge occurring on these walks we get
$$
              z_E-z_D=\frac{1}{u^kR_D}
                        =\frac{1}{v^kR_E}=q_e^k,                 \tag{2}
$$
where $q_e$ is positive rational. Indeed one can extend the walk prefix before this edge by the edge itself, and the two resulting coordinate formulas are unique. Thus (2) works even for an edge traversed from right to left. The colors $q_e$ are distinct at each vertex. Equal colors on two incident edges would force equal $u$ at a left vertex, or equal $v$ at a right vertex, repeating a state. No consistency of the colors for different choices of the root is asserted.

## 3. Counting walks

Write $M$ for the number of edges in the original graph. Repeatedly remove vertices of degree less than $d=M/(4Q)$. Fewer than $M$ edges can be removed since there are at most $2Q$ vertices. Work in the remaining graph with minimum degree at least $d$, and choose any root there. If $d\le2r|F_r|$ then $Q\gg_{C,\delta,r}N$ already.

Otherwise count walks of length $r$ from the root, forbidding at each step every color whose ratio to a previous color is in $F_r$. At step $j+1$ at most $j|F_r|$ edges are forbidden since the colors are distinct at the current vertex. There are at least $(d/2)^r$ allowed walks.

For any two allowed walks ending at the same vertex, sum (2) with traversal signs along the first and subtract the corresponding sum along the second. This gives a zero sum of $2r$ signed $k$th powers. Break it into minimal nonempty vanishing subsums. A piece of size at least three contains two terms from one walk and would force a forbidden color ratio. A two-term piece consists of opposite terms of equal color, necessarily from different walks. Thus the two walks have the same multiset of colors. For each ordering of those colors there is at most one walk from the root, by their distinctness at each step. Each endpoint therefore supports at most $r!$ allowed walks.

It follows that $(d/2)^r\le2Q r!$. Substituting $d=M/(4Q)$ and $M\gg_{C,\delta,r}N$ proves (1).

**Remaining difficulty.** At small fixed $k$, signed equalities can have unboundedly many nondegenerate rational ratios. Even the four-square identity $1^2+13^2=7^2+11^2$ has positive entries prime to six. The walk proof would need a new restriction on which such identities can occur together along one physical orbit.
