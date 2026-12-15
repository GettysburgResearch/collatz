# The critical low levels are copies of a single negative tree

**PROPOSED theorem.** At any date in an escaping component, a small value of the width sum $D_i$ exposes the negative tree $P_j$ from [AFFINE](../coordinator/AFFINE.md) and [ATOMS](../global/ATOMS.md) inside the actual positive integers. One does **not** have to assume that an orbit follows the minimizing heights on an infinite tail, or even to the end of the current odd run.

Through the natural cutoff $\log_3(1/D_i)-O(1)$ the cardinality formula has an absolute error $O((9/8)^k)$ in level $k$. On a shorter initial range it gives all the integers exactly. In particular at maximal growth of the date minima there is a critical test on a density-one set of dates, equivalent to the negative-tree series in ATOMS. This equivalence does not establish a contradiction at maximal growth.

## 1. Definitions and result

Use $T(2x)=x,\ T(2x+1)=3x+2$ and [FLOOR](FLOOR.md) on an escaping component. Thus the date increases by one at every shortcut step and
$$
 P(x)=x\prod_{t\ge0,\ T^t x\ {\rm odd}}(1+1/(3T^t x)),\quad
 P_i=\min_{d(x)=i} P(x),\quad t_i=\log_3(2P_{i+1}/P_i)\in\{0,1\}.
$$
Write $S_{i,k}=\{x:d(x)=i,\ P(x)=3^kP_i\}$ and $N_{i,k}=|S_{i,k}|$. Every site has some integer level $k\ge0$. Put
$$
                     D_i=\sum_{h\ge i:\ t_h=0}P_i/P_h .
$$
As in [RIGID](RIGID.md), $P(x)>x+1$. We use the elementary bound [FLOOR (6)](FLOOR.md), including its estimate for $A_i=P_i\exp(-M_i)$ where $M_i$ is the largest remaining toll at the date. It gives
$$
               1<P(x)-x\le 3^k(1+D_i)
                              \qquad(x\in S_{i,k}).               \tag{1}
$$
Indeed $x\ge3^k A_i$ and $P_i-A_i\le1+D_i$. This input applies to an arbitrary escape and $D_i$ is finite. It is positive because an infinite tail of ones would force an all-odd trajectory from a minimizer.

Use $P_j(L)$ for the **set** of first arrivals at 1 on the negative-magnitude map $S_-(2x)=x,\ S_-(2x+1)=3x+1$, with exactly $j$ even steps in time at most $L$. As in [BRANCH](BRANCH.md), put $P_j(\infty)=P_j$ when referring to this tree. To avoid confusion with the date height, write $\mathcal P_j=P_j(\infty)$ below.

Fix $i$ with $D_i<1$. By (1) the least corrected height is attained by a unique $u$ on this date. Put
$$
 U=u+1,\quad L=\min\{l\ge0:t_{i+l}=0\},\qquad
 B_i=\{b\ge0:3^b U-1\in S_{i,b}\}.
$$
The set $B_i$ is finite and contains zero. It allows multiple shifts of the same negative tree. For **every** $k\ge0$ satisfying $3^k D_i\le1$, the following is a disjoint decomposition:
$$
\begin{split}
 S_{i,k}&=
  \bigsqcup_{b\in B_i,\ b\le k}
       \{3^kU-m:\ m\in P_{k-b}(L)\}\ \sqcup\ E_{i,k},\\
 E_{i,k}&\subset
       \{3^kU-m:\ 1\le m\le C(9/8)^k 3^kD_i\}.                     \tag{2}
\end{split}
$$
The constant $C$ is absolute. Every $m$ in the residual set has avoided first arrival at 1 through time $L$. For an absolute $0<c<1$, throughout the range $3^kD_i\le c$ all $P_{k-b}(L)$ can be replaced by $\mathcal P_{k-b}$. In particular
$$
 \boxed{\quad
 N_{i,k}=\sum_{b\in B_i,\ b\le k}|\mathcal P_{k-b}|
                            +O((9/8)^k 3^kD_i)
                    \qquad(3^kD_i\le c).
       \quad}                                                      \tag{3}
$$
The error vanishes entirely when $(3/2)^{3k}D_i$ is sufficiently small.

