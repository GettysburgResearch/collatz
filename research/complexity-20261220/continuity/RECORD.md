# Exactly how long to run for the largest excess of even steps

**PROPOSED, elementary with 497 reverse nodes.** Use the positive shortcut $T(2v)=v,\ T(2v+1)=3v+2$. For every positive x define
$$
 S_t(x)=t-2Q_t(x),\qquad A(x)=\sup_{t\ge0} S_t(x)
$$
where $Q_t$ counts odd departures in the first t steps. A record occurs at $d>0$ if $S_d>S_i$ for every $0\le i<d$. Put $\gamma=\log_2 3,\ \mu=1-\gamma/2,\ b=\gamma/(2\mu)$ and, for $2^n\le x<2^{n+1}$, $k=\lfloor n/\mu\rfloor$. These comparisons can all use integers, e.g. k is the last t for which $4^t\le4^n3^t$.

## 1. A sharp time bound

Every record of height $\ell=S_d$ satisfies
$$
             d < n/\mu+3-b(\ell-1).                              \tag{1}
$$
A record with $d\ge k$ necessarily has $\ell=1$ and $T^d x=1$. Consequently
$$
                 \boxed{\ A(x)=\max_{0\le t\le k+3}S_t(x).\ }     \tag{2}
$$
The constant 3 cannot be reduced. For $x=127$ one has $n=6,\ k=28$, and the first positive excess is at $d=31$. Thus deciding whether every prefix has at least as many odd as even departures takes at most $k+3$ steps at **any** positive launch. One can also decide whether the inequality is strict at every positive time. This requires x odd and $A(Tx)=0$.

The key is the following sharp correction bound at a record, where the integer $Y=T^d x$ is unrestricted,
$$
             \frac{2^dY}{3^{Q_d}x}\ \le\
                \frac{2^{45}}{897\cdot3^{22}}\ <\ \frac54.       \tag{3}
$$
Equality in the first inequality occurs at $x=897,\ d=45$. Compare the more general [Balance](../residue/BALANCE.md) for distinct segments. No bound from that note is needed here.

Indeed (3) gives
$$
  2^{n+1}>x>\tfrac45\,Y\,2^{\mu d}3^{\ell/2}
               >2^{-2\mu}2^{\mu d}3^{\ell/2},
$$
using $2^{-2\mu}=3/4$. This proves (1). When $d\ge k$, $2^{\mu d}>2^{n-\mu}$ and $(4/5)3\cdot2^{-\mu}>2$. Thus neither $Y\ge2$ nor $\ell\ge2$ is possible. Since any first increase of the running maximum is a record this proves (2).

## 2. Small inverse calculation

Read a record backward from Y. Every nonempty suffix of length r has odd count $q<r/2$, directly by comparing $S_d$ to $S_{d-r}$. If the present state after retracing r edges is y, the affine correction accumulated so far is
$$
        c=Y-3^q2^{-r}y
          =\sum_{i=1}^q 3^{i-1}2^{-r_i},
$$
where $r_i$ is the reverse position of the i-th odd edge, numbering from 1. Indeed appending a reverse even step doubles y and leaves c unchanged. An odd predecessor $(2y-1)/3$ adds $3^q2^{-r-1}$. Since $r_i\ge2i+1$, the entire correction is below $\sum_{i\ge1}3^{i-1}2^{-2i-1}=1/2$. For $Y\ge3$ this gives $c/Y<1/6$.

Set $D=1-897\cdot3^{22}2^{-45}\in(1/6,1/5)$. For $Y=1,2$ start at $(Y,0)$ and generate predecessor states with their counts. Always admit the even predecessor and admit the odd one only for $y=2\bmod3$ and $2(q+1)<r+1$. Check $c\le DY$ at every generated node. Prune a node with $3\mid y$, since only doublings can precede it. Otherwise at depth $r\ge1$ put $a=r-2q-1$. Additional odd edges have positions at least $\max(r+j,2(q+j)+1)$ for $j=1,2,\ldots$. Their possible total addition is bounded by
$$
 \sum_{j=1}^a \frac{3^{q+j-1}}{2^{r+j}}+
      4\frac{3^{q+a}}{2^{2(q+a)+3}}
       =3^q2^{-r}\big(2(3/2)^a-1\big).
$$
Prune when c plus this bound is at most $DY$. The [exact replay](check_records.py) gives

| Y | Children checked | Last depth | Equality encountered before pruning |
|---|---:|---:|---|
| 1 | 481 | 74 | $r=45,\ y=897,\ q=22$ |
| 2 | 16 | 11 | None |

Both queues are empty. Thus $c/Y\le D$ at every depth, proving (3). The replay also checks the two witnesses forward and tests the conclusions on 73,652 ordinary records. This is a finite bound on the largest count excess only. It gives no deadline by which the orbit itself must reach 1.

## 3. Any future horizon and any bit

Let $A_t=\max_{0\le i\le t}S_i$. For $X$ uniform on the octave and any $t\ge k$ (including infinity), $0\le A(X)-A_t(X)\le 1_{\{A_k(X)=0\}}$. This latter event has probability $O(n^{-1/2})$ by the reflection principle on the first n departures, which are exactly fair by the parity bijection. Also $\mathbb E A_k^2\ge\mathbb E[(S_n)_+^2]=n/2$. Thus the raw normalized sensitivity of $A_t$ differs from that of $A_k$ by $O(n^{-3/4})$ uniformly in t and in **any coupling with two uniform marginals**. Indeed the normalized functions $A_t/\|A_t\|_2$ and $A_k/\|A_k\|_2$ differ in $L^2$ by at most $2\|A_t-A_k\|_2/\|A_k\|_2$, and the sensitivity is one minus their respective paired products in expectation.

This last estimate concerns the running maximum. [Window](WINDOW.md) studies the harder comparison of shortfalls at single dates.
