# Repeating the projection argument on signed differences

**Proposed theorem.** An entropy coupling permits arbitrarily many iterations of the collision method for a single prescribed projection. At each stage one can discard coordinates, and the next moment acts on a *weighted* difference distribution. This gives an actual improvement for positive orbits in [DOUBLE](DOUBLE.md).

All logarithms and entropies are in bits. Fix a positive integer $m$ and let $L$ tend to infinity. There are $m$ coordinates with finite alphabets. A letter at $i$ carries an integer $x_i$ of size at most $2^{L+o(L)}$. Give the letters nonnegative weights and let $W_i(x)$ be the sum of the weights of letters carrying $x$. All $o(L)$ bounds below are uniform for fixed $m$. The acceptance test can use any subset of the words.

## 1. The projection hypothesis

Fix an integer $0<r\le m$. We require the following property for the vectors of labels of the accepted words.

* For each fixed integer combination of a fixed number of such vectors, consider the set of its possible values as the vectors vary. Fixing any $r$ coordinates of the combination leaves at most $2^{o(L)}$ possibilities for the full combination.

Here is a sufficient arithmetic hypothesis. Write $\gamma=\log_2 3$. Take integer exponents with $B_i=(i-1)L+o(L)$ and $\gamma t_i=iL+o(L)$ for $1\le i\le m$. If all accepted vectors satisfy
$$
          z+\sum_i 2^{B_i}3^{-t_i}x_i\equiv z_*\pmod {2^K},
          \qquad K=mL+o(L),\qquad |z|\le2^{rL+o(L)},                 \tag{1}
$$
with integer $z$ allowed to vary and a single fixed translate $z_*$, the property holds. One may assume $B_i\ge0$ and $K$ integral here. Congruences are in the ring of $2$-adic integers.

Indeed fix a combination and $r$ of its coordinates. If at least $2^{\eta L}$ different vectors were possible infinitely often for a fixed $\eta>0$, split the ranges of the remaining coordinates into $\lfloor 2^{\eta L/(2m)}\rfloor$ equal parts each. Subtract two distinct vectors in the same box. The common translate cancels, and on the at most $m-r$ nonzero coordinates the differences $d_i$ satisfy $|d_i|\le 2^{L-\Omega(L)}$. Write $T_i=2^{B_i}3^{-t_i}d_i$. The congruence for the difference has $|z|\le2^{rL+o(L)}$, with $z\ne0$ since the $2$-orders of the nonzero terms $T_i$ are distinct and below $K$.

Apply the rational Subspace Theorem to the vector of $z$ and the nonzero $T_i$, fixing their index set along a subsequence and clearing denominators by a power of three. Use coordinate forms at $\infty$ and $3$, and at $2$ replace the first coordinate by the sum of all coordinates. This is the usual $S$-adic version for integer vectors, with products of the absolute values at all three places. Clearing does not change that product. It is at most
$$
                        |z|2^{-K}\prod_i |d_i|\le2^{-\Omega(L)}.
$$
The height is at most $2^{O(L)}$, so along a subsequence there is a fixed nontrivial rational linear relation. This is impossible. In increasing index order the $3$-orders of the $T_i$ decrease with gaps $\Omega(L)$ and even the first one is below $-\Omega(L)$, whereas $z$ is integral. A unique term in any fixed relation has smallest order. This proves the property. This application is the same separation mechanism as in §2 of the earlier paper *A six-copy bound through spread 4096/729*.

## 2. One step

For a weight $W$ on the integers put
$$
             \mathcal D W(d)=\sum_x W(x)W(x-d).
$$
Take an even number $m$ of coordinates and $m/2<r\le m$. If $Z$ is the weight sum of accepted words, some law of label vectors $X$ on the support satisfies
$$
     \log Z\le H(X)+\sum_i\mathbb E\log W_i(X_i)=:\mathcal H(X,W).
$$
This follows by using the distribution proportional to accepted weight, then allowing all choices of letters with those labels. We may assume $Z>0$ and all sampled weights positive.

