# A squared logarithm for defects on a single orbit

**Proposed written theorem.** Use $T(x)=x/2$ for even $x$ and
$T(x)=(3x+1)/2$ for odd $x$. Fix a positive ordinary start $x_0$
with unbounded orbit $x_j=T^j x_0$. For every $p\ge1$ cut the first
$pm$ departure parities into consecutive words $W_0,\ldots,W_{m-1}$
of length $p$.

For all sufficiently large $m$, uniformly over $p$ and $0\le q\le p$,
put
$$
 B=\#\{j:|W_j|_1\ne q\},\qquad
 F=\#\{j<m-1:W_j\ne W_{j+1}\}.
$$
Then
$$
                           B+F\gg(\log m)^2.                       \tag{1}
$$
The finite version needs only $x_{jp}\ne x_{(j+1)p}$ for every
$0\le j<m$ and $\log_2(x_0+1)\le p m^{1/8}$.
In particular this applies on a cycle whose primitive shortcut
period does not divide $p$, subject to the same height bound.
Consequences on the first $N$ bits of a fixed escape include the following.

* There are $\gg(\log N)^2$ even departures. Take $p=q=1$
  since each change of bit is incident to an even departure.
  Thus $x_N\le (x_0+1)(3/2)^N \exp(-c(\log N)^2)$
  for an absolute $c>0$ and large $N$. Indeed $x+1$ grows by
  exactly $3/2$ at odd steps and never increases at even steps.
* Uniformly over reference words of period $p\le N^{1-\delta}$
  for fixed $\delta>0$, the Hamming distance is
  $\gg_\delta(\log N)^2$. Each erroneous bit spoils at most one
  full block and affects at most two comparisons of adjacent blocks.
  The same lower bound holds for edit distance allowing insertions,
  deletions and substitutions. More generally a partition into
  factors of freely chosen periodic words, all of period $p$ and
  common weight $q$ per period, needs $\gg_\delta(\log N)^2$ pieces.
  Indeed each internal cut can affect at most one block weight
  and two consecutive-block comparisons. An alignment with $u$
  edits leaves at most $u+1$ exact factors and at most $u$
  individual erroneous observed bits. Those individual bits
  cost at most three more defects each.

This still allows a limiting fraction of odd steps equal to one.
For comparison, see lyapunov_weaver
[15](https://rstation.ai/problems/collatz/papers/15) for effective
$\log N\log\log N$ piece bounds via the quantitative Subspace
Theorem in a different setup with broader choices of references.
## Proof

We may suppose $B+F\le(\log m)^2$. Let $q_j=|W_j|_1$ and
$$
       2^p x_{(j+1)p}=3^{q_j} x_{jp}+D_j,\qquad 0\le D_j\le3^p.
$$
The bound follows by starting from zero in the affine composition
and maximizing at the all-odd word. Set $C=2^p-3^q\ne0$,
$E_j=D_j$ for $q_j=q$ and $E_j=0$ otherwise, with $E_m=0$.
For $0\le j\le m$ define
$$
   l_j=p B+j q-\sum_{i<j}q_i,\qquad
   Y_j=3^{l_j}(C x_{jp}-E_j).
$$
We have $0\le l_j\le2pB$, and $Y_j$ is a nonzero integer.
In fact vanishing when $q_j=q$ would give $x_{(j+1)p}=x_{jp}$.
At the other dates positivity and $C\ne0$ suffice.

With $\beta=3^q/2^p$ we get
$$
  b_{j+1}=Y_{j+1}-\beta Y_j
    =3^{l_{j+1}}\big(CD_j/2^p-E_{j+1}+3^{q_j} E_j/2^p\big).
$$
The parenthesis is zero when $j<m-1$, $q_j=q$ and $W_j=W_{j+1}$.
Thus at most $B+F+1$ increments are nonzero. Also
$$
   \log_2\left(|Y_0|+\sum_{j<m}|b_{j+1}|\right)
             \ll p(B+1)+\log m+\log_2(x_0+1).
$$
For large $m$ this is at most $p\sqrt M$ for every
$\sqrt m\le M\le m$. Apply [GRID](GRID.md) to each prefix
with $M=\lfloor m/2000^k\rfloor\ge\sqrt m$, $k\ge0$.
There are $\gg\log m$ disjoint intervals $[M/1000,M]$, each
containing $\gg\log m$ nonzero increments. This proves (1).
