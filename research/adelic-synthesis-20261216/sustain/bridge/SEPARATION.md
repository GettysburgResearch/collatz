# A quantitative separation bound for the modular label tensor

**PROPOSED, under exactly the inputs of [Superlinear](../renewal/SUPERLINEAR.md).** The first two sections concern continuous martingales and need no arithmetic input. They give an explicit error threshold as a function of the allowed coefficient cost. The height from which it applies still depends on that cost and the asymptotic input estimates.

## 1. A product with changing groups

Let $Z_1,\ldots,Z_k$ be continuous martingales from zero in a common filtration on $[0,b]$, with $b=1/2$ and $k\ge2$. Assume the conclusions of [Superlinear (5)](../renewal/SUPERLINEAR.md),
$$
 \begin{gathered}
 d\langle Z_i\rangle_t=dt,\qquad
 d\langle Z_i,Z_j\rangle_t=\mathbf1_{\{Z_i(t)=Z_j(t)\}}\,dt
                   \quad(i\ne j),\\
 \int_0^b\mathbf1_{\{Z_i(t)\ne Z_j(t)\}}\,dt\ge1/4
                \quad\text{almost surely for every }i\ne j .
 \end{gathered}                                                    \tag{1}
$$
Put
$$
     P=\binom k2,\qquad \gamma=10^{-3}k^{-3},\qquad
     \rho_k=(3000 k^4)^{-k(k-1)} .
$$
We claim
$$
     \boxed{\quad
       \Pr\{Z_i(t)\ne Z_j(t)\text{ for all }i\ne j
                       \text{ and all }3/8\le t\le1/2\}
                                      \ \ge\ \rho_k/2 .\quad}    \tag{2}
$$

Initially put all indices in one group. Split a group into two when an adjacent gap in the sorted list of its positions reaches $\gamma$, separating the indices on the two sides of that gap. Use the same rule immediately if more than one split is possible, with any deterministic tie convention. Keep the groups ordered from left to right and kill the construction at the first equality between distinct groups, giving killing priority in case of a tie of stopping rules. These are stopping times by continuity, and there are at most $k-1$ splits. Without killing, the distances between any two indices already in distinct groups stay positive.

