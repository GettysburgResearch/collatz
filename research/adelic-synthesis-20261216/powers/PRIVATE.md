# Many independent simple-prime witnesses in every regular window

This is a conditional consequence of [Four flags](FOUR_FLAGS.md), hence of
the cited December 14 spectral inequality. The other steps here are
elementary. Every full prime power is allowed in the surrounding orbit.
The prime rows used in the final minor have **exactly** order one.

Use a fixed odd start $x$, its orbit $x_i$, accumulated division count
$t_i$ and unreduced prefix intercept $M_i$ as in that note. Assume
the odd values are all distinct. Fix an integer N tending to infinity,
and consider terminal dates $N\le i\le2N$. Write
$$
 h_i=\gcd(x,x_i),\qquad U_i=x_i/h_i,\quad V_i=M_i/h_i .
$$

**Claim.** In any interval J of $m=\lfloor\sqrt N/20\rfloor$ dates in
this range with $\max_J t_i-\min_J t_i\le4m$, form a matrix on the m
columns $(U_i,V_i)$ with rows of two types, $v_p(U_i)$ and $v_p(V_i)$
for primes $p>3$. Each column has a collection of private rows with
value one in that column and zero in every other column. The sum of
$\log p$ over those rows in that column exceeds $0.05N$. This remains
true after deleting any set of primes whose log product is at most
$0.01N$, if the final constant is reduced to $0.04$. In particular
one can remove all divisors of the launch.

Indeed (3) of Four flags gives $\log(P(U_i)P(V_i))>0.07N$ for all
sufficiently large N depending only on x. The two factors are coprime.
For $i<j$ write $M_{ij}$ for the intercept on dates i to j. Then
$$
 \gcd(U_i,U_j)\mid M_{ij},\qquad \gcd(V_i,V_j)\mid M_{ij}.
$$
For the first assertion use $2^{t_j-t_i}x_j=3^{j-i}x_i+M_{ij}$. For
the second use $M_j=3^{j-i} M_i+2^{t_i}M_{ij}$ and oddness.
The total loss deleting all repeated prime rows of a given column
is at most
$$
 2(m-1)\max_{i<j\text{ in }J}\log M_{ij}
 \le2m^2(\log3+4\log2)<0.02N,
$$
using the sum formula for the intercept. This proves the claim.

In particular this matrix contains an identity minor of size m over
**every** field, and the product of distinct primes used across the
window has log at least $0.025mN$, allowing for two row types.
Alternatively at least half the columns have at least $0.025N$ in
private rows of the same type. Those columns alone give a size
$\lceil m/2\rceil$ identity minor using only state rows or only
intercept rows. No conclusion about the type chosen in another window
is implicit. When $\log x_i=o(i)$ along the trajectory, the state
row mass is $o(N)$ on this range, so the full m-column identity minor
can be taken on intercepts for all large N.

Such windows always exist in positive proportion among the consecutive
disjoint m-date blocks in $[N,2N]$. Indeed
$t_{2N}\log2\le2N\log3+\log x+(1+\log(2N))/3$ by distinctness.
Thus at most $(\log3/(2\log2)+o(1))N/m$ of these blocks have variation
exceeding $4m$. For the complementary blocks this forces the stated
local minor, without a bound on their individual largest division.

This result only supplies witnesses. No bound on the supply of new prime
rows in consecutive windows follows from the size of the single launch.

## A larger real minor via a Gram matrix

Take $m=\lfloor N^{2/3}\rfloor$ and the same conditions on J, including
clock variation at most $4m$. Such windows again occur in positive
proportion. Let F have two types of rows as above, but with each
valuation **replaced** by the indicator that it equals one. Then
$$
                    \operatorname{rank}_{\mathbb R} F\gg N^{2/3}.
$$
In fact, multiply every row by $\sqrt{\log p}$ and normalize each
column to unit Euclidean length. In the resulting Gram matrix G,
$G_{ii}=1$ and for distinct i,j
$$
 0\le G_{ij}\le \frac{2m(\log3+4\log2)}{0.07N}.
$$
This is the same two-gcd bound, now used pairwise. By Cauchy–Schwarz
on the eigenvalues,
$$
 \operatorname{rank} F\ge\frac{(\operatorname{tr}G)^2}
    {\operatorname{tr}(G^2)}
 \ge\frac{m}{1+(m-1)(2m(\log3+4\log2)/(0.07N))^2}.
$$
The denominator is bounded. This argument controls real rank of
simple-prime indicators. It does not transfer a rank assertion through
the nonlinear operation of truncating valuations.
