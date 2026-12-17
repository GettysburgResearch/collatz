# Many power classes in a short interval, by approximation at two

**P1. PROPOSED written theorem, elementary.** Write $2^{a_i}x_{i+1}=3x_i+1$ on a positive odd trajectory from $X=x_0$, $A_i=\sum_{j<i}a_j$ and $C_i=2^{A_i}x_i-3^i X$. All logs here are binary. The trajectory need not be simple. The argument uses the clock and offsets of [Digits](../dependence/DIGITS.md), but no height conjecture, ineffective estimate or external arithmetic input.

For a prime $p$ take $m$ selected dates in a clock interval $[A_b,A_b+W]$ starting at the first selected date $b\ge1$. Let $A=A_b$. There is an absolute constant $K$ such that if
$$
                  A>K m(W+1+\log p),                             \tag{1}
$$
then the vectors $v(C_i)=(v_l(C_i))_{l\text{ prime}}$ on these dates have rank **at least $m-2$ over $\mathbb F_p$**. More precisely a power relation
$$
       \prod_i C_i^{e_i}\in (\mathbb Q^*)^p,
       \quad \sum_i e_i=\sum_i i e_i=0 \pmod p                  \tag{2}
$$
is trivial modulo p. For $p=2$ the rank is **at least $m-1$**. In that case no product of any nonempty even number of selected offsets is a square.

Consequently, among any $\delta N$ or more dates in $[1,N]$ and at any fixed launch, the rank is $\gg_\delta \sqrt N$ in **every prime characteristic**, uniformly in the prime. In particular this gives a growing number of independent square classes simultaneously. Compare the logarithmic scale for $p=2$ from counting distinct classes in [Modular](../dependence/MODULAR.md). No lower bound on the prime weight of an individual product as in [Path](../../further-20261216/words/PATH.md) follows. Nor is any dependence forced on an escape.

## 1. A rational point with a large pole at two

Take a nonzero relation (2), keeping coefficients $0\le e_i<p$. Set $d=\sum_i e_i/p$, so $1\le d<m$. For the shifts below $F_{b,b}=0$ and
$$
 F_{b,i}=\sum_{b\le j<i}3^{i-1-j}2^{A_j-A_b},
 \qquad c_i=F_{b,i}/3^{i-b},\qquad t=C_b/2^A.
$$
Then
$$
     t+c_i=\frac{C_i}{2^A 3^{i-b}} .
$$
The $c_i$ are distinct, nonnegative, with common denominator $3^{\lfloor W\rfloor}$ and absolute values at most $2^{W+1}$ (sum the formula for $c_i$). Also $v_2(t)=-A$, since $C_b$ is odd, and
$$
       0<t\le(3/2)^b\le 2^{0.59 A}
$$
by $A_j\le A-b+j$ for $j\le b$. Consequently $Y^p=\prod_i(t+c_i)^{e_i}$ has a rational solution by (2), integral away from two and three. Its denominator at three has order at most $dW$.

If $p=2$ and $\sum e_i$ is even, the date condition in (2) follows from the power relation alone. Indeed $C_i\equiv-3^iX\pmod8$ for $A\ge3$, so the square product and oddness of $X$ imply the sum of the dates is even.

Write
$$
     f(u)=u^d H(1/u),\qquad H(z)=\prod_i(1+c_i z)^{e_i/p}.
$$
This is a formal Laurent expansion at infinity, with rational coefficients. At $u=t$ its series converges at two and we choose $Y=f(t)$ there. To see why this is possible, the binomial coefficients $\binom{e_i/p}{j}$ have denominators dividing $p^{2j}$. For a prime different from p this follows by approximating the exponent by nonnegative integers in that prime's topology, or just by counting multiples of each prime power among $e_i-p l$, $0\le l<j$. At p use $v_p(j!)\le j$. Thus $v_2([z^j]H)\ge-2j$, and $A>2$ suffices. Its value to the pth power is correct by the formal identity. The only pth root of unity in $\mathbb Q_2$ for odd p is one (reduce a unit and the geometric sum modulo two), and the two choices for squares are rational sign changes. In the real absolute value,
$$
                   |Y|\le(2^{0.59A}+2^{W+1})^d.
$$

## 2. A small auxiliary approximation

Write $B=1+W+\log p$, $D=40m$, $J=9D/5$. In the rest of the proof all constants in $O(\cdot)$ are absolute. There exist integer polynomials $P,Q$ of degrees at most $D,D-d$ respectively, not both zero, with log maximum coefficient $O(DB)$, such that
$$
                 P(u)+Q(u) f(u)=O(u^{D-J})                       \tag{3}