On a tail satisfying the spacing in RIGID, [BRANCH (5)](BRANCH.md) gives the two shifts 0 and 1 with no residual terms for long enough runs. Here the structure can hold even in a stretch of changing minimizers like [SHADOW](SHADOW.md).

## 2. The exact shifts

We have $P_i>U$ and $P_i-U\le D_i$. For a fixed date $i$ and any $\eta>0$, only finitely many sites at that date have remaining toll $\log(P(x)/x)\ge\eta$. Indeed the uniform simple-path estimate in [RAYS](RAYS.md) makes the sum of reciprocal costs above a large cutoff arbitrarily small. A path of such cost must hit a site below that cutoff. The fixed date restricts the time to each such site, hence leaves finitely many origins. For $b\in B_i$ the toll is at least $\log(P_i/U)>0$, proving finiteness.

The minimizer $u$ is forced to take $L$ successive odd steps since each $t=1$ forces every minimum to be odd and remain at level zero. Thus $2^L\mid U$ and
$$
             D_i=(2/3)^L D_{i+L},\qquad D_{i+L}\ge1 .             \tag{4}
$$
For $x\in S_{i,k}$ we have $x+1<3^k P_i\le3^kU+1$, so write $x=3^kU-m$ with $m\ge1$. Through the first $L$ departures its parities agree with those of $m$ under $S_-$, because $x\equiv-m\bmod2^L$. At time $s\le L$, with $e_s$ the even count of this negative path, the exact formula is
$$
              T^s x=3^{k-e_s}(3/2)^s U-S_-^s m,
                 \qquad k(T^s x)=k-e_s\ge0 .                      \tag{5}
$$
The second identity follows from the level changes of FLOOR, since the minimum bits are ones.

If $S_-^s m=1$ at first arrival $s\le L$, put $b=k-e_s$. The integer $3^bU-1$ follows $s$ odd steps and reaches exactly the point in (5), so is on date $i$ at level $b$. Conversely take such a $b$ and any $m\in P_{k-b}(L)$. The integer $3^kU-m$ is positive since $m\le2^{k-b}$ by reversing the path. Equation (5) gives the required synchronous merger, hence date and level. Distinct $b$ use disjoint negative sets because the first arrival fixes its even count. This proves the decomposition except for the bound on the residual terms.

## 3. Controlling even long periodic delays on the negative side

For any $m$ which has not reached 1 by time $L$, write $e=e_L$ for its even count. We claim
$$
       S_-^L m\ \gg\ (3/2)^L 3^{-e}m\,(8/9)^e .                 \tag{6}
$$
For a simple segment the multiplicative correction
$\prod_{t<L,\ S_-^t m\ {\rm odd}}(1-1/(3 S_-^t m))$ is bounded below by an absolute positive constant. As in BRANCH, this follows from the elementary simple-path packing of RAYS with the negative sign. If a repetition occurs, remove complete laps of its cycle, leaving a simple segment of departures. On a negative cycle other than 1 there are at most two odd steps per even step. To see this, direct iteration through 6 gives only 1 and the cycle $5,7,10$ as cycles with such a small member. For a cycle with minimum at least 7, each odd multiplier is at least $10/7>\sqrt2$ while every even multiplier is $1/2$. Periodicity gives the stated bound. No classification of larger negative cycles is being used.

Each removed lap with $q$ odd and $r$ even steps therefore had multiplicative correction
$$
                     2^r(2/3)^q\ge(8/9)^r .
$$
This proves (6). For a residual term in (2), apply (1) at time $L$ in (5). In detail,
$$
 S_-^L m\ \le\ P(T^Lx)-T^Lx
       \ \le\ 3^{k-e}(1+D_{i+L})
       \ \le\ 2\cdot3^{k-e}D_{i+L}.
$$
The first inequality uses $P_{i+L}=(3/2)^L P_i>(3/2)^L U$. Combining with (4), (6) and $e\le k$ gives
$$
                       m\ll(9/8)^k3^kD_i ,
$$
as required. Moreover before first hit a trajectory in $\mathcal P_j$ is simple. Its product lower bound without the lap factor gives first hit time at most $j\log_{3/2}3+O(1)$ by evaluating at 1. Thus $3^kD_i\le c$ ensures that $L$ in (4) suffices for every $j\le k$, for small enough absolute $c$. This proves (3).

