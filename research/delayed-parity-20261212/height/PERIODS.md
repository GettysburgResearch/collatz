# A computable last scale for changing parity periods

**PROPOSED, CONDITIONAL on the effective Vojta manuscript through
[One free summand](ONE_FREE.md).** This concerns actual positive
integers under the shortcut $T(2u)=u,\ T(2u+1)=3u+2$. All logs
are binary. Set $r(z)=\log\operatorname{rad}(|z|)$ for nonzero
integers, with $r(1)=0$.

Fix an integer $K\ge1$, rational $B\ge1$ and rational $0<\delta<1$.
There are computable $\epsilon>0$ and N such that for every $n\ge N$
both conclusions below hold under **either** size condition
$$
 \begin{array}{ll}
 \text{(a)} & \log(x+1)\le(1-\delta)n,\\
 \text{(b)} & x\text{ odd},\quad\log(x+1)\le Bn,\quad r(x)\le\epsilon n.
 \end{array}                                                        \tag{1}
$$

1. If the first n shortcut parities from x can be written
   $w_1^{h_1}\cdots w_k^{h_k}$ with $k\le K$,
   $h_i\ge1$, $w_i$ nonempty and
   $P=\sum_i |w_i|\le\epsilon n$, then during the indicated
   blocks the path has a loop of length at most P. More precisely
   the starting state of some block returns after the **first**
   copy of its word.
2. For x odd write $X_0=x$ and
   $2^{1+u_j}X_{j+1}=3X_j+1$ with $X_{j+1}$ odd.
   Among the first n **odd** departures there are at least K
   positions with $u_j>0$, regardless of the number of extra
   halvings at each such position.

For the first conclusion, no distinct-state assumption is necessary.
It follows that on any escape a prefix with the stated description
is impossible. A return with unknown endpoint is a real loop test,
not a proof that the loop visits 1. In particular these results
do not exclude long irregular paths.

For comparison [PR 233, SPANS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SPANS.md)
and [RUNS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/RUNS.md)
already give a **count** of exceptional scales, at their parameters,
using Evertse–Ferretti. We follow their span selection and affine
identities. Here the proposed computability of a cutoff **after
the last exception** uses a much stronger external input. The new
period fraction can be tiny and is not asserted to reach their
explicit $1/(100K)$. Condition (b) permits starting integers with
many more than n bits. For example it covers all sufficiently
large powers of three observed for any fixed positive fraction
of their bit length, by increasing B.

## 1. Charging binary precision to coefficients

Use the absolute constants $S=\{\infty,2,3\}$. Take fixed M and
a rational $A\ge1$. Let $1\le k\le M$, $0\le b_i\le An$ and
$0=a_1\le\cdots\le a_k\le p\le An$ be integers, and
$0<|z_i|\le2^{An}$ signed integers. Suppose
$$
       W_i=z_i 2^{a_i}3^{-b_i},\qquad
       \sum_{i\le l} W_i\ne0\ (1\le l\le k),\qquad
       v_2\Big(\sum_i W_i\Big)\ge p .
$$
For every rational $\tau>0$ there is a computable constant C depending
only on $M,A,\tau$ for which **both** bounds hold:
$$
 \begin{split}
 p&\le\log|z_1|+\tau n+C\left(1+\sum_{i>1}\log|z_i|\right),\\
 p&\le \sum_i v_2(z_i)+\tau n+C\left(1+\sum_i r(z_i)\right).
 \end{split}                                                        \tag{2}
$$

Indeed remove minimal nonempty vanishing subsums until none
remain. For each removed set, take the interval from its first
to its last binary exponent and retain all terms **except its
last** for the bound on this interval. For the nonempty remainder
take its first exponent to p, retaining all terms. The intervals
cover $[0,p]$, up to endpoints, since an uncovered interior gap
would split off an initial union of removed sets, a forbidden zero
prefix. This proof allows arbitrary cancellations and equal exponents.

