# A finite trace just above the integer diagonal

**PROPOSED.** All inputs to §§1–4 are elementary. We use no density theorem for Collatz, no stopping-time bound and no convergence conjecture. Universal convergence is equivalent to (5). The upper bound in (5) is **OPEN**. [Sources](ROUTES.md) records the earlier stationary version of the test, inverse word coding and signed periodic kernels.

## 1. Real and ternary conditions on the same word

Write $T(x)=(3^e x+e)/2$ for the shortcut map, $e=x\bmod 2$. Use $n\ge1$, $N=2^n$ and all binary words $w=(e_0,\ldots,e_{n-1})$, in chronological order. Put
$$
 j_i=\sum_{a<i}e_a,\quad P=3^{j_n},\quad
 D=\sum_{i<n} e_i 2^i 3^{j_n-j_{i+1}},\qquad
 A=P/N,\quad B=D/N,\quad V=D/P .
$$
All five quantities depend on the word. Its real map is $r\mapsto Ar+B$. In the ring modulo $P$, $B$ means $D$ times the inverse of $N$. The all-zero word has $P=1$ with a vacuous congruence.

Take a **fair** word and an independent real input $R$ with density $\mathbf1_{r\ge1}/r^2$. At the integers $y\ge1$ satisfying $y\equiv B\bmod P$, sample the conditional output density a distance $\eta y$ **above** $y$, with $\eta>0$. Use $q=\eta/(1+\eta)$ and set
$$
 H_n(q)=(1+\eta)^2\,\mathbf E_w\,
   P\sum_{\substack{y\ge1\\Ny\equiv D\pmod P}}
             f_{AR+B\mid w}((1+\eta)y).
$$
The multiplier $P$ is the reciprocal of the proportion of permitted integers at this word. In particular one does not impose a fixed number of trits independently of the word. This changes both the coordinate precision and the real perturbation in the stationary test of PR 238.

**Exact formula.** Let $V_n(x)$ mean $V$ of the actual length-$n$ parities of $x$. Then
$$
 \boxed{\qquad H_n(q)=\sum_{x\ge1}\frac1{(x+q V_n(x))^2}.\qquad}       \tag{1}
$$
Indeed, $T^n x=(P x+D)/N$ on the word. The map from words to residues
$$
              r_w=[-D/P]_N\in\{0,\ldots,N-1\}
$$
is bijective. If $2^n\mid P x+D$, reduction modulo two forces the initial parity, and stripping that step gives the length-$(n-1)$ assertion at $T x$. Conversely the actual iterates are integers. This also proves the claims for signed starts. For each retained $y$, $x=(Ny-D)/P$ is integral and realizes the word. Since nonpositive integers stay nonpositive, $x>0$. Each positive $x$ occurs exactly once. The density argument in input coordinates is
$$
 ((1+\eta)y-B)/A=(1+\eta)(x+qV_n(x))>1.
$$
The factor $1/A$ of the density cancels $P/N$. All summands are nonnegative. These are pointwise evaluations in the continuous part of the displayed density.

## 2. Exponential separation

Write $\tau(x)$ for the first visit to 1, including time zero, with value $\infty$ on misses. Let $E=\{x\ge1:\tau(x)=\infty\}$, and set $\nu=\log(2/\sqrt3)>0$, with natural logarithms. The product identity is
$$
 U_n(x)=1+V_n(x)/x
       =\frac{2^n T^n x}{3^{j_n}x}
       =\prod_{0\le i<n,\ T^ix\ {\rm odd}}
                     \left(1+\frac1{3T^i x}\right).               \tag{2}
$$
Before hitting 1 all odd inputs are at least 3. Thus $U_n(x)\le(10/9)^n$ if $\tau(x)\ge n$. After a hit the additional factors include $4/3$ once in every two steps. Hence $U_n(x)\ge(4/3)^{\lfloor(n-\tau(x))/2\rfloor}$ when $\tau(x)\le n$.

Take
$$
                q_n=(8/9)^n,\qquad z_n(x)=x+q_n V_n(x).
$$
The same asymptotic conclusions hold for $q_n=\rho^n$ whenever $\sqrt3/2<\rho<9/10$. For $x\in E$, $x\le z_n(x)\le x(1+(80/81)^n)$, while for each fixed $x\notin E$, $z_n(x)\to+\infty$. Both alternatives follow directly from (2). In particular no positive lower bound on the growth rate of an escaping orbit is required. By dominated convergence,
$$
 \boxed{\qquad H_n(q_n)\longrightarrow M=\sum_{x\in E}x^{-2} .\qquad} \tag{3}
