# The negative tree inside ordinary synchronized levels

**PROPOSED elementary theorem.** The sets $P_k$ from [SYNCHRONIZED](../algebra/SYNCHRONIZED.md) describe an entire side of certain positive-integer inverse fibres, with the clocks fixed. The basic statement is finite, including a necessary suffix condition. It has an exact all-time consequence on a true minimizing path in an escape. If the path starts with a long run of ones and has the spacing of [RIGID](RIGID.md), its first linearly many **whole levels** are translates and reflections of $P_k\cup P_{k-1}$.

Use
$$
 T(x)=\begin{cases}x/2&x\text{ even},\\(3x+1)/2&x\text{ odd},\end{cases}
 \qquad
 S_-(m)=\begin{cases}m/2&m\text{ even},\\(3m-1)/2&m\text{ odd}.\end{cases}
$$
Both act on positive integers. Write $P_k(L)$ for the $m$ first hitting 1 under $S_-$ with exactly $k$ even departures, in time at most $L$. Write $P_k=P_k(\infty)$ and set $P_{-1}(L)=\varnothing$. Thus $P_0=\{1\}$, $P_1=\{2\}$ and $P_2=\{3,4\}$. We use $P(x)$ with parentheses for the corrected height of the *positive* map.

## 1. Finite classification

Let $n\ge0$, $y_i=T^i y$ and $Q_i(y)$ count odd departures in the first $i$ steps. Let $L$ be the length of the initial odd run truncated at $n$, so $L=n$ is allowed. Put
$$
                J=1_{\{L+2\le n,\ y_{L+1}\text{ odd}\}} .
$$
For each integer $k\ge0$, consider all positive $x<3^k(y+1)$ satisfying
$$
 \begin{split}
          T^n x&=T^n y,\qquad Q_n(y)-Q_n(x)=k,\\
          Q_{n-i}(T^i y)&\ge Q_{n-i}(T^i x)
                                      \qquad(0\le i\le n).
 \end{split}                                                       \tag{1}
$$
Then **exactly** these $x$ occur:
$$
     \boxed{\quad x=3^k(y+1)-m,\qquad
              m\in P_k(L)\ \cup\
                 \begin{cases}
                   P_{k-1}(L)&J=1,\\
                   \varnothing&J=0 .
                 \end{cases} \quad}                              \tag{2}
$$
The condition on every remaining suffix in (1) is needed for this statement. A companion outside (2) meeting the first line of (1) must violate a suffix comparison. In fact at some date the supplied path then has a **strictly smaller** synchronized competitor with equal remaining odd count.

## 2. An integer invariant

For paths meeting at date $n$ put $x_i=T^i x$,
$$
           k_i=Q_{n-i}(y_i)-Q_{n-i}(x_i),\qquad
           m_i=3^{k_i}(y_i+1)-x_i .
$$
Use this notation while $k_i\ge0$. When the next level is also nonnegative the exact transitions are as follows, with $a=k_i,\ m=m_i$.

| $y_i$ | $m$ | $k_{i+1}$ | $m_{i+1}$ |
|---|---|---|---|
| odd | odd | $a$ | $(3m-1)/2$ |
| odd | even | $a-1$ | $m/2$ |
| even | odd | $a$ | $(m+3^a)/2$ |
| even | even | $a+1$ | $(3m+3^{a+1}-1)/2$ |

These follow by substitution using $k_{i+1}=k_i+(x_i\bmod2)-(y_i\bmod2)$. In particular positive $m$ stays positive. The terminal pair must be $(0,1)$.

The region
$$
                         m>(3^a+1)/2                              \tag{3}
$$
is forward invariant for these transitions. In the second row use $(3^a+1)/4\ge(3^{a-1}+1)/2$ for $a\ge1$. The other rows are immediate from $m>1$. At equality with $a\ge2$ every row leads strictly into (3). At equality with $a=1,m=2$ only an odd $y_i$ can avoid (3), in which case the next pair is $(0,1)$.

Through the initial odd run $m$ follows $S_-$, dropping a level exactly at even departures of that map. If the run ends at $n$, its terminal pair gives precisely $m_0\in P_k(L)$. Otherwise at the first even $y_L$, every $m_L>1$ would immediately enter (3). For $m_L=1$ the next pair lies at equality with unchanged $a=k_L$. Thus only two options can reach the terminal pair. Either $k_L=0$, or $k_L=1$ with a further odd departure of $y$ available just after the even. This proves necessity in (2). Conversely each specified negative path gives the terminal pair by these same transitions, with nonnegative levels. The resulting $x$ is positive since $m\le2^k$ by reversing $S_-$ up to first hit. This proves sufficiency.

