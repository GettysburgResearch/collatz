# A source trit after the clock and endpoint have been observed

**PROPOSED, conditional only on joint fine-scale mixing (J) below.** On a large interval of ordinary odd launches, a source trit is asymptotically uniform even when one records the exact later endpoint and exact total halving count. The absolute error beats every power of the inverse logarithm. One can keep a polylogarithmic source modulus and use all forward information after an initial block. [Charge](CHARGE.md) applies this to the disappearing or moving trit densities. [Trace](TRACE.md) gives a shorter route to the fixed-target clock law.

The estimates concern averaging over an interval. They allow an arbitrary mark on the resulting endpoint and clock, but the mark cannot select a single inverse word within one cell. Relative cancellation inside a very small cell does not follow.

## 1. Lifting the joint estimate through extra trits

Let $A_i$ be independent with $\Pr(A_i=a)=2^{-a}$ for $a\ge1$, and write
$$
 V_j=A_1+\cdots +A_j,\qquad
 Y_j=\sum_{i=1}^j3^{i-1}2^{-V_i}.
$$
This last expression is a dyadic rational, reduced modulo any desired odd modulus. Fix $n\ge1$, an extra precision $r\ge0$, and $M=3^{n+r}$. Let $P_j(s,w)$ be the probability mass function of $(V_j,Y_j\bmod M)$, extended by zero to all integer clocks. Let $\mathcal U$ average the second coordinate over the lifts of its residue modulo $3^n$.

We use the following special case of [rStation 5 v1, Theorem 1](https://rstation.ai/problems/collatz/papers/5/v1), also [Wren 6 v1, Proposition 3](https://rstation.ai/problems/collatz/papers/6/v1), including the analytic input from Tao. We take the stated joint bound as an external hypothesis, without independently certifying those manuscripts. The norms here and below sum absolute values.
$$
 \|(1-\mathcal U)P_{n+r}\|_1\ll_A n^{-A}
 \quad\text{for all }A>0.                                      \tag{J}
$$
In fact, at the **shorter** word length $n$ one still has
$$
            \|(1-\mathcal U)P_n\|_1\ll_A 3^r n^{-A}.             \tag{1}
$$
To see this, for $n\le j<n+r$ set
$$
 R_{j+1}(s,w)=P_{j+1}(s,w+3^j2^{-s})
           =\sum_{a\ge1}2^{-a}P_j(s-a,w).
$$
The shift is a permutation commuting with $\mathcal U$ at each clock. The geometric kernel has the exact inverse
$$
                  P_j(s,w)=2R_{j+1}(s+1,w)-R_{j+1}(s,w).
$$
Thus each removed letter costs at most three in the norm. This proves (1). Retaining the clock in (J) is essential to this argument.

## 2. An ordinary-integer consequence

Use $Sx=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers, and let $T_j(x)$ be the total number of halvings through $j$ odd steps. For $X$ large, let $I$ be any subinterval of $[X,2X]$ and take
$$
       n=\lfloor\epsilon\log_2 X\rfloor,\qquad 0<\epsilon<1/4 .
$$
For odd $w>0$, set
$$
 N_{s,w}(b)=\#\{x\in I\text{ odd}:S^n x=w,\ T_n(x)=s,\
                                      x\equiv b\bmod 3^r\},
 \qquad N_{s,w}=\sum_b N_{s,w}(b).
$$
Then for fixed $A,B>0$, uniformly when $3^r\le(\log X)^B$,
$$
 \boxed{\quad
 \frac1X\sum_{s,w}\sum_{b\bmod3^r}|N_{s,w}(b)-3^{-r}N_{s,w}|
                       \ll_{A,B,\epsilon}(\log X)^{-A}.\quad}    \tag{2}
$$
Any later date $t\ge n$ can replace $n$ in these counts, without increasing the discrepancy. The map $(s,w)\mapsto(s+T_{t-n}(w),S^{t-n}w)$ simply groups the earlier cells.