On each interval let j be the first index. The retained list is
nondegenerate, meaning no nonempty subsum is zero, and after
multiplication by $2^{-a_j}3^{b_j}$ the valuation of its sum is
at least the interval length. Its first term is the integer $z_j$.
All heights in the new list, including the additive one, have sum
at most $(1+5AM)n$. For the first estimate use (1) of One free
summand on each list, charging $\log|z_j|$ for the first term and
the outside radical of the others. For the second estimate use
(10), bounding the minimum valuation by $v_2(z_j)$. A singleton
needs only $v_2(z_j)\le\log|z_j|$. The lists are pairwise disjoint,
and $z_1$ can occur only as a first term. Take
$\eta=\tau/(M(1+5AM))$ and maximize the computable constants over
the finitely many lengths. This proves (2).

## 2. A succession of powers of words

For a word w of length l and q ones let its composed affine map
be $f_w(z)=(3^q z+C_w)/2^l$. Here
$0\le C_w\le3^l-2^l$ by comparison at zero with the all-odd map.
Put $c_i=C_{w_i}/(2^{|w_i|}-3^{q_i})$, the rational fixed point,
and $D=\prod_i|2^{|w_i|}-3^{q_i}|$. No denominator is zero, D
is odd, $D\le3^P$, and each $Dc_i$ is an integer of magnitude
at most $3^P$. Let $a_i,b_i$ count steps and odds strictly
before block i, and b count all odds. Then
$$
 D(x-c_1)+\sum_{i=2}^k D(c_{i-1}-c_i)2^{a_i}3^{-b_i}
                     =2^n3^{-b}D(T^n x-c_k).                       \tag{3}
$$
The prefix through i is $2^{a_i}3^{-b_i}D(T^{a_i}x-c_i)$ by
the affine fixed point identity. If any such prefix is zero, the
state returns after the first copy of the actual word $w_i$, as
claimed. Otherwise all prefixes are nonzero, also after omitting
any individual zero terms. The right side has valuation at least n.

Under (a) use the first inequality of (2). The first coefficient
has log size at most $\log(x+1)+P\log 3$. Each other coefficient
has log size at most $1+P\log 3$. Under (b) split the first
coefficient as $Dx$ and $-Dc_1$, deleting zeros. The extra prefix
$Dx$ is nonzero. Its valuation is zero and $r(Dx)\le r(x)+P\log3$.
Apply the second bound of (2), charging each remaining valuation
and radical by $1+P\log3$. Both applications have $p=n$,
$M\le K+1$ and may use $A=B+5$, $\tau=\delta/4$. They yield
$$
       n\le (1-\delta)n+\tfrac14\delta n+
                          C'(1+P+\epsilon n)
$$
with a computable $C'$ independent of $\epsilon\le1$.
In (b) the term $(1-\delta)n$ can be omitted.
Taking $\epsilon$ small and then N large proves the first conclusion.

## 3. Interruptions of maximal growth

For $R_j=\sum_{i<j}u_i$, $p=n+R_n$ we have
$2^p X_n\le4^n x$ and hence $n\le p\le(B+2)n$.
Direct telescoping gives
$$
 2^p3^{-n}(X_n+1)=x+1+
   \sum_{\substack{1\le j\le n\\u_{j-1}>0}}
       \big[-2^{j+R_{j-1}}3^{-j}+2^{j+R_j}3^{-j}\big].              \tag{4}
$$
Crucially we leave the two powers separate. The prefix ending
with a negative term equals $2^{j+R_j}3^{-j} X_j>0$.
Every completed bracket adds a positive amount. Thus we can
use (2) even if an extra halving count is huge.

If there were fewer than K interruptions, use (2) with
$M=2K$, $A=B+5$ and $\tau=\delta/4$. In (a) use $x+1$ as one
coefficient and the first bound to obtain
$p\le\log(x+1)+\delta n/4+C$. In (b) separate x and 1 as well,
and use the second bound to obtain
$p\le\delta n/4+C(1+r(x))$ since x is odd. Both contradict
$p\ge n$ with the advertised choices of $\epsilon,N$, decreasing
the former and increasing the latter if necessary.