Bisect the coordinates into $A,B$. Write $X=(U,V)$ and sample $U'$ independently of $U$ with the same law conditional on $V$. Use the analogous construction for $V'$ conditional on $U$. Then
$$
   H(U,U')\ge H(U)+H(U\mid V),\qquad
   H(V,V')\ge H(V)+H(V\mid U).
$$
In particular the average of these two entropies is at least $H(X)$. On the first half put $D^A=U-U'$ and analogously define $D^B$. Set $P_i=\mathcal D W_i$. By conditioning on the differences and using the log-sum inequality on each pair of letters,
$$
          \mathcal H(X,W)\le
                \tfrac12\sum_{J=A,B}\mathcal H(D^J,P|_J).          \tag{2}
$$
For example $H(U,U'\mid D^A)$ plus the expected sum of both sets of log weights is bounded by $\sum_{i\in A}\mathbb E\log P_i(D^A_i)$.

Crucially the differences on each half have the projection property of §1 with
$$
                 m'=m/2,\qquad r'=r-m/2.
$$
Each extends by zeros on the other half to the difference of two accepted vectors. This remains true with fixed integer combinations, with twice as many original vectors. The zero coordinates supply $m/2$ of the required observations. This is why the coupling used the entire common complement.

## 3. Stopping, trimming, and repeating

Put $q=m'/r'$. Any $r'$ coordinates of $D^J$ determine it up to $2^{o(L)}$ choices. Average the resulting entropy bound over the $r'$-subsets. This and the one-variable log-sum inequality give
$$
    \mathcal H(D^J,P|_J)\le
     \frac1q\sum_{i\in J}\log\sum_d P_i(d)^q+o(L).
$$
Dividing (2) by $rL$ yields the one-step upper bound
$$
       \frac{\log Z}{rL}\le
        \frac1{(q+1)mL}\sum_i\log\sum_d P_i(d)^q+o(1).             \tag{3}
$$

Instead take a uniform random subset $S$ of $k\ge r'$ coordinates of $J$, so $a=m'/k\ge1$. Again the projection determines the omitted coordinates up to $2^{o(L)}$ possibilities. Thus
$$
       \mathcal H(D^J,P|_J)\le
             \mathbb E_S\mathcal H(D^J_S,P^a|_S)+o(L).             \tag{4}
$$
The projection property with parameter $r'$ persists on $S$. If $k$ is even and $r'>k/2$, use (2) again on this law. It does not matter whether the projected law is uniform.

In general choose a fixed list of rational numbers $q_1,\ldots,q_h\ge1$, with
$$
      a_j=\frac{q_j}{2}(1+1/q_{j+1})\ge1\quad(1\le j<h).
$$
Set $m_1=m$, $r_1=r=m(1+1/q_1)/2$, and $m_{j+1}=m_j/(2a_j)$, $r_{j+1}=r_j/(q_j+1)$. Take $m$ divisible enough that all $m_j$ are even integers and all $r_j$ integral. Then $r_j=m_j(1+1/q_j)/2$. With $P_{i,1}=\mathcal D W_i$, $P_{i,j+1}=\mathcal D(P_{i,j}^{a_j})$, iteration gives
$$
 \boxed{\displaystyle
      \frac{\log Z}{rL}\le
      \frac{\sum_{i=1}^m\log\sum_d P_{i,h}(d)^{q_h}}
           {mL\prod_{j=1}^h(q_j+1)}+o(1).}                         \tag{5}
$$
Indeed a step followed by a trim costs the factor $r_{j+1}/r_j=1/(q_j+1)$ after normalization. The averages of sums per coordinate give the original average by equal inclusion probability. At the last stage use (3).

This improves or matches the one-step estimate since Young's convolution inequality gives
$$
          \sum_d [\mathcal D(P^{a_j})(d)]^{q_{j+1}}
                      \le (\sum_d P(d)^{q_j})^{q_{j+1}+1}.
$$
There is no requirement on the letter alphabet or fold count. For example $q_1=q_2=3$ permits $m=24,r=16$. Each initial half has 12 pieces, the trim keeps 6, and one coordinate determines the three final differences up to subexponential ambiguity. The resulting moment uses 24 local letters.

## 4. A limitation of just these iterations

Suppose every coordinate has $2^{h_0 L+o(L)}$ unweighted letters with $h_0\le1$. On a single coordinate write $b_j=L^{-1}\log\sum_d P_{i,j}(d)$ and $c_j=L^{-1}\log P_{i,j}(0)$. Initially $b_1=2h_0+o(1)$ and $c_1\ge h_0+o(1)$. All supports have size at most $2^{L+o(L)}$, so
$$
 b_{j+1}\ge 2a_j b_j-2(a_j-1)+o(1),\qquad
 c_{j+1}\ge 2a_j c_j .
$$
Consequently the right hand side in (5) cannot beat both the first diagonal and the uniform-density lower bounds. Explicitly its leading value is at least
$$
         \frac{1}{q_1+1}
             \max\{q_1 h_0,\ 2q_1h_0-q_1+1\}+o(1).
$$
Indeed divide the displayed inequalities for $c_{j+1}$ by the appropriate product in (5) using $2a_j q_{j+1}=q_j(q_{j+1}+1)$. For the other term apply the same calculation to $q_{j+1} b_{j+1}-q_{j+1}+1$, using Jensen at the terminal sum. Minimizing over $q_1$ gives $h_0/(2-h_0)$. Thus beating the square-root threshold by (5) alone requires $h_0<2/3$. An unrestricted convergence proof would need additional structure beyond these moment bounds.
