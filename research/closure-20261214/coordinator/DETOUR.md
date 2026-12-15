# Four rows suffice where polynomial descent takes unbounded depth

**Proposed theorem with an exact finite check.** Mixed powers in [START §2](../START.md) can run into an arbitrarily large excursion caused by a term **already below the induction threshold**. For arbitrarily large $X$, there are $\gg X^{1/10}$ indices $x\asymp X$ with all of the following properties.

* The positive shortcut orbit from $x-1$ first drops below $x-1$ at step ten.
* Just four equation rows prove descent at x, using indices below $3x$.
* For an absolute $c>0$, **every nonzero** binary polynomial $P$ of degree at most $c\log x$ leaves an entry $\ge x$ in row x of $P(K)$. This holds both before and after the compression of [LEADING](../algebra/LEADING.md). The single-row iteration reaches an index $>x^{1+1/125}$ before any polynomial can succeed.

Thus the fixed-depth obstruction of START persists on a family with an easy ordinary proof, and even if one pays attention to the two equal preimage rows. The statement is about unrestricted iteration of K followed by polynomial cancellation. Pruning a term as soon as its index falls below x avoids the excursion here. In particular this does not rule out a polynomial depending on x, a masked iteration, or eventual nilpotence.

## 1. The family

Use a large integer h and set $R=18h$. Take
$$
 2^{20h-1}\le t<2^{20h},\qquad
 3^{10}t\equiv-9\pmod{2^R},\qquad
 2^{16}t\equiv191\pmod{243}.
$$
There are $\gg 2^{2h}$ choices by the Chinese remainder theorem. Define
$$
 \begin{gathered}
 z=2^{10}t,\qquad x=16(64z-29)/81,\qquad
 y=32z-14,\qquad a=24z-10,\qquad b=6z-2,\\
 q_0=(3^{10}t+1)/2,\qquad q_{i+1}+4=(9/8)(q_i+4)\quad (0\le i<h).
 \end{gathered}
$$
All of $x,y,z,a,q_i$ are $2\bmod6$, and $b$ is $4\bmod6$. Indeed $191=29+2\cdot81$, $t\equiv2\bmod3$, and $2^{R-1-3i}\mid q_i+4$. We have
$$
 z<b<x<a<q_0<y<q_1<\cdots<q_h,\qquad y<3x.
$$
For the nontrivial comparisons divide by z and use $q_0/z\to3^{10}/2048$. Since $(9/8)^{125}>2^{20}$, we have $q_h>x^{1+1/125}$ for large h. Take $X=2^{20h}$.

In the original positive shortcut orbit of $x-1$, four odd steps end at $64z-30$. The next six states are
$$
                  32z-15,\quad48z-22,\quad24z-11,\quad
                  36z-16,\quad18z-8,\quad9z-4.
$$
Only the last is below the start.

Identify rows with their supports, with addition by symmetric difference. We will verify
$$
 \begin{gathered}
 K(x)=\{y,z\},\qquad K(y)=\{a,b\},\qquad
 K(a)=K(b)=\varnothing,\qquad K(z)=\{q_0\},\\
 K(q_i)=\{q_{i+1}\}\quad(0\le i<h).                              \tag{1}
 \end{gathered}
$$
The complete list for powers at x is then
$$
 \{x\},\quad\{y,z\},\quad\{a,b,q_0\},\quad
 \{q_1\},\quad\ldots,\quad\{q_h\}.
$$
These are disjoint and every set has a high entry. Compression deletes b and fixes the other entries. Indeed $a,b\equiv6\bmod8$, so both have zero rows and b is deleted by the projection J of LEADING. In either convention the equation at x plus those at $y,a,b$ gives $h_x=h_z$. The b equation can be omitted in compressed coordinates, and even before compression if one leaves $h_b$ as a second lower term.

## 2. Stabilizing the rows by rational negative orbits