For the last assertion in §1, take the first transition from $k_i=0$ to $k_{i+1}=-1$. It requires odd $y_i$ and even $x_i$. Up to date $i$ the positive $m$ invariant applies, so $x_i\le y_i$. The differing parity makes the inequality strict, and $k_i=0$ is the equal remaining count.

## 3. Whole levels of an actual escaping component

Suppose a trajectory $y_i=T^iy$ follows the corrected minima at **every** future date in its escaping component. Use [FLOOR](FLOOR.md) dates and levels. If $x$ is on the date of $y$ with $P(x)=3^kP(y)$, it meets $y$ synchronously, and the suffix condition in (1) holds automatically by minimality. Let $L$ now be the full initial odd run. Since the orbit escapes, $L$ is finite. Formula (2) describes all sites of this level below $3^k(y+1)$, with $J=1$ exactly if the first even is immediately followed by an odd. In particular $k>L+1$ gives **no** such sites.

Assume further that every two even departures on this trajectory are separated by at least two odd ones, as in RIGID. Then $J=1$ and
$$
      P(y)-y-1=\sum_{i\ge0:\ y_i\ {\rm even}}P(y)/P(y_i)
                                      \le9(2/3)^L.                 \tag{4}
$$
This follows by telescoping $(y_i+1)/P(y_i)$, then using the growth by at least $9/8$ between successive even dates. Since $P(x)>x+1$, the condition $9\cdot3^k(2/3)^L\le1$ forces **every** site of level $k$ to satisfy $x<3^k(y+1)$. We obtain an absolute $C$ such that
$$
 \boxed{\quad L\ge k\log_{3/2}3+C
    \quad\Longrightarrow\quad
    S_{d(y),k}=
       \{3^k(y+1)-m:\ m\in P_k\cup P_{k-1}\}.\quad}                 \tag{5}
$$
Here $S_{j,k}$ denotes all sites on date $j$ at level $k$. In particular the formula concerns one fixed ordinary component and holds simultaneously for all such $k$ at the given date.

To remove the truncation in (5), the first hit under $S_-$ with $k$ even steps takes at most $k\log_{3/2}3+O(1)$ steps. Indeed, up to first hit all sites are distinct. The simple-path bound in [RAYS](RAYS.md) holds for $S_-$ too, since it has the same parity bijection and an even smaller affine upper bound. This gives a uniform bound on the sum of reciprocals along the path, hence a uniform positive lower bound for the product below. For $q$ odd departures before first hit,
$$
              1=m(3/2)^q 2^{-k}
                  \prod_{i:\ S_-^i m\ {\rm odd\ before\ hit}}
                                    (1-1/(3 S_-^i m)).
$$
Thus $q\le k\log_{3/2}2+O(1)$, proving (5).

## 4. A finite obstruction even without adjacent zeros

Take $y=3680763897,\ x=y-1$. After 32 shortcut departures the two reach $2988155504$ with equal odd counts. But $x$ is absent from (2) at $k=0$, where only $y$ is listed. Already $k_1=-1$. The actual parity word of $y$ is
$$
                       10110110110110110101010110110101 .
$$
It has **no adjacent zeros**. Thus avoiding adjacent zeros alone does not force finite suffix maximality or prevent a smaller equal-count synchronized competitor. All lifts of this pair by a common multiple of $2^{32}$ have the same finite behavior, with the terminal integer shifted by the common affine translation.

An adjacent-zero obstruction is simpler. At any occurrence of $100$ on a trajectory, the starting integer $y$ of that word and $y-1$ merge with equal odd counts in three steps. Indeed $y=8b+5$, and the two paths $100$ and $001$ both end at $3b+2$. Consequently a trajectory of successive least ordinary representatives within their own corrected levels would have to avoid both this pattern and the 32-letter one. These necessary restrictions do not establish absence of a positive trajectory. Nor do (2) or (5) by themselves bound the portion of a general level lying above the cut.

[check_branch.py](check_branch.py) compares the classification with exhaustive finite incoming trees, the invariant with all four transition formulas, and the explicit collisions with direct iteration.

