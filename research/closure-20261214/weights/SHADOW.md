# A periodic optimizer that cannot be followed by any one path

**PROPOSED written theorem with a finite check.** The minimum bits in [FLOOR](FLOOR.md) can have a growing, periodic profile over arbitrarily many periods at actual positive endpoints, while **no trajectory realizes the profile even over one whole period**. This happens at every occurrence of a specified repeated parity word, up to short end effects. We determine every maximizing origin in the interior. The mechanism is a reflection between the negative and positive maps for any periodic negative orbit.

This gives a limitation on replacing the minimizing profile by a trajectory without a condition such as [RIGID](RIGID.md). It does not assert that a fixed positive integer has an infinite periodic minimizing profile. That question remains open here.

## 1. The two inverse problems

Write $T(2u)=u,\ T(2u+1)=3u+2$ and $S_-(2u)=u,\ S_-(2u+1)=3u+1$. Each acts on positive integers. Write $Q_s$ for the number of odd departures through $s$ steps of the indicated map. Use a cycle $c_i$ of $S_-$ of least period $p$, extended periodically to all integer indices. Put
$$
             e_i=c_i\bmod2,\qquad A(i,s)=\sum_{i\le t<i+s}e_t.
$$
For $v\ge1$ with $S_-^s v=c_{i+s}$ at some $s\ge0$, define its gain and the maximum gain at that phase by
$$
      g_i(v)=Q_s(v)-A(i,s),\qquad
      g_i=\max_v g_i(v),\qquad V_i=\{v:g_i(v)=g_i\}.
$$
The gain is independent of $s$ once the orbits meet. The sets are finite and the maxima attained, as proved below. Write $G=\max_i g_i$ and take $H$ to be the largest first meeting time among all the $V_i$ in a period. In particular $g_i\ge0$ by the competitor $c_i$.

Now use a positive endpoint $Y$ at date $N$, and for $0\le i\le N$ write
$$
 b_i=\max_{T^{N-i}x=Y}Q_{N-i}(x),\qquad
 E_i=\{x:T^{N-i}x=Y,\ Q_{N-i}(x)=b_i\}.
$$
These are the largest remaining count and all least corrected heights at the indicated finite date. Put $s=N-i$ and suppose
$$
            s\ge H,\qquad 3^{A(i,s)+G+1}\mid Y+c_N .             \tag{1}
$$
Then
$$
 \boxed{\quad b_i=A(i,s)+g_i,\qquad
    E_i=\left\{\frac{2^s(Y+c_N)}{3^{b_i}}-v:\ v\in V_i\right\}.
        \quad}                                                      \tag{2}
$$
Consequently the minimum bits satisfy
$$
                     t_i=b_i-b_{i+1}=e_i+g_i-g_{i+1}              \tag{3}
$$
where (1) applies at both dates. In particular this last expression is binary even if an individual gain exceeds one.

A direct source of (1) is **any** actual positive path $y_i=T^iy_0$ whose first $N$ parities are $e_0,\ldots,e_{N-1}$, with $Y=y_N$. Indeed
$$
              y_i+c_i=2^{-i}3^{A(0,i)}(y_0+c_0)
$$
by cancellation of the two additive terms. The initial parity condition is exactly $2^N\mid y_0+c_0$ by the parity dictionary for signed $T$ and $T(-v)=-S_-(v)$. Thus (1) holds throughout the range $A(0,i)\ge G+1,\ i\le N-H$. In (2) the number before subtracting $v$ is then simply $(y_i+c_i)/3^{g_i}$. The inputs $y_0=2^N-c_0$ work for all sufficiently large $N$.

## 2. Why only bounded negative inputs are needed

Write $C=\max_i c_i$. For a trajectory into phase $i+s$ of first meeting length $s$, let $a_t$ be the odd count in its first $t$ steps. The affine formula is
$$
       v=3^{-g_i(v)}c_i+B(v,s),\qquad
       B(v,s)=\sum_{\substack{t<s\\ S_-^t v\ {\rm odd}}}
                                     2^t3^{-a_{t+1}}.             \tag{4}
$$
The analogous infinite sum on the cycle starting at $c_i$ is exactly $c_i$. Indeed over a period the product multiplier $3^{A(i,p)}/2^p$ is strictly greater than one by the negative additive terms and positive periodicity. Thus the residual term $2^s3^{-A(i,s)}c_{i+s}$ goes to zero.

Consider a path giving **positive** gain. Along it choose a position of maximum remaining gain $g$ before or at meeting. From there every prefix has at least the cycle odd count on the same interval. Otherwise the remaining gain would increase. Thus each successive odd term in (4) at this position occurs no later than the corresponding one on the cycle, and the sum is bounded by the cycle value there. It follows that this maximum is witnessed at a phase $j$ by a start
$$
                          v'\le (1+3^{-g})c_j\le4C/3 .           \tag{5}
