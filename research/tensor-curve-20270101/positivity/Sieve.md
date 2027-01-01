# A prime cohort with an eventually periodic template by an elementary sieve

**Explore · PROPOSED.** This can replace the use of bounded clusters of primes in [Exponential §§3–4](../Exponential.md). We use two **differences of primes** whose difference is bounded. Neither pair has to have small spacing.

## 1. Setup and conclusion

Put $M=\lfloor N/10\rfloor$, $H=\lfloor M^{4/5}\rfloor$. We use the following input of Exponential. For each good prime $p\in(M,2M]$, there is a word $w_p$ in a fixed finite list of infinite binary words such that at $0\le j\le H$,
$$
       e_{p+j}\ne w_p(j)\quad\Longrightarrow\quad
                             p\mid 2X_{p+j}+1 ,
$$
where $X_k$ denotes the actual shortcut state and $e_k$ its parity. Only $o(M/\log M)$ primes of this interval are discarded. In particular the condition on a fixed nonzero integer polynomial $P$, excluding divisors of $\prod_{J\le j\le H}P(j)$ with $J$ beyond its integer roots, discards $O(H)$ primes here by log size.

Then for every sufficiently large $M$ there are $\gg H/\log M$ good primes in one interval of length $H/4$ having the **same eventually periodic word**. The implied constants and the possible periods are bounded in terms of the fixed list.

Two singularities for the same prime are far apart. If $p$ divides both $2X_k+1$ and $2X_{k+r}+1$ for $r>0$, write $2^r X_{k+r}=3^q X_k+C$ with $0\le C\le3^r$ by summing the offsets. Then
$$
                 p\mid 3^q-2^r-2C.
$$
This is a nonzero odd integer of absolute value at most $4\cdot3^r$. Thus on any interval of fixed length there is at most one singularity for this prime once $M$ is large.

## 2. Prime estimates

All logs are natural. First $(M,2M]$ contains $\gg M/\log M$ primes. For a short proof let $\vartheta(u)=\sum_{p\le u}\log p$. Since every prime in $(m,2m]$ divides $\binom{2m}m\le4^m$, dyadic summation gives $\vartheta(u)\le2u\log2+O(\log^2(2u))$, rounding each lower endpoint down and allowing one extra integer per interval. In $\binom{2M}M$ primes up to $\sqrt{2M}$ contribute at most $O(\sqrt M\log M)$ in log size, since each prime power contributes at most one to the valuation sum from factorials. Larger primes occur at most once, and none in $(2M/3,M]$ occur for large $M$. Thus
$$
   2M\log2-\log(2M+1)
     \le \log\binom{2M}M
     \le \vartheta(2M)-\vartheta(M)+\vartheta(2M/3)
                                     +O(\sqrt M\log M).
$$
The upper estimate at $2M/3$ proves the claim.

For $1\le d\le H$ we need the bound
$$
 \#\{M<a\le2M:a,\ a+d\text{ prime}\}
      \ll \frac{M}{(\log M)^2} S(d),\qquad
 S(d)=\prod_{\substack{\ell\mid d\\\ell>2\ {\rm prime}}}(1+2/\ell).
                                                                  \tag{1}
$$
Here is the Selberg square argument. Use odd squarefree indices $r\le z=M^{1/16}$. Write $\rho(r)$ for the number of roots of $a(a+d)=0$ modulo $r$. This is multiplicative with $\rho(\ell)=2-1_{\ell\mid d}$ at odd primes. Put $g(r)=\rho(r)/r$ and define multiplicative $h$ on odd squarefree numbers by $h(\ell)=g(\ell)/(1-g(\ell))$. Choose real weights $\lambda_r$ with $\lambda_1=1$. The sum over $a$ in the interval of $(\sum_{r\mid a(a+d),\,r\le z}\lambda_r)^2$ majorizes the count. Counting roots for each pair gives
$$
      M\sum_{r,s}\lambda_r\lambda_s g([r,s])
                 +O\left(\sum_{r,s}|\lambda_r\lambda_s|\rho([r,s])\right)
$$
where $[r,s]$ is the least common multiple. Since $1/g(u)=\sum_{k\mid u}1/h(k)$, the main quadratic form is
$$
                \sum_{k\le z}\frac{1}{h(k)}
                           \left(\sum_{k\mid r}\lambda_r g(r)\right)^2.
$$
Put $G=\sum_{k\le z}h(k)$ and prescribe the inner sums to be $\mu(k)h(k)/G$ with $\mu$ the Möbius function. Inversion over multiples gives $\lambda_1=1$ and $|\lambda_r|\le1/g(r)\le r$. Thus the full bound is $M/G+O(z^6)$.

For $(k,d)=1$ we have $h(k)\ge2^{\omega(k)}/k$, where $\omega$ counts distinct prime factors. Removing all factors dividing $d$ from each $k$ gives
$$
       G\, S(d)\ \ge
         \sum_{\substack{k\le z\\ k\text{ odd squarefree}}}
                                      \frac{2^{\omega(k)}}k
                           \gg(\log z)^2 .
$$
For the last inequality sum $1/(ab)$ over odd $a,b\le\sqrt z$ with $ab$ squarefree. This is a subsum by counting factorizations. In the independent probability laws proportional to $1/a,1/b$ on those odd integers, the chance of $\ell^2\mid ab$ is at most $3/\ell^2$ for each odd prime $\ell$, by testing the three allocations of the two factors. Their sum is less than $3/4$ by $(2j+1)^2>4j(j+1)$ for $j\ge1$. The total unrestricted weight is $\gg(\log z)^2$. This proves (1).

Finally $\sum_{d\le H} S(d)^2\ll H$. Expand the product, bound the proportion divisible by a product of distinct primes by its reciprocal, and use convergence of $\prod_{\ell>2}(1+4/\ell^2+4/\ell^3)$.

## 3. Subtracting two observed gaps

Choose a template $w$ shared by $\gg M/\log M$ good primes. Partition $(M,2M]$ into $O(M/H)$ intervals of length at most $H/4$. Counting unordered pairs of those primes within each part gives in total $\gg MH/(\log M)^2$ by Cauchy–Schwarz. If $\mathcal D$ is the set of positive differences so obtained, (1) and the second moment give
$$
      H\ll \sum_{d\in\mathcal D} S(d)\ll \sqrt{|\mathcal D| H}.
$$
Thus $|\mathcal D|\gg H$. Two of its elements $d_1>d_2$ have difference $g=d_1-d_2$ bounded by a constant depending only on the template count.

For each $d$ with its witnessing primes $p,p+d$, compare $w(j)$ with $w(j+d)$ through the shared date $p+d+j$. On **any fixed-length interval** of $j$ within $[0,H-d]$ these comparisons fail at most twice for large $M$, once per prime. For $j$ in any fixed initial segment compare
$$
                     w(j),\qquad w(j+d_1),\qquad w(j+g).
$$
The last comparison uses $d_2$ starting at $j+g$. All offsets are in range for large $M$. Thus $w(j)\ne w(j+g)$ at most four times on that segment. There are only finitely many possibilities for $(w,g)$. Any choice recurring for unbounded $M$ satisfies this same bound on every initial segment, hence is eventually periodic. The other choices can be discarded for large $M$. A part of the partition with at least the mean number of the chosen primes supplies the stated cohort.
