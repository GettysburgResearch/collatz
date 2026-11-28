# Rankwise minima on an escaping component

Fix a hypothetical escaping component $C$ and its least homogeneous height $\alpha$. Give each ordinary source the unique coordinates

$$ H(n)=\alpha\,2^{a(n)}3^{b(n)},\qquad (a(n),b(n))\in\mathbb Z^2. $$

Existence follows by transporting from a minimizer along a finite undirected walk, and uniqueness follows from multiplicative independence. A positive odd-to-odd step $U$ of valuation $e$ sends the coordinates to $(a-e,b+1)$. Doubling adds $(1,0)$. For every integer $b$ define $a_b=\min_{b(n)=b}a(n)$ and $Y_b=\alpha2^{a_b}3^b$.

Every rank occurs. Forward odd steps reach all larger ranks. At any represented rank choose an odd representative by removing its initial powers of two. If it is a multiple of three, $4n+1$ is an odd unit of the same rank with height $4H(n)$, because $U(4n+1)=U(n)$ and its valuation is two larger. Any positive odd unit has a positive odd predecessor. This gives all smaller ranks. Existence of $a_b$ and the limits $Y_b\to\infty$ as $b\to\pm\infty$ follow from $n\le H(n)$ and the finiteness of ordinary integers in a bounded interval.

Every rank minimizer is odd. Its first odd valuation is one or two. Indeed if $e\ge3$ then $(n-1)/4$ is an odd positive source of the same rank and smaller height with the same odd successor.

For $r=0,1,2$, put $a_{b,r}=\min\{a(n): b(n)=b,\ n\text{ odd},\ n\equiv r\bmod3\}$. The sibling $n\mapsto4n+1$ adds two to $a$ and one to $r\bmod3$. In particular these minima exist, $\min_r a_{b,r}=a_b$, and $0\le a_{b,r}-a_b\le4$. The exact recursion is

$$ a_{b-1}=\min(a_{b,1}+2,\ a_{b,2}+1),\qquad 1\le a_{b-1}-a_b\le4. $$

For the identity, take the smallest permitted exponent of an odd parent of each odd unit. It is two for $r=1$ and one for $r=2$. For the last bound, when all minimizers have $r=0$, one sibling supplies $r=1$ with overhead two. When a unit attains the minimum, its overhead in the recursion is at most two. If $a_{b-1}-a_b\ge3$, all rank-$b$ minimizers are multiples of three. If the difference is one, every minimizer at $b-1$ has valuation one and maps to a rank-$b$ minimizer. In particular a long consecutive stretch of unit differences forces an actual all-odd run from each of its initial minimizers.

## Simultaneous linear-cost residue coverage at fixed rank

There are absolute $K,L$ such that for every rank $b$, ternary precision $h\ge1$, and residue $r\bmod3^h$, an odd member $n$ of rank $b$ satisfies

$$ n\equiv r\pmod{3^h},\qquad a_b\le a(n)\le a_b+Kh+L. $$

Choose any rank-$b$ minimizer $u$. Follow $q$ odd departures to the odd unit $y$, at total shortcut time $t\ge q$. Choose $q\ge h/\delta$ above the absolute threshold in the fixed-total theorem. At total $s=2q$, take the target class

$$ \beta\equiv y-3^q2^{-s}r \pmod{3^{q+h}}. $$

This is a unit. The fixed-total theorem supplies a legal positive odd source $n=2^s(y-\beta)/3^q$ in the required residue. It has the same rank $b$ as $u$ and $a(n)=a_b+2q-t$. Nonnegativity of this overhead is forced by the definition of $a_b$. Its upper bound $q$ is uniform in $b,u,y$. Choosing the least sufficiently large $q$ proves the bound. In fact the theorem supplies $\gg 2^{2q}/(3^{q+h}\sqrt q)$ sources at this single common height, with the usual absolute constant. The fixed-total result is an external written input. [Paper 200, Input 3.3](https://rstation.ai/problems/collatz/papers/200/v1).

The same argument at total $2q-\lfloor\sqrt q\rfloor$ shows $t\le2q-\lfloor\sqrt q\rfloor$ for every sufficiently large $q$ on the native forward orbit of every rank minimizer. This is an upper clock bound for that chosen starting source.

The rank sequence has a true minimum and grows on both ends. The four-increment constraint and the uniform cost of realizing ternary residues leave room for such a numerical sequence. A proof of incompatible mean costs in its two tails would require additional information on the actual minimizing residues. The same broad direction also arose independently in the arithmetic lane.

There is uniform real control on the positive-rank tail of the whole component. Let $B_j$ be the minimum of the ordinary positive sources of ranks at least $j$, including their even representatives. Then $B_j\to\infty$, since there are finitely many ordinary inputs below each numerical cutoff. The complete future of any source of rank at least $j$ stays above $B_j$. Uniform reciprocal packing on distinct orbits therefore gives

$$ \sup_{n\in C,\ b(n)\ge j}\left|\frac{H(n)}n-1\right|\longrightarrow0. $$

In particular *all* sources at any one sufficiently high signed rank lie in shrinking relative neighborhoods below the dyadic multiples of $Y_b$. This is an entire-rank conclusion, stronger than convergence of the correction along just one forward ray.