**Removing long clocks.** The contribution of $s>4n$ is $O_\epsilon(X^{-\eta})$ after division by $X$, with $\eta>0$ allowed to depend on $\epsilon$. This event forces at most $n$ odd departures in the first $4n$ shortcut steps. The $4n$ parity bits biject with the input residue modulo $2^{4n}$. Indeed a prefix of length $j$ has odd affine numerator slope over $2^j$, so its two lifts at the next binary level have opposite next parity. The binomial lower-tail bound on a full period, followed by covering the interval with full periods, proves the estimate since $2^{4n}\le X^{4\epsilon}$.

**Reading the words at their ordinary endpoints.** A word $A_1,\ldots,A_n$ read backwards from $w$ with $V_n=s$ produces
$$
        x=2^s3^{-n}(w-Y_n).
$$
It gives a valid positive odd launch if and only if $w\equiv Y_n\bmod3^n$. Indeed the final inverse is integral at three on this congruence, and propagating it forward gives integrality at three at every intermediate step. The backwards formulas $(2^a v-1)/3$ then give positive odd integers, with the prescribed halving counts. The source residue $b$ imposes the further identity
$$
         Y_n\equiv w-3^n2^{-s}b\bmod 3^{n+r}.                    \tag{3}
$$
For $s\le4n$, replace the interval restriction by $R_s w\in I$, where $R_s=2^s3^{-n}$. This changes the normalized sum in (2) by $O(X^{4\epsilon-1})$. In fact
$$
        0\le R_sw-x=\sum_{i=1}^n3^{i-1-n}2^{s-V_i}
                                 \le2^s/2.
$$
An altered launch lies within $2^{4n}$ of a boundary of $I$ and is counted only once by determinism. One altered count costs at most two in the unnormalized norm.

**Summing over periods.** Each word of total $s$ has probability $2^{-s}$. With the replacement, the summand of (2) before absolute values is
$$
       2^s\big((1-\mathcal U)P_n\big)(s,w-3^n2^{-s}b)
$$
for the selected $s,w$. The possible $w$ lie in an interval of length at most $X3^n2^{-s}$. Each residue modulo $M$ occurs there at most $1+X2^{-s}3^{-r}\ll X2^{-s}3^{-r}$ times, since $s\le4n$ and $3^r$ is polylogarithmic in $X$. For each fixed $s,b$ translation permutes the residues in (3). Summing over all $b$ cancels the factor $3^{-r}$. The resulting bound is a constant times the left side of (1). Increasing its exponent by $B$ proves (2).

## 3. The reciprocal weights

Write
$$
       g_j(x)=3^j2^{-T_j(x)},\qquad
       H_j(x)=\frac{S^j x}{g_j(x)},\qquad W_j(x)=\frac{x}{H_j(x)} .
$$
Then $H_0(x)=x$ and $H_{j+1}(x)-H_j(x)=1/(3g_j(x))$. For each $0\le l\le\infty$ write $H_l$ for this value or its limit, with $1/\infty=0$. Put $w=S^n x$, $s=T_n(x)$. We have
$$
          H_{n+l}(x)^{-1}=\frac{3^n2^{-s}}{H_l(w)} .
$$
In particular these weights depend only on the recorded cell and are at most $1/X$ for cells meeting the interval. Consequently (2) also holds, **without the factor $1/X$**, if every launch is weighted by $H_{n+l}(x)^{-1}$, even with $l$ chosen separately at each cell. A weight $1/x$ gives the same bound by partial summation over intervals.

Equivalently let $F_{s,w}(b)$ take values in any normed space with norm at most one and $\sum_b F_{s,w}(b)=0$ for each cell. The preceding weighted estimate implies
$$
    \sum_{s,w}
    \left\|\sum_{\substack{x\in I\ {\rm odd}\\T_n(x)=s,\ S^n x=w}}
       H_{n+l}(x)^{-1} F_{s,w}(x\bmod 3^r)\right\|
          \ll_{A,B,\epsilon} (\log X)^{-A}.                      \tag{4}
$$
No bound on the number of cells enters. For instance $F$ can record an entire discounted sequence of future visits to a target, provided its norm is uniformly bounded. A source-dependent first visit before the recorded cell would instead require a separate estimate.

These bounds apply to the trit and polylogarithmic powers of three. They do not assert a comparable joint law for arbitrary moduli, or for a modulus comparable to $X$.
