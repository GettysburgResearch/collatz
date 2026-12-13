# Two determinant bounds for rational rows of the Cartier tower

**PROPOSED written theorem.** The argument uses integer determinants at the real place and at 2 and 3. No lower estimate for a linear form in logarithms is needed.

The larger one-factor space in [the tower](CARTIER_TOWER.md) includes $X^k y_j\,dX/X$ for $k$ not divisible by $3^j$. Here is a uniform upper bound for its Cartier lifetime. On the integer subspace the elementary telescoping estimate is stronger, so this result does not supply the lower bound required by the Collatz criterion.

For $N\ge1$ let
$$
 \mathcal V_N=\operatorname{span}_{\mathbb F_2}\{X^k y_j\,dX/X:
        1\le k\le3^N,\quad 0\le j\le N\}.
$$
This space is Cartier-stable by the rule below. It lies in the holomorphic differentials of level $N+2$. Write $\tau(N)$ for the least $t$ with $C^t\mathcal V_N=0$.

**Theorem.** As $N\to\infty$,
$$
      \tau(N)\ll N^2\frac{\log\log\log N}{\log\log N}.             \tag{1}
$$
The implied constant and onset are effective. In particular the bound is subquadratic uniformly over every initial numerator and denominator in the indicated ranges. A quantitative finite version is given in (6).

## The odd numerators

At $(j,k)$ with $k$ even, $C$ keeps $j$ and halves $k$. With $k$ odd and $j>0$ it sends
$$
                  (j,k)\longmapsto(j-1,(k+3^{j-1})/2);
$$
at $j=0$, odd $k$ kills the form. This follows by substituting $y_j=y_j^2+X^{3^{j-1}}y_{j-1}^2$. In the coordinate $k/3^j$, this is the ordinary parity rule on odd-denominator rationals until level zero. The numerator never exceeds $3^N$.

For an initial level $J\le N$, write $p_j$ for the first odd numerator at level $j$, $0\le j\le J$, and $d_j$ for the number of dates from that odd numerator to the next. In decreasing order of level,
$$
       p_j=2^{d_j}p_{j-1}-3^{j-1},\qquad
       1\le d_j\le 2N\quad(1\le j\le J).                         \tag{2}
$$
The estimate follows from $2^{d_j}\le 3^N+3^{N-1}\le4^N$. There are fewer than $2N$ initial halvings and one final killing date.

Put $r=\min(J,v_3(p_J))$. For $j>r$ we have $v_3(p_j)=r$ by (2). For $j\le r$, $u_j=p_j/3^j$ is a positive odd integer. Therefore
$$
        \sum_{j=1}^r d_j=\log_2(u_r/u_0)+
                      \sum_{j=1}^r\log_2(3+1/u_j)\le4N.
$$
Charge also $d_{r+1}$, if present, at cost at most $2N$. It remains to handle $P_a=p_{r+a}/3^r$ for $1\le a\le J-r$. All of these are positive integers prime to three, at most $2^{2N}$. Put $g_i=d_{r+i}$ for $i\ge2$ in this range, so that
$$
                         P_i=2^{g_i}P_{i-1}-3^{i-1}.
$$

## Long blocks force a rational dependence

Fix an integer $L\ge1$ with $(L+1)!\le2^N$. For a block of $L$ gaps starting just after $a\ge1$ and ending at $a+L\le J-r$, write
$$
 E=E(a)=\sum_{i=1}^L g_{a+i},\qquad
 s_i=s_i(a)=\sum_{l=i+1}^L g_{a+l},\qquad
           2^E P_a=P_{a+L}+3^a\sum_{i=1}^L 3^{i-1}2^{s_i}.       \tag{3}
$$
Call the block long if $E\ge5N$. We count all such starts, allowing overlaps.

Partition by the values of $E,s_1,\dots,s_L$ into half-open boxes of side $N/(4L)$. Each coordinate lies in $[0,2NL]$, so there are at most $(12L^2)^{L+1}$ boxes. Work in any one nonempty box. Regard $a$ as the row index. In the matrix with columns
$$
               V=(2^E P_a)_a,\qquad W_i=(3^a 2^{s_i})_a