$$
The gain of each such start, if defined, is fixed. This proves finiteness of $G$ and suffices to find it by bounding just those gains.

Next suppose $g_i(v)=g\ge0$. Every prefix of its path has odd count at least the cycle count minus $G-g$. Hence the $l$-th odd departure of the path occurs no later than the $(l+G-g)$-th odd departure of the infinite cycle from that phase. Compare (4) with the cycle sum shifted by this many terms. This gives
$$
            v\le(3^{-g}+3^{G-g})c_i\le(1+3^G)c_i .               \tag{6}
$$
Thus all the $V_i$ are finite and $H$ exists.

There is also an effective cutoff for first meeting in these tests. Up to and including first arrival on the cycle, the negative path is simple. If it reaches the cycle in the wrong phase it can never meet in the required one. The elementary packing proof of [RAYS](RAYS.md) holds unchanged for $S_-$, whose affine upper bound is smaller. Thus the product over odd departures of $1-1/(3S_-^t v)$ up to first arrival is bounded below by an effective positive constant. In a nonnegative gain comparison,
$$
               C\ge c_{i+s}\gg v\,2^{-s}3^{A(i,s)} .
$$
The right side grows exponentially in the first meeting length $s$, giving an effective finite bound depending only on the cycle. For the particular cycle below all the needed small starts are classified directly.

## 3. Reflection, including exclusion of larger counts

Given $3^r\mid Y+c_N$, histories of length $s$ and odd count $r$ into $Y$ for $T$ are in bijection with the histories into $c_N$ for $S_-$. For an origin $v$ on the negative side take
$$
                         x=2^s3^{-r}(Y+c_N)-v.
$$
The two inputs $x,-v$ are congruent modulo $2^s$. They follow the same signed shortcut word and their endpoint difference is $Y+c_N$. Hence $T^s x=Y$ and $x$ is positive because signed $T$ never sends a nonpositive input to a positive one. The same formula in reverse gives a positive $v$ since its negative maps to a negative endpoint. This is an exact count-preserving bijection.

Under (1), $r=A(i,s)+g_i$ is realized and its reflected origins are exactly those in (2). No word with $r+1$ odds is legal by the same bijection and maximality on the negative side. This excludes every higher count, even outside the trit budget. Indeed an arriving path with more than $r+1$ odds can be shortened from its start until exactly $r+1$ odds remain, then padded at its start by even predecessors back to length $s$. This proves (2)–(3).

## 4. The eleven-step cycle

Take $c_0=17$. Direct iteration using (5)–(6) gives $G=1$ and $H=7$. The full data are as follows.

| $i$ | $c_i$ | $e_i$ | $g_i$ | $V_i$ | $t_i$ |
|---:|---:|---:|---:|:---|---:|
| 0 | 17 | 1 | 0 | 17 | 1 |
| 1 | 25 | 1 | 0 | 25 | 1 |
| 2 | 37 | 1 | 0 | 37 | 1 |
| 3 | 55 | 1 | 0 | 55 | 1 |
| 4 | 82 | 0 | 0 | 82, 83, 84 | 0 |
| 5 | 41 | 1 | 0 | 41, 42 | 0 |
| 6 | 61 | 1 | 1 | 21 | 1 |
| 7 | 91 | 1 | 1 | 31 | 1 |
| 8 | 136 | 0 | 1 | 45, 46 | 0 |
| 9 | 68 | 0 | 1 | 23 | 1 |
| 10 | 34 | 0 | 0 | 33, 34 | 0 |

For a positive path with $N$ departures in the repeated word $11110111000$, (2) holds at dates $2\le i\le N-7$, and the minimum bits through date $N-8$ are the corresponding periodic portion of $11110011010$. Both words have seven ones and product multiplier $3^7/2^{11}>1$. But the sole minimizer at phase 3 is the supplied site itself. Its third iterate at phase 6 has one fewer odd departure left to the endpoint than a maximizer there. Thus no path stays among the minimizing sets even from phase 3 through phase 6. Equivalently a path into the endpoint cannot have the prescribed maximizing remaining counts at all these dates.

For contrast, on the cycle $5,7,10$ the check gives $G=0$ and $V_i$ equal to the cycle site with the extra origin 9 at the even phase. This agrees with [SEPARATED](../algebra/SEPARATED.md) on the corresponding positive words. The cycle of 17 shows how differently the comparison can behave when the spacing condition is dropped.

[check_shadow.py](check_shadow.py) certifies the small-input tests, verifies the table and compares (2) with unrestricted finite positive inverse trees. These are finite-endpoint statements. Extending a positive path to a later endpoint can change the maximizing ancestors.