Write $S_-(s)=s/2$ at even s and $(3s-1)/2$ at odd s, also on rationals of odd denominator with parity determined by the numerator. The sets $P_j$ are the positive integers first reaching one with j even departures. If $m\in P_j$ then $m\le 2^j$, by reversing the path.

For input $w\in\{x,y,z\}$ the arguments N to be expanded are $(3/2)^i w$ for $1\le i\le v_2(w)$, respectively $4,1,10$ arguments. In each let $N_*$ denote the rational obtained by setting $t=-9/3^{10}$. Then
$$
                1-N\equiv 1-N_*=A/C\pmod{2^R}
$$
in lowest terms with odd denominator. The congruence follows because all powers of two in the denominators are absorbed by the displayed factors of $w$. There are fifteen fixed trajectories. For each, $0<A<2^{22}$, $C\le3^{11}$, and $S_-^{17}(A/C)\in\{5,7,10\}$, with all intermediate values positive. When $C=1$ the starting value is already on that cycle. These small checks and the table below are reproduced by [detour_check.py](detour_check.py).

For a grade $j\ge1$ test the unique $1\le m\le2^j$ with $m\equiv 1-N\bmod2^j$. Suppose $j\ge80$ and put $r=\min(j,R)$. For large h,
$$
                 m=A/C+2^r d/C
$$
with integer $d\ge0$. Equality with $A/C$ is impossible for a member of $P_j$. The first r parities agree with the reference trajectory. Writing e for its odd count, we have $e\ge 2\lfloor(r-17)/3\rfloor$. At r steps a member of $P_j$ would satisfy
$$
          3^e/C < S_-^r(m)= S_-^r(A/C)+3^e d/C
                                     \le 2^{j-r+e}.                  \tag{2}
$$
The last bound uses the remaining even departures, since $r\le j$. For $r=j$ this is impossible since $(3/2)^{42}>3^{11}$. For $r=R$ it requires $j\ge(1+\tfrac23\log_2(3/2))18h-O(1)$, whereas any contributing grade has $2^j<N=O(2^{20h})$. Indeed the child must be at least two.

For the remaining grades, the following are **all** matches. They can be checked by looping $1\le j<80$, taking $m=1+((AC^{-1}-1)\bmod 2^j)$ and running $S_-$ until reaching one or exceeding $2^{\text{remaining even budget}}$. Before reaching one all odd steps increase the input, so this test is finite and exact.

| Input $w$ | $i$ | $(j,m)$ |
|---|---|---|
| $x$ | 3 | $(2,3)$ |
| $x$ | 4 | $(1,2),(3,6),(6,30)$ |
| $y$ | 1 | $(1,2),(3,6),(5,22)$ |
| $z$ | 9 | $(2,3)$ |
| $z$ | 10 | $(1,2)$ |

Each match gives the child $(N+m-1)/2^j$. At x the first match and the grade-three match give odd indices prime to three. The others give y and z. At y the children are $a,b,3z/2$. The last has zero expansion since it is precisely the $i=1$ argument at z, with no matches. At z the first child is odd and prime to three, and the second is $q_0$. This proves the first line of (1).

## 3. The growing part

Write $q_i=4u$ with $u\equiv-1\bmod2^r$, $r=R-3-3i$. The arguments are $6u,9u$, so the reference values for m are 7 and 10 modulo $2^r$. Through grade r only $(2,3)$ and $(1,2)$ respectively can match, by the cycle. The first child $(3u+1)/2$ is odd and prime to three and the second $(9u+1)/2$ is $q_{i+1}$.

Above grade r, (2) with $C=1$ would require
$$
 j\ge(1+\tfrac23\log_2(3/2))15h-O(1)
       >(20+\log_2(9/8))h+O(1)\ge\log_2(9u)
$$
for all large h, using $i<h$ and the formula for $q_i$. This excludes all further matches and completes (1). The check script also verifies ten finite lifts directly using the original recurrence in [leading.py](../algebra/leading.py).
