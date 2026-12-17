# Offset rank at small observed states

**PC14, PROPOSED, written consequence of rational abc.** As in [PC12](SCALING.md), use a fixed ordinary odd launch $X$, the prefix offsets $C_j$, and any set of at least $\delta N$ marked dates $1\le j\le N$. Assume
$$
                    \log x_j\le H\qquad\text{on the marks},\qquad H\ge1 .
$$
No state bound is imposed at the other dates. After deleting prime coordinates of total log weight at most $c_{X,\delta}N$, the **actual offset** valuation vectors on the marks have rank
$$
               \gg_{X,\delta} \max\{N^{2/3},N/H\}
$$
over characteristic zero and all but $O_X(\log(2N))$ prime characteristics. In particular this gives rank $N^{1-o(1)}$ when the marked log heights are $N^{o(1)}$. The two bounds are useful in different height ranges. The exponent $2/3$ alone, without a state cutoff, is PC12.

## A trajectory without repetition

It suffices to treat $H\le N^{1/3}$. We combine the ratio approximation in [Private](../offsets/PRIVATE.md) with weighted scaling. Write
$$
 U_j=2^{A_j}x_j/(3^j X)=1+C_j/(3^jX).
$$
Remove the marks before $\delta N/2$. Outside another $o_X(N)$ dates no $U_j$ is a proper rational power, by Private §3 using PC1 §1. For any two remaining marks $i<j$, take coprime $1\le a\le Q$, $0\le b\le a$ with $|ai-bj|\le j/Q$, where $Q=\lceil\sqrt{N/H}\rceil$. This follows by the fractional-part pigeonhole argument. The rational $V=U_i^a/U_j^b$ differs from one. Indeed strict increase of the $U$ excludes $b=0,a$, and otherwise equality would make $U_j$ an $a$th power since $\gcd(a,b)=1$.

For clarity, $\log U_j$ is bounded uniformly in $j$ on a simple trajectory. This follows from the reciprocal-sum estimate of [Regular §2](../offsets/REGULAR.md), or one may use its elementary dyadic-shell proof. Therefore at the two selected dates $A_i=i\log_2 3+O_X(H)$ and $A_j=j\log_2 3+O_X(H)$. The identity
$$
       V=2^{aA_i-bA_j}3^{bj-ai}\frac{x_i^a}{x_j^bX^{a-b}}
$$
gives $h(V)=O_X(N/Q+QH)=O_X(\sqrt{NH})$, with $h$ the rational log height. Every prime outside $6X$ dividing both offsets divides the difference of the reduced numerator and denominator of $V$. Thus the log weight of their common prime support is $O_X(\sqrt{NH})$.

Use PC12 (1) on the full set of remaining marks, with $n\gg_\delta N$, $h\gg_\delta N$ by [Classes §1](../offsets/CLASSES.md) after the allowed deletions, and $t\ll_X\sqrt{NH}$. This gives rank $\gg_{X,\delta}N/H$.

## An eventually periodic trajectory

Ignore the fixed preperiod and restrict to one phase of the least period $p$ containing $\gg_{X,\delta}N$ marks after $\delta N/2$. In this phase $U_j=u v^\ell$ for fixed positive rationals $u,v>1$, where $\ell$ counts elapsed laps and $v=2^A/3^p$ with $A$ the clock on one lap. If $u,v$ are multiplicatively independent then the $U_j$ are pairwise multiplicatively independent. The argument above applies with constant $H$ and $A_i=\lambda i+O_X(1)$ for the common mean clock $\lambda$. It gives rank $\gg_{X,\delta}N$.

Otherwise there are coprime positive integers $R>S$ and increasing positive integers $m_j=O_X(N)$ with $U_j=(R/S)^{m_j}$. Indeed the two valuation vectors are positive integral multiples of a common primitive vector in their rational line. The $m_j$ grow linearly in the lap count, so $m_j\gg_{X,\delta}N$ here. On a further set of $\gg_{X,\delta}N$ of these marks we have $\varphi(m_j)\gg_{X,\delta}N$. To see this, for all $Y\ge1$,
$$
      \sum_{m\le Y}\log(m/\varphi(m))
           \le\sum_{\ell\le Y,\ \ell\ {\rm prime}}
                   (2/\ell)\lfloor Y/\ell\rfloor\ll Y .
$$
Use distinctness of the $m_j$ and a sufficiently large constant threshold.

As in Private §1 the homogeneous cyclotomic factor $\Phi_{m_j}(R,S)$ has log size at least $\tfrac12\varphi(m_j)\log(RS)$ and divides $R^{m_j}-S^{m_j}$, which divides $C_j$. By rational abc and the bounded state heights, $\log(C_j/\operatorname{rad} C_j)=o_X(N)$ uniformly on this phase, as in Private §2. Remove all primes dividing $6Xm_j$, all repeated primes of $C_j$ and the prescribed deleted coordinates. For sufficiently small $c_{X,\delta}$ this leaves at least one prime of the factor at order one. At each such prime the residue of $R/S$ has exact order $m_j$. It cannot divide any offset at an earlier selected date, since that would force the smaller positive exponent to be a multiple of $m_j$. Choosing one row per selected date gives a triangular minor with diagonal ones, of size $\gg_{X,\delta}N$, valid over every field.

Finally the exceptional prime characteristic count in the other cases follows from [PC12 §3](SCALING.md). This is a rank statement on offsets. It permits full-rank examples on a periodic trajectory.