There is some extra information at this cutoff. Make $c$ small enough that a simple negative segment through $L$ would give $m<1$ by the same calculation without the lap factor. Every residual term must now have encountered a negative cycle by date $L$. More generally let $\alpha\ge\log_{3/2}3$. Whenever $(3/2)^{\alpha k}D_i$ is sufficiently small, each residual term uses a cycle with
$$
                  \frac{\text{period}}{\text{even count}}>\alpha .
$$
Indeed for any smaller or equal ratio the loss per lap in (6) is bounded by a factor $((3/2)^\alpha/3)^r$ in the upper bound for $m$. This would imply $m\ll(3/2)^{\alpha k}D_i$. For each $\alpha>\log_{3/2}3$ the list of possible cycles is finite since their minima must be less than
$$
                         (3-2\cdot 2^{1/(\alpha-1)})^{-1}
$$
by the odd multiplier at the minimum. The argument still leaves the negative cycle of 5 possible until the cutoff $\alpha=3$.

## 4. The critical boundary

For $D_i\le c$ take $K_i=\lfloor\log_3(c/D_i)\rfloor$. For any $K\le K_i$, put
$$
         F_i(K)=\sum_{k=0}^K (2/3)^k N_{i,k},\qquad
         F_-(K)=\sum_{k=0}^K (2/3)^k|\mathcal P_k|.
$$
Then
$$
 F_i(K)=\sum_{b\in B_i,\ b\le K}(2/3)^bF_-(K-b)+O((3/4)^{K_i}),
 \qquad F_-(K)\le F_i(K)\le3F_-(K)+O((3/4)^{K_i}).                \tag{7}
$$
Indeed the total residual is at most a constant times $D_i\sum_{k\le K}(9/4)^k$. Each estimate is uniform over all components and dates. Thus along any dates with $D_i\to0$ the truncated positive mass $F_i(K_i)$ is bounded exactly when the critical negative-tree series converges. By [ATOMS (1)–(2)](../global/ATOMS.md), this is also exactly the alternative allowing a finite fixed measure with an atom for the trit operator at $p=1/3$.

The cutoff is the scale of the natural critical power $\sigma_*=\log_3(3/2)$. In fact the contribution of the levels through $K$ to $\sum_{d(x)=i}(P_i/P(x))^{\sigma_*}$ is precisely $F_i(K)$. With the additional source-qualified estimate [ATOMS (5)](../global/ATOMS.md) and its dependencies, (3) gives
$$
             N_{i,k}=(3/2)^{k+o(k)}\qquad(k\to\infty,\ k\le K_i)
$$
uniformly. In contrast to a fixed-date asymptotic, both date and component may vary here.

## 5. Maximal growth gives almost every sufficiently late date

Suppose
$$
             A=\liminf_{i\to\infty}(\log_2 P_i)/i=\log_2(3/2).
$$
Then the number of zeros of $t$ through date $n$ is $o(n)$ by $P_{i+1}=3^{t_i}P_i/2$. We claim that $D_i\to0$ in natural density. For fixed small $\epsilon>0$, apart from $o(n)$ starts $i\in[0,n)$, **every** prefix of length $r\ge1$ from $i$ has at most $\epsilon r$ zeros. In fact no violating interval can have length greater than $n$ for $n$ large, by zero density on the initial segments through its far endpoint. Among the bad starts choose the first and a violating interval there, remove all starts covered by it and repeat from the next bad start. The intervals are disjoint, lie in $[0,2n)$ and have total length at most $1/\epsilon$ times the number of zeros there. This proves the assertion.

At all other starts there is no zero in the first $\lceil1/\epsilon\rceil-1$ positions and
$$
            P_i/P_{i+r}\le ((2/3)3^\epsilon)^r\qquad(r\ge0).
$$
Thus $D_i$ is bounded by a geometric tail tending to zero as $\epsilon\downarrow0$. This proves the claim and makes (7) applicable with $K_i\to\infty$ in density. If the negative-tree series diverges, $F_i(K_i)$ must also tend to infinity in density. We have no finite upper bound contradicting that conclusion. In particular (7) places no bound on the total contribution of levels **above** the cutoff.

[check_stack.py](check_stack.py) tests finite versions of the decomposition, including the possible extra shifts and the negative-cycle correction.

