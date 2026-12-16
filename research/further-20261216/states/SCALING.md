# A rank bound that keeps the full prime valuations

**PC12, PROPOSED, written theorem.** A matrix estimate gives the following consequences under rational abc. Use natural logs.

* Take any $N$ positive odd steps from a fixed ordinary launch $X$, including repetitions. Write $2^{A_j}x_j=3^jX+C_j$ for the prefix transport. For **any** marking of at least $\delta N$ dates $1\le j\le N$, the prime valuation vectors of the offsets $C_j$ on the marks have rank $\gg_\delta N^{2/3}$ in characteristic zero. One may first remove **any** set of prime coordinates with total log weight $\le c_\delta N$. This counts the multiplicative rank of the offsets up to the removed primes.
* For the simple odd segment with linear total clock of [PC1](INCIDENCES.md), suppose at least $\delta N$ marked states have $\log x_i\ge H\ge1$. Then the prime valuation vectors of the marked states have rank $\gg_{C,\delta}\min(N,H^{2/3})$ in characteristic zero, allowing deletion of prime coordinates of total log weight at most $H/4$.

Here a positive integer contributes its actual vector of exponents, including all powers of the primes. In either assertion the same lower bound, with half its constant, holds in **all but** $O(\log(2N))$ prime characteristics for the given data. We give a separate height-free explanation of this last bound for the states.

