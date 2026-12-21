# When the two minima on an escaping component must agree

**PROPOSED written theorem about one component.** This combines the corrected height of [PR 249, Clocks §2](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md) with the equal-time optimizer of [PR 250, Clock](https://github.com/GettysburgResearch/collatz/blob/150564fee99fca764a1538c7a1e6e317a55b7e44/research/tate-20261220/synchronous/CLOCK.md). The new quantity is the **additive** difference between corrected and ordinary height at the permanent optimizer. It changes by a simple affine formula even on a skip. All the claims concern a hypothetical escape. They do not assume its parities or low digits are random.

## 1. Statement

Suppose a positive trajectory escapes, i.e. it never repeats. Use units (positive integers prime to three, including evens). Begin the reference at a unit, advancing past an odd departure if needed. Class $i\ge0$ consists of the units eventually agreeing with the reference at phase $i$ after equal numbers of shortcut steps. In this note both minima are **over units**:

* $b_i$ is the smallest integer in class $i$.
* $p_i$ wins the comparison by $3^{Q_t(x)}x$ at every common time $t$ against every unit that has met it by then.

Write $H=h_2(\log_3 2)$ as elsewhere, $\lambda=\log_2 3$, $\kappa=\lambda-1$, and use a different letter for the corrected height
$$
       W(x)=x\prod_{j\ge0:\,T^j x\ {\rm odd}}
                      (1+1/(3T^j x)),\qquad L(x)=W(x)-x.
$$
Put $L_i=L(p_i)$ and $u_i=\log_2(W(p_i)/L_i)$. Then $u_i$ is nondecreasing, tends to infinity, and
$$
 \boxed{\quad
  \liminf_{N\to\infty}\frac{u_N}{N}
  =\liminf_{N\to\infty}\frac{\log_2 b_N}{N}
  =\liminf_{N\to\infty}\frac{\log_2 p_N}{N}
  =:\alpha .\quad}                                               \tag{1}
$$
Let $C_N$ count dates $0\le i<N$ at which $p_i$ is odd, $p_i=b_i$ and $L_i<5$. There is a finite-interval bound
$$
 u_N-u_0\ \le\ \frac{\log_2(9/8)}{3}N
                    +\frac{6\kappa}{1-a/\lambda}C_N+O(1),
       \qquad a=\tfrac12\log_2(9/8).                             \tag{2}
$$
Thus if $\alpha>\log_2(9/8)/3=0.05664166\ldots$, the two minima agree on an odd launch with $L_i<5$ at a **positive lower density** of dates. More precisely this density is at least
$$
 \frac{1-a/\lambda}{6\kappa}
        \left(\alpha-\frac{\log_2(9/8)}3\right).
$$
In (1) the speed is that of the two sequences of representatives. It can only be bounded **above** by the lower speed of the given trajectory in this argument. Replacing it by that trajectory's speed in the hypothesis is unsupported.

There is also a conclusion without positive speed. For every escape,
$$
   \sum_{i:\ p_i\ {\rm odd}}\frac{1}{L_i}=\infty .                \tag{3}
$$
In particular infinitely many of those dates have $L_i\le i\log^2 i$. At any date $L_i$ bounds the height of $p_i$ relative to the lowest corrected level of its class as in §3. Equation (3) alone does not give infinitely many coincidences.

## 2. Existence and exact formulas

Classes are distinct since the path does not repeat. By [Packing (2)](PACKING.md), $\sum_{j\ge0}1/b_j<\infty$. For every member $x$ of class $i$ its path at date $t$ is at least $b_{i+t}$, so
$$
   0<\log(W(x)/x)\le\tfrac13\sum_{j\ge i}1/b_j .                \tag{4}
$$
Here and below $\log$ without a base is natural. In particular the correction tends to zero uniformly with $i$. The weaker summability proof of [Escape §1](ESCAPE.md) also works unchanged with unit minima. Clearly $W(Tx)=3^{x\bmod 2} W(x)/2$. At an equal-time meeting the ratio of corrected heights is a power of three. The ratio of scores $3^{Q_t(x)}x$ is exactly the ratio of $x/W(x)$, since both have the same $W(T^t x)$. Thus $p_i$ maximizes $\log(W(x)/x)$ on the class.

For completeness that maximum exists, as in [PR 250, Existence](https://github.com/GettysburgResearch/collatz/blob/150564fee99fca764a1538c7a1e6e317a55b7e44/research/tate-20261220/synchronous/EXISTENCE.md). For fixed $i$ the tail of the log gain can be made uniformly small by (4). Over any fixed initial segment all iterates of $x$ tend to infinity as $x\to\infty$ by $T^j x\ge x/2^j$. Thus the gain tends to zero along large starts in this class and is positive at every fixed start. A maximum is attained. Two units of equal score at a common date coincide by removing the powers of three. Any earlier improvement would persist until the common date, proving the permanent property.

Use the update of [Block §2](BLOCK.md) at a common date for $Tp_i$ and $p_{i+1}$. There are integers $J_i,c_i$ with
$$
  2p_{i+1}=3^{J_i}p_i+c_i,\qquad
  W(p_{i+1})=\tfrac12 3^{J_i}W(p_i),\qquad
  2L_{i+1}=3^{J_i}L_i-c_i.                                      \tag{5}
$$
When $p_i$ is even, $J_i=c_i=0$ because its half must win. When odd, it beats the even $2p_{i+1}$ and the update gives $J_i\ge1$ and $1\le c_i\le3^{J_i-1}$. The corrected-height identity follows by using the same count difference $J_i$ at the meeting. In particular
$$
  u_{i+1}-u_i=-\log_2(1-c_i/(3^{J_i}L_i))\in[0,f(L_i)],
       \qquad f(x)=\log_2(3x/(3x-1)).                            \tag{6}
$$
The interval is valid since $L(x)\ge1$. To see this last bound, at an odd $x$,
$$
   (1+1/(3x))(1+1/Tx)=1+1/x ,
$$
and at an even $x$, $1+1/Tx=1+2/x$. Multiply along the trajectory and use $T^j x\to\infty$. Thus $W(x)\ge x+1$, and $L(x)\ge2$ at even $x$ since $W(x)=2W(Tx)$.

The bound (4) gives $u_i\to\infty$. Optimality, $L(b_i)\ge1$, and (4) give
$$
   \frac1{b_i+1}\ \le\ 2^{-u_i}=1-\frac{p_i}{W(p_i)}
                  \ \le\ \frac13\sum_{j\ge i}1/b_j .            \tag{7}
$$
The right side can alternatively be replaced by $\frac13\sum_{j\ge i}1/p_j$: telescope $2^{-u_j}$ to zero using (5), since its decrease is $c_j/(3^{J_j}W(p_j))$. If the lower growth rate of $p_j$ is positive, any smaller positive rate bounds this last sum by a geometric tail. Since $u_i\le\log_2(b_i+1)$ and $b_i\le p_i$, this proves (1), including the zero case. From (6), $f(L)\ll1/L$ and only odd dates contribute. This proves (3). In fact [Packing (2)](PACKING.md) applied in (7) gives $u_i\ge(1-H+\sigma)\log_2(\min_{j\ge i} b_j)-O(1)$.

## 3. A discrete test and the density estimate

Let $w_i$ be the minimum of $W$ on class $i$, attained since $W(x)\ge x$. Write $W(p_i)=3^{d_i}w_i$ with $d_i\ge0$ integral. At all sufficiently late dates $w_i=W(b_i)$, since otherwise $W(b_i)\ge3 w_i\ge3 b_i$, contradicting (4). At **every** date, for $v$ attaining $w_i$, optimality implies $p_i\le 3^{d_i}v$, hence
$$
             L_i=3^{d_i} L(v)+(3^{d_i}v-p_i)\ge3^{d_i}.         \tag{8}
$$
For odd $p_i$ and $d_i\ge1$, the parenthesis is a positive integer by the unit restriction. If $v$ is odd it is even, hence at least two. If $v$ is even then $L(v)\ge2$. Either way $L_i\ge5$. Therefore an odd $p_i$ with $L_i<5$ must have $d_i=0$ and $p_i=b_i$. Indeed $W(b_i)\ge w_i$ and $W(b_i)/b_i\le W(p_i)/p_i=w_i/p_i$ imply $b_i\ge p_i$ in this case.

We prove (2) by grouping adjacent increments. A date with $L_i<5$ is either counted by $C_N$ if odd, or reaches such an odd date within two steps by halving $L_i$ on an even step, since $L_i\ge1$. Thus up to bounded end effects there are at most $3 C_N$ low dates. Each costs at most $\kappa=f(1)$ in (6).

On other dates the target bound is $a J_i$ per date. It holds for $J_i=0$, $J_i\ge2$ or $L_i\ge7$, since $f$ is decreasing and
$$
                     f(5)+f(7)=\log_2(9/8)=2a .
$$
In the remaining case $5\le L_i<7$ and $J_i=1$, so $7\le L_{i+1}<10$ by (5). If the next date is odd, group the two dates: their combined increment is at most $2a$ with combined count at least two. These pairs can be taken disjointly since the second date never needs a pair. If the next date is even then $L_{i+2}<5$. Charge the unpaired excess of at most $\kappa$ to that low date. The charge is injective. This gives for every prefix of length $j\le N$
$$
              u_j-u_0\le a\sum_{i<j}J_i+6\kappa C_N+O(1).        \tag{9}
$$

To control the last count without any upper growth assumption on $p_N$, stop at the last $j<N$ with $L_j\le10$. Up to this date
$$
  \lambda\sum_{i<j}J_i=j+u_j-u_0+\log_2(L_j/L_0)
                       \le j+u_j-u_0+\log_2 10
$$
by (5). Substitute in (9) and use $a/(\lambda-a)=\log_2(9/8)/3$. The single date $j$ costs at most $\kappa$. All later dates cost at most $f(10)<\log_2(9/8)/3$ each. The latter rule covers the whole interval if no such $j$ exists. This proves (2). The argument controls **lower** density even though (1) only gives lower growth rates.

The constant $5$ has a simple role. At the boundary of the scalar inequalities the allowed transitions $L\mapsto(3L-1)/2$ and $L\mapsto L/2$ admit the loop $5,7,10,5$. This explains the grouping and the value of the bound. It does not realize that loop on positive escaping integers.
