# A binary divisibility test for a bounded number of affine pieces

**PROPOSED theorem.** This uses the classical p-adic Subspace Theorem in fixed dimension. It gives an obstruction on the first $N$ shortcut departures of an ordinary positive launch $X$ at its floor. A single launch at each scale suffices. There is no uniformity in the number of pieces and no conclusion of descent for unstructured words.

In shortcut time set
$$
  2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod 2,\qquad
  q_t=\sum_{s<t}u_s,\qquad R_t=2^t/3^{q_t}.
$$
Write $x_0=X$, $H=\log X$ with natural logarithms. If $x_t\ge X$ through date $N$ then
$$
   R_t x_t=X\prod_{s<t}\left(1+\frac{u_s}{3x_s}\right),
   \qquad \max_{0\le t\le N} R_t\le \exp(N/(3X)).             \tag{1}
$$

## 1. Integral coefficient bound

Fix $k\ge 1$. Let $X\to\infty$, $N\to\infty$ and $H=O(N)$ on floor segments. For any $D\in\mathbb Z_{>0}$, $b_1,\ldots,b_k\in\mathbb Z$ and dates $0\le t_j\le N$ satisfying
$$
         \left| DX+\sum_{j=1}^k b_j R_{t_j}\right|_2\le 2^{-N}, \tag{2}
$$
we have
$$
  \boxed{\quad \log D+\sum_{j=1}^k\log\max(1,|b_j|)
       \ \ge\ \min\{H,N\log 2-H\}-o(N).\quad}                  \tag{3}
$$
In particular if $N=\lceil c\log_2 X\rceil$ for fixed $c>1$, the right side is $(\min(1,c-1)-o(1))H$. The dates and coefficients may depend on the segment. The implicit threshold is ineffective.

A more precise dichotomy holds whenever the left side of (3) is $O(N)$. Put $v_0=DX$, $v_j=b_jR_{t_j}$, omit zero terms and write $|a|_{(6')}=|a|/(2^{v_2(a)}3^{v_3(a)})$ for a nonzero integer, with both powers removed. For every fixed $\eta>0$, eventually either
$$
    \max_{j\ge 1}|v_j|\ge e^{-\eta N}v_0,
\quad\text{or}\quad
    \log(v_0 |v_0|_3)+\sum_{j\ge1}\log |b_j|_{(6')}
                               \ge N\log 2-\eta N .              \tag{4}
$$
The maximum over no terms is zero.

**Proof.** We use the [p-adic Subspace Theorem, Evertse, Theorem 9.2](https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf), also [Varjú, Theorem 7](https://www.dpmms.cam.ac.uk/~pv270/diophantine.pdf). For fixed $d\ge2$, take a basis of rational linear forms at each of $\infty,2,3$. Primitive integer vectors $z$ for which the product of the absolute values of all those forms at the corresponding places is at most $\|z\|_\infty^{-\epsilon}$ lie in finitely many proper rational subspaces, for fixed $\epsilon>0$.

Suppose both alternatives of (4) fail along a sequence. Pass to a subsequence with fixed number of nonzero terms. At infinity and at three use coordinate forms on the vector $v$. At two replace the zeroth coordinate form by the sum of all coordinates. The product of the displayed absolute values is at most
$$
    2^{-N} v_0 |v_0|_3\prod_{j\ge 1}|b_j|_{(6')} < e^{-\eta N}.
$$
Indeed each $R_t$ is supported on two and three, so its product over the three places is one. Multiplication of the vector by $3^N$ makes it integral without changing the product. Dividing by its common gcd can only decrease the product, by the product formula for integers over these three places. The resulting primitive vector has log norm $O(N)$. The subspace theorem supplies a fixed rational linear relation on a further subsequence. If there are no terms other than $v_0$, (2) already implies $v_0|v_0|_3\ge2^N$ and there is no need to invoke the theorem.

No such fixed relation can involve $v_0$, by the failed first alternative. Eliminate one other coordinate using the relation. The sum tested at two is now $v_0+\sum_{j\in J} c_j v_j$ on a strictly smaller set of unchanged coordinates, with fixed rational coefficients $c_j$. It has the same bound, and this new form together with the other coordinate forms at two is still a basis. Deleting coordinates preserves both strict inequalities since each removed $|b_j|_{(6')}$ is at least one. Repeat on a further subsequence. The one-coordinate contradiction finishes (4). This elimination also covers repeated dates and exact cancellations.

If (3) fails by a fixed positive multiple of $N$, its left side is $O(N)$. By (1) each $|v_j|$ for $j\ge1$ is exponentially smaller than $v_0$ and the second inequality of (4) fails for a sufficiently small fixed $\eta$. This proves (3).

## 2. Reference values for the actual branch word

Partition $[0,N)$ into at most a fixed $K$ consecutive pieces $[a_i,a_{i+1})$, where $a_0=0$ and $a_K=N$ after adjusting the number of pieces. A reference on a piece consists of rational endpoints $A_i,B_i$ such that applying **the actual affine branches** of that piece to $A_i$ gives $B_i$. No parity test on the rational reference is imposed. Adjacent pieces may use unrelated references. Write $h(b/c)=\log\max(|b|,c)$ in lowest terms with $c>0$.

**Consequence.** If $N=\lceil c\log_2 X\rceil$, $c>1$ fixed, and $X\to\infty$ at a floor, then
$$
     \sum_{i=0}^{K-1}\big(h(A_i)+h(B_i)\big)\gg_{K,c} \log X.      \tag{5}
$$
To see this, subtract the two affine evolutions. On each piece
$$
 R_{a_i}(x_{a_i}-A_i)=R_{a_{i+1}}(x_{a_{i+1}}-B_i).
$$
After summation,
$$
    X-A_0+\sum_{i=1}^{K-1}R_{a_i}(B_{i-1}-A_i)
                              =R_N(x_N-B_{K-1}).                 \tag{6}
$$
Multiply by the product $D$ of the denominators of all endpoints. The right side has 2-adic norm at most $2^{-N}$. If $L$ denotes the left side of (5), then $D\le e^L$ and all integer coefficients $b_j$ of (2) have magnitude at most $2e^L$. Apply (3) to get $(K+1)L+K\log 2\ge\min(H,N\log 2-H)-o(N)$.

The floor may be weakened here. It suffices that $\max R_t=e^{o(N)}$. The same proof of (5) works whenever $H\asymp N$ and $N\log2-H\gg N$.

## 3. Some exclusions

* A word periodic on a piece with period $P$ has a reference of height $O(P)$ at both endpoints. Repeat the period in both directions. At each phase the fixed point for a complete period is $C/(2^P-3^q)$, where $q$ counts ones and $0\le C\le3^P-2^P$ is the intercept. These unique fixed points follow the chosen affine branches, including across a partial final period. Thus any partition of the first $N=\lceil c\log_2 X\rceil$ departures into at most $K$ periodic pieces needs **total period length** $\gg_{K,c}\log X$. In particular one cannot have a bounded number of arbitrary edits to a word of period $o(\log X)$, or even a bounded number of independently chosen periods of this size.
* A bounded number of exceptional intervals of total length $o(\log X)$ is harmless. An arbitrary piece of length $d$ admits the reference $0\mapsto C/2^d$ of height $O(d)$.
* The use of the full binary length is necessary. For $X=2^m-1$ the first $m$ branches are ones, they increase the heights and admit the constant reference $-1$. The hypothesis $c>1$ leaves room for the Subspace Theorem.

For a fixed escaping orbit take any of its future minima $X\to\infty$. Formula (5) applies there without an assumption on subsequent growth speed. It does not produce any reference itself.