$$
This includes any additional cycles. If the least failure is $m$, then $M\ge 4/(3m^2)$ by including $2^i m$ for every $i\ge0$.

## 3. Two completely finite forms

The rational form and the signed periodic form use exactly the same displaced residues. Define
$$
 \begin{split}
 D_n^+&=\sum_{w\ne 0^n}(r_w+q_n V(w))^{-2},\\
 J_n&=\frac{\pi^2}{3N^2}
        +\frac{\pi^2}{N^2}\sum_{w\ne 0^n}
                  \csc^2\!\left(\pi\,\frac{r_w+q_n V(w)}N\right).
 \end{split}                                                        \tag{4}
$$
Then $0\le H_n(q_n)-D_n^+\le1/(N-1)$ by (1). The symmetric sum $J_n$ equals (1) extended to all $x\in\mathbb Z\setminus\{0\}$. Indeed $V_n$ is $N$-periodic. On each nonzero residue class use
$\sum_{\ell\in\mathbb Z}(u+\ell)^{-2}=\pi^2\csc^2(\pi u)$ from the classical partial fractions of cotangent. The nonzero multiples of $N$ supply the first term. For every $x<0$, $T^n x<0$, so $0\le V_n(x)<|x|$. Consequently
$$
 0\le J_n-H_n(q_n)-\frac{\pi^2}6
       \le\frac{\pi^2}6\big((1-q_n)^{-2}-1\big).
$$
In particular removing the negative integers by a magnitude estimate alone would leave an error at least $\pi^2/6$. Together,
$$
 \boxed{\quad
 \text{every positive start reaches 1}
 \iff\liminf_n J_n\le\pi^2/6
 \iff\liminf_n D_n^+=0 .\quad}                                      \tag{5}
$$
Both limits exist without assuming the conjecture. Equivalently the minimum of $r_w+q_n V(w)$ over nonzero words is unbounded as $n\to\infty$. To see sufficiency, one failure bounds the minimum for every sufficiently large $n$. Conversely under universal convergence, for each fixed bound $b$ only the finitely many representatives $r_w\le b$ need to move past $b$, and each does so eventually. More precisely, if $m$ is the least failure then this minimum tends to $m$.

[Trace.lean](Trace.lean) proves the minimum version in integer arithmetic. It indexes by starts $1\le x<2^n$. Its condition uses one $n\ge b$ for each integer $b$, which avoids an empty test at $n=0$. The word bijection, real density, sums and analytic limits in this note are separate written arguments.

## 4. A finite comparison to the first hit

For $u\ge0$ let $A(u)=\sum_{\tau(x)>u}x^{-2}$ and put
$\theta=1+\log(8/9)/\nu\in(0,1)$. There are absolute constants $c,C>0$ such that for $0\le h\le\min(\theta,1-\theta)n$,
$$
   c A(\theta n+h)
       \le H_n(q_n)
       \le A(\theta n-h)+ C e^{-2\nu h}.                         \tag{6}
$$
Moreover the lower coefficient $c$ can be replaced by
$(1+C e^{-\nu h}+(80/81)^n)^{-2}$.

For the upper bound, if $\tau\le\theta n-h$, the denominator divided by $x$ is at least $q_nU_n\ge (3/4)e^{\nu h}$ by (2). For the lower bound, all misses through time $n$ use $q_n U_n\le (80/81)^n$. For $\theta n+h<\tau\le n$, the pre-hit states are distinct and their reciprocal sum is absolutely bounded, by the elementary packing argument below. Thus $U_n\le C e^{\nu(n-\tau)}$ and $q_nU_n\le C e^{-\nu h}$. Summing proves (6).

**Packing argument.** This is the octave proof used in PR 239, Conjugates §2. In $[2^j,2^{j+1})$ the number of integers with more than $3j/5$ odd departures through $j$ steps is at most $3^j 2^{-3j/5}$ by weighting the parity table by $2^{Q_j(x)}$, where $Q_j(x)$ denotes the odd count. For the others the images at date $j$ are at most $2\cdot3^{3j/5}+(3/2)^j$, by the affine formula and the maximal intercept obtained by all ones. Along a single simple segment the images are distinct except possibly for its last $j$ entries. All these counts are $O(2^{0.99j})$. Divide by $2^j$ and sum. Only (6) and refinements using this absolute constant require this argument.

Thus an upper bound in (5) with an exponential rate would also impose logarithmic worst-case time, by choosing $h$ a small fixed multiple of $n$ and testing one late integer in (6). The proposed route only needs a liminf with no rate.