Use the product
$$
          V=\gamma^{\#\{\text{pairs still in one group}\}}
                  \prod_{i,j:\,\mathrm{group}(i)<\mathrm{group}(j)}
                              (Z_j-Z_i) ,
$$
set permanently to zero on killing. A split can only increase V since each new cross distance is at least $\gamma$. At killing the product already vanishes. We show it is a submartingale.

Between changes of groups consider the polynomial V in the coordinates $z_i$. In its open ordered domain
$$
           \frac{\partial_i V}{V}
              =\sum_{j\text{ outside the group of }i}\frac1{z_i-z_j}.
$$
For the diagonal part of the second-order operator, $\sum_i\partial_i^2V/(2V)$ sums
$1/((z_i-z_j)(z_i-z_l))$ over i and unordered pairs j,l outside its group. A triple in three different groups contributes zero by adding its three fractions over a common denominator. A triple with two members in one group has just one term. Its two denominator factors have the same sign, giving a positive contribution. A triple wholly inside one group gives none. For the cross bracket terms in (1), only equal coordinates in the same group matter before killing. At their equality
$$
              \partial_i\partial_j V/V
                             =(\partial_i V/V)^2\ge0 ,
$$
since their two lists of outside coordinates coincide and no factor involves both. This proves nonnegative drift by Itô's formula. The calculation with quotients is used only at positive distances. The product and its derivatives are polynomials for each fixed grouping. Localization can be removed by the finite moments of the individual Brownian suprema and the finite number of possible groupings and splits.

At b write $M=\max_i|Z_i(b)|$. Each coordinate is normal of variance $1/2$ by (1). The union moment bound gives
$$
 \|M\|_{2P}\le
       k^{1/(2P)}\big(2^{-P}(2P-1)!!\big)^{1/(2P)}
                      \le\sqrt{2P}\le k .
$$
Here $k^{1/(2P)}\le\sqrt2$ for $k\ge2$. Since $V_b\le(1+2M)^P$, the submartingale inequality and Cauchy–Schwarz give
$$
 \Pr(\text{no killing through }b)
        \ge \frac{(\mathbb E V_b)^2}{\mathbb E V_b^2}
        \ge\left(\frac{\gamma}{3k}\right)^{2P}
        =\rho_k .                                                \tag{3}
$$

## 2. The unsplit pairs

If a pair is still in one group at $3/8$ without prior killing, its distance has remained at most $k\gamma$ throughout $[0,3/8]$. Indeed an unsplit group cannot have any interior adjacent gap greater than $\gamma$, and the partitions only refine. On the other hand (1) implies
$$
        \langle Z_i-Z_j\rangle_{3/8}
         =2\int_0^{3/8}\mathbf1_{\{Z_i(t)\ne Z_j(t)\}}\,dt
         \ge 1/4 .
$$
The continuous martingale time-change theorem applied to the difference thus bounds the probability of such a pair by the chance that a standard Brownian motion stays in $[-k\gamma,k\gamma]$ until time $1/4$. One may extend the difference after b by independent Brownian increments to have unbounded bracket. Test increments at spacing $4(k\gamma)^2$ on the Brownian clock. Each has to be at most $2k\gamma$ in absolute value, of probability at most $\sqrt{2/\pi}<4/5$. The union over pairs costs at most
$$
          P(4/5)^{\lfloor 1/(16 k^2\gamma^2)\rfloor}
                         \le \rho_k/2 .
$$
For example the exponent is $62500k^4$, and $\log(3000k^4)\le 9+4k$ for $k\ge2$. On the remaining part of (3) all pairs are in distinct groups by $3/8$ and stay separate to b. This proves (2).

## 3. Failure of an arbitrary one-coordinate relation

Let p be the mean of the Boolean label in Superlinear, and put $v=p(1-p)>0$. In [Superlinear (7)](../renewal/SUPERLINEAR.md) one may take the explicit constant
$$
                    \boxed{\quad \epsilon_{f,k}=v\rho_k^2/128
                                      \quad(k\ge2).\quad}        \tag{4}
$$
This includes the cyclic variant. The only change to that proof is to keep the size of a near-zero set of the limiting failure probability Q.

Indeed for two position tuples $w,w'$ differing just at the first coordinate, [Superlinear (9)](../renewal/SUPERLINEAR.md) and admissibility give
$$
        Q(w)+Q(w')\ge 2v\operatorname{erf}(|w_1-w_1'|/\sqrt2)
                   \ge v\min(1,|w_1-w_1'|) .
$$
The last inequality follows by concavity up to one and $\operatorname{erf}(1/\sqrt2)>1/2$. For $0<\eta<v/2$, every first-coordinate section of $\{Q\le\eta\}$ thus has length at most $2\eta/v$. Starting at time $3/8$ continue all coordinates to their first mutual contact, and after contact switch to fresh independent Brownian increments, switching immediately if already tied. Conditional on the initial vector at $3/8$ the resulting terminal vector has independent normal coordinates of variance $1/8$ and the corresponding initial means. This is the identity-bracket argument of Superlinear §3. The first coordinate has density bounded by two even after conditioning also on the other terminal coordinates of this extension. The resulting probability of $Q\le\eta$ is at most $4\eta/v$.

On the separated event in (2) the extended and original vectors coincide at b. With $\eta=v\rho_k/16$, the original probability of $Q>\eta$ is at least $\rho_k/4$. Thus $\mathbb E Q(Z(b))\ge v\rho_k^2/64$ in every limit used in Superlinear. The factor two of slack in (4) accommodates the asymptotic errors, including the cyclic seam. This proof does not assume a product law conditional on the separated event itself.

## 4. An explicit error threshold for each information budget

Use the tensor $A(i,j,k)=f(X+[i+j+k]_X)$ from Superlinear and an arbitrary residue modulus $m\ge2$. Fix $C>0$. Put
$$
                  t=\lceil 5C+6\rceil,\qquad k_*=4t^2 .
$$
For all sufficiently large integers X, every approximation by r slices with $r\log_2 m\le C\log_2 X$ has error fraction
$$
       \boxed{\qquad
            e\ \ge\ \frac{p(1-p)}{4096\,t^2}
                         (3000 k_*^4)^{-2k_*(k_*-1)} .
         \qquad}                                                 \tag{5}
$$
In particular the error threshold can be taken to be $p(1-p)\exp[-O((1+C)^4\log(2+C))]$ with absolute implied constant.

In the first selection of [Superlinear §5](../renewal/SUPERLINEAR.md) use matrix error threshold $3e$ on the k indices. Use the second threshold $16te$ on the rows i after the first cancellation. At least two thirds of indices and then at least five eighths of rows qualify, since the first combined error is at most $6te$. These proportions still give the needed blocks. The final error is now at most $32t^2 e$, and must be at least (4) with $k_*$ since $\rho_k$ decreases. This gives (5), with no changes to the combinatorial exclusions. If $e=0$ every index and row is good and the same contradiction applies.

The constants here refer to each **fixed** C. The proof does not provide a growth rate in X for C, since the conditional count law and the limit comparison for the lower labels were used at each fixed number of arms.