$$
as a formal Laurent expansion at infinity (degree at most $D-J$).

Indeed set the first J coefficients equal to zero, starting at degree D. This is a homogeneous system with $M=2D-d+2$ variables and $M-J\ge D/6$. Clearing by $3^{\lfloor W\rfloor J}p^{2J}$ gives integer entries of log size $O(DB)$: in degree $j\le J$ the series for H has coefficients bounded in real modulus by $2^{j(W+1)}\binom{j+m-1}{m-1}$, since each exponent lies in $[0,1)$. If entries have modulus at most R, the images of $\{0,\ldots,U\}^M$ number at most $(2MRU+1)^J$. Taking $U=\lceil(3MR)^{1+J/(M-J)}\rceil$ (with $R\ge1$) yields a collision, proving (3) by subtraction. Both P and Q must be nonzero since $D-J<0$ and the leading coefficient of H is one.

Set
$$
    L(u)=\prod_i(u+c_i),\qquad
    G(u)=\sum_i(e_i/p) L(u)/(u+c_i).
$$
Then $Lf'=Gf$. The derivative of (3), multiplied by L, is
$$
        L P' + (L Q'+G Q) f=O(u^{D-J+m-1}).                       \tag{4}
$$
Multiplying the two polynomial coefficients here by $p3^{m\lfloor W\rfloor}$ clears denominators. The log maximum coefficient is again $O(DB)$ by product bounds. The degree bounds are $D+m-1,D+m-1-d$.

## 3. Evaluation and nonvanishing

We claim that **both** (3) and (4) vanish exactly at $t$, using the chosen Y. Work with the cleared integer polynomial coefficients $P_*,Q_*$ in either one, of degree at most $D_*,D_*-d$ where $D_*=D$ or $D+m-1$. Put $R_*=P_*(t)+Q_*(t)Y$. Starting at degree $D_*$, the first J Laurent coefficients vanish. At index $j\ge J$ the coefficient has two-order at least $-2j$ by the coefficient bound for H. Therefore
$$
             v_2(R_*)\ge (J-D_*)A-2J .
$$
On the other hand $3^{\lceil dW\rceil}R_*$ is integral away from two. Its real absolute value is at most $2^{0.59D_* A+O(DB)}$ using §1 and the degree bounds. A nonzero rational integral away from two has real absolute value at least two raised to its two-order. This is impossible for sufficiently large K in (1), since $J-1.59D_*>0.16D$.

Elimination gives a rational zero at t of the integer polynomial obtained by clearing
$$
        \Delta=P(LQ'+GQ)-Q LP'.
$$
It has log maximum coefficient $O(DB)$. It is nonzero: otherwise $(P/Q)'/(P/Q)=G/L$, whereas a rational function has integer logarithmic residues and some $e_i/p$ is strictly between zero and one at its own distinct pole. By the rational root theorem the denominator $2^A$ must divide the nonzero leading coefficient. This contradicts (1) after enlarging K. This last step, rather than raising a Padé approximant to the pth power, keeps the cost logarithmic in p.

## 4. Uniform rank

The two scalar constraints on a power relation cost at most two dimensions, or one at $p=2$ by §1. To apply (1) on dense samples, discard dates below $\delta N/2$ and note $A_N\le 2N+\log X$ by $3x+1\le4x$. For $p\le N^3$ partition the remaining clocks into intervals of width $c\sqrt N$, with c sufficiently small in terms of $\delta,K$. Some interval contains $m\gg_\delta\sqrt N$ marks and at most $c\sqrt N+1$, so (1) applies. For $p>N^3$ use [Digits §2](../dependence/DIGITS.md) directly: on a fixed-size, fixed-date-sum family of subsets the products are distinct, and their valuation sums are $O(N^2)<p$. Projection to independent rows modulo p distinguishes the same products, with only $O(N^2)$ choices per row. This gives even $\gg_\delta N/\log N$.

One can also apply §1–3 verbatim to a translated block of offsets, for instance to the prefix offsets formed after restarting at a new odd state. The clock in (1) then counts from that new launch. In particular these estimates cannot force a forbidden power relation just by changing starting points.

[check_pade.py](check_pade.py) constructs small instances of the auxiliary pair by rational elimination, differentiates them and checks both formal cancellations, the nonzero determinant and the denominator and two-adic remainder bounds. Use `python3 -B check_pade.py`. It tests identities at reduced degree and does not verify the asymptotic theorem or its coefficient bounds.