$$
let $W_i$ for $i$ in some set $I$ be a basis for the $W$ columns over $\mathbb Q$, and put $m=|I|$. Then
$$
                         V\in\operatorname{span}_{\mathbb Q}\{W_i:i\in I\}.   \tag{4}
$$
Indeed take any $m+1$ rows and compute the determinant with columns $V$ and this basis. In these rows it is divisible by
$$
                 2^{\min E+\sum_{i\in I}\min s_i}\,
                    3^{\sum a-\max a}.
$$
The power of two comes from the columns. In any term of the determinant, all but one row supply a factor $3^a$. By (3) we may replace $V$ by $(P_{a+L})_a$ in computing its real size. This gives the upper bound
$$
    (m+1)!\,2^{2N+\sum_{i\in I}\max s_i}\,3^{\sum a-\min a}.
$$
The upper bound divided by the divisor is at most
$$
                    (L+1)!\,2^{2N+N/4-5N}\,3^N<1.
$$
This proves (4), including the case in which there are too few rows for such a minor.

## A second determinant lowers the rank

Let $A$ be any nonempty subset of the rows of one box, $M=|A|$. Let $m$ be the rank on $A$ of the $W$ columns, and take a basis indexed by $I$ again. Since (4) persists on restriction, some primitive integer relation with $c_0\ne0$ has the form
$$
                  c_0 2^E P_a=3^a\sum_{i\in I} c_i 2^{s_i}
                      \qquad (a\in A).
$$
In particular $v_3(c_0)\ge\max A$ since $3\nmid P_a$. Some $c_i$ is prime to three by primitivity. On each row with $a\le\max A-M/2$ we obtain
$$
                    3^{\lceil M/2\rceil}\mid \sum_{i\in I} c_i 2^{s_i}.   \tag{5}
$$

Suppose $M\ge M_*=4\lceil\log_2((L+1)!)\rceil+4$. At least $M/3$ rows fulfill (5), since the indices are distinct integers. Partition these by the $m$ coordinates $s_i$, $i\in I$, into boxes of side $M/(4L)$. There are at most $(12L^2N/M)^m$ boxes. In each one all $m$-row minors with columns $2^{s_i}$ vanish. To check this, replace a column with $3\nmid c_i$ by the sum in (5). Its determinant is the old determinant times $c_i$, so the old determinant is divisible by $3^{\lceil M/2\rceil}$. Divide also by $2^{\sum\min s_i}$, coprime to three. Its remaining absolute value is at most
$$
                        m!\,2^{M/4}<3^{M/2}.
$$
Thus the rank of the entire $W$ matrix on each new box is strictly less than $m$. Choosing a largest box leaves at least $M/(3(12L^2 N/M)^L)$ rows.

## Finite bound

Put
$$
                 B=36L^2,\qquad d=L+1,\qquad
                 A_L=(12L^2)^{L+1} B^2 .
$$
A rank reduction above changes the fraction $z=M/N$ to some $z'\ge (z/B)^d$. Each nonempty original box has positive rank at most $L$. It cannot sustain $L$ reductions. Thus from any initial fraction $z_0$ there is a stage $i<L$ at which $z_i<M_*/N$, whereas iteration gives
$$
                   z_i\ge z_0^{d^i} B^{-d-d^2-\cdots-d^i}
                          \ge (z_0/B^2)^{d^i}.
$$
This bounds the total number of long starts by $A_L N (M_*/N)^{1/d^L}$, with the trivial interpretation when $M_*>N$.

Partition the gaps $g_i$ into disjoint full blocks of length $L$ and one remainder. Short blocks cost at most $5N^2/L$ altogether. The remainder costs at most $2LN$. Each long block costs at most $2LN$. Together with the integer segment and endpoint costs this gives
$$
 \boxed{\quad \tau(N)\le 8N+1+2LN+5N^2/L+
                   2L A_L N^2(M_*/N)^{1/(L+1)^L}.\quad}          \tag{6}
$$
For example, take $L=\left\lfloor\log\log N/(3\log\log\log N)\right\rfloor$ once sufficiently large. Then $(L+1)^L\le\sqrt{\log N}$, $\log A_L=O(\log\log N)$, and the last term in (6) is $o(N^2/L)$. This proves (1).