The method adapts matrix scaling from [Barak, Dvir, Wigderson and Yehudayoff](https://arxiv.org/abs/1009.4375) and [Dvir, Saraf and Wigderson](https://arxiv.org/abs/1211.0330). The relevant comparison in this project is [PR 244, Private, final section](https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/powers/PRIVATE.md), which uses a real Gram matrix for indicators of simple valuations. The proof below works with arbitrary nonzero entries on the specified support. No novelty claim about the matrix bound is needed.

## 1. A weighted support inequality

Let $M$ be any finite complex matrix on $n$ columns. Give each row $p$ a weight $w_p>0$. Let $S_i$ be the support of column $i$, $h_i=\sum_{p\in S_i}w_p\ge h>0$, and $t_{ij}=\sum_{p\in S_i\cap S_j}w_p\le t$ for $i\ne j$. Then
$$
 \boxed{\quad
       \operatorname{rank}M
          \ge\frac{n}{1+(n-1)(t/h)^2}.
        \quad}                                                   \tag{1}
$$

To prove it, omit zero rows and set $m_p=\#\{i:p\in S_i\}$. By scaling the rows and columns by positive numbers we can obtain a matrix $B$ for which the squared moduli have row sums $m_p w_p$ and column sums $h_i$. For completeness take the arrays $Y$ nonnegative on the support, zero elsewhere, with these margins. The array with entry $w_p$ on every support position is feasible and strictly positive there. Minimize
$$
     \sum_{p,i:\,M_{pi}\ne0} Y_{pi}
            \left(\log\frac{Y_{pi}}{|M_{pi}|^2}-1\right)
$$
on this compact set, with the summand defined as zero at zero. Every minimizer is strictly positive on the support, since otherwise moving toward the strictly positive feasible array has right derivative $-\infty$. Its gradient is orthogonal to the kernel of the margin map, so it is in the row space of that map. Thus $\log(Y_{pi}/|M_{pi}|^2)=r_p+c_i$ on the support. Set $B_{pi}=\exp((r_p+c_i)/2)M_{pi}$.

Normalize column $i$ of $B$ by $\sqrt{h_i}$ and take the resulting Gram matrix $G$. Its diagonal is one. For a pair of distinct columns, weighted Cauchy–Schwarz gives
$$
            |G_{ij}|^2
             \le \frac{t_{ij}}{h_i h_j}
               \sum_p\frac{|B_{pi}|^2|B_{pj}|^2}{w_p}.
$$
The margin on row $p$ yields
$$
       \sum_{i\ne j}|B_{pi}|^2|B_{pj}|^2
       =(m_p w_p)^2-\sum_i |B_{pi}|^4
       \le m_p(m_p-1)w_p^2 ,
$$
again by Cauchy–Schwarz on the $m_p$ entries. Consequently
$$
  \sum_{i\ne j}|G_{ij}|^2
       \le\frac t{h^2}\sum_p m_p(m_p-1)w_p
       =  \frac t{h^2}\sum_{i\ne j}t_{ij}
       \le n(n-1)(t/h)^2.
$$
Applying Cauchy–Schwarz to the nonzero eigenvalues gives (1) because $\operatorname{rank}M=\operatorname{rank}G\ge(\operatorname{tr}G)^2/\operatorname{tr}(G^2)$.

## 2. Application on a clock interval

Take $w_p=\log p$. For any positive integers $y_i$ on the chosen columns, (1) applies to $(v_p(y_i))_{pi}$ with $h_i=\log\operatorname{rad}(y_i)$ and $t_{ij}\le\log\gcd(y_i,y_j)$. After deleting rows only the retained radical weight is needed. Rank over a field of characteristic zero agrees with complex rank for integer entries.

For states use the transport of [PC2 §1](CODES.md),
$$
     2^{A_j-A_i} x_j=3^{j-i}x_i+P_{ij},\qquad
                   0<P_{ij}<2^{3(A_j-A_i)} .
$$
For offsets use
$$
                   C_j=3^{j-i} C_i+2^{A_i}P_{ij}.
$$
Thus for either type of column the common divisor divides $P_{ij}$, since $C_i$ is odd for $i\ge1$. On any clock interval of length $L$ we can take $t=3L\log2$.

If the total clock is at most $CN$, at least $\delta' N$ columns are available, and each retained radical log weight is at least $h$, take $L=\max(1,\min(N,h^{2/3}))$. Partition the cumulative clock into half-open intervals of this length. One interval contains $n\gg_{C,\delta'} L$ available columns and $n\le L+1$ by strict clock increase. For $h$ bounded below by a positive constant, (1) gives rank $\gg_{C,\delta'} L$ with dependence also on that lower bound.

For the states, [PC1 §1](INCIDENCES.md) ensures $\log\operatorname{rad}(x_i)\ge 3H/4$ on all but $o_C(N)$ of the tested dates. This leaves $h=H/2$ after deletions. For the offsets, $\sum_{i<N}a_i\le2N+\log_2 X$ and at least $\delta N/2$ marks have $j\ge\delta N/2$. There $\log\operatorname{rad}(C_j)\ge(0.9995\log2) A_j$ for all sufficiently large $N$ by [Classes §1](../offsets/CLASSES.md). Since $A_j\ge j$, we can use $c_\delta=\delta/10$ for the deleted weight and $h=\delta N/5$. This proves the two assertions.

## 3. The exceptional characteristics

For an integer matrix of characteristic-zero rank $d$ choose a nonzero $d$-rowed minor with determinant $D$. For every prime $p$, if its rank modulo $p$ is at most $e$, then $p^{d-e}\mid D$. Indeed a row basis modulo $p$ in the minor allows elimination of the other rows by integer operations, leaving at least $d-e$ rows divisible by $p$. Hence rank below $d/2$ can occur for at most $2\log|D|/(d\log2)$ primes.

For offsets all entries are $O_X(N)$ since $\log C_j=O_X(N)$. Hadamard's inequality gives $\log|D|=O_X(d\log(2N))$. The same argument applies to states when $\max_i\log x_i\le K_C N^2$ for a sufficiently large fixed $K_C$.

If $\max_i\log x_i>K_C N^2$, write $H_i=\log x_i$. Then $\min_i H_i\ge K_C N^2-CN\log2$. Retain the tested dates on which the individual radical deficiency is $\le H_i/8$, as permitted by PC1 §1. The primes of order at least two have full log weight at most twice that deficiency. After deleting prime coordinates of weight $\le H/4\le H_i/4$, the simple prime log weight is therefore at least $H_i/2$. At any date the log weight of the primes it shares with **any** other date is at most $3CN^2\log2$, by summing the carry bound over the other dates. Take $K_C$ large enough that $H_i/2$ exceeds this sum. Every retained date has a private entry one, so rank $\gg_\delta N$ holds in every characteristic.

For comparison the characteristic-zero bound (1) need not hold in every finite characteristic even for binary entries. For instance the seven lines of the Fano plane give seven incidence columns with $h=3,t=1$ and rank at most four modulo two. Indeed indexing the seven points by nonzero binary three-vectors, each column is the sum of the constant vector and the evaluation of one linear form. The lower bound in (1) is $21/5$.
